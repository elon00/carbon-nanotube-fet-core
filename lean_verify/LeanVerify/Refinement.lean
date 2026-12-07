import LeanVerify.Correctness
namespace LeanVerify
def carbon_nanotube_fet_coreInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (carbon_nanotube_fet_coreMint carbon_nanotube_fet_coreInit 2 (2 * carbon_nanotube_fet_coreUnitCostWei)).isSome = true := by decide
example : carbon_nanotube_fet_coreMint { carbon_nanotube_fet_coreInit with locked := 2 } 1 carbon_nanotube_fet_coreUnitCostWei = none := by decide
example : carbon_nanotube_fet_coreAcceptOwner carbon_nanotube_fet_coreInit 0 = none := by decide
end LeanVerify
