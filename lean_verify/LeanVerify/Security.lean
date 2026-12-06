import LeanVerify.Invariants
namespace LeanVerify
theorem germany_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : germany_sovereign_aiExecute st n c sig = none := by
  simp [germany_sovereign_aiExecute, hP]

theorem germany_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    germany_sovereign_aiExecute st n c false = none := by
  simp [germany_sovereign_aiExecute]

theorem germany_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : germany_sovereign_aiExecute st n c sig = none := by
  unfold germany_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
