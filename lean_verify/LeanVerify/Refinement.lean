import LeanVerify.Correctness
namespace LeanVerify
def perpex_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (perpex_runMint perpex_runInit 2 (2 * perpex_runUnitCostWei)).isSome = true := by decide
example : perpex_runMint { perpex_runInit with locked := 2 } 1 perpex_runUnitCostWei = none := by decide
example : perpex_runAcceptOwner perpex_runInit 0 = none := by decide
end LeanVerify
