local DormFurnitureCustomizationCtrl = class("DormFurnitureCustomizationCtrl", BaseCtrl)
DormFurnitureCustomizationCtrl._mapNodeConfig = {
  rtFurnitureList = {},
  rtEmpty = {},
  svFurniture = {
    sComponentName = "LoopScrollView"
  },
  txt_Empty = {
    sComponentName = "TMP_Text",
    sLanguageId = "Dorm_Editor_EmptyFurniture"
  },
  furnitureListTog = {
    sComponentName = "UIButton",
    nCount = 7,
    callback = "OnBtnClick_FurnitureTabTog"
  },
  furnitureListTogCtrl = {
    sNodeName = "furnitureListTog",
    sCtrlName = "Game.UI.Dorm.DormEditor.DormFurnitureTogCtrl",
    nCount = 7
  },
  listTog = {
    sComponentName = "UIButton",
    nCount = 2,
    callback = "OnBtnClick_MainTabTog"
  },
  listTogCtrl = {
    sNodeName = "listTog",
    sCtrlName = "Game.UI.Dorm.DormEditor.DormFurnitureTogCtrl",
    nCount = 2
  },
  btnHomeMain = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Home"
  },
  btnBackMain = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Back"
  },
  FurnitureDetailRoot = {
    sCtrlName = "Game.UI.Dorm.DormFurnitureCustomization.DormFurnitureCustomizationDetailCtrl"
  },
  btnMake = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Make"
  },
  txtBtnMake = {
    sComponentName = "TMP_Text",
    sLanguageId = "DormCustomization_Make"
  },
  btnUnMake = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Make"
  },
  txtBtnUnMake = {
    sComponentName = "TMP_Text",
    sLanguageId = "DormCustomization_Make"
  },
  imgListIcon = {sComponentName = "Image"},
  txtListCount = {sComponentName = "TMP_Text"},
  goCoinTop = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_CoinTop"
  },
  imgIconTop = {sComponentName = "Image"},
  txtCountTop = {sComponentName = "TMP_Text"},
  btnBreak = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Break"
  },
  txtBtnBreak = {
    sComponentName = "TMP_Text",
    sLanguageId = "DormCustomization_Break"
  },
  btnUnBreak = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Break"
  },
  txtBtnUnBreak = {
    sComponentName = "TMP_Text",
    sLanguageId = "DormCustomization_Break"
  },
  txt_RewardNum = {sComponentName = "TMP_Text"},
  imgRewardNum = {},
  txt_Prompt = {
    sComponentName = "TMP_Text",
    sLanguageId = "Dorm_CustomizationBreakTips"
  },
  btnBatch = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Batch"
  },
  txtBtnBatch = {sComponentName = "TMP_Text"},
  rtEditorSelectContent = {sComponentName = "Animator"},
  rtEditorListContent = {sComponentName = "Animator"},
  txt_Choose = {
    sComponentName = "TMP_Text",
    sLanguageId = "DormCustomization_BatchTitle1"
  },
  txt_ChooseNum = {sComponentName = "TMP_Text"},
  rtTitle1 = {},
  txtTitlePreview = {
    sComponentName = "TMP_Text",
    sLanguageId = "DormCustomization_BatchTitle2"
  },
  rtListRewardItem = {},
  breakDownItem = {
    nCount = 4,
    sCtrlName = "Game.UI.TemplateEx.TemplateItemCtrl"
  },
  rtEditorBtn = {},
  btnCloseSelectContent = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_CloseBatch"
  },
  txtBtnCloseSelectContent = {
    sComponentName = "TMP_Text",
    sLanguageId = "Build_Btn_Close"
  },
  MainRoot = {}
}
DormFurnitureCustomizationCtrl._mapEventConfig = {
  DormFurnitureCustomizationGridDeleteBtn = "OnEvent_GridBtnDelete",
  DormFurnitureCustomizationDetailConfirm = "OnEvent_DetailConfirm",
  [EventId.CoinResChange] = "OnEvent_CoinResChange"
}
DormFurnitureCustomizationCtrl._mapRedDotConfig = {}
local nMaxBatchKind = 20
local nBatchExitAnimTime = 0.3
local iconRootPath = "UI/Dorm/Sprite/Edit/"
local mapFurnitureTogIcon = {
  [1] = "DormFurniture_tab2_furniture_",
  [2] = "DormFurniture_tab2_goods_",
  [3] = "DormFurniture_tab2_carpet_",
  [4] = "DormFurniture_tab2_wallfacing_",
  [5] = "DormFurniture_tab2_wall_",
  [6] = "DormFurniture_tab2_floor_",
  [7] = "DormFurniture_tab2_elevator_",
  [8] = "DormFurniture_tab2_special_"
}

function DormFurnitureCustomizationCtrl:Awake()
  self.tbFurTab1 = ConfigTable.GetConfigNumberArray("DormFurnitureTab_Furniture")
  self.tbFurTab2 = ConfigTable.GetConfigNumberArray("DormFurnitureTab_Fitment")
  self.nFurTabCount1 = #self.tbFurTab1
  self.nFurTabCount2 = #self.tbFurTab2
  self.nCoinId = ConfigTable.GetConfigNumber("DormFurnitureBuildDisItemId")
  self.nMaxFurnitureCount = ConfigTable.GetConfigNumber("DormFurnitureHaveLimit")
  self.tbFurTab = {}
  for _, nTab in ipairs(self.tbFurTab1) do
    if nTab <= 7 then
      table.insert(self.tbFurTab, nTab)
    end
  end
  for _, nTab in ipairs(self.tbFurTab2) do
    if nTab <= 7 then
      table.insert(self.tbFurTab, nTab)
    end
  end
  self.nFurTabCount = self.nFurTabCount1 + self.nFurTabCount2
  self.mapFurnitureCtrl = {}
  self.mapFurnitureType1 = {}
  self.mapFurnitureType2 = {}
  self.mapFurnitureBag = {}
  self.mapFurnitureUsedCount = {}
  self.nCurMainTab = 1
  self.nCurFurniturTab = 1
  self.bBatch = false
  self.mapBatchSelect = {}
end

function DormFurnitureCustomizationCtrl:FadeIn()
end

function DormFurnitureCustomizationCtrl:FadeOut()
end

function DormFurnitureCustomizationCtrl:OnEnable()
  self.animator = self.gameObject:GetComponent("Animator")
  self._mapNode.MainRoot:SetActive(false)
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    self._mapNode.MainRoot:SetActive(true)
    self:ResetFurnitrueListData()
    self:InitListToggle()
    self:SetSprite_Coin(self._mapNode.imgListIcon, self.nCoinId)
    self:SetSprite_Coin(self._mapNode.imgIconTop, self.nCoinId)
    self:OnEvent_CoinResChange()
    NovaAPI.SetTMPText(self._mapNode.txtBtnBatch, ConfigTable.GetUIText("DormCustomization_BatchMake"))
    self._mapNode.rtEditorSelectContent.gameObject:SetActive(false)
    self:SetBtnState()
    self.animator:Play("FurnitureCustomizationPanel_in")
  end
  
  local function GetDormBagInfo(mapFurnitureBag)
    self.mapFurnitureBag = mapFurnitureBag
    self.mapFurnitureUsedCount = PlayerData.PlayerDormData:GetUsedCount()
    cs_coroutine.start(wait)
  end
  
  PlayerData.PlayerDormData:GetBagInfo(GetDormBagInfo)
end

function DormFurnitureCustomizationCtrl:OnDisable()
  self:UnbindAllFurnitureGrid()
end

function DormFurnitureCustomizationCtrl:OnDestroy()
end

function DormFurnitureCustomizationCtrl:OnRelease()
end

function DormFurnitureCustomizationCtrl:UnbindAllFurnitureGrid()
  for _, mapCtrl in pairs(self.mapFurnitureCtrl) do
    self:UnbindCtrlByNode(mapCtrl)
  end
  self.mapFurnitureCtrl = {}
end

function DormFurnitureCustomizationCtrl:SetFurnitureTog()
  local tbToggle = self.tbFurTab
  if tbToggle == nil then
    return
  end
  for i = 1, 7 do
    if tbToggle[i] == nil then
      self._mapNode.furnitureListTogCtrl[i].gameObject:SetActive(false)
    else
      local nIdx = tbToggle[i]
      self._mapNode.furnitureListTogCtrl[i].gameObject:SetActive(true)
      self._mapNode.furnitureListTogCtrl[i]:SetText(ConfigTable.GetUIText(string.format("Dorm_FurnitureList_Tog%d", nIdx)))
      local spriteName = mapFurnitureTogIcon[nIdx]
      local spriteName1 = string.format("%s%s%s", iconRootPath, spriteName, "01")
      local spriteName2 = string.format("%s%s%s", iconRootPath, spriteName, "02")
      self._mapNode.furnitureListTogCtrl[i]:SetIconUnSel(spriteName2)
      self._mapNode.furnitureListTogCtrl[i]:SetIconSel(spriteName1)
    end
  end
end

function DormFurnitureCustomizationCtrl:InitListToggle()
  for nIdx, togCtrl in ipairs(self._mapNode.listTogCtrl) do
    togCtrl:SetDefaultDorm(nIdx == self.nCurMainTab)
    togCtrl:SetText(ConfigTable.GetUIText("Dorm_CustomizationMainToggle" .. nIdx))
  end
  for nIdx, togCtrl in ipairs(self._mapNode.furnitureListTogCtrl) do
    local nCurTabIdx = self.nCurFurniturTab
    togCtrl:SetDefaultDorm(nIdx == nCurTabIdx)
  end
  self._mapNode.rtFurnitureList:SetActive(true)
  self:SetFurnitureTog()
  self:RefreshFurnitureList()
end

function DormFurnitureCustomizationCtrl:ResetFurnitrueListData()
  self.mapFurnitureType1 = {
    [1] = {},
    [2] = {},
    [3] = {},
    [4] = {},
    [5] = {},
    [6] = {},
    [7] = {},
    [8] = {}
  }
  self.mapFurnitureType2 = {
    [1] = {},
    [2] = {},
    [3] = {},
    [4] = {},
    [5] = {},
    [6] = {},
    [7] = {},
    [8] = {}
  }
  
  local function foreachFurniture(mapData)
    if mapData.BuildPrice == 0 or mapData.DisPrice == 0 then
      return
    end
    local tbType1 = self.mapFurnitureType1[mapData.Tab]
    if tbType1 ~= nil then
      table.insert(tbType1, mapData.Id)
    end
    local tbType2 = self.mapFurnitureType2[mapData.Tab]
    if tbType2 ~= nil and 0 < self:GetBreakableCount(mapData.Id) then
      table.insert(tbType2, mapData.Id)
    end
  end
  
  ForEachTableLine(DataTable.DormFurniture, foreachFurniture)
  
  local function getFurnitureSortLevel(nId)
    local nTotalCount = self.mapFurnitureBag[nId] or 0
    if nTotalCount <= 0 then
      return 3
    elseif nTotalCount >= self.nMaxFurnitureCount then
      return 2
    end
    return 1
  end
  
  local function sortFurniture1(a, b)
    local nLevelA = getFurnitureSortLevel(a)
    local nLevelB = getFurnitureSortLevel(b)
    if nLevelA ~= nLevelB then
      return nLevelA < nLevelB
    end
    return a < b
  end
  
  local function sortFurniture2(a, b)
    local nCountA = self:GetFurnitureCount(a)
    local nCountB = self:GetFurnitureCount(b)
    local bHasA = 0 < nCountA
    local bHasB = 0 < nCountB
    if bHasA ~= bHasB then
      return bHasA
    end
    return a < b
  end
  
  for _, tbFurniture in pairs(self.mapFurnitureType1) do
    table.sort(tbFurniture, sortFurniture1)
  end
  for _, tbFurniture in pairs(self.mapFurnitureType2) do
    table.sort(tbFurniture, sortFurniture2)
  end
end

function DormFurnitureCustomizationCtrl:GetFurnitureCount(nId)
  local nTotalCount = self.mapFurnitureBag[nId] or 0
  local nCurUsedCount = 0
  for _, mapRoomUsedCount in pairs(self.mapFurnitureUsedCount) do
    nCurUsedCount = nCurUsedCount + (mapRoomUsedCount[nId] or 0)
  end
  nTotalCount = nTotalCount - nCurUsedCount
  return nTotalCount
end

function DormFurnitureCustomizationCtrl:GetBreakableCount(nId)
  local nTotalCount = self.mapFurnitureBag[nId] or 0
  return math.max(0, math.min(self:GetFurnitureCount(nId), nTotalCount - 1))
end

function DormFurnitureCustomizationCtrl:RefreshFurnitureList()
  local nCurTabIdx = self.tbFurTab[self.nCurFurniturTab]
  local tbCurTab = self.nCurMainTab == 1 and self.mapFurnitureType1[nCurTabIdx] or self.mapFurnitureType2[nCurTabIdx]
  if 0 < #tbCurTab then
    self._mapNode.svFurniture.gameObject:SetActive(true)
    self._mapNode.rtEmpty.gameObject:SetActive(false)
    self._mapNode.svFurniture:Init(#tbCurTab, self, self.OnFurnitureGridRefresh, self.OnFurnitureBtnClickGrid, true)
  else
    self._mapNode.svFurniture.gameObject:SetActive(false)
    self._mapNode.rtEmpty.gameObject:SetActive(true)
  end
end

function DormFurnitureCustomizationCtrl:InitFurnitureList()
  if self.nCurMainTab == 3 then
    return
  end
  local nCurTabIdx = self.tbFurTab[self.nCurFurniturTab]
  local tbCurTab = self.nCurMainTab == 1 and self.mapFurnitureType1[nCurTabIdx] or self.mapFurnitureType2[nCurTabIdx]
  local tbCount = #tbCurTab
  if 0 < tbCount then
    self._mapNode.svFurniture.gameObject:SetActive(true)
    self._mapNode.rtEmpty.gameObject:SetActive(false)
    self._mapNode.svFurniture:Init(tbCount, self, self.OnFurnitureGridRefresh, self.OnFurnitureBtnClickGrid, false)
  else
    self._mapNode.svFurniture.gameObject:SetActive(false)
    self._mapNode.rtEmpty.gameObject:SetActive(true)
  end
end

function DormFurnitureCustomizationCtrl:SetBtnState()
  local bHasBatchSelect = false
  for _, nCount in pairs(self.mapBatchSelect) do
    if 0 < nCount then
      bHasBatchSelect = true
      break
    end
  end
  self._mapNode.txt_Prompt.gameObject:SetActive(not self.bBatch and self.nCurMainTab ~= 1)
  self._mapNode.btnBatch.gameObject:SetActive(not self.bBatch)
  self._mapNode.btnBreak.gameObject:SetActive(self.bBatch and self.nCurMainTab ~= 1 and bHasBatchSelect)
  self._mapNode.btnUnBreak.gameObject:SetActive(self.bBatch and self.nCurMainTab ~= 1 and not bHasBatchSelect)
  self._mapNode.imgRewardNum:SetActive(false)
  self._mapNode.btnMake.gameObject:SetActive(self.bBatch and self.nCurMainTab == 1 and bHasBatchSelect)
  self._mapNode.btnUnMake.gameObject:SetActive(self.bBatch and self.nCurMainTab == 1 and not bHasBatchSelect)
  if self.bBatch then
    NovaAPI.SetTMPText(self._mapNode.txt_ChooseNum, string.format("%d/%d", self:GetBatchSelectKindCount(), nMaxBatchKind))
    local bBreak = self.nCurMainTab ~= 1
    self._mapNode.rtTitle1:SetActive(bBreak)
    self._mapNode.rtListRewardItem:SetActive(bBreak)
  end
end

function DormFurnitureCustomizationCtrl:EnterBatchMode()
  self.bBatch = true
  self.mapBatchSelect = {}
  self._mapNode.rtEditorSelectContent.gameObject:SetActive(true)
  self._mapNode.rtEditorListContent:Play("rtEditorListContent_in")
  self._mapNode.rtEditorSelectContent:Play("rtEditorSelectContent_in")
end

function DormFurnitureCustomizationCtrl:ExitBatchMode(bPlayAnim)
  local bWasBatch = self.bBatch
  self.bBatch = false
  self.mapBatchSelect = {}
  if bPlayAnim then
    self._mapNode.rtEditorListContent:Play("rtEditorListContent_out")
    self._mapNode.rtEditorSelectContent:Play("rtEditorSelectContent_out")
    EventManager.Hit(EventId.TemporaryBlockInput, nBatchExitAnimTime)
    self:AddTimer(1, nBatchExitAnimTime, function()
      self._mapNode.rtEditorSelectContent.gameObject:SetActive(false)
    end, true, true, true, nil)
  else
    if bWasBatch then
      self._mapNode.rtEditorListContent:Play("rtEditorListContent_out", -1, 1)
      self._mapNode.rtEditorListContent:Update(0)
    end
    self._mapNode.rtEditorSelectContent.gameObject:SetActive(false)
  end
end

function DormFurnitureCustomizationCtrl:SetMakeCost()
  local nTotalCount = 0
  for nId, nCount in pairs(self.mapBatchSelect) do
    local mapFurnitureCfg = ConfigTable.GetData("DormFurniture", nId)
    if mapFurnitureCfg ~= nil then
      nTotalCount = nTotalCount + nCount * mapFurnitureCfg.BuildPrice
    end
  end
  local sStr
  local nCurCount = PlayerData.Item:GetItemCountByID(self.nCoinId)
  if nTotalCount > nCurCount then
    sStr = orderedFormat("<color=#fa4e6c>{0}</color>", nTotalCount)
  else
    sStr = tostring(nTotalCount)
  end
  NovaAPI.SetTMPText(self._mapNode.txtListCount, sStr)
end

function DormFurnitureCustomizationCtrl:SetBreakCount()
  local nTotalCount = 0
  for nId, nCount in pairs(self.mapBatchSelect) do
    local mapFurnitureCfg = ConfigTable.GetData("DormFurniture", nId)
    if mapFurnitureCfg ~= nil then
      nTotalCount = nTotalCount + nCount * mapFurnitureCfg.DisPrice
    end
  end
  local sStr = orderedFormat(ConfigTable.GetUIText("Dorm_FurnitureCustomization_Title1"), self.nCoinId, nTotalCount)
  NovaAPI.SetTMPText(self._mapNode.txt_RewardNum, sStr)
  for i, ctrlItem in ipairs(self._mapNode.breakDownItem) do
    ctrlItem.gameObject:SetActive(true)
    if i == 1 then
      ctrlItem:SetItem(self.nCoinId, nil, nTotalCount, nil, nil, nil, nil, true)
    else
      ctrlItem:SetItem(0)
    end
  end
end

function DormFurnitureCustomizationCtrl:OnFurnitureGridRefresh(goGrid, idx)
  if self.nCurMainTab == 3 then
    return
  end
  local nCurTabIdx = self.tbFurTab[self.nCurFurniturTab]
  local tbCurTab = self.nCurMainTab == 1 and self.mapFurnitureType1[nCurTabIdx] or self.mapFurnitureType2[nCurTabIdx]
  idx = idx + 1
  local nFurnitureId = tbCurTab[idx]
  local nInstanceId = goGrid:GetInstanceID()
  if self.mapFurnitureCtrl[nInstanceId] == nil then
    local mapCtrl = self:BindCtrlByNode(goGrid, "Game.UI.Dorm.DormFurnitureCustomization.TemplateDormFurnitureItem")
    self.mapFurnitureCtrl[nInstanceId] = mapCtrl
  end
  local nTotalCount = self.mapFurnitureBag[nFurnitureId] or 0
  local nShowCount = self.nCurMainTab == 1 and nTotalCount or self:GetBreakableCount(nFurnitureId)
  self.mapFurnitureCtrl[nInstanceId]:Refresh(nFurnitureId, nShowCount, 0)
  self.mapFurnitureCtrl[nInstanceId]:SetMax(self.nCurMainTab == 1 and nTotalCount >= self.nMaxFurnitureCount)
  if self.bBatch then
    local nCount = self.mapBatchSelect[nFurnitureId] or 0
    self.mapFurnitureCtrl[nInstanceId]:SetBatchSelect(nCount)
  else
    self.mapFurnitureCtrl[nInstanceId]:SetBatchSelect(0)
  end
end

function DormFurnitureCustomizationCtrl:GetBatchSelectKindCount()
  local nKind = 0
  for _, nCount in pairs(self.mapBatchSelect) do
    if 0 < nCount then
      nKind = nKind + 1
    end
  end
  return nKind
end

function DormFurnitureCustomizationCtrl:OnFurnitureBtnClickGrid(goGrid, idx)
  self._mapNode.svFurniture:SetScrollGridPos(idx, 0, 1)
  idx = idx + 1
  local nCurTabIdx = self.tbFurTab[self.nCurFurniturTab]
  local tbCurTab = self.nCurMainTab == 1 and self.mapFurnitureType1[nCurTabIdx] or self.mapFurnitureType2[nCurTabIdx]
  local nFurnitureId = tbCurTab[idx]
  if self.bBatch then
    local nInstanceId = goGrid:GetInstanceID()
    if self.mapFurnitureCtrl[nInstanceId] ~= nil then
      local btn = self.mapFurnitureCtrl[nInstanceId]:GetBtnComp()
      local nAddCount = 0
      if btn.Operate_Type == 0 then
        nAddCount = 1
      elseif btn.Operate_Type == 3 then
        nAddCount = math.floor(2 ^ btn.CurrentGear)
      end
      local nTotalCount = self.mapFurnitureBag[nFurnitureId]
      if nTotalCount == 0 or nTotalCount == nil then
        self.mapFurnitureCtrl[nInstanceId]:OnBtnClick_Info()
        return
      end
      local nSelCount = self.mapBatchSelect[nFurnitureId] or 0
      local nSelMax
      if self.nCurMainTab == 1 then
        nSelMax = self.nMaxFurnitureCount - nTotalCount
      else
        nSelMax = self:GetBreakableCount(nFurnitureId)
      end
      if nSelCount >= nSelMax then
        local sKey = self.nCurMainTab == 1 and "DormCustomization_SelLimit1" or "DormCustomization_SelLimit2"
        EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText(sKey))
        return
      end
      if 0 >= (self.mapBatchSelect[nFurnitureId] or 0) and self:GetBatchSelectKindCount() >= nMaxBatchKind then
        EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("DormCustomization_SelLimit"))
        return
      end
      if self.mapBatchSelect[nFurnitureId] == nil then
        self.mapBatchSelect[nFurnitureId] = 0
      end
      local nTemp = self.mapBatchSelect[nFurnitureId] + nAddCount
      self.mapBatchSelect[nFurnitureId] = math.min(nTemp, nSelMax)
      if self.nCurMainTab == 1 then
        self:SetMakeCost()
      else
        self:SetBreakCount()
      end
      self.mapFurnitureCtrl[nInstanceId]:SetBatchSelect(self.mapBatchSelect[nFurnitureId])
      self:SetBtnState()
    end
  else
    local nBagCount = self.mapFurnitureBag[nFurnitureId] or 0
    local nFreeCount = self:GetFurnitureCount(nFurnitureId)
    local nTotalCount = self.mapFurnitureBag[nFurnitureId] or 0
    if 0 < nBagCount then
      self._mapNode.FurnitureDetailRoot:OpenPanel(self.nCurMainTab, nFurnitureId, nTotalCount, nFreeCount)
    else
      local nInstanceId = goGrid:GetInstanceID()
      if self.mapFurnitureCtrl[nInstanceId] ~= nil then
        local mapCtrl = self.mapFurnitureCtrl[nInstanceId]
        mapCtrl:OnBtnClick_Info()
      end
    end
  end
end

function DormFurnitureCustomizationCtrl:GetBatchSelectItems()
  local tbItems = {}
  for nId, nCount in pairs(self.mapBatchSelect) do
    if 0 < nCount then
      table.insert(tbItems, {Tid = nId, Qty = nCount})
    end
  end
  table.sort(tbItems, function(a, b)
    return a.Tid < b.Tid
  end)
  return tbItems
end

function DormFurnitureCustomizationCtrl:OnBuildDecSuccess(mapChangeInfo)
  local function GetDormBagInfo(mapFurnitureBag)
    self.mapFurnitureBag = mapFurnitureBag
    
    self.mapFurnitureUsedCount = PlayerData.PlayerDormData:GetUsedCount()
    if self.bBatch then
      self.mapBatchSelect = {}
    else
      self:ExitBatchMode(false)
    end
    self:ResetFurnitrueListData()
    self:RefreshFurnitureList()
    self:SetBtnState()
    if self.bBatch then
      if self.nCurMainTab == 1 then
        self:SetMakeCost()
      else
        self:SetBreakCount()
      end
    end
    if mapChangeInfo ~= nil then
      UTILS.OpenReceiveByChangeInfo(mapChangeInfo)
    end
  end
  
  PlayerData.PlayerDormData:GetBagInfo(GetDormBagInfo)
end

function DormFurnitureCustomizationCtrl:SubmitMake(tbItems, fnSuccess)
  if #tbItems == 0 then
    return false
  end
  local nTotalCost = 0
  for _, mapItem in ipairs(tbItems) do
    local mapFurnitureCfg = ConfigTable.GetData("DormFurniture", mapItem.Tid)
    if mapFurnitureCfg == nil then
      return false
    end
    nTotalCost = nTotalCost + mapItem.Qty * mapFurnitureCfg.BuildPrice
  end
  local nCurCoinCount = PlayerData.Item:GetItemCountByID(self.nCoinId)
  if nTotalCost > nCurCoinCount then
    local function funcOpenBuyGem()
      self._mapNode.FurnitureDetailRoot:OnBtnClick_Close()
      
      local JumpUtil = require("Game.Common.Utils.JumpUtil")
      JumpUtil.JumpTo(19)
    end
    
    PlayerData.Coin:ExchangeFurnitureCoin(nTotalCost, funcOpenBuyGem)
    return
  end
  
  local function Callback(mapChangeInfo)
    if type(fnSuccess) == "function" then
      fnSuccess()
    end
    self:OnBuildDecSuccess(mapChangeInfo)
  end
  
  PlayerData.PlayerDormData:DormFurnitureBuild(tbItems, Callback)
  return true
end

function DormFurnitureCustomizationCtrl:OnBtnClick_Make()
  self:SubmitMake(self:GetBatchSelectItems())
end

function DormFurnitureCustomizationCtrl:SubmitBreak(tbItems, fnSuccess)
  if #tbItems == 0 then
    return false
  end
  for _, mapItem in ipairs(tbItems) do
    local nHaveCount = self.mapFurnitureBag[mapItem.Tid] or 0
    local nFreeCount = self:GetFurnitureCount(mapItem.Tid)
    if nFreeCount < mapItem.Qty then
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("DormCustomization_BreakFreeNotEnough") or "")
      return false
    end
    if nHaveCount <= mapItem.Qty then
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("DormCustomization_BreakKeepOne") or "")
      return false
    end
  end
  
  local function Callback(mapChangeInfo)
    if type(fnSuccess) == "function" then
      fnSuccess()
    end
    self:OnBuildDecSuccess(mapChangeInfo)
  end
  
  PlayerData.PlayerDormData:DormFurnitureDecompose(tbItems, Callback)
  return true
end

function DormFurnitureCustomizationCtrl:OnBtnClick_Break()
  local function confirmCallback()
    self:SubmitBreak(self:GetBatchSelectItems())
  end
  
  local tbItem = {}
  local nTotalCount = 0
  for nFurnitureId, nCount in pairs(self.mapBatchSelect) do
    if 0 < nCount then
      table.insert(tbItem, {nTid = nFurnitureId, nCount = nCount})
      local mapFurnitureCfg = ConfigTable.GetData("DormFurniture", nFurnitureId)
      if mapFurnitureCfg ~= nil then
        nTotalCount = nTotalCount + nCount * mapFurnitureCfg.DisPrice
      end
    end
  end
  if #tbItem == 0 then
    return
  end
  local sContent = orderedFormat(ConfigTable.GetUIText("DormCustomization_DisHint"), nTotalCount, self.nCoinId)
  local msg = {
    nType = AllEnum.MessageBox.Item,
    sContent = sContent,
    tbItem = tbItem,
    callbackConfirm = confirmCallback
  }
  EventManager.Hit(EventId.OpenMessageBox, msg)
end

function DormFurnitureCustomizationCtrl:OnEvent_DetailConfirm(nState, nFurnitureId, nCount)
  if nFurnitureId == nil or nCount == nil or nCount <= 0 then
    return
  end
  local tbItems = {
    {Tid = nFurnitureId, Qty = nCount}
  }
  
  local function CloseDetail()
    self._mapNode.FurnitureDetailRoot:OnBtnClick_Close()
  end
  
  if nState == 1 then
    self:SubmitMake(tbItems, CloseDetail)
  else
    self:SubmitBreak(tbItems, CloseDetail)
  end
end

function DormFurnitureCustomizationCtrl:OnBtnClick_MainTabTog(btn, nIdx)
  if nIdx == self.nCurMainTab then
    return
  end
  
  local function doSwitch()
    self:ExitBatchMode(false)
    local nCurTab = self.nCurMainTab
    self.nCurMainTab = nIdx
    if nCurTab ~= nil then
      self._mapNode.listTogCtrl[nCurTab]:SetDefault(false)
    end
    self._mapNode.listTogCtrl[nIdx]:SetDefault(true)
    self:InitFurnitureList()
    if self.nCurMainTab == 1 then
      NovaAPI.SetTMPText(self._mapNode.txtBtnBatch, ConfigTable.GetUIText("DormCustomization_BatchMake"))
    else
      NovaAPI.SetTMPText(self._mapNode.txtBtnBatch, ConfigTable.GetUIText("DormCustomization_BatchBreak"))
    end
    self:SetBtnState()
  end
  
  if self.bBatch then
    local msg = {
      nType = AllEnum.MessageBox.Confirm,
      sContent = ConfigTable.GetUIText("DormCustomization_BatchChangeTogHint"),
      callbackConfirm = doSwitch
    }
    EventManager.Hit(EventId.OpenMessageBox, msg)
  else
    doSwitch()
  end
end

function DormFurnitureCustomizationCtrl:OnBtnClick_FurnitureTabTog(btn, nIdx)
  local nCurTab = self.nCurFurniturTab
  if nCurTab == nIdx then
    return
  end
  self.nCurFurniturTab = nIdx
  if nCurTab ~= nil then
    self._mapNode.furnitureListTogCtrl[nCurTab]:SetDefaultDorm(false)
  end
  self._mapNode.furnitureListTogCtrl[nIdx]:SetDefaultDorm(true)
  self:InitFurnitureList()
end

function DormFurnitureCustomizationCtrl:OnBtnClick_Back()
  EventManager.Hit(EventId.ClosePanel, PanelId.DormFurnitureCustomizationPanel)
end

function DormFurnitureCustomizationCtrl:OnBtnClick_Home()
  EventManager.Hit(EventId.ClosePanel, PanelId.DormFurnitureCustomizationPanel)
  EventManager.Hit(EventId.ClosePanel, PanelId.DormMainMenuPanel)
  EventManager.Hit(EventId.UIHomeConfirm, PanelId.DormPanel)
end

function DormFurnitureCustomizationCtrl:OnBtnClick_Batch()
  self:EnterBatchMode()
  self:SetBtnState()
  if self.nCurMainTab == 1 then
    self:SetMakeCost()
  else
    self:SetBreakCount()
  end
end

function DormFurnitureCustomizationCtrl:OnBtnClick_CoinTop(btn)
  UTILS.ClickItemGridWithTips(self.nCoinId, btn.transform, true, true)
end

function DormFurnitureCustomizationCtrl:OnBtnClick_CloseBatch()
  if self.bBatch then
    self:ExitBatchMode(true)
    self._mapNode.svFurniture:ForceRefresh()
    self:SetBtnState()
    return
  end
end

function DormFurnitureCustomizationCtrl:OnEvent_GridBtnDelete(goGrid, btn)
  if not self.bBatch then
    return
  end
  local nIdx = tonumber(goGrid.name)
  if nIdx == nil then
    return
  end
  nIdx = nIdx + 1
  local nCurTabIdx = self.tbFurTab[self.nCurFurniturTab]
  local tbCurTab = self.nCurMainTab == 1 and self.mapFurnitureType1[nCurTabIdx] or self.mapFurnitureType2[nCurTabIdx]
  local nFurnitureId = tbCurTab[nIdx]
  local nDelCount = 0
  if btn.Operate_Type == 0 then
    nDelCount = 1
  elseif btn.Operate_Type == 3 then
    nDelCount = math.floor(2 ^ btn.CurrentGear)
  end
  if self.mapBatchSelect[nFurnitureId] == nil then
    return
  end
  self.mapBatchSelect[nFurnitureId] = self.mapBatchSelect[nFurnitureId] - nDelCount
  if 0 > self.mapBatchSelect[nFurnitureId] then
    self.mapBatchSelect[nFurnitureId] = 0
  end
  local nSelCount = self.mapBatchSelect[nFurnitureId]
  if nSelCount <= 0 then
    self.mapBatchSelect[nFurnitureId] = nil
  end
  if self.nCurMainTab == 1 then
    self:SetMakeCost()
  else
    self:SetBreakCount()
  end
  local nInstanceId = goGrid:GetInstanceID()
  self.mapFurnitureCtrl[nInstanceId]:SetBatchSelect(nSelCount)
  self:SetBtnState()
end

function DormFurnitureCustomizationCtrl:OnEvent_CoinResChange()
  local nCount = PlayerData.Item:GetItemCountByID(self.nCoinId)
  local nMaxCount = 999999
  if nCount then
    if nCount > nMaxCount then
      NovaAPI.SetTMPText(self._mapNode.txtCountTop, self:ThousandsNumber(nMaxCount) .. "+")
    else
      NovaAPI.SetTMPText(self._mapNode.txtCountTop, self:ThousandsNumber(nCount))
    end
  end
  if self.bBatch and self.nCurMainTab == 1 then
    self:SetMakeCost()
  end
end

return DormFurnitureCustomizationCtrl
