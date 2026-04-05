/datum/action/cooldown/spell/undirected/eternal_vigilance
	name = "Eternal Vigilance"
	desc = "Enter a dreamless stasis. Close your eyes for a deeper trance."
	has_visual_effects = FALSE

	//so we don't accidentally give them arcane exp...
	associated_skill = /datum/attribute/skill/magic/holy

	//quick to get in and out.
	charge_required = FALSE
	cooldown_time = 3 SECONDS
	spell_cost = 0
	check_flags = NONE

	//tracking if we're already in basic stasis
	var/stasis = FALSE

/datum/action/cooldown/spell/undirected/eternal_vigilance/cast(mob/living/carbon/human/cast_on)
	. = ..()
	if(cast_on.stat >= UNCONSCIOUS)
		to_chat(cast_on, span_warning("I am unable to enter stasis."))
		return FALSE
	if(stasis)
		//we're ALREADY in basic stasis, time to wake up
		stasis = FALSE
		cast_on.remove_status_effect(/datum/status_effect/aasimar_stasis)
	else
		//AWAKEN.
		cast_on.apply_status_effect(/datum/status_effect/aasimar_stasis)
		stasis = TRUE
