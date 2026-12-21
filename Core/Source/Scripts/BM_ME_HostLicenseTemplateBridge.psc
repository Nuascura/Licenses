Scriptname BM_ME_HostLicenseTemplateBridge extends activemagiceffect  

import BM_API

BM_Licenses Property licenses Auto
BM_Licenses_MCM Property bmlmcm auto
BM_Licenses_Utility Property bmlUtility Auto

Function InventoryStateChange(Bool heldState)
    bmlUtility.LogTrace("Failed to process new license inventory state. Host MGEF is associated with an unsigned license.")
EndFunction

Bool Function IsLicenseActive()
    bmlUtility.LogTrace("Failed to get license activation state. Host MGEF is associated with an unsigned license.")
    return FALSE
EndFunction

Function PushStatusUpdate(Bool abHeldState, Int ID)
    InventoryStateChange(abHeldState)
    if abHeldState
        SendCustomEvent_SingleInt("BM-LPO_LicenseAdded", ID)
    else
        SendCustomEvent_SingleInt("BM-LPO_LicenseRemoved", ID)
    endIf
    bmlUtility.bmlModeratorAlias.RefreshLicenseValidity()
EndFunction

; ------------------------------

State LicenseBridge_0
    Function InventoryStateChange(Bool heldState)
        If heldState != licenses.hasArmorLicense
            licenses.hasArmorLicense = ActualizeValue("ArmorLicense", heldState, bmlmcm.isArmorLicenseFeatureEnabled && licenses.LicenseEnforcementLocs[0].HasForm(bmlUtility.enforcementLoc))
        EndIf
    EndFunction
    Bool Function IsLicenseActive()
        return bmlmcm.isArmorLicenseFeatureEnabled && ((licenses.armorLicenseExpirationTime != -1.0) || licenses.hasArmorLicense)
    EndFunction
EndState
State LicenseBridge_1
    Function InventoryStateChange(Bool heldState)
        If heldState != licenses.hasBikiniLicense
            licenses.hasBikiniLicense = ActualizeValue("BikiniLicense", heldState, bmlmcm.isBikiniLicenseFeatureEnabled == 1 && licenses.LicenseEnforcementLocs[1].HasForm(bmlUtility.enforcementLoc))
        EndIf
    EndFunction
    Bool Function IsLicenseActive()
        return (bmlmcm.isBikiniLicenseFeatureEnabled == 1) && ((licenses.bikiniLicenseExpirationTime != -1.0) || licenses.hasBikiniLicense)
    EndFunction
EndState
State LicenseBridge_2
    Function InventoryStateChange(Bool heldState)
        If heldState != licenses.hasBikiniExemption
            licenses.hasBikiniExemption = ActualizeValue("BikiniExemption", heldState, bmlmcm.isBikiniLicenseFeatureEnabled == 2 && licenses.LicenseEnforcementLocs[2].HasForm(bmlUtility.enforcementLoc))
        EndIf
    EndFunction
    Bool Function IsLicenseActive()
        return (bmlmcm.isBikiniLicenseFeatureEnabled == 2) && ((licenses.bikiniExemptionExpirationTime != -1.0) || licenses.hasBikiniExemption)
    EndFunction
EndState
State LicenseBridge_3
    Function InventoryStateChange(Bool heldState)
        If heldState != licenses.hasClothingLicense
            licenses.hasClothingLicense = ActualizeValue("ClothingLicense", heldState, bmlmcm.isClothingLicenseFeatureEnabled && licenses.LicenseEnforcementLocs[3].HasForm(bmlUtility.enforcementLoc))
        EndIf
    EndFunction
    Bool Function IsLicenseActive()
        return bmlmcm.isClothingLicenseFeatureEnabled && ((licenses.clothingLicenseExpirationTime != -1.0) || licenses.hasClothingLicense)
    EndFunction
EndState
State LicenseBridge_4
    Function InventoryStateChange(Bool heldState)
        If heldState != licenses.hasMagicLicense
            licenses.hasMagicLicense = ActualizeValue("MagicLicense", heldState, bmlmcm.isMagicLicenseFeatureEnabled && licenses.LicenseEnforcementLocs[4].HasForm(bmlUtility.enforcementLoc))
        EndIf
    EndFunction
    Bool Function IsLicenseActive()
        return bmlmcm.isMagicLicenseFeatureEnabled && ((licenses.magicLicenseExpirationTime != -1.0) || licenses.hasMagicLicense)
    EndFunction
EndState
State LicenseBridge_5
    Function InventoryStateChange(Bool heldState)
        If heldState != licenses.hasWeaponLicense
            licenses.hasWeaponLicense = ActualizeValue("WeaponLicense", heldState, bmlmcm.isWeaponLicenseFeatureEnabled && licenses.LicenseEnforcementLocs[5].HasForm(bmlUtility.enforcementLoc))
        EndIf
    EndFunction
    Bool Function IsLicenseActive()
        return bmlmcm.isWeaponLicenseFeatureEnabled && ((licenses.weaponLicenseExpirationTime != -1.0) || licenses.hasWeaponLicense)
    EndFunction
EndState
State LicenseBridge_6
    Function InventoryStateChange(Bool heldState)
        If heldState != licenses.hasCraftingLicense
            licenses.hasCraftingLicense = ActualizeValue("CraftingLicense", heldState, bmlmcm.isCraftingLicenseFeatureEnabled && licenses.LicenseEnforcementLocs[6].HasForm(bmlUtility.enforcementLoc))
        EndIf
    EndFunction
    Bool Function IsLicenseActive()
        return bmlmcm.isCraftingLicenseFeatureEnabled && ((licenses.craftingLicenseExpirationTime != -1.0) || licenses.hasCraftingLicense)
    EndFunction
EndState
State LicenseBridge_7
    Function InventoryStateChange(Bool heldState)
        If heldState != licenses.hasTravelPermit
            licenses.hasTravelPermit = ActualizeValue("TravelPermit", heldState, bmlmcm.isTravelPermitFeatureEnabled && licenses.LicenseEnforcementLocs[7].HasForm(bmlUtility.enforcementLoc))
        EndIf
    EndFunction
    Bool Function IsLicenseActive()
        return bmlmcm.isTravelPermitFeatureEnabled && ((licenses.travelPermitExpirationTime != -1.0) || licenses.hasTravelPermit)
    EndFunction
EndState
State LicenseBridge_8
    Function InventoryStateChange(Bool heldState)
        If heldState != licenses.hasCollarExemption
            licenses.hasCollarExemption = ActualizeValue("CollarExemption", heldState, bmlmcm.isCollarExemptionFeatureEnabled && licenses.LicenseEnforcementLocs[8].HasForm(bmlUtility.enforcementLoc))
        EndIf
    EndFunction
    Bool Function IsLicenseActive()
        return bmlmcm.isCollarExemptionFeatureEnabled && ((licenses.collarExemptionExpirationTime != -1.0) || licenses.hasCollarExemption)
    EndFunction
EndState
State LicenseBridge_9
    Function InventoryStateChange(Bool heldState)
        If heldState != licenses.hasInsurance
            licenses.hasInsurance = ActualizeValue("Insurance", heldState, bmlmcm.isInsuranceFeatureEnabled && licenses.LicenseEnforcementLocs[9].HasForm(bmlUtility.enforcementLoc))
        EndIf
    EndFunction
    Bool Function IsLicenseActive()
        return bmlmcm.isInsuranceFeatureEnabled && ((licenses.insuranceExpirationTime != -1.0) || licenses.hasInsurance)
    EndFunction
EndState
State LicenseBridge_10
    Function InventoryStateChange(Bool heldState)
        If heldState != licenses.hasCurfewExemption
            licenses.hasCurfewExemption = ActualizeValue("CurfewExemption", heldState, bmlmcm.isCurfewExemptionFeatureEnabled && licenses.LicenseEnforcementLocs[10].HasForm(bmlUtility.enforcementLoc))
        EndIf
    EndFunction
    Bool Function IsLicenseActive()
        return bmlmcm.isCurfewExemptionFeatureEnabled && ((licenses.curfewExemptionExpirationTime != -1.0) || licenses.hasCurfewExemption)
    EndFunction
EndState
State LicenseBridge_11
    Function InventoryStateChange(Bool heldState)
        If heldState != licenses.hasTradingLicense
            licenses.hasTradingLicense = ActualizeValue("TradingLicense", heldState, bmlmcm.isTradingLicenseFeatureEnabled && licenses.LicenseEnforcementLocs[11].HasForm(bmlUtility.enforcementLoc))
        EndIf
    EndFunction
    Bool Function IsLicenseActive()
        return bmlmcm.isTradingLicenseFeatureEnabled && ((licenses.tradingLicenseExpirationTime != -1.0) || licenses.hasTradingLicense)
    EndFunction
EndState
State LicenseBridge_12
    Function InventoryStateChange(Bool heldState)
        If heldState != licenses.hasWhoreLicense
            licenses.hasWhoreLicense = ActualizeValue("WhoreLicense", heldState, bmlmcm.isWhoreLicenseFeatureEnabled && licenses.LicenseEnforcementLocs[12].HasForm(bmlUtility.enforcementLoc))
        EndIf
    EndFunction
    Bool Function IsLicenseActive()
        return bmlmcm.isWhoreLicenseFeatureEnabled && ((licenses.whoreLicenseExpirationTime != -1.0) || licenses.hasWhoreLicense)
    EndFunction
EndState