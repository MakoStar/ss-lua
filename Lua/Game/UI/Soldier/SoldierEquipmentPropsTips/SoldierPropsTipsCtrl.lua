local CommonTipsBaseCtrl = require("Game.UI.CommonTipsEx.CommonTipsBaseCtrl")
local SoldierPropsTipsCtrl = class("SoldierPropsTipsCtrl", CommonTipsBaseCtrl)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
SoldierPropsTipsCtrl._mapNodeConfig = {
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  rtContent = {
    sComponentName = "RectTransform"
  },
  safeAreaRoot = {
    sNodeName = "----SafeAreaRoot----",
    sComponentName = "RectTransform"
  },
  imgTipsBg = {
    sComponentName = "CanvasGroup"
  },
  txtTitle = {sComponentName = "TMP_Text"},
  txtTitle2 = {sComponentName = "TMP_Text"},
  itemIcon = {
    sCtrlName = "Game.UI.Soldier.Template.SoldierItemGridCtrl"
  },
  txtDetails1 = {sComponentName = "TMP_Text"}
}
SoldierPropsTipsCtrl._mapEventConfig = {}

function SoldierPropsTipsCtrl:Awake()
  local tbParam = self:GetPanelParam()
  if type(tbParam) == "table" then
    self.rtTarget = tbParam[1]
    self.nItemID = tbParam[2]
    self.nCount = tbParam[3] or 0
  end
  self.tbItemsData = ConfigTable.GetData("SoldierSpecialItem", self.nItemID)
  if self.tbItemsData == nil then
    return
  end
end

function SoldierPropsTipsCtrl:OnEnable()
  if GamepadUIManager.GetInputState() then
    GamepadUIManager.EnableGamepadUI("SoldierPropsTipsCtrl", self:GetGamepadUINode(), nil, true)
  end
  if self.tbItemsData == nil then
    printWarn("[SoldierPropsTipsCtrl] SoldierSpecialItem 表找不到数据，id：" .. tostring(self.nItemID))
    self:OnBtnClick_Close()
    return
  end
  self:ShowDetail()
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    NovaAPI.SetCanvasGroupAlpha(self._mapNode.imgTipsBg, 1)
    if self._mapNode == nil then
      return
    end
    if self.rtTarget ~= nil and self._mapNode.rtContent ~= nil and self._mapNode.safeAreaRoot ~= nil then
      self:SetTipsPosition(self.rtTarget, self._mapNode.rtContent, self._mapNode.safeAreaRoot)
    end
    local rtPoint = self._mapNode.rtContent:Find("rtTipsPoint"):GetComponent("RectTransform")
    local x = rtPoint.anchoredPosition.x
    rtPoint.anchoredPosition = Vector2(x + (0 <= x and 14 or -14), 0)
  end
  
  cs_coroutine.start(wait)
end

function SoldierPropsTipsCtrl:OnDisable()
  if GamepadUIManager.GetInputState() then
    GamepadUIManager.DisableGamepadUI("SoldierPropsTipsCtrl")
  end
end

function SoldierPropsTipsCtrl:OnDestroy()
end

function SoldierPropsTipsCtrl:ShowDetail()
  NovaAPI.SetCanvasGroupAlpha(self._mapNode.imgTipsBg, 0)
  NovaAPI.SetTMPText(self._mapNode.txtTitle, self.tbItemsData.Name)
  NovaAPI.SetTMPText(self._mapNode.txtTitle2, self.tbItemsData.TypeDesc)
  local nDisplayCount = self.tbItemsData.IsStacked == true and self.nCount or nil
  self._mapNode.itemIcon:SetSpecialItem(self.nItemID, nDisplayCount, nil)
  NovaAPI.SetTMPText(self._mapNode.txtDetails1, self.tbItemsData.Desc)
end

function SoldierPropsTipsCtrl:OnBtnClick_Close()
  EventManager.Hit(EventId.ClosePanel, PanelId.SoldierPropsTipsPanel)
end

return SoldierPropsTipsCtrl
