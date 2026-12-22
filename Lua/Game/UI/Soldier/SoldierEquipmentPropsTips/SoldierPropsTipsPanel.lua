local SoldierPropsTipsPanel = class("SoldierPropsTipsPanel", BasePanel)
SoldierPropsTipsPanel._bIsMainPanel = false
SoldierPropsTipsPanel._bAddToBackHistory = false
SoldierPropsTipsPanel._sSortingLayerName = AllEnum.SortingLayerName.UI_Top
SoldierPropsTipsPanel._tbDefine = {
  {
    sPrefabPath = "Soldier/Tips/SoldierPropsTipsPanel.prefab",
    sCtrlName = "Game.UI.Soldier.SoldierEquipmentPropsTips.SoldierPropsTipsCtrl"
  }
}

function SoldierPropsTipsPanel:Awake()
end

function SoldierPropsTipsPanel:OnEnable()
end

function SoldierPropsTipsPanel:OnAfterEnter()
end

function SoldierPropsTipsPanel:OnDisable()
end

function SoldierPropsTipsPanel:OnDestroy()
end

function SoldierPropsTipsPanel:OnRelease()
end

return SoldierPropsTipsPanel
