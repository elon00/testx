import LeanVerify.Correctness
namespace LeanVerify
def testxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (testxMint testxInit 2 (2 * testxUnitCostWei)).isSome = true := by decide
example : testxMint { testxInit with locked := 2 } 1 testxUnitCostWei = none := by decide
example : testxAcceptOwner testxInit 0 = none := by decide
end LeanVerify
