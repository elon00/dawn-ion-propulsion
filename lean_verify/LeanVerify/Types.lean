-- Grounded in dawn-ion-propulsion (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dawn_ion_propulsionUnitCostWei : Nat := 100000
def dawn_ion_propulsionMaxCap : Nat := 10000
def dawn_ion_propulsionDecimals : Nat := 18
inductive DawnIonPropulsionErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
