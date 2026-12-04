import LeanVerify.Invariants
namespace LeanVerify
theorem blobstore_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blobstoreMint st amt val = none := by
  simp [blobstoreMint, hLock]

theorem blobstore_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blobstoreUnitCostWei) : blobstoreMint st amt val = none := by
  unfold blobstoreMint
  simp [Nat.not_le_of_lt hUnder]

theorem blobstore_zero_owner_rejected (st : ContractState) :
    blobstoreAcceptOwner st 0 = none := by
  simp [blobstoreAcceptOwner]
end LeanVerify
