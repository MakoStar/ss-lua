local SoldierItemGridCtrl = class("SoldierItemGridCtrl", BaseCtrl)
local RootPath = "Icon/SoldierOtherIcon/"
SoldierItemGridCtrl._mapNodeConfig = {
  img_rarity = {sComponentName = "Image"},
  img_icon = {sComponentName = "Image"},
  txtCount = {sComponentName = "TMP_Text"},
  txtNum = {sComponentName = "TMP_Text"},
  img_Subscript = {},
  img_BlackMask = {},
  img_Builds = {},
  Fx_Glow = {}
}
SoldierItemGridCtrl._mapEventConfig = {}
SoldierItemGridCtrl._mapRedDotConfig = {}

function SoldierItemGridCtrl:_Render(sRarityIcon, sIcon, nCount, nLayer, bTag)
  if sRarityIcon ~= nil and sRarityIcon ~= "" then
    self:SetPngSprite(self._mapNode.img_rarity, sRarityIcon)
  end
  if sIcon ~= nil and sIcon ~= "" then
    self:SetPngSprite(self._mapNode.img_icon, sIcon)
  end
  local bCount = nCount ~= nil and 0 < nCount
  self._mapNode.txtCount.gameObject:SetActive(bCount)
  if bCount then
    NovaAPI.SetTMPText(self._mapNode.txtCount, nCount)
  end
  local bLayer = nLayer ~= nil and 0 < nLayer
  self._mapNode.txtNum.gameObject:SetActive(bLayer)
  if bLayer then
    NovaAPI.SetTMPText(self._mapNode.txtNum, nLayer)
  end
  self._mapNode.img_Subscript.gameObject:SetActive(bTag == true)
end

function SoldierItemGridCtrl:_BindClick(fnCallback)
  self.btnSelf = self.gameObject:GetComponent("UIButton")
  if self.btnSelf ~= nil then
    self.btnSelf.onClick:RemoveAllListeners()
    if fnCallback ~= nil then
      self.btnSelf.onClick:AddListener(fnCallback)
    end
  end
end

function SoldierItemGridCtrl:ClearClick()
  self:_BindClick(nil)
end

function SoldierItemGridCtrl:SetItem(nRarity, nCount, sIcon, nItemId)
  self:_Render(RootPath .. AllEnum.SoldierItemRarityIcon[nRarity], sIcon, nCount, nil, false)
  if nItemId ~= nil and 0 < nItemId then
    self:_BindClick(function()
      UTILS.ClickItemGridWithTips(nItemId, self.gameObject.transform, true)
    end)
  end
end

function SoldierItemGridCtrl:SetSpecialItem(nItemId, nCount, fnCallback)
  local mapCfg = ConfigTable.GetData("SoldierSpecialItem", nItemId)
  local sRarityIcon, sIcon
  if mapCfg ~= nil then
    local sName = AllEnum.SoldierEquipmentRarityIcon[mapCfg.Rarity]
    sRarityIcon = sName ~= nil and sName or nil
    sIcon = mapCfg.Icon
  end
  self:_Render(sRarityIcon, sIcon, nCount, nil, false)
  if fnCallback ~= nil then
    self:_BindClick(fnCallback)
  end
end

function SoldierItemGridCtrl:SetEquipItem(nTid, nLayer, fnCallback)
  self:SetGlow(false)
  local mapCfg = ConfigTable.GetData("SoldierEquipment", nTid)
  local sRarityIcon, sIcon, bTag
  if mapCfg ~= nil then
    sRarityIcon = AllEnum.SoldierEquipmentRarityIcon[mapCfg.Rarity]
    sIcon = mapCfg.Icon
    bTag = mapCfg.IsRemovable == false
  end
  self:_Render(sRarityIcon, sIcon, nil, nLayer, bTag)
  if fnCallback ~= nil then
    self:_BindClick(fnCallback)
  end
end

function SoldierItemGridCtrl:SetMask(bShow)
  self._mapNode.img_BlackMask.gameObject:SetActive(bShow == true)
end

function SoldierItemGridCtrl:SetBuildsRecommend(bShow)
  self._mapNode.img_Builds.gameObject:SetActive(bShow == true)
end

function SoldierItemGridCtrl:SetGlow(bShow)
  self._mapNode.Fx_Glow:SetActive(bShow == true)
end

function SoldierItemGridCtrl:OnDisable()
  if self.btnSelf ~= nil then
    self.btnSelf.onClick:RemoveAllListeners()
    self.btnSelf = nil
  end
end

return SoldierItemGridCtrl
