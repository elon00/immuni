import LeanVerify.Correctness
namespace LeanVerify
def immuniInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (immuniMint immuniInit 2 (2 * immuniUnitCostWei)).isSome = true := by decide
example : immuniMint { immuniInit with locked := 2 } 1 immuniUnitCostWei = none := by decide
example : immuniAcceptOwner immuniInit 0 = none := by decide
end LeanVerify
