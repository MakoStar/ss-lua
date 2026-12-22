local TrainingBuildDetailPanel = class("TrainingBuildDetailPanel", BasePanel)
TrainingBuildDetailPanel._bIsMainPanel = false
TrainingBuildDetailPanel._tbDefine = {
  {
    sPrefabPath = "Training/TrainingBuildDetailPanel.prefab",
    sCtrlName = "Game.UI.Training.TrainingBuildDetailCtrl"
  }
}
return TrainingBuildDetailPanel
