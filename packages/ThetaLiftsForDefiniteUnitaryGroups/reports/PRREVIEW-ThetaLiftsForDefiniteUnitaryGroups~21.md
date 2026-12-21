# Review of ThetaLiftsForDefiniteUnitaryGroups (pull request #7284 at 7ae4c71)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaLiftsForDefiniteUnitaryGroups/`
**Verdict:** accepted

**Summary.** Accepted: both previous small corrections are repaired, with no change to the mathematical statements. This incremental review found no findings, small corrections or format notes. The fingerprint comparison remains unavailable because the head conflicts with main; no additional question requires a human decision.

## Previous findings

The previous review had no blocking findings.

- C01 — repaired: §6.5’s Needs paragraph, lines 2070–2071, now includes AL.1.1.2, AL.1.2.1 and AL.1.2.3 alongside AL.1.3.2 and AL.1.3.4, agreeing with step (5).
- C02 — repaired: the supplier contract, line 2863, now names users “(6.5, 6.11, 6.12)”, including §6.11’s Tate-integral dependencies.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.5 step (5), using the newly explicit Tate suppliers | Unramified unitary character, q=2, ν(ϖ)=−1, ε₀=2, unit-volume multiplicative measure | Integral Σₙ≥₀(−1/8)ⁿ=8/9; Euler factor (1+1/8)⁻¹=8/9; s=3>1>0 | Equal; local and global convergence ranges satisfied | Citations only |
| §6.5’s ramified local factor | Quadratic unit character over ℚ₃, s=3; f=ν⁻¹1_(O×) | Integral=vol(O×)=1; L(3,ν)=1. With f=1_O, integral=0 by unit-character orthogonality | Standard vector supplies the factor, arbitrary vectors need not | Citations only |
| Supplier contract’s user list | Needs of §§6.5, 6.11, 6.12 | Listed users={6.5,6.11,6.12}; actual users of the five Tate sections={6.5,6.11,6.12}; symmetric difference=∅ | Equal | Adds 6.11 |

The rows for untouched statements stand as in the previous review, of `c72263e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.5 | AutomorphicLFunctionsAndLocalFactors §AL.1.1.2 | yes, main and head | yes: local Tate integral and its convergence half-plane | Unitary ν, s=ε₀+1≥3 |
| 6.5 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | yes, main and head | yes: unramified geometric Euler factor | Unit-volume multiplicative measure |
| 6.5 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.3 | yes, main and head | yes: ramified L-factor is 1 | Character-adapted standard vector |
| 6.5 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes, main and head | yes: meromorphic local functional equation | Existing need retained |
| 6.5 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 | yes, main and head | yes: normalized Gauss integral and Fourier identity | Existing need retained |
| 6.5 | MetaplecticAutomorphicForms §0.15 | yes, main and head | yes: translation and phase in the Schrödinger model | Unchanged citation |
| 6.5 | MetaplecticAutomorphicForms §3.2a | yes, main and head | yes: split Hermitian oscillator comparison | Unchanged citation |
| 6.5 | ThetaKernelsForUnitaryDualPairs §3.45 | yes, main and head | yes: Fock model and density of polynomial Fock vectors | Unchanged citation |
| 6.5 | ThetaKernelsForUnitaryDualPairs §3.47 | yes, main and head | yes: complementary data and matching quotients | Unchanged citation |
| 6.5 | ThetaKernelsForUnitaryDualPairs §5.7b | yes, main and head | yes: regular representatives modulo coinvariants | Nontrivial splitting character at the split place |
| 6.5 | ThetaKernelsForUnitaryDualPairs §5.7c | yes, main and head | yes: cone maps, their laws and constant terms | Unchanged citation |
| 6.5 | ThetaKernelsForUnitaryDualPairs §5.7d | yes, main and head | yes: local multiplicity and descent | Unchanged citation |
| 6.5 | ThetaKernelsForUnitaryDualPairs §5.7e | yes, main and head | yes: archimedean cone nonvanishing | Cases A and B retained |
| Supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.4.1.2 | yes, main and head | yes: convergence with a uniform Satake bound | Unchanged input to §3.3 |

- Resolved 14 supplier sections; the three newly explicit inputs already occur in §6.5 step (5), and §6.11 explicitly cites AL.1.1.2 and AL.1.2.1.
- Source locators: 0 added or altered; no seeded target statement changed. Library declarations: 0 added or altered.
- Suggested.lean: unchanged, 0 declarations; direct `lake env lean` elaboration exited 0 without warnings. Signature and one-tactic probes have no declarations to test.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check. Independently rerun dependency check: `depcheck: 66 roadmaps, 246 edges, 0 problem(s)`.
- Independently rerun section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Record and scope: no layer, section, source or Lean declaration added, removed or renamed; all 35 changed files belong to the named PR folders or its fingerprint record; parent metadata has `core = true`.
- PR prose: the whole-layer-citation replacement accurately describes this folder’s eight-line base-to-head diff; the description expressly places this PR before #3027.
- Filed text: none found.

Overlap check: carried forward the prior audit of ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, SeesawForThetaChains, WeilRepresentationsOnBanachSpacesOfData and SiegelWeilAndRallisFormulasOnUnitaryGroups; reread the affected supplier ownership. The change introduces no object: Tate integrals and factors remain owned by AutomorphicLFunctionsAndLocalFactors, and cone and matching constructions by ThetaKernelsForUnitaryDualPairs. The stated merge order addresses #3027.

Source independence: changed passages only; two citation-list passages compared with the supplier roadmap, no borrowed source expression or reused material added. No external-source passage or locator changed; the prior largest-source assessment ([FormalProof]) stands. Arrangement was not rechecked because no layer was added, removed or reordered.

Research link: The roadmap develops, for definite unitary groups, the global theta correspondence of unitary dual pairs (Kudla 1994; Harris–Kudla–Sweet 1996) and the Rallis inner product formula (Rallis 1984; Gan–Qiu–Takeda 2014), supplying the family's theta-chain roadmaps toward Alpöge's formal proof (2026). Rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source (one Dependencies citation). The theory is that of Harris–Kudla–Sweet, J. Amer. Math. Soc. 9 (1996), Rallis, Compositio Math. 52 (1984), Mínguez, Ann. Sci. ÉNS 41 (2008), venues as the previous review read them on the papers' first pages.

## Not verifiable

- Fingerprint changes: the worker could not construct the merge because the head conflicts with main; the record’s classifications were not verified.

## Source issues

- none

## For the human reviewers

- none
