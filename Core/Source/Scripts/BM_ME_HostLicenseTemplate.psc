Scriptname BM_ME_HostLicenseTemplate extends activemagiceffect  

import BM_API

String Property TargetString Auto
Int Property TargetInteger Auto
Book Property TargetBook Auto
FormList Property TargetLocs Auto
FormList Property TargetEnforcementLocs Auto

Actor TargetActor
Int TargetActorFID
BM_ME_HostLicenseTemplateBridge TemplateBridge

Event OnEffectStart(Actor akTarget, Actor akCaster)
    TargetActor = akTarget
    TargetActorFID = TargetActor.GetFormID()
    TemplateBridge = (self as activemagiceffect) as BM_ME_HostLicenseTemplateBridge
    RegisterEvents()

    TemplateBridge.GoToState("LicenseBridge_" + TargetInteger)

    If TemplateBridge.IsLicenseActive(TargetLocs)
        StartLicense()
    EndIf
EndEvent

State InventoryInactive
    Event OnBeginState()
        TemplateBridge.PushStatusUpdate(TargetInteger, false, TargetEnforcementLocs)
    EndEvent
    Event OnItemAdded(Form item, int count, ObjectReference itemRef, ObjectReference sourceContainer)
        Utility.Wait(0.1)
        if TargetActor.GetItemCount(TargetBook)
            GoToState("InventoryActive")
        endIf
    EndEvent
EndState

State InventoryActive
    Event OnBeginState()
        TemplateBridge.PushStatusUpdate(TargetInteger, true, TargetEnforcementLocs)
    EndEvent
    Event OnItemRemoved(Form item, int count, ObjectReference itemRef, ObjectReference sourceContainer)
        Utility.Wait(0.1)
        if TargetActor.GetItemCount(TargetBook) < 1
            GoToState("InventoryInactive")
        endIf
    EndEvent
EndState

Event OnDeath(Actor akKiller)
    EndLicense()
EndEvent

Event LPO_OnActivate(string eventName, string strArg, float numArg, form sender)
    StartLicense()
EndEvent

Event LPO_OnDeactivate(string eventName, string strArg, float numArg, form sender)
    EndLicense()
EndEvent

; ------------------------------

Function StartLicense()
    if TargetActor.getItemCount(TargetBook) == 0
        GoToState("InventoryInactive")
    else
        GoToState("InventoryActive")
    endIf
EndFunction

Function EndLicense()
    GoToState("")
EndFunction

Function RegisterEvents()
    AddInventoryEventFilter(TargetBook)
    RegisterForModEvent("BM-LPO_" + TargetString + "_" + TargetActorFID + "_Activate", "LPO_OnActivate")
    RegisterForModEvent("BM-LPO_" + TargetString + "_" + TargetActorFID + "_Deactivate", "LPO_OnDeactivate")
EndFunction