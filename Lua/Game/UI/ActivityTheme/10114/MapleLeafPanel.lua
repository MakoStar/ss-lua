local BasePanel = require("GameCore.UI.BasePanel")
local MapleLeafPanel = class("MapleLeafPanel", BasePanel)
MapleLeafPanel._sUIResRootPath = "UI_Activity/"
MapleLeafPanel._tbDefine = {
  {
    sPrefabPath = "10114/MapleLeafPanel.prefab",
    sCtrlName = "Game.UI.ActivityTheme.10114.MapleLeafCtrl"
  }
}
return MapleLeafPanel
