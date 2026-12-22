local TrainingTeamCtrl = class("TrainingTeamCtrl", BaseCtrl)
TrainingTeamCtrl._mapNodeConfig = {
  txtTime = {sComponentName = "TMP_Text"},
  btn_Settings = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Settings"
  },
  txtTrainingSettings = {
    sComponentName = "TMP_Text",
    sLanguageId = "Training_OpenSettings"
  }
}
TrainingTeamCtrl._mapEventConfig = {
  TrainingSettingsChanged = "UpdateSetting"
}
TrainingTeamCtrl._mapRedDotConfig = {}

function TrainingTeamCtrl:Awake()
end

function TrainingTeamCtrl:OnEnable()
  self:UpdateSetting()
end

function TrainingTeamCtrl:OnDisable()
end

function TrainingTeamCtrl:UpdateSetting()
  if PlayerData.Training:GetTrainingData().nTimeType == AllEnum.TrainingTimeType.Limited then
    NovaAPI.SetTMPText(self._mapNode.txtTime, orderedFormat(ConfigTable.GetUIText("Training_TimeSeconds"), PlayerData.Training:GetTrainingTimeLimit()))
  else
    NovaAPI.SetTMPText(self._mapNode.txtTime, ConfigTable.GetUIText("Training_TimeUnlimited"))
  end
end

function TrainingTeamCtrl:OnBtnClick_Settings()
  EventManager.Hit(EventId.OpenPanel, PanelId.TrainingSettingsPanel)
end

return TrainingTeamCtrl
