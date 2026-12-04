import LeanVerify.Transitions
namespace LeanVerify
def anchorxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= anchorxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
