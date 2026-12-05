-- Grounded in parliament-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def parliament_aiUnitCostWei : Nat := 1
def parliament_aiMaxCap : Nat := 10000
def parliament_aiDecimals : Nat := 9
inductive ParliamentAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
