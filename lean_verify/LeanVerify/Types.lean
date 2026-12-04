-- Grounded in anchorx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def anchorxUnitCostWei : Nat := 1
def anchorxMaxCap : Nat := 10000
def anchorxDecimals : Nat := 9
inductive AnchorxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
