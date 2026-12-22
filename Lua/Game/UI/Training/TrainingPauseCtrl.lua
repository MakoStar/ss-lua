local TrainingPauseCtrl = class("TrainingPauseCtrl", BaseCtrl)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
TrainingPauseCtrl._mapNodeConfig = {
  goBlur = {
    sNodeName = "t_fullscreen_blur_black"
  },
  aniBlur = {
    sNodeName = "t_fullscreen_blur_black",
    sComponentName = "Animator"
  },
  PauseWindow = {},
  aniWindow = {
    sNodeName = "PauseWindow",
    sComponentName = "Animator"
  },
  snapshot = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Continue"
  },
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Continue"
  },
  btnBack = {
    sComponentName = "NaviButton",
    callback = "OnBtnClick_Continue",
    sAction = "Back",
    sActionIconType = "Dark"
  },
  btnRestart = {
    sNodeName = "btnGiveUp",
    sComponentName = "NaviButton",
    callback = "OnBtnClick_Restart",
    sAction = "ScoreBossRetry",
    sActionIconType = "Dark"
  },
  btnSettings = {
    sComponentName = "NaviButton",
    callback = "OnBtnClick_Settings",
    sAction = "Settings"
  },
  btnExit = {
    sNodeName = "btnPopSkill",
    sComponentName = "NaviButton",
    callback = "OnBtnClick_Exit",
    sAction = "Giveup"
  },
  ActionBar = {
    sCtrlName = "Game.UI.ActionBar.ActionBarCtrl"
  },
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Training_PauseTitle"
  },
  txtSubTitle1 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Training_ElapsedTime"
  },
  txtSubTitle2 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Training_DamageStats"
  },
  txtTime = {sComponentName = "TMP_Text"},
  imgDetails = {nCount = 2},
  goChar = {
    nCount = 3,
    sNodeName = "btnChar",
    sCtrlName = "Game.UI.TemplateEx.TemplateCharCtrl"
  },
  txtLeader = {
    sComponentName = "TMP_Text",
    sLanguageId = "Build_Leader"
  },
  txtSub = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Build_Sub"
  },
  txtBack = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Training_Continue"
  },
  txtRestart = {
    sNodeName = "txtGiveUp",
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Training_RestartBattle"
  },
  txtBtnSettings = {
    sComponentName = "TMP_Text",
    sLanguageId = "Training_SettingsTitle"
  },
  txtExit = {
    sNodeName = "txtBtnSkill",
    sComponentName = "TMP_Text",
    sLanguageId = "Training_EndTraining"
  }
}
TrainingPauseCtrl._mapEventConfig = {
  TrainingPause = "OnEvent_TrainingPause"
}

function TrainingPauseCtrl:Awake()
  local node = self._mapNode
  node.goBlur:SetActive(false)
  node.PauseWindow:SetActive(false)
  self.tbStatValue = {}
  for i, go in ipairs(node.imgDetails) do
    local txtTitle = go.transform:Find("txtHarmTitle"):GetComponent("TMP_Text")
    NovaAPI.SetTMPText(txtTitle, ConfigTable.GetUIText(i == 1 and "Training_TotalDamage" or "Training_Dps"))
    self.tbStatValue[i] = go.transform:Find("txtHarmNum"):GetComponent("TMP_Text")
  end
  self.tbCharDamageText = {}
  for i, ctrl in ipairs(node.goChar) do
    self.tbCharDamageText[i] = ctrl.gameObject.transform:Find("AnimRoot/txtNum"):GetComponent("TMP_Text")
  end
  node.ActionBar:InitActionBar({
    {
      sAction = "Giveup",
      sLang = "Training_EndTraining"
    },
    {
      sAction = "Settings",
      sLang = "Training_SettingsTitle"
    }
  })
end

local function formatDamage(nValue)
  if nValue < 1000000000 then
    return FormatWithCommas(nValue)
  end
  return FormatWithCommas(string.format("%.1f", math.min(nValue // 100000, 9999999) / 10)) .. "M"
end

function TrainingPauseCtrl:Refresh(nTime, tbDamage)
  local node = self._mapNode
  local nTotal = 0
  for i, ctrl in ipairs(node.goChar) do
    local data = tbDamage[i]
    ctrl.gameObject:SetActive(data ~= nil)
    if data then
      ctrl:SetChar(data.nCharId, false, false, nil, nil)
      NovaAPI.SetTMPText(self.tbCharDamageText[i], formatDamage(data.nDamage))
      nTotal = nTotal + data.nDamage
    end
  end
  local nDps = 0 < nTime and nTotal // nTime or 0
  NovaAPI.SetTMPText(node.txtTime, PlayerData.Training:FormatBattleTime(nTime))
  NovaAPI.SetTMPText(self.tbStatValue[1], formatDamage(nTotal))
  NovaAPI.SetTMPText(self.tbStatValue[2], formatDamage(nDps))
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

function TrainingPauseCtrl:OnEvent_TrainingPause(nTime, tbDamage)
  if self.bPaused or self.bLeaving then
    return
  end
  self:Refresh(nTime, tbDamage)
  self.bPaused = true
  PanelManager.InputDisable()
  EventManager.Hit(EventId.BattleDashboardVisible, false)
  GamepadUIManager.EnableGamepadUI("TrainingPauseCtrl", self:GetGamepadUINode())
  local node = self._mapNode
  node.goBlur:SetActive(true)
  node.aniBlur:Play("t_in", 0, 0)
  self.coTransition = cs_coroutine.start(function()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    node.PauseWindow:SetActive(true)
    node.aniWindow:Play("t_window_04_t_in", 0, 0)
    waitWindowAnimation(node.aniWindow, "t_window_04_t_in")
    self.coTransition = nil
  end)
end

function TrainingPauseCtrl:ReleasePause()
  if not self.bPaused then
    return
  end
  self.bPaused = false
  self._mapNode.PauseWindow:SetActive(false)
  self._mapNode.goBlur:SetActive(false)
  GamepadUIManager.DisableGamepadUI("TrainingPauseCtrl")
  EventManager.Hit(EventId.BattleDashboardVisible, true)
  PanelManager.InputEnable()
end

local function canUsePauseInput(self)
  return self.bPaused and not self.coTransition and GamepadUIManager.GetCurUIName() == "TrainingPauseCtrl"
end

function TrainingPauseCtrl:ClosePause(sAction)
  if not canUsePauseInput(self) then
    return
  end
  local node = self._mapNode
  node.aniWindow:Play("t_window_04_t_out", 0, 0)
  node.aniBlur:Play("t_out", 0, 1)
  self.coTransition = cs_coroutine.start(function()
    waitWindowAnimation(node.aniWindow, "t_window_04_t_out")
    self.coTransition = nil
    self.bLeaving = sAction == "Exit"
    self:ReleasePause()
    if self.bLeaving then
      EventManager.Hit("Training_End")
    elseif sAction == "Restart" then
      EventManager.Hit("TrainingRestart")
    end
  end)
end

function TrainingPauseCtrl:OnBtnClick_Continue()
  self:ClosePause()
end

function TrainingPauseCtrl:OnBtnClick_Exit()
  self:ClosePause("Exit")
end

function TrainingPauseCtrl:OnBtnClick_Settings()
  if canUsePauseInput(self) then
    EventManager.Hit(EventId.OpenPanel, PanelId.BattleSettings)
  end
end

function TrainingPauseCtrl:OnBtnClick_Restart()
  self:ClosePause("Restart")
end

function TrainingPauseCtrl:OnDisable()
  if self.coTransition then
    cs_coroutine.stop(self.coTransition)
    self.coTransition = nil
  end
  self:ReleasePause()
end

return TrainingPauseCtrl
