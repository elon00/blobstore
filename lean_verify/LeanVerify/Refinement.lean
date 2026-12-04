import LeanVerify.Correctness
namespace LeanVerify
def blobstoreInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blobstoreMint blobstoreInit 2 (2 * blobstoreUnitCostWei)).isSome = true := by decide
example : blobstoreMint { blobstoreInit with locked := 2 } 1 blobstoreUnitCostWei = none := by decide
example : blobstoreAcceptOwner blobstoreInit 0 = none := by decide
end LeanVerify
