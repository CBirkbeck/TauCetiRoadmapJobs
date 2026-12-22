# FIX-DESIGN-SymplecticContactAndFloerTopologyDictionary~10

This round repairs the design against review REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~9
(at 09c55d0). The review has one finding, F01 (P2), which its adversarial table calls R01. It has no
small corrections and no format notes. The finding was checked against the cached CW and CG24
extractions, and it holds.

Files changed:
- `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md` (§6.3, its last Check
  restated and one Check added)
- `packages/SymplecticContactAndFloerTopologyDictionary/design/plan.json` (the §6.3 record: statement,
  locator, test `cluster_comparison_scope` restated, test `partial_basis` added)
- `packages/SymplecticContactAndFloerTopologyDictionary/sources.toml` (the `locator` and `cited_for`
  of CW only)

No section was added, removed or renumbered. No supplier addition was made and no source was fetched:
every locator was checked against the cached extractions. The plan still has 39 targets, now with
153 tests (one added). The design stage has no `Suggested.lean`, so no Lean was elaborated and no
`#check` comparison of binders was possible.

## F01 (P2) — applied

Old → new. §6.3 called CW's `S` "a canonical compressing system", although §6.2 requires a basis.
Now `S` is "a canonical family of `ℓ` embedded curves, each bounding a chosen compressing disk",
linearly independent. A new Check: `S` need not be a §6.2 system; completing it in two steps gives
`b − ℓ + t − 1` frozen variables.

Evidence.
- CW §1.2, printed p. 3 (CW lines 108–112), calls a family of compressible curves an `L`-compressing
  system when the curves form "a maximal linearly independent subset", not a basis.
- CW Theorem 1.1 (lines 132–134) calls `S = {γ₁, …, γ_ℓ}` canonical and indexes it by the sugar-free
  hulls of `G`.
- CW §3.5, printed p. 27 (lines 1229–1231), says that the face boundaries of `G` form a basis of
  `H₁(L)`. So `b` is the number of faces.
- After Definition 3.30, printed p. 35 (lines 1559–1562), faces may share a sugar-free hull or have
  an empty one, so the number of hulls "may be smaller than the number of faces". Proposition 3.31
  (lines 1564–1566) gives linear independence and completion to a basis by naive (face) cycles.
- CW §3.9, printed p. 36 (lines 1647–1654), makes the two-step completion, first in `H₁(L)` and
  then in `H₁(L, T)`.
- CW §1.2, printed p. 5 (lines 240–245), names the two origins of the frozen variables: absolute
  cycles, and relative cycles from the marked points. Its example is a Chekanov `m(5₂)`.
- By contrast, CG24 Definition 4.1 (CG24 lines 1430–1432) and CG24 §1 (lines 118–120) do require a
  basis of `H₁(L; ℤ)`. This is the notion §6.2 states, so §6.2 is kept as it is, as the review asks.

The two-step completion needs `H₁(L(G); ℤ)` to be a direct summand of `H₁(L(G), T; ℤ)`. The exact
sequence of the pair gives this:
- `H₁(T) = 0`, so the map `H₁(L) → H₁(L, T)` is injective.
- Its cokernel is `ker(ℤ^T → H₀(L))`, a subgroup of a free group, hence free.

The README cites AlgebraicTopology §2.1 for the exact sequence of the pair. §2.1 gives the short
exact sequence of chain complexes, and the homology sequence is Mathlib's
`Mathlib/Algebra/Homology/HomologySequence.lean`. §6.3 already needed §2.1, so its needs line is
unchanged.

What the repair keeps: §6.2's definition, which requires a full basis; the generality of the
comparison, which holds for every completion of `S` to a basis of `H₁(L(G), T)`, as in CW Theorem
1.1; and the previous round's distinction between merodromies as functions and their values.

Pattern. Every occurrence of "compressing system" and "compressible" in the README and `plan.json`
was read:
- §6.2's definition, its positive-genus Check and its once-punctured-torus example use the §6.2
  notion and agree with CG24. They are unchanged.
- §6.3's intersection-matrix Check also uses the §6.2 notion. It is unchanged.
- §6.3's CG24 sentence ("pairs of a filling and a compressing system") uses CG24's notion, which is
  §6.2's. It is unchanged.
- The Scope's list of cited remarks names "the merodromies of the canonical filling" without
  calling the family a compressing system. It is unchanged.
- `plan.json`: the §6.3 statement and the test `cluster_comparison_scope` now say "canonical family
  of compressible curves". The test `partial_basis` records the count. The locator adds CW §§1.2,
  3.5, 3.7 and 3.9.
- The §6.2 record and its API entry `IsCompressingDisk` keep the basis condition.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.3 rank of `H₁(L, T)` | `L` connected with `r` boundary circles and genus `g`, `t` marked points | `b = 2g + r − 1`; `χ(L, T) = (1 − b) − t`; `H₀(L, T) = H₂(L, T) = 0`, so `rank H₁(L, T) = b + t − 1` | formula holds | Check |
| §6.3 direct summand | `t = 1, 2, 3`, connected `L` | `H₁(T) = 0` gives injectivity; the cokernel is `ker(ℤ^t → ℤ)` = `0`, `ℤ`, `ℤ²`, free | the two-step completion exists | Check |
| §6.3 frozen count, partial `S` | `b = 3` faces, two of them sharing a hull, so `ℓ = 2`; `t = 1` | rank `3 + 1 − 1 = 3`; mutable `2`; frozen `3 − 2 = 1`, of absolute origin; the full-basis reading forces `ℓ = 3`, frozen `0` | the full-basis reading loses one frozen variable | Check |
| §6.3 frozen count, full `S` | trefoil with `β = σ₁³`, filling of genus 1 with one boundary circle, `t = 1` | `b = 2`; if `ℓ = 2`, rank `2`, frozen `0`, mutable `2`: type `A₂` | agrees with the once-punctured-torus Check, `±[[0,1],[−1,0]]` | none |
| §6.3 degenerate | unknot filled by a disc, `t = 1`; `ℓ = 0` with `b > 0` | `b = 0`, rank `0`, no variables; with `ℓ = 0` all `b + t − 1` variables are frozen | the count survives the edge cases | none |
| §6.3 marked points only | `ℓ = b`, `t = 4` | frozen `t − 1 = 3`, all from relative cycles | matches CW's second kind | none |
| §6.2 versus CW §1.2 | `S` with `ℓ < b` | `[γ₁], …, [γ_ℓ]` span a rank-`ℓ` summand, not `H₁(L; ℤ)` of rank `b` | not a §6.2 system; is a CW system | Check |
| §6.3 Proposition 3.31 completion | integral basis | face boundaries `γ_f` form a ℤ-basis; replacing `γ_f` by `∂S_f = Σ_{g ∈ S_f} γ_g` along the partial order recovers each `γ_f` with integer coefficients | the completion is integral, so `S` is part of a ℤ-basis | none |

## Checks

Dependency check, on the final README:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 74 roadmaps, 267 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 588522f1f806 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README found no cross-roadmap citation and no Lean name missing: "None."
under both headings.

Plan validation (`validate_plan`, `design_summary`) returned `[]` and "design of
SymplecticContactAndFloerTopologyDictionary: 10 layers, 39 targets, 153 tests, 5 gaps (5 for
suppliers)". `plan.json` parses as JSON and `sources.toml` as TOML.

Supplier citations of the changed section. The paths are `TauCetiRoadmap/<supplier>/README.md` on
main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3 | AlgebraicTopology §2.1 | line 300 | yes | relative chains as a quotient and as a short exact sequence; with Mathlib's homology sequence this gives the exact sequence of the pair (`L(G)`, `T`) used for the direct summand |
| 6.3 | AlgebraicTopology §2.6 | line 393 | yes | local systems (unchanged use) |
| 6.3 | AlgebraicTopology §6.4 | line 2777 | yes | Lefschetz duality for the dual cycles (unchanged use) |
| 6.3 | SmoothBundlesConnections §B5.2 | line 1446 | yes | holonomy of flat connections (unchanged use) |
| 6.3 | ClusterAlgebras §1.1 | line 734 | yes | exchange matrices (unchanged use) |
| 6.3 | ClusterAlgebras §1.2 | line 820 | yes for the notion | seeds; the comparison with merodromies is cited to CW Theorem 1.1 and not attributed to this section |

## For the maintainer

- No section id changed, and no name that other roadmaps cite changed.
- The README now uses "compressing system" only in the sense of §6.2, which is CG24's: a full basis.
  CW's weaker notion is named as CW's.
- Ownership against open pull requests was not checked again: the change introduces no new object,
  only a restatement of a cited theorem.
- No text from the review or the sources asked for any action outside the job.

## Beyond the filed text

- §6.3: the Check that CW's canonical family is a partial basis and not necessarily a compressing
  system of §6.2, with the two-step completion and the count of frozen variables (`b − ℓ + t − 1` for
  connected `L(G)`).

## Filed text

| filed section | README | status |
|---|---|---|
| Microlocal merodromy | §6.3 | corrected: F01. Filed: "the merodromies along relative cycles dual … to a basis of compressing curves give the cluster A-coordinates of the filling's chart". The earlier correction (F01 of review ~8) made this a theorem cited from CW Theorem 1.1 for the canonical filling of a complete grid plabic graph. This round corrects that comparison: CW's canonical family is linearly independent but need not be a basis, and the absolute cycles added to complete it also give frozen variables. The definition, the homomorphism and the filed Checks 1–3 are unchanged. |
