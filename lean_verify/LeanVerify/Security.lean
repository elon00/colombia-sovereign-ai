import LeanVerify.Invariants
namespace LeanVerify
theorem colombia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : colombia_sovereign_aiExecute st n c sig = none := by
  simp [colombia_sovereign_aiExecute, hP]

theorem colombia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    colombia_sovereign_aiExecute st n c false = none := by
  simp [colombia_sovereign_aiExecute]

theorem colombia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : colombia_sovereign_aiExecute st n c sig = none := by
  unfold colombia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
