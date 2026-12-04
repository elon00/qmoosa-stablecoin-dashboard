import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_stablecoin_dashboardSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_stablecoin_dashboardMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
