local SoldierEquipmentCtrl = class("SoldierEquipmentCtrl", BaseCtrl)
local TAB = {Gear = 1, Prop = 2}
local DOWN_COLUMN_WITH_TOP = 4
local DOWN_COLUMN_NO_TOP = 5
SoldierEquipmentCtrl._mapNodeConfig = {
  imgDragBg = {
    sNodeName = "goEquipmentLayout",
    sComponentName = "Image"
  },
  btnGear = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_btnGear"
  },
  imgGearNml = {},
  imgGearSel = {},
  btnProp = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_btnProp"
  },
  imgPropNml = {},
  imgPropSel = {},
  rtTopItem = {
    sNodeName = "TopItem",
    sComponentName = "RectTransform"
  },
  goTopItem = {},
  rtDownItem = {
    sNodeName = "DownItem",
    sComponentName = "RectTransform"
  },
  goDownItem = {},
  gridDownItem = {
    sNodeName = "DownItem",
    sComponentName = "GridLayoutGroup"
  },
  rayDragEventEquip = {
    sComponentName = "Empty4Raycast"
  }
}
SoldierEquipmentCtrl._mapEventConfig = {
  SoldierItemDragStart = "OnItemDragStart",
  SoldierItemDragging = "OnItemDragging",
  SoldierItemDragEnd = "OnItemDragEnd",
  SoldierEquipSwapGlow = "OnEvent_SoldierEquipSwapGlow"
}
SoldierEquipmentCtrl._mapRedDotConfig = {}

function SoldierEquipmentCtrl:Awake()
  self.nCurTab = TAB.Gear
  self.tbTopList = {}
  self.tbDownList = {}
  self.mapDownEquipCtrl = {}
  self._mapNode.goTopItem:SetActive(false)
  self._mapNode.goDownItem:SetActive(false)
  NovaAPI.SetComponentEnable(self._mapNode.imgDragBg, false)
  self:_RefreshTabImg()
end

function SoldierEquipmentCtrl:OnEnable()
  self._mapNode.rayDragEventEquip.gameObject:SetActive(false)
end

function SoldierEquipmentCtrl:OnDisable()
  self:_ClearList(self.tbTopList)
  self:_ClearList(self.tbDownList)
  self.mapDownEquipCtrl = {}
  NovaAPI.SetComponentEnable(self._mapNode.imgDragBg, false)
end

function SoldierEquipmentCtrl:ShowEquipmentList()
  self:Refresh()
end

function SoldierEquipmentCtrl:Refresh()
  self.levelData = PlayerData.SoldierData:GetCurLevelData()
  if self.levelData == nil then
    return
  end
  self:_RefreshTabImg()
  if self.nCurTab == TAB.Gear then
    self:_RefreshGearTab()
  else
    self:_RefreshPropTab()
  end
  local nodes = self._mapNode
  local LayoutRebuilder = CS.UnityEngine.UI.LayoutRebuilder
  if nodes.rtTopItem.gameObject.activeSelf then
    LayoutRebuilder.ForceRebuildLayoutImmediate(nodes.rtTopItem)
  end
  LayoutRebuilder.ForceRebuildLayoutImmediate(nodes.rtDownItem)
  LayoutRebuilder.ForceRebuildLayoutImmediate(nodes.imgDragBg.rectTransform)
end

function SoldierEquipmentCtrl:SwitchTab(nTab)
  if self.nCurTab == nTab then
    return
  end
  self.nCurTab = nTab
  self:Refresh()
end

function SoldierEquipmentCtrl:_RefreshTabImg()
  local bGear = self.nCurTab == TAB.Gear
  self._mapNode.imgGearSel.gameObject:SetActive(bGear)
  self._mapNode.imgGearNml.gameObject:SetActive(not bGear)
  self._mapNode.imgPropSel.gameObject:SetActive(not bGear)
  self._mapNode.imgPropNml.gameObject:SetActive(bGear)
end

function SoldierEquipmentCtrl:OnBtnClick_btnGear()
  self:SwitchTab(TAB.Gear)
end

function SoldierEquipmentCtrl:OnBtnClick_btnProp()
  self:SwitchTab(TAB.Prop)
end

function SoldierEquipmentCtrl:_CollectConsumables()
  local tbList = {}
  local mapItems = self.levelData:GetItems()
  for nItemId, nCount in pairs(mapItems) do
    if 0 < nCount then
      local mapCfg = ConfigTable.GetData("SoldierSpecialItem", nItemId)
      if mapCfg ~= nil and mapCfg.ItemType == GameEnum.SoldierItemType.Consumables then
        table.insert(tbList, {
          nItemId = nItemId,
          nCount = nCount,
          nUseType = mapCfg.UseType,
          nRarity = mapCfg.Rarity or 0,
          bHideCount = mapCfg.IsStacked ~= true
        })
      end
    end
  end
  table.sort(tbList, function(a, b)
    if a.nRarity ~= b.nRarity then
      return a.nRarity > b.nRarity
    end
    return a.nItemId < b.nItemId
  end)
  return tbList
end

function SoldierEquipmentCtrl:_CollectProps()
  local tbList = {}
  local mapItems = self.levelData:GetItems()
  for nItemId, nCount in pairs(mapItems) do
    if 0 < nCount then
      local mapCfg = ConfigTable.GetData("SoldierSpecialItem", nItemId)
      if mapCfg ~= nil and mapCfg.ItemType ~= GameEnum.SoldierItemType.Consumables then
        table.insert(tbList, {
          nItemId = nItemId,
          nCount = nCount,
          nRarity = mapCfg.Rarity or 0,
          bHideCount = mapCfg.IsStacked ~= true
        })
      end
    end
  end
  table.sort(tbList, function(a, b)
    if a.nRarity ~= b.nRarity then
      return a.nRarity > b.nRarity
    end
    return a.nItemId < b.nItemId
  end)
  return tbList
end

function SoldierEquipmentCtrl:_CollectEquips()
  local tbList = {}
  local tbUids = self.levelData:GetBackpackEquipUids()
  if tbUids == nil then
    return tbList
  end
  for _, nUid in ipairs(tbUids) do
    local equip = self.levelData:GetEquipByUid(nUid)
    if equip ~= nil then
      local cfg = ConfigTable.GetData("SoldierEquipment", equip.nTid)
      table.insert(tbList, {
        nTid = equip.nTid,
        nUid = nUid,
        nLayer = equip.nLayer or 0,
        nRarity = cfg ~= nil and cfg.Rarity or 0
      })
    end
  end
  table.sort(tbList, function(a, b)
    if a.nRarity ~= b.nRarity then
      return a.nRarity > b.nRarity
    end
    return a.nTid < b.nTid
  end)
  return tbList
end

function SoldierEquipmentCtrl:_RefreshGearTab()
  local tbConsume = self:_CollectConsumables()
  local tbEquip = self:_CollectEquips()
  local bHasTop = 0 < #tbConsume
  self._mapNode.rtTopItem.gameObject:SetActive(bHasTop)
  self._mapNode.gridDownItem.constraintCount = bHasTop and DOWN_COLUMN_WITH_TOP or DOWN_COLUMN_NO_TOP
  if bHasTop then
    self:_RenderTop(tbConsume)
  else
    self:_ClearList(self.tbTopList)
  end
  self:_RenderDown(tbEquip, true)
end

function SoldierEquipmentCtrl:_RefreshPropTab()
  local tbProp = self:_CollectProps()
  self._mapNode.rtTopItem.gameObject:SetActive(false)
  self._mapNode.gridDownItem.constraintCount = DOWN_COLUMN_NO_TOP
  self:_ClearList(self.tbTopList)
  self:_RenderDown(tbProp, false)
end

function SoldierEquipmentCtrl:_IsChestUseType(nUseType)
  return nUseType == GameEnum.SoldierUseType.Relic
end

function SoldierEquipmentCtrl:_IsReforgeUseType(nUseType)
  return nUseType == GameEnum.SoldierUseType.Consumables
end

function SoldierEquipmentCtrl:_RenderTop(tbData)
  local nNeed = #tbData
  for i = 1, nNeed do
    local go = self:_ReuseOrCreate(self.tbTopList, i, self._mapNode.goTopItem, self._mapNode.rtTopItem)
    local item = tbData[i]
    local nItemId = item.nItemId
    local ctrl = self:BindCtrlByNode(go, "Game.UI.Soldier.Sandtable.Items.SoldierDragItemCtrl")
    if self:_IsReforgeUseType(item.nUseType) then
      ctrl:SetReforgeItem({
        nItemId = nItemId,
        nCount = item.nCount
      }, item.bHideCount)
    else
      local fnCallback
      if self:_IsChestUseType(item.nUseType) then
        function fnCallback()
          local curLevelData = PlayerData.SoldierData:GetCurLevelData()
          
          if curLevelData ~= nil and curLevelData:CheckSandTableDisable() then
            EventManager.Hit(EventId.OpenPanel, PanelId.SoldierPropsTipsPanel, ctrl._mapNode.goItem.transform, nItemId, item.nCount)
            return
          end
          EventManager.Hit("SoldierItemUse_Request", nItemId)
        end
      end
      ctrl:SetSpecialItem(nItemId, item.nCount, fnCallback, item.bHideCount)
    end
    self.tbTopList[i] = ctrl
  end
  self:_ClearListFrom(self.tbTopList, nNeed + 1)
end

function SoldierEquipmentCtrl:_RenderDown(tbData, bEquip)
  self.mapDownEquipCtrl = {}
  local nNeed = #tbData
  for i = 1, nNeed do
    local go = self:_ReuseOrCreate(self.tbDownList, i, self._mapNode.goDownItem, self._mapNode.rtDownItem)
    local ctrl = self:BindCtrlByNode(go, "Game.UI.Soldier.Sandtable.Items.SoldierDragItemCtrl")
    if bEquip then
      ctrl:SetEquipItem({
        nTid = tbData[i].nTid,
        nUid = tbData[i].nUid,
        nLayer = tbData[i].nLayer,
        nSourceChessUid = 0,
        nSourceSlot = 0
      })
      self.mapDownEquipCtrl[tbData[i].nUid] = ctrl
    else
      local item = tbData[i]
      ctrl:SetSpecialItem(item.nItemId, item.nCount, nil, item.bHideCount)
    end
    self.tbDownList[i] = ctrl
  end
  self:_ClearListFrom(self.tbDownList, nNeed + 1)
end

function SoldierEquipmentCtrl:OnEvent_SoldierEquipSwapGlow(tbUids)
  if tbUids == nil or self.mapDownEquipCtrl == nil then
    return
  end
  for _, nUid in ipairs(tbUids) do
    local ctrl = self.mapDownEquipCtrl[nUid]
    if ctrl ~= nil then
      ctrl:SetGlow(true)
    end
  end
end

function SoldierEquipmentCtrl:_ReuseOrCreate(tbList, i, template, parent)
  local ctrl = tbList[i]
  local go
  if ctrl ~= nil then
    go = ctrl.gameObject
    self:UnbindCtrlByNode(ctrl)
    tbList[i] = nil
  else
    go = instantiate(template, parent)
  end
  go:SetActive(true)
  return go
end

function SoldierEquipmentCtrl:_ClearListFrom(tbList, nStart)
  for i = #tbList, nStart, -1 do
    local ctrl = tbList[i]
    if ctrl ~= nil then
      local go = ctrl.gameObject
      self:UnbindCtrlByNode(ctrl)
      destroy(go)
    end
    tbList[i] = nil
  end
end

function SoldierEquipmentCtrl:_ClearList(tbList)
  self:_ClearListFrom(tbList, 1)
end

function SoldierEquipmentCtrl:GetDragAreaInstanceId()
  return self._mapNode.rayDragEventEquip.gameObject:GetInstanceID()
end

function SoldierEquipmentCtrl:OnItemDragStart(objInsId, tbInfo)
  NovaAPI.SetComponentEnable(self._mapNode.imgDragBg, false)
  local bWorn = tbInfo ~= nil and tbInfo.nSourceChessUid ~= nil and tbInfo.nSourceChessUid ~= 0
  self._mapNode.rayDragEventEquip.gameObject:SetActive(bWorn)
end

function SoldierEquipmentCtrl:OnItemDragging(objInsId, nPointerInsId)
  local bInArea = nPointerInsId == self:GetDragAreaInstanceId()
  NovaAPI.SetComponentEnable(self._mapNode.imgDragBg, bInArea)
  if bInArea then
    self:SwitchTab(TAB.Gear)
  end
end

function SoldierEquipmentCtrl:OnItemDragEnd(objInsId, nPointerInsId)
  NovaAPI.SetComponentEnable(self._mapNode.imgDragBg, false)
  self._mapNode.rayDragEventEquip.gameObject:SetActive(false)
end

return SoldierEquipmentCtrl
