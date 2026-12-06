import LeanVerify.Invariants
namespace LeanVerify
theorem latvia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : latvia_sovereign_aiExecute st n c sig = none := by
  simp [latvia_sovereign_aiExecute, hP]

theorem latvia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    latvia_sovereign_aiExecute st n c false = none := by
  simp [latvia_sovereign_aiExecute]

theorem latvia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : latvia_sovereign_aiExecute st n c sig = none := by
  unfold latvia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
