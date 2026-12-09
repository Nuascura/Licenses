Scriptname BM_Player extends ReferenceAlias

import UI
import PO3_Events_Alias

BM_Licenses Property licenses auto
BM_Licenses_Utility Property bmlUtility Auto
BM_Licenses_MCM Property bmlmcm auto

Actor PlayerRef

Event OnPlayerLoadGame()
    OnLoad()
EndEvent

Function OnLoad()
    PlayerRef = self.GetActorRef()

    RegisterForAnimationEvent(PlayerRef, "MRh_SpellFire_Event")
    RegisterForAnimationEvent(PlayerRef, "MLh_SpellFire_Event")
    RegisterForShoutAttack(self)

    RegisterHotkeys()
EndFunction

Function RegisterHotkeys()
    If bmlmcm.LicenseStatusKey > 0
        RegisterForKey(bmlmcm.LicenseStatusKey)
    EndIf
EndFunction

String Function WriteFeatureState(String DisplayName, Bool FeatureFlag, Float ExpirationTime, Float CooldownTime)
	String DisplayState = ""
	if FeatureFlag
        If ExpirationTime != -1.0
			if ExpirationTime == -2.0
                DisplayState = DisplayName + " - Active - DNE\n"
			else
                DisplayState = DisplayName + " - Active - " + Math.ceiling(24.0 * (ExpirationTime - bmlUtility.GameDaysPassed.GetValue())) + "h\n"
			endIf
		elseIf CooldownTime != -1.0
            DisplayState = DisplayName + " - Inactive - " + Math.ceiling(24.0 * (CooldownTime - bmlUtility.GameDaysPassed.GetValue())) + "h\n"
		endIf
	endIf
	return DisplayState
EndFunction

String Function GetCurrentTerritoryString()
	If bmlUtility.enforcementLocIndex == -1
		Return "Unknown"
	Else
		Return bmlUtility.BM_Holds.GetAt(bmlUtility.enforcementLocIndex).GetName()
	EndIf
EndFunction

Event OnKeyDown(Int KeyCode)
	If Utility.IsInMenuMode() || SPE_Actor.GetPlayerSpeechTarget() || IsTextInputEnabled()
		return
	EndIf
	
	UnregisterForAllKeys()
	If KeyCode == bmlmcm.LicenseStatusKey
		String WriteOut
        WriteOut = WriteOut + WriteFeatureState("Armor License", bmlmcm.isArmorLicenseFeatureEnabled == 1, licenses.armorLicenseExpirationTime, licenses.armorLicenseCooldownTime)
        WriteOut = WriteOut + WriteFeatureState("Bikini License", bmlmcm.isBikiniLicenseFeatureEnabled == 1, licenses.bikiniLicenseExpirationTime, licenses.bikiniLicenseCooldownTime)
        WriteOut = WriteOut + WriteFeatureState("Bikini Exemption", bmlmcm.isBikiniLicenseFeatureEnabled == 2, licenses.bikiniExemptionExpirationTime, licenses.bikiniExemptionCooldownTime)
        WriteOut = WriteOut + WriteFeatureState("Clothing License", bmlmcm.isClothingLicenseFeatureEnabled == 1, licenses.clothingLicenseExpirationTime, licenses.clothingLicenseCooldownTime)
        WriteOut = WriteOut + WriteFeatureState("Magic License", bmlmcm.isMagicLicenseFeatureEnabled == 1, licenses.magicLicenseExpirationTime, licenses.magicLicenseCooldownTime)
        WriteOut = WriteOut + WriteFeatureState("Weapon License", bmlmcm.isWeaponLicenseFeatureEnabled == 1, licenses.weaponLicenseExpirationTime, licenses.weaponLicenseCooldownTime)
        WriteOut = WriteOut + WriteFeatureState("Crafting License", bmlmcm.isCraftingLicenseFeatureEnabled == 1, licenses.craftingLicenseExpirationTime, licenses.craftingLicenseCooldownTime)
        WriteOut = WriteOut + WriteFeatureState("Trading License", bmlmcm.isTradingLicenseFeatureEnabled == 1, licenses.tradingLicenseExpirationTime, licenses.tradingLicenseCooldownTime)
        WriteOut = WriteOut + WriteFeatureState("Curfew Exemption", bmlmcm.isCurfewExemptionFeatureEnabled == 1, licenses.curfewExemptionExpirationTime, licenses.curfewExemptionCooldownTime)
        WriteOut = WriteOut + WriteFeatureState("Travel Permit", bmlmcm.isTravelPermitFeatureEnabled == 1, licenses.travelPermitExpirationTime, licenses.travelPermitCooldownTime)
        WriteOut = WriteOut + WriteFeatureState("Life Insurance", bmlmcm.isInsuranceFeatureEnabled == 1, licenses.insuranceExpirationTime, licenses.insuranceCooldownTime)
        WriteOut = WriteOut + WriteFeatureState("Whore License", bmlmcm.isWhoreLicenseFeatureEnabled == 1, licenses.whoreLicenseExpirationTime, licenses.whoreLicenseCooldownTime)
        WriteOut = WriteOut + WriteFeatureState("Collar Exemption", bmlmcm.isCollarExemptionFeatureEnabled == 1, licenses.collarExemptionExpirationTime, licenses.collarExemptionCooldownTime)
        If !WriteOut
            WriteOut = "You have no active license cycles in this area."
        Else
            WriteOut = "Territory: " + GetCurrentTerritoryString() + "\n\n" + WriteOut
        EndIf
        bmlUtility.LogMessageBox(WriteOut)
    EndIf
	RegisterHotKeys()
EndEvent

Event OnAnimationEvent(ObjectReference akSource, string asEventName)
    if !licenses.isMagicViolation && (licenses.hasMagicLicense == false || licenses.isInsured == false)
        if bmlUtility.ValidateSpellForms(PlayerRef, PlayerRef.GetEquippedSpell(0), PlayerRef.GetEquippedSpell(1))
            if (licenses.hasMagicLicense == true && licenses.isInsured == false)
                licenses.isUninsuredViolation = 1
            endIf
            licenses.isMagicViolation = 1
            bmlUtility.LogTrace("Detected Magic Violation (Spell): " + PlayerRef.GetEquippedSpell(0) + ", " + PlayerRef.GetEquippedSpell(1))
            bmlUtility.AggregateViolations()
        endIf
    endIf
EndEvent

Event OnPlayerShoutAttack(Shout akShout)
    if akShout && !bmlUtility.BM_LicensesIgnoreShout.HasForm(akShout)
        if !licenses.isMagicViolation && (licenses.hasMagicLicense == false || licenses.isInsured == false)
            if (licenses.hasMagicLicense == true && licenses.isInsured == false)
                licenses.isUninsuredViolation = 1
            endIf
            licenses.isMagicViolation = 1
            bmlUtility.LogTrace("Detected Magic Violation (Shout): " + akShout)
            bmlUtility.AggregateViolations()
        endIf
    endIf
EndEvent

Event OnObjectEquipped(Form item, ObjectReference akReference)
    if (item as Armor || item as Spell || item as Weapon || item as Ammo)
        CheckViolations()
    endIf
endEvent

Event OnObjectUnequipped(Form item, ObjectReference akReference)
    if (item as Armor || item as Spell || item as Weapon || item as Ammo)
        CheckViolations()
    endIf
endEvent

Event OnLocationChange(Location akOldLoc, Location akNewLoc)
    if akOldLoc || akNewLoc
        CheckViolations()
    endIf
EndEvent

Function CheckViolations()
    RegisterForSingleUpdate(bmlmcm.standardEventDelay)
EndFunction

Event OnUpdate()
    bmlUtility.ConsiderViolationCheck()
    if (bmlmcm.isCheckIntervalFeatureEnabled)
        RegisterForSingleUpdate(bmlmcm.checkInterval)
    endIf
EndEvent

Event OnPlayerFastTravelEnd(float afTravelGameTimeHours)
    if afTravelGameTimeHours > 0.1
        bmlUtility.bmlBounty.Terminate()
    endIf
EndEvent