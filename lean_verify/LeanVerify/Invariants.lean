import LeanVerify.Transitions
namespace LeanVerify
def testxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= testxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
