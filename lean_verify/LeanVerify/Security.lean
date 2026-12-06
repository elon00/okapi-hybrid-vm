import LeanVerify.Invariants
namespace LeanVerify
theorem okapi_hybrid_vm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : okapi_hybrid_vmMint st amt val = none := by
  simp [okapi_hybrid_vmMint, hLock]

theorem okapi_hybrid_vm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * okapi_hybrid_vmUnitCostWei) : okapi_hybrid_vmMint st amt val = none := by
  unfold okapi_hybrid_vmMint
  simp [Nat.not_le_of_lt hUnder]

theorem okapi_hybrid_vm_zero_owner_rejected (st : ContractState) :
    okapi_hybrid_vmAcceptOwner st 0 = none := by
  simp [okapi_hybrid_vmAcceptOwner]
end LeanVerify
