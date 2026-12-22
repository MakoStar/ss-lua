local TrainingCharacterDetailPanel = class("TrainingCharacterDetailPanel", BasePanel)
TrainingCharacterDetailPanel._bIsMainPanel = false
TrainingCharacterDetailPanel._tbDefine = {
  {
    sPrefabPath = "Training/TrainingDepotPanel.prefab",
    sCtrlName = "Game.UI.Training.TrainingCharacterDetailCtrl"
  }
}

function TrainingCharacterDetailPanel:Awake()
  self.bBattle = true
  self.tbTeam = {}
  self.mapCharData = {}
  for _, nCharId in ipairs(self._tbParam[1]) do
    local char = PlayerData.Char:GetCharDataByTid(nCharId)
    if char then
      table.insert(self.tbTeam, nCharId)
      self.mapCharData[nCharId] = {
        nId = nCharId,
        nLevel = char.nLevel,
        nAdvance = char.nAdvance,
        nSkinId = PlayerData.Build:GetBattleCharSkinId(nCharId),
        tbSkillAddedLvs = PlayerData.Char:GetCharSkillAddedLevel(nCharId)
      }
    end
  end
end

return TrainingCharacterDetailPanel
