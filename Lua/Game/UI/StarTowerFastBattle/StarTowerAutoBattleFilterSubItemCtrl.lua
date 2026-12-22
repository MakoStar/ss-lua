local Item = class("StarTowerAutoBattleFilterSubItemCtrl", BaseCtrl)
Item._mapNodeConfig = {
  img_icon = {sComponentName = "Image"},
  img_choose = {},
  img_choose2 = {}
}

function Item:Awake()
  self.btn = self.gameObject:GetComponent("UIButton")
  self.cg = self.gameObject:GetComponent("CanvasGroup")
  self.txtName = self.gameObject.transform:Find("root_normal_icon/img_icon/lab_item"):GetComponent("TMP_Text")
end

function Item:OnEnable()
  function self.handler()
    if self.owner and self.btn.interactable then
      self.owner:SelectNote(self.nNoteId)
    end
  end
  
  self.btn.onClick:AddListener(self.handler)
end

function Item:SetNote(owner, nId)
  self.owner = owner
  self.nNoteId = nId
  local cfg = ConfigTable.GetData("SubNoteSkill", nId)
  NovaAPI.SetTMPText(self.txtName, cfg.Name)
  self:SetPngSprite(self._mapNode.img_icon, cfg.Icon .. AllEnum.DiscSkillIconSurfix.Small)
  local bEnabled = not owner.mapExcluded[nId]
  self.cg.interactable = bEnabled
  self.btn.interactable = bEnabled
  self.cg.alpha = bEnabled and 1 or 0.45
end

function Item:RefreshSelection()
  local bSelected = self.owner.nSelectedId == self.nNoteId
  self._mapNode.img_choose:SetActive(bSelected)
  self._mapNode.img_choose2:SetActive(bSelected)
end

function Item:OnDisable()
  self.btn.onClick:RemoveListener(self.handler)
  self.owner = nil
end

return Item
