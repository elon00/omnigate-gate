import LeanVerify.Correctness
namespace LeanVerify
def omnigate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (omnigate_gateMint omnigate_gateInit 2 (2 * omnigate_gateUnitCostWei)).isSome = true := by decide
example : omnigate_gateMint { omnigate_gateInit with locked := 2 } 1 omnigate_gateUnitCostWei = none := by decide
example : omnigate_gateAcceptOwner omnigate_gateInit 0 = none := by decide
end LeanVerify
