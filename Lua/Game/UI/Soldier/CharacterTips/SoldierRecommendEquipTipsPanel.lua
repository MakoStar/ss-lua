local SoldierRecommendEquipTipsPanel = class("SoldierRecommendEquipTipsPanel", BasePanel)
SoldierRecommendEquipTipsPanel._bIsMainPanel = false
SoldierRecommendEquipTipsPanel._bAddToBackHistory = false
SoldierRecommendEquipTipsPanel._sSortingLayerName = AllEnum.SortingLayerName.UI_Top
SoldierRecommendEquipTipsPanel._tbDefine = {
  {
    sPrefabPath = "Soldier/Tips/SoldierRecommendEquipTipsPanel.prefab",
    sCtrlName = "Game.UI.Soldier.CharacterTips.SoldierRecommendEquipTipsCtrl"
  }
}

function SoldierRecommendEquipTipsPanel:Awake()
end

function SoldierRecommendEquipTipsPanel:OnEnable()
end

function SoldierRecommendEquipTipsPanel:OnAfterEnter()
end

function SoldierRecommendEquipTipsPanel:OnDisable()
end

function SoldierRecommendEquipTipsPanel:OnDestroy()
end

function SoldierRecommendEquipTipsPanel:OnRelease()
end

return SoldierRecommendEquipTipsPanel
