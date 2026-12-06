import LeanVerify.Correctness
namespace LeanVerify
def dawn_ion_propulsionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dawn_ion_propulsionMint dawn_ion_propulsionInit 2 (2 * dawn_ion_propulsionUnitCostWei)).isSome = true := by decide
example : dawn_ion_propulsionMint { dawn_ion_propulsionInit with locked := 2 } 1 dawn_ion_propulsionUnitCostWei = none := by decide
example : dawn_ion_propulsionAcceptOwner dawn_ion_propulsionInit 0 = none := by decide
end LeanVerify
