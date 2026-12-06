import LeanVerify.Correctness
namespace LeanVerify
def parliament_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (parliament_aiMint parliament_aiInit 2 (2 * parliament_aiUnitCostWei)).isSome = true := by decide
example : parliament_aiMint { parliament_aiInit with locked := 2 } 1 parliament_aiUnitCostWei = none := by decide
example : parliament_aiAcceptOwner parliament_aiInit 0 = none := by decide
end LeanVerify
