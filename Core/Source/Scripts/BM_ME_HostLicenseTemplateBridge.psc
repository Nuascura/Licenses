Scriptname BM_ME_HostLicenseTemplateBridge extends activemagiceffect  

import BM_API

BM_Licenses Property licenses Auto
BM_Licenses_MCM Property bmlmcm auto
BM_Licenses_Utility Property bmlUtility Auto

Function InventoryStateChange(Bool heldState, FormList kList)
    bmlUtility.LogTrace("Failed to process new license inventory state. Host MGEF is associated with an unsigned license.")
EndFunction

Bool Function IsLicenseActive(FormList kList)
    bmlUtility.LogTrace("Failed to get license activation state. Host MGEF is associated with an unsigned license.")
    return FALSE
EndFunction

; ------------------------------

Function PushStatusUpdate(Int ID, Bool abHeldState, FormList kList)
    if bmlUtility.enforcementLocIndex == -1
        return
    endIf

    InventoryStateChange(abHeldState, kList)
    if abHeldState
        SendCustomEvent_SingleInt("BM-LPO_LicenseAdded", ID)
    else
        SendCustomEvent_SingleInt("BM-LPO_LicenseRemoved", ID)
    endIf
    bmlUtility.bmlModeratorAlias.RefreshLicenseValidity()
EndFunction

; ------------------------------

Bool Function IsLocActive(Int ID, FormList kList)
    return kList.HasForm(bmlUtility.BM_Holds.GetAt(bmlUtility.GetEnforcementLocIndex(ID)))
EndFunction

Bool Function IsEnforcementLocActive(Int ID, FormList kList)
    return kList.HasForm(bmlUtility.enforcementLoc)
EndFunction

; ------------------------------

State LicenseBridge_0
    Function InventoryStateChange(Bool heldState, FormList kList)
        If heldState != licenses.hasArmorLicense
            licenses.hasArmorLicense = ActualizeValue("ArmorLicense", heldState, bmlmcm.isArmorLicenseFeatureEnabled && IsEnforcementLocActive(0, kList))
        EndIf
    EndFunction
    Bool Function IsLicenseActive(FormList kList)
        return bmlmcm.isArmorLicenseFeatureEnabled && IsLocActive(0, kList)
    EndFunction
EndState
State LicenseBridge_1
    Function InventoryStateChange(Bool heldState, FormList kList)
        If heldState != licenses.hasBikiniLicense
            licenses.hasBikiniLicense = ActualizeValue("BikiniLicense", heldState, bmlmcm.isBikiniLicenseFeatureEnabled == 1 && IsEnforcementLocActive(1, kList))
        EndIf
    EndFunction
    Bool Function IsLicenseActive(FormList kList)
        return (bmlmcm.isBikiniLicenseFeatureEnabled == 1) && IsLocActive(1, kList)
    EndFunction
EndState
State LicenseBridge_2
    Function InventoryStateChange(Bool heldState, FormList kList)
        If heldState != licenses.hasBikiniExemption
            licenses.hasBikiniExemption = ActualizeValue("BikiniExemption", heldState, bmlmcm.isBikiniLicenseFeatureEnabled == 2 && IsEnforcementLocActive(2, kList))
        EndIf
    EndFunction
    Bool Function IsLicenseActive(FormList kList)
        return (bmlmcm.isBikiniLicenseFeatureEnabled == 2) && IsLocActive(2, kList)
    EndFunction
EndState
State LicenseBridge_3
    Function InventoryStateChange(Bool heldState, FormList kList)
        If heldState != licenses.hasClothingLicense
            licenses.hasClothingLicense = ActualizeValue("ClothingLicense", heldState, bmlmcm.isClothingLicenseFeatureEnabled && IsEnforcementLocActive(3, kList))
        EndIf
    EndFunction
    Bool Function IsLicenseActive(FormList kList)
        return bmlmcm.isClothingLicenseFeatureEnabled && IsLocActive(3, kList)
    EndFunction
EndState
State LicenseBridge_4
    Function InventoryStateChange(Bool heldState, FormList kList)
        If heldState != licenses.hasMagicLicense
            licenses.hasMagicLicense = ActualizeValue("MagicLicense", heldState, bmlmcm.isMagicLicenseFeatureEnabled && IsEnforcementLocActive(4, kList))
        EndIf
    EndFunction
    Bool Function IsLicenseActive(FormList kList)
        return bmlmcm.isMagicLicenseFeatureEnabled && IsLocActive(4, kList)
    EndFunction
EndState
State LicenseBridge_5
    Function InventoryStateChange(Bool heldState, FormList kList)
        If heldState != licenses.hasWeaponLicense
            licenses.hasWeaponLicense = ActualizeValue("WeaponLicense", heldState, bmlmcm.isWeaponLicenseFeatureEnabled && IsEnforcementLocActive(5, kList))
        EndIf
    EndFunction
    Bool Function IsLicenseActive(FormList kList)
        return bmlmcm.isWeaponLicenseFeatureEnabled && IsLocActive(5, kList)
    EndFunction
EndState
State LicenseBridge_6
    Function InventoryStateChange(Bool heldState, FormList kList)
        If heldState != licenses.hasCraftingLicense
            licenses.hasCraftingLicense = ActualizeValue("CraftingLicense", heldState, bmlmcm.isCraftingLicenseFeatureEnabled && IsEnforcementLocActive(6, kList))
        EndIf
    EndFunction
    Bool Function IsLicenseActive(FormList kList)
        return bmlmcm.isCraftingLicenseFeatureEnabled && IsLocActive(6, kList)
    EndFunction
EndState
State LicenseBridge_7
    Function InventoryStateChange(Bool heldState, FormList kList)
        If heldState != licenses.hasTravelPermit
            licenses.hasTravelPermit = ActualizeValue("TravelPermit", heldState, bmlmcm.isTravelPermitFeatureEnabled && IsEnforcementLocActive(7, kList))
        EndIf
    EndFunction
    Bool Function IsLicenseActive(FormList kList)
        return bmlmcm.isTravelPermitFeatureEnabled && IsLocActive(7, kList)
    EndFunction
EndState
State LicenseBridge_8
    Function InventoryStateChange(Bool heldState, FormList kList)
        If heldState != licenses.hasCollarExemption
            licenses.hasCollarExemption = ActualizeValue("CollarExemption", heldState, bmlmcm.isCollarExemptionFeatureEnabled && IsEnforcementLocActive(8, kList))
        EndIf
    EndFunction
    Bool Function IsLicenseActive(FormList kList)
        return bmlmcm.isCollarExemptionFeatureEnabled && IsLocActive(8, kList)
    EndFunction
EndState
State LicenseBridge_9
    Function InventoryStateChange(Bool heldState, FormList kList)
        If heldState != licenses.hasInsurance
            licenses.hasInsurance = ActualizeValue("Insurance", heldState, bmlmcm.isInsuranceFeatureEnabled && IsEnforcementLocActive(9, kList))
        EndIf
    EndFunction
    Bool Function IsLicenseActive(FormList kList)
        return bmlmcm.isInsuranceFeatureEnabled && IsLocActive(9, kList)
    EndFunction
EndState
State LicenseBridge_10
    Function InventoryStateChange(Bool heldState, FormList kList)
        If heldState != licenses.hasCurfewExemption
            licenses.hasCurfewExemption = ActualizeValue("CurfewExemption", heldState, bmlmcm.isCurfewExemptionFeatureEnabled && IsEnforcementLocActive(10, kList))
        EndIf
    EndFunction
    Bool Function IsLicenseActive(FormList kList)
        return bmlmcm.isCurfewExemptionFeatureEnabled && IsLocActive(10, kList)
    EndFunction
EndState
State LicenseBridge_11
    Function InventoryStateChange(Bool heldState, FormList kList)
        If heldState != licenses.hasTradingLicense
            licenses.hasTradingLicense = ActualizeValue("TradingLicense", heldState, bmlmcm.isTradingLicenseFeatureEnabled && IsEnforcementLocActive(11, kList))
        EndIf
    EndFunction
    Bool Function IsLicenseActive(FormList kList)
        return bmlmcm.isTradingLicenseFeatureEnabled && IsLocActive(11, kList)
    EndFunction
EndState
State LicenseBridge_12
    Function InventoryStateChange(Bool heldState, FormList kList)
        If heldState != licenses.hasWhoreLicense
            licenses.hasWhoreLicense = ActualizeValue("WhoreLicense", heldState, bmlmcm.isWhoreLicenseFeatureEnabled && IsEnforcementLocActive(12, kList))
        EndIf
    EndFunction
    Bool Function IsLicenseActive(FormList kList)
        return bmlmcm.isWhoreLicenseFeatureEnabled && IsLocActive(12, kList)
    EndFunction
EndState