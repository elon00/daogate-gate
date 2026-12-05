import LeanVerify.Correctness
namespace LeanVerify
def daogate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (daogate_gateMint daogate_gateInit 2 (2 * daogate_gateUnitCostWei)).isSome = true := by decide
example : daogate_gateMint { daogate_gateInit with locked := 2 } 1 daogate_gateUnitCostWei = none := by decide
example : daogate_gateAcceptOwner daogate_gateInit 0 = none := by decide
end LeanVerify
