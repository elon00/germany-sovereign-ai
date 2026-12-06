import LeanVerify.Correctness
namespace LeanVerify
def germany_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (germany_sovereign_aiExecute germany_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : germany_sovereign_aiExecute germany_sovereign_aiInitNode 101 5 false = none := by decide
example : germany_sovereign_aiExecute { germany_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
