import LeanVerify.Correctness
namespace LeanVerify
def genpack_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (genpack_gateMint genpack_gateInit 2 (2 * genpack_gateUnitCostWei)).isSome = true := by decide
example : genpack_gateMint { genpack_gateInit with locked := 2 } 1 genpack_gateUnitCostWei = none := by decide
example : genpack_gateAcceptOwner genpack_gateInit 0 = none := by decide
end LeanVerify
