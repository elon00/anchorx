import LeanVerify.Invariants
namespace LeanVerify
theorem anchorx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : anchorxMint st amt val = none := by
  simp [anchorxMint, hLock]

theorem anchorx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * anchorxUnitCostWei) : anchorxMint st amt val = none := by
  unfold anchorxMint
  simp [Nat.not_le_of_lt hUnder]

theorem anchorx_zero_owner_rejected (st : ContractState) :
    anchorxAcceptOwner st 0 = none := by
  simp [anchorxAcceptOwner]
end LeanVerify
