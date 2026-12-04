local InfinityTowerClearBDSeasonCtrl = class("InfinityTowerClearBDSeasonCtrl", BaseCtrl)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
local LOCK_CHAR_COUNT = 3
InfinityTowerClearBDSeasonCtrl._mapNodeConfig = {
  aniBlur = {},
  clearTips = {},
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "MessageBox_Title"
  },
  gridTemp = {},
  goMessageBoxAni = {
    sNodeName = "goMessageBox",
    sComponentName = "Animator"
  },
  ContentTemp = {sComponentName = "Transform"},
  txtContentMain = {
    sComponentName = "TMP_Text",
    sLanguageId = "ScoreBoss_CelarOtherLvTips"
  },
  btnSnapShot = {
    sNodeName = "snapshot",
    sComponentName = "Button",
    callback = "OnClickCancel"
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
    sLanguageId = "MessageBox_Cancel"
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
    sLanguageId = "MessageBox_Confirm"
  }
}

function InfinityTowerClearBDSeasonCtrl:Awake()
  self._mapNode.clearTips:SetActive(false)
  self.tbGamepadUINode = self:GetGamepadUINode()
end

function InfinityTowerClearBDSeasonCtrl:OnEnable()
  self._mapNode.aniBlur.gameObject:SetActive(true)
  local tbParam = self:GetPanelParam()
  self.nSeasonId = tbParam[1]
  self.tbOtherFloor = tbParam[2] or {}
  self.ConfirmCallBack = tbParam[3]
  self.CancelCallBack = tbParam[4]
  self:AddTimer(1, 0.1, function()
    self:RefreshLevelMsg()
    self._mapNode.goMessageBoxAni:Play("t_window_04_t_in")
    EventManager.Hit(EventId.TemporaryBlockInput, 0.3)
    if GamepadUIManager.GetInputState() then
      GamepadUIManager.EnableGamepadUI("InfinityTowerClearBDSeasonCtrl", self.tbGamepadUINode)
    else
      for _, v in pairs(self.tbGamepadUINode) do
        if v.sComponentName == "NaviButton" then
          NovaAPI.SetNaviButtonAction(v.mapNode, false)
        end
      end
    end
  end, true, true, true)
end

function InfinityTowerClearBDSeasonCtrl:OnDisable()
  if GamepadUIManager.GetInputState() then
    GamepadUIManager.DisableGamepadUI("InfinityTowerClearBDSeasonCtrl")
  end
end

function InfinityTowerClearBDSeasonCtrl:RefreshLevelMsg()
  self._mapNode.clearTips:SetActive(true)
  for _, floorData in ipairs(self.tbOtherFloor) do
    local objItem = instantiate(self._mapNode.gridTemp, self._mapNode.ContentTemp)
    self:RefreshLevelGrid(objItem.transform:Find("AnimRoot"), floorData)
    objItem:SetActive(true)
  end
end

function InfinityTowerClearBDSeasonCtrl:RefreshLevelGrid(trans, floorData)
  local TMPBossName = trans:Find("TMPBossName"):GetComponent("TMP_Text")
  local imgIcon = trans:Find("goMonsterHead/--Basic--/mask/imgIcon"):GetComponent("Image")
  local texCountEnd = trans:Find("goNodeItem/texCountEnd"):GetComponent("TMP_Text")
  local txtLevelPoint = trans:Find("goNodeItem/goRecordNum1/txtLevelPoint1"):GetComponent("TMP_Text")
  local txtLevelNum = trans:Find("goNodeItem/goRecordNum1/imgHead/txtLevelNum1"):GetComponent("TMP_Text")
  local texLockChar = trans:Find("LockCharBg/texLockChar"):GetComponent("TMP_Text")
  local rtElements1 = trans:Find("goElements/rtElements1")
  local goElements = trans:Find("goElements")
  NovaAPI.SetTMPText(TMPBossName, PlayerData.InfinityTower:GetSeasonBossName(floorData.BossId) or "")
  local mData = ConfigTable.GetData("Monster", floorData.BossId)
  local mSkin = mData and ConfigTable.GetData("MonsterSkin", mData.FAId)
  local mManual = mSkin and ConfigTable.GetData("MonsterManual", mSkin.MonsterManual)
  if mManual ~= nil then
    self:SetPngSprite(imgIcon, mManual.Icon)
  end
  local levelRecord = PlayerData.InfinityTower:GetSeasonLevelRecord(self.nSeasonId, floorData.GroupId, floorData.Id)
  NovaAPI.SetTMPText(texCountEnd, ConfigTable.GetUIText("ScoreBoss_EndScore"))
  NovaAPI.SetTMPText(txtLevelPoint, tostring(levelRecord and levelRecord.Score or 0))
  NovaAPI.SetTMPText(txtLevelNum, tostring(PlayerData.InfinityTower:GetSeasonFloorStar(self.nSeasonId, floorData)))
  NovaAPI.SetTMPText(texLockChar, ConfigTable.GetUIText("InfinityTower_Season_LockChar"))
  local tbEET = floorData.EET or {}
  goElements.gameObject:SetActive(0 < #tbEET)
  for i = 1, rtElements1.childCount do
    local imgElement = rtElements1:GetChild(i - 1):GetComponent("Image")
    if tbEET[i] ~= nil then
      self:SetAtlasSprite(imgElement, "12_rare", AllEnum.ElementIconType.Icon .. tbEET[i])
    end
    imgElement.gameObject:SetActive(tbEET[i] ~= nil)
  end
  local tbChar = levelRecord and levelRecord.char or {}
  for j = 1, LOCK_CHAR_COUNT do
    local char = trans:Find("LockCharBg/lockChar_" .. j)
    local charInfo = tbChar[j]
    char.gameObject:SetActive(charInfo ~= nil)
    if charInfo ~= nil then
      local nCharId = charInfo.charId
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

function InfinityTowerClearBDSeasonCtrl:OnClickCancel()
  self._mapNode.goMessageBoxAni:Play("t_window_04_t_out")
  self:AddTimer(1, 0.2, function()
    EventManager.Hit(EventId.ClosePanel, PanelId.InfinityTowerClearBDSeason)
    if self.CancelCallBack ~= nil then
      self.CancelCallBack()
    end
  end, true, true, true)
end

function InfinityTowerClearBDSeasonCtrl:OnClickConfirm()
  self._mapNode.goMessageBoxAni:Play("t_window_04_t_out")
  self:AddTimer(1, 0.2, function()
    EventManager.Hit(EventId.ClosePanel, PanelId.InfinityTowerClearBDSeason)
    if self.ConfirmCallBack ~= nil then
      self.ConfirmCallBack()
    end
  end, true, true, true)
end

return InfinityTowerClearBDSeasonCtrl
