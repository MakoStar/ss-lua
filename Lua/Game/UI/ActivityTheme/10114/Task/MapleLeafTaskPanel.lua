local MapleLeafTaskPanel = class("MapleLeafTaskPanel", BasePanel)
MapleLeafTaskPanel._sUIResRootPath = "UI_Activity/"
MapleLeafTaskPanel._tbDefine = {
  {
    sPrefabPath = "10114/Task.prefab",
    sCtrlName = "Game.UI.ActivityTheme.TaskCommon.TaskCommonCtrl_01"
  }
}
local tbImgDbType = {SizeDelta = 1, FillAmount = 2}

function MapleLeafTaskPanel:Awake()
  local tbParam = self:GetPanelParam()
  if type(tbParam) == "table" and tbParam[3] == nil then
    tbParam[3] = tbImgDbType.SizeDelta
  end
end

return MapleLeafTaskPanel
