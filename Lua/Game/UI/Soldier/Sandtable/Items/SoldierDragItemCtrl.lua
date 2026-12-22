local SoldierDragItemCtrl = class("SoldierDragItemCtrl", BaseCtrl)
SoldierDragItemCtrl._mapNodeConfig = {
  dragRoot = {
    sComponentName = "UIDrag",
    callback = "OnDrag_Item"
  },
  goItem = {}
}
SoldierDragItemCtrl._mapEventConfig = {
  OnEvent_InGuide511_3 = "OnEvent_InGuide511_3"
}
SoldierDragItemCtrl._mapRedDotConfig = {}

function SoldierDragItemCtrl:OnEnable()
  self.canvasGroup = self._mapNode.goItem:GetComponent("CanvasGroup")
  if self.itemCtrl == nil then
    self.itemCtrl = self:BindCtrlByNode(self._mapNode.goItem, "Game.UI.Soldier.Template.SoldierItemGridCtrl")
  end
end

function SoldierDragItemCtrl:_SetDragEnable(bEnable)
  NovaAPI.SetComponentEnable(self._mapNode.dragRoot, bEnable)
end

function SoldierDragItemCtrl:SetSpecialItem(nItemId, nCount, fnCallback, bHideCount)
  self.tbDragInfo = nil
  self:_SetDragEnable(false)
  if fnCallback == nil then
    function fnCallback()
      EventManager.Hit(EventId.OpenPanel, PanelId.SoldierPropsTipsPanel, self._mapNode.goItem.transform, nItemId, nCount)
    end
  end
  self.itemCtrl:SetSpecialItem(nItemId, not bHideCount and nCount or nil, fnCallback)
end

function SoldierDragItemCtrl:SetEquipItem(tbInfo)
  self:_SetDragEnable(true)
  tbInfo.nDragType = AllEnum.SoldierDragItemType.Equip
  self.tbDragInfo = tbInfo
  self.itemCtrl:SetEquipItem(tbInfo.nTid, tbInfo.nLayer, function()
    if self.isInGuide_511_3 ~= nil and self.isInGuide_511_3 == true then
      return
    end
    local bWorn = tbInfo.nSourceChessUid ~= nil and tbInfo.nSourceChessUid ~= 0
    local cfg = ConfigTable.GetData("SoldierEquipment", tbInfo.nTid)
    local curLevelData = PlayerData.SoldierData:GetCurLevelData()
    local bPreview = curLevelData ~= nil and curLevelData:CheckSandTableDisable()
    if bWorn and not bPreview and cfg ~= nil and cfg.EquipType == GameEnum.SoldierEquipType.Common then
      EventManager.Hit("SoldierEquipExpandForge_Request", tbInfo)
    else
      local nChessId = 0
      if bWorn then
        local curLevelData = PlayerData.SoldierData:GetCurLevelData()
        if curLevelData ~= nil then
          nChessId = curLevelData:GetChessTidByUid(tbInfo.nSourceChessUid) or 0
        end
      end
      local bBasic = PlayerData.SoldierData:IsCommonEquipType(tbInfo.nTid)
      if bBasic then
        EventManager.Hit(EventId.OpenPanel, PanelId.SoldierBasicPropsTipsPanel, self._mapNode.goItem.transform, tbInfo.nTid)
      else
        EventManager.Hit(EventId.OpenPanel, PanelId.SoldierEquipmentTips, self._mapNode.goItem.transform, tbInfo.nTid, nChessId, tbInfo.nLayer)
      end
    end
  end)
end

function SoldierDragItemCtrl:SetReforgeItem(tbInfo, bHideCount)
  self:_SetDragEnable(true)
  tbInfo.nDragType = AllEnum.SoldierDragItemType.Reforge
  self.tbDragInfo = tbInfo
  self.itemCtrl:SetSpecialItem(tbInfo.nItemId, not bHideCount and tbInfo.nCount or nil, function()
    EventManager.Hit(EventId.OpenPanel, PanelId.SoldierPropsTipsPanel, self._mapNode.goItem.transform, tbInfo.nItemId, tbInfo.nCount)
  end)
end

function SoldierDragItemCtrl:GetItemBtnInstanceId()
  return self._mapNode.goItem:GetInstanceID()
end

function SoldierDragItemCtrl:SetGlow(bShow)
  if self.itemCtrl ~= nil then
    self.itemCtrl:SetGlow(bShow)
  end
end

function SoldierDragItemCtrl:_SetDragVisual(bDragging)
  self.itemCtrl:SetMask(bDragging)
  if self.canvasGroup ~= nil and not self.canvasGroup:IsNull() then
    self.canvasGroup.alpha = bDragging and 0.5 or 1
  end
end

function SoldierDragItemCtrl:OnDrag_Item(mDrag)
  if mDrag.DragEventType == AllEnum.UIDragType.DragStart then
    local curLevelData = PlayerData.SoldierData:GetCurLevelData()
    self._bDragBlocked = curLevelData ~= nil and curLevelData:CheckSandTableDisable()
    if self._bDragBlocked then
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Soldier_Sandtable_TemporaryReturn_Tips"))
      return
    end
  elseif self._bDragBlocked then
    if mDrag.DragEventType == AllEnum.UIDragType.DragEnd then
      self._bDragBlocked = false
    end
    return
  end
  if mDrag.DragEventType == AllEnum.UIDragType.DragStart then
    self:_SetDragVisual(true)
    EventManager.Hit("SoldierItemDragStart", self:GetItemBtnInstanceId(), self.tbDragInfo, mDrag.EventData.position)
  elseif mDrag.DragEventType == AllEnum.UIDragType.Drag then
    local nPointerInsId = 0
    local pointerObj = mDrag.EventData.pointerCurrentRaycast
    if nil ~= pointerObj and nil ~= pointerObj.gameObject then
      nPointerInsId = pointerObj.gameObject:GetInstanceID()
    end
    EventManager.Hit("SoldierItemDragging", self:GetItemBtnInstanceId(), nPointerInsId, mDrag.EventData.position)
  elseif mDrag.DragEventType == AllEnum.UIDragType.DragEnd then
    local nPointerInsId = 0
    local pointerObj = mDrag.EventData.pointerCurrentRaycast
    if nil ~= pointerObj and nil ~= pointerObj.gameObject then
      nPointerInsId = pointerObj.gameObject:GetInstanceID()
    end
    self:_SetDragVisual(false)
    EventManager.Hit("SoldierItemDragEnd", self:GetItemBtnInstanceId(), nPointerInsId)
  end
end

function SoldierDragItemCtrl:OnDisable()
  if self.itemCtrl ~= nil then
    self:UnbindCtrlByNode(self.itemCtrl)
    self.itemCtrl = nil
  end
end

function SoldierDragItemCtrl:OnEvent_InGuide511_3(isIn)
  self.isInGuide_511_3 = isIn
end

return SoldierDragItemCtrl
