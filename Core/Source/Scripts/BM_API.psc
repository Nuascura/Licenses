Scriptname BM_API Hidden

; ----------------------------------------------------------------------------------------------------
; -------------------------------------------------- API
; ----------------------------------------------------------------------------------------------------

; - Guide -
; BM_Licenses is the central script
; BM_Player is for Player Quest Alias and any Events that run with said alias
; BM_Licenses_Utility holds internally shared functions
; Scripts prefixed with BM_ME indicate that they are Magic Effects linked to a spell or enchantment
; Scripts prefixed with BM_D indicate they are dialogue scripts holding start and end fragments
; Scripts prefixed with BM_Licenses indicate they are quest scripts

; - Available Events -
; --Vanilla--
; BM-LPO_ReporterLOSGain
; BM-LPO_ViolationCheck
; BM-LPO_ViolationFound
; BM-LPO_BountyStart
; BM-LPO_BountyEnd
; BM-LPO_[LicenseString]_[ActorFormID]_Activate
; BM-LPO_[LicenseString]_[ActorFormID]_Deactivate
; --Custom--
; BM-LPO_ConfrontationStart
; BM-LPO_ConfrontationWalkaway
; BM-LPO_ConfrontationEnd
; BM-LPO_LicenseAdded
; BM-LPO_LicenseRemoved
; BM-LPO_LicensePurchased
; BM-LPO_LicenseExpired

; -------------------------------------------------- Interface Tools --------------------------------------------------
; These are mostly template functions, though you may still use them as is.

; Get - Mod Version
string Function GetModVersion() Global
    return "1.27.2"
EndFunction

; Get - Config Version
int Function GetConfigVersion() Global
	return 23
EndFunction

; Get - Script Version
int Function GetVersion() Global
	return 0x01270223 ; 0x01020304
EndFunction

; Get - Mod Name
string Function GetModName(bool cache = true) Global
	if cache
		return GetMCM().modname
	else
		return "Licenses - Player Oppression"
	endIf
EndFunction

; Get - Mod State
float Function GetModState() Global
    return GetMCM().Licenses_State.GetValue()
EndFunction

; Get - Utility
BM_Licenses_Utility Function GetUtility() Global
	return Quest.GetQuest("BM_Licenses_Utility") as BM_Licenses_Utility
EndFunction

; Get - MCM
BM_Licenses_MCM Function GetMCM() Global
	return Quest.GetQuest("BM_Licenses_MCM") as BM_Licenses_MCM
EndFunction

; Get - Core
BM_Licenses Function GetLPO() Global
	return Quest.GetQuest("BM_Licenses") as BM_Licenses
EndFunction

; Get - License ID
; Parameter 0 asks for a license or violation prefix as string.
; Note that Life Insurance uses "Insurance" as its prefix within scripts.
; If function returns -1, prefix couldn't retrieve an ID.
int Function GetLicenseID(string LicensePrefix) Global
    if LicensePrefix
        if LicensePrefix == "Armor"
            return 0
        elseIf LicensePrefix == "Bikini1"
            return 1
        elseIf LicensePrefix == "Bikini2"
            return 2
        elseIf LicensePrefix == "Clothing"
            return 3
        elseIf LicensePrefix == "Magic"
            return 4
        elseIf LicensePrefix == "Weapon"
            return 5
        elseIf LicensePrefix == "Crafting"
            return 6
        elseIf LicensePrefix == "Travel"
            return 7
        elseIf LicensePrefix == "Collar"
            return 8
        elseIf LicensePrefix == "Insurance"
            return 9
        elseIf LicensePrefix == "Curfew"
            return 10
        elseIf LicensePrefix == "Trading"
            return 11
        elseIf LicensePrefix == "Whore"
            return 12
        endIf
    endIf

    return -1
EndFunction

; Get - License SID
; Parameter 0 asks for a license ID as string. Can optionally be an integer as string representation; ex. inputID = "2"
; Whereas prefixes are shorthands for mod authors, SIDs have an internal use.
string Function GetLicenseSID(string inputID = "") Global
    if inputID
        if inputID == "Armor" || (inputID as int) == 0
            return "ArmorLicense"
        elseIf inputID == "Bikini1" || (inputID as int) == 1
            return "BikiniLicense"
        elseIf inputID == "Bikini2" || (inputID as int) == 2
            return "BikiniExemption"
        elseIf inputID == "Clothing" || (inputID as int) == 3
            return "ClothingLicense"
        elseIf inputID == "Magic" || (inputID as int) == 4
            return "MagicLicense"
        elseIf inputID == "Weapon" || (inputID as int) == 5
            return "WeaponLicense"
        elseIf inputID == "Crafting" || (inputID as int) == 6
            return "CraftingLicense"
        elseIf inputID == "Travel" || (inputID as int) == 7
            return "TravelPermit"
        elseIf inputID == "Collar" || (inputID as int) == 8
            return "CollarExemption"
        elseIf inputID == "Insurance" || (inputID as int) == 9
            return "Insurance"
        elseIf inputID == "Curfew" || (inputID as int) == 10
            return "CurfewExemption"
        elseIf inputID == "Trading" || (inputID as int) == 11
            return "TradingLicense"
        elseIf inputID == "Whore" || (inputID as int) == 12
            return "WhoreLicense"
        endIf
    endIf

    return ""
EndFunction

; Get - License Time left
; Parameter 0 asks for an integer corresponding to a license type.
; This function returns a remaining time per in-game hours.
; If function returns a negative value, the subject license cycle is inactive.
; If function returns -1.0, either the subject license cycle is waiting for a refresh or function was given an invalid input.
float Function GetLicenseTimeLeft(int LicenseType, BM_Licenses_Utility bmlUtility = none) Global
    if !bmlUtility
        bmlUtility = GetUtility()
    endIf
    BM_Licenses bml = bmlUtility.licenses
    
    float currentTime = bmlUtility.GameDaysPassed.GetValue()

    if LicenseType == 0
        return bml.armorLicenseExpirationTime - currentTime
    elseIf LicenseType == 1
        return bml.bikiniLicenseExpirationTime - currentTime
    elseIf LicenseType == 2
        return bml.bikiniExemptionExpirationTime - currentTime
    elseIf LicenseType == 3
        return bml.clothingLicenseExpirationTime - currentTime
    elseIf LicenseType == 4
        return bml.magicLicenseExpirationTime - currentTime
    elseIf LicenseType == 5
        return bml.weaponLicenseExpirationTime - currentTime
    elseIf LicenseType == 6
        return bml.craftingLicenseExpirationTime - currentTime
    elseIf LicenseType == 7
        return bml.travelPermitExpirationTime - currentTime
    elseIf LicenseType == 8
        return bml.collarExemptionExpirationTime - currentTime
    elseIf LicenseType == 9
        return bml.insuranceExpirationTime - currentTime
    elseIf LicenseType == 10
        return bml.curfewExemptionExpirationTime - currentTime
    elseIf LicenseType == 11
        return bml.tradingLicenseExpirationTime - currentTime
    elseIf LicenseType == 12
        return bml.whoreLicenseExpirationTime - currentTime
    else
        return -1.0
    endIf
EndFunction

; Flag Violation
; Parameter 0 asks for an integer corresponding to a violation type. 
; Parameter 1 asks if you want to push to aggregate violations and invoke the bounty quest. If manually flagging multiple violations in succession, pass true only with the last FlagViolation call.
; Parameter 2 asks if you want to skip safety checks. Don't change this boolean from its default unless absolutely necessary.
bool Function FlagViolation(int ViolationType, bool Push = true, bool CheckSafety = true, BM_Licenses_Utility bmlUtility = none) Global
    if !bmlUtility
        bmlUtility = GetUtility()
    endIf
    BM_Licenses bml = bmlUtility.licenses

    if CheckSafety && bmlUtility.IsExceptionState()
        return false
    endIf

    If ViolationType == 0
        bml.isArmorViolation = 1
    elseIf ViolationType == 1
        bml.isBikiniViolation = 1
    elseIf ViolationType == 2
        bml.isBikiniViolation = 2
    elseIf ViolationType == 3
        bml.isClothingViolation = 1
    elseIf ViolationType == 4
        bml.isMagicViolation = 1
    elseIf ViolationType == 5
        bml.isWeaponViolation = 1
    elseIf ViolationType == 6
        bml.isCraftingViolation = 1
    elseIf ViolationType == 7
        bml.isTravelViolation = 1
    elseIf ViolationType == 8
        bml.isCollarViolation = 1
    elseIf ViolationType == 9
        bml.isUninsuredViolation = 1
    elseIf ViolationType == 10
        bml.isCurfewViolation = 1
    elseIf ViolationType == 11
        bml.isTradingViolation = 1
    elseIf ViolationType == 12
        bml.isWhoreViolation = 1
    else
        return false
    endIf

    if Push
        bmlUtility.AggregateViolations()
    endIf

    return true
EndFunction

; Clear Violations
; Parameter 0 asks if you want to clear persistent violations.
; Parameter 1 asks if you want to skip safety checks. Don't change this boolean from its default unless absolutely necessary.
; Note: This is an API layer above ResetViolations(). This function is intended to be called directly, outside LPO events, and will refresh LOS quest and active Fine amounts when run.
;       If you'd like to pass a Confrontation type, or require finer control over violation resetting, you should either call ResetViolations() directly or design your own function.
bool Function ClearViolations(bool ClearPersistent = false, bool CheckSafety = true, BM_Licenses_Utility bmlUtility = none) Global
    if !bmlUtility
        bmlUtility = GetUtility()
    endIf
    BM_Licenses bml = bmlUtility.licenses

    if CheckSafety && bmlUtility.licenseBountyQuest.IsRunning()
        return false
    endIf

    if ClearPersistent
        bml.ResetViolations()
    else
        bml.ResetViolations(-1)
    endIf

    return true
EndFunction

; Purchase License
; Parameter 0 asks for an integer corresponding to a license type.
; Parameter 1 asks if you'd like to subtract a corresponding cost from player gold. Note that the function doesn't check whether the player has enough gold on-hand.
; Parameter 2 asks if you want the license to never expire.
; Parameter 3 asks for an array of LocTypeHold locations. An empty array "new Form[1]" tells LPO to select the player's current hold.
; Parameter 4 asks if you want to skip safety checks. Don't change this boolean from its default unless absolutely necessary.
bool Function PurchaseLicense(int LicenseType, Form[] ValidLocs, bool SubtractGold = true, bool Lifetime = false, bool CheckSafety = true, BM_Licenses_Utility bmlUtility = none) Global
    if !bmlUtility
        bmlUtility = GetUtility()
    endIf
    
    if CheckSafety && bmlUtility.licenseBountyQuest.IsRunning()
        return false
    endIf

    ValidLocs = GetFormArrayValidated(ValidLocs, bmlUtility.enforcementLoc)

    If LicenseType == 0
        bmlUtility.BM_PurchaseArmorLicense(ValidLocs, SubtractGold, Lifetime)
    elseIf LicenseType == 1
        bmlUtility.BM_PurchaseBikiniLicense(ValidLocs, SubtractGold, Lifetime)
    elseIf LicenseType == 2
        bmlUtility.BM_PurchaseBikiniExemption(ValidLocs, SubtractGold, Lifetime)
    elseIf LicenseType == 3
        bmlUtility.BM_PurchaseClothingLicense(ValidLocs, SubtractGold, Lifetime)
    elseIf LicenseType == 4
        bmlUtility.BM_PurchaseMagicLicense(ValidLocs, SubtractGold, Lifetime)
    elseIf LicenseType == 5
        bmlUtility.BM_PurchaseWeaponLicense(ValidLocs, SubtractGold, Lifetime)
    elseIf LicenseType == 6
        bmlUtility.BM_PurchaseCraftingLicense(ValidLocs, SubtractGold, Lifetime)
    elseIf LicenseType == 7
        bmlUtility.BM_PurchaseTravelPermit(ValidLocs, SubtractGold, Lifetime)
    elseIf LicenseType == 8
        bmlUtility.BM_PurchaseCollarExemption(ValidLocs, SubtractGold, Lifetime)
    elseIf LicenseType == 9
        bmlUtility.BM_PurchaseLifeInsurance(ValidLocs, SubtractGold, Lifetime)
    elseIf LicenseType == 10
        bmlUtility.BM_PurchaseCurfewExemption(ValidLocs, SubtractGold, Lifetime)
    elseIf LicenseType == 11
        bmlUtility.BM_PurchaseTradingLicense(ValidLocs, SubtractGold, Lifetime)
    elseIf LicenseType == 12
        bmlUtility.BM_PurchaseWhoreLicense(ValidLocs, SubtractGold, Lifetime)
    else
        return false
    endIf

    return true
EndFunction

; Expire License
; Parameter 0 asks for an integer corresponding to a license type.
; Parameter 1 asks for an array of LocTypeHold locations. An empty array "new Form[1]" tells LPO to select the player's current hold.
; Parameter 2 asks if you want to clear all active permissions for this license.
; Parameter 3 asks if you want to push to refresh mod-wide variables. If manually expiring multiple licenses in succession, pass true only with the last ExpireLicense call.
; Note: This function prematurely ends active license cycles. If you want to steal a license, use RemoveItem() or RemoveLicense() below.
bool Function ExpireLicense(int LicenseType, Form[] ValidLocs, bool RevertAll = false, bool Push = true, BM_Licenses_Utility bmlUtility = none) Global
    if !bmlUtility
        bmlUtility = GetUtility()
    endIf

    ValidLocs = GetFormArrayValidated(ValidLocs, bmlUtility.enforcementLoc)
    
    If LicenseType == 0
        bmlUtility.BM_ExpireArmorLicense(ValidLocs, RevertAll)
    elseIf LicenseType == 1
        bmlUtility.BM_ExpireBikiniLicense(ValidLocs, RevertAll)
    elseIf LicenseType == 2
        bmlUtility.BM_ExpireBikiniExemption(ValidLocs, RevertAll)
    elseIf LicenseType == 3
        bmlUtility.BM_ExpireClothingLicense(ValidLocs, RevertAll)
    elseIf LicenseType == 4
        bmlUtility.BM_ExpireMagicLicense(ValidLocs, RevertAll)
    elseIf LicenseType == 5
        bmlUtility.BM_ExpireWeaponLicense(ValidLocs, RevertAll)
    elseIf LicenseType == 6
        bmlUtility.BM_ExpireCraftingLicense(ValidLocs, RevertAll)
    elseIf LicenseType == 7
        bmlUtility.BM_ExpireTravelPermit(ValidLocs, RevertAll)
    elseIf LicenseType == 8
        bmlUtility.BM_ExpireCollarExemption(ValidLocs, RevertAll)
    elseIf LicenseType == 9
        bmlUtility.BM_ExpireLifeInsurance(ValidLocs, RevertAll)
    elseIf LicenseType == 10
        bmlUtility.BM_ExpireCurfewExemption(ValidLocs, RevertAll)
    elseIf LicenseType == 11
        bmlUtility.BM_ExpireTradingLicense(ValidLocs, RevertAll)
    elseIf LicenseType == 12
        bmlUtility.BM_ExpireWhoreLicense(ValidLocs, RevertAll)
    else
        return false
    endIf

    if Push
        bmlUtility.ModeratorUpdater()
    endIf

    return true
EndFunction

; Remove License
; Parameter 0 asks for an integer corresponding to a license type.
; Parameter 1 asks for an integer corresponding to a license book amount.
; Parameter 2 asks for a destination container.
; Parameter 3 asks if you want to skip safety checks. Don't change this boolean from its default unless absolutely necessary.
; Note: This function only removes license book items. If you want to end an active license cycle, use ExpireLicense().
; Note: LPO catches book item add and remove events filtered only for enabled license features. Disabled licenses disable corresponding book item filters. 
;       Item removals in such scenarios won't create hard issues but are likely counter-intuitive unless you're sure of what you're doing.
bool Function RemoveLicense(int LicenseType, int LicenseCount = 0, ObjectReference DestinationContainer = None, bool CheckSafety = true, BM_Licenses_Utility bmlUtility = none) Global
    if !bmlUtility
        bmlUtility = GetUtility()
    endIf
    BM_Licenses bml = bmlUtility.licenses
    BM_Licenses_MCM bmlmcm = bmlUtility.bmlmcm
    Book LicenseToRemove = bmlUtility.BM_LicenseBooks.GetAt(LicenseType) as Book

    if LicenseToRemove
        if LicenseCount < 1
            LicenseCount = bml.PlayerActorRef.GetItemCount(LicenseToRemove)
        endIf
        if bml.PlayerActorRef.GetItemCount(LicenseToRemove) > 0
            bml.PlayerActorRef.RemoveItem(LicenseToRemove, LicenseCount, true, DestinationContainer)
        endIf
    else
        return false
    endIf

    return true
EndFunction

; Toggle License Feature
; Parameter 0 asks for an integer corresponding to a license type.
; Parameter 1 asks for a desired feature state.
; Parameter 2 asks if you want to push to refresh mod-wide variables. If manually toggling multiple licenses in succession, pass true only with the last ToggleLicenseFeature call.
bool Function ToggleLicenseFeature(int LicenseType, bool FeatureFlag, bool Push = true, BM_Licenses_Utility bmlUtility = none) Global
    if !bmlUtility
        bmlUtility = GetUtility()
    endIf
    BM_Licenses_MCM bmlmcm = bmlUtility.bmlmcm

    If LicenseType == 0
        bmlmcm.isArmorLicenseFeatureEnabled = (FeatureFlag as int)
    elseIf LicenseType == 1
        bmlmcm.isBikiniLicenseFeatureEnabled = (FeatureFlag as int)
    elseIf LicenseType == 2
        bmlmcm.isBikiniLicenseFeatureEnabled = 2 * (FeatureFlag as int)
    elseIf LicenseType == 3
        bmlmcm.isClothingLicenseFeatureEnabled = (FeatureFlag as int)
    elseIf LicenseType == 4
        bmlmcm.isMagicLicenseFeatureEnabled = (FeatureFlag as int)
    elseIf LicenseType == 5
        bmlmcm.isWeaponLicenseFeatureEnabled = (FeatureFlag as int)
    elseIf LicenseType == 6
        bmlmcm.isCraftingLicenseFeatureEnabled = (FeatureFlag as int)
    elseIf LicenseType == 7
        bmlmcm.isTravelPermitFeatureEnabled = (FeatureFlag as int)
    elseIf LicenseType == 8
        bmlmcm.isCollarExemptionFeatureEnabled = (FeatureFlag as int)
    elseIf LicenseType == 9
        bmlmcm.isInsuranceFeatureEnabled = (FeatureFlag as int)
    elseIf LicenseType == 10
        bmlmcm.isCurfewExemptionFeatureEnabled = (FeatureFlag as int)
    elseIf LicenseType == 11
        bmlmcm.isTradingLicenseFeatureEnabled = (FeatureFlag as int)
    elseIf LicenseType == 12
        bmlmcm.isWhoreLicenseFeatureEnabled = (FeatureFlag as int)
    else
        return false
    endIf

    if Push
        bmlUtility.RefreshLicenses()
    endIf

    return true
EndFunction

; -------------------------------------------------- Common Tools --------------------------------------------------
Bool Function ActualizeValue(String sid, Bool abFlag1, Bool abFlag2) Global
    abFlag1 = ((abFlag1 && abFlag2) || !abFlag2)
    StorageUtil.SetIntValue(None, "LPO_" + sid, (abFlag1 as int) - (2 * ((!abFlag2) as int)))
    return abFlag1
EndFunction

Location Function FindLocFromList(Location[] LocArray, FormList LocList) Global
    int index = LocArray.length
    while index
        index -= 1
        if LocList.HasForm(LocArray[index])
            return LocArray[index]
        endIf
    endWhile
    return none
EndFunction

Location Function FindLocFromParent(Location akLoc, FormList LocList, Keyword akKeyword = none) Global
    If akLoc
        int index = 0
        While(index < LocList.GetSize())
            If akLoc.IsSameLocation(LocList.GetAt(index) as location, akKeyword)
                Return LocList.GetAt(index) as location
            EndIf
            index += 1
        EndWhile
    EndIf
    return none
EndFunction

WorldSpace Function FindWorldFromList(WorldSpace[] WorldArray, FormList WorldList) Global
    int index = WorldArray.length
    WorldSpace CachedSpace = none
    while index
        index -= 1
        if WorldList.HasForm(WorldArray[index])
            return WorldArray[index]
        endIf
    endWhile
    return CachedSpace
EndFunction

WorldSpace Function FindWorldFromDoor(ObjectReference[] DoorArray, FormList WorldList) Global
    int index = 0
    WorldSpace CachedSpace = none
    while index < DoorArray.Length
        if DoorArray[index] && PO3_SKSEFunctions.IsLoadDoor(DoorArray[index])
            WorldSpace CurrExteriorWorld = PO3_SKSEFunctions.GetDoorDestination(DoorArray[index]).GetWorldSpace()
            if CurrExteriorWorld
                if WorldList.HasForm(CurrExteriorWorld)
                    return CurrExteriorWorld
                endIf
            endIf
        endIf
        index += 1
    endWhile
    return CachedSpace
EndFunction

Bool Function HasValidTeammateBySex(Bool AllowMaleTeammate, Bool AllowFemaleTeammate) Global
    if AllowMaleTeammate || AllowFemaleTeammate
        Actor[] PlayerFollowers = PO3_SKSEFunctions.GetPlayerFollowers()
        int arrayLength = PlayerFollowers.Length
        int i = 0
        while i < arrayLength
            Bool TeammateIsFemale = (PlayerFollowers[i].GetBaseObject() as ActorBase).GetSex() as Bool
            if (!TeammateIsFemale && AllowMaleTeammate) || (TeammateIsFemale && AllowFemaleTeammate)
                return true
            endIf
            i += 1
        endWhile
    endIf
    return false
EndFunction

Function RevertListsArray(FormList akLists) Global
    int i = akLists.GetSize()
    while i
        i -= 1
        (akLists.GetAt(i) as FormList).Revert()
    endWhile
EndFunction

Form[] Function GetFormAsArray(Form akForm) Global
    Form[] arr = new Form[1]
    arr[0] = akForm
    Return arr
EndFunction

Form[] Function GetFormArrayValidated(Form[] akForms, Form akDefault) Global
    If akForms
        If akForms[0] || akForms[akForms.Length - 1]
            Return akForms
        ElseIf akForms.Length == 1
            akForms[0] = akDefault
            Return akForms
        EndIf
    EndIf
    Return GetFormAsArray(akDefault)
EndFunction

bool[] Function GetHasLicenseArr(BM_Licenses kScript) Global
    bool[] arr = new bool[13]
    arr[0] = kScript.hasArmorLicense
    arr[1] = kScript.hasBikiniLicense
    arr[2] = kScript.hasBikiniExemption
    arr[3] = kScript.hasClothingLicense
    arr[4] = kScript.hasMagicLicense
    arr[5] = kScript.hasWeaponLicense
    arr[6] = kScript.hasCraftingLicense
    arr[7] = kScript.hasTravelPermit
    arr[8] = kScript.hasCollarExemption
    arr[9] = kScript.hasInsurance
    arr[10] = kScript.hasCurfewExemption
    arr[11] = kScript.hasTradingLicense
    arr[12] = kScript.hasWhoreLicense
    return arr
EndFunction

bool[] Function GetHasViolationArr(BM_Licenses kScript) Global
    bool[] arr = new bool[13]
    arr[0] = kScript.isArmorViolation == 1
    arr[1] = kScript.isBikiniViolation == 1
    arr[2] = kScript.isBikiniViolation == 2
    arr[3] = kScript.isClothingViolation == 1
    arr[4] = kScript.isMagicViolation == 1
    arr[5] = kScript.isWeaponViolation == 1
    arr[6] = kScript.isCraftingViolation == 1
    arr[7] = kScript.isTravelViolation == 1
    arr[8] = kScript.isCollarViolation == 1
    arr[9] = kScript.isUninsuredViolation == 1
    arr[10] = kScript.isCurfewViolation == 1
    arr[11] = kScript.isTradingViolation == 1
    arr[12] = kScript.isWhoreViolation == 1
    return arr
EndFunction

float[] Function GetExpirationTimeArr(BM_Licenses kScript) Global
    float[] arr = new float[13]
    arr[0] = kScript.armorLicenseExpirationTime
    arr[1] = kScript.bikiniLicenseExpirationTime
    arr[2] = kScript.bikiniExemptionExpirationTime
    arr[3] = kScript.clothingLicenseExpirationTime
    arr[4] = kScript.magicLicenseExpirationTime
    arr[5] = kScript.weaponLicenseExpirationTime
    arr[6] = kScript.craftingLicenseExpirationTime
    arr[7] = kScript.travelPermitExpirationTime
    arr[8] = kScript.collarExemptionExpirationTime
    arr[9] = kScript.insuranceExpirationTime
    arr[10] = kScript.curfewExemptionExpirationTime
    arr[11] = kScript.tradingLicenseExpirationTime
    arr[12] = kScript.whoreLicenseExpirationTime
    return arr
EndFunction

float[] Function GetCooldownTimeArr(BM_Licenses kScript) Global
    float[] arr = new float[13]
    arr[0] = kScript.armorLicenseCooldownTime
    arr[1] = kScript.bikiniLicenseCooldownTime
    arr[2] = kScript.bikiniExemptionCooldownTime
    arr[3] = kScript.clothingLicenseCooldownTime
    arr[4] = kScript.magicLicenseCooldownTime
    arr[5] = kScript.weaponLicenseCooldownTime
    arr[6] = kScript.craftingLicenseCooldownTime
    arr[7] = kScript.travelPermitCooldownTime
    arr[8] = kScript.collarExemptionCooldownTime
    arr[9] = kScript.insuranceCooldownTime
    arr[10] = kScript.curfewExemptionCooldownTime
    arr[11] = kScript.tradingLicenseCooldownTime
    arr[12] = kScript.whoreLicenseCooldownTime
    return arr
EndFunction

bool[] Function GetLicenseFeatureArr(BM_Licenses_MCM kScript) Global
    bool[] arr = new bool[13]
    arr[0] = kScript.isArmorLicenseFeatureEnabled == 1
    arr[1] = kScript.isBikiniLicenseFeatureEnabled == 1
    arr[2] = kScript.isBikiniLicenseFeatureEnabled == 2
    arr[3] = kScript.isClothingLicenseFeatureEnabled == 1
    arr[4] = kScript.isMagicLicenseFeatureEnabled == 1
    arr[5] = kScript.isWeaponLicenseFeatureEnabled == 1
    arr[6] = kScript.isCraftingLicenseFeatureEnabled == 1
    arr[7] = kScript.isTravelPermitFeatureEnabled == 1
    arr[8] = kScript.isCollarExemptionFeatureEnabled == 1
    arr[9] = kScript.isInsuranceFeatureEnabled == 1
    arr[10] = kScript.isCurfewExemptionFeatureEnabled == 1
    arr[11] = kScript.isTradingLicenseFeatureEnabled == 1
    arr[12] = kScript.isWhoreLicenseFeatureEnabled == 1
    return arr
EndFunction

int[] Function IntListToArrayEx(string FileName, string KeyName, int[] missing) Global
    int[] arr = JsonUtil.IntListToArray(FileName, KeyName)
    if arr
        return arr
    endIf
    return missing
EndFunction

Function SendCustomEvent_SingleInt(string EventName, int aiArg1 = 0) Global
    int handle = ModEvent.Create(EventName)
    ModEvent.PushInt(handle, aiArg1)
    if !ModEvent.Send(handle)
        ModEvent.Release(handle)
    endIf
EndFunction

Function SendCustomEvent_SingleForm(string EventName, form akForm1 = none) Global
    int handle = ModEvent.Create(EventName)
    ModEvent.PushForm(handle, akForm1)
    if !ModEvent.Send(handle)
        ModEvent.Release(handle)
    endIf
EndFunction