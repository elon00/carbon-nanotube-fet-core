import LeanVerify.Invariants
namespace LeanVerify
theorem carbon_nanotube_fet_core_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : carbon_nanotube_fet_coreMint st amt val = none := by
  simp [carbon_nanotube_fet_coreMint, hLock]

theorem carbon_nanotube_fet_core_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * carbon_nanotube_fet_coreUnitCostWei) : carbon_nanotube_fet_coreMint st amt val = none := by
  unfold carbon_nanotube_fet_coreMint
  simp [Nat.not_le_of_lt hUnder]

theorem carbon_nanotube_fet_core_zero_owner_rejected (st : ContractState) :
    carbon_nanotube_fet_coreAcceptOwner st 0 = none := by
  simp [carbon_nanotube_fet_coreAcceptOwner]
end LeanVerify
