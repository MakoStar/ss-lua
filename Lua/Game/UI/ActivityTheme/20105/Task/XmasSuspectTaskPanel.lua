local XmasSuspectTaskPanel = class("XmasSuspectTaskPanel", BasePanel)
XmasSuspectTaskPanel._sUIResRootPath = "UI_Activity/"
XmasSuspectTaskPanel._tbDefine = {
  {
    sPrefabPath = "20105/Task.prefab",
    sCtrlName = "Game.UI.ActivityTheme.TaskCommon.TaskCommonCtrl_02"
  }
}
local tbImgDbType = {SizeDelta = 1, FillAmount = 2}
local tbRedNodeNumber = {OneRedeNode = 1, TwoRedeNode = 2}

function XmasSuspectTaskPanel:Awake()
  local tbParam = self:GetPanelParam()
  if type(tbParam) == "table" then
    if tbParam[3] == nil then
      tbParam[3] = tbImgDbType.FillAmount
    end
    if tbParam[4] == nil then
      tbParam[4] = tbRedNodeNumber.TwoRedeNode
    end
  end
end

return XmasSuspectTaskPanel
