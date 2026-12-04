local GingerbreadHandbookPanel = class("GingerbreadHandbookPanel", BasePanel)
GingerbreadHandbookPanel._bIsMainPanel = false
GingerbreadHandbookPanel._nSnapshotPrePanel = 1
GingerbreadHandbookPanel._sUIResRootPath = "UI_Activity/"
GingerbreadHandbookPanel._tbDefine = {
  {
    sPrefabPath = "_400021/BakingCookiesPopup.prefab",
    sCtrlName = "Game.UI.Activity.Gingerbread.GingerbreadHandbookCtrl"
  }
}

function GingerbreadHandbookPanel:Awake()
end

function GingerbreadHandbookPanel:OnEnable()
end

function GingerbreadHandbookPanel:OnAfterEnter()
end

function GingerbreadHandbookPanel:OnDisable()
end

function GingerbreadHandbookPanel:OnDestroy()
end

function GingerbreadHandbookPanel:OnRelease()
end

return GingerbreadHandbookPanel
