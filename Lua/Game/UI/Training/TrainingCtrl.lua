local TrainingCtrl = class("TrainingCtrl", BaseCtrl)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
local WARNING_SECONDS = 15
local colorWarning = Color(0.8470588235294118, 0.3137254901960784, 0.32941176470588235, 1)
TrainingCtrl._mapNodeConfig = {
  btnPause = {
    sComponentName = "NaviButton",
    callback = "OnBtnClick_Pause"
  },
  canvasGroup = {
    sNodeName = "----SafeAreaRoot----",
    sComponentName = "CanvasGroup"
  },
  rtChallengeTime = {},
  animatorTime = {
    sNodeName = "rtChallengeTime",
    sComponentName = "Animator"
  },
  TMPChallengeTime = {sComponentName = "TMP_Text"},
  totalDamage = {
    sNodeName = "goSurvivalHarm",
    sComponentName = "NaviButton",
    callback = "OnBtnClick_ToggleHarmList"
  },
  rtHarmList = {},
  ImgArrowUp = {},
  ImgArrowDown = {},
  totalDps = {
    sNodeName = "rtTimeItem1"
  },
  elapsedTime = {
    sNodeName = "rtTimeItem2"
  },
  ItemHarm = {nCount = 3},
  btnCard = {
    sComponentName = "NaviButton",
    callback = "OnBtnClick_BuildDetail"
  },
  btn_SettingsSkill = {
    sComponentName = "NaviButton",
    callback = "OnBtnClick_Settings",
    sAction = "DpadUp",
    sActionIconType = "Dark"
  },
  txtMaxEnergy = {
    sComponentName = "TMP_Text",
    sLanguageId = "Training_MaxEnergy"
  },
  txtRefreshSkill = {
    sComponentName = "TMP_Text",
    sLanguageId = "Training_RefreshSkill"
  },
  txt_Settings = {
    sComponentName = "TMP_Text",
    sLanguageId = "Training_OpenSettings"
  },
  btn_RefreshSkill = {
    sComponentName = "NaviButton",
    callback = "OnBtnClick_RefreshSkill",
    sAction = "DpadLeft",
    sActionIconType = "Dark"
  },
  btn_MaxEnergy = {
    sComponentName = "NaviButton",
    callback = "OnBtnClick_MaxEnergy",
    sAction = "DpadRight",
    sActionIconType = "Dark"
  }
}
TrainingCtrl._mapEventConfig = {
  Training_Time = "OnEvent_Training_Time",
  Training_End = "OnEvent_Training_End",
  LevelStateChanged = "OnEvent_LevelStateChanged",
  SettlementPerformLoadFinish = "OnEvent_SettlementLoaded",
  TrainingRestart = "RestartBattle",
  ADVENTURE_LEVEL_UNLOAD_COMPLETE = "OnEvent_LevelUnloaded",
  InputEnable = "OnEvent_InputEnable"
}
local TRAINING_END_SCENE_ID = 901

local function bindStat(tr, sTitle)
  NovaAPI.SetTMPText(tr:Find("txtHarmTitle"):GetComponent("TMP_Text"), sTitle)
  return tr:Find("txtHarmNum"):GetComponent("TMP_Text")
end

function TrainingCtrl:Awake()
  self.tbChar = self:GetPanelParam()[1]
  local node = self._mapNode
  self.colorTimeNormal = node.TMPChallengeTime.color
  self.txtTotalDamage = bindStat(node.totalDamage.transform:Find("AnimRoot"), ConfigTable.GetUIText("Hud_Total_Damage"))
  self.txtTotalDps = bindStat(node.totalDps.transform, "DPS")
  self.txtElapsedTime = bindStat(node.elapsedTime.transform, ConfigTable.GetUIText("MainBattle_Time"))
  self.tbCharDamage = {}
  for i, go in ipairs(node.ItemHarm) do
    local id = self.tbChar[i]
    go:SetActive(id ~= nil and 0 < id)
    if id and 0 < id then
      local tr = go.transform
      self.tbCharDamage[i] = tr:Find("txtCharDps"):GetComponent("TMP_Text")
      local cfg = ConfigTable.GetData_Character(id)
      local char = PlayerData.Char:GetCharDataByTid(id)
      local skinId = PlayerData.Build:GetBattleCharSkinId(id)
      local skin = ConfigTable.GetData_CharacterSkin(skinId) or ConfigTable.GetData_CharacterSkin(cfg.DefaultSkinId)
      local head = tr:Find("tcChar/t_char_head_01")
      self:SetPngSprite(head:Find("imgIconBg/imgItemIcon"):GetComponent("Image"), skin.Icon, AllEnum.CharHeadIconSurfix.XXL)
      self:SetAtlasSprite(head:Find("imgItemRare"):GetComponent("Image"), "12_rare", AllEnum.FrameType_New.BoardFrame .. AllEnum.BoardFrameColor[cfg.Grade], true)
      NovaAPI.SetTMPText(tr:Find("tcChar/imgRankBg/txtRank"):GetComponent("TMP_Text"), char.nLevel)
      NovaAPI.SetTMPText(tr:Find("txtDamageTitle"):GetComponent("TMP_Text"), cfg.Name)
      local role = tr:Find(i == 1 and "t_team_leader/imgLeader/txtLeader" or "t_team_sub/imgSub/txtSubCn")
      NovaAPI.SetTMPText(role:GetComponent("TMP_Text"), ConfigTable.GetUIText(i == 1 and "Build_Leader" or "Build_Sub"))
    end
  end
end

function TrainingCtrl:OnEnable()
  GamepadUIManager.AddGamepadUINode("BattleMenu", self:GetGamepadUINode())
  self:InitData()
end

function TrainingCtrl:SetHarmListExpanded(bExpanded)
  local node = self._mapNode
  node.rtHarmList:SetActive(bExpanded)
  node.ImgArrowUp:SetActive(bExpanded)
  node.ImgArrowDown:SetActive(not bExpanded)
end

function TrainingCtrl:InitData()
  self:SetHarmListExpanded(true)
  self.nLastWarningSecond = nil
  self.nTime = 0
  self.nDamage = 0
  local training = PlayerData.Training
  self.nTimeout = training:GetTrainingData().nTimeType == AllEnum.TrainingTimeType.Limited and training:GetTrainingTimeLimit() or 0
  self._mapNode.rtChallengeTime:SetActive(0 < self.nTimeout)
  if 0 < self.nTimeout then
    NovaAPI.SetTMPColor(self._mapNode.TMPChallengeTime, self.colorTimeNormal)
    self._mapNode.animatorTime:Play("BossChallengeTime_in", 0, 0)
  end
  for _, txt in pairs(self.tbCharDamage) do
    NovaAPI.SetTMPText(txt, "0")
  end
  NovaAPI.SetTMPText(self.txtTotalDamage, "0")
  NovaAPI.SetTMPText(self.txtTotalDps, "0")
  self:UpdateTimeValue()
end

function TrainingCtrl:UpdateTimeValue()
  NovaAPI.SetTMPText(self.txtElapsedTime, PlayerData.Training:FormatBattleTime(self.nTime))
  if self.nTimeout > 0 then
    local remaining = math.max(0, self.nTimeout - self.nTime)
    local txt = self._mapNode.TMPChallengeTime
    NovaAPI.SetTMPText(txt, PlayerData.Training:FormatBattleTime(remaining))
    if remaining <= WARNING_SECONDS and remaining ~= self.nLastWarningSecond then
      self.nLastWarningSecond = remaining
      NovaAPI.SetTMPColor(txt, colorWarning)
      self._mapNode.animatorTime:Play("BossChallengeTime_show", 0, 0)
    end
  end
end

local function canUseBattleInput(self)
  return not self.bSettling and not self.bRestarting and self._mapNode.canvasGroup.interactable and GamepadUIManager.GetCurUIName() == "BattleMenu"
end

function TrainingCtrl:OnBtnClick_ToggleHarmList()
  if not canUseBattleInput(self) then
    return
  end
  self:SetHarmListExpanded(not self._mapNode.rtHarmList.activeSelf)
end

function TrainingCtrl:OnBtnClick_BuildDetail()
  if not canUseBattleInput(self) then
    return
  end
  local mapBuild = PlayerData.Training.mapBuildData
  if not mapBuild or not mapBuild.bDetail then
    return
  end
  EventManager.Hit(EventId.OpenPanel, PanelId.TrainingBuildDetailPanel, mapBuild)
end

function TrainingCtrl:OnBtnClick_Settings()
  if not canUseBattleInput(self) then
    return
  end
  EventManager.Hit(EventId.OpenPanel, PanelId.TrainingSettingsPanel, function()
    self:RestartBattle()
  end)
end

function TrainingCtrl:RestartBattle()
  if self.bSettling or self.bRestarting then
    return
  end
  self.bRestarting = true
  CS.AdventureModuleHelper.LevelStateChanged(false)
end

function TrainingCtrl:OnEvent_LevelUnloaded()
  if self.bSettling then
    local sScene = ConfigTable.GetData("EndSceneType", TRAINING_END_SCENE_ID).EndSceneName
    CS.AdventureModuleHelper.PlaySettlementPerform(sScene, "", self.tbResultSkin, nil)
    return
  end
  if not self.bRestarting then
    return
  end
  EventManager.Hit("InputEnable", false)
  CS.AdventureModuleHelper.ClearCharacterDamageRecord(false)
  PlayerData.Training:ConfigureLevel()
  PlayerData.Training:ApplyBattleBuild()
  self:InitData()
  self.bRestarting = false
end

function TrainingCtrl:OnBtnClick_Pause()
  if not canUseBattleInput(self) then
    return
  end
  EventManager.Hit("TrainingPause", self.nTime, UTILS.GetCharDamageResult(self.tbChar))
end

function TrainingCtrl:OnBtnClick_RefreshSkill()
  if not canUseBattleInput(self) then
    return
  end
  NovaAPI.DispatchEventWithData("Training_SkillCdClick", nil, nil)
end

function TrainingCtrl:OnBtnClick_MaxEnergy()
  if not canUseBattleInput(self) then
    return
  end
  NovaAPI.DispatchEventWithData("Training_EnergyClick", nil, nil)
end

function TrainingCtrl:OnEvent_Training_Time(nTime)
  if self.bSettling or self.bRestarting then
    return
  end
  self.nTime = nTime
  self.nDamage = 0
  for i, data in ipairs(UTILS.GetCharDamageResult(self.tbChar)) do
    self.nDamage = self.nDamage + data.nDamage
    if self.tbCharDamage[i] then
      NovaAPI.SetTMPText(self.tbCharDamage[i], PlayerData.Training:FormatStat(data.nDamage))
    end
  end
  NovaAPI.SetTMPText(self.txtTotalDamage, PlayerData.Training:FormatStat(self.nDamage))
  NovaAPI.SetTMPText(self.txtTotalDps, PlayerData.Training:FormatDps(self.nDamage, nTime))
  self:UpdateTimeValue()
  if 0 < self.nTimeout and nTime >= self.nTimeout then
    self:BeginSettlement(self.nTimeout, false)
  end
end

function TrainingCtrl:OnEvent_Training_End(nTime)
  self:BeginSettlement(nTime or self.nTime, nTime ~= nil)
end

function TrainingCtrl:BeginSettlement(nTime, bWaitForLevelState)
  if self.bSettling or self.bRestarting then
    return
  end
  self.bSettling = true
  self.nTime = nTime
  self.nDamage = 0
  self.tbResultSkin = {}
  for _, data in ipairs(UTILS.GetCharDamageResult(self.tbChar)) do
    self.nDamage = self.nDamage + data.nDamage
    table.insert(self.tbResultSkin, data.nSkinId)
  end
  PlayerData.Training:FinishLevel()
  EventManager.Hit(EventId.OpenPanel, PanelId.BattleResultMask)
  if not bWaitForLevelState then
    self:OnEvent_LevelStateChanged()
  end
end

function TrainingCtrl:OnEvent_LevelStateChanged()
  if not self.bSettling or self.bEndingLevel then
    return
  end
  self.bEndingLevel = true
  CS.AdventureModuleHelper.LevelStateChanged(true)
end

function TrainingCtrl:OnEvent_SettlementLoaded()
  if not self.bEndingLevel then
    return
  end
  self.bEndingLevel = false
  EventManager.Hit(EventId.ClosePanel, PanelId.Hud)
  EventManager.Hit(EventId.OpenPanel, PanelId.TrainingResultPanel, self.nTime, self.nDamage, self.tbChar)
end

function TrainingCtrl:OnEvent_InputEnable(bEnable, bEnableByTrans)
  if bEnableByTrans then
    if bEnable and not self.bBattleInputEnabled then
      return
    end
  else
    self.bBattleInputEnabled = bEnable
  end
  NovaAPI.SetCanvasGroupAlpha(self._mapNode.canvasGroup, bEnable == true and 1 or 0)
  NovaAPI.SetCanvasGroupInteractable(self._mapNode.canvasGroup, bEnable == true)
  NovaAPI.SetCanvasGroupBlocksRaycasts(self._mapNode.canvasGroup, bEnable == true)
end

return TrainingCtrl
