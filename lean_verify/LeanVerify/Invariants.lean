import LeanVerify.Transitions
namespace LeanVerify
def colombia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= colombia_sovereign_aiQuotaCap
end LeanVerify
