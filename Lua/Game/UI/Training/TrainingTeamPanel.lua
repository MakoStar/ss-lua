local TrainingTeamPanel = class("TrainingTeamPanel", BasePanel)
TrainingTeamPanel._tbDefine = {
  {
    sPrefabPath = "RegionBossFormationEx/RegionBossFormationPanel.prefab",
    sCtrlName = "Game.UI.RegionBossFormationEx.RegionBossFormationCtrl"
  },
  {
    sPrefabPath = "Training/TrainingTeamPanel.prefab",
    sCtrlName = "Game.UI.Training.TrainingTeamCtrl"
  }
}

function TrainingTeamPanel:Awake()
  local nId = PlayerData.RogueBoss:GetRegionBossId()
end

function TrainingTeamPanel:OnEnable()
  local trMask = self._tbObjCtrl[1]._mapNode.goLoadMask.transform
  self.trLoadMaskParent = trMask.parent
  self.nLoadMaskIndex = trMask:GetSiblingIndex()
  trMask:SetParent(self._tbObjCtrl[2].gameObject.transform, false)
  trMask:SetAsLastSibling()
end

function TrainingTeamPanel:OnAfterEnter()
end

function TrainingTeamPanel:OnDisable()
  local trMask = self._tbObjCtrl[1]._mapNode.goLoadMask.transform
  trMask:SetParent(self.trLoadMaskParent, false)
  trMask:SetSiblingIndex(self.nLoadMaskIndex)
  self.trLoadMaskParent = nil
end

function TrainingTeamPanel:OnDestroy()
  if PlayerData.Training then
    PlayerData.Training:SetSelBuildId(0)
  end
end

function TrainingTeamPanel:OnRelease()
end

return TrainingTeamPanel
