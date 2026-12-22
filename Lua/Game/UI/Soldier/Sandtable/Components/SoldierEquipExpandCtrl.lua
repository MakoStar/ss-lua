local SoldierEquipExpandCtrl = class("SoldierEquipExpandCtrl", BaseCtrl)
SoldierEquipExpandCtrl._mapNodeConfig = {
  goEquipment = {
    nCount = 3,
    sCtrlName = "Game.UI.Soldier.Sandtable.Items.SoldierDragItemCtrl"
  }
}
SoldierEquipExpandCtrl._mapEventConfig = {}
SoldierEquipExpandCtrl._mapRedDotConfig = {}

function SoldierEquipExpandCtrl:Awake()
  self.animator = self.gameObject:GetComponent("Animator")
  self.canvasGroup = self.gameObject:GetComponent("CanvasGroup")
  if self.canvasGroup == nil then
    self.canvasGroup = self.gameObject:AddComponent(typeof(CS.UnityEngine.CanvasGroup))
  end
  self.bShown = false
  self.gameObject:SetActive(false)
end

function SoldierEquipExpandCtrl:_PlayAnim(sAnimName)
  if self.animator == nil then
    return 0
  end
  self.animator:Play(sAnimName, 0, 0)
  return NovaAPI.GetAnimClipLength(self.animator, {sAnimName}) or 0
end

function SoldierEquipExpandCtrl:_CancelHideTimer()
  if self.hideTimer ~= nil then
    self.hideTimer:Cancel()
    self.hideTimer = nil
  end
end

function SoldierEquipExpandCtrl:SetDragHidden(bHide)
  if self.canvasGroup == nil then
    return
  end
  self.canvasGroup.alpha = bHide and 0 or 1
  self.canvasGroup.blocksRaycasts = not bHide
end

function SoldierEquipExpandCtrl:Open(trChess, nChessUid)
  if trChess == nil then
    self:Close()
    return
  end
  local levelData = PlayerData.SoldierData:GetCurLevelData()
  local tbList = levelData ~= nil and levelData:GetChessEquipDisplayList(nChessUid) or {}
  if #tbList == 0 then
    self:Close()
    return
  end
  self.gameObject.transform.position = trChess.position
  local tbCtrl = self._mapNode.goEquipment
  for i = 1, #tbCtrl do
    local ctrl = tbCtrl[i]
    local info = tbList[i]
    if info ~= nil then
      ctrl.gameObject:SetActive(true)
      ctrl:SetEquipItem({
        nTid = info.nTid,
        nUid = info.nUid,
        nLayer = info.nLayer,
        nSourceChessUid = nChessUid,
        nSourceSlot = info.nSlot
      })
    else
      ctrl.gameObject:SetActive(false)
    end
  end
  self:_CancelHideTimer()
  self.gameObject:SetActive(true)
  self.bShown = true
  self:_PlayAnim("EquipExpandContainer_in")
end

function SoldierEquipExpandCtrl:Close()
  self:_CancelHideTimer()
  local bWasDragHidden = self.canvasGroup ~= nil and self.canvasGroup.alpha == 0
  self:SetDragHidden(false)
  if not self.bShown or bWasDragHidden then
    self.bShown = false
    self.gameObject:SetActive(false)
    return
  end
  self.bShown = false
  local fDuration = self:_PlayAnim("EquipExpandContainer_out")
  if 0 < fDuration then
    self.hideTimer = self:AddTimer(1, fDuration, function()
      self.hideTimer = nil
      self.gameObject:SetActive(false)
    end, true, true, true)
  else
    self.gameObject:SetActive(false)
  end
end

return SoldierEquipExpandCtrl
