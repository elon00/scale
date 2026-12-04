import LeanVerify.Invariants
namespace LeanVerify
theorem scale_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : scaleMint st amt val = none := by
  simp [scaleMint, hLock]

theorem scale_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * scaleUnitCostWei) : scaleMint st amt val = none := by
  unfold scaleMint
  simp [Nat.not_le_of_lt hUnder]

theorem scale_zero_owner_rejected (st : ContractState) :
    scaleAcceptOwner st 0 = none := by
  simp [scaleAcceptOwner]
end LeanVerify
