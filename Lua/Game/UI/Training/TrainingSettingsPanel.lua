local TrainingSettingsPanel = class("TrainingSettingsPanel", BasePanel)
TrainingSettingsPanel._bIsMainPanel = false
TrainingSettingsPanel._tbDefine = {
  {
    sPrefabPath = "Training/TrainingSettingsPanel.prefab",
    sCtrlName = "Game.UI.Training.TrainingSettingsCtrl"
  }
}
return TrainingSettingsPanel
