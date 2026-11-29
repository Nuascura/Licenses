Scriptname BM_ME_NullifyMagicka extends activemagiceffect  

BM_Licenses Property licenses auto
BM_Licenses_MCM Property bmlmcm auto
Message Property MessageSpell  Auto  
Message Property MessageVoice  Auto  
FormList Property BM_LicensesIgnoreSpell  Auto
FormList Property BM_LicensesIgnoreShout  Auto

Actor CursedActor

Event OnEffectStart(Actor akTarget, Actor akCaster)
	CursedActor = akTarget
	if CursedActor == licenses.PlayerActorRef
		if bmlmcm.SlaveTats_State && bmlmcm.ShowCurseTattoos
			licenses.CursedTattoosActive = BM_API_ST.LockCursedTattoos(CursedActor, licenses.CursedTattoos, bmlmcm)
		endIf
	endIf
	RegisterForAnimationEvent(CursedActor, "BeginCastVoice")
	RegisterForAnimationEvent(CursedActor, "BeginCastRight")
	RegisterForAnimationEvent(CursedActor, "BeginCastLeft")
endEvent

Event OnAnimationEvent(ObjectReference akSource, string asEventName)
	if asEventName == "BeginCastVoice" && BM_LicensesIgnoreShout.HasForm(CursedActor.GetEquippedShout())
		licenses.bmlUtility.GameMessage(MessageVoice)
		CursedActor.InterruptCast()
	elseIf (asEventName == "BeginCastLeft" && BM_LicensesIgnoreSpell.HasForm(CursedActor.GetEquippedSpell(0))) \ 
		|| (asEventName == "BeginCastRight" && BM_LicensesIgnoreSpell.HasForm(CursedActor.GetEquippedSpell(1)))
		licenses.bmlUtility.GameMessage(MessageSpell)
		CursedActor.InterruptCast()
		DepleteMagicka()
	endif
EndEvent

Event OnEffectFinish(Actor akTarget, Actor akCaster)
	if akTarget == licenses.PlayerActorRef
		if bmlmcm.SlaveTats_State
			licenses.CursedTattoosActive = BM_API_ST.UnlockCursedTattoos(akTarget, licenses.CursedTattoosActive)
		endIf
	endIf
EndEvent

Function DepleteMagicka()
    if CursedActor && CursedActor.GetActorValue("Magicka") > 0.0
        CursedActor.DamageActorValue("Magicka", CursedActor.GetActorValueMax("Magicka"))
    endIf
EndFunction
