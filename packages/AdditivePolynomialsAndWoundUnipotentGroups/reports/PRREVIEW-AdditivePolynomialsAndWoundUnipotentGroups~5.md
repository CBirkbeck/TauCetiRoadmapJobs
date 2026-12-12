# Review of AdditivePolynomialsAndWoundUnipotentGroups (pull request #5442 at de99247)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `ca148cb`, together with the pull request's title and description. Accepted with no finding: the replacement of the deprecated `MvPolynomial.bind₁` by `MvPolynomial.aeval` leaves the definition of an additive polynomial unchanged up to definitional equality, 5.1 now lists 3.6 among the needs of its statements without creating a cycle, and the description's paragraph on this roadmap agrees with the head. One small correction (the six supplier gaps inherited from main, untouched text) and one format note remain, neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: six supplier gaps inherited from main remain in the *Needs:* lines and under `## Exact supplier contracts`

They are `gap:generated-subgroup`, `gap:maximal-tori-arbitrary-field` and `gap:radicals-separable` (ReductiveGroups Layers 3, 7 and 9D), `gap:separable-points-dense` (SchemeAndStackFoundations §0.11), `gap:maximal-smooth-subgroup` (GroupSchemesOverABase §4.5) and `gap:completion-separable` (GlobalFields §2.1). This pull request neither adds nor changes any of them. In a separate pull request: state each in its supplier as a new section at the end of the layer named, and cite it; or state it in this roadmap if it is special to it.

## N01 — The example moved into 5.1 still cites its own section

At README line 883, "Rosenlicht's group (5.1)" stands inside 5.1. "(the first Check below)" would say where the group is defined.

## Previous findings

- The previous report (of `ca148cb`) had no finding (no R01). Its small corrections: C01 (3.6 listed for the Checks only) repaired, "*Needs:* 3.6, 4.1, 4.3; … for the Checks only, 5.2."; C02 (`bind₁`) repaired in all three places; C03 and N01 stand, as C01 and N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.1 `IsAdditivePolynomial`, new body with `MvPolynomial.aeval` against the old body with `bind₁` | arbitrary `σ`, `R`, `f` | `new f ↔ old f` closes by `Iff.rfl` at the pin (`bind₁ f := aeval f`, `Mathlib/Algebra/MvPolynomial/Monad.lean`) | definitionally equal | none |
| 1.1 `IsAdditivePolynomial` (new body), positive instance | `x²` over `ZMod 2` | left `(x+y)² = x² + y²` by `add_pow_char`; right `x² + y²` | additive | none |
| 1.1 `IsAdditivePolynomial` (new body), negative control | `x²` over `ℤ`, evaluated at `x = y = 1` | left `(1+1)² = 4`; right `1 + 1 = 2` | not additive | none |
| 1.1 against Con15 | Def. 1.5, Prop. 1.6, Exercise U.2(i)–(iii) | Prop. 1.6: field, finitely many variables, p-polynomial iff homomorphism `𝔾_aⁿ → 𝔾_a`; U.2(ii): `n > 1`, nonzero ring, prime power and `ℤ/p`-algebra | README states the same, with the source's generality noted | none |
| 5.1 *Needs:* with 3.6 among the statements' needs | needs of 3.6 (line 692): 1.1, 1.3, 3.1; needs of 5.1: 3.6, 4.1, 4.3 | 3.6 names no section of Layer 4 or 5; 4.1 → 3.4; 4.3 → 3.4, 4.1 | acyclic; the last bullet of 5.1 (not (S), via (W) from Tits' lemma) is now covered | none |
| 5.1 last bullet: Rosenlicht's group lacks (S) | `x(t), y(t) ∈ k[t]`, `deg x = d ≥ 1`, leading coefficients `c`, `b` | degree `pd`: `bᵖ = −acᵖ`, so `a ∈ kᵖ`: absurd; `d = 0` forces `y` constant | holds | N01 |

The rows of the previous review, of `ca148cb`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | Tau Ceti `PowerSeries.subst_X_add_X_eq_add_iff`, `PowerSeries.subst_X_add_X_eq_add_iff_of_natCast_eq_zero` | yes, `TauCeti/RingTheory/FormalGroup/AdditiveSeries.lean` | yes: the additivity criterion over power series, and its form when `p = 0` | pinned declarations |
| 1.1 | Tau Ceti `TauCeti.lazardGcd` | yes, `TauCeti/RingTheory/FormalGroup/SymmetricCocycle/Basic.lean` | yes: the gcd of the inner binomial coefficients | pinned declaration |
| 5.1 | ReductiveGroups Layer 3 | yes, on main ("subgroups, quotients, components") | yes: kernels and quotients for the exact-sequence bullet | citation unchanged |
| 5.1 | AnabelianGeometryAndNonabelianChabauty, Layer 2, 'Unipotent groups and their homogeneous quotients in characteristic zero', (a) | yes, on main (heading under Layer 2) | yes, as checked in the previous review; citation unchanged | — |

- Source locators checked against the text: 3 in Con15 for the sampled target 1.1 (Def. 1.5, Con15 line 155; Prop. 1.6, line 161; Exercise U.2, lines 1334–1342). The other fourteen sampled targets lie in text the change does not touch.
- Library declarations opened at the pins: `MvPolynomial.aeval` (`Mathlib/Algebra/MvPolynomial/Eval.lean`), `MvPolynomial.bind₁` and `aeval_eq_bind₁` (`Mathlib/Algebra/MvPolynomial/Monad.lean`), and the three Tau Ceti declarations of the table.
- Dependency check: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the nine roadmap folders it names.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdditivePolynomialsAndWoundUnipotentGroups/Suggested.lean` gives 11 `declaration uses sorry` warnings and nothing else; the deprecation warning of the previous head is gone. The elaborated type of `IsAdditivePolynomial` is unchanged (`MvPolynomial σ R → Prop`, binders `σ`, `R`, `[CommRing R]`). No `bind₁` remains in the folder.
- Automatic checks: all passed at this head; the only note is the bare `import Mathlib`.
- Record: base and head have the same 9 layers and headings; no declaration is removed, added or restated in its first line.
- The pull request's text: title and description read against the folder's change (17 lines against the base). The first bullet (example moved from 4.1 to 5.1; 4.1's needs no longer name 5.1; 5.1 names 3.6 among its statements' needs) and the paragraph on `bind₁` ("three places", "definitionally equal", "`sorry` as its only warning") each agree with the head; the merge-order block's line for this folder agrees with the one other open pull request that changes it, which merges cleanly.

Overlap check: read ReductiveGroups, GroupSchemesOverABase, ReductiveGroupsPartIII (as listed closest; the change adds no object); nothing shared.

Source independence: changed passages only; 2 passages (the *Needs:* line of 1.1 and the definition's body, which hold library names only; the *Needs:* line of 5.1) compared with 1 source (Con15), none shared; the arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: Layers 3–6 are the Rosenlicht–Tits theory of wound unipotent groups as in Oesterlé (1984) and Conrad (2015); Layer 9's compactness results feed Conrad's finiteness theorems over function fields (2012); Rosengarten (2023) builds on it. Rests on the README's summary and sources; Con15 was read here.

## Not verifiable

- Ros57, p. 46 (attribution in the Check on Rosenlicht's group, unchanged text next to the changed *Needs:* line): settled as uncertified, not opened; Con15, Examples 1.4 and 2.4 give the same facts.

## Source issues

- none

## For the human reviewers

- none
