local CommonTipsBaseCtrl = require("Game.UI.CommonTipsEx.CommonTipsBaseCtrl")
local LayoutRebuilder = CS.UnityEngine.UI.LayoutRebuilder
local SoldierRecommendEquipTipsCtrl = class("SoldierRecommendEquipTipsCtrl", CommonTipsBaseCtrl)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
SoldierRecommendEquipTipsCtrl._mapNodeConfig = {
  btnCloseTips = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_ClosePanel"
  },
  rtContent = {
    sComponentName = "RectTransform"
  },
  canvasContent = {
    sNodeName = "rtContent",
    sComponentName = "CanvasGroup"
  },
  safeAreaRoot = {
    sNodeName = "----SafeAreaRoot----",
    sComponentName = "RectTransform"
  },
  txtPartnerName = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_RecommendEquip_Title"
  },
  imgTipsBg = {
    sComponentName = "RectTransform"
  },
  TipsContent = {
    sComponentName = "RectTransform"
  },
  EquipDetailList = {
    sComponentName = "RectTransform"
  },
  ScrollView = {sComponentName = "ScrollRect"},
  goEquipDetailItem = {
    sNodeName = "SoldierEquipDetailItem",
    sComponentName = "Transform"
  }
}
SoldierRecommendEquipTipsCtrl._mapEventConfig = {}
SoldierRecommendEquipTipsCtrl._mapRedDotConfig = {}
SoldierRecommendEquipTipsCtrl.maxTipHeight = 890
SoldierRecommendEquipTipsCtrl.nItemHeight = 120

function SoldierRecommendEquipTipsCtrl:Awake()
  self._tbItems = {}
  self._nCharId = 0
  self._mapNode.goEquipDetailItem.gameObject:SetActive(false)
end

function SoldierRecommendEquipTipsCtrl:OnEnable()
  if GamepadUIManager.GetInputState() then
    GamepadUIManager.EnableGamepadUI("SoldierRecommendEquipTipsCtrl", self:GetGamepadUINode(), nil, true)
  end
  local tbParam = self:GetPanelParam()
  if type(tbParam) == "table" then
    self.rtTarget = tbParam[1]
    self._nCharId = tbParam[2]
    self._tbCurEquip = tbParam[3]
  end
  NovaAPI.SetCanvasGroupAlpha(self._mapNode.canvasContent, 0)
  self:RefreshEquipList()
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    if self._mapNode == nil then
      return
    end
    self:_RefreshTipsBgHeight()
    if self.rtTarget ~= nil and self._mapNode.rtContent ~= nil and self._mapNode.safeAreaRoot ~= nil then
      self:SetTipsPosition(self.rtTarget, self._mapNode.rtContent, self._mapNode.safeAreaRoot)
    end
    NovaAPI.SetCanvasGroupAlpha(self._mapNode.canvasContent, 1)
  end
  
  cs_coroutine.start(wait)
end

function SoldierRecommendEquipTipsCtrl:_CalcTipsHeight()
  local nCount = type(self._tbItems) == "table" and #self._tbItems or 0
  return nCount * self.nItemHeight + 95
end

function SoldierRecommendEquipTipsCtrl:_RefreshTipsBgHeight()
  local nContentHeight = self:_CalcTipsHeight()
  local bExceed = nContentHeight > self.maxTipHeight
  if bExceed then
    nContentHeight = self.maxTipHeight
  end
  if self._mapNode.ScrollView ~= nil then
    NovaAPI.SetScrollRectVertical(self._mapNode.ScrollView, bExceed)
  end
  if self._mapNode.imgTipsBg ~= nil then
    self._mapNode.imgTipsBg.sizeDelta = Vector2(self._mapNode.imgTipsBg.sizeDelta.x, nContentHeight)
  end
end

function SoldierRecommendEquipTipsCtrl:OnDisable()
  if GamepadUIManager.GetInputState() then
    GamepadUIManager.DisableGamepadUI("SoldierRecommendEquipTipsCtrl")
  end
  self:_ClearItems()
end

function SoldierRecommendEquipTipsCtrl:OnDestroy()
end

function SoldierRecommendEquipTipsCtrl:OnBtnClick_ClosePanel()
  EventManager.Hit(EventId.ClosePanel, self._panel._nPanelId)
end

function SoldierRecommendEquipTipsCtrl:_SortRecommendEquips(tbEquips)
  if type(tbEquips) ~= "table" or #tbEquips <= 1 then
    return
  end
  local mapRarity = {}
  for _, item in ipairs(tbEquips) do
    local mapCfg = ConfigTable.GetData("SoldierEquipment", item.nId)
    mapRarity[item] = mapCfg ~= nil and mapCfg.Rarity or 0
  end
  table.sort(tbEquips, function(a, b)
    if a.bEquipped ~= b.bEquipped then
      return a.bEquipped == true
    end
    local nRarityA, nRarityB = mapRarity[a], mapRarity[b]
    if nRarityA ~= nRarityB then
      return nRarityA > nRarityB
    end
    return a.nId < b.nId
  end)
end

function SoldierRecommendEquipTipsCtrl:RefreshEquipList()
  if self._nCharId == nil or self._nCharId == 0 then
    return
  end
  local mapCfg = ConfigTable.GetData("SoldierCharacter", self._nCharId)
  if mapCfg == nil then
    printError("[SoldierRecommendEquipTipsCtrl] SoldierCharacter 表找不到数据，id=" .. tostring(self._nCharId))
    return
  end
  local tbRecommendIds = PlayerData.SoldierData:GetCharRecommendEquipList(self._nCharId)
  if tbRecommendIds == nil or #tbRecommendIds == 0 then
    printWarn("[SoldierRecommendEquipTipsCtrl] 角色没有推荐装备，id=" .. tostring(self._nCharId))
    return
  end
  local mapCurEquip = {}
  if type(self._tbCurEquip) == "table" then
    for _, nEquipId in ipairs(self._tbCurEquip) do
      mapCurEquip[nEquipId] = true
    end
  end
  local tbEquips = {}
  for _, nEquipId in ipairs(tbRecommendIds) do
    table.insert(tbEquips, {
      nId = nEquipId,
      bEquipped = mapCurEquip[nEquipId] == true
    })
  end
  self:_SortRecommendEquips(tbEquips)
  for _, equip in ipairs(tbEquips) do
    if equip.nId ~= nil and equip.nId ~= 0 then
      local goItem = instantiate(self._mapNode.goEquipDetailItem.gameObject, self._mapNode.EquipDetailList)
      goItem:SetActive(true)
      local objCtrl = self:BindCtrlByNode(goItem, "Game.UI.Soldier.CharacterTips.Items.SoldierEquipDetailItemCtrl")
      objCtrl:SetData(equip.nId, equip.bEquipped)
      table.insert(self._tbItems, objCtrl)
    end
  end
end

function SoldierRecommendEquipTipsCtrl:_ClearItems()
  if type(self._tbItems) ~= "table" then
    return
  end
  for _, objCtrl in ipairs(self._tbItems) do
    local goItem = objCtrl.gameObject
    self:UnbindCtrlByNode(objCtrl)
    if goItem ~= nil and goItem:IsNull() == false then
      destroy(goItem)
    end
  end
  self._tbItems = {}
end

return SoldierRecommendEquipTipsCtrl
