import LeanVerify.Correctness
namespace LeanVerify
def kudos_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kudos_runMint kudos_runInit 2 (2 * kudos_runUnitCostWei)).isSome = true := by decide
example : kudos_runMint { kudos_runInit with locked := 2 } 1 kudos_runUnitCostWei = none := by decide
example : kudos_runAcceptOwner kudos_runInit 0 = none := by decide
end LeanVerify
