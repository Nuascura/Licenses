;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
;NEXT FRAGMENT INDEX 1
Scriptname BM_D_Crafting_BuyLT_Kinky Extends TopicInfo Hidden

;BEGIN FRAGMENT Fragment_0
Function Fragment_0(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN CODE
If bmlmcm.TerritorialBasis[6]
    bmlUtility.BM_PurchaseCraftingLicense(BM_API.GetFormAsArray(bmlUtility.enforcementLoc), lifetime = true)
Else
    bmlUtility.BM_PurchaseCraftingLicense(BM_API.GetFormAsArray(licenses.LicenseEnforcementLocs[6].GetAt(0)), lifetime = true)
EndIf
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

BM_Licenses_Utility Property bmlUtility Auto
BM_Licenses_MCM Property bmlmcm Auto
BM_Licenses Property licenses Auto