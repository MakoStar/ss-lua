local TrainingSettingsCtrl = class("TrainingSettingsCtrl", BaseCtrl)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
TrainingSettingsCtrl._mapNodeConfig = {
  goBlur = {
    sNodeName = "t_fullscreen_blur_black"
  },
  SettingsWindow = {},
  aniWindow = {
    sNodeName = "SettingsWindow",
    sComponentName = "Animator"
  },
  snapshot = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  btnCancel = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  btnConfirm = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Confirm"
  },
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Training_SettingsTitle"
  },
  txtGiveUp = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Training_SettingsCancel"
  },
  txtBack = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Training_SettingsConfirm"
  },
  txtAction = {sComponentName = "TMP_Text"},
  Option1 = {},
  Option2 = {},
  btnSelectLevel = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Level"
  },
  txtLevelName = {sComponentName = "TMP_Text"},
  btnChoose = {
    nCount = 2,
    sComponentName = "UIButton",
    callback = "OnBtnClick_Time"
  },
  txtChoose = {nCount = 2, sComponentName = "TMP_Text"},
  autoEnergySwitch = {
    sNodeName = "Option3",
    sCtrlName = "Game.UI.Settings.OptionSwitchCtrl"
  },
  autoCooldownSwitch = {
    sNodeName = "Option4",
    sCtrlName = "Game.UI.Settings.OptionSwitchCtrl"
  }
}

function TrainingSettingsCtrl:Awake()
  local node = self._mapNode
  node.SettingsWindow:SetActive(false)
  self.txtLevelTitle = node.Option1.transform:Find("txtOptionTitle1"):GetComponent("TMP_Text")
  self.txtTimeTitle = node.Option2.transform:Find("txtOptionTitle1"):GetComponent("TMP_Text")
  self.tbCheckmark = {}
  for i, btn in ipairs(node.btnChoose) do
    self.tbCheckmark[i] = btn.transform:Find("Background/Checkmark1"):GetComponent("Animator")
  end
end

function TrainingSettingsCtrl:SetTransitionInputBlocked(bBlocked)
  if self.bTransitionInputBlocked == true == bBlocked then
    return
  end
  self.bTransitionInputBlocked = bBlocked
  EventManager.Hit(EventId.BlockInput, bBlocked)
end

local function waitWindowAnimation(aniWindow, sState)
  local wait = CS.UnityEngine.WaitForEndOfFrame()
  repeat
    coroutine.yield(wait)
    local state = aniWindow:GetCurrentAnimatorStateInfo(0)
    if not state:IsName(sState) or state.normalizedTime >= 1 then
      return
    end
  until false
end

function TrainingSettingsCtrl:OnEnable()
  local params = self:GetPanelParam()
  self.onBattleConfirm = params and params[1]
  if self.onBattleConfirm then
    PanelManager.InputDisable()
    GamepadUIManager.EnableGamepadUI("TrainingSettingsCtrl", self:GetGamepadUINode(), nil, true)
  end
  self.bChanged = false
  local data = PlayerData.Training:GetTrainingData()
  self.trainingSettingData = {
    nLevelId = data.nLevelId,
    nTimeType = data.nTimeType,
    bAutoSkill = data.bAutoSkill,
    bMaxEnergy = data.bMaxEnergy
  }
  local draft = self.trainingSettingData
  self.tbLevelData = {}
  ForEachTableLine(ConfigTable.Get("TrainingLevel"), function(level)
    table.insert(self.tbLevelData, level)
  end)
  table.sort(self.tbLevelData, function(a, b)
    return a.Id < b.Id
  end)
  for i, level in ipairs(self.tbLevelData) do
    if level.Id == draft.nLevelId then
      self.nLevelIndex = i
      NovaAPI.SetTMPText(self._mapNode.txtLevelName, level.Name)
      break
    end
  end
  local node = self._mapNode
  NovaAPI.SetTMPText(node.txtChoose[1], ConfigTable.GetUIText("Training_TimeUnlimited"))
  NovaAPI.SetTMPText(node.txtChoose[2], orderedFormat(ConfigTable.GetUIText("Training_TimeSeconds"), PlayerData.Training:GetTrainingTimeLimit()))
  NovaAPI.SetTMPText(self.txtLevelTitle, ConfigTable.GetUIText("Training_SettingsLevel"))
  NovaAPI.SetTMPText(self.txtTimeTitle, ConfigTable.GetUIText("Training_SettingsTime"))
  node.autoEnergySwitch:SetText(ConfigTable.GetUIText("Training_SettingsAutoEnergy"))
  node.autoEnergySwitch:Init(function(bOn)
    draft.bMaxEnergy = bOn
  end, draft.bMaxEnergy)
  node.autoCooldownSwitch:SetText(ConfigTable.GetUIText("Training_SettingsAutoCooldown"))
  node.autoCooldownSwitch:Init(function(bOn)
    draft.bAutoSkill = bOn
  end, draft.bAutoSkill)
  self:SetTransitionInputBlocked(true)
  node.goBlur:SetActive(true)
  self.coTransition = cs_coroutine.start(function()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    node.SettingsWindow:SetActive(true)
    node.aniWindow:Play("t_window_04_t_in", 0, 0)
    self:RefreshTimeChoice()
    waitWindowAnimation(node.aniWindow, "t_window_04_t_in")
    self.coTransition = nil
    self:SetTransitionInputBlocked(false)
  end)
end

function TrainingSettingsCtrl:RefreshTimeChoice()
  local nSelected = self.trainingSettingData.nTimeType == AllEnum.TrainingTimeType.Limited and 2 or 1
  for i, ani in ipairs(self.tbCheckmark) do
    ani:Play(i == nSelected and "checkmark_in" or "checkmark_out", 0, 1)
  end
end

function TrainingSettingsCtrl:OnBtnClick_Time(_, nIndex)
  if self.bTransitionInputBlocked then
    return
  end
  self.trainingSettingData.nTimeType = nIndex == 2 and AllEnum.TrainingTimeType.Limited or AllEnum.TrainingTimeType.Unlimited
  self:RefreshTimeChoice()
end

function TrainingSettingsCtrl:OnBtnClick_Level()
  if self.bTransitionInputBlocked or #self.tbLevelData == 0 then
    return
  end
  self.nLevelIndex = (self.nLevelIndex or 0) % #self.tbLevelData + 1
  local level = self.tbLevelData[self.nLevelIndex]
  self.trainingSettingData.nLevelId = level.Id
  NovaAPI.SetTMPText(self._mapNode.txtLevelName, level.Name)
end

function TrainingSettingsCtrl:OnBtnClick_Confirm()
  if self.bTransitionInputBlocked then
    return
  end
  local draft = self.trainingSettingData
  local old = PlayerData.Training:GetTrainingData()
  self.bChanged = draft.nLevelId ~= old.nLevelId or draft.nTimeType ~= old.nTimeType or draft.bAutoSkill ~= old.bAutoSkill or draft.bMaxEnergy ~= old.bMaxEnergy
  PlayerData.Training:SetTrainingData(draft.nLevelId, draft.nTimeType, draft.bAutoSkill, draft.bMaxEnergy)
  EventManager.Hit("TrainingSettingsChanged")
  self:OnBtnClick_Close()
end

function TrainingSettingsCtrl:OnBtnClick_Close()
  if self.bTransitionInputBlocked then
    return
  end
  self:SetTransitionInputBlocked(true)
  self._mapNode.autoEnergySwitch:SetEnable(false)
  self._mapNode.autoCooldownSwitch:SetEnable(false)
  local aniWindow = self._mapNode.aniWindow
  aniWindow:Play("t_window_04_t_out", 0, 0)
  self.coTransition = cs_coroutine.start(function()
    waitWindowAnimation(aniWindow, "t_window_04_t_out")
    self.coTransition = nil
    local onConfirm = self.bChanged and self.onBattleConfirm
    EventManager.Hit(EventId.ClosePanel, PanelId.TrainingSettingsPanel)
    if onConfirm then
      onConfirm()
    end
  end)
end

function TrainingSettingsCtrl:OnDisable()
  if self.onBattleConfirm then
    self.onBattleConfirm = nil
    GamepadUIManager.DisableGamepadUI("TrainingSettingsCtrl")
    PanelManager.InputEnable()
  end
  if self.coTransition then
    cs_coroutine.stop(self.coTransition)
    self.coTransition = nil
  end
  self:SetTransitionInputBlocked(false)
end

return TrainingSettingsCtrl
