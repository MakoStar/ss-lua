local InfinityTowerSeasonLvInfoCtrl = class("InfinityTowerSeasonLvInfoCtrl", BaseCtrl)
local Actor2DManager = require("Game.Actor2D.Actor2DManager")
local LocalSettingData = require("GameCore.Data.LocalSettingData")
local BubbleVoiceManager = require("Game.Actor2D.BubbleVoiceManager")
local rabbitRightId = 917302
local rabbitLeftId = 917402
local SEASON_TOWER_ID = 8
local STAR_COUNT = 4
local REWARD_COUNT = 3
local LOCK_CHAR_COUNT = 3

local function FormatKNum(nNum)
  if 999999 < nNum then
    local nFloor = math.floor(nNum / 100)
    local nK = string.format("%.0f", nFloor / 10)
    return nK .. "K"
  end
  return tostring(nNum)
end

InfinityTowerSeasonLvInfoCtrl._mapNodeConfig = {
  txtBossName = {sComponentName = "TMP_Text"},
  imgSeasonBossPic = {sComponentName = "Image"},
  info_rtElements = {sComponentName = "Transform"},
  info_rtAntiElements = {sComponentName = "Transform"},
  txt_ScoreTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Season_HighScore"
  },
  txt_Score = {sComponentName = "TMP_Text"},
  txt_TimeTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Season_UseTime"
  },
  txt_Time = {sComponentName = "TMP_Text"},
  infoRecordProgressFill = {sComponentName = "Image"},
  btnNodeItem = {sComponentName = "Button", nCount = STAR_COUNT},
  notSchedule = {nCount = STAR_COUNT},
  txtRecordScore = {sComponentName = "TMP_Text", nCount = STAR_COUNT},
  txt_MonsterDetailTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Season_MonsterInfo"
  },
  btnMonsterInfo = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_MonsterInfo"
  },
  txt_MonsterInfo = {
    sComponentName = "TMP_Text",
    sLanguageId = "StarTower_Rank_Enemy_Info"
  },
  skillInfoRect = {sComponentName = "Transform"},
  LockCharBg = {sComponentName = "GameObject"},
  rtRewardBg = {sComponentName = "GameObject"},
  btn_go = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Go"
  },
  texLockChar = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Season_LockChar"
  },
  lockChar_ = {nCount = LOCK_CHAR_COUNT, sComponentName = "Transform"},
  txt_RewardlTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Season_Reward"
  },
  item = {
    sCtrlName = "Game.UI.TemplateEx.TemplateItemCtrl",
    nCount = REWARD_COUNT
  },
  txtBtnGo = {
    sComponentName = "TMP_Text",
    sLanguageId = "GoToChallenge"
  },
  trRoot_L = {
    sNodeName = "----Actor2DLeft302----",
    sComponentName = "Transform"
  },
  trRoot_R = {
    sNodeName = "----Actor2DRight402----",
    sComponentName = "Transform"
  },
  Actor2DLeft = {
    sNodeName = "rawImg_L_302",
    sComponentName = "RawImage"
  },
  Actor2DPngL = {sNodeName = "png_L_302", sComponentName = "Transform"},
  Actor2DRight = {
    sNodeName = "rawImg_R_402",
    sComponentName = "RawImage"
  },
  Actor2DPngR = {sNodeName = "png_R_402", sComponentName = "Transform"},
  goBubbleRootLeft = {
    sNodeName = "----fixed_bubble302----"
  },
  goBubbleRootLeftCanvas = {
    sNodeName = "----fixed_bubble302----",
    sComponentName = "Canvas"
  },
  goBubbleRootRight = {
    sNodeName = "----fixed_bubble402----"
  },
  goBubbleRootRightCanvas = {
    sNodeName = "----fixed_bubble402----",
    sComponentName = "Canvas"
  },
  btnActor = {
    sComponentName = "Button",
    callback = "OnBtnClick_Actor"
  }
}
InfinityTowerSeasonLvInfoCtrl._mapEventConfig = {
  [EventId.ShowBubbleVoiceText] = "OnEvent_ShowBubbleVoiceText"
}

function InfinityTowerSeasonLvInfoCtrl:Awake()
  self.UseLive2D = LocalSettingData.mapData.UseLive2D
  self.bActorShow = false
  self.bRabbitLoaded = false
end

function InfinityTowerSeasonLvInfoCtrl:OnEnable()
  local sortingOrder = NovaAPI.GetCanvasSortingOrder(self.gameObject:GetComponentInParent(typeof(CS.UnityEngine.Canvas)))
  NovaAPI.SetCanvasSortingName(self._mapNode.goBubbleRootLeftCanvas, self._panel._sSortingLayerName)
  NovaAPI.SetCanvasSortingName(self._mapNode.goBubbleRootRightCanvas, self._panel._sSortingLayerName)
  NovaAPI.SetCanvasSortingOrder(self._mapNode.goBubbleRootLeftCanvas, sortingOrder + 2)
  NovaAPI.SetCanvasSortingOrder(self._mapNode.goBubbleRootRightCanvas, sortingOrder + 2)
end

function InfinityTowerSeasonLvInfoCtrl:OnDisable()
  self:UnLoadRabbit()
end

function InfinityTowerSeasonLvInfoCtrl:InitLvInfo(nSeasonId, floorData)
  self.nSeasonId = nSeasonId
  self.floorData = floorData
  self.stageData = ConfigTable.GetData("InfinityTowerSeasonStage", floorData.GroupId)
  self.isBoss = self.stageData ~= nil and self.stageData.StageType == GameEnum.ITSeasonStageType.Hard
  self:RefreshName()
  self:RefreshPic()
  self:RefreshActor()
  self:RefreshElements(self._mapNode.info_rtElements, floorData.EET)
  self:RefreshElements(self._mapNode.info_rtAntiElements, floorData.NotEET)
  self:RefreshProgress()
  self:RefreshAffix()
  self:RefreshReward()
end

function InfinityTowerSeasonLvInfoCtrl:RefreshAffix()
  local trGrid = self._mapNode.skillInfoRect:Find("grid")
  local trContent = self._mapNode.skillInfoRect:Find("Viewport/Content")
  trGrid.gameObject:SetActive(false)
  local flData = ConfigTable.GetData("InfinityTowerFloor", self.floorData.FloorId)
  local tbAffixId = flData and flData.AffixId or {}
  local nIndex = 0
  for _, affixId in ipairs(tbAffixId) do
    local affixData = ConfigTable.GetData("InfinityTowerAffix", affixId)
    if affixData ~= nil then
      nIndex = nIndex + 1
      local goItem
      if nIndex > trContent.childCount then
        goItem = instantiate(trGrid.gameObject, trContent)
      else
        goItem = trContent:GetChild(nIndex - 1).gameObject
      end
      goItem:SetActive(true)
      self:SetAffixItem(goItem.transform, affixData)
    end
  end
  for i = nIndex + 1, trContent.childCount do
    trContent:GetChild(i - 1).gameObject:SetActive(false)
  end
end

function InfinityTowerSeasonLvInfoCtrl:SetAffixItem(trItem, affixData)
  local imgIcon = trItem:Find("skillInfoIcon/skillInfoIcon1"):GetComponent("Image")
  local txtName = trItem:Find("skillInfoIcon/imgTitle/skillInfoName1"):GetComponent("TMP_Text")
  local txtDesc = trItem:Find("skillInfoIcon/skillInfoDes1"):GetComponent("TMP_Text")
  if affixData.AffixImage ~= nil and affixData.AffixImage ~= "" then
    self:SetPngSprite(imgIcon, affixData.AffixImage)
  end
  NovaAPI.SetTMPText(txtName, affixData.Name)
  NovaAPI.SetTMPText(txtDesc, UTILS.ParseParamDesc(affixData.Desc, affixData))
end

function InfinityTowerSeasonLvInfoCtrl:RefreshReward()
  self._mapNode.rtRewardBg:SetActive(not self.isBoss)
  if self.isBoss then
    self:RefreshLockChar()
    return
  end
  self._mapNode.LockCharBg:SetActive(false)
  local nStageId = self.floorData.GroupId
  local tbReward = {}
  ForEachTableLine(DataTable.InfinityTowerSeasonStageStarReward, function(rewardData)
    if rewardData.StageId == nStageId then
      tbReward[rewardData.Index] = rewardData
    end
  end)
  local nStar = PlayerData.InfinityTower:GetSeasonFloorStar(self.nSeasonId, self.floorData)
  for i = 1, REWARD_COUNT do
    local reward = tbReward[i]
    local item = self._mapNode.item[i]
    item.gameObject:SetActive(reward ~= nil)
    if reward ~= nil then
      local nItemId = reward.Reward1Tid
      local bReceived = nStar >= reward.StarNeed
      item:SetItem(nItemId, nil, reward.Reward1Qty, nil, bReceived, false, false, true)
      local goItem = item.gameObject
      local btn = goItem:GetComponent("UIButton")
      btn.onClick:RemoveAllListeners()
      btn.onClick:AddListener(function()
        UTILS.ClickItemGridWithTips(nItemId, goItem.transform, false, true, false)
      end)
    end
  end
end

function InfinityTowerSeasonLvInfoCtrl:RefreshLockChar()
  local levelRecord = PlayerData.InfinityTower:GetSeasonLevelRecord(self.nSeasonId, self.floorData.GroupId, self.floorData.Id)
  local tbLockChar = levelRecord and levelRecord.char or {}
  self._mapNode.LockCharBg:SetActive(true)
  for j = 1, LOCK_CHAR_COUNT do
    local trSlot = self._mapNode.lockChar_[j]
    local charInfo = tbLockChar[j]
    local trChar = trSlot:Find("char" .. j)
    local trTeam = trSlot:Find("charTeam" .. j)
    trChar.gameObject:SetActive(charInfo ~= nil)
    trTeam.gameObject:SetActive(charInfo ~= nil)
    trSlot:Find("charTeamEmpty" .. j).gameObject:SetActive(charInfo == nil)
    if charInfo ~= nil then
      local nCharId = charInfo.charId
      local imgItemIcon = trChar:Find("imgIconBg/imgItemIcon_" .. j):GetComponent("Image")
      local imgItemRare = trChar:Find("imgItemRare_" .. j):GetComponent("Image")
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
      local mapChar = ConfigTable.GetData_Character(nCharId)
      if mapChar ~= nil then
        local sFrame = AllEnum.FrameType_New.BoardFrame .. AllEnum.BoardFrameColor[mapChar.Grade]
        self:SetAtlasSprite(imgItemRare, "12_rare", sFrame, true)
      end
      if j == 1 then
        NovaAPI.SetTMPText(trTeam:Find("imgLeader/txtLeader"):GetComponent("TMP_Text"), ConfigTable.GetUIText("Build_Leader"))
      else
        NovaAPI.SetTMPText(trTeam:Find("imgSub/txtSub" .. j - 1):GetComponent("TMP_Text"), ConfigTable.GetUIText("Build_Sub"))
      end
    end
  end
end

function InfinityTowerSeasonLvInfoCtrl:RefreshProgress()
  local levelRecord = PlayerData.InfinityTower:GetSeasonLevelRecord(self.nSeasonId, self.floorData.GroupId, self.floorData.Id)
  local nScore = levelRecord and levelRecord.Score or 0
  NovaAPI.SetTMPText(self._mapNode.txt_Score, tostring(nScore))
  local nCostSeconds = math.floor(levelRecord and tonumber(levelRecord.CostSeconds) or 0)
  NovaAPI.SetTMPText(self._mapNode.txt_Time, string.format("%02d:%02d", math.floor(nCostSeconds / 60), nCostSeconds % 60))
  local nMaxScore = 0
  for i = 1, STAR_COUNT do
    local nStarScore = self.floorData["StarScore" .. i] or 0
    nMaxScore = math.max(nMaxScore, nStarScore)
    self._mapNode.btnNodeItem[i].gameObject:SetActive(0 < nStarScore)
    if 0 < nStarScore then
      local bReach = nScore >= nStarScore
      self._mapNode.btnNodeItem[i].interactable = bReach
      self._mapNode.notSchedule[i]:SetActive(not bReach)
      NovaAPI.SetTMPText(self._mapNode.txtRecordScore[i], FormatKNum(nStarScore))
    end
  end
  local rtNodeList = self._mapNode.btnNodeItem[1].transform.parent:GetComponent("RectTransform")
  CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(rtNodeList)
  local rtFill = self._mapNode.infoRecordProgressFill.rectTransform
  local rtMask = rtFill.parent:GetComponent("RectTransform")
  local rectMask = rtMask.rect
  local nWidth = 0
  local nPrevScore = 0
  for i, node in ipairs(self._mapNode.btnNodeItem) do
    local nStarScore = self.floorData["StarScore" .. i] or 0
    if 0 < nStarScore then
      local nLocalX = rtMask:InverseTransformPoint(node.transform.position).x
      local nStarWidth = math.min(math.max(nLocalX - rectMask.xMin, 0), rectMask.width)
      if nScore < nStarScore then
        local nRate = math.max(0, nScore - nPrevScore) / (nStarScore - nPrevScore)
        nWidth = nWidth + (nStarWidth - nWidth) * nRate
        break
      end
      nWidth = nStarWidth
      nPrevScore = nStarScore
    end
  end
  if 0 < nMaxScore and nScore >= nMaxScore then
    nWidth = rectMask.width
  end
  rtFill.sizeDelta = Vector2(nWidth, rtFill.sizeDelta.y)
  rtFill.anchoredPosition = Vector2((nWidth - rectMask.width) / 2, rtFill.anchoredPosition.y)
end

function InfinityTowerSeasonLvInfoCtrl:RefreshElements(trRoot, tbEET)
  tbEET = tbEET or {}
  trRoot.gameObject:SetActive(0 < #tbEET)
  if #tbEET == 0 then
    return
  end
  local rtElements = trRoot:Find("rtAntiElements")
  for i = 1, rtElements.childCount do
    local imgElement = rtElements:GetChild(i - 1):GetComponent("Image")
    if tbEET[i] ~= nil then
      self:SetAtlasSprite(imgElement, "12_rare", AllEnum.ElementIconType.Icon .. tbEET[i])
    end
    imgElement.gameObject:SetActive(tbEET[i] ~= nil)
  end
end

function InfinityTowerSeasonLvInfoCtrl:RefreshPic()
  self._mapNode.imgSeasonBossPic.gameObject:SetActive(self.isBoss)
  if not self.isBoss then
    return
  end
  local sPath = self.floorData.MonsterImage
  if sPath ~= nil and sPath ~= "" then
    self:SetPngSprite(self._mapNode.imgSeasonBossPic, sPath)
  end
end

function InfinityTowerSeasonLvInfoCtrl:RefreshActor()
  self.bActorShow = not self.isBoss
  self._mapNode.trRoot_L.localScale = self.bActorShow and Vector3.one or Vector3.zero
  self._mapNode.trRoot_R.localScale = self.bActorShow and Vector3.one or Vector3.zero
  if self.bActorShow then
    self:LoadRabbit()
  else
    self:UnLoadRabbit()
  end
end

function InfinityTowerSeasonLvInfoCtrl:LoadRabbit()
  if self.bRabbitLoaded then
    return
  end
  self.bRabbitLoaded = true
  self._mapNode.Actor2DLeft.transform.localScale = self.UseLive2D == true and Vector3.one or Vector3.zero
  self._mapNode.Actor2DRight.transform.localScale = self.UseLive2D == true and Vector3.one or Vector3.zero
  self._mapNode.Actor2DPngL.localScale = self.UseLive2D == true and Vector3.zero or Vector3.one
  self._mapNode.Actor2DPngR.localScale = self.UseLive2D == true and Vector3.zero or Vector3.one
  if self.UseLive2D == true then
    Actor2DManager.SetBoardNPC2D(self:GetPanelId(), self._mapNode.Actor2DLeft, rabbitLeftId, nil, nil, 1)
    Actor2DManager.SetBoardNPC2D(self:GetPanelId(), self._mapNode.Actor2DRight, rabbitRightId, nil, nil, 2)
  else
    Actor2DManager.SetBoardNPC2D_PNG(self._mapNode.Actor2DPngL, self:GetPanelId(), rabbitLeftId)
    Actor2DManager.SetBoardNPC2D_PNG(self._mapNode.Actor2DPngR, self:GetPanelId(), rabbitRightId)
  end
  self:PlayTwoNpcVoice()
end

function InfinityTowerSeasonLvInfoCtrl:UnLoadRabbit()
  if not self.bRabbitLoaded then
    return
  end
  self.bRabbitLoaded = false
  Actor2DManager.UnsetBoardNPC2D(1)
  Actor2DManager.UnsetBoardNPC2D(2)
  BubbleVoiceManager.StopBubbleAnim()
  BubbleVoiceManager.StopBubbleAnim_EX()
  PlayerData.Voice:ClearTimer()
end

function InfinityTowerSeasonLvInfoCtrl:PlayTwoNpcVoice()
  PlayerData.Voice:PlayCharVoice("twin_greet", rabbitLeftId, nil, true)
end

function InfinityTowerSeasonLvInfoCtrl:OnEvent_ShowBubbleVoiceText(nNpcId, nId)
  if not self.bRabbitLoaded then
    return
  end
  local mapVoDirectoryData = ConfigTable.GetData("VoDirectory", nId)
  if mapVoDirectoryData == nil then
    printError("VoDirectory未找到数据id:" .. nId)
    return
  end
  BubbleVoiceManager.PlayFixedBubbleAnim(self._mapNode.goBubbleRootLeft, mapVoDirectoryData.voResource, 1)
  BubbleVoiceManager.PlayFixedBubbleAnim_EX(self._mapNode.goBubbleRootRight, mapVoDirectoryData.voResource)
end

function InfinityTowerSeasonLvInfoCtrl:OnBtnClick_Actor()
  if not self.bRabbitLoaded then
    return
  end
  self:PlayTwoNpcVoice()
end

function InfinityTowerSeasonLvInfoCtrl:RefreshName()
  local sName
  if self.isBoss then
    sName = PlayerData.InfinityTower:GetSeasonBossName(self.floorData.BossId)
  else
    sName = self.stageData and self.stageData.Name
  end
  NovaAPI.SetTMPText(self._mapNode.txtBossName, sName or "")
end

function InfinityTowerSeasonLvInfoCtrl:SetBubbleVisible(bVisible)
  self._mapNode.goBubbleRootLeft:SetActive(bVisible)
  self._mapNode.goBubbleRootRight:SetActive(bVisible)
  if not bVisible then
    BubbleVoiceManager.StopBubbleAnim(true)
    BubbleVoiceManager.StopBubbleAnim_EX(true)
  end
end

function InfinityTowerSeasonLvInfoCtrl:OnBtnClick_MonsterInfo()
  if self.floorData == nil then
    return
  end
  EventManager.Hit("Infinity_Season_ShowMonsterInfo", self.floorData)
end

function InfinityTowerSeasonLvInfoCtrl:OnBtnClick_Go()
  if self.floorData == nil then
    return
  end
  PlayerData.InfinityTower:SetSeasonSelectLevel(self.nSeasonId, self.floorData)
  EventManager.Hit(EventId.OpenPanel, PanelId.RegionBossFormation, AllEnum.RegionBossFormationType.InfinityTower, self.floorData.GroupId, {
    SEASON_TOWER_ID,
    self.floorData.FloorOrder,
    self.nSeasonId
  })
end

return InfinityTowerSeasonLvInfoCtrl
