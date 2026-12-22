local Ctrl = class("StarTowerAutoBattleHostingCtrl", BaseCtrl)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
Ctrl._mapNodeConfig = {
  window = {
    sNodeName = "---HostingCount---",
    sComponentName = "Animator"
  },
  blur = {
    sNodeName = "t_fullscreen_blur_blue"
  },
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "AutoDecision_MultiBattle_Title"
  },
  txtHostingTip = {
    sComponentName = "TMP_Text",
    sLanguageId = "AutoDecision_MultiBattle_Tip"
  },
  txtHostingCountCn = {
    sComponentName = "TMP_Text",
    sLanguageId = "AutoDecision_MultiBattle_CountTitle"
  },
  txtHostingCount = {sComponentName = "TMP_Text"},
  txtEnergyCount = {sComponentName = "TMP_Text"},
  imgEnergy = {sComponentName = "Image"},
  Slider = {sComponentName = "Slider", callback = "OnSlider"},
  btnMin = {sComponentName = "UIButton", callback = "SelectMin"},
  btnReduce = {sComponentName = "UIButton", callback = "Reduce"},
  btnAdd = {sComponentName = "UIButton", callback = "Add"},
  btnMax = {sComponentName = "UIButton", callback = "SelectMax"},
  btnGrayMin = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_MinGray"
  },
  btnGrayReduce = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_MinGray"
  },
  btnGrayAdd = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_MaxGray"
  },
  btnGrayMax = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_MaxGray"
  },
  btnConfirm1 = {sComponentName = "UIButton", callback = "Confirm"},
  txtBtnConfirm = {
    sComponentName = "TMP_Text",
    sLanguageId = "AutoDecision_MultiBattle_Start"
  },
  btnClose = {sComponentName = "UIButton", callback = "Cancel"},
  btnCancel = {sComponentName = "UIButton", callback = "Cancel"},
  txtBtnCancel = {
    sComponentName = "TMP_Text",
    sLanguageId = "MessageBox_Cancel"
  }
}

function Ctrl:OnEnable()
  self.onConfirm = self:GetPanelParam()[1]
  self.nTicketCount = PlayerData.StarTower:GetSweepTicketCount()
  self.nMax = math.min(10, self.nTicketCount + 1)
  local nodes = self._mapNode
  nodes.blur:SetActive(true)
  nodes.window:Play("t_window_04_t_in")
  self:SetSprite_Coin(nodes.imgEnergy, AllEnum.CoinItemId.StarTowerSweepTick)
  NovaAPI.SetSliderMaxValue(nodes.Slider, self.nMax)
  NovaAPI.SetSliderInteractable(nodes.Slider, 1 < self.nMax)
  self:SetCount(1)
  nodes.imgEnergy.transform.parent.gameObject:SetActive(true)
  GamepadUIManager.EnableGamepadUI("StarTowerAutoBattleHostingCtrl", {}, nil, true, false, self._panel._nIndex)
end

function Ctrl:SetCount(nCount)
  self.nCount = math.min(math.max(math.floor(nCount), 1), self.nMax)
  local nodes = self._mapNode
  NovaAPI.SetSliderValue(nodes.Slider, self.nCount)
  NovaAPI.SetTMPText(nodes.txtHostingCount, self.nCount)
  NovaAPI.SetTMPText(nodes.txtEnergyCount, self.nCount - 1 .. "/" .. self.nTicketCount)
  local bReduce, bAdd = self.nCount > 1, self.nCount < self.nMax
  nodes.btnMin.gameObject:SetActive(bReduce)
  nodes.btnReduce.gameObject:SetActive(bReduce)
  nodes.btnGrayMin.gameObject:SetActive(not bReduce)
  nodes.btnGrayReduce.gameObject:SetActive(not bReduce)
  nodes.btnAdd.gameObject:SetActive(bAdd)
  nodes.btnMax.gameObject:SetActive(bAdd)
  nodes.btnGrayAdd.gameObject:SetActive(not bAdd)
  nodes.btnGrayMax.gameObject:SetActive(not bAdd)
end

function Ctrl:OnSlider(_, nValue)
  if self.nMax and self.nCount ~= nValue then
    self:SetCount(nValue)
  end
end

function Ctrl:SelectMin()
  self:SetCount(1)
end

function Ctrl:SelectMax()
  self:SetCount(self.nMax)
end

function Ctrl:Add()
  self:SetCount(self.nCount + 1)
end

function Ctrl:Reduce()
  self:SetCount(self.nCount - 1)
end

function Ctrl:OnBtnClick_MinGray()
  EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("QuantitySelector_Min"))
end

function Ctrl:OnBtnClick_MaxGray()
  EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("QuantitySelector_Max"))
end

function Ctrl:Confirm()
  local callback = self.onConfirm
  if callback then
    local nCount = self.nCount
    self:Cancel()
    callback(nCount)
  end
end

function Ctrl:Cancel()
  self.onConfirm = nil
  EventManager.Hit(EventId.ClosePanel, PanelId.StarTowerAutoBattleHostingPopup)
end

function Ctrl:OnDisable()
  self.onConfirm = nil
  GamepadUIManager.DisableGamepadUI("StarTowerAutoBattleHostingCtrl")
end

return Ctrl
