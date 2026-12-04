local InfinityTowerReplaceBDSeasonCtrl = class("InfinityTowerReplaceBDSeasonCtrl", BaseCtrl)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
local LOCK_CHAR_COUNT = 3
InfinityTowerReplaceBDSeasonCtrl._mapNodeConfig = {
  aniBlur = {},
  clearTips = {},
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_ReplaceTitle"
  },
  txtContentMain = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_ReplaceOtherLvTips"
  },
  oldTeam = {},
  newTeam = {},
  goMessageBoxAni = {
    sNodeName = "goMessageBox",
    sComponentName = "Animator"
  },
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnClickCancel"
  },
  btnCancel = {
    sComponentName = "NaviButton",
    callback = "OnClickCancel",
    sAction = "Giveup",
    sActionIconType = "Dark"
  },
  txtBtnCancel = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Btn_Cancel"
  },
  btnConfirm1 = {
    sComponentName = "NaviButton",
    callback = "OnClickConfirm",
    sAction = "Confirm",
    sActionIconType = "Dark"
  },
  txtConfirm1_ = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Btn_Confirm"
  },
  texNewRecord = {
    sComponentName = "TMP_Text",
    sLanguageId = "ScoreBoss_New_Record"
  }
}

function InfinityTowerReplaceBDSeasonCtrl:Awake()
  self._mapNode.clearTips:SetActive(false)
  self.tbGamepadUINode = self:GetGamepadUINode()
end

function InfinityTowerReplaceBDSeasonCtrl:OnEnable()
  self._mapNode.aniBlur.gameObject:SetActive(true)
  local tbParam = self:GetPanelParam()
  self.SeasonFloorId = tbParam[1]
  self.ConfirmCallBack = tbParam[2]
  self.CancelCallBack = tbParam[3]
  self:AddTimer(1, 0.1, function()
    self:SetOldTeamMsg()
    self:SetNewTeamMsg()
    self._mapNode.clearTips:SetActive(true)
    self._mapNode.goMessageBoxAni:Play("t_window_04_t_in")
    EventManager.Hit(EventId.TemporaryBlockInput, 0.3)
    if GamepadUIManager.GetInputState() then
      GamepadUIManager.EnableGamepadUI("InfinityTowerReplaceBDSeasonCtrl", self.tbGamepadUINode)
    else
      for _, v in pairs(self.tbGamepadUINode) do
        if v.sComponentName == "NaviButton" then
          NovaAPI.SetNaviButtonAction(v.mapNode, false)
        end
      end
    end
  end, true, true, true)
end

function InfinityTowerReplaceBDSeasonCtrl:OnDisable()
  if GamepadUIManager.GetInputState() then
    GamepadUIManager.DisableGamepadUI("InfinityTowerReplaceBDSeasonCtrl")
  end
end

function InfinityTowerReplaceBDSeasonCtrl:SetOldTeamMsg()
  local floorData = ConfigTable.GetData("InfinityTowerSeasonFloor", self.SeasonFloorId)
  if floorData == nil then
    return
  end
  local levelRecord = PlayerData.InfinityTower:GetSeasonLevelRecord(PlayerData.InfinityTower.nSeason, floorData.GroupId, floorData.Id)
  local nScore = levelRecord and levelRecord.Score or 0
  local tbCharId = {}
  for _, charInfo in ipairs(levelRecord and levelRecord.char or {}) do
    table.insert(tbCharId, charInfo.charId)
  end
  local trans = self._mapNode.oldTeam.transform:Find("AnimRoot")
  self:SetTeamMsg(trans, floorData, nScore, tbCharId, "goNodeItem/goRecordNum1/txtLevelPoint1", "goNodeItem/goRecordNum1/imgHead/txtLevelNum1")
end

function InfinityTowerReplaceBDSeasonCtrl:SetNewTeamMsg()
  local floorData = ConfigTable.GetData("InfinityTowerSeasonFloor", self.SeasonFloorId)
  if floorData == nil then
    return
  end
  local nScore = math.floor(PlayerData.InfinityTower.levelTotalScore + PlayerData.InfinityTower.LevelTimeScore)
  local trans = self._mapNode.newTeam.transform:Find("AnimRoot")
  self:SetTeamMsg(trans, floorData, nScore, PlayerData.InfinityTower.cacheCharTid or {}, "goNodeItem/goRecordNum2/txtLevelPoint2", "goNodeItem/goRecordNum2/imgHead/txtLevelNum2")
  local curRecord = PlayerData.InfinityTower:GetSeasonLevelRecord(PlayerData.InfinityTower.nSeason, floorData.GroupId, floorData.Id)
  local nOldScore = curRecord and curRecord.Score or 0
  trans:Find("imgNewRecord").gameObject:SetActive(nScore > nOldScore)
end

function InfinityTowerReplaceBDSeasonCtrl:SetTeamMsg(trans, floorData, nScore, tbCharId, sPointPath, sLevelPath)
  local TMPBossName = trans:Find("TMPBossName"):GetComponent("TMP_Text")
  local imgIcon = trans:Find("goMonsterHead/--Basic--/mask/imgIcon"):GetComponent("Image")
  local texCountEnd = trans:Find("goNodeItem/texCountEnd"):GetComponent("TMP_Text")
  local txtLevelPoint = trans:Find(sPointPath):GetComponent("TMP_Text")
  local txtLevelNum = trans:Find(sLevelPath):GetComponent("TMP_Text")
  local texLockChar = trans:Find("LockCharBg/texLockChar"):GetComponent("TMP_Text")
  local rtElements1 = trans:Find("goElements/rtElements1")
  local goElements = trans:Find("goElements").gameObject
  NovaAPI.SetTMPText(TMPBossName, PlayerData.InfinityTower:GetSeasonBossName(floorData.BossId) or "")
  local mData = ConfigTable.GetData("Monster", floorData.BossId)
  local mSkin = mData and ConfigTable.GetData("MonsterSkin", mData.FAId)
  local mManual = mSkin and ConfigTable.GetData("MonsterManual", mSkin.MonsterManual)
  if mManual ~= nil then
    self:SetPngSprite(imgIcon, mManual.Icon)
  end
  NovaAPI.SetTMPText(texCountEnd, ConfigTable.GetUIText("ScoreBoss_EndScore"))
  NovaAPI.SetTMPText(txtLevelPoint, tostring(nScore))
  NovaAPI.SetTMPText(txtLevelNum, tostring(PlayerData.InfinityTower:GetSeasonLevelStarByScoreFloorId(nScore, floorData.Id)))
  NovaAPI.SetTMPText(texLockChar, ConfigTable.GetUIText("ScoreBoss_Lock_Char"))
  local tbEET = floorData.EET or {}
  for i = 1, rtElements1.childCount do
    local imgElement = rtElements1:GetChild(i - 1):GetComponent("Image")
    if tbEET[i] ~= nil then
      self:SetAtlasSprite(imgElement, "12_rare", AllEnum.ElementIconType.Icon .. tbEET[i])
    end
    imgElement.gameObject:SetActive(tbEET[i] ~= nil)
  end
  goElements:SetActive(0 < #tbEET)
  for j = 1, LOCK_CHAR_COUNT do
    local char = trans:Find("LockCharBg/lockChar_" .. j)
    local nCharId = tbCharId[j]
    char.gameObject:SetActive(nCharId ~= nil)
    if nCharId ~= nil then
      local imgItemIcon = char:Find("t_char_head/imgIconBg/imgItemIcon"):GetComponent("Image")
      local imgItemRare = char:Find("t_char_head/imgItemRare"):GetComponent("Image")
      local mapChar = ConfigTable.GetData_Character(nCharId)
      local mapCharData = PlayerData.Char:GetCharDataByTid(nCharId)
      local mapCharSkin
      if mapCharData ~= nil then
        mapCharSkin = ConfigTable.GetData_CharacterSkin(mapCharData.nSkinId)
      else
        local nSkinId = PlayerData.Char:GetCharSkinId(nCharId)
        mapCharSkin = nSkinId and 0 < nSkinId and ConfigTable.GetData_CharacterSkin(nSkinId) or nil
      end
      if mapCharSkin ~= nil then
        self:SetPngSprite(imgItemIcon, mapCharSkin.Icon, AllEnum.CharHeadIconSurfix.XXL)
      end
      if mapChar ~= nil then
        local sFrame = AllEnum.FrameType_New.BoardFrame .. AllEnum.BoardFrameColor[mapChar.Grade]
        self:SetAtlasSprite(imgItemRare, "12_rare", sFrame, true)
      end
      local charLeader = char:Find("charLeader")
      local charSub = char:Find("charSub")
      charLeader.gameObject:SetActive(j == 1)
      charSub.gameObject:SetActive(j ~= 1)
      NovaAPI.SetTMPText(charLeader:Find("imgLeader/txtLeader"):GetComponent("TMP_Text"), ConfigTable.GetUIText("Build_Leader"))
      NovaAPI.SetTMPText(charSub:Find("imgSub/txtSub1"):GetComponent("TMP_Text"), ConfigTable.GetUIText("Build_Sub"))
    end
  end
end

function InfinityTowerReplaceBDSeasonCtrl:OnClickCancel()
  self._mapNode.goMessageBoxAni:Play("t_window_04_t_out")
  self:AddTimer(1, 0.2, function()
    EventManager.Hit(EventId.ClosePanel, PanelId.InfinityTowerReplaceBDSeason)
    if self.CancelCallBack ~= nil then
      self.CancelCallBack()
    end
  end, true, true, true)
end

function InfinityTowerReplaceBDSeasonCtrl:OnClickConfirm()
  self._mapNode.goMessageBoxAni:Play("t_window_04_t_out")
  self:AddTimer(1, 0.2, function()
    EventManager.Hit(EventId.ClosePanel, PanelId.InfinityTowerReplaceBDSeason)
    if self.ConfirmCallBack ~= nil then
      self.ConfirmCallBack()
    end
  end, true, true, true)
end

return InfinityTowerReplaceBDSeasonCtrl
