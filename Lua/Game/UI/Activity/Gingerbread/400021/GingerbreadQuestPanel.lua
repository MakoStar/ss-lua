local GingerbreadQuestPanel = class("GingerbreadQuestPanel", BasePanel)
GingerbreadQuestPanel._bIsMainPanel = false
GingerbreadQuestPanel._nSnapshotPrePanel = 1
GingerbreadQuestPanel._sUIResRootPath = "UI_Activity/"
GingerbreadQuestPanel._tbDefine = {
  {
    sPrefabPath = "_400021/BakingCookiesTaskPopup.prefab",
    sCtrlName = "Game.UI.Activity.Gingerbread.GingerbreadQuestCtrl"
  }
}

function GingerbreadQuestPanel:Awake()
end

function GingerbreadQuestPanel:OnEnable()
end

function GingerbreadQuestPanel:OnAfterEnter()
end

function GingerbreadQuestPanel:OnDisable()
end

function GingerbreadQuestPanel:OnDestroy()
end

function GingerbreadQuestPanel:OnRelease()
end

return GingerbreadQuestPanel
