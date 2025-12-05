DAO attack reproduction (Foundry)
================================

What I added
- `contracts/VulnerableDAO.sol` — minimal DAO-like contract with a vulnerable `withdraw()` that sends funds before zeroing balances (reentrancy-vulnerable).
- `contracts/Attacker.sol` — attacker contract that demonstrates a reentrancy exploit against `VulnerableDAO`.
- `test/VulnerableDAO.t.sol` — Foundry test that deploys the vulnerable DAO, funds it, deploys the attacker, and demonstrates the reentrancy drain.

Run locally (no fork)
1. Start in repository root (where `foundry.toml` is).
2. Run tests with:

```bash
forge test -vv
```

This runs the included test which reproduces the classic withdraw reentrancy.

Run using a local anvil fork (optional)
1. Run anvil to fork mainnet (replace `<RPC_URL>` with your provider):

```bash
anvil --fork-url '<RPC_URL>' -p 8545
```

2. In another shell, run the tests against the local fork:

```bash
forge test -vv --fork-url http://127.0.0.1:8545
```

Notes & next steps
- The test uses a simplified vulnerable contract to demonstrate the reentrancy pattern from the DAO era (send before state update). If you want a reproduction that operates on the historical deployed DAO contracts (mainnet addresses), we can:
  - craft a Foundry test that forks mainnet at a block before the attack and then deploys/executes a historically-accurate attacker contract against the real DAO and child DAOs, or
  - port the scenario from `contracts/DAO/tests/scenarios/colmattack/` into a Solidity Foundry test that runs against a mainnet fork.

Tell me which direction you prefer and I will proceed: full mainnet-fork reproduction of the original DAO exploit, or extend the current unit test to more closely mirror the historical flow (split proposals, child DAOs, withdraw contracts).
