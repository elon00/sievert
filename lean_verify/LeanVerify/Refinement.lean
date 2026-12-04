import LeanVerify.Correctness
namespace LeanVerify
def sievertInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sievertMint sievertInit 2 (2 * sievertUnitCostWei)).isSome = true := by decide
example : sievertMint { sievertInit with locked := 2 } 1 sievertUnitCostWei = none := by decide
example : sievertAcceptOwner sievertInit 0 = none := by decide
end LeanVerify
