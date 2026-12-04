local InfinityTowerClearBDSeasonPanel = class("InfinityTowerClearBDSeasonPanel", BasePanel)
InfinityTowerClearBDSeasonPanel._bIsMainPanel = false
InfinityTowerClearBDSeasonPanel._tbDefine = {
  {
    sPrefabPath = "InfinityTower/InfinityTowerClearBDSeasonPanel.prefab",
    sCtrlName = "Game.UI.InfinityTower.InfinityTowerClearBDSeasonCtrl"
  }
}

function InfinityTowerClearBDSeasonPanel:Awake()
end

function InfinityTowerClearBDSeasonPanel:OnEnable()
end

function InfinityTowerClearBDSeasonPanel:OnDisable()
end

function InfinityTowerClearBDSeasonPanel:OnDestroy()
end

function InfinityTowerClearBDSeasonPanel:OnRelease()
end

return InfinityTowerClearBDSeasonPanel
