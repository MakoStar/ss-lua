local SoldierEquipmentTipsPanel = class("SoldierEquipmentTipsPanel", BasePanel)
SoldierEquipmentTipsPanel._bIsMainPanel = false
SoldierEquipmentTipsPanel._bAddToBackHistory = false
SoldierEquipmentTipsPanel._sSortingLayerName = AllEnum.SortingLayerName.UI_Top
SoldierEquipmentTipsPanel._tbDefine = {
  {
    sPrefabPath = "Soldier/Tips/SoldierEquipmentTipsPanel.prefab",
    sCtrlName = "Game.UI.Soldier.SoldierEquipmentPropsTips.SoldierEquipmentTipsCtrl"
  }
}
local LayerType = {One = 1, Two = 2}

function SoldierEquipmentTipsPanel:Awake()
  local tbParam = self:GetPanelParam()
  if type(tbParam) == "table" and tbParam[5] == nil then
    tbParam[5] = LayerType.One
  end
end

function SoldierEquipmentTipsPanel:OnEnable()
end

function SoldierEquipmentTipsPanel:OnAfterEnter()
end

function SoldierEquipmentTipsPanel:OnDisable()
end

function SoldierEquipmentTipsPanel:OnDestroy()
end

function SoldierEquipmentTipsPanel:OnRelease()
end

return SoldierEquipmentTipsPanel
