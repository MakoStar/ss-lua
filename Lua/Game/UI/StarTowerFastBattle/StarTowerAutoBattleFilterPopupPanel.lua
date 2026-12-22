local Panel = class("StarTowerAutoBattleFilterPopupPanel", BasePanel)
Panel._bIsMainPanel = false
Panel._tbDefine = {
  {
    sPrefabPath = "StarTowerFastBattle/StarTowerAutoBattleFilterPopupPanel.prefab",
    sCtrlName = "Game.UI.StarTowerFastBattle.StarTowerAutoBattleFilterPopupCtrl"
  }
}
return Panel
