import LeanVerify.Invariants
namespace LeanVerify
theorem fixedx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fixedxMint st amt val = none := by
  simp [fixedxMint, hLock]

theorem fixedx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fixedxUnitCostWei) : fixedxMint st amt val = none := by
  unfold fixedxMint
  simp [Nat.not_le_of_lt hUnder]

theorem fixedx_zero_owner_rejected (st : ContractState) :
    fixedxAcceptOwner st 0 = none := by
  simp [fixedxAcceptOwner]
end LeanVerify
