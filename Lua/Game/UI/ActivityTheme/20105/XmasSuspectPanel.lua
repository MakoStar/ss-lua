local BasePanel = require("GameCore.UI.BasePanel")
local XmasSuspectPanel = class("XmasSuspectPanel", BasePanel)
XmasSuspectPanel._sUIResRootPath = "UI_Activity/"
XmasSuspectPanel._tbDefine = {
  {
    sPrefabPath = "20105/XmasSuspectPanel.prefab",
    sCtrlName = "Game.UI.ActivityTheme.20105.XmasSuspectCtrl"
  }
}
return XmasSuspectPanel
