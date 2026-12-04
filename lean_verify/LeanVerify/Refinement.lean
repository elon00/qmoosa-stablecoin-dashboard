import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_stablecoin_dashboardInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_stablecoin_dashboardMint qmoosa_stablecoin_dashboardInit 2 (2 * qmoosa_stablecoin_dashboardUnitCostWei)).isSome = true := by decide
example : qmoosa_stablecoin_dashboardMint { qmoosa_stablecoin_dashboardInit with locked := 2 } 1 qmoosa_stablecoin_dashboardUnitCostWei = none := by decide
example : qmoosa_stablecoin_dashboardAcceptOwner qmoosa_stablecoin_dashboardInit 0 = none := by decide
end LeanVerify
