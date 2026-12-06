import LeanVerify.Transitions
namespace LeanVerify
def stakeagg_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stakeagg_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
