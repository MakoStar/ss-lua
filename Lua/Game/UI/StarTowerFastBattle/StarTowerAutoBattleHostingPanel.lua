local Panel = class("StarTowerAutoBattleHostingPanel", BasePanel)
Panel._bIsMainPanel = false
Panel._sSortingLayerName = AllEnum.SortingLayerName.UI_Top
Panel._tbDefine = {
  {
    sPrefabPath = "StarTowerFastBattle/StarTowerAutoBattleHostingPopup.prefab",
    sCtrlName = "Game.UI.StarTowerFastBattle.StarTowerAutoBattleHostingCtrl"
  }
}
return Panel
