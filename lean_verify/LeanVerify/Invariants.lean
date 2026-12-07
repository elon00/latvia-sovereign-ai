import LeanVerify.Transitions
namespace LeanVerify
def latvia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= latvia_sovereign_aiQuotaCap
end LeanVerify
