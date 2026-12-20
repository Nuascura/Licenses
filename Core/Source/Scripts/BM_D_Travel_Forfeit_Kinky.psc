;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
;NEXT FRAGMENT INDEX 1
Scriptname BM_D_Travel_Forfeit_Kinky Extends TopicInfo Hidden

;BEGIN FRAGMENT Fragment_0
Function Fragment_0(ObjectReference akSpeakerRef)
Actor akSpeaker = akSpeakerRef as Actor
;BEGIN CODE
bmlUtility.BM_ExpireTravelPermit(licenses.LicenseEnforcementLocs[7].toArray(), true)
if !BM_API.HasValidTeammateBySex(BM_FollowerMale.GetValue(), BM_FollowerFemale.GetValue())
    bmlUtility.StoreSavedLocation()
endIf
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

BM_Licenses_Utility Property bmlUtility Auto
BM_Licenses Property licenses Auto
GlobalVariable Property BM_FollowerMale  Auto
GlobalVariable Property BM_FollowerFemale  Auto