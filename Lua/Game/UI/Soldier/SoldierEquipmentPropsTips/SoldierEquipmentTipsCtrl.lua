local CommonTipsBaseCtrl = require("Game.UI.CommonTipsEx.CommonTipsBaseCtrl")
local SoldierAttrData = require("GameCore.Data.DataClass.Soldier.SoldierAttrData")
local LayoutRebuilder = CS.UnityEngine.UI.LayoutRebuilder
local SoldierEquipmentTipsCtrl = class("SoldierEquipmentTipsCtrl", CommonTipsBaseCtrl)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
local LimitWidth = 584
local nSafeEdgeX = 30
local LayerType = {One = 1, Two = 2}
SoldierEquipmentTipsCtrl._mapNodeConfig = {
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
  rtTipsBg = {
    sNodeName = "imgTipsBg",
    sComponentName = "RectTransform"
  },
  rtTipsPoint = {
    sComponentName = "RectTransform"
  },
  rtArrow = {
    sNodeName = "imgArrow",
    sComponentName = "RectTransform"
  },
  txtTitle = {sComponentName = "TMP_Text"},
  txtTitle2 = {sComponentName = "TMP_Text"},
  itemIcon1 = {
    sCtrlName = "Game.UI.Soldier.Template.SoldierItemGridCtrl"
  },
  TagLayout = {},
  Tag = {},
  img_NoDetachable = {},
  txt_NoDetachable = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Tag2"
  },
  img_NoRefactored = {},
  txt_NoRefactored = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Tag3"
  },
  img_AllOnly = {},
  txt_AllOnly = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Tag1"
  },
  txtDetails1 = {sComponentName = "TMP_Text"},
  ExclusiveLabel = {},
  txtExclusive = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_EquipmentTips_Exclusive"
  },
  txtExclusiveDetails = {sComponentName = "TMP_Text"},
  txtActivate = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_EquipmentTips_Activate"
  },
  txtLabelLayer = {sComponentName = "TMP_Text"},
  obj_LabelProp = {
    sNodeName = "txtLabelProp"
  },
  txtLabelProp = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_EquipmentTips_LabelProp"
  },
  Propitem = {
    sCtrlName = "Game.UI.Soldier.Template.SoldierItemGridCtrl"
  },
  btn_Propitem = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_ShowTips"
  },
  trL2pos_L = {
    sComponentName = "RectTransform"
  },
  trL2pos_R = {
    sComponentName = "RectTransform"
  }
}
SoldierEquipmentTipsCtrl._mapEventConfig = {
  SoldierBattleEquipmentChanged = "OnEvent_BattleEquipmentChanged"
}

function SoldierEquipmentTipsCtrl:Awake()
  local tbParam = self:GetPanelParam()
  if type(tbParam) == "table" then
    self.rtTarget = tbParam[1]
    self.nItemID = tbParam[2]
    self.nCurCharId = tbParam[3] or 0
    self.nLabelLayer = tbParam[4] or 0
    self.LayerType = tbParam[5]
    self.rtTargetFlip = tbParam[6] or nil
    self.tbBattleEquipment = tbParam[7]
  end
  self.LayerType = self.LayerType or LayerType.Two
  self.tbItemsData = ConfigTable.GetData("SoldierEquipment", self.nItemID)
  if self.tbItemsData == nil then
    return
  end
end

function SoldierEquipmentTipsCtrl:OnEnable()
  if GamepadUIManager.GetInputState() then
    GamepadUIManager.EnableGamepadUI("SoldierEquipmentTipsCtrl", self:GetGamepadUINode(), nil, true)
  end
  self:ShowDetail()
  if self._mapNode ~= nil and self._mapNode.Tag ~= nil then
    NovaAPIHotfix.StopObjScroll(self._mapNode.Tag)
  end
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    if self._mapNode == nil or self._mapNode.rtTipsBg == nil then
      return
    end
    self:ScrollGameObject()
    local rtTipsBg = self._mapNode.rtTipsBg
    if self.rtTarget ~= nil and self._mapNode.rtContent ~= nil and self._mapNode.safeAreaRoot ~= nil then
      self:SetTipsPosition(self.rtTarget, self._mapNode.rtContent, self._mapNode.safeAreaRoot)
      if self.rtTargetFlip ~= nil and not self.rtTargetFlip:IsNull() and self:_IsTipsOnRight() then
        self:SetTipsPosition(self.rtTargetFlip, self._mapNode.rtContent, self._mapNode.safeAreaRoot)
        if not self:_IsTipsOnRight() then
          self:_MirrorTipsSide()
        end
      end
      local nOffsetX = self:_CheckHorizontalOverflow()
      if nOffsetX ~= 0 then
        local pos = rtTipsBg.anchoredPosition
        rtTipsBg.anchoredPosition = Vector2(pos.x + nOffsetX, pos.y)
      end
    end
    local rtPoint = self._mapNode.rtContent:Find("rtTipsPoint"):GetComponent("RectTransform")
    local x = rtPoint.anchoredPosition.x
    rtPoint.anchoredPosition = Vector2(x + (0 <= x and 14 or -14), 0)
    NovaAPI.SetCanvasGroupAlpha(self._mapNode.imgTipsBg, 1)
  end
  
  cs_coroutine.start(wait)
end

function SoldierEquipmentTipsCtrl:OnDisable()
  if GamepadUIManager.GetInputState() then
    GamepadUIManager.DisableGamepadUI("SoldierEquipmentTipsCtrl")
  end
end

function SoldierEquipmentTipsCtrl:OnDestroy()
end

function SoldierEquipmentTipsCtrl:_CheckHorizontalOverflow()
  local mapNode = self._mapNode
  if mapNode.rtContent == nil or mapNode.rtTipsPoint == nil or mapNode.rtTipsBg == nil or mapNode.safeAreaRoot == nil then
    return 0
  end
  local nHalfScreenW = 0.5 * mapNode.safeAreaRoot.rect.size.x
  local nCenterX = mapNode.rtContent.anchoredPosition.x + mapNode.rtTipsPoint.anchoredPosition.x + mapNode.rtTipsBg.anchoredPosition.x
  local nHalfTipW = 0.5 * mapNode.rtTipsBg.rect.width
  local nRight = nCenterX + nHalfTipW
  local nLeft = nCenterX - nHalfTipW
  if nRight > nHalfScreenW - nSafeEdgeX then
    return nHalfScreenW - nSafeEdgeX - nRight
  end
  if nLeft < -nHalfScreenW + nSafeEdgeX then
    return -nHalfScreenW + nSafeEdgeX - nLeft
  end
  return 0
end

function SoldierEquipmentTipsCtrl:_IsTipsOnRight()
  return self._mapNode.rtArrow ~= nil and self._mapNode.rtArrow.localScale.x < 0
end

function SoldierEquipmentTipsCtrl:_MirrorTipsSide()
  local mapNode = self._mapNode
  if mapNode.rtTipsPoint == nil or mapNode.rtArrow == nil or mapNode.rtTipsBg == nil then
    return
  end
  for _, rt in ipairs({
    mapNode.rtTipsPoint,
    mapNode.rtArrow,
    mapNode.rtTipsBg
  }) do
    local pos = rt.anchoredPosition
    rt.anchoredPosition = Vector2(-pos.x, pos.y)
  end
  local scale = mapNode.rtArrow.localScale
  mapNode.rtArrow.localScale = Vector3(-scale.x, scale.y, scale.z)
end

function SoldierEquipmentTipsCtrl:ShowDetail()
  NovaAPI.SetCanvasGroupAlpha(self._mapNode.imgTipsBg, 0)
  NovaAPI.SetTMPText(self._mapNode.txtTitle, self.tbItemsData.Name)
  NovaAPI.SetTMPText(self._mapNode.txtTitle2, self.tbItemsData.TypeDesc)
  self:_RefreshEquipmentLayer()
  self.bShowTagLayout = false
  self._mapNode.img_NoDetachable.gameObject:SetActive(not self.tbItemsData.IsRemovable)
  self._mapNode.img_NoRefactored.gameObject:SetActive(not self.tbItemsData.IsRebuildable)
  self._mapNode.img_AllOnly.gameObject:SetActive(self.tbItemsData.HoldLimit == 1)
  if not (self.tbItemsData.IsRemovable and self.tbItemsData.IsRebuildable) or self.tbItemsData.HoldLimit == 1 then
    self.bShowTagLayout = true
  end
  self._mapNode.TagLayout.gameObject:SetActive(self.bShowTagLayout)
  NovaAPI.SetTMPText(self._mapNode.txtDetails1, self.tbItemsData.Desc)
  self._mapNode.ExclusiveLabel.gameObject:SetActive(self.tbItemsData.ExclusiveDesc ~= "")
  if self.tbItemsData.ExclusiveDesc ~= 0 then
    NovaAPI.SetTMPText(self._mapNode.txtExclusiveDetails, self.tbItemsData.ExclusiveDesc)
    self._mapNode.txtActivate.gameObject:SetActive(self:CheckCurCharId())
  end
  local Id = self.tbItemsData.BaseEquipId
  local bShowButton = self.LayerType == LayerType.One
  self._mapNode.obj_LabelProp.gameObject:SetActive(bShowButton and Id ~= 0)
  if bShowButton and Id ~= 0 then
    self._mapNode.Propitem:SetEquipItem(Id, 0, nil)
  end
end

function SoldierEquipmentTipsCtrl:_RefreshEquipmentLayer()
  self._mapNode.itemIcon1:SetEquipItem(self.nItemID, self.nLabelLayer, nil)
  local bHasLayers = self.nLabelLayer > 0
  self._mapNode.txtLabelLayer.gameObject:SetActive(bHasLayers)
  if bHasLayers then
    local sText = orderedFormat(ConfigTable.GetUIText("Soldier_EquipmentTips_LabelLayer"), self.nLabelLayer)
    NovaAPI.SetTMPText(self._mapNode.txtLabelLayer, sText)
  end
end

function SoldierEquipmentTipsCtrl:OnEvent_BattleEquipmentChanged(nChessUid, nEquipUid)
  local target = self.tbBattleEquipment
  if target == nil or target.nChessUid ~= nChessUid or nEquipUid ~= nil and target.nEquipUid ~= nEquipUid then
    return
  end
  local levelData = PlayerData.SoldierData:GetCurLevelData()
  local equips = levelData and levelData:GetBattleChessEquips(nChessUid)
  for _, equip in ipairs(equips or {}) do
    if equip.nUid == target.nEquipUid then
      if self.nLabelLayer ~= equip.nLayer then
        self.nLabelLayer = equip.nLayer
        self:_RefreshEquipmentLayer()
      end
      return
    end
  end
end

function SoldierEquipmentTipsCtrl:ScrollGameObject()
  if self._mapNode == nil or self._mapNode.Tag == nil then
    return
  end
  if not self.bShowTagLayout then
    NovaAPIHotfix.StopObjScroll(self._mapNode.Tag)
    return
  end
  local rectTra = self._mapNode.Tag.gameObject:GetComponent("RectTransform")
  LayoutRebuilder.ForceRebuildLayoutImmediate(rectTra)
  local width = rectTra.sizeDelta.x
  if width >= LimitWidth then
    NovaAPIHotfix.StartObjScroll(self._mapNode.Tag)
  else
    NovaAPIHotfix.StopObjScroll(self._mapNode.Tag)
  end
end

function SoldierEquipmentTipsCtrl:CheckCurCharId()
  if self.nCurCharId == 0 then
    return false
  end
  local tbExclusiveChar = self.tbItemsData.ExclusiveCharId
  for _, v in pairs(tbExclusiveChar) do
    if v == self.nCurCharId then
      return true
    end
  end
  return false
end

function SoldierEquipmentTipsCtrl:OnBtnClick_ShowTips(btn)
  local Id = self.tbItemsData.BaseEquipId
  local pos = self._mapNode.trL2pos_L or btn.gameObject.transform
  local posFlip = self._mapNode.trL2pos_R
  if not PanelManager.CheckPanelOpen(PanelId.SoldierEquipmentTips_L2) then
    EventManager.Hit(EventId.OpenPanel, PanelId.SoldierEquipmentTips_L2, pos, Id, 0, 0, LayerType.Two, posFlip)
  end
end

function SoldierEquipmentTipsCtrl:OnBtnClick_Close()
  if self._panel._nPanelId == PanelId.SoldierEquipmentTips and PlayerData.Guide:CheckInGuideGroup(511) and CS.InputManager.Instance:GetKeyDown(CS.UnityEngine.InputSystem.Key.Escape) then
    return
  end
  EventManager.Hit(EventId.ClosePanel, self._panel._nPanelId)
end

return SoldierEquipmentTipsCtrl
