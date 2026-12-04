-- Grounded in qmoosa-stablecoin-dashboard (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_stablecoin_dashboardUnitCostWei : Nat := 100000
def qmoosa_stablecoin_dashboardMaxCap : Nat := 10000
def qmoosa_stablecoin_dashboardDecimals : Nat := 18
inductive QmoosaStablecoinDashboardErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
