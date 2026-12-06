-- Grounded in atlas-weight-balancer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def atlas_weight_balancerUnitCostWei : Nat := 100000
def atlas_weight_balancerMaxCap : Nat := 10000
def atlas_weight_balancerDecimals : Nat := 18
inductive AtlasWeightBalancerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
