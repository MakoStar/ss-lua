local InfinityTowerReplaceBDSeasonPanel = class("InfinityTowerReplaceBDSeasonPanel", BasePanel)
InfinityTowerReplaceBDSeasonPanel._bIsMainPanel = false
InfinityTowerReplaceBDSeasonPanel._tbDefine = {
  {
    sPrefabPath = "InfinityTower/InfinityTowerReplaceBDSeasonPanel.prefab",
    sCtrlName = "Game.UI.InfinityTower.InfinityTowerReplaceBDSeasonCtrl"
  }
}

function InfinityTowerReplaceBDSeasonPanel:Awake()
end

function InfinityTowerReplaceBDSeasonPanel:OnEnable()
end

function InfinityTowerReplaceBDSeasonPanel:OnDisable()
end

function InfinityTowerReplaceBDSeasonPanel:OnDestroy()
end

function InfinityTowerReplaceBDSeasonPanel:OnRelease()
end

return InfinityTowerReplaceBDSeasonPanel
