local SoldierEquipmentTips_L2Panel = class("SoldierEquipmentTipsPanel", BasePanel)
SoldierEquipmentTips_L2Panel._bIsMainPanel = false
SoldierEquipmentTips_L2Panel._bAddToBackHistory = false
SoldierEquipmentTips_L2Panel._sSortingLayerName = AllEnum.SortingLayerName.UI_Top
SoldierEquipmentTips_L2Panel._tbDefine = {
  {
    sPrefabPath = "Soldier/Tips/SoldierEquipmentTips_L2Panel.prefab",
    sCtrlName = "Game.UI.Soldier.SoldierEquipmentPropsTips.SoldierEquipmentTipsCtrl"
  }
}
local LayerType = {One = 1, Two = 2}

function SoldierEquipmentTips_L2Panel:Awake()
  local tbParam = self:GetPanelParam()
  if type(tbParam) == "table" and tbParam[5] == nil then
    tbParam[5] = LayerType.Two
  end
end

function SoldierEquipmentTips_L2Panel:OnEnable()
end

function SoldierEquipmentTips_L2Panel:OnAfterEnter()
end

function SoldierEquipmentTips_L2Panel:OnDisable()
end

function SoldierEquipmentTips_L2Panel:OnDestroy()
end

function SoldierEquipmentTips_L2Panel:OnRelease()
end

return SoldierEquipmentTips_L2Panel
