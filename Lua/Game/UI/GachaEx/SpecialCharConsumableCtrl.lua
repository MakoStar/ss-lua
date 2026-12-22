local SpecialCharConsumableCtrl = class("SpecialCharConsumableCtrl", BaseCtrl)
local sItemCtrl = "Game.UI.CharConsumable.CharConsumableItemCtrl"
SpecialCharConsumableCtrl._mapNodeConfig = {
  mainItem = {
    sNodeName = "rtItem_Main",
    sCtrlName = sItemCtrl
  },
  btnMainItem = {
    sNodeName = "rtItem_Main",
    sComponentName = "UIButton",
    callback = "OnBtnClick_Item"
  },
  items = {
    sNodeName = "rtItem_",
    nCount = 9,
    sCtrlName = sItemCtrl
  },
  btnItems = {
    sNodeName = "rtItem_",
    nCount = 9,
    sComponentName = "UIButton",
    callback = "OnBtnClick_Item"
  },
  TMPTitle = {sComponentName = "TMP_Text"},
  TMPSubTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "CharacterYO_SubTitle"
  },
  btnConfirm = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Confirm"
  },
  btnCancel = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  btnConfirmPreview = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  txtBtnConfirm = {
    sComponentName = "TMP_Text",
    sLanguageId = "MessageBox_Confirm"
  },
  txtBtnCancel = {
    sComponentName = "TMP_Text",
    sLanguageId = "MessageBox_Cancel"
  },
  txtBtnConfirmPreview = {
    sComponentName = "TMP_Text",
    sLanguageId = "MessageBox_Confirm"
  }
}

function SpecialCharConsumableCtrl:OnEnable()
  local tbParam = self:GetPanelParam()
  self._nPoolId = tbParam[2]
  self._bCanReceive = tbParam[1] == true and not PlayerData.Gacha:GetRecvGuaranteeReward(self._nPoolId)
  self._selectedItem = nil
  self._mapNode.btnConfirm.gameObject:SetActive(self._bCanReceive)
  self._mapNode.btnCancel.gameObject:SetActive(self._bCanReceive)
  self._mapNode.btnConfirmPreview.gameObject:SetActive(not self._bCanReceive)
  NovaAPI.SetTMPText(self._mapNode.TMPTitle, ConfigTable.GetUIText(self._bCanReceive and "CharacterYO_Title" or "CharacterYO_Title_Preview"))
  self:RefreshItems()
end

function SpecialCharConsumableCtrl:RefreshItems()
  local mapGacha = ConfigTable.GetData("Gacha", self._nPoolId)
  local tbRewards = decodeJson(mapGacha.GuaranteePreferred)
  local mapCurrentUp = {}
  ForEachTableLine(ConfigTable.Get("GachaPkg"), function(mapPkg)
    if mapPkg.PkgId == mapGacha.ATypeUpPkg then
      mapCurrentUp[mapPkg.GoodsId] = true
    end
  end)
  local tbOtherIds = {}
  local mapSeen = {}
  for key, value in pairs(tbRewards) do
    local nCharId = tonumber(type(key) == "string" and key or value)
    if nCharId and not mapSeen[nCharId] and ConfigTable.GetData_Character(nCharId) then
      mapSeen[nCharId] = true
      table.insert(tbOtherIds, nCharId)
    end
  end
  table.sort(tbOtherIds)
  local nMainId
  for i, nCharId in ipairs(tbOtherIds) do
    if mapCurrentUp[nCharId] then
      nMainId = table.remove(tbOtherIds, i)
      break
    end
  end
  
  local function SetItem(item, nCharId)
    item.gameObject:SetActive(nCharId ~= nil)
    if nCharId then
      item:SetChar(nCharId)
      item:SetSelect(false)
    end
  end
  
  SetItem(self._mapNode.mainItem, nMainId)
  for i, item in ipairs(self._mapNode.items) do
    SetItem(item, tbOtherIds[i])
  end
end

function SpecialCharConsumableCtrl:OnBtnClick_Item(btn, nIndex)
  if not self._bCanReceive then
    return
  end
  local item = nIndex and self._mapNode.items[nIndex] or self._mapNode.mainItem
  if item == self._selectedItem then
    return
  end
  if self._selectedItem then
    self._selectedItem:SetSelect(false)
  end
  item:SetSelect(true)
  self._selectedItem = item
end

function SpecialCharConsumableCtrl:OnBtnClick_Confirm()
  if not self._bCanReceive then
    return
  end
  if not self._selectedItem then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("CharacterSelect_NoSelectCharHint"))
    return
  end
  local nCharId = self._selectedItem.nCharId
  local nPoolId = self._nPoolId
  EventManager.Hit(EventId.OpenMessageBox, {
    nType = AllEnum.MessageBox.Char,
    nCharId = nCharId,
    sContent = ConfigTable.GetUIText("CharacterYO_TipContent"),
    sTitle = ConfigTable.GetUIText("CharacterYO_TipTitle"),
    callbackConfirm = function()
      if PlayerData.Gacha:GetRecvGuaranteeReward(nPoolId) then
        return
      end
      PlayerData.Gacha:SendGachaGuaranteeRewardReq(nPoolId, function(mapData)
        self:OnBtnClick_Close()
        EventManager.Hit("GachaGuaranteeReceived", nPoolId)
        UTILS.OpenReceiveByChangeInfo(mapData)
      end, nCharId)
    end
  })
end

function SpecialCharConsumableCtrl:OnBtnClick_Close()
  EventManager.Hit(EventId.ClosePanel, PanelId.SpecialCharConsumablePanel)
end

return SpecialCharConsumableCtrl
