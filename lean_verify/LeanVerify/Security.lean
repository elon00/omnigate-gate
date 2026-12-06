import LeanVerify.Invariants
namespace LeanVerify
theorem omnigate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : omnigate_gateMint st amt val = none := by
  simp [omnigate_gateMint, hLock]

theorem omnigate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * omnigate_gateUnitCostWei) : omnigate_gateMint st amt val = none := by
  unfold omnigate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem omnigate_gate_zero_owner_rejected (st : ContractState) :
    omnigate_gateAcceptOwner st 0 = none := by
  simp [omnigate_gateAcceptOwner]
end LeanVerify
