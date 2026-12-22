local SoldierHandbookEndCtrl = class("SoldierHandbookEndCtrl", BaseCtrl)
local iconPath = "Icon/SoldierPartner/"
SoldierHandbookEndCtrl._mapNodeConfig = {
  sv_endGroup = {
    sComponentName = "LoopScrollView"
  },
  txt_CollectionProgress = {sComponentName = "TMP_Text"}
}
SoldierHandbookEndCtrl._mapEventConfig = {}
SoldierHandbookEndCtrl._mapRedDotConfig = {}

function SoldierHandbookEndCtrl:Awake()
end

function SoldierHandbookEndCtrl:OnDestroy()
  self:Clear()
end

function SoldierHandbookEndCtrl:Clear()
end

function SoldierHandbookEndCtrl:Init()
  self:Clear()
  self:InitEndList()
end

function SoldierHandbookEndCtrl:InitEndList()
  self.tbEnd = {}
  local nSeasonId = PlayerData.SoldierData:GetCurSelectSeasonId()
  
  local function func_ForEach_End(mapEnd)
    if nSeasonId == mapEnd.SeasonId then
      table.insert(self.tbEnd, mapEnd)
    end
  end
  
  ForEachTableLine(DataTable.SoldierEndingPlan, func_ForEach_End)
  table.sort(self.tbEnd, function(a, b)
    local bUnlockA = PlayerData.SoldierData:CheckEndingUnlock(a.Id)
    local bUnlockB = PlayerData.SoldierData:CheckEndingUnlock(b.Id)
    if bUnlockA and not bUnlockB then
      return true
    elseif not bUnlockA and bUnlockB then
      return false
    end
    return a.Id < b.Id
  end)
  self._mapNode.sv_endGroup:SetAnim(0.06)
  self._mapNode.sv_endGroup:Init(#self.tbEnd, self, self.OnEndRefreshGrid, self.OnClickGridEndCell)
  local nUnlockCount = 0
  for _, v in ipairs(self.tbEnd) do
    if PlayerData.SoldierData:CheckEndingUnlock(v.Id) then
      nUnlockCount = nUnlockCount + 1
    end
  end
  NovaAPI.SetTMPText(self._mapNode.txt_CollectionProgress, orderedFormat(ConfigTable.GetUIText("Soldier_Handbook_Equip_Unlock"), nUnlockCount, #self.tbEnd))
end

function SoldierHandbookEndCtrl:OnEndRefreshGrid(goGrid, gridIndex)
  local nIndex = gridIndex + 1
  local bUnlock = PlayerData.SoldierData:CheckEndingUnlock(self.tbEnd[nIndex].Id)
  local rtNormal = goGrid.transform:Find("endCell/rtNormal")
  local rtLock = goGrid.transform:Find("endCell/rtLock")
  rtNormal.gameObject:SetActive(bUnlock)
  rtLock.gameObject:SetActive(not bUnlock)
  local cell = goGrid.transform:Find("endCell")
  local nY = nIndex % 2 == 0 and -15.3 or 31.6
  local rect = cell:GetComponent("RectTransform")
  rect.anchoredPosition = Vector2(0, nY)
  local cfg = self.tbEnd[nIndex]
  if bUnlock then
    local img_EndPic = rtNormal:Find("imgBg/img_EndPicMask/img_EndPic"):GetComponent("Image")
    local txt_EndName = rtNormal:Find("txt_endingName"):GetComponent("TMP_Text")
    NovaAPI.SetTMPText(txt_EndName, cfg.EndingTitle)
    if cfg.IsBossCG then
      local bMale = PlayerData.Base:GetPlayerSex()
      self:SetPngSprite(img_EndPic, cfg.BossCG .. (bMale and "_MP" or "_FP"))
    else
      self:SetPngSprite(img_EndPic, cfg.CG)
    end
  end
end

function SoldierHandbookEndCtrl:OnClickGridEndCell(goCell, gridIndex)
  local nIndex = gridIndex + 1
  local cfg = self.tbEnd[nIndex]
  local bUnlock = PlayerData.SoldierData:CheckEndingUnlock(cfg.Id)
  if not bUnlock then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("SoldierEnding_NotUnlock"))
    return
  end
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierHandbookEndDetailPanel, cfg.Id)
end

return SoldierHandbookEndCtrl
