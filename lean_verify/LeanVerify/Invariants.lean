import LeanVerify.Transitions
namespace LeanVerify
def blobstoreSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blobstoreMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
