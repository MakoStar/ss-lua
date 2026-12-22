local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
local Avg_9_CurtainCtrl = class("Avg_9_CurtainCtrl", BaseCtrl)
local sClueListUI = "AVG_ClueList"

local function DisableClueListGamepadUI()
  GamepadUIManager.DisableGamepadUI(sClueListUI)
end

Avg_9_CurtainCtrl._mapNodeConfig = {
  imgCurtain = {sComponentName = "Image"},
  root_clue_list = {sComponentName = "Transform"}
}
Avg_9_CurtainCtrl._mapEventConfig = {
  [EventId.AvgSetCurtain] = "OnEvent_SetCurtain",
  [EventId.AvgOpenClueListUI] = "OnEvent_OpenClueListUI"
}

function Avg_9_CurtainCtrl:OnEnable()
  self._mapNode.imgCurtain.gameObject:SetActive(false)
end

function Avg_9_CurtainCtrl:SetEnd(bVisible)
  self._mapNode.imgCurtain.gameObject:SetActive(true)
  local nDuration = 1
  NovaAPI.ImageDoFade(self._mapNode.imgCurtain, bVisible == true and 0 or 1, nDuration, true)
  return nDuration
end

function Avg_9_CurtainCtrl:OnEvent_SetCurtain(bVisible)
  self:SetEnd(bVisible)
end

function Avg_9_CurtainCtrl:OnEvent_OpenClueListUI()
  if self.objCtrl_ClueList == nil or self.goClueListUI == nil or IsNull(self.goClueListUI) == true then
    self.goClueListUI, self.objCtrl_ClueList = PlayerData.Avg:CreateClue(self._mapNode.root_clue_list, self, DisableClueListGamepadUI)
    if self.objCtrl_ClueList == nil or self.goClueListUI == nil or IsNull(self.goClueListUI) then
      return
    end
  elseif self.objCtrl_ClueList:Show(DisableClueListGamepadUI) == false then
    return
  end
  if GamepadUIManager.GetCurUIName() ~= sClueListUI then
    GamepadUIManager.EnableGamepadUI(sClueListUI, {}, nil, true)
  end
  EventManager.Hit(EventId.AvgClueListUIOpened)
end

function Avg_9_CurtainCtrl:OnPreExit()
  DisableClueListGamepadUI()
end

return Avg_9_CurtainCtrl
