local SoldierItemUseGearItemCtrl = class("SoldierItemUseGearItemCtrl", BaseCtrl)
SoldierItemUseGearItemCtrl._mapNodeConfig = {
  Gearitem = {
    sCtrlName = "Game.UI.Soldier.Template.SoldierItemGridCtrl"
  },
  btnItem = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Select"
  },
  imgRecommend = {},
  imgSpecial = {},
  txtSpecial = {sComponentName = "TMP_Text"},
  txtName = {sComponentName = "TMP_Text"},
  txtDetails = {sComponentName = "TMP_Text"},
  tagMask = {
    sComponentName = "RectTransform"
  },
  TagLayout = {
    sComponentName = "RectTransform"
  },
  imgLabel = {nCount = 3},
  txtLabel = {nCount = 3, sComponentName = "TMP_Text"}
}
SoldierItemUseGearItemCtrl._mapEventConfig = {}
SoldierItemUseGearItemCtrl._mapRedDotConfig = {}

function SoldierItemUseGearItemCtrl:OnEnable()
  self.levelData = PlayerData.SoldierData:GetCurLevelData()
end

function SoldierItemUseGearItemCtrl:SetData(nUseTid, nTargetTid)
  self.nUseTid = nUseTid
  self.nTargetTid = nTargetTid
  local cfg = ConfigTable.GetData("SoldierEquipment", nTargetTid)
  self._mapNode.Gearitem:SetEquipItem(nTargetTid, nil, function()
    local trItem = self._mapNode.Gearitem.gameObject.transform
    if PlayerData.SoldierData:IsCommonEquipType(nTargetTid) then
      EventManager.Hit(EventId.OpenPanel, PanelId.SoldierBasicPropsTipsPanel, trItem, nTargetTid)
    else
      EventManager.Hit(EventId.OpenPanel, PanelId.SoldierEquipmentTips, trItem, nTargetTid, 0, nil)
    end
  end)
  NovaAPI.SetTMPText(self._mapNode.txtName, cfg ~= nil and cfg.Name or "")
  NovaAPI.SetTMPText(self._mapNode.txtDetails, cfg ~= nil and cfg.ShortDesc or "")
  local sDesc = cfg ~= nil and cfg.TypeDesc or ""
  local bShow = sDesc ~= nil and sDesc ~= ""
  self._mapNode.imgSpecial:SetActive(bShow)
  if bShow then
    NovaAPI.SetTMPText(self._mapNode.txtSpecial, sDesc)
  end
  self:RefreshGuideRecommend(cfg)
  self:_RefreshTags(cfg)
end

function SoldierItemUseGearItemCtrl:SetRecommend(bOn)
  self._mapNode.imgRecommend:SetActive(bOn == true)
end

function SoldierItemUseGearItemCtrl:RefreshGuideRecommend(cfg)
  local guide = PlayerData.SoldierData:GetRecommendData(true)
  local targets = guide and guide.mapRecommendedEquip
  local level = self.levelData
  local bEligible = cfg and targets and level and level:CheckEquipmentUnlock() and not level:IsEquipHoldLimitReached(cfg)
  local bRecommend = bEligible and targets[cfg.Id]
  local tbDirections = {}
  if bEligible and cfg.EquipType == GameEnum.SoldierEquipType.Common then
    for _, nId in ipairs(CacheTable.GetData("_SoldierBaseEquipment", cfg.Id) or {}) do
      local target = ConfigTable.GetData("SoldierEquipment", nId)
      if target and targets[nId] and level:IsGuideForgeTargetAvailable(target) then
        table.insert(tbDirections, target)
      end
    end
    table.sort(tbDirections, function(a, b)
      return a.ForgeIndex < b.ForgeIndex
    end)
  end
  self:SetRecommend(bRecommend or 0 < #tbDirections)
  self:RefreshDirectionIcons(tbDirections)
end

function SoldierItemUseGearItemCtrl:RefreshDirectionIcons(tbDirections)
  self.tbDirectionIcons = self.tbDirectionIcons or {}
  local tr = self._mapNode.Gearitem.gameObject.transform
  for i, cfg in ipairs(tbDirections) do
    local img = self.tbDirectionIcons[i]
    if not img then
      local go = CS.UnityEngine.GameObject("RecommendedDirection", typeof(CS.UnityEngine.RectTransform))
      go.layer = tr.gameObject.layer
      local rt = go:GetComponent("RectTransform")
      rt:SetParent(tr, false)
      rt.anchorMin = Vector2(0.5, 0)
      rt.anchorMax = rt.anchorMin
      rt.sizeDelta = Vector2(25, 25)
      img = go:AddComponent(typeof(CS.UnityEngine.UI.Image))
      img.raycastTarget = false
      local border = go:AddComponent(typeof(CS.UnityEngine.UI.Outline))
      border.effectColor = Color(1, 0.78, 0.27, 1)
      border.effectDistance = Vector2(1.5, -1.5)
      self.tbDirectionIcons[i] = img
    end
    img.gameObject:SetActive(true)
    img.rectTransform.anchoredPosition = Vector2((i - (#tbDirections + 1) / 2) * 29, 2)
    img.enabled = cfg.Icon ~= nil and cfg.Icon ~= ""
    if img.enabled then
      self:SetPngSprite(img, cfg.Icon)
    end
  end
  for i = #tbDirections + 1, #self.tbDirectionIcons do
    self.tbDirectionIcons[i].gameObject:SetActive(false)
  end
end

function SoldierItemUseGearItemCtrl:_RefreshTags(cfg)
  if cfg == nil then
    self._mapNode.tagMask.gameObject:SetActive(false)
    NovaAPIHotfix.StopObjScroll(self._mapNode.TagLayout.gameObject)
    return
  end
  local tagList = {
    [1] = {
      bShow = cfg.HoldLimit == 1,
      sTag = ConfigTable.GetUIText(AllEnum.SoldierEquipTag.HoldLimit)
    },
    [2] = {
      bShow = not cfg.IsRemovable,
      sTag = ConfigTable.GetUIText(AllEnum.SoldierEquipTag.IsRemovable)
    },
    [3] = {
      bShow = not cfg.IsRebuildable,
      sTag = ConfigTable.GetUIText(AllEnum.SoldierEquipTag.IsRebuildable)
    }
  }
  local bAny = false
  for i = 1, 3 do
    local tag = tagList[i]
    if tag.bShow then
      bAny = true
      NovaAPI.SetTMPText(self._mapNode.txtLabel[i], tag.sTag)
    end
    self._mapNode.imgLabel[i]:SetActive(tag.bShow)
  end
  if not bAny then
    self._mapNode.tagMask.gameObject:SetActive(false)
    NovaAPIHotfix.StopObjScroll(self._mapNode.TagLayout.gameObject)
    return
  end
  self._mapNode.tagMask.gameObject:SetActive(true)
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    local rtLayout = self._mapNode.TagLayout
    CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(rtLayout)
    local fContentW = rtLayout.rect.width
    local fMaskW = self._mapNode.tagMask.rect.width
    local pos = rtLayout.anchoredPosition
    if fContentW > fMaskW then
      rtLayout.anchoredPosition = Vector2(0, pos.y)
      NovaAPIHotfix.StartObjScroll(rtLayout.gameObject)
    else
      NovaAPIHotfix.StopObjScroll(rtLayout.gameObject)
      rtLayout.anchoredPosition = Vector2((fMaskW - fContentW) / 2, pos.y)
    end
  end
  
  cs_coroutine.start(wait)
end

function SoldierItemUseGearItemCtrl:OnBtnClick_Select()
  if self.levelData == nil or self.nUseTid == nil or self.nTargetTid == nil then
    return
  end
  self.levelData:SendItemSelect(self.nUseTid, self.nTargetTid, function()
    EventManager.Hit("SoldierItemUseSelectDone")
  end)
end

function SoldierItemUseGearItemCtrl:OnDisable()
  NovaAPIHotfix.StopObjScroll(self._mapNode.TagLayout.gameObject)
end

return SoldierItemUseGearItemCtrl
