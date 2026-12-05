-- Grounded in marie-curie-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def marie_curie_aiUnitCostWei : Nat := 1
def marie_curie_aiMaxCap : Nat := 10000
def marie_curie_aiDecimals : Nat := 9
inductive MarieCurieAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
