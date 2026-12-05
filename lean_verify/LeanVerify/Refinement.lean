import LeanVerify.Correctness
namespace LeanVerify
def multinet_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (multinet_runMint multinet_runInit 2 (2 * multinet_runUnitCostWei)).isSome = true := by decide
example : multinet_runMint { multinet_runInit with locked := 2 } 1 multinet_runUnitCostWei = none := by decide
example : multinet_runAcceptOwner multinet_runInit 0 = none := by decide
end LeanVerify
