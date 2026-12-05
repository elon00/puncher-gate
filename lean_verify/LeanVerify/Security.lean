import LeanVerify.Invariants
namespace LeanVerify
theorem puncher_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : puncher_gateMint st amt val = none := by
  simp [puncher_gateMint, hLock]

theorem puncher_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * puncher_gateUnitCostWei) : puncher_gateMint st amt val = none := by
  unfold puncher_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem puncher_gate_zero_owner_rejected (st : ContractState) :
    puncher_gateAcceptOwner st 0 = none := by
  simp [puncher_gateAcceptOwner]
end LeanVerify
