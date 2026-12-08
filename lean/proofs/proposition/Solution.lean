-- trureturing-ref: 3ce4a1dcbf904044db85d3f5f13d9a0ae92f5871
import Target
import D5.S1.Dynamics.Shadowing.LacunaryShadowingHierarchy

open D5.S1.Dynamics.Shadowing

theorem wishpool_solution : wishpool_target_prop := by
  intro N hN
  obtain ⟨_, hCompact, hContinuous, _, hUpper, hLower⟩ :=
    lacunary_shadowing_hierarchy N hN
  exact ⟨LacunaryPoint (N + 2), inferInstance, hCompact, lacunaryShift (N + 2),
    hContinuous, hUpper, hLower⟩
