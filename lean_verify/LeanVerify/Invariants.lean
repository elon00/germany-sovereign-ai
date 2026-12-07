import LeanVerify.Transitions
namespace LeanVerify
def germany_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= germany_sovereign_aiQuotaCap
end LeanVerify
