local CharFastAdvancePanel = class("CharFastAdvancePanel", BasePanel)
CharFastAdvancePanel._bIsMainPanel = false
CharFastAdvancePanel._tbDefine = {
  {
    sPrefabPath = "CharacterInfoEx/CharAdvanceFastPanel.prefab",
    sCtrlName = "Game.UI.CharacterInfoEx.CharAdvanceFastCtrl"
  }
}

function CharFastAdvancePanel:Awake()
end

function CharFastAdvancePanel:OnEnable()
end

function CharFastAdvancePanel:OnDisable()
end

function CharFastAdvancePanel:OnDestroy()
end

return CharFastAdvancePanel
