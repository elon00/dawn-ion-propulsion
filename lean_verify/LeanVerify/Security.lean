import LeanVerify.Invariants
namespace LeanVerify
theorem dawn_ion_propulsion_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dawn_ion_propulsionMint st amt val = none := by
  simp [dawn_ion_propulsionMint, hLock]

theorem dawn_ion_propulsion_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dawn_ion_propulsionUnitCostWei) : dawn_ion_propulsionMint st amt val = none := by
  unfold dawn_ion_propulsionMint
  simp [Nat.not_le_of_lt hUnder]

theorem dawn_ion_propulsion_zero_owner_rejected (st : ContractState) :
    dawn_ion_propulsionAcceptOwner st 0 = none := by
  simp [dawn_ion_propulsionAcceptOwner]
end LeanVerify
