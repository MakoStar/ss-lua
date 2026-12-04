local DiscAdvanceFastPanel = class("DiscAdvanceFastPanel", BasePanel)
DiscAdvanceFastPanel._bIsMainPanel = false
DiscAdvanceFastPanel._tbDefine = {
  {
    sPrefabPath = "Disc/DiscAdvanceFastPanel.prefab",
    sCtrlName = "Game.UI.Disc.DiscAdvanceFastCtrl"
  }
}

function DiscAdvanceFastPanel:Awake()
end

function DiscAdvanceFastPanel:OnEnable()
end

function DiscAdvanceFastPanel:OnDisable()
end

function DiscAdvanceFastPanel:OnDestroy()
end

return DiscAdvanceFastPanel
