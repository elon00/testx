import LeanVerify.Invariants
namespace LeanVerify
theorem testx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : testxMint st amt val = none := by
  simp [testxMint, hLock]

theorem testx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * testxUnitCostWei) : testxMint st amt val = none := by
  unfold testxMint
  simp [Nat.not_le_of_lt hUnder]

theorem testx_zero_owner_rejected (st : ContractState) :
    testxAcceptOwner st 0 = none := by
  simp [testxAcceptOwner]
end LeanVerify
