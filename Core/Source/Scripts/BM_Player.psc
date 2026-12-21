Scriptname BM_Player extends ReferenceAlias

import UI
import PO3_Events_Alias
import BM_API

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

        int i = 0
        bool[] LicenseFeatureArr = GetLicenseFeatureArr(bmlmcm)
        float[] ExpirationTimeArr = GetExpirationTimeArr(licenses)
        float[] CooldownTimeArr = GetCooldownTimeArr(licenses)
        while i < bmlUtility.BM_LicenseBooks.GetSize()
            WriteOut = WriteOut + WriteFeatureState(bmlUtility.BM_LicenseBooks.GetAt(i).GetName(), LicenseFeatureArr[i], ExpirationTimeArr[i], CooldownTimeArr[i])
            i += 1
        endWhile
        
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