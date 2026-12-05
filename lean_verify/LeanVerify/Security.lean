import LeanVerify.Invariants
namespace LeanVerify
theorem daogate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : daogate_gateMint st amt val = none := by
  simp [daogate_gateMint, hLock]

theorem daogate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * daogate_gateUnitCostWei) : daogate_gateMint st amt val = none := by
  unfold daogate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem daogate_gate_zero_owner_rejected (st : ContractState) :
    daogate_gateAcceptOwner st 0 = none := by
  simp [daogate_gateAcceptOwner]
end LeanVerify
