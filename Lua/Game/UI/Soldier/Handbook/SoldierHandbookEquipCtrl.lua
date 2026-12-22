local SoldierHandbookEquipCtrl = class("SoldierHandbookEquipCtrl", BaseCtrl)
local iconPath = "Icon/SoldierPartner/"
local tabType = {
  All = 1,
  Common = 2,
  Uncommon = 3,
  Special_Signature = 4,
  AffinityBadge = 5,
  Item = 6
}
local SoldierEquipType2TabType = {
  [GameEnum.SoldierEquipType.Common] = tabType.Common,
  [GameEnum.SoldierEquipType.Uncommon] = tabType.Uncommon,
  [GameEnum.SoldierEquipType.Special] = tabType.Special_Signature,
  [GameEnum.SoldierEquipType.Signature] = tabType.Special_Signature,
  [GameEnum.SoldierEquipType.AffinityBadge] = tabType.AffinityBadge
}
SoldierHandbookEquipCtrl._mapNodeConfig = {
  btn_tab = {
    nCount = 6,
    sComponentName = "UIButton",
    callback = "OnBtnClick_Tab"
  },
  tab_On = {nCount = 6},
  tab_Off = {nCount = 6},
  sv_loop = {
    sComponentName = "LoopScrollView"
  },
  DetailCtrl = {
    sNodeName = "PreviewRoot",
    sCtrlName = "Game.UI.Soldier.Handbook.SoldierHandbookEquipDetailCtrl"
  },
  txt_CollectionProgress = {sComponentName = "TMP_Text"},
  rtEquipUnCollectionProgress = {},
  txt_EquipUnCollectionProgress = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_DetailLock"
  }
}
SoldierHandbookEquipCtrl._mapEventConfig = {}
SoldierHandbookEquipCtrl._mapRedDotConfig = {}

function SoldierHandbookEquipCtrl:Awake()
end

function SoldierHandbookEquipCtrl:OnDestroy()
  self:Clear(false)
end

function SoldierHandbookEquipCtrl:Clear(bClearDetail)
  bClearDetail = bClearDetail or false
  if self.tbItemCtrl ~= nil then
    for _, v in pairs(self.tbItemCtrl) do
      if v.gameObject ~= nil then
        self:UnbindCtrlByNode(v)
      end
    end
    self.tbItemCtrl = {}
  end
  if bClearDetail then
    self._mapNode.DetailCtrl:Clear()
  end
end

function SoldierHandbookEquipCtrl:Init()
  self.tbItemCtrl = {}
  self:InitEquipList()
  self:SwitchToTab(tabType.All, true)
end

function SoldierHandbookEquipCtrl:InitEquipList()
  self.tbAllData = {}
  self.mapUnlockCount = {
    [tabType.Common] = 0,
    [tabType.Uncommon] = 0,
    [tabType.AffinityBadge] = 0,
    [tabType.Special_Signature] = 0,
    [tabType.Item] = 0
  }
  self.mapDataByType = {
    [tabType.Common] = {},
    [tabType.Uncommon] = {},
    [tabType.AffinityBadge] = {},
    [tabType.Special_Signature] = {},
    [tabType.Item] = {}
  }
  local nSeasonId = PlayerData.SoldierData:GetCurSelectSeasonId()
  local seasonConfig = ConfigTable.GetData("SoldierSeason", nSeasonId)
  if seasonConfig == nil then
    return
  end
  
  local function func_ForEach_Equip(mapEquip)
    if seasonConfig.EquipGroupId == mapEquip.GroupId and mapEquip.IsBookHide == false then
      local data = {
        cfg = mapEquip,
        nType = AllEnum.SoldierHandbookEquipType.Equip
      }
      table.insert(self.tbAllData, data)
      if PlayerData.SoldierData:CheckEquipUnlock(mapEquip.Id) then
        self.mapUnlockCount[SoldierEquipType2TabType[mapEquip.EquipType]] = self.mapUnlockCount[SoldierEquipType2TabType[mapEquip.EquipType]] + 1
      end
    end
  end
  
  ForEachTableLine(DataTable.SoldierEquipment, func_ForEach_Equip)
  
  local function func_ForEach_Item(mapItem)
    if seasonConfig.SpecialItemGroupId == mapItem.GroupId and mapItem.IsBookHide == false then
      local data = {
        cfg = mapItem,
        nType = AllEnum.SoldierHandbookEquipType.Item
      }
      table.insert(self.tbAllData, data)
      if PlayerData.SoldierData:CheckItemUnlock(mapItem.Id) then
        self.mapUnlockCount[tabType.Item] = self.mapUnlockCount[tabType.Item] + 1
      end
    end
  end
  
  ForEachTableLine(DataTable.SoldierSpecialItem, func_ForEach_Item)
  table.sort(self.tbAllData, function(a, b)
    local bUnlockA = self:CheckUnlock(a)
    local bUnlockB = self:CheckUnlock(b)
    if bUnlockA ~= bUnlockB then
      return bUnlockA
    end
    if a.nType ~= b.nType then
      return a.nType < b.nType
    end
    if a.cfg.Rarity ~= b.cfg.Rarity then
      return a.cfg.Rarity < b.cfg.Rarity
    end
    return a.cfg.Id < b.cfg.Id
  end)
  for i, v in ipairs(self.tbAllData) do
    if v.nType == AllEnum.SoldierHandbookEquipType.Equip then
      if v.cfg.EquipType == GameEnum.SoldierEquipType.Common then
        table.insert(self.mapDataByType[tabType.Common], v)
      elseif v.cfg.EquipType == GameEnum.SoldierEquipType.Uncommon then
        table.insert(self.mapDataByType[tabType.Uncommon], v)
      elseif v.cfg.EquipType == GameEnum.SoldierEquipType.Special or v.cfg.EquipType == GameEnum.SoldierEquipType.Signature then
        table.insert(self.mapDataByType[tabType.Special_Signature], v)
      elseif v.cfg.EquipType == GameEnum.SoldierEquipType.AffinityBadge then
        table.insert(self.mapDataByType[tabType.AffinityBadge], v)
      end
    elseif v.nType == AllEnum.SoldierHandbookEquipType.Item then
      table.insert(self.mapDataByType[tabType.Item], v)
    end
  end
end

function SoldierHandbookEquipCtrl:CheckUnlock(data)
  if data.nType == AllEnum.SoldierHandbookEquipType.Equip then
    return PlayerData.SoldierData:CheckEquipUnlock(data.cfg.Id)
  else
    return PlayerData.SoldierData:CheckItemUnlock(data.cfg.Id)
  end
end

function SoldierHandbookEquipCtrl:SwitchToTab(nTab, bForce)
  if self.nCurTab == nTab and not bForce then
    return
  end
  if self.nCurTab ~= nil then
    self._mapNode.tab_Off[self.nCurTab]:SetActive(true)
    self._mapNode.tab_On[self.nCurTab]:SetActive(false)
  else
    for i = 1, 6 do
      self._mapNode.tab_Off[i]:SetActive(true)
      self._mapNode.tab_On[i]:SetActive(false)
    end
  end
  self.nCurTab = nTab
  self._mapNode.tab_On[self.nCurTab]:SetActive(true)
  self._mapNode.tab_Off[self.nCurTab]:SetActive(false)
  self:RefreshEquipList()
end

function SoldierHandbookEquipCtrl:RefreshEquipList()
  self:Clear(false)
  self.tbCurData = {}
  self.nSelectIndex = 1
  if self.nCurTab == tabType.All then
    self.tbCurData = self.tbAllData
  else
    self.tbCurData = self.mapDataByType[self.nCurTab]
  end
  self._mapNode.sv_loop:SetAnim(0.06)
  self._mapNode.sv_loop:Init(#self.tbCurData, self, self.OnEquipRefreshGrid, self.OnEquipGridBtnClick, false)
  local nUnlockCount = 0
  if self.nCurTab == tabType.All then
    for _, v in pairs(self.mapUnlockCount) do
      nUnlockCount = nUnlockCount + v
    end
  else
    nUnlockCount = self.mapUnlockCount[self.nCurTab]
  end
  NovaAPI.SetTMPText(self._mapNode.txt_CollectionProgress, orderedFormat(ConfigTable.GetUIText("Soldier_Handbook_Equip_Unlock"), nUnlockCount, #self.tbCurData))
  self:RefreshDetail()
end

function SoldierHandbookEquipCtrl:OnEquipRefreshGrid(goGrid, gridIndex)
  local nIndex = gridIndex + 1
  local nInstanceId = goGrid:GetInstanceID()
  if not self.tbItemCtrl[nInstanceId] then
    self.tbItemCtrl[nInstanceId] = self:BindCtrlByNode(goGrid, "Game.UI.Soldier.Handbook.SoldierHandbookEquipItemCtrl")
  end
  self.tbItemCtrl[nInstanceId]:SetItemData(self.tbCurData[nIndex], self.nSelectIndex == nIndex)
end

function SoldierHandbookEquipCtrl:OnEquipGridBtnClick(goCell, gridIndex)
  local nIndex = gridIndex + 1
  self.nSelectIndex = nIndex
  EventManager.Hit("SoldierHandbookEquip_Selected", self.tbCurData[self.nSelectIndex])
  self:RefreshDetail()
end

function SoldierHandbookEquipCtrl:RefreshDetail()
  local bUnlock = self:CheckUnlock(self.tbCurData[self.nSelectIndex])
  self._mapNode.rtEquipUnCollectionProgress:SetActive(not bUnlock)
  self._mapNode.DetailCtrl:RefreshDetail(self.tbCurData[self.nSelectIndex])
end

function SoldierHandbookEquipCtrl:OnBtnClick_Tab(btn, nIndex)
  if nIndex == self.nCurTab then
    return
  end
  self:SwitchToTab(nIndex)
end

return SoldierHandbookEquipCtrl
