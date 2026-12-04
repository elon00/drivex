import LeanVerify.Transitions
namespace LeanVerify
def drivexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= drivexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
