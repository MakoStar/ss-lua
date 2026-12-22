local PotentialPreselectionEditPanel = class("PotentialPreselectionEditPanel", BasePanel)
local FilterData = require("GameCore.Data.DataClass.FilterData")
PotentialPreselectionEditPanel._tbDefine = {
  {
    sPrefabPath = "PotentialPreselection/PotentialPreselectionEditPanel.prefab",
    sCtrlName = "Game.UI.PotentialPreselection.PotentialPreselectionEditCtrl"
  }
}

function PotentialPreselectionEditPanel:Awake()
  self.nPanelType = 0
  if self._objFilter == nil then
    self._objFilter = FilterData.new()
    self._objFilter:Init()
  end
end

function PotentialPreselectionEditPanel:OnEnable()
end

function PotentialPreselectionEditPanel:OnDisable()
end

function PotentialPreselectionEditPanel:OnDestroy()
end

return PotentialPreselectionEditPanel
