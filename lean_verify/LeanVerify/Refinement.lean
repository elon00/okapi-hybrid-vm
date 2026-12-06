import LeanVerify.Correctness
namespace LeanVerify
def okapi_hybrid_vmInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (okapi_hybrid_vmMint okapi_hybrid_vmInit 2 (2 * okapi_hybrid_vmUnitCostWei)).isSome = true := by decide
example : okapi_hybrid_vmMint { okapi_hybrid_vmInit with locked := 2 } 1 okapi_hybrid_vmUnitCostWei = none := by decide
example : okapi_hybrid_vmAcceptOwner okapi_hybrid_vmInit 0 = none := by decide
end LeanVerify
