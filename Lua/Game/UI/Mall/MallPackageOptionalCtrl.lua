local MallPackageOptionalCtrl = class("MallPackageOptionalCtrl", BaseCtrl)
MallPackageOptionalCtrl._mapNodeConfig = {
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Mall_Package_Custom_WindowTitle"
  },
  txtTitleDetail = {
    sComponentName = "TMP_Text",
    sLanguageId = "Mall_Package_Custom_SelectTitle"
  },
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  btnConfirm = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Confirm"
  },
  txtBtnConfirm = {
    sComponentName = "TMP_Text",
    sLanguageId = "MessageBox_Confirm"
  },
  rtSlot = {sComponentName = "Transform"},
  btnSlot = {},
  svOptional = {
    sComponentName = "LoopScrollView"
  }
}
MallPackageOptionalCtrl._mapEventConfig = {}

function MallPackageOptionalCtrl:Open(sId, nSlot)
  self.sId = sId
  self.tbSlot = PlayerData.Mall:GetCustomPackageSlots(sId)
  self.mapSelect = {}
  for _, mapSlot in ipairs(self.tbSlot) do
    self.mapSelect[mapSlot.nSlot] = mapSlot.nSelectId
  end
  self.nCurSlot = nSlot or 1
  self:PlayInAni()
  self:RefreshSlot()
  self:RefreshOptional()
end

function MallPackageOptionalCtrl:RefreshSlot()
  self:ClearSlot()
  for i, mapSlot in ipairs(self.tbSlot) do
    local goSlot = instantiate(self._mapNode.btnSlot, self._mapNode.rtSlot)
    goSlot:SetActive(true)
    local ctrlItem = self:BindCtrlByNode(goSlot.transform:Find("AnimRoot/goItem").gameObject, "Game.UI.TemplateEx.TemplateItemCtrl")
    local btn = goSlot:GetComponent("UIButton")
    btn.onClick:AddListener(ui_handler(self, self.OnBtnClick_Slot, btn, i))
    self.tbSlotCtrl[i] = ctrlItem
    self.tbSlotEmpty[i] = goSlot.transform:Find("AnimRoot/goEmpty").gameObject
    self.tbSlotSelect[i] = goSlot.transform:Find("AnimRoot/Select").gameObject
    self:RefreshSlotItem(i)
  end
end

function MallPackageOptionalCtrl:RefreshSlotItem(nIndex)
  local mapSlot = self.tbSlot[nIndex]
  local ctrlItem = self.tbSlotCtrl[nIndex]
  if mapSlot == nil or ctrlItem == nil then
    return
  end
  local mapOption = self:GetOption(mapSlot, self.mapSelect[mapSlot.nSlot])
  ctrlItem.gameObject:SetActive(mapOption ~= nil)
  self.tbSlotEmpty[nIndex]:SetActive(mapOption == nil)
  if mapOption ~= nil then
    ctrlItem:SetItem(mapOption.nId, nil, mapOption.nCount, nil, nil, nil, nil, true)
  end
  ctrlItem:SetSelect(false)
  self.tbSlotSelect[nIndex]:SetActive(mapSlot.nSlot == self.nCurSlot)
end

function MallPackageOptionalCtrl:ClearSlot()
  for _, objCtrl in pairs(self.tbSlotCtrl) do
    self:UnbindCtrlByNode(objCtrl)
  end
  self.tbSlotCtrl = {}
  self.tbSlotEmpty = {}
  self.tbSlotSelect = {}
  delChildren(self._mapNode.rtSlot)
end

function MallPackageOptionalCtrl:RefreshOptional()
  for nInstanceId, objCtrl in pairs(self.tbGridCtrl) do
    self:UnbindCtrlByNode(objCtrl)
    self.tbGridCtrl[nInstanceId] = nil
  end
  self.tbGridIndex = {}
  self.tbGridChoose = {}
  local mapSlot = self:GetCurSlot()
  self.tbOption = mapSlot and mapSlot.tbOption or {}
  self._mapNode.svOptional:Init(#self.tbOption, self, self.OnGridRefresh, self.OnGridBtnClick)
end

function MallPackageOptionalCtrl:RefreshOptionalSelect()
  local nSelectId = self.mapSelect[self.nCurSlot]
  for nInstanceId, _ in pairs(self.tbGridCtrl) do
    local mapOption = self.tbOption[self.tbGridIndex[nInstanceId]]
    self:SetGridSelect(nInstanceId, mapOption ~= nil and mapOption.nId == nSelectId)
  end
end

function MallPackageOptionalCtrl:SetGridSelect(nInstanceId, bSelect)
  self.tbGridCtrl[nInstanceId]:SetMultiSelected_Blue(bSelect)
  local goChoose = self.tbGridChoose[nInstanceId]
  if goChoose ~= nil then
    goChoose:SetActive(bSelect)
  end
end

function MallPackageOptionalCtrl:GetCurSlot()
  for _, mapSlot in ipairs(self.tbSlot) do
    if mapSlot.nSlot == self.nCurSlot then
      return mapSlot
    end
  end
  return nil
end

function MallPackageOptionalCtrl:GetOption(mapSlot, nItemId)
  if nItemId == nil then
    return nil
  end
  for _, v in ipairs(mapSlot.tbOption) do
    if v.nId == nItemId then
      return v
    end
  end
  return nil
end

function MallPackageOptionalCtrl:OnGridRefresh(goGrid, gridIndex)
  local nIndex = gridIndex + 1
  local mapOption = self.tbOption[nIndex]
  local nInstanceID = goGrid:GetInstanceID()
  if not self.tbGridCtrl[nInstanceID] then
    local goItem = goGrid.transform:Find("btnGrid/AnimRoot/goItem").gameObject
    self.tbGridCtrl[nInstanceID] = self:BindCtrlByNode(goItem, "Game.UI.TemplateEx.TemplateItemCtrl")
    local trChoose = goGrid.transform:Find("btnGrid/AnimRoot/imgChoose")
    if trChoose ~= nil then
      self.tbGridChoose[nInstanceID] = trChoose.gameObject
      local txtCurChoose = trChoose:Find("txtCurChoose"):GetComponent("TMP_Text")
      NovaAPI.SetTMPText(txtCurChoose, ConfigTable.GetUIText("Mall_Package_Custom_Selected"))
    end
  end
  self.tbGridIndex[nInstanceID] = nIndex
  local ctrlItem = self.tbGridCtrl[nInstanceID]
  ctrlItem:SetItem(mapOption.nId, nil, mapOption.nCount, nil, nil, nil, nil, true)
  self:SetGridSelect(nInstanceID, mapOption.nId == self.mapSelect[self.nCurSlot])
end

function MallPackageOptionalCtrl:OnGridBtnClick(goGrid, gridIndex)
  local mapOption = self.tbOption[gridIndex + 1]
  if mapOption == nil then
    return
  end
  local btn = goGrid.transform:Find("btnGrid"):GetComponent("UIButton")
  if btn.Operate_Type == 2 then
    UTILS.ClickItemGridWithTips(mapOption.nId, btn.transform, true, true, false)
    return
  elseif btn.Operate_Type ~= 0 then
    return
  end
  if self.mapSelect[self.nCurSlot] == mapOption.nId then
    return
  end
  self.mapSelect[self.nCurSlot] = mapOption.nId
  self:RefreshOptionalSelect()
  for i, mapSlot in ipairs(self.tbSlot) do
    if mapSlot.nSlot == self.nCurSlot then
      self:RefreshSlotItem(i)
      break
    end
  end
end

function MallPackageOptionalCtrl:PlayInAni()
  self.gameObject:SetActive(true)
  self.ani:Play("t_window_04_t_in")
  EventManager.Hit(EventId.TemporaryBlockInput, 0.3)
end

function MallPackageOptionalCtrl:PlayOutAni(callback)
  self.ani:Play("t_window_04_t_out")
  EventManager.Hit(EventId.TemporaryBlockInput, 0.2)
  self:AddTimer(1, 0.2, function()
    self:Close()
    if callback ~= nil then
      callback()
    end
  end, true, true, true)
end

function MallPackageOptionalCtrl:Close()
  self.gameObject:SetActive(false)
end

function MallPackageOptionalCtrl:Awake()
  self.ani = self.gameObject.transform:GetComponent("Animator")
  self._mapNode.btnSlot:SetActive(false)
  self.tbSlotCtrl = {}
  self.tbSlotEmpty = {}
  self.tbSlotSelect = {}
  self.tbGridCtrl = {}
  self.tbGridIndex = {}
  self.tbGridChoose = {}
  self.tbSlot = {}
  self.tbOption = {}
  self.mapSelect = {}
end

function MallPackageOptionalCtrl:OnEnable()
end

function MallPackageOptionalCtrl:OnDisable()
  self:ClearSlot()
  for nInstanceId, objCtrl in pairs(self.tbGridCtrl) do
    self:UnbindCtrlByNode(objCtrl)
    self.tbGridCtrl[nInstanceId] = nil
  end
  self.tbGridIndex = {}
  self.tbGridChoose = {}
end

function MallPackageOptionalCtrl:OnDestroy()
end

function MallPackageOptionalCtrl:OnBtnClick_Slot(btn, nIndex)
  local mapSlot = self.tbSlot[nIndex]
  if mapSlot == nil or mapSlot.nSlot == self.nCurSlot then
    return
  end
  local nLastSlot = self.nCurSlot
  self.nCurSlot = mapSlot.nSlot
  for i, v in ipairs(self.tbSlot) do
    if v.nSlot == nLastSlot or v.nSlot == self.nCurSlot then
      self:RefreshSlotItem(i)
    end
  end
  self:RefreshOptional()
end

function MallPackageOptionalCtrl:OnBtnClick_Confirm()
  for _, mapSlot in ipairs(self.tbSlot) do
    local nItemId = self.mapSelect[mapSlot.nSlot]
    if nItemId ~= mapSlot.nSelectId then
      PlayerData.Mall:SetCustomSelect(self.sId, mapSlot.nSlot, nItemId)
    end
  end
  EventManager.Hit("MallClosePackageOptional")
end

function MallPackageOptionalCtrl:OnBtnClick_Close()
  EventManager.Hit("MallClosePackageOptional")
end

return MallPackageOptionalCtrl
