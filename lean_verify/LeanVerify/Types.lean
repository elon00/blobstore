-- Grounded in blobstore (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def blobstoreUnitCostWei : Nat := 100000
def blobstoreMaxCap : Nat := 10000
def blobstoreDecimals : Nat := 18
inductive BlobstoreErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
