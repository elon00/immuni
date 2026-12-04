import LeanVerify.Invariants
namespace LeanVerify
theorem immuni_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : immuniMint st amt val = none := by
  simp [immuniMint, hLock]

theorem immuni_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * immuniUnitCostWei) : immuniMint st amt val = none := by
  unfold immuniMint
  simp [Nat.not_le_of_lt hUnder]

theorem immuni_zero_owner_rejected (st : ContractState) :
    immuniAcceptOwner st 0 = none := by
  simp [immuniAcceptOwner]
end LeanVerify
