import LeanVerify.Invariants
namespace LeanVerify
theorem lensgraph_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lensgraph_gateMint st amt val = none := by
  simp [lensgraph_gateMint, hLock]

theorem lensgraph_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lensgraph_gateUnitCostWei) : lensgraph_gateMint st amt val = none := by
  unfold lensgraph_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem lensgraph_gate_zero_owner_rejected (st : ContractState) :
    lensgraph_gateAcceptOwner st 0 = none := by
  simp [lensgraph_gateAcceptOwner]
end LeanVerify
