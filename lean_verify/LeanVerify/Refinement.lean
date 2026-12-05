import LeanVerify.Correctness
namespace LeanVerify
def marie_curie_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (marie_curie_aiMint marie_curie_aiInit 2 (2 * marie_curie_aiUnitCostWei)).isSome = true := by decide
example : marie_curie_aiMint { marie_curie_aiInit with locked := 2 } 1 marie_curie_aiUnitCostWei = none := by decide
example : marie_curie_aiAcceptOwner marie_curie_aiInit 0 = none := by decide
end LeanVerify
