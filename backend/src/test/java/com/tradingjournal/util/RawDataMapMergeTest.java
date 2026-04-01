package com.tradingjournal.util;

import org.junit.jupiter.api.Test;

import java.util.HashMap;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class RawDataMapMergeTest {

    @Test
    void shallowMerge_preservesExistingAndOverwritesKeys() {
        Map<String, Object> existing = new HashMap<>();
        existing.put("a", 1);
        existing.put("skip_eval", Map.of("outcome", "pending"));

        Map<String, Object> patch = new HashMap<>();
        patch.put("skip_eval", Map.of("outcome", "good_skip", "mfe_atr", 0.1));

        Map<String, Object> merged = RawDataMapMerge.shallowMerge(existing, patch);

        assertEquals(1, merged.get("a"));
        assertTrue(merged.get("skip_eval") instanceof Map);
        @SuppressWarnings("unchecked")
        Map<String, Object> se = (Map<String, Object>) merged.get("skip_eval");
        assertEquals("good_skip", se.get("outcome"));
    }

    @Test
    void shallowMerge_nullExisting() {
        Map<String, Object> patch = Map.of("x", "y");
        Map<String, Object> merged = RawDataMapMerge.shallowMerge(null, patch);
        assertEquals("y", merged.get("x"));
    }

    @Test
    void shallowMerge_nullPatch() {
        Map<String, Object> existing = Map.of("k", "v");
        Map<String, Object> merged = RawDataMapMerge.shallowMerge(new HashMap<>(existing), null);
        assertEquals("v", merged.get("k"));
    }
}
