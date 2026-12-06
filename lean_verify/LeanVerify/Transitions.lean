import LeanVerify.State
namespace LeanVerify
def carbon_nanotube_fet_coreMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * carbon_nanotube_fet_coreUnitCostWei then none
  else if st.totalSupply + amount > carbon_nanotube_fet_coreMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def carbon_nanotube_fet_coreAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
