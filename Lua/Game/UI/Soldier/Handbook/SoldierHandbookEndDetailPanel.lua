local SoldierHandbookEndDetailPanel = class("SoldierHandbookEndDetailPanel", BasePanel)
SoldierHandbookEndDetailPanel._bIsMainPanel = false
SoldierHandbookEndDetailPanel._sSortingLayerName = AllEnum.SortingLayerName.UI
SoldierHandbookEndDetailPanel._tbDefine = {
  {
    sPrefabPath = "Soldier/SoldierEndEventPanel.prefab",
    sCtrlName = "Game.UI.Soldier.Handbook.SoldierHandbookEndDetailCtrl"
  }
}

function SoldierHandbookEndDetailPanel:Awake()
end

function SoldierHandbookEndDetailPanel:OnEnable()
end

function SoldierHandbookEndDetailPanel:OnAfterEnter()
end

function SoldierHandbookEndDetailPanel:OnDisable()
end

function SoldierHandbookEndDetailPanel:OnDestroy()
end

function SoldierHandbookEndDetailPanel:OnRelease()
end

return SoldierHandbookEndDetailPanel
