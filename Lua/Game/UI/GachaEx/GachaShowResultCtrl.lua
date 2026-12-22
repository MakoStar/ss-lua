local GachaShowResultCtrl = class("GachaShowResultCtrl", BaseCtrl)
local WwiseAudioMgr = CS.WwiseAudioManager.Instance
GachaShowResultCtrl._mapNodeConfig = {
  Item = {
    sCtrlName = "Game.UI.GachaEx.GachaShowResultGrid",
    nCount = 10
  },
  rtItem = {sNodeName = "rtItem_", nCount = 3},
  imgItemIcon = {sComponentName = "Image", nCount = 3},
  TMPItemCount = {sComponentName = "TMP_Text", nCount = 3},
  TMPTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "GachaItemTIpsTitle"
  },
  btnClose = {
    nCount = 2,
    sComponentName = "Button",
    callback = "OnBtnClick_Close"
  },
  imgItemsBg = {}
}
GachaShowResultCtrl._mapEventConfig = {}

function GachaShowResultCtrl:Awake()
end

function GachaShowResultCtrl:FadeIn()
end

function GachaShowResultCtrl:FadeOut()
end

function GachaShowResultCtrl:OnEnable()
  self.gameObject:SetActive(false)
end

function GachaShowResultCtrl:OnDisable()
  local tbSlots = self._mapNode.rtItem
  for i = #tbSlots, 4, -1 do
    destroy(tbSlots[i])
    tbSlots[i] = nil
    self._mapNode.imgItemIcon[i] = nil
    self._mapNode.TMPItemCount[i] = nil
  end
end

function GachaShowResultCtrl:OnDestroy()
end

function GachaShowResultCtrl:OnRelease()
end

function GachaShowResultCtrl:ShowResult(tbReward, mapRewardItem, tbGiveItems, tbExtraRewards)
  WwiseAudioMgr:PlaySound("ui_recuit_gacha_result")
  self.curStep = 1
  self._mapNode.imgItemsBg:SetActive(false)
  local nDelayTime = 0
  for i = 1, 10 do
    if tbReward[i] ~= nil then
      self._mapNode.Item[i].gameObject:SetActive(true)
      local itemTime = self._mapNode.Item[i]:Refresh(tbReward[i].id, tbReward[i].bNew, nDelayTime)
      nDelayTime = nDelayTime + itemTime
    else
      self._mapNode.Item[i].gameObject:SetActive(false)
    end
  end
  
  local function AllCardShowCallback()
    self.curStep = 2
    self.delayTimer = nil
    local tbItems, mapByTid = {}, {}
    
    local function AddReward(nTid, nQty)
      if nQty <= 0 then
        return
      end
      local mapItem = mapByTid[nTid]
      if mapItem then
        mapItem.Qty = mapItem.Qty + nQty
        return
      end
      local mapCfg = ConfigTable.GetData_Item(nTid)
      if not mapCfg then
        printError("ItemDataMissing:" .. nTid)
        return
      end
      mapItem = {
        Tid = nTid,
        Qty = nQty,
        Icon = mapCfg.Icon
      }
      table.insert(tbItems, mapItem)
      mapByTid[nTid] = mapItem
    end
    
    local mapToken = tbExtraRewards and tbExtraRewards[1]
    if mapToken then
      AddReward(mapToken.Tid, mapToken.Qty)
    end
    local tbRewardIds = {}
    for nTid in pairs(mapRewardItem) do
      table.insert(tbRewardIds, nTid)
    end
    table.sort(tbRewardIds)
    for _, nTid in ipairs(tbRewardIds) do
      AddReward(nTid, mapRewardItem[nTid])
    end
    for i = 2, #(tbExtraRewards or {}) do
      local mapItem = tbExtraRewards[i]
      AddReward(mapItem.Tid, mapItem.Qty)
    end
    for _, mapItem in ipairs(tbGiveItems) do
      AddReward(mapItem.Tid, mapItem.Qty)
    end
    local tbSlots = self._mapNode.rtItem
    for i = #tbSlots + 1, #tbItems do
      local goTemplate = tbSlots[3].gameObject
      local goSlot = instantiate(goTemplate, goTemplate.transform.parent)
      local trIcon = goSlot.transform:Find("imgItemIcon3")
      local trCount = goSlot.transform:Find("TMPItemCount3")
      goSlot.name = "rtItem_" .. i
      trIcon.name = "imgItemIcon" .. i
      trCount.name = "TMPItemCount" .. i
      tbSlots[i] = goSlot
      self._mapNode.imgItemIcon[i] = trIcon:GetComponent(self._mapNode.imgItemIcon[3]:GetType())
      self._mapNode.TMPItemCount[i] = trCount:GetComponent(self._mapNode.TMPItemCount[3]:GetType())
    end
    for i, goSlot in ipairs(tbSlots) do
      local mapItem = tbItems[i]
      goSlot.gameObject:SetActive(mapItem ~= nil)
      if mapItem then
        self:SetPngSprite(self._mapNode.imgItemIcon[i], mapItem.Icon)
        NovaAPI.SetTMPText(self._mapNode.TMPItemCount[i], string.format("×%d", mapItem.Qty))
      end
    end
    self._mapNode.imgItemsBg:SetActive(0 < #tbItems)
    for i = 1, 10 do
      self._mapNode.Item[i]:ShowAllCardEnd()
    end
    
    local function wait()
      if #tbItems == 0 then
        return
      end
      local animtorItemContent = self._mapNode.imgItemsBg:GetComponent("Animator")
      animtorItemContent:Play("GachaShowResult_imgItemsBg_in")
    end
    
    cs_coroutine.start(wait)
    self:BlockJump(0.5)
  end
  
  self.delayTimer = self:AddTimer(1, nDelayTime, AllCardShowCallback, true, true, nil, nil)
end

function GachaShowResultCtrl:BlockJump(nTime)
  self.bBlockJump = true
  
  local function unBlockJump()
    self.bBlockJump = false
  end
  
  self:AddTimer(1, nTime, unBlockJump, true, true, nil, nil)
end

function GachaShowResultCtrl:OnBtnClick_Close()
  if self.bBlockJump then
    return
  end
  if self.curStep == 1 then
    for i = 1, 10 do
      self._mapNode.Item[i]:JumpDelay()
    end
    if self.delayTimer ~= nil then
      self.delayTimer:Cancel(true)
    end
  else
    self.gameObject:SetActive(false)
    WwiseAudioMgr:SetState("recruit_rarity", "None")
    for i = 1, 10 do
      self._mapNode.Item[i].gameObject:SetActive(false)
    end
    PlayerData.Item:TryOpenFragmentsOverflow(function()
      PlayerData.Phone:CheckNewChat()
    end)
  end
end

return GachaShowResultCtrl
