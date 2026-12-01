enum EEffectType
{			
	EET_LowHealthVibe,  // CriticalVibes
	EET_ToxicityVibe	// CriticalVibes
}

@wrapMethod(W3GameEffectManager) function HACK_NO_MEMORY_TO_COMPILE_CacheEffect_Part1(effect : EEffectType) : bool {
    if(effects[effect])             // Vanilla check
		{
			LogAssert(false, "W3GameEffectManager.CacheEffect: Tries to cache already cached effect!");
			return false;
		}

    if (effect == EET_LowHealthVibe) {
        effects[effect] = new W3Effect_LowHealthVibe in this;
        return true;
    }

    if (effect == EET_ToxicityVibe) {
        effects[effect] = new W3Effect_ToxicityVibe in this;
        return true;
    }

    return wrappedMethod(effect);
}

@wrapMethod function HACK_NO_MEMORY_TO_COMPILE_EffectNameToType_Part1(effectName : name, out type : EEffectType, out abilityName : name) : bool 
{
    var effectString : string = NameToString(effectName);

    if (effectString == "LowHealthVibeEffect") {
        type = EET_LowHealthVibe;
        abilityName = effectName;
        return true;
    }

    if (effectString == "ToxicityVibeEffect") {
        type = EET_ToxicityVibe;
        abilityName = effectName;
        return true;
    }

    return wrappedMethod(effectName, type, abilityName);
}

@wrapMethod function EffectTypeToName(effectType : EEffectType) : name
{
    if (effectType == EET_LowHealthVibe)
        return 'LowHealthVibeEffect';

    if (effectType == EET_ToxicityVibe)
        return 'ToxicityVibeEffect';

    return wrappedMethod(effectType);
}