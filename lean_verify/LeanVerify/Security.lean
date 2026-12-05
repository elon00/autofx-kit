import LeanVerify.Invariants
namespace LeanVerify
theorem autofx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : autofx_kitMint st amt val = none := by
  simp [autofx_kitMint, hLock]

theorem autofx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * autofx_kitUnitCostWei) : autofx_kitMint st amt val = none := by
  unfold autofx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem autofx_kit_zero_owner_rejected (st : ContractState) :
    autofx_kitAcceptOwner st 0 = none := by
  simp [autofx_kitAcceptOwner]
end LeanVerify
