local GingerbreadPanel = class("GingerbreadPanel", BasePanel)
GingerbreadPanel._bIsMainPanel = true
GingerbreadPanel._sUIResRootPath = "UI_Activity/"
GingerbreadPanel._tbDefine = {
  {
    sPrefabPath = "_400021/BakingCookiesPanel.prefab",
    sCtrlName = "Game.UI.Activity.Gingerbread.GingerbreadCtrl"
  }
}

function GingerbreadPanel:Awake()
  self.nIndex = 1
end

function GingerbreadPanel:OnEnable()
end

function GingerbreadPanel:OnAfterEnter()
end

function GingerbreadPanel:OnDisable()
end

function GingerbreadPanel:OnDestroy()
end

function GingerbreadPanel:OnRelease()
end

return GingerbreadPanel
