local DiscListCtrl = class("DiscListCtrl", BaseCtrl)
local LIST_MAIN = 1
local LIST_SUB = 2
local SLOT_COUNT = 3
local GRID_CTRL_NAME = "Game.UI.PotentialPreselection.DiscListGridCtrl"
local FILTER_OPTION = {
  AllEnum.ChooseOption.Star_Rarity,
  AllEnum.ChooseOption.Star_Element,
  AllEnum.ChooseOption.Star_Tag,
  AllEnum.ChooseOption.Star_Note
}
DiscListCtrl._mapNodeConfig = {
  sv = {
    sComponentName = "LoopScrollView"
  },
  rtDiscListContent = {sComponentName = "Transform"},
  labEmpty = {
    sComponentName = "TMP_Text",
    sLanguageId = "Filter_NoAim"
  },
  btnCloseList = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Clear"
  },
  txtBtnListClose = {
    sComponentName = "TMP_Text",
    sLanguageId = "ClearFormation"
  },
  btnConfirm = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Confirm"
  },
  txtBtnListConifrm = {
    sComponentName = "TMP_Text",
    sLanguageId = "MainLine_Select_Btn_Confirm"
  },
  btnSwitchSub = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_SwitchSub"
  },
  txtSwitchSub = {sComponentName = "TMP_Text"},
  btnFilter = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Filter"
  },
  imgFilterChoose = {},
  btnOrder = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Order"
  },
  goSortDropdown = {
    sCtrlName = "Game.UI.TemplateEx.TemplateDropdownCtrl"
  },
  imgArrowUpEnable = {},
  imgArrowUpDisable = {},
  imgArrowDownEnable = {},
  imgArrowDownDisable = {}
}
DiscListCtrl._mapEventConfig = {
  [EventId.FilterConfirm] = "OnEvent_FilterConfirm",
  SelectTemplateDD = "OnEvent_SortRuleChange",
  PreselectionDiscDetail = "OnEvent_Detail"
}
DiscListCtrl._mapRedDotConfig = {}

function DiscListCtrl:InitAllDisc()
  self.tbAllDisc = {}
  self.mapDiscById = {}
  self.mapOwned = {}
  
  local function func_EachDisc(mapLineData)
    if not mapLineData.Available or not mapLineData.Visible then
      return
    end
    local mapDisc = PlayerData.Disc:GetDiscById(mapLineData.Id)
    if mapDisc ~= nil then
      self.mapOwned[mapLineData.Id] = true
    else
      mapDisc = PlayerData.Disc:GenerateLocalDiscData(mapLineData.Id)
      if mapDisc ~= nil then
        mapDisc.nCreateTime = 0
      end
    end
    if mapDisc ~= nil and mapDisc.nRarity ~= nil then
      table.insert(self.tbAllDisc, mapDisc)
      self.mapDiscById[mapDisc.nId] = mapDisc
    end
  end
  
  ForEachTableLine(DataTable.Disc, func_EachDisc)
end

function DiscListCtrl:IsSelected(nDiscId)
  return table.indexof(self.tbMainDisc, nDiscId) > 0 or 0 < table.indexof(self.tbSubDisc, nDiscId)
end

function DiscListCtrl:GetSelectCount(tbDisc)
  local nCount = 0
  for _, nDiscId in ipairs(tbDisc) do
    if nDiscId ~= 0 then
      nCount = nCount + 1
    end
  end
  return nCount
end

function DiscListCtrl:ToggleDisc(tbDisc, nDiscId)
  local nIdx = table.indexof(tbDisc, nDiscId)
  if 0 < nIdx then
    tbDisc[nIdx] = 0
    return
  end
  for idx, nId in ipairs(tbDisc) do
    if nId == 0 then
      tbDisc[idx] = nDiscId
      return
    end
  end
end

function DiscListCtrl:CalcNote()
  self.mapNoteNeed = {}
  self.mapNoteCur = {}
  
  local function addNote(mapNote, tbNote)
    for _, mapItem in ipairs(tbNote or {}) do
      mapNote[mapItem.nId] = (mapNote[mapItem.nId] or 0) + mapItem.nCount
    end
  end
  
  for _, nDiscId in ipairs(self.tbMainDisc) do
    local mapDisc = self.mapDiscById[nDiscId]
    if mapDisc ~= nil then
      addNote(self.mapNoteNeed, mapDisc.tbSkillNeedNote)
    end
  end
  for _, nDiscId in ipairs(self.tbSubDisc) do
    local mapDisc = self.mapDiscById[nDiscId]
    if mapDisc ~= nil then
      addNote(self.mapNoteCur, mapDisc.tbSubNoteSkills)
    end
  end
end

function DiscListCtrl:FilterDisc()
  self.tbSortedDisc = {}
  for _, mapDisc in ipairs(self.tbAllDisc) do
    if self:IsSelected(mapDisc.nId) or self._panel._objFilter:CheckFilterByDisc(mapDisc.nId, mapDisc) then
      table.insert(self.tbSortedDisc, mapDisc)
    end
  end
end

function DiscListCtrl:SortDisc()
  UTILS.SortByPriority(self.tbSortedDisc, {
    AllEnum.DiscSortField[self.tbSortCfg.nSortType]
  }, PlayerData.Disc:GetDiscSortField(), self.tbSortCfg.bOrder)
  local tbCur = self.nListType == LIST_MAIN and self.tbMainDisc or self.tbSubDisc
  local tbOther = self.nListType == LIST_MAIN and self.tbSubDisc or self.tbMainDisc
  local mapFront, mapBack = {}, {}
  for idx, nDiscId in ipairs(tbCur) do
    if 0 < nDiscId then
      mapFront[nDiscId] = idx
    end
  end
  for idx, nDiscId in ipairs(tbOther) do
    if 0 < nDiscId then
      mapBack[nDiscId] = idx
    end
  end
  local tbFront, tbOwned, tbNotOwned, tbBack = {}, {}, {}, {}
  for _, mapDisc in ipairs(self.tbSortedDisc) do
    if mapFront[mapDisc.nId] then
      table.insert(tbFront, mapDisc)
    elseif mapBack[mapDisc.nId] then
      table.insert(tbBack, mapDisc)
    elseif self.mapOwned[mapDisc.nId] then
      table.insert(tbOwned, mapDisc)
    else
      table.insert(tbNotOwned, mapDisc)
    end
  end
  table.sort(tbFront, function(a, b)
    return mapFront[a.nId] < mapFront[b.nId]
  end)
  table.sort(tbBack, function(a, b)
    return mapBack[a.nId] < mapBack[b.nId]
  end)
  self.tbSortedDisc = {}
  for _, tbGroup in ipairs({
    tbFront,
    tbOwned,
    tbBack,
    tbNotOwned
  }) do
    for _, mapDisc in ipairs(tbGroup) do
      table.insert(self.tbSortedDisc, mapDisc)
    end
  end
end

function DiscListCtrl:ShowList(nType, tbMainDisc, tbSubDisc)
  self:InitAllDisc()
  self.tbMainDisc = clone(tbMainDisc)
  self.tbSubDisc = clone(tbSubDisc)
  self.nListType = nType or LIST_MAIN
  self.gameObject:SetActive(true)
  self.tbSortCfg = {
    nSortType = PlayerData.Filter.nFormationDiscSrotType,
    bOrder = PlayerData.Filter.bFormationDiscOrder
  }
  local nCurSortIdx = 1
  for nIdx, nSortType in ipairs(PlayerData.Disc:GetDiscSortType()) do
    if self.tbSortCfg.nSortType == nSortType then
      nCurSortIdx = nIdx
    end
  end
  self._mapNode.goSortDropdown:SetList(PlayerData.Disc:GetDiscSortNameTextCfg(), nCurSortIdx - 1)
  self.bOpen = true
  self:UnbindAllGrids()
  self:RefreshSwitchText()
  self:CalcNote()
  self:Refresh()
end

function DiscListCtrl:GetListState()
  return {
    nListType = self.nListType,
    tbMainDisc = clone(self.tbMainDisc),
    tbSubDisc = clone(self.tbSubDisc)
  }
end

function DiscListCtrl:CloseList()
  self.bOpen = false
  self:UnbindAllGrids()
  self.gameObject:SetActive(false)
end

function DiscListCtrl:Refresh()
  local bFilterDirty = self._panel._objFilter:IsDirty(AllEnum.OptionType.Disc)
  self._mapNode.imgFilterChoose:SetActive(bFilterDirty)
  self:FilterDisc()
  self:SortDisc()
  self:RefreshOrderState()
  local nCount = #self.tbSortedDisc
  self._mapNode.labEmpty.gameObject:SetActive(nCount == 0)
  self._mapNode.sv.gameObject:SetActive(0 < nCount)
  if 0 < nCount then
    self._mapNode.sv:Init(nCount, self, self.OnGridRefresh, self.OnGridBtnClick)
  end
end

function DiscListCtrl:RefreshSwitchText()
  local sKey = self.nListType == LIST_MAIN and "DiscFormation_SwitchSub" or "DiscFormation_SwitchMain"
  NovaAPI.SetTMPText(self._mapNode.txtSwitchSub, ConfigTable.GetUIText(sKey))
end

function DiscListCtrl:RefreshOrderState()
  self._mapNode.imgArrowUpEnable:SetActive(self.tbSortCfg.bOrder)
  self._mapNode.imgArrowUpDisable:SetActive(not self.tbSortCfg.bOrder)
  self._mapNode.imgArrowDownEnable:SetActive(not self.tbSortCfg.bOrder)
  self._mapNode.imgArrowDownDisable:SetActive(self.tbSortCfg.bOrder)
end

function DiscListCtrl:UnBindGrid(nInstanceId)
  self:UnbindCtrlByNode(self.tbGridCtrl[nInstanceId])
  self.tbGridCtrl[nInstanceId] = nil
end

function DiscListCtrl:UnbindAllGrids()
  for nInstanceId, _ in pairs(self.tbGridCtrl) do
    self:UnBindGrid(nInstanceId)
  end
  self.tbGridCtrl = {}
end

function DiscListCtrl:RefreshGrid(gridCtrl, mapDisc)
  gridCtrl:OnGridRefresh(mapDisc, self.mapNoteNeed, self.mapNoteCur, self.nListType, table.indexof(self.tbMainDisc, mapDisc.nId), table.indexof(self.tbSubDisc, mapDisc.nId))
end

function DiscListCtrl:RefreshVisibleGrids()
  for _, gridCtrl in pairs(self.tbGridCtrl) do
    if gridCtrl.mapDisc ~= nil then
      self:RefreshGrid(gridCtrl, gridCtrl.mapDisc)
    end
  end
end

function DiscListCtrl:OnGridRefresh(goGrid, gridIndex)
  local nInstanceId = goGrid:GetInstanceID()
  if not self.tbGridCtrl[nInstanceId] then
    self.tbGridCtrl[nInstanceId] = self:BindCtrlByNode(goGrid, GRID_CTRL_NAME)
  end
  local mapDisc = self.tbSortedDisc[gridIndex + 1]
  if mapDisc ~= nil then
    self:RefreshGrid(self.tbGridCtrl[nInstanceId], mapDisc)
  end
end

function DiscListCtrl:OnGridBtnClick(goGrid, gridIndex)
  local mapDisc = self.tbSortedDisc[gridIndex + 1]
  if mapDisc == nil then
    return
  end
  local nDiscId = mapDisc.nId
  local bMain = self.nListType == LIST_MAIN
  local tbCur = bMain and self.tbMainDisc or self.tbSubDisc
  local tbOther = bMain and self.tbSubDisc or self.tbMainDisc
  if table.indexof(tbCur, nDiscId) <= 0 and self:GetSelectCount(tbCur) >= SLOT_COUNT then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText(bMain and "DiscFormation_HintMainFull" or "DiscFormation_HintSubFull"))
    return
  end
  if table.indexof(tbOther, nDiscId) > 0 then
    EventManager.Hit(EventId.OpenMessageBox, {
      nType = AllEnum.MessageBox.Confirm,
      sContent = ConfigTable.GetUIText(bMain and "DiscFormation_MsgNeedSwitch" or "DiscFormation_MsgNeedSwitchMain"),
      callbackConfirm = function()
        self:ToggleDisc(tbOther, nDiscId)
        self:ToggleDisc(tbCur, nDiscId)
        self:OnSelectChange()
      end
    })
    return
  end
  self:ToggleDisc(tbCur, nDiscId)
  self:OnSelectChange()
end

function DiscListCtrl:OnSelectChange()
  self:CalcNote()
  self:RefreshVisibleGrids()
end

function DiscListCtrl:Awake()
  self.tbGridCtrl = {}
  self.bOpen = false
  self.nListType = LIST_MAIN
  self.tbMainDisc = {
    0,
    0,
    0
  }
  self.tbSubDisc = {
    0,
    0,
    0
  }
  self.mapNoteNeed = {}
  self.mapNoteCur = {}
end

function DiscListCtrl:OnEnable()
end

function DiscListCtrl:OnDisable()
  self.bOpen = false
  self:UnbindAllGrids()
end

function DiscListCtrl:OnDestroy()
end

function DiscListCtrl:OnBtnClick_Clear()
  for i = 1, SLOT_COUNT do
    self.tbMainDisc[i] = 0
    self.tbSubDisc[i] = 0
  end
  self:OnSelectChange()
end

function DiscListCtrl:OnBtnClick_Confirm()
  EventManager.Hit("ClosePreselectionDiscList", clone(self.tbMainDisc), clone(self.tbSubDisc))
end

function DiscListCtrl:OnBtnClick_SwitchSub()
  self.nListType = self.nListType == LIST_MAIN and LIST_SUB or LIST_MAIN
  self:RefreshSwitchText()
  self:Refresh()
end

function DiscListCtrl:OnBtnClick_Filter()
  EventManager.Hit(EventId.OpenPanel, PanelId.FilterPopupPanel, FILTER_OPTION, self._panel._objFilter)
end

function DiscListCtrl:OnBtnClick_Order()
  self.tbSortCfg.bOrder = not self.tbSortCfg.bOrder
  PlayerData.Filter:CacheDiscSort(self.tbSortCfg.nSortType, self.tbSortCfg.bOrder)
  self:Refresh()
end

function DiscListCtrl:OnEvent_FilterConfirm()
  if not self.bOpen then
    return
  end
  self:Refresh()
end

function DiscListCtrl:OnEvent_Detail(nDiscId)
  if not self.bOpen then
    return
  end
  if PlayerData.Disc:GetDiscById(nDiscId) == nil then
    EventManager.Hit(EventId.OpenPanel, PanelId.DiscSample, nDiscId, false)
    return
  end
  local tbOwnedId = {}
  
  local function addOwned(tbDisc)
    for _, nId in ipairs(tbDisc) do
      if 0 < nId and PlayerData.Disc:GetDiscById(nId) ~= nil then
        table.insert(tbOwnedId, nId)
      end
    end
  end
  
  addOwned(self.tbMainDisc)
  addOwned(self.tbSubDisc)
  if table.indexof(tbOwnedId, nDiscId) < 1 then
    table.insert(tbOwnedId, nDiscId)
  end
  EventManager.Hit(EventId.OpenPanel, PanelId.Disc, nDiscId, tbOwnedId)
end

function DiscListCtrl:OnEvent_SortRuleChange(nValue)
  if not self.bOpen then
    return
  end
  self.tbSortCfg.nSortType = PlayerData.Disc:GetDiscSortType()[nValue + 1]
  self.tbSortCfg.bOrder = false
  PlayerData.Filter:CacheDiscSort(self.tbSortCfg.nSortType, self.tbSortCfg.bOrder)
  self:Refresh()
end

return DiscListCtrl
