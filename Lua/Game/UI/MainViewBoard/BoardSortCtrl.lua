local BoardSortCtrl = class("BoardSortCtrl", BaseCtrl)
BoardSortCtrl._mapNodeConfig = {
  itemChar = {
    sCtrlName = "Game.UI.MainViewBoard.BoardCharCtrl"
  },
  eventDrag = {
    sNodeName = "btnSortItem",
    sComponentName = "UIDrag",
    callback = "OnUIDrag_Drag"
  },
  trSortItem = {
    sNodeName = "btnSortItem",
    sComponentName = "RectTransform"
  },
  raySortItem = {
    sNodeName = "btnSortItem",
    sComponentName = "Empty4Raycast"
  },
  rayDragEvent = {
    sNodeName = "btnDragEvent",
    sComponentName = "Empty4Raycast"
  },
  btnSortItem = {
    sNodeName = "btnSortItem",
    sComponentName = "Button",
    callback = "OnBtnClick_SortItem"
  },
  goEmpty = {}
}
BoardSortCtrl._mapEventConfig = {
  [EventId.BoardItemDragStart] = "OnBoardItemDragStart",
  [EventId.BoardItemDragEnd] = "OnBoardItemDragEnd"
}
local item_spacing = 15.6
local item_Width = 170

local function clamp(x, min, max)
  return math.max(math.min(x, max), min)
end

function BoardSortCtrl:InitSortingOrder(nSortOrder, goDragMin, goDragMax, tbOrderItem)
  self.nInitSortingOrder = nSortOrder
  self.goDragMin = goDragMin
  self.goDragMax = goDragMax
  self.tbOrderItem = tbOrderItem
end

function BoardSortCtrl:RefreshSortItem(nId, nIndex)
  self.bEmpty = nId == nil
  self.nId = nId
  self.nIndex = nIndex
  self.nItemHeight = self.gameObject:GetComponent("RectTransform").rect.height
  self.nItemWidth = self.gameObject:GetComponent("RectTransform").rect.width
  self._mapNode.goEmpty.gameObject:SetActive(nil == nId)
  self._mapNode.itemChar.gameObject:SetActive(nil ~= nId)
  self._mapNode.eventDrag:SetDragEnable(not self.bEmpty)
  if nil ~= nId then
    self._mapNode.itemChar:SetItemSortData(nId, nIndex)
  end
  if nil ~= self.tweener then
    self.tweener:Kill()
    self.tweener = nil
  end
  self._mapNode.trSortItem.localPosition = Vector3(0, 0, 0)
  self.itemCanvas = self.gameObject:GetComponent("Canvas")
  NovaAPI.SetCanvasOverrideSorting(self.itemCanvas, false)
  self._mapNode.rayDragEvent.gameObject:SetActive(false)
end

function BoardSortCtrl:GetItemBtnInstanceId()
  return self._mapNode.rayDragEvent.gameObject:GetInstanceID()
end

function BoardSortCtrl:PlayItemMoveAnim(nIndex)
  local endPos
  local targetItem = self.tbOrderItem ~= nil and self.tbOrderItem[nIndex] or nil
  if targetItem ~= nil then
    local localPos = self.gameObject.transform:InverseTransformPoint(targetItem.gameObject.transform.position)
    endPos = Vector2(localPos.x, localPos.y)
  else
    endPos = Vector2((self.nItemWidth + item_spacing) * (nIndex - self.nIndex), 0)
  end
  self.tweener = self._mapNode.trSortItem:DOAnchorPos(endPos, 0.1):SetUpdate(true)
end

function BoardSortCtrl:GetSlotLocalPos(nIndex)
  local slotItem = self.tbOrderItem ~= nil and self.tbOrderItem[nIndex] or nil
  if slotItem == nil then
    return 0, 0
  end
  local localPos = self.gameObject.transform:InverseTransformPoint(slotItem.gameObject.transform.position)
  return localPos.x, localPos.y
end

function BoardSortCtrl:SetItemPos(dragPos)
  local localPos = GameUIUtils.ScreenPointToLocalPoint(dragPos, self.gameObject.transform)
  local nPosX = clamp(localPos.x, self.nDragMinPosX, self.nDragMaxPosX)
  local nPosY = clamp(localPos.y, self.nDragMinPosY, self.nDragMaxPosY)
  self._mapNode.trSortItem.localPosition = Vector3(nPosX, nPosY + self.nItemHeight * 0.25, 0)
  return nPosX, nPosY
end

function BoardSortCtrl:GetNearestSlot(nPosX, nPosY)
  local nNearestIdx, nNearestDist
  for nIdx, item in ipairs(self.tbOrderItem or {}) do
    if item.gameObject.activeSelf then
      local nSlotX, nSlotY = self:GetSlotLocalPos(nIdx)
      local nDist = (nSlotX - nPosX) ^ 2 + (nSlotY - nPosY) ^ 2
      if nNearestDist == nil or nNearestDist > nDist then
        nNearestIdx, nNearestDist = nIdx, nDist
      end
    end
  end
  return nNearestIdx
end

function BoardSortCtrl:CalDragRange()
  local transform = self.gameObject:GetComponent("Transform")
  if self.tbOrderItem == nil then
    self.nDragMinPosX = transform:InverseTransformPoint(self.goDragMin.position).x + item_Width / 2
    self.nDragMaxPosX = transform:InverseTransformPoint(self.goDragMax.position).x - item_Width / 2
    self.nDragMinPosY = 0
    self.nDragMaxPosY = 0
    return
  end
  self.nDragMinPosX, self.nDragMaxPosX = 0, 0
  self.nDragMinPosY, self.nDragMaxPosY = 0, 0
  for _, item in ipairs(self.tbOrderItem) do
    if item.gameObject.activeSelf then
      local localPos = transform:InverseTransformPoint(item.gameObject.transform.position)
      self.nDragMinPosX = math.min(self.nDragMinPosX, localPos.x)
      self.nDragMaxPosX = math.max(self.nDragMaxPosX, localPos.x)
      self.nDragMinPosY = math.min(self.nDragMinPosY, localPos.y)
      self.nDragMaxPosY = math.max(self.nDragMaxPosY, localPos.y)
    end
  end
end

function BoardSortCtrl:OnUIDrag_Drag(mDrag)
  if mDrag.DragEventType == AllEnum.UIDragType.DragStart then
    self.nLastTargetIdx = self.nIndex
    self:CalDragRange()
    self:SetItemPos(mDrag.EventData.position)
    self._mapNode.raySortItem.enabled = false
    self._mapNode.rayDragEvent.enabled = false
    EventManager.Hit(EventId.BoardItemDragStart, self.gameObject:GetInstanceID())
  elseif mDrag.DragEventType == AllEnum.UIDragType.Drag then
    local nPosX, nPosY = self:SetItemPos(mDrag.EventData.position)
    local nTargetIdx = self:GetNearestSlot(nPosX, nPosY)
    if nTargetIdx ~= nil and nTargetIdx ~= self.nLastTargetIdx then
      self.nLastTargetIdx = nTargetIdx
      EventManager.Hit(EventId.BoardItemDragging, self:GetItemBtnInstanceId(), nTargetIdx)
    end
  elseif mDrag.DragEventType == AllEnum.UIDragType.DragEnd then
    EventManager.Hit(EventId.BoardSelectItem, self.nId)
    EventManager.Hit(EventId.BoardItemDragEnd)
    NovaAPI.SetCanvasOverrideSorting(self.itemCanvas, false)
    NovaAPI.SetCanvasSortingOrder(self.itemCanvas, self.nInitSortingOrder)
    self._mapNode.raySortItem.enabled = true
    self._mapNode.rayDragEvent.enabled = true
  end
end

function BoardSortCtrl:OnBtnClick_SortItem()
  EventManager.Hit(EventId.BoardSelectItem, self.nId)
end

function BoardSortCtrl:OnBoardItemDragStart(objInsId)
  self._mapNode.rayDragEvent.gameObject:SetActive(true)
  NovaAPI.SetCanvasOverrideSorting(self.itemCanvas, true)
  NovaAPI.SetCanvasSortingName(self.itemCanvas, AllEnum.SortingLayerName.UI)
  if self.gameObject:GetInstanceID() ~= objInsId then
    NovaAPI.SetCanvasSortingOrder(self.itemCanvas, self.nInitSortingOrder + 1)
  else
    NovaAPI.SetCanvasSortingOrder(self.itemCanvas, self.nInitSortingOrder + 2)
  end
end

function BoardSortCtrl:OnBoardItemDragEnd()
  NovaAPI.SetCanvasSortingOrder(self.itemCanvas, self.nInitSortingOrder + 1)
  self._mapNode.rayDragEvent.gameObject:SetActive(false)
end

return BoardSortCtrl
