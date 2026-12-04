local InfinityTowerSeasonBattlePanel = class("InfinityTowerSeasonBattlePanel", BasePanel)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
InfinityTowerSeasonBattlePanel.OpenMinMap = true
InfinityTowerSeasonBattlePanel._bAddToBackHistory = false
InfinityTowerSeasonBattlePanel._tbDefine = {
  {
    sPrefabPath = "Battle/BattleDashboard.prefab",
    sCtrlName = "Game.UI.Battle.BattleDashboardCtrl"
  },
  {
    sPrefabPath = "Battle/MainBattleMenu.prefab",
    sCtrlName = "Game.UI.Battle.MainBattleMenuCtrl"
  },
  {
    sPrefabPath = "Battle/AdventureMainUI/AdventureMainUI.prefab",
    sCtrlName = "Game.UI.Battle.MainBattleCtrl"
  },
  {
    sPrefabPath = "Battle/AdventureMainUI/BattlePopupTips.prefab",
    sCtrlName = "Game.UI.Battle.BattlePopupTipsCtrl"
  },
  {
    sPrefabPath = "Battle/SkillHintIndicators.prefab",
    sCtrlName = "Game.UI.Battle.SkillHintIndicator.HintIndicators"
  },
  {
    sPrefabPath = "InfinityTower/InfinityTowerBattleMsg.prefab",
    sCtrlName = "Game.UI.InfinityTower.InfinityTowerBattleMsgCtrl"
  },
  {
    sPrefabPath = "Battle/SubSkillDisplay.prefab",
    sCtrlName = "Game.UI.Battle.SubSkillDisplay.SubSkillDisplayCtrl"
  },
  {
    sPrefabPath = "InfinityTower/InfinityTowerSeasonPause.prefab",
    sCtrlName = "Game.UI.InfinityTower.InfinityTowerSeasonPauseCtrl"
  },
  {
    sPrefabPath = "InfinityTower/InfinityTowerBattleResultSeasonPanel.prefab",
    sCtrlName = "Game.UI.InfinityTower.InfinityTowerBattleResultSeasonCtrl"
  },
  {
    sPrefabPath = "InfinityTower/InfinityTowerBountyUp.prefab",
    sCtrlName = "Game.UI.InfinityTower.InfinityTowerBountyUp"
  }
}

function InfinityTowerSeasonBattlePanel:Awake()
  GamepadUIManager.EnterAdventure()
  GamepadUIManager.EnableGamepadUI("BattleMenu", {})
  self.BattleType = GameEnum.worldLevelType.InfinityTower
end

function InfinityTowerSeasonBattlePanel:OnEnable()
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    
    EventManager.Hit(EventId.ClosePanel, PanelId.MainlineFormation)
    EventManager.Hit(EventId.ClosePanel, PanelId.RegionBossFormation)
  end
  
  cs_coroutine.start(wait)
end

function InfinityTowerSeasonBattlePanel:OnAfterEnter()
  EventManager.Hit(EventId.SubSkillDisplayInit, self._tbParam[1])
end

function InfinityTowerSeasonBattlePanel:OnDisable()
  GamepadUIManager.DisableGamepadUI("BattleMenu")
  GamepadUIManager.QuitAdventure()
end

return InfinityTowerSeasonBattlePanel
