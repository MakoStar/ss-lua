local DormSceneChangePanel = class("DormSceneChangePanel", BasePanel)
DormSceneChangePanel._bIsMainPanel = false
DormSceneChangePanel._tbDefine = {
  {
    sPrefabPath = "Dorm/DormThemeChangePanel.prefab",
    sCtrlName = "Game.UI.Dorm.DormSceneChange.DormSceneChangeCtrl"
  }
}

function DormSceneChangePanel:Awake()
end

function DormSceneChangePanel:OnEnable()
end

function DormSceneChangePanel:OnDisable()
end

function DormSceneChangePanel:OnDestroy()
end

return DormSceneChangePanel
