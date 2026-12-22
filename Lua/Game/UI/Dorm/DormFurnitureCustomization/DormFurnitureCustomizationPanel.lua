local DormFurnitureCustomizationPanel = class("DormFurnitureCustomizationPanel", BasePanel)
DormFurnitureCustomizationPanel._bIsMainPanel = false
DormFurnitureCustomizationPanel._tbDefine = {
  {
    sPrefabPath = "Dorm/DormFurnitureCustomizationPanel.prefab",
    sCtrlName = "Game.UI.Dorm.DormFurnitureCustomization.DormFurnitureCustomizationCtrl"
  }
}

function DormFurnitureCustomizationPanel:Awake()
end

function DormFurnitureCustomizationPanel:OnEnable()
end

function DormFurnitureCustomizationPanel:OnAfterEnter()
end

function DormFurnitureCustomizationPanel:OnDisable()
end

function DormFurnitureCustomizationPanel:OnDestroy()
end

function DormFurnitureCustomizationPanel:OnRelease()
end

return DormFurnitureCustomizationPanel
