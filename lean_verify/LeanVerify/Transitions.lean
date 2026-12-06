import LeanVerify.State
namespace LeanVerify
def okapi_hybrid_vmMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * okapi_hybrid_vmUnitCostWei then none
  else if st.totalSupply + amount > okapi_hybrid_vmMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def okapi_hybrid_vmAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
