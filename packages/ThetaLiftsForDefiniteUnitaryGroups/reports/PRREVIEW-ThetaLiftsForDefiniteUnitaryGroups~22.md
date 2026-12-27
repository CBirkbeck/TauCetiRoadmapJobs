# Review of ThetaLiftsForDefiniteUnitaryGroups (pull request #7284 at 26b4db1)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaLiftsForDefiniteUnitaryGroups/`
**Verdict:** accepted

**Summary.** Accepted: no mathematical finding remains in this unchanged folder. The title and description accurately describe its citation-only revision, and the updated merge-order paragraph addresses the overlap. There are no small corrections or format notes, and no question for a human decision; fingerprint classifications remain unverified.

## Previous findings

The previous review had no blocking findings or outstanding corrections.

- C01 — repaired: README §6.5, lines 2070–2071, retains all five Tate supplier sections, including AL.1.1.2, AL.1.2.1 and AL.1.2.3 used in step (5).
- C02 — repaired: the supplier contract, line 2863, still lists users “(6.5, 6.11, 6.12)”.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.5 step (5), Tate factor cited by the citation-narrowing description | Unramified unitary ν over ℚ₃, ν(3)=−1, ε₀=2, f=1_O, vol(O×)=1 | Integral Σₙ≥₀(−1/27)ⁿ=27/28; Euler factor (1+1/27)⁻¹=27/28; absolute ratio=1/27<1 | Equal and nonzero | No mathematical change |

The rows for untouched statements stand as in the previous review, of `7ae4c71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.5 | AutomorphicLFunctionsAndLocalFactors §AL.1.1.2 | main and head | yes: Tate integral and convergence | Unit-volume multiplicative measure |
| 6.5 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | main and head | yes: unramified factor evaluation | f=1_O; Re(s)>0 for unitary ν |
| 6.5 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.3 | main and head | yes: ramified factor and standard vector | L=1; f=ν⁻¹1_(O×) |
| 6.5 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | main and head | yes: local functional equation | Meromorphic germs; positive Tate Fourier kernel |
| 6.5 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 | main and head | yes: Gauss integral and Fourier identity | Self-dual additive measure |

- Changes: 0 folder lines since 7ae4c71; 4 citation lines replaced against the merge base; no layer, target, source or Lean declaration added or removed.
- Source locators: 0 added or altered; no seeded target changed. Library declarations: 0 added or altered; no renewed signature or one-tactic probe applies.
- Reopened 5 Tate supplier sections on main and head; each section is identical in both copies. Their finite-place normalization agrees with the computed test.
- Automatic checks at this head: all passed, including the targeted build, dependency, section and supplier-gap checks. Direct `lake env lean` elaboration exited 0 without warnings; Suggested.lean has 0 declarations.
- Independent dependency check: `depcheck: 169 roadmaps, 965 edges, 0 problem(s)`.
- Independent section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- PR prose: citation narrowing describes all four changed lines; the overlap paragraph requires the second merger to rebase and preserve both edits. All 36 changed files belong to the named PR folders or its fingerprint record; parent metadata has `core = true`.
- Filed text: none found.

Overlap check: retained the prior scope audit of ThetaKernelsForUnitaryDualPairs, RowTowerAndRallisIdentities, SeesawForThetaChains, WeilRepresentationsOnBanachSpacesOfData and SiegelWeilAndRallisFormulasOnUnitaryGroups. No object is added: Tate integrals and factors remain owned by AutomorphicLFunctionsAndLocalFactors; cone and matching constructions remain with ThetaKernelsForUnitaryDualPairs. The revised description addresses the #3027 overlap by requiring the second merger to rebase and preserve both changes.

Source independence: changed passages only; 0 changed roadmap passages and 0 new source comparisons. No wording, source locator, arrangement or reused material changed; the previous largest-source assessment ([FormalProof]) stands. No layer was added, removed or reordered, so the arrangement comparison was not repeated.

Research link: The roadmap develops, for definite unitary groups, the global theta correspondence of unitary dual pairs (Kudla 1994; Harris–Kudla–Sweet 1996) and the Rallis inner product formula (Rallis 1984; Gan–Qiu–Takeda 2014), supplying the family's theta-chain roadmaps toward Alpöge's formal proof (2026). Rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source (one Dependencies citation). The theory is that of Harris–Kudla–Sweet, J. Amer. Math. Soc. 9 (1996), Rallis, Compositio Math. 52 (1984), Mínguez, Ann. Sci. ÉNS 41 (2008), venues as the previous review read them on the papers' first pages.

## Not verifiable

- Fingerprint changes: the worker could not produce its fingerprint report; the record’s classifications were not verified.

## Source issues

- none

## For the human reviewers

- none
