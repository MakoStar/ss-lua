local SoldierBasicPropsTipsPanel = class("SoldierBasicPropsTipsPanel", BasePanel)
SoldierBasicPropsTipsPanel._bIsMainPanel = false
SoldierBasicPropsTipsPanel._bAddToBackHistory = false
SoldierBasicPropsTipsPanel._sSortingLayerName = AllEnum.SortingLayerName.UI_Top
SoldierBasicPropsTipsPanel._tbDefine = {
  {
    sPrefabPath = "Soldier/Tips/SoldierBasicPropsTipsPanel.prefab",
    sCtrlName = "Game.UI.Soldier.SoldierEquipmentPropsTips.SoldierBasicPropsTipsCtrl"
  }
}

function SoldierBasicPropsTipsPanel:Awake()
end

function SoldierBasicPropsTipsPanel:OnEnable()
end

function SoldierBasicPropsTipsPanel:OnAfterEnter()
end

function SoldierBasicPropsTipsPanel:OnDisable()
end

function SoldierBasicPropsTipsPanel:OnDestroy()
end

function SoldierBasicPropsTipsPanel:OnRelease()
end

return SoldierBasicPropsTipsPanel
