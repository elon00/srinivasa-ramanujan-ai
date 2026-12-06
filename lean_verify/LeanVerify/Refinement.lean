import LeanVerify.Correctness
namespace LeanVerify
def srinivasa_ramanujan_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (srinivasa_ramanujan_aiDisburse srinivasa_ramanujan_aiInitReserve 7 200).isSome = true := by decide
example : srinivasa_ramanujan_aiDisburse srinivasa_ramanujan_aiInitReserve 9 200 = none := by decide
example : srinivasa_ramanujan_aiDisburse srinivasa_ramanujan_aiInitReserve 7 600 = none := by decide
end LeanVerify
