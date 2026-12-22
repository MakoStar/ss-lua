local TrainingBuildDetailCtrl = class("TrainingBuildDetailCtrl", BaseCtrl)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
local UI_NAME = "TrainingBuildDetailCtrl"
TrainingBuildDetailCtrl._mapNodeConfig = {
  BuildDetail = {
    sCtrlName = "Game.UI.StarTower.Build.StarTowerBuildDetailItemCtrl"
  },
  ContentList = {
    sCtrlName = "Game.UI.StarTower.Build.StarTowerBuildContentCtrl"
  },
  btnCharDetail = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_CharDetail"
  },
  btnDiscDetail = {},
  btnRename = {},
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  }
}

function TrainingBuildDetailCtrl:Awake()
  self.mapBuild = self:GetPanelParam()[1]
  self._mapNode.btnRename:SetActive(false)
end

function TrainingBuildDetailCtrl:OnEnable()
  PanelManager.InputDisable()
  EventManager.Hit(EventId.BattleDashboardVisible, false)
  GamepadUIManager.EnableGamepadUI(UI_NAME, self:GetGamepadUINode(), nil, true)
  local node = self._mapNode
  node.BuildDetail:Refresh(self.mapBuild, true)
  node.btnDiscDetail:SetActive(true)
  node.ContentList:Refresh(self.mapBuild, node.ContentList.nCurTab or 1)
end

function TrainingBuildDetailCtrl:OnBtnClick_CharDetail()
  local tbTeam = {}
  for _, mapChar in ipairs(self.mapBuild.tbChar) do
    table.insert(tbTeam, mapChar.nTid)
  end
  EventManager.Hit(EventId.OpenPanel, PanelId.TrainingCharacterDetailPanel, tbTeam)
end

function TrainingBuildDetailCtrl:OnDisable()
  GamepadUIManager.DisableGamepadUI(UI_NAME)
  EventManager.Hit(EventId.BattleDashboardVisible, true)
  PanelManager.InputEnable()
end

return TrainingBuildDetailCtrl
