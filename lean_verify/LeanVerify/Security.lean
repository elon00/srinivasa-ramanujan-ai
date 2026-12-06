import LeanVerify.Invariants
namespace LeanVerify
theorem srinivasa_ramanujan_ai_curve_price_nonzero (supply : Nat) :
    srinivasa_ramanujan_aiCurvePrice supply > 0 := by
  unfold srinivasa_ramanujan_aiCurvePrice srinivasa_ramanujan_aiInitialPrice
  omega

theorem srinivasa_ramanujan_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : srinivasa_ramanujan_aiDisburse st caller amt = none := by
  simp [srinivasa_ramanujan_aiDisburse, hAuth]

theorem srinivasa_ramanujan_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : srinivasa_ramanujan_aiDisburse st caller amt = none := by
  unfold srinivasa_ramanujan_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
