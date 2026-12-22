local SoldierHandbookEquipDetailCtrl = class("SoldierHandbookEquipDetailCtrl", BaseCtrl)
local iconPath = "Icon/SoldierPartner/"
local bgPath = "Icon/SoldierOtherIcon/"
local bg_equip = "EquipItemTypeTips_01"
local bg_item = "EquipItemTypeTips_02"
SoldierHandbookEquipDetailCtrl._mapNodeConfig = {
  imgBg_Rare = {sComponentName = "Image"},
  img_detailItemRarity = {sComponentName = "Image"},
  img_detailItemIcon = {sComponentName = "Image"},
  img_detailItemiconMask = {sComponentName = "Image"},
  imgDetailItemLock = {},
  rtDetailItemLock = {},
  txt_PreviewName = {sComponentName = "TMP_Text"},
  txt_EquipDetailDesc = {sComponentName = "TMP_Text"},
  txt_PreviewTag = {sComponentName = "TMP_Text"},
  rtTag = {},
  Tag = {
    sComponentName = "RectTransform"
  },
  imgTag = {nCount = 3},
  txt_EquipTag = {nCount = 3, sComponentName = "TMP_Text"},
  imgEquipDescBg = {},
  txt_EquipDesc = {sComponentName = "TMP_Text"},
  imgOriginDescBg = {},
  tc_OriginItem = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_OriginItemClick"
  },
  txt_OriginEquipTtile = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_OriginEquipTitle"
  },
  img_riginItemRarity = {sComponentName = "Image"},
  img_originIcon = {sComponentName = "Image"},
  go_charListRoot = {},
  charDetialRoot = {sComponentName = "Transform"},
  txt_PreviewTitle_Char = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_DetailCharListTitle"
  },
  sv_char = {
    sComponentName = "LoopScrollView"
  },
  rtNormalDetail = {},
  layout_rtNormalDetail = {
    sNodeName = "rtNormalDetail",
    sComponentName = "LayoutElement"
  },
  txt_PreviewTitle_Equip = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_DetailEquipListTitle"
  },
  goItemPreview = {nCount = 4},
  tc_FinishPreviewItem = {nCount = 4, sComponentName = "UIButton"},
  rtPreviewDetailLock = {},
  txt_PreviewDetailLock = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_DetailLock"
  }
}
SoldierHandbookEquipDetailCtrl._mapEventConfig = {}
SoldierHandbookEquipDetailCtrl._mapRedDotConfig = {}

function SoldierHandbookEquipDetailCtrl:Awake()
end

function SoldierHandbookEquipDetailCtrl:OnDestroy()
  self:Clear()
end

function SoldierHandbookEquipDetailCtrl:RefreshDetail(data)
  self:Clear()
  self.tbCharItemCtrl = {}
  self.curData = data
  self._mapNode.txt_PreviewTag.gameObject:SetActive(data.nType == AllEnum.SoldierHandbookEquipType.Equip)
  self._mapNode.rtTag.gameObject:SetActive(data.nType == AllEnum.SoldierHandbookEquipType.Equip)
  self._mapNode.imgEquipDescBg.gameObject:SetActive(data.nType == AllEnum.SoldierHandbookEquipType.Equip)
  self._mapNode.imgOriginDescBg.gameObject:SetActive(data.nType == AllEnum.SoldierHandbookEquipType.Equip)
  self._mapNode.go_charListRoot.gameObject:SetActive(data.nType == AllEnum.SoldierHandbookEquipType.Equip)
  self._mapNode.rtNormalDetail.gameObject:SetActive(data.nType == AllEnum.SoldierHandbookEquipType.Equip)
  self._mapNode.rtPreviewDetailLock.gameObject:SetActive(data.nType == AllEnum.SoldierHandbookEquipType.Item)
  if data.nType == AllEnum.SoldierHandbookEquipType.Equip then
    self:SetEquip(data)
  else
    self:SetItem(data)
  end
end

function SoldierHandbookEquipDetailCtrl:SetEquip(data)
  self:SetPngSprite(self._mapNode.imgBg_Rare, bgPath .. bg_equip)
  self:SetPngSprite(self._mapNode.img_detailItemRarity, AllEnum.SoldierEquipmentRarityIcon[self.curData.cfg.Rarity])
  local bUnlock = PlayerData.SoldierData:CheckEquipUnlock(self.curData.cfg.Id)
  self._mapNode.img_detailItemiconMask.gameObject:SetActive(false)
  self._mapNode.imgDetailItemLock:SetActive(false)
  self._mapNode.rtDetailItemLock:SetActive(not bUnlock)
  if self.curData.cfg.Icon ~= "" then
    self:SetPngSprite(self._mapNode.img_detailItemIcon, self.curData.cfg.Icon)
  end
  NovaAPI.SetTMPText(self._mapNode.txt_PreviewName, self.curData.cfg.Name)
  NovaAPI.SetTMPText(self._mapNode.txt_PreviewTag, self.curData.cfg.TypeDesc)
  local tagList = {
    [1] = {
      bIsShow = self.curData.cfg.HoldLimit == 1,
      sTag = ConfigTable.GetUIText(AllEnum.SoldierEquipTag.HoldLimit)
    },
    [2] = {
      bIsShow = not self.curData.cfg.IsRemovable,
      sTag = ConfigTable.GetUIText(AllEnum.SoldierEquipTag.IsRemovable)
    },
    [3] = {
      bIsShow = not self.curData.cfg.IsRebuildable,
      sTag = ConfigTable.GetUIText(AllEnum.SoldierEquipTag.IsRebuildable)
    }
  }
  local bShowTag = false
  for i = 1, 3 do
    local tag = tagList[i]
    if tag.bIsShow then
      bShowTag = true
      NovaAPI.SetTMPText(self._mapNode.txt_EquipTag[i], tag.sTag)
    end
    self._mapNode.imgTag[i].gameObject:SetActive(tag.bIsShow)
  end
  self._mapNode.rtTag.gameObject:SetActive(bShowTag and self.curData.cfg.EquipType ~= GameEnum.SoldierEquipType.Common)
  NovaAPIHotfix.StopObjScroll(self._mapNode.Tag.gameObject)
  self._mapNode.Tag.anchoredPosition = Vector2(-5.7, 0)
  if bShowTag and self.curData.cfg.EquipType ~= GameEnum.SoldierEquipType.Common then
    local function wait()
      coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
      
      if self._mapNode.Tag.sizeDelta.x > 582 then
        NovaAPIHotfix.StartObjScroll(self._mapNode.Tag.gameObject)
      end
    end
    
    cs_coroutine.start(wait)
  end
  NovaAPI.SetTMPText(self._mapNode.txt_EquipDetailDesc, self.curData.cfg.Desc)
  self._mapNode.imgEquipDescBg.gameObject:SetActive(self.curData.cfg.EquipType == GameEnum.SoldierEquipType.Signature)
  if self.curData.cfg.EquipType == GameEnum.SoldierEquipType.Signature then
    NovaAPI.SetTMPText(self._mapNode.txt_EquipDesc, self.curData.cfg.ExclusiveDesc)
  end
  if self.curData.cfg.BaseEquipId ~= 0 then
    local originEquipCfg = ConfigTable.GetData("SoldierEquipment", self.curData.cfg.BaseEquipId)
    if originEquipCfg then
      self:SetPngSprite(self._mapNode.img_riginItemRarity, AllEnum.SoldierEquipmentRarityIcon[originEquipCfg.Rarity])
      if originEquipCfg.Icon ~= "" then
        self:SetPngSprite(self._mapNode.img_originIcon, originEquipCfg.Icon)
      end
    end
  end
  self._mapNode.imgOriginDescBg.gameObject:SetActive(self.curData.cfg.BaseEquipId ~= 0)
  local tbCharList = self.curData.cfg.RecommendCharIds
  if 0 < #tbCharList then
    local function wait()
      coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
      
      self._mapNode.sv_char:Init(#tbCharList, self, self.OnCharRefreshGrid, self.OnCharBtnClick, false)
    end
    
    cs_coroutine.start(wait)
  end
  self._mapNode.go_charListRoot.gameObject:SetActive(#tbCharList ~= 0)
  local tbEquipList = CacheTable.GetData("_SoldierBaseEquipment", self.curData.cfg.Id)
  if tbEquipList ~= nil and 0 < #tbEquipList then
    for i = 1, 4 do
      self._mapNode.tc_FinishPreviewItem[i].onClick:RemoveAllListeners()
      if i > #tbEquipList then
        self._mapNode.goItemPreview[i]:SetActive(false)
      else
        local equipId = tbEquipList[i]
        local equipCfg = ConfigTable.GetData("SoldierEquipment", equipId)
        if equipCfg then
          do
            local img_rarity = self._mapNode.goItemPreview[i].transform:Find("AnimRoot/tc_FinishPreviewItem" .. i .. "/AnimRoot/img_rarity"):GetComponent("Image")
            local img_icon = self._mapNode.goItemPreview[i].transform:Find("AnimRoot/tc_FinishPreviewItem" .. i .. "/AnimRoot/iconMask/img_icon"):GetComponent("Image")
            local txt_name = self._mapNode.goItemPreview[i].transform:Find("AnimRoot/txt_itemName" .. i):GetComponent("TMP_Text")
            local txt_itemDetail1 = self._mapNode.goItemPreview[i].transform:Find("AnimRoot/txt_itemDetail" .. i):GetComponent("TMP_Text")
            local imgLockMask = self._mapNode.goItemPreview[i].transform:Find("AnimRoot/imgLockMask")
            self:SetPngSprite(img_rarity, AllEnum.SoldierEquipmentRarityIcon[equipCfg.Rarity])
            if equipCfg.Icon ~= "" then
              self:SetPngSprite(img_icon, equipCfg.Icon)
            end
            NovaAPI.SetTMPText(txt_name, equipCfg.Name)
            NovaAPI.SetTMPText(txt_itemDetail1, equipCfg.ShortDesc)
            local bUnlock = PlayerData.SoldierData:CheckEquipUnlock(equipId)
            imgLockMask.gameObject:SetActive(not bUnlock)
            self._mapNode.tc_FinishPreviewItem[i].onClick:AddListener(function()
              local tr = self._mapNode.tc_FinishPreviewItem[i].transform
              EventManager.Hit(EventId.OpenPanel, PanelId.SoldierEquipmentTips_L2, tr, equipCfg.Id, 0, 0, 2)
            end)
            self._mapNode.goItemPreview[i]:SetActive(true)
          end
        end
      end
    end
    
    local function wait()
      coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
      local nDescHeight = self._mapNode.txt_EquipDetailDesc:GetComponent("RectTransform").sizeDelta.y
      self._mapNode.layout_rtNormalDetail.preferredHeight = 700 - nDescHeight
    end
    
    cs_coroutine.start(wait)
  end
  self._mapNode.rtNormalDetail.gameObject:SetActive(tbEquipList ~= nil and 0 < #tbEquipList)
end

function SoldierHandbookEquipDetailCtrl:SetItem(data)
  self:SetPngSprite(self._mapNode.imgBg_Rare, bgPath .. bg_item)
  self:SetPngSprite(self._mapNode.img_detailItemRarity, AllEnum.SoldierEquipmentRarityIcon[self.curData.cfg.Rarity])
  local bUnlock = PlayerData.SoldierData:CheckItemUnlock(self.curData.cfg.Id)
  self._mapNode.rtDetailItemLock:SetActive(not bUnlock)
  self._mapNode.img_detailItemiconMask.gameObject:SetActive(true)
  self._mapNode.imgDetailItemLock:SetActive(true)
  if self.curData.cfg.Icon ~= "" then
    self:SetPngSprite(self._mapNode.img_detailItemiconMask, self.curData.cfg.Icon)
    self:SetPngSprite(self._mapNode.img_detailItemIcon, self.curData.cfg.Icon)
  end
  if bUnlock then
    NovaAPI.SetTMPText(self._mapNode.txt_PreviewName, self.curData.cfg.Name)
    NovaAPI.SetTMPText(self._mapNode.txt_PreviewTag, self.curData.cfg.TypeDesc)
    NovaAPI.SetTMPText(self._mapNode.txt_EquipDetailDesc, self.curData.cfg.Desc)
  else
    NovaAPI.SetTMPText(self._mapNode.txt_PreviewName, ConfigTable.GetUIText("Soldier_Handbook_UnlockItemName"))
    NovaAPI.SetTMPText(self._mapNode.txt_PreviewTag, ConfigTable.GetUIText("Soldier_Handbook_UnlockItemTypeDesc"))
    NovaAPI.SetTMPText(self._mapNode.txt_EquipDetailDesc, ConfigTable.GetUIText("Soldier_Handbook_UnlockItemDesc"))
  end
  self._mapNode.rtPreviewDetailLock:SetActive(not bUnlock)
end

function SoldierHandbookEquipDetailCtrl:OnCharRefreshGrid(goGrid, gridIndex)
  local nIndex = gridIndex + 1
  local charId = self.curData.cfg.RecommendCharIds[nIndex]
  local go_char = goGrid.transform:Find("tc_char_small")
  local nInstanceId = go_char:GetInstanceID()
  if not self.tbCharItemCtrl[nInstanceId] then
    self.tbCharItemCtrl[nInstanceId] = self:BindCtrlByNode(go_char, "Game.UI.Soldier.Template.Character.SoldierCharItemCtrl")
  end
  self.tbCharItemCtrl[nInstanceId]:SetItemData(charId)
  self.tbCharItemCtrl[nInstanceId]:SetCharLevel(0)
end

function SoldierHandbookEquipDetailCtrl:OnCharBtnClick(goGrid, gridIndex)
  local nIndex = gridIndex + 1
  local charId = self.curData.cfg.RecommendCharIds[nIndex]
  local chessData = {nId = charId, nStar = 1}
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierCharCardTips, self._mapNode.charDetialRoot, chessData)
  local tr = self._mapNode.charDetialRoot
  EventManager.Hit("OnSetTipsPosition", tr:GetChild(0).position, tr:GetChild(1).position, tr:GetChild(2).position, tr:GetChild(3).position)
  EventManager.Hit("SoldierCharTips_ShowBg")
end

function SoldierHandbookEquipDetailCtrl:Clear()
  if self.tbCharItemCtrl ~= nil then
    for k, v in pairs(self.tbCharItemCtrl) do
      self:UnbindCtrlByNode(v)
    end
    self.tbCharItemCtrl = nil
  end
end

function SoldierHandbookEquipDetailCtrl:OnBtnClick_OriginItemClick()
  if self.curData.nType == AllEnum.SoldierHandbookEquipType.Item then
    return
  end
  local originEquipCfg = ConfigTable.GetData("SoldierEquipment", self.curData.cfg.BaseEquipId)
  if originEquipCfg then
    local tr = self._mapNode.tc_OriginItem.transform
    EventManager.Hit(EventId.OpenPanel, PanelId.SoldierEquipmentTips_L2, tr, originEquipCfg.Id, 0, 0, 2)
  end
end

return SoldierHandbookEquipDetailCtrl
