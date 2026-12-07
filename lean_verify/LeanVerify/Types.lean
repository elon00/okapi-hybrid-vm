-- Grounded in okapi-hybrid-vm (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def okapi_hybrid_vmUnitCostWei : Nat := 100000
def okapi_hybrid_vmMaxCap : Nat := 10000
def okapi_hybrid_vmDecimals : Nat := 18
inductive OkapiHybridVmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
