import LeanVerify.Correctness
namespace LeanVerify
def celestInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (celestMint celestInit 2 (2 * celestUnitCostWei)).isSome = true := by decide
example : celestMint { celestInit with locked := 2 } 1 celestUnitCostWei = none := by decide
example : celestAcceptOwner celestInit 0 = none := by decide
end LeanVerify
