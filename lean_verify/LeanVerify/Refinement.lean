import LeanVerify.Correctness
namespace LeanVerify
def anchorxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (anchorxMint anchorxInit 2 (2 * anchorxUnitCostWei)).isSome = true := by decide
example : anchorxMint { anchorxInit with locked := 2 } 1 anchorxUnitCostWei = none := by decide
example : anchorxAcceptOwner anchorxInit 0 = none := by decide
end LeanVerify
