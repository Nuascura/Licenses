Scriptname BM_Licenses_MCM extends SKI_ConfigBase conditional

BM_Licenses Property licenses auto
BM_Licenses_Init Property bmlInit auto
BM_Licenses_Utility Property bmlUtility Auto
GlobalVariable Property GameDaysPassed auto
bool Property SessionModified auto
Message Property MessageConfigWarn  Auto  
string config = "../../../Interface/Licenses/Settings.json"
string override_ItemTypeArmor = "../../../Interface/Licenses/override_ItemTypeArmor.json"
string override_ItemTypeClothing = "../../../Interface/Licenses/override_ItemTypeClothing.json"
string override_ItemTypeBikini = "../../../Interface/Licenses/override_ItemTypeBikini.json"
string override_LicenseEnforcementLocs = "../../../Interface/Licenses/override_LicenseEnforcementLocs.json"
string[] ModVersionCache
Int[] OID_Cache
Int OID_Index
GlobalVariable Property Licenses_State auto

import PapyrusUtil
import JsonUtil
import SPE_Form
import BM_API

; Page 1 - General
; Basic Settings
bool Property isKinkyDialogueFeatureEnabled = false auto conditional
bool Property isCheckIntervalFeatureEnabled = false auto
float Property checkInterval = 45.0 auto
bool Property isCheckLOSFeatureEnabled = false auto
; Additional Settings
int Property licenseSellerFaction = 1 auto conditional
float Property LicenseEnforcerCount = 3.0 auto conditional
string[] sellerList
GlobalVariable Property BM_SellerGuard Auto
GlobalVariable Property BM_SellerSteward Auto
int Property LicenseLimit = 0 auto
float Property LicenseCooldown = 0.0 auto conditional
bool Property LicenseRenewal = false auto conditional
bool Property isWaterDamageEnabled = false auto conditional
bool Property thaneImmunityUniversal = false auto conditional
float Property LifetimeMultiplier = 1.0 auto
; Filters
bool Property isLimitToCityEnabled = true auto
bool Property isLimitToCitySpaceEnabled = false auto conditional
bool Property isLimitToTownEnabled = true auto
bool Property ValidateEquipmentTrade = true auto
GlobalVariable Property BM_isMaleGuardEnabled  Auto
GlobalVariable Property BM_isFemaleGuardEnabled  Auto
; Punishments
int Property FineBase = 250 auto
float Property FinePercentage = 25.0 auto
bool Property fineAddsToBounty = false auto conditional
bool Property isConfiscateFeatureEnabled = false auto conditional
bool Property isConfiscateInventoryFeatureEnabled = false auto

; Page 2 - Licenses - Primary
int Property isArmorLicenseFeatureEnabled = 1 auto conditional
GlobalVariable Property BM_ArmorCost Auto
GlobalVariable Property BM_ArmorDuration Auto
bool Property ALClothingImmunity Auto

int Property isBikiniLicenseFeatureEnabled = 0 auto conditional
string[] BikiniLicenseFeatureState
GlobalVariable[] Property BM_BikiniCost Auto
GlobalVariable[] Property BM_BikiniDuration Auto
bool Property isBikiniArmorFeatureEnabled = true auto
bool Property isBikiniClothingFeatureEnabled = true auto

int Property isClothingLicenseFeatureEnabled = 0 auto conditional
GlobalVariable Property BM_ClothingCost Auto
GlobalVariable Property BM_ClothingDuration Auto

int Property isMagicLicenseFeatureEnabled = 1 auto conditional
GlobalVariable Property BM_MagicCost Auto
GlobalVariable Property BM_MagicDuration Auto
bool Property isEnchantedArmorFeatureEnabled = false auto
bool Property isEnchantedClothingFeatureEnabled = false auto
bool Property isEnchantedJewelryFeatureEnabled = false auto
bool Property isEnchantedWeaponryFeatureEnabled = false auto
int Property NullifyMagickaSource = 0 auto conditional
string[] NullifyMagickaSourceList
bool Property NullifyMagickaEnforce = false auto conditional

int Property isWeaponLicenseFeatureEnabled = 1 auto conditional
GlobalVariable Property BM_WeaponCost Auto
GlobalVariable Property BM_WeaponDuration Auto
bool Property isWeaponAmmoFeatureEnabled = true auto

; Page 3 - Licenses - Secondary
int Property isCraftingLicenseFeatureEnabled = 1 auto conditional
GlobalVariable Property BM_CraftingCost Auto
GlobalVariable Property BM_CraftingDuration Auto

int Property isTradingLicenseFeatureEnabled = 1 auto conditional
GlobalVariable Property BM_TradingCost Auto
GlobalVariable Property BM_TradingDuration Auto

int Property isCurfewExemptionFeatureEnabled = 0 auto conditional
GlobalVariable Property BM_CurfewCost Auto
GlobalVariable Property BM_CurfewDuration Auto
GlobalVariable Property BM_CurfewStart Auto
GlobalVariable Property BM_CurfewEnd Auto

int Property isTravelPermitFeatureEnabled = 0 auto conditional
GlobalVariable Property BM_TravelCost Auto
GlobalVariable Property BM_TravelDuration Auto
GlobalVariable Property BM_FollowerMale  Auto
GlobalVariable Property BM_FollowerFemale  Auto

int Property isInsuranceFeatureEnabled = 0 auto conditional
GlobalVariable Property BM_InsuranceCost Auto
float Property BM_InsuranceCostBase = 3500.0 Auto
GlobalVariable Property BM_InsuranceDuration Auto
bool property invertPopularityMultiplier = false auto
bool property thaneImmunityInsurance = false auto

; Page 4 - Licenses - Tertiary
int Property isWhoreLicenseFeatureEnabled = 0 auto conditional
GlobalVariable Property BM_WhoreCost Auto
GlobalVariable Property BM_WhoreDuration Auto

int Property isCollarExemptionFeatureEnabled = 0 auto conditional
GlobalVariable Property BM_CollarCost Auto
GlobalVariable Property BM_CollarDuration Auto

; Page 5 - Enforcement Basis
Int[] Property TerritorialBasis Auto

; Page 6 - Slot Filtering
Int[] Property ArmorSlotArray Auto

; Page 7 - Integrations
; Devious Devices
bool Property equipDDOnViolation = false auto
int Property ddEquipChance = 50 auto
int Property ddFilter = 2 auto
string[] ddFilterList

; SlaveTats
bool Property ShowCurseTattoos = false auto
int Property Curse_Color = 0x99FFFF auto
int Property Curse_Glow = 0x007A87 auto
float Property Curse_Alpha = 1.0 auto
bool Property Curse_Neck = true auto
bool Property Curse_Torso = true auto
bool Property Curse_Arms = true auto
bool Property Curse_Legs = true auto
bool Property Curse_ReduceSlotUsage = false auto

; Page 7 - Auxiliary
; Hotkeys
int Property LicenseStatusKey = -1 auto
; Dependency Check
; Hard dependency - PapyrusExtender
string Property PapyrusExtender_Status = "$LPO_Null" auto Hidden
; Hard dependency - PapyrusUtil
string Property PapyrusUtil_Status = "$LPO_Null" auto Hidden
; Hard dependency - ScrabsPapyrusExtender
string Property ScrabsPapyrusExtender_Status = "$LPO_Null" auto Hidden
; Soft dependency - Devious Devices - Assets.esm
; Soft dependency - Devious Devices - Expansion.esm
; Soft dependency - Devious Devices - Integration.esm
; Soft dependency - Devious Devices - Contraptions.esm
bool Property DeviousDevices_State = false auto Hidden
string Property DeviousDevices_Status = "" auto Hidden
; Soft dependency - DeviousFollowers.esp
bool Property DeviousFollowers_State = false auto Hidden
string Property DeviousFollowers_Status = "" auto Hidden
; Soft dependency - xazPrisonOverhaulPatched.esp
bool Property PrisonOverhaulPatched_State = false auto conditional
string Property PrisonOverhaulPatched_Status = "" auto
; Soft dependency - SexLabAroused.esm
bool Property SexLabAroused_State = false auto
string Property SexLabAroused_Status = "" auto
; Soft dependency - SlaveTats.esp
bool Property SlaveTats_State = false auto
string Property SlaveTats_Status = "" auto
; Compatibility Check
; Soft dependency - DeviousInterests.esp
bool Property DeviousInterests_State = false auto conditional
string Property DeviousInterests_Status = "" auto
; Soft dependency - OStim.esp
bool Property OStim_State = false auto conditional
string Property OStim_Status = "" auto
; Soft dependency - PamaPrisonAlternative.esm
bool Property PrisonAlternative_State = false auto conditional
string Property PrisonAlternative_Status = "" auto
; Soft dependency - SexLab.esm
bool Property SexLab_State = false auto
string Property SexLab_Status = "" auto
; Soft dependency - SimpleSlavery.esp
bool Property SimpleSlavery_State = false auto
string Property SimpleSlavery_Status = "" auto
; Advanced Settings
bool Property GameMessage = true auto
bool Property LogNotification = false auto
bool Property LogTrace = false auto
bool Property ConfigWarn = true auto
bool Property allowJailQuestNodes = true auto conditional
float Property standardEventDelay = 2.0 auto
GlobalVariable Property BM_WICommentChance auto

; ----------------------------------------

string Function GetModName()
	return modname
EndFunction

string Function GetModVersion()
	return BM_API.GetModVersion()
EndFunction

int Function GetVersion()
	return BM_API.GetConfigVersion()
EndFunction

bool Function CheckVersionConflict()
	; potential conflict if config version number is incremented across a different or new major or minor version.
	string[] ModVersionCurrent = StringSplit(GetModVersion(), ".")
	if !ModVersionCache
		return true
	elseIf (ModVersionCache[0] != ModVersionCurrent[0]) || (ModVersionCache[1] != ModVersionCurrent[1]) || (ModVersionCurrent[2] as int == 0) ; invalid strings are displayed as 0, which is fine
		return true
	endIf
	return false
EndFunction

Bool Function BypassKeyCodeConflict(string conflictControl, string conflictName)
	If ConflictControl != ""
		
		If ConflictName != ""
			ConflictName = "(" + ConflictName + ")"
		EndIf

		Return ShowMessage("$LPO_KeyMapConflictMessage_{" + ConflictControl + "}{" + ConflictName + "}", True)		
	EndIf
	Return True
EndFunction

String Function GetCustomControl(int keyCode)
	If keyCode == LicenseStatusKey
		Return "$LPO_LicenseStatusKey"
	EndIf
EndFunction

String Function GetModState()
	if Licenses_State.GetValue() == 1
		return "$LPO_Licenses_StateInitialized"
	elseIf Licenses_State.GetValue() == 0
		return "$LPO_Licenses_StateInitialize"
	elseIf Licenses_State.GetValue() == -1
		if bmlUtility.Licenses_CachedState
			return "$LPO_Licenses_StateTerminating"
		else
			return "$LPO_Licenses_StateInitializing"
		endIf
	else
		return "$LPO_Licenses_StateErrored" ; function default
	endIf
EndFunction

String Function GetBoolString(Bool varb, String id = "")
	if varb
		if id
			return "$LPO_Enabled{" + id + "}"
		endIf
		return "$LPO_Enabled"
	else
		return "$LPO_Disabled"
	endIf
EndFunction

String Function GetCurrentTerritoryString()
	If bmlUtility.enforcementLocIndex == -1
		Return "$LPO_Unknown"
	Else
		Return bmlUtility.BM_Holds.GetAt(bmlUtility.enforcementLocIndex).GetName()
	EndIf
EndFunction

Int Function AddFeatureState(String DisplayName, int ID, Bool FeatureFlag, Bool StateFlag, Float ExpirationTime, Float CooldownTime)
	String DisplayState
	if FeatureFlag
		if !licenses.LicenseEnforcementLocs[ID].HasForm(bmlUtility.enforcementLoc)
			DisplayState = "$LPO_Unnecessary"
		elseIf StateFlag
			DisplayState = "$LPO_Valid"
		else
			DisplayState = "$LPO_Invalid"
		endIf
	endIf
	if DisplayState
		AddTextOption(DisplayName, DisplayState)
		if ExpirationTime != -1.0
			if ExpirationTime == -2.0
				AddTextOption("$LPO_ExpirationTime_DNE", "")
			else
				AddTextOption("$LPO_ExpirationTime{" + Math.ceiling(24.0 * (ExpirationTime - GameDaysPassed.GetValue())) + "}", "")
			endIf
		elseIf CooldownTime != -1.0
			AddTextOption("$LPO_CooldownTime{" + Math.ceiling(24.0 * (CooldownTime - GameDaysPassed.GetValue())) + "}", "")
		else
			AddEmptyOption()
		endIf
		return 1
	endIf
	return 0
EndFunction

; ----------------------------------------

Event OnVersionUpdate(int version)
	if (CurrentVersion != 0) && (version > CurrentVersion)
		bmlUtility.LogTrace("Found LPO MCM version " + GetVersion(), true)
		bmlUtility.LogNotification("Detected a newer config version. Refreshing...", true)
		RegisterForSingleUpdate(2.0)
	endIf
EndEvent

Event OnUpdate()
	VersionUpdate()
	bmlUtility.LogTrace("Finished update cycle.", true)
EndEvent

Event OnConfigInit()
	sellerList = new string[3]
	sellerList[0] = "$LPO_SellerList0"
	sellerList[1] = "$LPO_SellerList1"
	sellerList[2] = "$LPO_SellerList2"

	ddFilterList = new string[4]
	ddFilterList[0] = "$LPO_ddFilterList0"
	ddFilterList[1] = "$LPO_ddFilterList1"
	ddFilterList[2] = "$LPO_ddFilterList2"
	ddFilterList[3] = "$LPO_ddFilterList3"

	NullifyMagickaSourceList = new string[3]
	NullifyMagickaSourceList[0] = "$LPO_NullifyMagickaSourceList0"
	NullifyMagickaSourceList[1] = "$LPO_NullifyMagickaSourceList1"
	NullifyMagickaSourceList[2] = "$LPO_NullifyMagickaSourceList2"

	BikiniLicenseFeatureState = new string[3]
	BikiniLicenseFeatureState[0] = "$LPO_BikiniLicenseFeatureState0"
	BikiniLicenseFeatureState[1] = "$LPO_BikiniLicenseFeatureState1"
	BikiniLicenseFeatureState[2] = "$LPO_BikiniLicenseFeatureState2"

	ModVersionCache = StringSplit(GetModVersion(), ".")
EndEvent

Event OnConfigRegister()
	bmlUtility.LogNotification("Installed Licenses " + GetModVersion(), true)
	bmlUtility.LogTrace("Installed Licenses " + GetModVersion(), true)
	if Licenses_State.GetValue() == 0 && GetIntValue(config, "!!doautostart") == 1
		GoToState("AutoStartST")
	endIf
EndEvent

Event OnConfigOpen()
	UnregisterForUpdate()

	SessionModified = false
	if Licenses_State.GetValue() == 1
		Pages = new string[9]
		Pages[0] = "$LPO_Pages0"
		Pages[1] = "$LPO_Pages1"
		Pages[2] = "$LPO_Pages2"
		Pages[3] = "$LPO_Pages3"
		Pages[4] = "$LPO_Pages4"
		Pages[5] = "$LPO_Pages5"
		Pages[6] = "$LPO_Pages6"
		Pages[7] = "$LPO_Pages7"
		Pages[8] = "$LPO_Pages8"
	else
		Pages = new string[1]
		Pages[0] = "$LPO_Pages0"
	endIf
EndEvent

Event OnConfigClose()
	if SessionModified && Licenses_State.GetValue() == 1
		SessionModified = false
		bmlUtility.RefreshLicenses()
	endIf
EndEvent

Event OnPageReset(string page)
	OID_Cache = new Int[128]
	OID_Index = 0
	if Licenses_State.GetValue() != 1
		GoToState("PageST_0")
	elseIf page
		GoToState("PageST_" + (Pages.Find(page) as string))
	else
		GoToState("")
    endIf
	BuildPage()
EndEvent

; ----------------------------------------

State PageST_0
	Function BuildPage()
		SetCursorFillMode(TOP_TO_BOTTOM)
		SetTitleText("$LPO_Pages0")
		AddHeaderOption("$LPO_Setup")
		OID_Cache[0] = AddTextOption("$LPO_Licenses_State", GetModState())
		AddEmptyOption()
		AddHeaderOption("$LPO_ConfigurationFile")
		OID_Cache[1] = AddTextOption("$LPO_exportConfig", "", (Licenses_State.GetValue() != 1) as int)
		OID_Cache[2] = AddTextOption("$LPO_importConfig", "", (Licenses_State.GetValue() != 1) as int)
		SetCursorPosition(1)
		AddHeaderOption("")
		AddTextOption("$LPO_ModVersion", GetModVersion(), OPTION_FLAG_DISABLED)
		AddTextOption("$LPO_Version", GetVersion(), OPTION_FLAG_DISABLED)
		if bmlInit.CheckHardDependencies(self)
			AddTextOption("$LPO_DependencyCheck", "$LPO_Safe", OPTION_FLAG_DISABLED)
		else
			AddTextOption("$LPO_DependencyCheck", "$LPO_Failed", OPTION_FLAG_DISABLED)
		endIf
		if Licenses_State.GetValue() != 1
			AddTextOption("$LPO_ExceptionState", "/", OPTION_FLAG_DISABLED)
		ElseIf bmlUtility.IsExceptionState()
			AddTextOption("$LPO_ExceptionState", "$LPO_Active", OPTION_FLAG_DISABLED)
		else
			AddTextOption("$LPO_ExceptionState", "$LPO_Inactive", OPTION_FLAG_DISABLED)
		endIf
	EndFunction
	Event OnOptionSelect(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 0
			if Licenses_State.GetValue() == 0
				Licenses_State.SetValue(-1.0)
				SetTextOptionValue(OptionID, "$LPO_Licenses_StateInitializing")
				ShowMessage("$LPO_Licenses_StateMessageInitialize1", false)
				StartupLicenses()
			elseIf Licenses_State.GetValue() == 1
				if ShowMessage("$LPO_Licenses_StateMessageShutdown1")
					Licenses_State.SetValue(-1.0)
					SetTextOptionValue(OptionID, "$LPO_Licenses_StateTerminating")
					ShutdownLicenses()
					SessionModified = false
					ForcePageReset()
				endIf
			endIf
		ElseIf OID_Index == 1
			SetTextOptionValue(OptionID, "$LPO_Processing")
			if exportConfig()
				SetTextOptionValue(OptionID, "$LPO_Done")
			else
				SetTextOptionValue(OptionID, "$LPO_Errored")
			endIf
		ElseIf OID_Index == 2
			SetTextOptionValue(OptionID, "$LPO_Processing")
			if importConfig()
				SetTextOptionValue(OptionID, "$LPO_Done")
			else
				SetTextOptionValue(OptionID, "$LPO_Errored")
			endIf
		EndIf
	EndEvent
	Event OnOptionHighlight(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 0
			if Licenses_State.GetValue() == 1
				SetInfoText("$LPO_Licenses_StateHighlight")
			endIf
		EndIf
	EndEvent
EndState

State PageST_1
	Function BuildPage()
		SetCursorFillMode(TOP_TO_BOTTOM)
		AddHeaderOption("$LPO_BasicSettings")
		OID_Cache[0] = AddToggleOption("$LPO_isKinkyDialogueFeatureEnabled", isKinkyDialogueFeatureEnabled)
		OID_Cache[1] = AddToggleOption("$LPO_isCheckIntervalFeatureEnabled", isCheckIntervalFeatureEnabled)
		OID_Cache[2] = AddSliderOption("$LPO_checkInterval", checkInterval, "{0} second(s)", (!isCheckIntervalFeatureEnabled) as int)
		OID_Cache[3] = AddToggleOption("$LPO_isCheckLOSFeatureEnabled", isCheckLOSFeatureEnabled)
		OID_Cache[4] = AddSliderOption("$LPO_BM_WICommentChance", BM_WICommentChance.GetValue(), "{0}%")
		AddEmptyOption()
		AddHeaderOption("$LPO_AdditionalSettings")
		OID_Cache[5] = AddSliderOption("$LPO_LicenseLimit", LicenseLimit, "{0}")
		OID_Cache[6] = AddSliderOption("$LPO_LicenseCooldown", LicenseCooldown, "{0} day(s)")
		OID_Cache[7] = AddToggleOption("$LPO_LicenseRenewal", LicenseRenewal)
		OID_Cache[8] = AddSliderOption("$LPO_LicenseEnforcerCount", LicenseEnforcerCount, "{0}")
		OID_Cache[9] = AddToggleOption("$LPO_thaneImmunityUniversal", thaneImmunityUniversal)
		OID_Cache[10] = AddMenuOption("$LPO_licenseSeller", sellerList[licenseSellerFaction])
		OID_Cache[11] = AddSliderOption("$LPO_LifetimeMultiplier", LifetimeMultiplier, "{1}x")
		OID_Cache[12] = AddToggleOption("$LPO_ValidateEquipmentTrade", ValidateEquipmentTrade)
		OID_Cache[13] = AddToggleOption("$LPO_isWaterDamageEnabled", isWaterDamageEnabled)
		SetCursorPosition(1)
		AddHeaderOption("$LPO_Filters")
		OID_Cache[14] = AddToggleOption("$LPO_isLimitToCityEnabled", isLimitToCityEnabled)
		OID_Cache[15] = AddToggleOption("$LPO_isLimitToTownEnabled", isLimitToTownEnabled)
		OID_Cache[16] = AddToggleOption("$LPO_isLimitToCitySpaceEnabled", isLimitToCitySpaceEnabled)
		OID_Cache[17] = AddToggleOption("$LPO_BM_isMaleGuardEnabled", BM_isMaleGuardEnabled.GetValue() as bool)
		OID_Cache[18] = AddToggleOption("$LPO_BM_isFemaleGuardEnabled", BM_isFemaleGuardEnabled.GetValue() as bool)
		AddEmptyOption()
		AddHeaderOption("$LPO_Punishments")
		OID_Cache[19] = AddSliderOption("$LPO_FineBase", FineBase, "{0} gold")
		OID_Cache[20] = AddSliderOption("$LPO_FinePercentage", FinePercentage, "{1}%")
		OID_Cache[21] = AddToggleOption("$LPO_fineAddsToBounty", fineAddsToBounty)
		OID_Cache[22] = AddToggleOption("$LPO_isConfiscateFeatureEnabled", isConfiscateFeatureEnabled)
		OID_Cache[23] = AddToggleOption("$LPO_isConfiscateInventoryFeatureEnabled", isConfiscateInventoryFeatureEnabled, (!isConfiscateFeatureEnabled) as int)
	EndFunction
	Event OnOptionSelect(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 0
			isKinkyDialogueFeatureEnabled = !isKinkyDialogueFeatureEnabled
			SetToggleOptionValue(OptionID, isKinkyDialogueFeatureEnabled)
		ElseIf OID_Index == 1
			isCheckIntervalFeatureEnabled = !isCheckIntervalFeatureEnabled
			bmlUtility.refreshIntervalCheckFeature()
			SetOptionFlags(OID_Cache[2], (!isCheckIntervalFeatureEnabled) as int, true)
			SetToggleOptionValue(OptionID, isCheckIntervalFeatureEnabled)
		ElseIf OID_Index == 3
			isCheckLOSFeatureEnabled = !isCheckLOSFeatureEnabled
			bmlUtility.licenseDetectionQuest.stop()
			SetToggleOptionValue(OptionID, isCheckLOSFeatureEnabled)
		ElseIf OID_Index == 7
			LicenseRenewal = !LicenseRenewal
			SetToggleOptionValue(OptionID, LicenseRenewal)
		ElseIf OID_Index == 9
			thaneImmunityUniversal = !thaneImmunityUniversal
			SessionModified = true
			SetToggleOptionValue(OptionID, thaneImmunityUniversal)
		ElseIf OID_Index == 12
			ValidateEquipmentTrade = !ValidateEquipmentTrade
			SetToggleOptionValue(OptionID, ValidateEquipmentTrade)
		ElseIf OID_Index == 13
			isWaterDamageEnabled = !isWaterDamageEnabled
			SetToggleOptionValue(OptionID, isWaterDamageEnabled)
		ElseIf OID_Index == 14
			isLimitToCityEnabled = !isLimitToCityEnabled
			SessionModified = true
			SetToggleOptionValue(OptionID, isLimitToCityEnabled)
		ElseIf OID_Index == 15
			isLimitToTownEnabled = !isLimitToTownEnabled
			SessionModified = true
			SetToggleOptionValue(OptionID, isLimitToTownEnabled)
		ElseIf OID_Index == 16
			isLimitToCitySpaceEnabled = !isLimitToCitySpaceEnabled
			SessionModified = true
			SetToggleOptionValue(OptionID, isLimitToCitySpaceEnabled)
		ElseIf OID_Index == 17
			bool value = !(BM_isMaleGuardEnabled.GetValue() as bool)
			BM_isMaleGuardEnabled.SetValue(value as float)
			SetToggleOptionValue(OptionID, value)
		ElseIf OID_Index == 18
			bool value = !(BM_isFemaleGuardEnabled.GetValue() as bool)
			BM_isFemaleGuardEnabled.SetValue(value as float)
			SetToggleOptionValue(OptionID, value)
		ElseIf OID_Index == 21
			fineAddsToBounty = !fineAddsToBounty
			SetToggleOptionValue(OptionID, fineAddsToBounty)
		ElseIf OID_Index == 22
			isConfiscateFeatureEnabled = !isConfiscateFeatureEnabled
			SetOptionFlags(OID_Cache[23], (!isConfiscateFeatureEnabled) as int, true)
			SetToggleOptionValue(OptionID, isConfiscateFeatureEnabled)
		ElseIf OID_Index == 23
			isConfiscateInventoryFeatureEnabled = !isConfiscateInventoryFeatureEnabled
			SetToggleOptionValue(OptionID, isConfiscateInventoryFeatureEnabled)
		EndIf
	EndEvent
	Event OnOptionMenuOpen(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 10
			SetMenuDialogOptions(sellerList)
			SetMenuDialogStartIndex(licenseSellerFaction)
			SetMenuDialogDefaultIndex(1)
		EndIf
	EndEvent
	Event OnOptionMenuAccept(int OptionID, int index)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 10
			licenseSellerFaction = index
			bmlUtility.refreshLicenseSeller()
			SetMenuOptionValue(OptionID, sellerList[licenseSellerFaction])
		EndIf
	EndEvent
	Event OnOptionSliderOpen(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 2
			SetSliderDialogStartValue(checkInterval)
			SetSliderDialogDefaultValue(45.0)
			SetSliderDialogRange(30.0, 300.0)
			SetSliderDialogInterval(5.0)
		ElseIf OID_Index == 4
			SetSliderDialogStartValue(BM_WICommentChance.GetValue())
			SetSliderDialogDefaultValue(100.0)
			SetSliderDialogRange(0.0, 100.0)
			SetSliderDialogInterval(1.0)
		ElseIf OID_Index == 5
			SetSliderDialogStartValue(LicenseLimit)
			SetSliderDialogDefaultValue(0.0)
			SetSliderDialogRange(0.0, bmlUtility.BM_LicenseBooks.GetSize() - 1.0)
			SetSliderDialogInterval(1.0)
		ElseIf OID_Index == 6
			SetSliderDialogStartValue(LicenseCooldown)
			SetSliderDialogDefaultValue(0.0)
			SetSliderDialogRange(0.0, 60.0)
			SetSliderDialogInterval(1.0)
		ElseIf OID_Index == 8
			SetSliderDialogStartValue(LicenseEnforcerCount)
			SetSliderDialogDefaultValue(3.0)
			SetSliderDialogRange(1.0, 5.0)
			SetSliderDialogInterval(1.0)
		ElseIf OID_Index == 11
			SetSliderDialogStartValue(LifetimeMultiplier)
			SetSliderDialogDefaultValue(1.0)
			SetSliderDialogRange(1.0, 10.0)
			SetSliderDialogInterval(0.1)
		ElseIf OID_Index == 19
			SetSliderDialogStartValue(FineBase)
			SetSliderDialogDefaultValue(250.0)
			SetSliderDialogRange(0.0, 1000.0)
			SetSliderDialogInterval(25.0)
		ElseIf OID_Index == 20
			SetSliderDialogStartValue(FinePercentage)
			SetSliderDialogDefaultValue(25.0)
			SetSliderDialogRange(0.0, 100.0)
			SetSliderDialogInterval(0.5)
		EndIf
	EndEvent
	Event OnOptionSliderAccept(int OptionID, float value)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 2
			checkInterval = value as int
			bmlUtility.refreshIntervalCheckFeature()
			SetSliderOptionValue(OptionID, checkInterval, "{0} seconds")
		ElseIf OID_Index == 4
			BM_WICommentChance.SetValue(value)
			SetSliderOptionValue(OptionID, BM_WICommentChance.GetValue(), "{0}%")
		ElseIf OID_Index == 5
			LicenseLimit = value as int
			bmlUtility.refreshActivationLimit()
			SetSliderOptionValue(OptionID, LicenseLimit, "{0}")
		ElseIf OID_Index == 6
			LicenseCooldown = value
			SetSliderOptionValue(OptionID, LicenseCooldown, "{0} day(s)")
		ElseIf OID_Index == 8
			LicenseEnforcerCount = value as int
			bmlUtility.licenseDetectionQuest.stop()
			SetSliderOptionValue(OptionID, LicenseEnforcerCount)
		ElseIf OID_Index == 11
			LifetimeMultiplier = value
			recalculateCosts()
			updateGlobals()
			SetSliderOptionValue(OptionID, LifetimeMultiplier, "{1}x")
		ElseIf OID_Index == 19
			FineBase = value as int
			SetSliderOptionValue(OptionID, FineBase, "{0} gold")
		ElseIf OID_Index == 20
			FinePercentage = value
			SetSliderOptionValue(OptionID, FinePercentage, "{1}%")
		EndIf
	EndEvent
	Event OnOptionDefault(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 2
			checkInterval = 45.0
			SetSliderOptionValue(OptionID, checkInterval, "{0} seconds")
		ElseIf OID_Index == 4
			BM_WICommentChance.SetValue(100.0)
			SetSliderOptionValue(OptionID, BM_WICommentChance.GetValue(), "{0}%")
		ElseIf OID_Index == 5
			LicenseLimit = 0
			SetSliderOptionValue(OptionID, LicenseLimit, "{0}")
		ElseIf OID_Index == 6
			LicenseCooldown = 0
			SetSliderOptionValue(OptionID, LicenseCooldown, "{0} day(s)")
		ElseIf OID_Index == 8
			LicenseEnforcerCount = 3.0
			SetSliderOptionValue(OptionID, LicenseEnforcerCount)
		ElseIf OID_Index == 11
			LifetimeMultiplier = 1.0
			SetSliderOptionValue(OptionID, LifetimeMultiplier, "{1}x")
		ElseIf OID_Index == 19
			FineBase = 250
			SetSliderOptionValue(OptionID, FineBase, "{0} gold")
		ElseIf OID_Index == 20
			FinePercentage = 25.0
			SetSliderOptionValue(OptionID, FinePercentage, "{1}%")
		EndIf
	EndEvent
	Event OnOptionHighlight(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 0
			SetInfoText("$LPO_isKinkyDialogueFeatureEnabledHighlight")
		ElseIf OID_Index == 1
			SetInfoText("$LPO_isCheckIntervalFeatureEnabledHighlight")
		ElseIf OID_Index == 2
			SetInfoText("$LPO_checkIntervalHighlight")
		ElseIf OID_Index == 3
			SetInfoText("$LPO_isCheckLOSFeatureEnabledHighlight")
		ElseIf OID_Index == 4
			SetInfoText("$LPO_BM_WICommentChanceHighlight")
		ElseIf OID_Index == 5
			SetInfoText("$LPO_LicenseLimitHighlight")
		ElseIf OID_Index == 6
			SetInfoText("$LPO_LicenseCooldownHighlight")
		ElseIf OID_Index == 7
			SetInfoText("$LPO_LicenseRenewalHighlight")
		ElseIf OID_Index == 8
			SetInfoText("$LPO_LicenseEnforcerCountHighlight")
		ElseIf OID_Index == 9
			SetInfoText("$LPO_thaneImmunityUniversalHighlight")
		ElseIf OID_Index == 10
			SetInfoText("$LPO_licenseSellerHighlight")
		ElseIf OID_Index == 11
			SetInfoText("$LPO_LifetimeMultiplierHighlight")
		ElseIf OID_Index == 12
			SetInfoText("$LPO_ValidateEquipmentTradeHighlight")
		ElseIf OID_Index == 13
			SetInfoText("$LPO_isWaterDamageEnabledHighlight")
		ElseIf OID_Index == 14
			SetInfoText("$LPO_isLimitToCityEnabledHighlight")
		ElseIf OID_Index == 15
			SetInfoText("$LPO_isLimitToTownEnabledHighlight")
		ElseIf OID_Index == 16
			SetInfoText("$LPO_isLimitToCitySpaceEnabledHighlight")
		ElseIf OID_Index == 17
			SetInfoText("$LPO_BM_isXGuardEnabledHighlight")
		ElseIf OID_Index == 18
			SetInfoText("$LPO_BM_isXGuardEnabledHighlight")
		ElseIf OID_Index == 19
			SetInfoText("$LPO_FineBaseHighlight")
		ElseIf OID_Index == 20
			SetInfoText("$LPO_FinePercentageHighlight")
		ElseIf OID_Index == 21
			SetInfoText("$LPO_fineAddsToBountyHighlight")
		ElseIf OID_Index == 22
			SetInfoText("$LPO_isConfiscateFeatureEnabledHighlight")
		ElseIf OID_Index == 23
			SetInfoText("$LPO_isConfiscateInventoryFeatureEnabledHighlight")
		EndIf
	EndEvent
EndState

State PageST_2
	Function BuildPage()
		SetCursorFillMode(LEFT_TO_RIGHT)
		AddHeaderOption("$LPO_ArmorLicense")
		AddTextOptionST("isArmorLicenseFeatureEnabledST", "$LPO_FeatureState", GetBoolString(isArmorLicenseFeatureEnabled))
		AddSliderOptionST("BM_ArmorCostST", "$LPO_BM_ArmorCost", BM_ArmorCost.getValue(), "{0} gold")
		AddSliderOptionST("BM_ArmorDurationST", "$LPO_BM_ArmorDuration", BM_ArmorDuration.getValue(), "{0} day(s)")
		AddToggleOptionST("ALClothingImmunityST", "$LPO_ALClothingImmunity", ALClothingImmunity)
		AddEmptyOption()
		AddEmptyOption()
		AddEmptyOption()
		AddHeaderOption("$LPO_BikiniLicense")
		AddMenuOptionST("isBikiniLicenseFeatureEnabledST", "$LPO_FeatureState", GetBoolString(isBikiniLicenseFeatureEnabled, isBikiniLicenseFeatureEnabled))
		AddSliderOptionST("BM_BikiniCostST", "$LPO_BM_BikiniCost", BM_BikiniCost[0].getValue(), "{0} gold")
		AddSliderOptionST("BM_BikiniDurationST", "$LPO_BM_BikiniDuration", BM_BikiniDuration[0].getValue(), "{0} day(s)")
		AddToggleOptionST("isBikiniArmorFeatureEnabledST", "$LPO_isBikiniArmorFeatureEnabled", isBikiniArmorFeatureEnabled)
		AddToggleOptionST("isBikiniClothingFeatureEnabledST", "$LPO_isBikiniClothingFeatureEnabled", isBikiniClothingFeatureEnabled)
		AddEmptyOption()
		AddEmptyOption()
		AddHeaderOption("$LPO_ClothingLicense")
		AddTextOptionST("isClothingLicenseFeatureEnabledST", "$LPO_FeatureState", GetBoolString(isClothingLicenseFeatureEnabled))
		AddSliderOptionST("BM_ClothingCostST", "$LPO_BM_ClothingCost", BM_ClothingCost.getValue(), "{0} gold")
		AddSliderOptionST("BM_ClothingDurationST", "$LPO_BM_ClothingDuration", BM_ClothingDuration.getValue(), "{0} day(s)")
		AddEmptyOption()
		AddEmptyOption()
		AddHeaderOption("$LPO_MagicLicense")
		AddTextOptionST("isMagicLicenseFeatureEnabledST", "$LPO_FeatureState", GetBoolString(isMagicLicenseFeatureEnabled))
		AddSliderOptionST("BM_MagicCostST", "$LPO_BM_MagicCost", BM_MagicCost.getValue(), "{0} gold")
		AddSliderOptionST("BM_MagicDurationST", "$LPO_BM_MagicDuration", BM_MagicDuration.getValue(), "{0} day(s)")
		AddToggleOptionST("isEnchantedArmorFeatureEnabledST", "$LPO_isEnchantedArmorFeatureEnabled", isEnchantedArmorFeatureEnabled)
		AddToggleOptionST("isEnchantedClothingFeatureEnabledST", "$LPO_isEnchantedClothingFeatureEnabled", isEnchantedClothingFeatureEnabled)
		AddToggleOptionST("isEnchantedJewelryFeatureEnabledST", "$LPO_isEnchantedJewelryFeatureEnabled", isEnchantedJewelryFeatureEnabled)
		AddToggleOptionST("isEnchantedWeaponryFeatureEnabledST", "$LPO_isEnchantedWeaponryFeatureEnabled", isEnchantedWeaponryFeatureEnabled)
		AddMenuOptionST("NullifyMagickaSourceST", "$LPO_NullifyMagickaSource", NullifyMagickaSourceList[NullifyMagickaSource])
		AddToggleOptionST("NullifyMagickaEnforceST", "$LPO_NullifyMagickaEnforce", NullifyMagickaEnforce, (!(NullifyMagickaSource as bool)) as int)
		AddEmptyOption()
		AddEmptyOption()
		AddHeaderOption("$LPO_WeaponLicense")
		AddTextOptionST("isWeaponLicenseFeatureEnabledST", "$LPO_FeatureState", GetBoolString(isWeaponLicenseFeatureEnabled))
		AddSliderOptionST("BM_WeaponCostST", "$LPO_BM_WeaponCost", BM_WeaponCost.getValue(), "{0} gold")
		AddSliderOptionST("BM_WeaponDurationST", "$LPO_BM_WeaponDuration", BM_WeaponDuration.getValue(), "{0} day(s)")
		AddToggleOptionST("isWeaponAmmoFeatureEnabledST", "$LPO_isWeaponAmmoFeatureEnabled", isWeaponAmmoFeatureEnabled)
	EndFunction
EndState

State PageST_3
	Function BuildPage()
		SetCursorFillMode(LEFT_TO_RIGHT)
		AddHeaderOption("$LPO_CraftingLicense")
		AddTextOptionST("isCraftingLicenseFeatureEnabledST", "$LPO_FeatureState", GetBoolString(isCraftingLicenseFeatureEnabled))
		AddSliderOptionST("BM_CraftingCostST", "$LPO_BM_CraftingCost", BM_CraftingCost.getValue(), "{0} gold")
		AddSliderOptionST("BM_CraftingDurationST", "$LPO_BM_CraftingDuration", BM_CraftingDuration.getValue(), "{0} day(s)")
		AddEmptyOption()
		AddEmptyOption()
		AddHeaderOption("$LPO_TradingLicense")
		AddTextOptionST("isTradingLicenseFeatureEnabledST", "$LPO_FeatureState", GetBoolString(isTradingLicenseFeatureEnabled))
		AddSliderOptionST("BM_TradingCostST", "$LPO_BM_TradingCost", BM_TradingCost.getValue(), "{0} gold")
		AddSliderOptionST("BM_TradingDurationST", "$LPO_BM_TradingDuration", BM_TradingDuration.getValue(), "{0} day(s)")
		AddEmptyOption()
		AddEmptyOption()
		AddHeaderOption("$LPO_CurfewExemption")
		AddTextOptionST("isCurfewExemptionFeatureEnabledST", "$LPO_FeatureState", GetBoolString(isCurfewExemptionFeatureEnabled))
		AddSliderOptionST("BM_CurfewCostST", "$LPO_BM_CurfewCost", BM_CurfewCost.getValue(), "{0} gold")
		AddSliderOptionST("BM_CurfewDurationST", "$LPO_BM_CurfewDuration", BM_CurfewDuration.getValue(), "{0} day(s)")
		AddSliderOptionST("BM_CurfewStartST", "$LPO_BM_CurfewStart", BM_CurfewStart.getValue(), "{0}:00")
		AddSliderOptionST("BM_CurfewEndST", "$LPO_BM_CurfewEnd", BM_CurfewEnd.getValue(), "{0}:00")
		AddEmptyOption()
		AddEmptyOption()
		AddHeaderOption("$LPO_TravelPermit")
		AddTextOptionST("isTravelPermitFeatureEnabledST", "$LPO_FeatureState", GetBoolString(isTravelPermitFeatureEnabled))
		AddSliderOptionST("BM_TravelCostST", "$LPO_BM_TravelCost", BM_TravelCost.getValue(), "{0} gold")
		AddSliderOptionST("BM_TravelDurationST", "$LPO_BM_TravelDuration", BM_TravelDuration.getValue(), "{0} day(s)")
		AddToggleOptionST("BM_FollowerMaleST", "$LPO_BM_FollowerMale", BM_FollowerMale.GetValue() as bool)
		AddToggleOptionST("BM_FollowerFemaleST", "$LPO_BM_FollowerFemale", BM_FollowerFemale.GetValue() as bool)
		AddEmptyOption()
		AddEmptyOption()
		AddHeaderOption("$LPO_Insurance")
		AddTextOptionST("isInsuranceFeatureEnabledST", "$LPO_FeatureState", GetBoolString(isInsuranceFeatureEnabled))
		AddSliderOptionST("BM_InsuranceCostBaseST", "$LPO_BM_InsuranceCostBase", BM_InsuranceCostBase, "{0} gold")
		AddSliderOptionST("BM_InsuranceDurationST", "$LPO_BM_InsuranceDuration", BM_InsuranceDuration.getValue(), "{0} day(s)")
		AddTextOptionST("insuranceMisbehaviourMonitorST", "$LPO_MisbehaviourMultiplier", licenses.insuranceMisbehaviourMultiplier + "x")
		AddEmptyOption()
		AddTextOptionST("insurancePopularityMonitorST", "$LPO_PopularityMultiplier", licenses.insurancePopularityMultiplier + "x")
		AddEmptyOption()
		AddToggleOptionST("invertPopularityMultiplierST", "$LPO_invertPopularityMultiplier", invertPopularityMultiplier)
		AddEmptyOption()
		AddToggleOptionST("thaneImmunityInsuranceST", "$LPO_thaneImmunityInsurance", thaneImmunityInsurance)
	EndFunction
EndState

State PageST_4
	Function BuildPage()
		SetCursorFillMode(LEFT_TO_RIGHT)
		AddHeaderOption("$LPO_WhoreLicense")
		AddTextOptionST("isWhoreLicenseFeatureEnabledST", "$LPO_FeatureState", GetBoolString(isWhoreLicenseFeatureEnabled))
		AddSliderOptionST("BM_WhoreCostST", "$LPO_BM_WhoreCost", BM_WhoreCost.getValue(), "{0} gold")
		AddSliderOptionST("BM_WhoreDurationST", "$LPO_BM_WhoreDuration", BM_WhoreDuration.getValue(), "{0} day(s)")
		AddEmptyOption()
		AddEmptyOption()
		AddHeaderOption("$LPO_CollarExemption")
		AddTextOptionST("isCollarExemptionFeatureEnabledST", "$LPO_FeatureState", GetBoolString(isCollarExemptionFeatureEnabled), (!DeviousDevices_State) as int)
		AddSliderOptionST("BM_CollarCostST", "$LPO_BM_CollarCost", BM_CollarCost.getValue(), "{0} gold", (!DeviousDevices_State) as int)
		AddSliderOptionST("BM_CollarDurationST", "$LPO_BM_CollarDuration", BM_CollarDuration.getValue(), "{0} day(s)", (!DeviousDevices_State) as int)
	EndFunction
EndState

State PageST_5
	Function BuildPage()
		SetCursorFillMode(LEFT_TO_RIGHT)
		AddHeaderOption("$LPO_GlobalBasis")
		AddHeaderOption("$LPO_TerritorialBasis")
		While OID_Index < bmlUtility.LicenseMID.Length
			OID_Cache[OID_Index] = AddTextOption("$LPO_GlobalBasis_{" + bmlUtility.LicenseMID[OID_Index] + "}", "", ((TerritorialBasis[OID_Index]) as int) * 2)
			OID_Cache[OID_Index + 64] = AddTextOption("$LPO_TerritorialBasis_{" + bmlUtility.LicenseMID[OID_Index] + "}", "", ((!TerritorialBasis[OID_Index]) as int) * 2)
			OID_Index += 1
		EndWhile
	EndFunction
	Event OnOptionSelect(Int OptionID)
		OID_Index = OID_Cache.Find(OptionID) % 64
		TerritorialBasis[OID_Index] = (!(TerritorialBasis[OID_Index] as Bool)) as Int
		SetOptionFlags(OID_Cache[OID_Index], ((TerritorialBasis[OID_Index]) as int) * 2, true)
		SetOptionFlags(OID_Cache[OID_Index + 64], ((!TerritorialBasis[OID_Index]) as int) * 2)
	EndEvent
	Event OnOptionHighlight(Int OptionID)
		if OID_Cache.Find(OptionID) != -1
			SetInfoText("$LPO_EnforcementBasisHighlight")
		endIf
	EndEvent
EndState

State PageST_6
	Function BuildPage()
		SetCursorFillMode(LEFT_TO_RIGHT)
		Int i = 0
		While i < ArmorSlotArray.Length
			OID_Cache[i] = AddToggleOption("$LPO_EquipmentSlot-" + (i + 30), ArmorSlotArray[i] == (i + 30))
			Armor OccupiedItem = licenses.PlayerActorRef.GetEquippedArmorInSlot(ArmorSlotArray[i])
			if OccupiedItem && OccupiedItem.GetName() != ""
				AddTextOption("$LPO_EquipmentSlotOccupiedItem_{" + OccupiedItem.GetName() + "}", "", OPTION_FLAG_DISABLED)
			else
				AddEmptyOption()
			endIf
			i += 1
		EndWhile
	EndFunction
	Event OnOptionSelect(Int OptionID)
		Int i = OID_Cache.Find(OptionID)
		if ArmorSlotArray[i]
			ArmorSlotArray[i] = 0
		else
			ArmorSlotArray[i] = i + 30
		endIf
		SetToggleOptionValue(OptionID, ArmorSlotArray[i] == (i + 30))
	EndEvent
	Event OnOptionDefault(Int OptionID)
		Int i = OID_Cache.Find(OptionID)
		if i > 13
			ArmorSlotArray[i] = 0
		else
			ArmorSlotArray[i] = i + 30
		endIf
		SetToggleOptionValue(OptionID, ArmorSlotArray[i] == (i + 30))
	EndEvent
	Event OnOptionHighlight(Int OptionID)
		Int i = OID_Cache.Find(OptionID)
		if i != -1
			Armor OccupiedItem = licenses.PlayerActorRef.GetEquippedArmorInSlot(ArmorSlotArray[i])
			if OccupiedItem && OccupiedItem.GetName() != ""
				SetInfoText("$LPO_EquipmentSlotHighlight_{" + (FormHasKeywords(OccupiedItem, licenses.KeywordConfiscation, false) \
				|| FormHasKeywords(OccupiedItem, licenses.KeywordConfiscationEnch, false)) + "}")
			endIf
		endIf
	EndEvent
EndState

State PageST_7
	Function BuildPage()
		SetCursorFillMode(TOP_TO_BOTTOM)
		if !DeviousDevices_State && !SlaveTats_State
			AddTextOption("$LPO_Integrations_Empty", "", OPTION_FLAG_DISABLED)
		endIf

		if DeviousDevices_State
			AddHeaderOption("$LPO_DeviousDevices")
			OID_Cache[0] = AddToggleOption("$LPO_equipDDOnViolation", equipDDOnViolation)
			OID_Cache[1] = AddSliderOption("$LPO_ddEquipChance", ddEquipChance, "{0}%", (!equipDDOnViolation) as int)
			OID_Cache[2] = AddMenuOption("$LPO_ddFilter", ddFilterList[ddFilter])
		endIf

		SetCursorPosition(1)

		if SlaveTats_State
			AddHeaderOption("$LPO_SlaveTats")
			OID_Cache[3] = AddToggleOption("$LPO_ShowCurseTattoos", ShowCurseTattoos)
			OID_Cache[4] = AddColorOption("$LPO_Curse_Color", Curse_Color, (!ShowCurseTattoos) as int)
			OID_Cache[5] = AddColorOption("$LPO_Curse_Glow", Curse_Glow, (!ShowCurseTattoos) as int)
			OID_Cache[6] = AddSliderOption("$LPO_Curse_Alpha", Curse_Alpha, "{1}", (!ShowCurseTattoos) as int)
			OID_Cache[7] = AddToggleOption("$LPO_Curse_Neck", Curse_Neck, (!ShowCurseTattoos) as int)
			OID_Cache[8] = AddToggleOption("$LPO_Curse_Torso", Curse_Torso, (!ShowCurseTattoos) as int)
			OID_Cache[9] = AddToggleOption("$LPO_Curse_Arms", Curse_Arms, (!ShowCurseTattoos) as int)
			OID_Cache[10] = AddToggleOption("$LPO_Curse_Legs", Curse_Legs, (!ShowCurseTattoos) as int)
			OID_Cache[11] = AddToggleOption("$LPO_Curse_ReduceSlotUsage", Curse_ReduceSlotUsage, (!ShowCurseTattoos) as int)
		endIf
	EndFunction
	Event OnOptionSelect(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 0
			equipDDOnViolation = !equipDDOnViolation
			SetOptionFlags(OID_Cache[1], (!equipDDOnViolation) as int, true)
			SetToggleOptionValue(OptionID, equipDDOnViolation)
		ElseIf OID_Index == 3
			ShowCurseTattoos = !ShowCurseTattoos
			SetOptionFlags(OID_Cache[4], (!ShowCurseTattoos) as int, true)
			SetOptionFlags(OID_Cache[5], (!ShowCurseTattoos) as int, true)
			SetOptionFlags(OID_Cache[6], (!ShowCurseTattoos) as int, true)
			SetOptionFlags(OID_Cache[7], (!ShowCurseTattoos) as int, true)
			SetOptionFlags(OID_Cache[8], (!ShowCurseTattoos) as int, true)
			SetOptionFlags(OID_Cache[9], (!ShowCurseTattoos) as int, true)
			SetOptionFlags(OID_Cache[10], (!ShowCurseTattoos) as int, true)
			SetOptionFlags(OID_Cache[11], (!ShowCurseTattoos) as int)
			SetToggleOptionValue(OptionID, ShowCurseTattoos)
		ElseIf OID_Index == 7
			Curse_Neck = !Curse_Neck
			licenses.PopulateCursedTattoosArray()
			SetToggleOptionValue(OptionID, Curse_Neck)
		ElseIf OID_Index == 8
			Curse_Torso = !Curse_Torso
			licenses.PopulateCursedTattoosArray()
			SetToggleOptionValue(OptionID, Curse_Torso)
		ElseIf OID_Index == 9
			Curse_Arms = !Curse_Arms
			licenses.PopulateCursedTattoosArray()
			SetToggleOptionValue(OptionID, Curse_Arms)
		ElseIf OID_Index == 10
			Curse_Legs = !Curse_Legs
			licenses.PopulateCursedTattoosArray()
			SetToggleOptionValue(OptionID, Curse_Legs)
		ElseIf OID_Index == 11
			Curse_ReduceSlotUsage = !Curse_ReduceSlotUsage
			licenses.PopulateCursedTattoosArray()
			SetToggleOptionValue(OptionID, Curse_ReduceSlotUsage)
		EndIf
	EndEvent
	Event OnOptionMenuOpen(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 2
			SetMenuDialogOptions(ddFilterList)
			SetMenuDialogStartIndex(ddFilter)
			SetMenuDialogDefaultIndex(0)
		EndIf
	EndEvent
	Event OnOptionMenuAccept(int OptionID, int index)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 2
			ddFilter = index
			SetMenuOptionValue(OptionID, ddFilterList[ddFilter])
		EndIf
	EndEvent
	Event OnOptionSliderOpen(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 1
			SetSliderDialogStartValue(ddEquipChance)
			SetSliderDialogDefaultValue(50)
			SetSliderDialogRange(0, 100)
			SetSliderDialogInterval(1)
		ElseIf OID_Index == 7
			SetSliderDialogStartValue(Curse_Alpha)
			SetSliderDialogDefaultValue(1.0)
			SetSliderDialogRange(0.0, 1.0)
			SetSliderDialogInterval(0.1)
		EndIf
	EndEvent
	Event OnOptionSliderAccept(int OptionID, float value)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 1
			ddEquipChance = value as int
			SetSliderOptionValue(OptionID, ddEquipChance, "{0}%")
		ElseIf OID_Index == 7
			Curse_Alpha = value
			SetSliderOptionValue(OptionID, Curse_Alpha, "{1}")
		EndIf
	EndEvent
	Event OnOptionColorOpen(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 5
			SetColorDialogStartColor(Curse_Color)
			SetColorDialogDefaultColor(0x99FFFF)
		ElseIf OID_Index == 6
			SetColorDialogStartColor(Curse_Glow)
			SetColorDialogDefaultColor(0x007A87)
		EndIf
	EndEvent
	Event OnOptionColorAccept(int OptionID, int color)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 5
			Curse_Color = color
			SetColorOptionValue(OptionID, Curse_Color)
		ElseIf OID_Index == 6
			Curse_Glow = color
			SetColorOptionValue(OptionID, Curse_Glow)
		EndIf
	EndEvent
	Event OnOptionDefault(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 1
			ddEquipChance = 50
			SetSliderOptionValue(OptionID, ddEquipChance, "{0}%")
		ElseIf OID_Index == 5
			Curse_Color = 0x99FFFF
			SetColorOptionValue(OptionID, Curse_Color)
		ElseIf OID_Index == 6
			Curse_Glow = 0x007A87
			SetColorOptionValue(OptionID, Curse_Glow)
		ElseIf OID_Index == 7
			Curse_Alpha = 100
			SetSliderOptionValue(OptionID, Curse_Alpha, "{1}")
		EndIf
	EndEvent
	Event OnOptionHighlight(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 0
			SetInfoText("$LPO_equipDDOnViolationHighlight")
		ElseIf OID_Index == 1
			SetInfoText("$LPO_ddEquipChanceHighlight")
		ElseIf OID_Index == 2
			SetInfoText("$LPO_ddFilterHighlight")
		ElseIf OID_Index == 4
			SetInfoText("$LPO_Curse_ColorHighlight")
		ElseIf OID_Index == 5
			SetInfoText("$LPO_Curse_GlowHighlight")
		ElseIf OID_Index == 6
			SetInfoText("$LPO_Curse_AlphaHighlight")
		ElseIf OID_Index == 11
			SetInfoText("$LPO_Curse_ReduceSlotUsageHighlight")
		EndIf
	EndEvent
EndState

State PageST_8
	Function BuildPage()
		SetCursorFillMode(TOP_TO_BOTTOM)
		AddHeaderOption("$LPO_DebugFunctions")
		OID_Cache[0] = AddTextOption("$LPO_RefreshFeatures", "")
		OID_Cache[1] = AddTextOption("$LPO_RefreshStatus", "")
		if SlaveTats_State
			OID_Cache[2] = AddTextOption("$LPO_RefreshTattoos", "")
		endIf
		OID_Cache[3] = AddTextOption("$LPO_ResetMenu", "")
		AddEmptyOption()
		AddHeaderOption("$LPO_Hotkeys")
		OID_Cache[4] = AddKeyMapOption("$LPO_LicenseStatusKey", LicenseStatusKey, OPTION_FLAG_WITH_UNMAP)
		AddEmptyOption()
		AddHeaderOption("$LPO_AdvancedSettings")
		OID_Cache[5] = AddToggleOption("$LPO_GameMessage", GameMessage)
		OID_Cache[6] = AddToggleOption("$LPO_LogNotification", LogNotification)
		OID_Cache[7] = AddToggleOption("$LPO_LogTrace", LogTrace)
		OID_Cache[8] = AddToggleOption("$LPO_ConfigWarn", ConfigWarn)
		OID_Cache[9] = AddToggleOption("$LPO_allowJailQuestNodes", allowJailQuestNodes)
		OID_Cache[10] = AddSliderOption("$LPO_standardEventDelay", standardEventDelay, "{0} seconds")

		SetCursorPosition(1)
		AddHeaderOption("$LPO_HardDependencies")
		AddTextOption("$LPO_PapyrusExtender_State", PapyrusExtender_Status)
		AddTextOption("$LPO_PapyrusUtil_State", PapyrusUtil_Status)
		AddTextOption("$LPO_ScrabsPapyrusExtender_State", ScrabsPapyrusExtender_Status)
		AddEmptyOption()
		AddHeaderOption("$LPO_SoftDependencies")
		AddTextOption("$LPO_DeviousDevices_State", DeviousDevices_Status, (!DeviousDevices_State) as int)
		AddTextOption("$LPO_DeviousFollowers_State", DeviousFollowers_Status, (!DeviousFollowers_State) as int)
		AddTextOption("$LPO_PrisonOverhaulPatched_State", PrisonOverhaulPatched_Status, (!PrisonOverhaulPatched_State) as int)
		AddTextOption("$LPO_SexLabAroused_State", SexLabAroused_Status, (!SexLabAroused_State) as int)
		AddTextOption("$LPO_SlaveTats_State", SlaveTats_Status, (!SlaveTats_State) as int)
		if DeviousInterests_State || OStim_State || PrisonAlternative_State || SexLab_State || SimpleSlavery_State
			AddEmptyOption()
			AddHeaderOption("$LPO_Compatibility")
			if DeviousInterests_State
				AddTextOption("$LPO_DeviousInterests_State", DeviousInterests_Status)
			endIf
			if OStim_State
				AddTextOption("$LPO_OStim_State", OStim_Status)
			endIf
			if PrisonAlternative_State
				AddTextOption("$LPO_PrisonAlternative_State", PrisonAlternative_Status)
			endIf
			if SexLab_State
				AddTextOption("$LPO_SexLab_State", SexLab_Status)
			endIf
			if SimpleSlavery_State
				AddTextOption("$LPO_SimpleSlavery_State", SimpleSlavery_Status)
			endIf
		endIf
	EndFunction
	Event OnOptionSelect(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 0
			if ShowMessage("$LPO_RefreshFeaturesMessage1")
				SetTextOptionValue(OptionID, "$LPO_Processing")
				bmlUtility.RefreshFeatures()
				ShowMessage("$LPO_RefreshFeaturesMessage2", false)
				SetTextOptionValue(OptionID, "$LPO_Done")
			endIf
		ElseIf OID_Index == 1
			if ShowMessage("$LPO_RefreshStatusMessage1")
				SetTextOptionValue(OptionID, "$LPO_Processing")
				ShowMessage("$LPO_RefreshStatusMessage2", false)
				bmlUtility.RefreshStatus()
				bmlUtility.LogNotification("Refreshed Status.", true)
			endIf
		ElseIf OID_Index == 2
			SetTextOptionValue(OptionID, "$LPO_Processing")
			ShowMessage("$LPO_RefreshTattoosMessage1", false)
			bmlUtility.RefreshTattoos()
			bmlUtility.LogNotification("Refreshed tattoos.", true)
		ElseIf OID_Index == 3
			if ShowMessage("$LPO_ResetMenuMessage1")
				SetTextOptionValue(OptionID, "$LPO_Processing")
				ShowMessage("$LPO_ResetMenuMessage2", false)
				bmlUtility.ResetMCM()
			endIf
		ElseIf OID_Index == 5
			GameMessage = !GameMessage
			SetToggleOptionValue(OptionID, GameMessage)
		ElseIf OID_Index == 6
			LogNotification = !LogNotification
			SetToggleOptionValue(OptionID, LogNotification)
		ElseIf OID_Index == 7
			LogTrace = !LogTrace
			SetToggleOptionValue(OptionID, LogTrace)
		ElseIf OID_Index == 8
			ConfigWarn = !ConfigWarn
			SetToggleOptionValue(OptionID, ConfigWarn)
		ElseIf OID_Index == 9
			allowJailQuestNodes = !allowJailQuestNodes
			SetToggleOptionValue(OptionID, allowJailQuestNodes)
		EndIf
	EndEvent
	Event OnOptionSliderOpen(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 10
			SetSliderDialogStartValue(standardEventDelay)
			SetSliderDialogDefaultValue(2.0)
			SetSliderDialogRange(2.0, 8.0)
			SetSliderDialogInterval(1.0)
		EndIf
	EndEvent
	Event OnOptionSliderAccept(int OptionID, float value)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 10
			standardEventDelay = value as int
			SetSliderOptionValue(OptionID, standardEventDelay, "{0} seconds")
		EndIf
	EndEvent
	Event OnOptionKeyMapChange(int OptionID, int newKeyCode, string conflictControl, string conflictName)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 4
			If BypassKeyCodeConflict(conflictControl, conflictName)
				bmlUtility.KeyChangeOnPlayer(LicenseStatusKey, newKeyCode)
				LicenseStatusKey = newKeyCode
				SetKeyMapOptionValue(OptionID, LicenseStatusKey)
			EndIf
		EndIf
	EndEvent
	Event OnOptionDefault(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 4
			bmlUtility.KeyChangeOnPlayer(LicenseStatusKey, -1)
			LicenseStatusKey = -1
			SetKeyMapOptionValue(OptionID, LicenseStatusKey)
		ElseIf OID_Index == 10
			standardEventDelay = 2.0
			SetSliderOptionValue(OptionID, standardEventDelay, "{0} seconds")
		EndIf
	EndEvent
	Event OnOptionHighlight(int OptionID)
		OID_Index = OID_Cache.Find(OptionID)
		If OID_Index == 0
			SetInfoText("$LPO_RefreshFeaturesHighlight")
		ElseIf OID_Index == 1
			SetInfoText("$LPO_RefreshStatusHighlight")
		ElseIf OID_Index == 2
			SetInfoText("$LPO_RefreshTattoosHighlight")
		ElseIf OID_Index == 3
			SetInfoText("$LPO_ResetMenuHighlight")
		ElseIf OID_Index == 4
			SetInfoText("$LPO_LicenseStatusKeyHighlight")
		ElseIf OID_Index == 5
			SetInfoText("$LPO_GameMessageHighlight")
		ElseIf OID_Index == 6
			SetInfoText("$LPO_LogNotificationHighlight")
		ElseIf OID_Index == 7
			SetInfoText("$LPO_LogTraceHighlight")
		ElseIf OID_Index == 8
			SetInfoText("$LPO_ConfigWarnHighlight")
		ElseIf OID_Index == 9
			SetInfoText("$LPO_allowJailQuestNodesHighlight")
		ElseIf OID_Index == 10
			SetInfoText("$LPO_standardEventDelayHighlight")
		EndIf
	EndEvent
EndState

State AutoStartST
	Event OnBeginState()
		if JsonExists(config)
			Load(config)
		endIf
		RegisterForSingleUpdate(10.0)
	EndEvent
	Event OnUpdate()
		StartupLicenses()
		GoToState("")
	EndEvent
	Event OnEndState()
		Unload(config)
	EndEvent
EndState

state isArmorLicenseFeatureEnabledST
	event OnSelectST()
		isArmorLicenseFeatureEnabled = (!isArmorLicenseFeatureEnabled) as int
		SessionModified = true
		SetTextOptionValueST(GetBoolString(isArmorLicenseFeatureEnabled))
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isArmorLicenseFeatureEnabledHighlight")
	endEvent
endState

state BM_ArmorCostST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_ArmorCost.getValue())
		SetSliderDialogDefaultValue(2000.0)
		SetSliderDialogRange(0.0, 5000.0)
		SetSliderDialogInterval(25.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_ArmorCost.setValue(value)
		recalculateCosts(0)
        updateGlobals(0)
		SetSliderOptionValueST(BM_ArmorCost.getValue(), "{0} gold")
	endEvent
	event OnDefaultST()
		BM_ArmorCost.setValue(2000.0)
		recalculateCosts(0)
        updateGlobals(0)
		SetSliderOptionValueST(BM_ArmorCost.getValue(), "{0} gold")
	endEvent
endState

state BM_ArmorDurationST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_ArmorDuration.getValue())
		SetSliderDialogDefaultValue(5.0)
		SetSliderDialogRange(1.0, 60.0)
		SetSliderDialogInterval(1.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_ArmorDuration.SetValue(value)
		SetSliderOptionValueST(BM_ArmorDuration.GetValue(), "{0} day(s)")
	endEvent
	event OnDefaultST()
		BM_ArmorDuration.SetValue(5.0)
		SetSliderOptionValueST(BM_ArmorDuration.GetValue(), "{0} day(s)")
	endEvent
endState

state ALClothingImmunityST
	event OnSelectST()
		ALClothingImmunity = !ALClothingImmunity
		SessionModified = true
		SetToggleOptionValueST(ALClothingImmunity)
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_ALClothingImmunityHighlight")
	endEvent
endState

state isBikiniLicenseFeatureEnabledST
	event OnMenuOpenST()
		SetMenuDialogOptions(BikiniLicenseFeatureState)
		SetMenuDialogStartIndex(isBikiniLicenseFeatureEnabled)
		SetMenuDialogDefaultIndex(0)
	endEvent
	event OnMenuAcceptST(int index)
		if isBikiniLicenseFeatureEnabled != index
			isBikiniLicenseFeatureEnabled = index
			SessionModified = true
		endIf
		SetMenuOptionValueST(GetBoolString(isBikiniLicenseFeatureEnabled, isBikiniLicenseFeatureEnabled))
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isBikiniLicenseFeatureEnabledHighlight")
	endEvent
endState

state BM_BikiniCostST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_BikiniCost[0].getValue())
		SetSliderDialogDefaultValue(1250.0)
		SetSliderDialogRange(0.0, 5000.0)
		SetSliderDialogInterval(25.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_BikiniCost[0].setValue(value)
		BM_BikiniCost[1].setValue(value)
		recalculateCosts(1)
        updateGlobals(1)
		recalculateCosts(2)
        updateGlobals(2)
		SetSliderOptionValueST(BM_BikiniCost[0].getValue(), "{0} gold")
	endEvent
	event OnDefaultST()
		BM_BikiniCost[0].setValue(1250.0)
		BM_BikiniCost[1].setValue(1250.0)
		recalculateCosts(1)
        updateGlobals(1)
		recalculateCosts(2)
        updateGlobals(2)
		SetSliderOptionValueST(BM_BikiniCost[0].getValue(), "{0} gold")
	endEvent
endState

state BM_BikiniDurationST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_BikiniDuration[0].getValue())
		SetSliderDialogDefaultValue(5.0)
		SetSliderDialogRange(1.0, 60.0)
		SetSliderDialogInterval(1.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_BikiniDuration[0].SetValue(value)
		BM_BikiniDuration[1].SetValue(value)
		SetSliderOptionValueST(BM_BikiniDuration[0].GetValue(), "{0} day(s)")
	endEvent
	event OnDefaultST()
		BM_BikiniDuration[0].SetValue(5.0)
		BM_BikiniDuration[1].SetValue(5.0)
		SetSliderOptionValueST(BM_BikiniDuration[0].GetValue(), "{0} day(s)")
	endEvent
endState

state isBikiniArmorFeatureEnabledST
	event OnSelectST()
		isBikiniArmorFeatureEnabled = !isBikiniArmorFeatureEnabled
		SessionModified = true
		SetToggleOptionValueST(isBikiniArmorFeatureEnabled)
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isBikiniArmorFeatureEnabledHighlight")
	endEvent
endState

state isBikiniClothingFeatureEnabledST
	event OnSelectST()
		isBikiniClothingFeatureEnabled = !isBikiniClothingFeatureEnabled
		SessionModified = true
		SetToggleOptionValueST(isBikiniClothingFeatureEnabled)
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isBikiniClothingFeatureEnabledHighlight")
	endEvent
endState

state isClothingLicenseFeatureEnabledST
	event OnSelectST()
		isClothingLicenseFeatureEnabled = (!isClothingLicenseFeatureEnabled) as int
		SessionModified = true
		SetTextOptionValueST(GetBoolString(isClothingLicenseFeatureEnabled))
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isClothingLicenseFeatureEnabledHighlight")
	endEvent
endState

state BM_ClothingCostST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_ClothingCost.getValue())
		SetSliderDialogDefaultValue(650.0)
		SetSliderDialogRange(0.0, 5000.0)
		SetSliderDialogInterval(25.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_ClothingCost.setValue(value)
		recalculateCosts(3)
        updateGlobals(3)
		SetSliderOptionValueST(BM_ClothingCost.getValue(), "{0} gold")
	endEvent
	event OnDefaultST()
		BM_ClothingCost.setValue(650.0)
		recalculateCosts(3)
        updateGlobals(3)
		SetSliderOptionValueST(BM_ClothingCost.getValue(), "{0} gold")
	endEvent
endState

state BM_ClothingDurationST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_ClothingDuration.getValue())
		SetSliderDialogDefaultValue(5.0)
		SetSliderDialogRange(1.0, 60.0)
		SetSliderDialogInterval(1.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_ClothingDuration.SetValue(value)
		SetSliderOptionValueST(BM_ClothingDuration.GetValue(), "{0} day(s)")
	endEvent
	event OnDefaultST()
		BM_ClothingDuration.SetValue(5.0)
		SetSliderOptionValueST(BM_ClothingDuration.GetValue(), "{0} day(s)")
	endEvent
endState

state isMagicLicenseFeatureEnabledST
	event OnSelectST()
		isMagicLicenseFeatureEnabled = (!isMagicLicenseFeatureEnabled) as int
		SessionModified = true
		SetTextOptionValueST(GetBoolString(isMagicLicenseFeatureEnabled))
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isMagicLicenseFeatureEnabledHighlight")
	endEvent
endState

state BM_MagicCostST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_MagicCost.getValue())
		SetSliderDialogDefaultValue(1500.0)
		SetSliderDialogRange(0.0, 5000.0)
		SetSliderDialogInterval(25.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_MagicCost.setValue(value)
		recalculateCosts(4)
        updateGlobals(4)
		SetSliderOptionValueST(BM_MagicCost.getValue(), "{0} gold")
	endEvent
	event OnDefaultST()
		BM_MagicCost.setValue(1500.0)
		recalculateCosts(4)
        updateGlobals(4)
		SetSliderOptionValueST(BM_MagicCost.getValue(), "{0} gold")
	endEvent
endState

state BM_MagicDurationST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_MagicDuration.getValue())
		SetSliderDialogDefaultValue(5.0)
		SetSliderDialogRange(1.0, 60.0)
		SetSliderDialogInterval(1.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_MagicDuration.SetValue(value)
		SetSliderOptionValueST(BM_MagicDuration.GetValue(), "{0} day(s)")
	endEvent
	event OnDefaultST()
		BM_MagicDuration.SetValue(5.0)
		SetSliderOptionValueST(BM_MagicDuration.GetValue(), "{0} day(s)")
	endEvent
endState

state isEnchantedJewelryFeatureEnabledST
	event OnSelectST()
		isEnchantedJewelryFeatureEnabled = !isEnchantedJewelryFeatureEnabled
		SessionModified = true
		SetToggleOptionValueST(isEnchantedJewelryFeatureEnabled)
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isEnchantedJewelryFeatureEnabledHighlight")
	endEvent
endState

state isEnchantedClothingFeatureEnabledST
	event OnSelectST()
		isEnchantedClothingFeatureEnabled = !isEnchantedClothingFeatureEnabled
		SessionModified = true
		SetToggleOptionValueST(isEnchantedClothingFeatureEnabled)
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isEnchantedClothingFeatureEnabledHighlight")
	endEvent
endState

state isEnchantedArmorFeatureEnabledST
	event OnSelectST()
		isEnchantedArmorFeatureEnabled = !isEnchantedArmorFeatureEnabled
		SessionModified = true
		SetToggleOptionValueST(isEnchantedArmorFeatureEnabled)
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isEnchantedArmorFeatureEnabledHighlight")
	endEvent
endState

state isEnchantedWeaponryFeatureEnabledST
	event OnSelectST()
		isEnchantedWeaponryFeatureEnabled = !isEnchantedWeaponryFeatureEnabled
		SessionModified = true
		SetToggleOptionValueST(isEnchantedWeaponryFeatureEnabled)
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isEnchantedWeaponryFeatureEnabledHighlight")
	endEvent
endState

state NullifyMagickaSourceST
	event OnMenuOpenST()
		SetMenuDialogOptions(NullifyMagickaSourceList)
		SetMenuDialogStartIndex(NullifyMagickaSource)
		SetMenuDialogDefaultIndex(0)
	endEvent
	event OnMenuAcceptST(int index)
		NullifyMagickaSource = index
		SetOptionFlagsST((!(NullifyMagickaSource as bool)) as int, true, "NullifyMagickaEnforceST")
		SetMenuOptionValueST(NullifyMagickaSourceList[NullifyMagickaSource])
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_NullifyMagickaSourceHighlight")
	endEvent
endState

state NullifyMagickaEnforceST
	event OnSelectST()
		NullifyMagickaEnforce = !NullifyMagickaEnforce
		SetToggleOptionValueST(NullifyMagickaEnforce)
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_NullifyMagickaEnforceHighlight")
	endEvent
endState

state isWeaponLicenseFeatureEnabledST
	event OnSelectST()
		isWeaponLicenseFeatureEnabled = (!isWeaponLicenseFeatureEnabled) as int
		SessionModified = true
		SetTextOptionValueST(GetBoolString(isWeaponLicenseFeatureEnabled))
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isWeaponLicenseFeatureEnabledHighlight")
	endEvent
endState

state BM_WeaponCostST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_WeaponCost.getValue())
		SetSliderDialogDefaultValue(1500.0)
		SetSliderDialogRange(0.0, 5000.0)
		SetSliderDialogInterval(25.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_WeaponCost.setValue(value)
		recalculateCosts(5)
        updateGlobals(5)
		SetSliderOptionValueST(BM_WeaponCost.getValue(), "{0} gold")
	endEvent
	event OnDefaultST()
		BM_WeaponCost.setValue(1500.0)
		recalculateCosts(5)
        updateGlobals(5)
		SetSliderOptionValueST(BM_WeaponCost.getValue(), "{0} gold")
	endEvent
endState

state BM_WeaponDurationST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_WeaponDuration.getValue())
		SetSliderDialogDefaultValue(5.0)
		SetSliderDialogRange(1.0, 60.0)
		SetSliderDialogInterval(1.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_WeaponDuration.SetValue(value)
		SetSliderOptionValueST(BM_WeaponDuration.GetValue(), "{0} day(s)")
	endEvent
	event OnDefaultST()
		BM_WeaponDuration.SetValue(5.0)
		SetSliderOptionValueST(BM_WeaponDuration.GetValue(), "{0} day(s)")
	endEvent
endState

state isWeaponAmmoFeatureEnabledST
	event OnSelectST()
		isWeaponAmmoFeatureEnabled = !isWeaponAmmoFeatureEnabled
		SessionModified = true
		SetToggleOptionValueST(isWeaponAmmoFeatureEnabled)
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isWeaponAmmoFeatureEnabledHighlight")
	endEvent
endState

state isCraftingLicenseFeatureEnabledST
	event OnSelectST()
		isCraftingLicenseFeatureEnabled = (!isCraftingLicenseFeatureEnabled) as int
		SessionModified = true
		SetTextOptionValueST(GetBoolString(isCraftingLicenseFeatureEnabled))
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isCraftingLicenseFeatureEnabledHighlight")
	endEvent
endState

state BM_CraftingCostST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_CraftingCost.getValue())
		SetSliderDialogDefaultValue(1000.0)
		SetSliderDialogRange(0.0, 5000.0)
		SetSliderDialogInterval(25.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_CraftingCost.setValue(value)
		recalculateCosts(6)
        updateGlobals(6)
		SetSliderOptionValueST(BM_CraftingCost.getValue(), "{0} gold")
	endEvent
	event OnDefaultST()
		BM_CraftingCost.setValue(1000.0)
		recalculateCosts(6)
        updateGlobals(6)
		SetSliderOptionValueST(BM_CraftingCost.getValue(), "{0} gold")
	endEvent
endState

state BM_CraftingDurationST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_CraftingDuration.getValue())
		SetSliderDialogDefaultValue(5.0)
		SetSliderDialogRange(1.0, 60.0)
		SetSliderDialogInterval(1.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_CraftingDuration.SetValue(value)
		SetSliderOptionValueST(BM_CraftingDuration.GetValue(), "{0} day(s)")
	endEvent
	event OnDefaultST()
		BM_CraftingDuration.SetValue(5.0)
		SetSliderOptionValueST(BM_CraftingDuration.GetValue(), "{0} day(s)")
	endEvent
endState

state isTradingLicenseFeatureEnabledST
	event OnSelectST()
		isTradingLicenseFeatureEnabled = (!isTradingLicenseFeatureEnabled) as int
		SessionModified = true
		SetTextOptionValueST(GetBoolString(isTradingLicenseFeatureEnabled))
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isTradingLicenseFeatureEnabledHighlight")
	endEvent
endState

state BM_TradingCostST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_TradingCost.getValue())
		SetSliderDialogDefaultValue(1000.0)
		SetSliderDialogRange(0.0, 5000.0)
		SetSliderDialogInterval(25.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_TradingCost.setValue(value)
		recalculateCosts(11)
        updateGlobals(11)
		SetSliderOptionValueST(BM_TradingCost.getValue(), "{0} gold")
	endEvent
	event OnDefaultST()
		BM_TradingCost.setValue(1000.0)
		recalculateCosts(11)
        updateGlobals(11)
		SetSliderOptionValueST(BM_TradingCost.getValue(), "{0} gold")
	endEvent
endState

state BM_TradingDurationST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_TradingDuration.getValue())
		SetSliderDialogDefaultValue(5.0)
		SetSliderDialogRange(1.0, 60.0)
		SetSliderDialogInterval(1.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_TradingDuration.SetValue(value)
		SetSliderOptionValueST(BM_TradingDuration.GetValue(), "{0} day(s)")
	endEvent
	event OnDefaultST()
		BM_TradingDuration.SetValue(5.0)
		SetSliderOptionValueST(BM_TradingDuration.GetValue(), "{0} day(s)")
	endEvent
endState

state isCurfewExemptionFeatureEnabledST
	event OnSelectST()
		isCurfewExemptionFeatureEnabled = (!isCurfewExemptionFeatureEnabled) as int
		SessionModified = true
		SetTextOptionValueST(GetBoolString(isCurfewExemptionFeatureEnabled))
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isCurfewExemptionFeatureEnabledHighlight")
	endEvent
endState

state BM_CurfewCostST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_CurfewCost.getValue())
		SetSliderDialogDefaultValue(1000.0)
		SetSliderDialogRange(0.0, 5000.0)
		SetSliderDialogInterval(25.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_CurfewCost.setValue(value)
		recalculateCosts(10)
        updateGlobals(10)
		SetSliderOptionValueST(BM_CurfewCost.getValue(), "{0} gold")
	endEvent
	event OnDefaultST()
		BM_CurfewCost.setValue(1000.0)
		recalculateCosts(10)
        updateGlobals(10)
		SetSliderOptionValueST(BM_CurfewCost.getValue(), "{0} gold")
	endEvent
endState

state BM_CurfewDurationST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_CurfewDuration.getValue())
		SetSliderDialogDefaultValue(5.0)
		SetSliderDialogRange(1.0, 60.0)
		SetSliderDialogInterval(1.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_CurfewDuration.SetValue(value)
		SetSliderOptionValueST(BM_CurfewDuration.GetValue(), "{0} day(s)")
	endEvent
	event OnDefaultST()
		BM_CurfewDuration.SetValue(5.0)
		SetSliderOptionValueST(BM_CurfewDuration.GetValue(), "{0} day(s)")
	endEvent
endState

state BM_CurfewStartST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_CurfewStart.getValue())
		SetSliderDialogDefaultValue(20.0)
		SetSliderDialogRange(12.0, 23.0)
		SetSliderDialogInterval(1.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_CurfewStart.SetValue(value)
		SetSliderOptionValueST(BM_CurfewStart.GetValue(), "{0}:00")
	endEvent
	event OnDefaultST()
		BM_CurfewStart.SetValue(20.0)
		SetSliderOptionValueST(BM_CurfewStart.GetValue(), "{0}:00")
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_BM_CurfewStartHighlight")
	endEvent
endState

state BM_CurfewEndST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_CurfewEnd.getValue())
		SetSliderDialogDefaultValue(6.0)
		SetSliderDialogRange(0.0, 12.0)
		SetSliderDialogInterval(1.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_CurfewEnd.SetValue(value)
		SetSliderOptionValueST(BM_CurfewEnd.GetValue(), "{0}:00")
	endEvent
	event OnDefaultST()
		BM_CurfewEnd.SetValue(6.0)
		SetSliderOptionValueST(BM_CurfewEnd.GetValue(), "{0}:00")
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_BM_CurfewEndHighlight")
	endEvent
endState

state isWhoreLicenseFeatureEnabledST
	event OnSelectST()
		isWhoreLicenseFeatureEnabled = (!isWhoreLicenseFeatureEnabled) as int
		SessionModified = true
		SetTextOptionValueST(GetBoolString(isWhoreLicenseFeatureEnabled))
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isWhoreLicenseFeatureEnabledHighlight")
	endEvent
endState

state BM_WhoreCostST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_WhoreCost.getValue())
		SetSliderDialogDefaultValue(500.0)
		SetSliderDialogRange(0.0, 5000.0)
		SetSliderDialogInterval(25.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_WhoreCost.setValue(value)
		recalculateCosts(12)
        updateGlobals(12)
		SetSliderOptionValueST(BM_WhoreCost.getValue(), "{0} gold")
	endEvent
	event OnDefaultST()
		BM_WhoreCost.setValue(500.0)
		recalculateCosts(12)
        updateGlobals(12)
		SetSliderOptionValueST(BM_WhoreCost.getValue(), "{0} gold")
	endEvent
endState

state BM_WhoreDurationST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_WhoreDuration.getValue())
		SetSliderDialogDefaultValue(5.0)
		SetSliderDialogRange(1.0, 60.0)
		SetSliderDialogInterval(1.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_WhoreDuration.SetValue(value)
		SetSliderOptionValueST(BM_WhoreDuration.GetValue(), "{0} day(s)")
	endEvent
	event OnDefaultST()
		BM_WhoreDuration.SetValue(5.0)
		SetSliderOptionValueST(BM_WhoreDuration.GetValue(), "{0} day(s)")
	endEvent
endState

state isTravelPermitFeatureEnabledST
	event OnSelectST()
		isTravelPermitFeatureEnabled = (!isTravelPermitFeatureEnabled) as int
		if !isTravelPermitFeatureEnabled
			bmlUtility.savedLoc = None
			bmlUtility.savedSpace = None
			licenses.isTravelViolation = 0
		endIf
		SessionModified = true
		SetTextOptionValueST(GetBoolString(isTravelPermitFeatureEnabled))
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isTravelPermitFeatureEnabledHighlight")
	endEvent
endState

state BM_TravelCostST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_TravelCost.getValue())
		SetSliderDialogDefaultValue(100.0)
		SetSliderDialogRange(0.0, 5000.0)
		SetSliderDialogInterval(25.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_TravelCost.setValue(value)
		recalculateCosts(7)
        updateGlobals(7)
		SetSliderOptionValueST(BM_TravelCost.getValue(), "{0} gold")
	endEvent
	event OnDefaultST()
		BM_TravelCost.setValue(100.0)
		recalculateCosts(7)
        updateGlobals(7)
		SetSliderOptionValueST(BM_TravelCost.getValue(), "{0} gold")
	endEvent
endState

state BM_TravelDurationST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_TravelDuration.getValue())
		SetSliderDialogDefaultValue(5.0)
		SetSliderDialogRange(1.0, 60.0)
		SetSliderDialogInterval(1.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_TravelDuration.SetValue(value)
		SetSliderOptionValueST(BM_TravelDuration.GetValue(), "{0} day(s)")
	endEvent
	event OnDefaultST()
		BM_TravelDuration.SetValue(5.0)
		SetSliderOptionValueST(BM_TravelDuration.GetValue(), "{0} day(s)")
	endEvent
endState

state BM_FollowerMaleST
	event OnSelectST()
		bool value = !(BM_FollowerMale.GetValue() as bool)
		BM_FollowerMale.SetValue(value as float)
		SetToggleOptionValueST(value)
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_BM_FollowerMaleHighlight")
	endEvent
endState

state BM_FollowerFemaleST
	event OnSelectST()
		bool value = !(BM_FollowerFemale.GetValue() as bool)
		BM_FollowerFemale.SetValue(value as float)
		SetToggleOptionValueST(value)
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_BM_FollowerFemaleHighlight")
	endEvent
endState

state isCollarExemptionFeatureEnabledST
	event OnSelectST()
		isCollarExemptionFeatureEnabled = (!isCollarExemptionFeatureEnabled) as int
		SessionModified = true
		SetTextOptionValueST(GetBoolString(isCollarExemptionFeatureEnabled))
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isCollarExemptionFeatureEnabledHighlight")
	endEvent
endState

state BM_CollarCostST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_CollarCost.getValue())
		SetSliderDialogDefaultValue(3500.0)
		SetSliderDialogRange(0.0, 5000.0)
		SetSliderDialogInterval(25.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_CollarCost.setValue(value)
		recalculateCosts(8)
        updateGlobals(8)
		SetSliderOptionValueST(BM_CollarCost.getValue(), "{0} gold")
	endEvent
	event OnDefaultST()
		BM_CollarCost.setValue(3500.0)
		recalculateCosts(8)
        updateGlobals(8)
		SetSliderOptionValueST(BM_CollarCost.getValue(), "{0} gold")
	endEvent
endState

state BM_CollarDurationST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_CollarDuration.getValue())
		SetSliderDialogDefaultValue(5.0)
		SetSliderDialogRange(1.0, 60.0)
		SetSliderDialogInterval(1.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_CollarDuration.SetValue(value)
		SetSliderOptionValueST(BM_CollarDuration.GetValue(), "{0} day(s)")
	endEvent
	event OnDefaultST()
		BM_CollarDuration.SetValue(5.0)
		SetSliderOptionValueST(BM_CollarDuration.GetValue(), "{0} day(s)")
	endEvent
endState

state isInsuranceFeatureEnabledST
	event OnSelectST()
		isInsuranceFeatureEnabled = (!isInsuranceFeatureEnabled) as int
		SessionModified = true
		SetTextOptionValueST(GetBoolString(isInsuranceFeatureEnabled))
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_isInsuranceFeatureEnabledHighlight")
	endEvent
endState

state BM_InsuranceCostBaseST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_InsuranceCostBase)
		SetSliderDialogDefaultValue(3500.0)
		SetSliderDialogRange(0.0, 10000.0)
		SetSliderDialogInterval(25.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_InsuranceCostBase = value
		BM_InsuranceCost.setValue(BM_InsuranceCostBase * licenses.insuranceMisbehaviourMultiplier * licenses.insurancePopularityMultiplier)
        updateGlobals(9)
		SetSliderOptionValueST(BM_InsuranceCostBase, "{0} gold")
	endEvent
	event OnDefaultST()
		BM_InsuranceCostBase = 3500.0
		BM_InsuranceCost.setValue(BM_InsuranceCostBase)
		SetSliderOptionValueST(BM_InsuranceCostBase, "{0} gold")
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_BM_InsuranceCostBaseHighlight")
	endEvent
endState

state BM_InsuranceDurationST
	event OnSliderOpenST()
		SetSliderDialogStartValue(BM_InsuranceDuration.getValue())
		SetSliderDialogDefaultValue(5.0)
		SetSliderDialogRange(1.0, 60.0)
		SetSliderDialogInterval(1.0)
	endEvent
	event OnSliderAcceptST(float value)
		BM_InsuranceDuration.SetValue(value)
		SetSliderOptionValueST(BM_InsuranceDuration.GetValue(), "{0} day(s)")
	endEvent
	event OnDefaultST()
		BM_InsuranceDuration.SetValue(5.0)
		SetSliderOptionValueST(BM_InsuranceDuration.GetValue(), "{0} day(s)")
	endEvent
endState

state insuranceMisbehaviourMonitorST
	event OnHighlightST()
		SetInfoText("$LPO_insuranceMisbehaviourMonitorHighlight")
	endEvent
endState

state insurancePopularityMonitorST
	event OnHighlightST()
		SetInfoText("$LPO_insurancePopularityMonitorHighlight")
	endEvent
endState

state invertPopularityMultiplierST
	event OnSelectST()
		invertPopularityMultiplier = !invertPopularityMultiplier
		bmlUtility.refreshPopularityModifier()
		SetToggleOptionValueST(invertPopularityMultiplier)
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_invertPopularityMultiplierHighlight")
	endEvent
endState

state thaneImmunityInsuranceST
	event OnSelectST()
		thaneImmunityInsurance = !thaneImmunityInsurance
		SessionModified = true
		SetToggleOptionValueST(thaneImmunityInsurance)
	endEvent
	event OnHighlightST()
		SetInfoText("$LPO_thaneImmunityInsuranceHighlight")
	endEvent
endState

; ----------------------------------------

Function BuildPage()
	SetCursorFillMode(LEFT_TO_RIGHT)
	SetTitleText("$LPO_Monitor")
	AddHeaderOption("$LPO_LicenseStatuses")
	AddTextOption("$LPO_Territory", GetCurrentTerritoryString())
	Int iSplashFlag
	int i = 0
	bool[] LicenseFeatureArr = GetLicenseFeatureArr(self)
	bool[] hasLicenseArr = GetHasLicenseArr(licenses)
	float[] ExpirationTimeArr = GetExpirationTimeArr(licenses)
	float[] CooldownTimeArr = GetCooldownTimeArr(licenses)
	while i < bmlUtility.LicenseMID.Length
		iSplashFlag += AddFeatureState(bmlUtility.LicenseMID[i], i, LicenseFeatureArr[i], hasLicenseArr[i], ExpirationTimeArr[i], CooldownTimeArr[i])
		i += 1
	endWhile

	if iSplashFlag == 0
		AddTextOption("$LPO_Splash_Empty", "", OPTION_FLAG_DISABLED)
	endIf
EndFunction

Function StartupLicenses()
	Licenses_State.SetValue(-1.0)
	bmlUtility.reset()
	bmlUtility.stop()
	while !bmlUtility.IsStopped()
		Utility.Wait(0.1)
	endWhile
	if bmlUtility.start()
		bmlUtility.Startup(GetIntValue(config, "!!doautoload") == 1)
	endIf
EndFunction

Function ShutdownLicenses()
	Licenses_State.SetValue(-1.0)
	; Remove currently held license book items
	Actor ActorRef = licenses.PlayerActorRef

	int i = bmlUtility.LicenseSID.Length
	while i
		i -= 1
		ActorRef.removeItem(bmlUtility.BM_LicenseBooks.GetAt(i), ActorRef.getItemCount(bmlUtility.BM_LicenseBooks.GetAt(i)))
		StorageUtil.UnsetIntValue(None, "LPO_" + bmlUtility.LicenseSID[i])
	endWhile
	; Remove Nullify Magicka
	licenses.RemoveNullifyMagicka(true)
	; shutdown
	bmlUtility.Shutdown()
EndFunction

Function VersionUpdate()
	if CheckVersionConflict()
		if ConfigWarn && MessageConfigWarn.Show() == 0
			bmlUtility.ResetMCM()
			return
		else
			bmlUtility.LogNotification("Detected potential config version conflict.", true)
		endIf
	endIf
	OnConfigInit()
	bmlUtility.LogNotification("Updated internal configuration for " + GetModVersion(), true)
EndFunction

Function recalculateCosts(int i = -1)
	if i == -1
		i = bmlUtility.LicenseCostsLT.Length
		while i
			i -= 1
			bmlUtility.LicenseCostsLT[i].SetValue((bmlUtility.LicenseCosts[i].GetValue() * LifetimeMultiplier) as int)
		endWhile
	else
		bmlUtility.LicenseCostsLT[i].SetValue((bmlUtility.LicenseCosts[i].GetValue() * LifetimeMultiplier) as int)
	endIf
EndFunction

Function updateGlobals(int i = -1)
	if i == -1
		i = bmlUtility.LicenseCosts.Length
		while i
			i -= 1
			licenses.UpdateCurrentInstanceGlobal(bmlUtility.LicenseCosts[i])
			licenses.UpdateCurrentInstanceGlobal(bmlUtility.LicenseCostsLT[i])
		endWhile
	else
		licenses.UpdateCurrentInstanceGlobal(bmlUtility.LicenseCosts[i])
		licenses.UpdateCurrentInstanceGlobal(bmlUtility.LicenseCostsLT[i])
	endIf
EndFunction

Bool Function exportConfig()
	; Check config state
	if JsonExists(config)
		if IsPendingSave(config)
			if !ShowMessage("$LPO_ExportConfigMessage1")
				return false
			endIf
		else
			if !ShowMessage("$LPO_ExportConfigMessage2")
				return false
			endIf
		endIf
	endIf
			
	; Set safety values
	SetStringValue(config, "Mod Name", GetModName())
	SetStringValue(config, "Mod Version", GetModVersion())
	SetIntValue(config, "Mod Config Version", GetVersion())

	; General - Basic Settings
	SetIntValue(config, "isKinkyDialogueFeatureEnabled", isKinkyDialogueFeatureEnabled as int)
	SetIntValue(config, "isCheckIntervalFeatureEnabled", isCheckIntervalFeatureEnabled as int)
	SetFloatValue(config, "checkInterval", checkInterval)
	SetIntValue(config, "isCheckLOSFeatureEnabled", isCheckLOSFeatureEnabled as int)
	SetFloatValue(config, "BM_WICommentChance", BM_WICommentChance.GetValue())

	; General - Additional Settings
	SetIntValue(config, "licenseSellerFaction", licenseSellerFaction)
	SetFloatValue(config, "LicenseEnforcerCount", LicenseEnforcerCount)
	SetIntValue(config, "LicenseLimit", LicenseLimit)
	SetFloatValue(config, "LicenseCooldown", LicenseCooldown)
	SetIntValue(config, "LicenseRenewal", LicenseRenewal as int)
	SetIntValue(config, "isWaterDamageEnabled", isWaterDamageEnabled as int)
	SetIntValue(config, "thaneImmunityUniversal", thaneImmunityUniversal as int)
	SetIntValue(config, "ValidateEquipmentTrade", ValidateEquipmentTrade as int)
	SetFloatValue(config, "LifetimeMultiplier", LifetimeMultiplier)

	; General - Filters
	SetIntValue(config, "isLimitToCityEnabled", isLimitToCityEnabled as int)
	SetIntValue(config, "isLimitToTownEnabled", isLimitToTownEnabled as int)
	SetIntValue(config, "isLimitToCitySpaceEnabled", isLimitToCitySpaceEnabled as int)
	SetFloatValue(config, "BM_isMaleGuardEnabled", BM_isMaleGuardEnabled.GetValue())
	SetFloatValue(config, "BM_isFemaleGuardEnabled", BM_isFemaleGuardEnabled.GetValue())

	; General - Punishments
	SetIntValue(config, "FineBase", FineBase)
	SetFloatValue(config, "FinePercentage", FinePercentage)
	SetIntValue(config, "fineAddsToBounty", fineAddsToBounty as int)
	SetIntValue(config, "isConfiscateFeatureEnabled", isConfiscateFeatureEnabled as int)
	SetIntValue(config, "isConfiscateInventoryFeatureEnabled", isConfiscateInventoryFeatureEnabled as int)

	; Primary Licenses
	SetIntValue(config, "isArmorLicenseFeatureEnabled", isArmorLicenseFeatureEnabled)
	SetFloatValue(config, "BM_ArmorCost", BM_ArmorCost.getValue())
	SetFloatValue(config, "BM_ArmorDuration", BM_ArmorDuration.getValue())
	SetIntValue(config, "ALClothingImmunity", ALClothingImmunity as int)
	SetIntValue(config, "isBikiniLicenseFeatureEnabled", isBikiniLicenseFeatureEnabled)
	SetFloatValue(config, "BM_BikiniCost", BM_BikiniCost[0].getValue())
	SetFloatValue(config, "BM_BikiniDuration", BM_BikiniDuration[0].getValue())
	SetIntValue(config, "isBikiniArmorFeatureEnabled", isBikiniArmorFeatureEnabled as int)
	SetIntValue(config, "isBikiniClothingFeatureEnabled", isBikiniClothingFeatureEnabled as int)
	SetIntValue(config, "isClothingLicenseFeatureEnabled", isClothingLicenseFeatureEnabled)
	SetFloatValue(config, "BM_ClothingCost", BM_ClothingCost.getValue())
	SetFloatValue(config, "BM_ClothingDuration", BM_ClothingDuration.getValue())
	SetIntValue(config, "isMagicLicenseFeatureEnabled", isMagicLicenseFeatureEnabled)
	SetFloatValue(config, "BM_MagicCost", BM_MagicCost.getValue())
	SetFloatValue(config, "BM_MagicDuration", BM_MagicDuration.getValue())
	SetIntValue(config, "isEnchantedArmorFeatureEnabled", isEnchantedArmorFeatureEnabled as int)
	SetIntValue(config, "isEnchantedClothingFeatureEnabled", isEnchantedClothingFeatureEnabled as int)
	SetIntValue(config, "isEnchantedJewelryFeatureEnabled", isEnchantedJewelryFeatureEnabled as int)
	SetIntValue(config, "isEnchantedWeaponryFeatureEnabled", isEnchantedWeaponryFeatureEnabled as int)
	SetIntValue(config, "NullifyMagickaSource", NullifyMagickaSource)
	SetIntValue(config, "NullifyMagickaEnforce", NullifyMagickaEnforce as int)
	SetIntValue(config, "isWeaponLicenseFeatureEnabled", isWeaponLicenseFeatureEnabled)
	SetFloatValue(config, "BM_WeaponCost", BM_WeaponCost.getValue())
	SetFloatValue(config, "BM_WeaponDuration", BM_WeaponDuration.getValue())
	SetIntValue(config, "isWeaponAmmoFeatureEnabled", isWeaponAmmoFeatureEnabled as int)

	; Secondary Licenses
	SetIntValue(config, "isCraftingLicenseFeatureEnabled", isCraftingLicenseFeatureEnabled)
	SetFloatValue(config, "BM_CraftingCost", BM_CraftingCost.getValue())
	SetFloatValue(config, "BM_CraftingDuration", BM_CraftingDuration.getValue())
	SetIntValue(config, "isTradingLicenseFeatureEnabled", isTradingLicenseFeatureEnabled)
	SetFloatValue(config, "BM_TradingCost", BM_TradingCost.getValue())
	SetFloatValue(config, "BM_TradingDuration", BM_TradingDuration.getValue())
	SetIntValue(config, "isCurfewExemptionFeatureEnabled", isCurfewExemptionFeatureEnabled)
	SetFloatValue(config, "BM_CurfewCost", BM_CurfewCost.getValue())
	SetFloatValue(config, "BM_CurfewDuration", BM_CurfewDuration.getValue())
	SetFloatValue(config, "BM_CurfewStart", BM_CurfewStart.getValue())
	SetFloatValue(config, "BM_CurfewEnd", BM_CurfewEnd.getValue())
	SetIntValue(config, "isTravelPermitFeatureEnabled", isTravelPermitFeatureEnabled)
	SetFloatValue(config, "BM_TravelCost", BM_TravelCost.getValue())
	SetFloatValue(config, "BM_TravelDuration", BM_TravelDuration.getValue())
	SetFloatValue(config, "BM_FollowerMale", BM_FollowerMale.GetValue())
	SetFloatValue(config, "BM_FollowerFemale", BM_FollowerFemale.GetValue())
	SetIntValue(config, "isInsuranceFeatureEnabled", isInsuranceFeatureEnabled)
	SetFloatValue(config, "BM_InsuranceCostBase", BM_InsuranceCostBase)
	SetFloatValue(config, "BM_InsuranceDuration", BM_InsuranceDuration.getValue())
	SetIntValue(config, "invertPopularityMultiplier", invertPopularityMultiplier as int)
	SetIntValue(config, "thaneImmunityInsurance", thaneImmunityInsurance as int)

	; Tertiary Licenses
	SetIntValue(config, "isWhoreLicenseFeatureEnabled", isWhoreLicenseFeatureEnabled)
	SetFloatValue(config, "BM_WhoreCost", BM_WhoreCost.getValue())
	SetFloatValue(config, "BM_WhoreDuration", BM_WhoreDuration.getValue())
	SetIntValue(config, "isCollarExemptionFeatureEnabled", isCollarExemptionFeatureEnabled)
	SetFloatValue(config, "BM_CollarCost", BM_CollarCost.getValue())
	SetFloatValue(config, "BM_CollarDuration", BM_CollarDuration.getValue())

	; Enforcement Basis
	IntListCopy(config, "TerritorialBasis", TerritorialBasis)

	; Slot Filtering
	IntListCopy(config, "ArmorSlotArray", ArmorSlotArray)

	; Integrations - Devious Devices
	SetIntValue(config, "equipDDOnViolation", equipDDOnViolation as int)
	SetIntValue(config, "ddEquipChance", ddEquipChance)
	SetIntValue(config, "ddFilter", ddFilter)

	; Integrations - SlaveTats
	SetIntValue(config, "ShowCurseTattoos", ShowCurseTattoos as int)
	SetIntValue(config, "Curse_Color", Curse_Color)
	SetIntValue(config, "Curse_Glow", Curse_Glow)
	SetFloatValue(config, "Curse_Alpha", Curse_Alpha)
	SetIntValue(config, "Curse_Neck", Curse_Neck as int)
	SetIntValue(config, "Curse_Torso", Curse_Torso as int)
	SetIntValue(config, "Curse_Arms", Curse_Arms as int)
	SetIntValue(config, "Curse_Legs", Curse_Legs as int)
	SetIntValue(config, "Curse_ReduceSlotUsage", Curse_ReduceSlotUsage as int)

	; Auxiliary - Hotkeys
	SetIntValue(config, "LicenseStatusKey", LicenseStatusKey)

	; Auxiliary - Advanced Settings
	SetIntValue(config, "GameMessage", GameMessage as int)
	SetIntValue(config, "LogNotification", LogNotification as int)
	SetIntValue(config, "LogTrace", LogTrace as int)
	SetIntValue(config, "ConfigWarn", ConfigWarn as int)
	SetIntValue(config, "allowJailQuestNodes", allowJailQuestNodes as int)
	SetFloatValue(config, "standardEventDelay", standardEventDelay)

	; External
	CreateOverrides()

	Save(config)
	Unload(config)
	ShowMessage("$LPO_ExportConfigMessage3", false)
	return true
EndFunction

Bool Function importConfig(Bool abSilent = false)
	; Check config health
	bool IgnoredWarning = false
	if !abSilent
		if !(Load(config) && IsGood(config) && GetStringValue(config, "Mod Name") == GetModName() )
			ShowMessage("$LPO_ImportConfigMessageError1", false)
			return false
		endIf
		if GetVersion() != GetIntValue(config, "Mod Config Version") && GetModVersion() == GetStringValue(config, "Mod Version")
			ShowMessage("$LPO_ImportConfigMessageError2_{" + GetModVersion() + "_" + GetVersion() + "}_{" + GetStringValue(config, "Mod Version") + "_" + GetIntValue(config, "Mod Config Version") + "}", false)
			return false
		endIf
		if GetModVersion() != GetStringValue(config, "Mod Version")
			if ShowMessage("$LPO_ImportConfigMessage1")
				ShowMessage("$LPO_ImportConfigMessageError3_{" + GetModVersion() + "}_{" + GetStringValue(config, "Mod Version") + "}", false)
				return false
			endIf
			IgnoredWarning = true
		endIf
		if GetVersion() > GetIntValue(config, "Mod Config Version")
			if ShowMessage("$LPO_ImportConfigMessage2")
				ShowMessage("$LPO_ImportConfigMessageError4_{" + GetVersion() + "}_{" + GetIntValue(config, "Mod Config Version") + "}", false)
				return false
			endIf
			IgnoredWarning = true
		elseIf GetVersion() < GetIntValue(config, "Mod Config Version")
			if ShowMessage("$LPO_ImportConfigMessage3")
				ShowMessage("$LPO_ImportConfigMessageError5_{" + GetVersion() + "}_{" + GetIntValue(config, "Mod Config Version") + "}", false)
				return false
			endIf
			IgnoredWarning = true
		endIf
	endIf

	; General - Basic Settings
	isKinkyDialogueFeatureEnabled = GetIntValue(config, "isKinkyDialogueFeatureEnabled", isKinkyDialogueFeatureEnabled as int) as Bool
	isCheckIntervalFeatureEnabled = GetIntValue(config, "isCheckIntervalFeatureEnabled", isCheckIntervalFeatureEnabled as int) as Bool
	checkInterval = GetFloatValue(config, "checkInterval", checkInterval)
	isCheckLOSFeatureEnabled = GetIntValue(config, "isCheckLOSFeatureEnabled", isCheckLOSFeatureEnabled as int) as Bool
	BM_WICommentChance.SetValue(GetFloatValue(config, "BM_WICommentChance", BM_WICommentChance.GetValue()))

	; General - Additional Settings
	licenseSellerFaction = GetIntValue(config, "licenseSellerFaction", licenseSellerFaction)
	LicenseEnforcerCount = GetFloatValue(config, "LicenseEnforcerCount", LicenseEnforcerCount)
	LicenseLimit = GetIntValue(config, "LicenseLimit", LicenseLimit)
	LicenseCooldown = GetFloatValue(config, "LicenseCooldown", LicenseCooldown)
	LicenseRenewal = GetIntValue(config, "LicenseRenewal", LicenseRenewal as int) as Bool
	isWaterDamageEnabled = GetIntValue(config, "isWaterDamageEnabled", isWaterDamageEnabled as int) as Bool
	thaneImmunityUniversal = GetIntValue(config, "thaneImmunityUniversal", thaneImmunityUniversal as int) as Bool
	ValidateEquipmentTrade = GetIntValue(config, "ValidateEquipmentTrade", ValidateEquipmentTrade as int) as Bool
	LifetimeMultiplier = GetFloatValue(config, "LifetimeMultiplier", LifetimeMultiplier)

	; General - Filters
	isLimitToCityEnabled = GetIntValue(config, "isLimitToCityEnabled", isLimitToCityEnabled as int) as Bool
	isLimitToTownEnabled = GetIntValue(config, "isLimitToTownEnabled", isLimitToTownEnabled as int) as Bool
	isLimitToCitySpaceEnabled = GetIntValue(config, "isLimitToCitySpaceEnabled", isLimitToCitySpaceEnabled as int) as Bool
	BM_isMaleGuardEnabled.SetValue(GetFloatValue(config, "BM_isMaleGuardEnabled", BM_isMaleGuardEnabled.GetValue()))
	BM_isFemaleGuardEnabled.SetValue(GetFloatValue(config, "BM_isFemaleGuardEnabled", BM_isFemaleGuardEnabled.GetValue()))

	; General - Punishments
	FineBase = GetIntValue(config, "FineBase", FineBase)
	FinePercentage = GetFloatValue(config, "FinePercentage", FinePercentage)
	fineAddsToBounty = GetIntValue(config, "fineAddsToBounty", fineAddsToBounty as int) as Bool
	isConfiscateFeatureEnabled = GetIntValue(config, "isConfiscateFeatureEnabled", isConfiscateFeatureEnabled as int) as Bool
	isConfiscateInventoryFeatureEnabled = GetIntValue(config, "isConfiscateInventoryFeatureEnabled", isConfiscateInventoryFeatureEnabled as int) as Bool

	; Primary Licenses
	isArmorLicenseFeatureEnabled = GetIntValue(config, "isArmorLicenseFeatureEnabled", isArmorLicenseFeatureEnabled)
	BM_ArmorCost.SetValue(GetFloatValue(config, "BM_ArmorCost", BM_ArmorCost.getValue()))
	BM_ArmorDuration.SetValue(GetFloatValue(config, "BM_ArmorDuration", BM_ArmorDuration.getValue()))
	ALClothingImmunity = GetIntValue(config, "ALClothingImmunity", ALClothingImmunity as int) as Bool
	isBikiniLicenseFeatureEnabled = GetIntValue(config, "isBikiniLicenseFeatureEnabled", isBikiniLicenseFeatureEnabled)
	BM_BikiniCost[0].SetValue(GetFloatValue(config, "BM_BikiniCost", BM_BikiniCost[0].getValue()))
	BM_BikiniCost[1].SetValue(BM_BikiniCost[0].getValue())
	BM_BikiniDuration[0].SetValue(GetFloatValue(config, "BM_BikiniDuration", BM_BikiniDuration[0].getValue()))
	BM_BikiniDuration[1].SetValue(BM_BikiniDuration[0].getValue())
	isBikiniArmorFeatureEnabled = GetFloatValue(config, "isBikiniArmorFeatureEnabled", isBikiniArmorFeatureEnabled as int) as Bool
	isBikiniClothingFeatureEnabled = GetIntValue(config, "isBikiniClothingFeatureEnabled", isBikiniClothingFeatureEnabled as int) as Bool
	isClothingLicenseFeatureEnabled = GetIntValue(config, "isClothingLicenseFeatureEnabled", isClothingLicenseFeatureEnabled)
	BM_ClothingCost.SetValue(GetFloatValue(config, "BM_ClothingCost", BM_ClothingCost.getValue()))
	BM_ClothingDuration.SetValue(GetFloatValue(config, "BM_ClothingDuration", BM_ClothingDuration.getValue()))
	isMagicLicenseFeatureEnabled = GetIntValue(config, "isMagicLicenseFeatureEnabled", isMagicLicenseFeatureEnabled)
	BM_MagicCost.SetValue(GetFloatValue(config, "BM_MagicCost", BM_MagicCost.getValue()))
	BM_MagicDuration.SetValue(GetFloatValue(config, "BM_MagicDuration", BM_MagicDuration.getValue()))
	isEnchantedArmorFeatureEnabled = GetIntValue(config, "isEnchantedArmorFeatureEnabled", isEnchantedArmorFeatureEnabled as int) as Bool
	isEnchantedClothingFeatureEnabled = GetIntValue(config, "isEnchantedClothingFeatureEnabled", isEnchantedClothingFeatureEnabled as int) as Bool
	isEnchantedJewelryFeatureEnabled = GetIntValue(config, "isEnchantedJewelryFeatureEnabled", isEnchantedJewelryFeatureEnabled as int) as Bool
	isEnchantedWeaponryFeatureEnabled = GetIntValue(config, "isEnchantedWeaponryFeatureEnabled", isEnchantedWeaponryFeatureEnabled as int) as Bool
	NullifyMagickaSource = GetIntValue(config, "NullifyMagickaSource", NullifyMagickaSource)
	NullifyMagickaEnforce = GetIntValue(config, "NullifyMagickaEnforce", NullifyMagickaEnforce as int)
	isWeaponLicenseFeatureEnabled = GetIntValue(config, "isWeaponLicenseFeatureEnabled", isWeaponLicenseFeatureEnabled)
	BM_WeaponCost.SetValue(GetFloatValue(config, "BM_WeaponCost", BM_WeaponCost.getValue()))
	BM_WeaponDuration.SetValue(GetFloatValue(config, "BM_WeaponDuration", BM_WeaponDuration.getValue()))
	isWeaponAmmoFeatureEnabled = SetIntValue(config, "isWeaponAmmoFeatureEnabled", isWeaponAmmoFeatureEnabled as int) as Bool

	; Secondary Licenses
	isCraftingLicenseFeatureEnabled = GetIntValue(config, "isCraftingLicenseFeatureEnabled", isCraftingLicenseFeatureEnabled)
	BM_CraftingCost.SetValue(GetFloatValue(config, "BM_CraftingCost", BM_CraftingCost.getValue()))
	BM_CraftingDuration.SetValue(GetFloatValue(config, "BM_CraftingDuration", BM_CraftingDuration.getValue()))
	isTradingLicenseFeatureEnabled = GetIntValue(config, "isTradingLicenseFeatureEnabled", isTradingLicenseFeatureEnabled)
	BM_TradingCost.SetValue(GetFloatValue(config, "BM_TradingCost", BM_TradingCost.getValue()))
	BM_TradingDuration.SetValue(GetFloatValue(config, "BM_TradingDuration", BM_TradingDuration.getValue()))
	isCurfewExemptionFeatureEnabled = GetIntValue(config, "isCurfewExemptionFeatureEnabled", isCurfewExemptionFeatureEnabled)
	BM_CurfewCost.SetValue(GetFloatValue(config, "BM_CurfewCost", BM_CurfewCost.getValue()))
	BM_CurfewDuration.SetValue(GetFloatValue(config, "BM_CurfewDuration", BM_CurfewDuration.getValue()))
	BM_CurfewStart.SetValue(GetFloatValue(config, "BM_CurfewStart", BM_CurfewStart.getValue()))
	BM_CurfewEnd.SetValue(GetFloatValue(config, "BM_CurfewEnd", BM_CurfewEnd.getValue()))
	isTravelPermitFeatureEnabled = GetIntValue(config, "isTravelPermitFeatureEnabled", isTravelPermitFeatureEnabled)
	BM_TravelCost.SetValue(GetFloatValue(config, "BM_TravelCost", BM_TravelCost.getValue()))
	BM_TravelDuration.SetValue(GetFloatValue(config, "BM_TravelDuration", BM_TravelDuration.getValue()))
	BM_FollowerMale.SetValue(GetFloatValue(config, "BM_FollowerMale", BM_FollowerMale.GetValue()))
	BM_FollowerFemale.SetValue(GetFloatValue(config, "BM_FollowerFemale", BM_FollowerFemale.GetValue()))
	isInsuranceFeatureEnabled = GetIntValue(config, "isInsuranceFeatureEnabled", isInsuranceFeatureEnabled)
	BM_InsuranceCostBase = GetFloatValue(config, "BM_InsuranceCostBase", BM_InsuranceCostBase)
	BM_InsuranceDuration.SetValue(GetFloatValue(config, "BM_InsuranceDuration", BM_InsuranceDuration.getValue()))
	invertPopularityMultiplier = GetIntValue(config, "invertPopularityMultiplier", invertPopularityMultiplier as int) as Bool
	thaneImmunityInsurance = GetIntValue(config, "thaneImmunityInsurance", thaneImmunityInsurance as int) as Bool

	; Tertiary Licenses
	isWhoreLicenseFeatureEnabled = GetIntValue(config, "isWhoreLicenseFeatureEnabled", isWhoreLicenseFeatureEnabled)
	BM_WhoreCost.SetValue(GetFloatValue(config, "BM_WhoreCost", BM_WhoreCost.getValue()))
	BM_WhoreDuration.SetValue(GetFloatValue(config, "BM_WhoreDuration", BM_WhoreDuration.getValue()))
	isCollarExemptionFeatureEnabled = GetIntValue(config, "isCollarExemptionFeatureEnabled", isCollarExemptionFeatureEnabled)
	BM_CollarCost.SetValue(GetFloatValue(config, "BM_CollarCost", BM_CollarCost.getValue()))
	BM_CollarDuration.SetValue(GetFloatValue(config, "BM_CollarDuration", BM_CollarDuration.getValue()))

	; Enforcement Basis
	TerritorialBasis = IntListToArrayEx(config, "TerritorialBasis", TerritorialBasis)

	; Slot Filtering
	ArmorSlotArray = IntListToArrayEx(config, "ArmorSlotArray", ArmorSlotArray)

	; Integrations - Devious Devices
	equipDDOnViolation = GetIntValue(config, "equipDDOnViolation", equipDDOnViolation as int) as Bool
	ddEquipChance = GetIntValue(config, "ddEquipChance", ddEquipChance)
	ddFilter = GetIntValue(config, "ddFilter", ddFilter)

	; Integrations - SlaveTats
	ShowCurseTattoos = GetIntValue(config, "ShowCurseTattoos", ShowCurseTattoos as int) as Bool
	Curse_Color = GetIntValue(config, "Curse_Color", Curse_Color)
	Curse_Glow = GetIntValue(config, "Curse_Glow", Curse_Glow)
	Curse_Alpha = GetFloatValue(config, "Curse_Alpha", Curse_Alpha)
	Curse_Neck = GetIntValue(config, "Curse_Neck", Curse_Neck as int) as Bool
	Curse_Torso = GetIntValue(config, "Curse_Torso", Curse_Torso as int) as Bool
	Curse_Arms = GetIntValue(config, "Curse_Arms", Curse_Arms as int) as Bool
	Curse_Legs = GetIntValue(config, "Curse_Legs", Curse_Legs as int) as Bool
	Curse_ReduceSlotUsage = GetIntValue(config, "Curse_ReduceSlotUsage", Curse_ReduceSlotUsage as int) as Bool

	; Auxiliary - Hotkeys
	LicenseStatusKey = GetIntValue(config, "LicenseStatusKey", LicenseStatusKey)

	; Auxiliary - Advanced Settings
	GameMessage = GetIntValue(config, "GameMessage", GameMessage as int) as Bool
	LogNotification = GetIntValue(config, "LogNotification", LogNotification as int) as Bool
	LogTrace = GetIntValue(config, "LogTrace", LogTrace as int) as Bool
	ConfigWarn = GetIntValue(config, "ConfigWarn", ConfigWarn as int) as Bool
	allowJailQuestNodes = GetIntValue(config, "allowJailQuestNodes", allowJailQuestNodes as int) as Bool
	standardEventDelay = GetFloatValue(config, "standardEventDelay", standardEventDelay)

	; External
	ImportOverrides()

	; Import done
	; Activate and refresh settings
	bmlUtility.RefreshFeatures()
	recalculateCosts()
	updateGlobals()

	if !abSilent
		if !IgnoredWarning
			ShowMessage("$LPO_ImportConfigMessage4", false)
		else
			ShowMessage("$LPO_ImportConfigMessage5", false)
		endIf
	endIf

	Unload(config)
	Return true
EndFunction

Function ImportOverrides()
	licenses.ItemTypeArmor = ImportItemTypeArray(override_ItemTypeArmor, licenses.BM_LicensesArmorItem, licenses.VendorItemArmor)
	licenses.ItemTypeClothing = ImportItemTypeArray(override_ItemTypeClothing, licenses.BM_LicensesClothingItem, licenses.VendorItemClothing)
	licenses.ItemTypeBikini = ImportItemTypeArray(override_ItemTypeBikini, licenses.BM_LicensesBikiniItem, Keyword.GetKeyword("EroticArmor"))
	ImportEnforcementLocLists()
EndFunction

Keyword[] Function ImportItemTypeArray(string override_path, keyword kwDefault, keyword kwReference)
	If Load(override_path) && IsGood(override_path)
		String[] kwArray = StringListToArray(override_path, "keyword")
		If kwArray && kwArray[0]
			Keyword[] ItemTypeArray = new Keyword[128]
			ItemTypeArray[0] = kwDefault
			int i = 0
			while i < kwArray.length && (i + 1) < ItemTypeArray.length && kwArray[i]
				ItemTypeArray[i + 1] = Keyword.GetKeyword(kwArray[i])
				i += 1
			EndWhile
			Unload(override_path)
			Return ItemTypeArray
		EndIf
	EndIf
	Keyword[] ItemTypeArray = licenses.GetItemTypeArray(kwDefault, kwReference)
	Unload(override_path)
	Return ItemTypeArray
EndFunction

Function ImportEnforcementLocLists()
    If Load(override_LicenseEnforcementLocs) && IsGood(override_LicenseEnforcementLocs)
		int i = bmlUtility.LicenseSID.Length
		While i
			i -= 1
			licenses.LicenseEnforcementLocs[i].Revert()
			Form[] locArray = FormListToArray(override_LicenseEnforcementLocs, bmlUtility.LicenseSID[i])
			If locArray && locArray[0]
				licenses.LicenseEnforcementLocs[i].AddForms(locArray)
			EndIf
		EndWhile
	Else
		licenses.FillLicenseEnforcementLocs()
	EndIf
	Unload(override_LicenseEnforcementLocs)
EndFunction

Function CreateOverrides()
	CreateItemTypeArray(override_ItemTypeArmor, "VendorItemArmor")
	CreateItemTypeArray(override_ItemTypeClothing, "VendorItemClothing")
	CreateItemTypeArray(override_ItemTypeBikini, "EroticArmor")
	CreateEnforcementLocLists()
EndFunction

Function CreateItemTypeArray(string override_path, string examplekw)
	If !(Load(override_path) || IsGood(override_path))
		string[] arrStr = new string[1]
		arrStr[0] = examplekw
		StringListCopy(override_path, "keyword", arrStr)
		Save(override_path)
	EndIf
	Unload(override_path)
EndFunction

Function CreateEnforcementLocLists()
	If !(Load(override_LicenseEnforcementLocs) || IsGood(override_LicenseEnforcementLocs))
		int i = 0
		Form[] tempArr = bmlUtility.BM_Holds.toArray()
		While i < bmlUtility.LicenseSID.Length
			FormListCopy(override_LicenseEnforcementLocs, bmlUtility.LicenseSID[i], tempArr)
			i += 1
		EndWhile
		Save(override_LicenseEnforcementLocs)
	EndIf
	Unload(override_LicenseEnforcementLocs)
EndFunction