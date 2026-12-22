local TemplateToggleTypeCtrl = class("TemplateToggleTypeCtrl", BaseCtrl)
TemplateToggleTypeCtrl._mapNodeConfig = {
  AnimSwitch = {sComponentName = "Animator"},
  txt_Select = {sComponentName = "TMP_Text"},
  txt_unSelect = {sComponentName = "TMP_Text"},
  Select = {},
  unSelect = {},
  lockSel = {},
  lockUnSel = {}
}
TemplateToggleTypeCtrl._mapEventConfig = {}

function TemplateToggleTypeCtrl:SetCertVisible(visible)
  self._mapNode.txt_Select.transform:Find("iconCert").gameObject:SetActive(visible)
  self._mapNode.txt_unSelect.transform:Find("iconCert").gameObject:SetActive(visible)
end

function TemplateToggleTypeCtrl:SetText(sText)
  NovaAPI.SetTMPText(self._mapNode.txt_Select, sText)
  NovaAPI.SetTMPText(self._mapNode.txt_unSelect, sText)
end

function TemplateToggleTypeCtrl:SetDefaultActivity(bOn, colorSelect, colorUnSelect, isOpen)
  self._mapNode.Select:SetActive(bOn)
  self._mapNode.unSelect:SetActive(not bOn)
  self._mapNode.txt_Select.gameObject:SetActive(bOn)
  self._mapNode.txt_unSelect.gameObject:SetActive(not bOn)
  if colorSelect ~= nil then
    NovaAPI.SetTMPColor(self._mapNode.txt_Select, colorSelect)
    NovaAPI.SetTMPColor(self._mapNode.txt_unSelect, colorUnSelect)
  end
  self._mapNode.txt_Select.gameObject.transform.localScale = isOpen == true and Vector3.one or Vector3.zero
  self._mapNode.txt_unSelect.gameObject.transform.localScale = isOpen == true and Vector3.one or Vector3.zero
  self._mapNode.lockSel:SetActive(not isOpen)
  self._mapNode.lockUnSel:SetActive(not isOpen)
end

function TemplateToggleTypeCtrl:SetTrigger(bOn)
  if self._mapNode.AnimSwitch.enabled == false then
    self._mapNode.AnimSwitch.enabled = true
  end
  if bOn then
    self._mapNode.AnimSwitch:SetTrigger("togType_Switch")
  else
    self._mapNode.AnimSwitch:SetTrigger("togType_off")
  end
end

return TemplateToggleTypeCtrl
