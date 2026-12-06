import LeanVerify.State
namespace LeanVerify
def dawn_ion_propulsionMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * dawn_ion_propulsionUnitCostWei then none
  else if st.totalSupply + amount > dawn_ion_propulsionMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def dawn_ion_propulsionAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
