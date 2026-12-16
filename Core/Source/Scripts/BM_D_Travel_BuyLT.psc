;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
;NEXT FRAGMENT INDEX 4
Scriptname BM_D_Travel_BuyLT Extends TopicInfo Hidden

;BEGIN FRAGMENT Fragment_3
Function Fragment_3(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN CODE
If bmlmcm.LicenseTerritories
    bmlUtility.BM_PurchaseTravelPermit(lifetime = true, locForms = licenses.LicenseEnforcementLocs[7].toArray())
Else
    bmlUtility.BM_PurchaseTravelPermit(lifetime = true, locForms = BM_API.GetFormAsArray(bmlUtility.enforcementLoc))
EndIf
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

BM_Licenses_Utility Property bmlUtility Auto
BM_Licenses_MCM Property bmlmcm Auto
BM_Licenses Property licenses Auto