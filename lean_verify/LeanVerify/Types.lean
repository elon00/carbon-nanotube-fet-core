-- Grounded in carbon-nanotube-fet-core (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def carbon_nanotube_fet_coreUnitCostWei : Nat := 100000
def carbon_nanotube_fet_coreMaxCap : Nat := 10000
def carbon_nanotube_fet_coreDecimals : Nat := 18
inductive CarbonNanotubeFetCoreErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
