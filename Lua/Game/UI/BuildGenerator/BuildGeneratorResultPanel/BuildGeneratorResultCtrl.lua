local BuildGeneratorResultCtrl = class("BuildGeneratorResultCtrl", BaseCtrl)
BuildGeneratorResultCtrl._mapNodeConfig = {
  txtTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_ResultTitle"
  },
  BuildDetail = {
    sCtrlName = "Game.UI.BuildGenerator.BuildGeneratorResultPanel.StarTowerBuildDetailItemCtrl"
  },
  btnCloseFullscreen = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  txtDontShow = {
    sComponentName = "TMP_Text",
    sLanguageId = "Tips_Continue"
  }
}
BuildGeneratorResultCtrl._mapEventConfig = {}
BuildGeneratorResultCtrl._mapRedDotConfig = {}

function BuildGeneratorResultCtrl:Awake()
end

function BuildGeneratorResultCtrl:FadeIn()
end

function BuildGeneratorResultCtrl:FadeOut()
end

function BuildGeneratorResultCtrl:OnEnable()
  local tbParam = self:GetPanelParam()
  if tbParam ~= nil then
    self.mapBuild = tbParam[1]
    self.callback = tbParam[2]
  end
  self._mapNode.BuildDetail:Refresh(self.mapBuild)
end

function BuildGeneratorResultCtrl:OnDisable()
end

function BuildGeneratorResultCtrl:OnDestroy()
end

function BuildGeneratorResultCtrl:OnRelease()
end

function BuildGeneratorResultCtrl:OnBtnClick_Close()
  if self.callback ~= nil then
    self.callback()
  end
  EventManager.Hit(EventId.ClosePanel, PanelId.BuildGeneratorResultPanel)
end

return BuildGeneratorResultCtrl
