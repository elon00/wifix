import LeanVerify.Correctness
namespace LeanVerify
def wifixInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wifixMint wifixInit 2 (2 * wifixUnitCostWei)).isSome = true := by decide
example : wifixMint { wifixInit with locked := 2 } 1 wifixUnitCostWei = none := by decide
example : wifixAcceptOwner wifixInit 0 = none := by decide
end LeanVerify
