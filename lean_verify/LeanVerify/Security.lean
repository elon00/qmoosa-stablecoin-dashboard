import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_stablecoin_dashboard_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_stablecoin_dashboardMint st amt val = none := by
  simp [qmoosa_stablecoin_dashboardMint, hLock]

theorem qmoosa_stablecoin_dashboard_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_stablecoin_dashboardUnitCostWei) : qmoosa_stablecoin_dashboardMint st amt val = none := by
  unfold qmoosa_stablecoin_dashboardMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_stablecoin_dashboard_zero_owner_rejected (st : ContractState) :
    qmoosa_stablecoin_dashboardAcceptOwner st 0 = none := by
  simp [qmoosa_stablecoin_dashboardAcceptOwner]
end LeanVerify
