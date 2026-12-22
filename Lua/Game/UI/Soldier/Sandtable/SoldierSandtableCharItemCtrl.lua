local SoldierSandtableCharItemCtrl = class("SoldierSandtableCharItemCtrl", BaseCtrl)
local SoldierAttrData = require("GameCore.Data.DataClass.Soldier.SoldierAttrData")
local iconPath2 = "Icon/SoldierOtherIcon/"
local chessAnimType = {
  PUTIN = 1,
  DRAGIN = 2,
  COMPOUND = 3,
  COMPOUND_OUT = 4,
  WARRIOR = 5,
  UP = 6,
  DOWN = 7
}
local chessAnimName = {
  [chessAnimType.PUTIN] = "SoldierSupportCard_putin",
  [chessAnimType.DRAGIN] = "SoldierSupportCard_dragin",
  [chessAnimType.COMPOUND] = "SoldierSupportCard_compound",
  [chessAnimType.COMPOUND_OUT] = "SoldierSupportCard_compoundout",
  [chessAnimType.WARRIOR] = "SoldierSupportCard_warrior",
  [chessAnimType.UP] = "SoldierSupportCard_up",
  [chessAnimType.DOWN] = "SoldierSupportCard_down"
}
SoldierSandtableCharItemCtrl._mapNodeConfig = {
  btn_char = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Char"
  },
  HaveStatus = {},
  drag = {
    sNodeName = "HaveStatus",
    sComponentName = "UIDrag",
    callback = "OnUIDrag_Drag"
  },
  trSortItem = {
    sNodeName = "HaveStatus",
    sComponentName = "RectTransform"
  },
  raySortItem = {
    sNodeName = "HaveStatus",
    sComponentName = "Empty4Raycast"
  },
  rayDragEvent = {
    sComponentName = "Empty4Raycast"
  },
  SoldierCharacterCardItem = {},
  AnimRoot = {},
  ImgPutLightADD = {},
  goGearLayout = {},
  charEquipmentItem = {
    nCount = 3,
    sCtrlName = "Game.UI.Soldier.Template.SoldierItemGridCtrl"
  }
}
SoldierSandtableCharItemCtrl._mapEventConfig = {
  SoldierSandtableCharItemDragStart = "OnSoldierSandtableCharItemDragStart",
  SoldierSandtableCharItemDragging = "OnSoldierSandtableCharItemDragging",
  SoldierSandtableCharItemDragEnd = "OnSoldierSandtableCharItemDragEnd",
  SoldierExtraPartnerTagChange = "OnSoldierExtraPartnerTagChange",
  SoldierChessCanPutIn = "OneEvent_SoldierChessCanPutIn",
  SoldierSandtableShown = "OnSoldierSandtableShown",
  Guide_505_EnableDrag = "OneEvent_Guide_505_EnableDrag"
}
SoldierSandtableCharItemCtrl._mapRedDotConfig = {}

function SoldierSandtableCharItemCtrl:Awake()
  self.chessData = nil
  self.itemCtrl = nil
  self.animRoot = self._mapNode.AnimRoot:GetComponent("Animator")
  self.isDragSuccess = false
end

function SoldierSandtableCharItemCtrl:OnDisable()
  if self.itemCtrl ~= nil then
    self:UnbindCtrlByNode(self.itemCtrl)
    self.itemCtrl = nil
  end
end

function SoldierSandtableCharItemCtrl:SetData(chessData)
  self.levelData = PlayerData.SoldierData:GetCurLevelData()
  self.chessData = chessData
  self._mapNode.trSortItem.localPosition = Vector3(0, 0, 0)
  self._mapNode.ImgPutLightADD.gameObject:SetActive(false)
  if self.chessData == nil or self.chessData.nId == 0 then
    self._mapNode.HaveStatus.gameObject:SetActive(false)
    if self.itemCtrl ~= nil and self.itemCtrl.SetItemData ~= nil then
      self.itemCtrl:SetItemData(nil)
    end
  else
    if self.itemCtrl == nil then
      if chessData.nPositionType == GameEnum.SoldierPositionType.FightPosition or chessData.nPositionType == GameEnum.SoldierPositionType.SupportPosition then
        self.itemCtrl = self:BindCtrlByNode(self._mapNode.SoldierCharacterCardItem, "Game.UI.Soldier.Template.Character.SoldierCharSupportCardItemCtrl")
      else
        self.itemCtrl = self:BindCtrlByNode(self._mapNode.SoldierCharacterCardItem, "Game.UI.Soldier.Template.Character.SoldierCharCardItemCtrl")
      end
    end
    self._mapNode.HaveStatus.gameObject:SetActive(true)
    if chessData.nPositionType == GameEnum.SoldierPositionType.FightPosition or chessData.nPositionType == GameEnum.SoldierPositionType.SupportPosition then
      self.itemCtrl:SetItemData(self.chessData.nId, self.chessData.nUid)
    else
      self.itemCtrl:SetItemData(self.chessData.nId, true)
    end
    self.itemCtrl:SetStar(self.chessData.nStar)
    if chessData.nPositionType == GameEnum.SoldierPositionType.FightPosition then
      self.itemCtrl:SetChessPosition(GameEnum.SoldierPositionType.FightPosition)
    elseif chessData.nPositionType == GameEnum.SoldierPositionType.SupportPosition then
      self.itemCtrl:SetChessPosition(GameEnum.SoldierPositionType.SupportPosition)
    end
    if chessData.nPositionType == GameEnum.SoldierPositionType.FightPosition or chessData.nPositionType == GameEnum.SoldierPositionType.SupportPosition then
    else
    end
  end
  if self.itemCanvas == nil then
    self.itemCanvas = self.gameObject:GetComponent("Canvas")
  end
  self._mapNode.rayDragEvent.gameObject:SetActive(false)
  self:RefreshGear()
end

function SoldierSandtableCharItemCtrl:RefreshGear()
  local tbSlots = {}
  local nChessUid = self.chessData ~= nil and self.chessData.nUid or nil
  if self.chessData ~= nil and self.chessData.nId ~= 0 and nChessUid ~= nil and nChessUid ~= 0 then
    tbSlots = self.levelData:GetChessEquipDisplayList(nChessUid)
  end
  self._mapNode.goGearLayout.gameObject:SetActive(0 < #tbSlots)
  for i = 1, #self._mapNode.charEquipmentItem do
    local ctrl = self._mapNode.charEquipmentItem[i]
    local info = tbSlots[i]
    if info ~= nil then
      ctrl.gameObject:SetActive(true)
      ctrl:SetEquipItem(info.nTid, info.nLayer)
      self:_SetGearUpgradeAnim(i, PlayerData.SoldierData:IsCommonEquipType(info.nTid) == true)
    else
      ctrl.gameObject:SetActive(false)
    end
  end
end

function SoldierSandtableCharItemCtrl:PlayGearLoadAnim(nEquipUid)
  if nEquipUid == nil or nEquipUid == 0 then
    return
  end
  local nChessUid = self.chessData ~= nil and self.chessData.nUid or nil
  if nChessUid == nil or nChessUid == 0 then
    return
  end
  local tbSlots = self.levelData:GetChessEquipDisplayList(nChessUid)
  for i = 1, #self._mapNode.charEquipmentItem do
    local info = tbSlots[i]
    if info ~= nil and info.nUid == nEquipUid then
      local trAnimRoot = self._mapNode.charEquipmentItem[i].gameObject.transform:Find("AnimRoot")
      local animator = trAnimRoot ~= nil and trAnimRoot:GetComponent("Animator") or nil
      if animator ~= nil then
        animator:Play("LoadEquipment", 0, 0)
        if PlayerData.SoldierData:IsCommonEquipType(info.nTid) == true then
          local nLen = NovaAPI.GetAnimClipLength(animator, {
            "LoadEquipment"
          })
          self:AddTimer(1, nLen, function()
            animator:Play("UpgradeEquipment", 0, 0)
          end, true, true, true)
        end
      end
      return
    end
  end
end

function SoldierSandtableCharItemCtrl:_SetGearUpgradeAnim(nIndex, bOn)
  local ctrl = self._mapNode.charEquipmentItem[nIndex]
  if ctrl == nil then
    return
  end
  local trAnimRoot = ctrl.gameObject.transform:Find("AnimRoot")
  local animator = trAnimRoot ~= nil and trAnimRoot:GetComponent("Animator") or nil
  if animator == nil then
    return
  end
  animator:Play(bOn and "UpgradeEquipment" or "New State", 0, 0)
end

function SoldierSandtableCharItemCtrl:OnSoldierSandtableShown()
  self:RefreshGear()
end

function SoldierSandtableCharItemCtrl:SetGearExpandHidden(bHidden)
  if bHidden then
    self._mapNode.goGearLayout.gameObject:SetActive(false)
  else
    self:RefreshGear()
  end
end

function SoldierSandtableCharItemCtrl:SetForgeInputEnable(bEnable)
  NovaAPI.SetComponentEnable(self._mapNode.btn_char, bEnable)
  NovaAPI.SetComponentEnable(self._mapNode.drag, bEnable)
end

function SoldierSandtableCharItemCtrl:GetItemBtnInstanceId()
  return self._mapNode.rayDragEvent.gameObject:GetInstanceID()
end

function SoldierSandtableCharItemCtrl:SetEquipDragReceiveState(bActive, nEquipTid, nEquipUid)
  self._mapNode.rayDragEvent.gameObject:SetActive(bActive)
  self._nRecommendDisplayTid = nil
  if bActive and self.chessData ~= nil and self.chessData.nId > 0 then
    self._nRecommendDisplayTid = PlayerData.SoldierData:GetRecommendDisplayEquipForChar(nEquipTid, self.chessData.nId, self.chessData.nUid, nEquipUid)
  end
  self:_RefreshRecommendMark(true)
end

function SoldierSandtableCharItemCtrl:SetRecommendMarkHideByUid(nHideUid)
  local bHover = self.chessData ~= nil and nHideUid ~= nil and self.chessData.nUid == nHideUid
  self:_RefreshRecommendMark(not bHover)
end

function SoldierSandtableCharItemCtrl:_RefreshRecommendMark(bShow)
  if self.itemCtrl == nil or self.itemCtrl.SetRecommendEquip == nil then
    return
  end
  self.itemCtrl:SetRecommendEquip(bShow and self._nRecommendDisplayTid or nil)
end

function SoldierSandtableCharItemCtrl:SetForgeSelected(bOn)
  if self.itemCanvas == nil then
    self.itemCanvas = self.gameObject:GetComponent("Canvas")
  end
  if bOn then
    NovaAPI.SetCanvasOverrideSorting(self.itemCanvas, true)
    NovaAPI.SetCanvasSortingName(self.itemCanvas, AllEnum.SortingLayerName.UI)
    NovaAPI.SetCanvasSortingOrder(self.itemCanvas, self.nInitSortingOrder + 1)
  else
    NovaAPI.SetCanvasSortingOrder(self.itemCanvas, self.nInitSortingOrder)
    NovaAPI.SetCanvasOverrideSorting(self.itemCanvas, false)
  end
end

function SoldierSandtableCharItemCtrl:SetPositionIndex(nIndex)
  self.nPositionIndex = nIndex
  local img_pos = self.gameObject.transform:Find("btn_pos/AnimRootPos/img_pos"):GetComponent("Image")
  local btn_pos = self.gameObject.transform:Find("btn_pos"):GetComponent("UIButton")
  local nCfgId = PlayerData.SoldierData:GetSoldierPositionEffectDataId(self.nPositionIndex)
  local cfg = ConfigTable.GetData("SoldierPositionEffect", nCfgId)
  if cfg then
    self:SetPngSprite(img_pos, iconPath2 .. cfg.Icon)
    local bShowPos = false
    local nTechNodeId = cfg.TechNodeId
    if 0 < nTechNodeId then
      bShowPos = PlayerData.SoldierData:CheckTechNodeActiveById(nTechNodeId)
    end
    btn_pos.gameObject:SetActive(bShowPos)
  end
  btn_pos.onClick:RemoveAllListeners()
  btn_pos.onClick:AddListener(function()
    EventManager.Hit("ShowSoldierPositionEffect", self.nPositionIndex)
  end)
end

function SoldierSandtableCharItemCtrl:SetItemPos(dragPos)
  local localPos = GameUIUtils.ScreenPointToLocalPoint(dragPos, self.gameObject.transform)
  self._mapNode.trSortItem.localPosition = Vector3(localPos.x, localPos.y, 0)
end

function SoldierSandtableCharItemCtrl:InitSortingOrder(nSortOrder)
  self.nInitSortingOrder = nSortOrder
  if self.itemCanvas == nil then
    self.itemCanvas = self.gameObject:GetComponent("Canvas")
  end
  NovaAPI.SetCanvasSortingOrder(self.itemCanvas, self.nInitSortingOrder)
  NovaAPI.SetCanvasOverrideSorting(self.itemCanvas, false)
end

function SoldierSandtableCharItemCtrl:CheckLimitAction()
  return self.levelData:CheckSandTableDisable()
end

function SoldierSandtableCharItemCtrl:SetAnimator(nAnimType)
  if self.itemCtrl == nil then
    return
  end
  local anim = self.itemCtrl:GetAnimator()
  if anim == nil then
    return
  end
  anim:Play(chessAnimName[nAnimType])
end

function SoldierSandtableCharItemCtrl:PlayCardAnim(bEnter)
  self:SetAnimator(bEnter and chessAnimType.UP or chessAnimType.DOWN)
  self:_PlayPosAnim(bEnter)
end

function SoldierSandtableCharItemCtrl:_PlayPosAnim(bEnter)
  if self._animPos == nil then
    local trAnimRootPos = self.gameObject.transform:Find("btn_pos/AnimRootPos")
    self._animPos = trAnimRootPos ~= nil and trAnimRootPos:GetComponent("Animator") or false
  end
  if not self._animPos or not self._animPos.gameObject.activeInHierarchy then
    return
  end
  self._animPos:Play(bEnter and "btn_pos_up" or "btn_pos_down")
end

function SoldierSandtableCharItemCtrl:OnUIDrag_Drag(mDrag)
  if PlayerData.Guide:CheckInGuideGroup(505) and self.isDragSuccess == false and (self.chessData.nPositionType ~= AllEnum.SoldierPositionType.Waiting or self.chessData.nIndex ~= 1) then
    return
  end
  if self:CheckLimitAction() then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Soldier_Sandtable_TemporaryReturn_Tips"))
    return
  end
  if self.chessData.nId <= 0 then
    return
  end
  if mDrag.DragEventType == AllEnum.UIDragType.DragStart then
    self.nLastPointerInsId = nil
    self:SetItemPos(mDrag.EventData.position)
    self._mapNode.raySortItem.enabled = false
    self._mapNode.rayDragEvent.enabled = false
    self._mapNode.btn_char.gameObject:SetActive(false)
    EventManager.Hit("SoldierSandtableCharItemDragStart", self:GetItemBtnInstanceId())
  elseif mDrag.DragEventType == AllEnum.UIDragType.Drag then
    self:SetItemPos(mDrag.EventData.position)
    local pointerObj = mDrag.EventData.pointerCurrentRaycast
    if nil ~= pointerObj and nil ~= pointerObj.gameObject then
      local nPointerInsId = pointerObj.gameObject:GetInstanceID()
      if nPointerInsId ~= self.nLastPointerInsId then
        self.nLastPointerInsId = nPointerInsId
        EventManager.Hit("SoldierSandtableCharItemDragging", self:GetItemBtnInstanceId(), nPointerInsId)
      end
    end
  elseif mDrag.DragEventType == AllEnum.UIDragType.DragEnd then
    local pointerObj = mDrag.EventData.pointerCurrentRaycast
    if nil ~= pointerObj and nil ~= pointerObj.gameObject then
      local nPointerInsId = pointerObj.gameObject:GetInstanceID()
      if nPointerInsId ~= self.nLastPointerInsId then
        self.nLastPointerInsId = nPointerInsId
        EventManager.Hit("SoldierSandtableCharItemDragEnd", self:GetItemBtnInstanceId(), nPointerInsId)
      else
        EventManager.Hit("SoldierSandtableCharItemDragEnd", self:GetItemBtnInstanceId(), nPointerInsId)
      end
    else
      EventManager.Hit("SoldierSandtableCharItemDragEnd", self:GetItemBtnInstanceId(), 0)
    end
    NovaAPI.SetCanvasSortingOrder(self.itemCanvas, self.nInitSortingOrder)
    NovaAPI.SetCanvasOverrideSorting(self.itemCanvas, false)
    self._mapNode.raySortItem.enabled = true
    self._mapNode.rayDragEvent.enabled = true
    self._mapNode.btn_char.gameObject:SetActive(true)
  end
end

function SoldierSandtableCharItemCtrl:OnSoldierSandtableCharItemDragStart(objInsId)
  self._mapNode.rayDragEvent.gameObject:SetActive(true)
  NovaAPI.SetCanvasOverrideSorting(self.itemCanvas, true)
  NovaAPI.SetCanvasSortingName(self.itemCanvas, AllEnum.SortingLayerName.UI)
  if self:GetItemBtnInstanceId() ~= objInsId then
    NovaAPI.SetCanvasSortingOrder(self.itemCanvas, self.nInitSortingOrder + 1)
  else
    NovaAPI.SetCanvasSortingOrder(self.itemCanvas, self.nInitSortingOrder + 2)
  end
end

function SoldierSandtableCharItemCtrl:OnSoldierSandtableCharItemDragging(objInsId, targetInsId)
  if targetInsId == self:GetItemBtnInstanceId() then
    self._mapNode.ImgPutLightADD.gameObject:SetActive(true)
  else
    self._mapNode.ImgPutLightADD.gameObject:SetActive(false)
  end
end

function SoldierSandtableCharItemCtrl:OnSoldierSandtableCharItemDragEnd()
  NovaAPI.SetCanvasSortingOrder(self.itemCanvas, self.nInitSortingOrder)
  NovaAPI.SetCanvasOverrideSorting(self.itemCanvas, false)
  self._mapNode.rayDragEvent.gameObject:SetActive(false)
end

function SoldierSandtableCharItemCtrl:OnSoldierExtraPartnerTagChange()
  if self.chessData ~= nil and self.chessData.nId ~= 0 and self.animRoot ~= nil then
    local tbTags = PlayerData.SoldierData:GetCurLevelData():GetExtraPartnerTags(self.chessData.nUid)
    if tbTags ~= nil then
    end
  end
end

function SoldierSandtableCharItemCtrl:OnBtnClick_Char()
  if self.chessData.nId <= 0 then
    return
  end
  local nPositionType = self.chessData.nPositionType
  if nPositionType == 0 or nPositionType == nil then
    nPositionType = AllEnum.SoldierPositionType.Waiting
  end
  local tbDeploy, _, _ = self.levelData:GetDeploy()
  local tbPartner, tbUIData = SoldierAttrData.CalcActivePartners(tbDeploy)
  local chessData = {
    nId = self.chessData.nId,
    nStar = self.chessData.nStar,
    nPositionType = nPositionType
  }
  local tbEquipment = self.levelData:GetChessEquipTipsList(self.chessData.nUid)
  if nPositionType == AllEnum.SoldierPositionType.Waiting then
    EventManager.Hit("SoldierCharTips_RequestOpen", chessData, {}, {}, {}, true, tbEquipment)
  else
    EventManager.Hit("SoldierCharTips_RequestOpen", chessData, tbDeploy, tbPartner, {}, true, tbEquipment)
  end
  EventManager.Hit("SoldierChessEquipExpand_Request", self.chessData)
end

function SoldierSandtableCharItemCtrl:OneEvent_SoldierChessCanPutIn(bCanPutIn)
  local img_input = self.gameObject.transform:Find("EmptyStatus/imgPut")
  local ImgPutLight = self.gameObject.transform:Find("EmptyStatus/ImgPutLight")
  if img_input == nil then
    return
  end
  if bCanPutIn then
    img_input.gameObject:SetActive(true)
    ImgPutLight.gameObject:SetActive(true)
  else
    img_input.gameObject:SetActive(false)
    ImgPutLight.gameObject:SetActive(false)
  end
end

function SoldierSandtableCharItemCtrl:OneEvent_Guide_505_EnableDrag(enable, _type)
  if enable == false then
    if self.chessData.nPositionType ~= _type or self.chessData.nIndex ~= 1 then
      self._mapNode.raySortItem.enabled = false
      self._mapNode.rayDragEvent.enabled = false
    end
  else
    self._mapNode.raySortItem.enabled = true
    self._mapNode.rayDragEvent.enabled = true
    self.isDragSuccess = true
  end
end

return SoldierSandtableCharItemCtrl
