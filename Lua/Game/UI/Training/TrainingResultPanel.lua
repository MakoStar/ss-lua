local TrainingResultPanel = class("TrainingResultPanel", BasePanel)
TrainingResultPanel._bAddToBackHistory = false
TrainingResultPanel._tbDefine = {
  {
    sPrefabPath = "Training/TrainingResultPanel.prefab",
    sCtrlName = "Game.UI.Training.TrainingResultCtrl"
  }
}
return TrainingResultPanel
