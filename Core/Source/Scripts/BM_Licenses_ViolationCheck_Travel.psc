Scriptname BM_Licenses_ViolationCheck_Travel extends Quest  

BM_Licenses Property licenses auto
BM_Licenses_MCM Property bmlmcm auto
BM_Licenses_Utility Property bmlUtility Auto

Auto State Run
    Event OnUpdate()
        GoToState("")
        bmlUtility.LogTrace("ViolationCheck_Travel")

        if !bmlmcm.isTravelPermitFeatureEnabled
            return
        endIf
    
        if !licenses.isTravelViolation
    
            ; Return conditions
            If BM_API.HasValidTeammateBySex(bmlmcm.BM_FollowerMale.GetValue(), bmlmcm.BM_FollowerFemale.GetValue())
                bmlUtility.savedLoc = NONE
                bmlUtility.savedSpace = NONE
                return
            ElseIf (bmlmcm.isLimitToCitySpaceEnabled && bmlUtility.BM_LicensesIgnoreWorldspace.HasForm(bmlUtility.currSpace))
                return
            EndIf
            
            ; Main module body
            if !licenses.hasTravelPermit
                if !bmlUtility.savedLoc
                    if bmlUtility.StoreSavedLocation()
                        return
                    endIf
                    bmlUtility.LogTrace("ViolationCheck_Travel: Licenses couldn't satisfy conditions to mark a saved location or worldspace")
                else
                    if bmlUtility.currLoc
                        if licenses.isInCity
                            if bmlUtility.currLoc.IsSameLocation(bmlUtility.savedLoc, Keyword.GetKeyword("LocTypeCity")) \
                            && (!bmlmcm.isLimitToCitySpaceEnabled || (bmlUtility.savedSpace == bmlUtility.lastSpace))
                                ; check city or worldspace against saved location or worldspace
                                bmlUtility.LogTrace("Found player in marked city.")
                                return
                            endIf
                        elseIf licenses.isInTown
                            if bmlUtility.currLoc.IsSameLocation(bmlUtility.savedLoc, Keyword.GetKeyword("LocTypeTown"))
                                ; check town against saved location
                                bmlUtility.LogTrace("Found player in marked town.")
                                return
                            endIf
                        endIf
                    endIf
                    bmlUtility.LogTrace("ViolationCheck_Travel: Licenses found player outside a marked location or worldspace")
                endIf
                bmlUtility.LogTrace("Detected Travel Violation: Missing Travel Permit")
                SetTravelViolation()
            endIf
        endIf
    
        ; Collect Violations
        if licenses.isTravelViolation
            RegisterForSingleUpdate(1.0)
        endIf
    EndEvent
EndState

Function SetTravelViolation()
    licenses.isTravelViolation = 1

    bmlUtility.LogTrace("Debug: savedLoc (" + bmlUtility.savedLoc + "), lastLoc (" + bmlUtility.lastLoc + "), currLoc (" + bmlUtility.currLoc + ")")
    bmlUtility.LogTrace("Debug: savedSpace (" + bmlUtility.savedSpace + "), lastSpace (" + bmlUtility.lastSpace + "), currSpace (" + bmlUtility.currSpace + ")")

    bmlUtility.savedLoc = none
    bmlUtility.savedSpace = none
    bmlUtility.GameMessage(licenses.MessageTravelMissing)
EndFunction
