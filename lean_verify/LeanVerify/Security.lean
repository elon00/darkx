import LeanVerify.Invariants
namespace LeanVerify
theorem darkx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : darkxMint st amt val = none := by
  simp [darkxMint, hLock]

theorem darkx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * darkxUnitCostWei) : darkxMint st amt val = none := by
  unfold darkxMint
  simp [Nat.not_le_of_lt hUnder]

theorem darkx_zero_owner_rejected (st : ContractState) :
    darkxAcceptOwner st 0 = none := by
  simp [darkxAcceptOwner]
end LeanVerify
