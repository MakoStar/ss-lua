local TrainingPanel = class("TrainingPanel", BasePanel)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
TrainingPanel._bAddToBackHistory = false
TrainingPanel._tbDefine = {
  {
    sPrefabPath = "Training/TrainingUI.prefab",
    sCtrlName = "Game.UI.Training.TrainingCtrl"
  },
  {
    sPrefabPath = "Battle/BattleDashboard.prefab",
    sCtrlName = "Game.UI.Battle.BattleDashboardCtrl"
  },
  {
    sPrefabPath = "Battle/AdventureMainUI/AdventureMainUI.prefab",
    sCtrlName = "Game.UI.Battle.MainBattleCtrl"
  },
  {
    sPrefabPath = "Battle/SkillHintIndicators.prefab",
    sCtrlName = "Game.UI.Battle.SkillHintIndicator.HintIndicators"
  },
  {
    sPrefabPath = "FixedRoguelikeEx/FRIndicators.prefab",
    sCtrlName = "Game.UI.FixedRoguelikeEx.FRIndicators"
  },
  {
    sPrefabPath = "Battle/SubSkillDisplay.prefab",
    sCtrlName = "Game.UI.Battle.SubSkillDisplay.SubSkillDisplayCtrl"
  },
  {
    sPrefabPath = "Training/TrainingPausePanel.prefab",
    sCtrlName = "Game.UI.Training.TrainingPauseCtrl"
  }
}

function TrainingPanel:Awake()
  self.trUIRoot = GameObject.Find("---- UI ----").transform
  self.BattleType = GameEnum.worldLevelType.Dynamic
  self.DynamicType = GameEnum.dynamicLevelType.TrainingDummy
  self.tbTeam = self._tbParam[1]
  self.tbDisc = self._tbParam[2]
  self.mapCharData = self._tbParam[3]
  self.mapDiscData = self._tbParam[4]
  GamepadUIManager.EnterAdventure()
  GamepadUIManager.EnableGamepadUI("BattleMenu", {})
end

function TrainingPanel:OnEnable()
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    
    EventManager.Hit(EventId.OpenPanel, PanelId.Hud, false, true)
  end
  
  cs_coroutine.start(wait)
end

function TrainingPanel:OnAfterEnter()
  EventManager.Hit(EventId.SubSkillDisplayInit, self.tbTeam)
  EventManager.Hit("InputEnable", false)
end

function TrainingPanel:OnDisable()
end

function TrainingPanel:OnDestroy()
  GamepadUIManager.DisableGamepadUI("BattleMenu")
  GamepadUIManager.QuitAdventure()
end

function TrainingPanel:OnRelease()
end

function TrainingPanel:SetTop(goCanvas)
  local nTopLayer = 0
  if nil ~= self.trUIRoot then
    local nChildCount = self.trUIRoot.childCount
    local trChild
    for i = 1, nChildCount do
      trChild = self.trUIRoot:GetChild(i - 1)
      nTopLayer = math.max(nTopLayer, NovaAPI.GetCanvasSortingOrder(trChild:GetComponent("Canvas")))
    end
  end
  if 0 < nTopLayer then
    NovaAPI.SetCanvasSortingOrder(goCanvas, nTopLayer + 1)
  end
end

return TrainingPanel
