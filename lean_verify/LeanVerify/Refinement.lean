import LeanVerify.Correctness
namespace LeanVerify
def rwagate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rwagate_runMint rwagate_runInit 2 (2 * rwagate_runUnitCostWei)).isSome = true := by decide
example : rwagate_runMint { rwagate_runInit with locked := 2 } 1 rwagate_runUnitCostWei = none := by decide
example : rwagate_runAcceptOwner rwagate_runInit 0 = none := by decide
end LeanVerify
