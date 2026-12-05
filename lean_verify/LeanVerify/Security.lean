import LeanVerify.Invariants
namespace LeanVerify
theorem genpack_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : genpack_gateMint st amt val = none := by
  simp [genpack_gateMint, hLock]

theorem genpack_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * genpack_gateUnitCostWei) : genpack_gateMint st amt val = none := by
  unfold genpack_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem genpack_gate_zero_owner_rejected (st : ContractState) :
    genpack_gateAcceptOwner st 0 = none := by
  simp [genpack_gateAcceptOwner]
end LeanVerify
