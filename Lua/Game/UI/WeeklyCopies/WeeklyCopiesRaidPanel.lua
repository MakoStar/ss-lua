local WeeklyCopiesRaidPanel = class("WeeklyCopiesRaidPanel", BasePanel)
WeeklyCopiesRaidPanel._bIsMainPanel = false
WeeklyCopiesRaidPanel._tbDefine = {
  {
    sPrefabPath = "WeeklyCopies/WeeklyCopiesRaidPanel.prefab",
    sCtrlName = "Game.UI.WeeklyCopies.WeeklyCopiesRaidCtrl"
  }
}

function WeeklyCopiesRaidPanel:Awake()
end

function WeeklyCopiesRaidPanel:OnEnable()
end

function WeeklyCopiesRaidPanel:OnDisable()
end

function WeeklyCopiesRaidPanel:OnDestroy()
end

return WeeklyCopiesRaidPanel
