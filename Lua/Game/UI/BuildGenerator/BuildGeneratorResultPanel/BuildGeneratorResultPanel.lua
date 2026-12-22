local BuildGeneratorResultPanel = class("BuildGeneratorResultPanel", BasePanel)
BuildGeneratorResultPanel._bIsMainPanel = false
BuildGeneratorResultPanel._tbDefine = {
  {
    sPrefabPath = "BuildFunction/BuildGeneratorRecordRewardPanel.prefab",
    sCtrlName = "Game.UI.BuildGenerator.BuildGeneratorResultPanel.BuildGeneratorResultCtrl"
  }
}

function BuildGeneratorResultPanel:Awake()
end

function BuildGeneratorResultPanel:OnEnable()
end

function BuildGeneratorResultPanel:OnAfterEnter()
end

function BuildGeneratorResultPanel:OnDisable()
end

function BuildGeneratorResultPanel:OnDestroy()
end

function BuildGeneratorResultPanel:OnRelease()
end

return BuildGeneratorResultPanel
