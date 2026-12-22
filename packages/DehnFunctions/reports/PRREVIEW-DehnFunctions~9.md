# Review of DehnFunctions (pull request #6801 at 8dcda75)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 119 lines changed since `ad70fff` found no finding, no small correction and no format note. The change replaces the undeclared proposed names by descriptions in words and brings main into the branch, which repairs both remarks of the previous report; no mathematical statement changed. The four points for the human reviewers stand.

## Previous findings

The previous report had no finding (R); its two remarks were checked at this head:

- C01 — repaired: the branch now contains main (merge base `132413b`), so the citations of CoarseGeometryOfGroupsDictionary §§1.2 and 1.4 in the Needs line of §3.3 resolve in the branch; the section check reports nothing.
- N01 — repaired: the undeclared names are gone from §§1.1–1.3, 3.3, 4.1, 4.2 and 5.4; Conventions now names the two remaining proposals, `Group.Generators.presentationOfNormLE` (§3.2) and `BaumslagSolitar` (§5.4), each marked where introduced.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1, `P.area (w ^ k) ≤ k * P.area w` (reworded) | `P = ⟨a∣a², a³⟩`: `w = a²`, `k = 3`; `w = a`, `k = 0`; `w = a`, `k = 6` | `area(a⁶) = 2 ≤ 3·1`; `area(1) = 0 ≤ 0·⊤ = 0`; `2 ≤ 6·⊤ = ⊤` | holds | none |
| §1.1, finite area iff in the kernel, against `area_ne_top_iff` | `P = ⟨a∣⟩`, `w = a` and `w = 1` | `a ∉ ker`, no decomposition, `sInf ∅ = ⊤`; `1`: empty list, area `0 ≠ ⊤` | both directions agree with the Lean statement | none |
| §1.2, `P.dehn 0 = 0` and the cast of `P.dehn n` (reworded) | `kerBall 0 = {1}`; `Q = ⟨a, b∣b⟩`, `n = 2` | `sSup {0} = 0`; areas of `kerBall 2` are `{0, 1, 2}`, `sSup = 2 = Q.dehn 2` | holds | none |
| §1.3 Checks (renamed in words) | `⟨a∣a², a³⟩`, word `a⁵`; `P = Q = ⟨a∣⟩`, `φ = id`, `M = 0`, `w = a` | `a⁵ = a²·a³`, odd so not one conjugate: area `2`, with relator `a⁵` area `1`; `Q.area a = ⊤`, `0·⊤ = 0`, `⊤ ≤ 0` false | Checks true | none |
| §4.2 Check, the Fox cocycle at `a` on `a b a⁻¹ b⁻¹` (reworded) | `f(a) = 1`, `f(b) = 0`, `f(gh) = g·f(h) + f(g)` | `f(ab) = 1`; `f(aba⁻¹) = 1 − [aba⁻¹]`; `f(b⁻¹) = 0`, so `f(aba⁻¹b⁻¹) = 1 − [aba⁻¹]` | equals the stated value | none |
| Conventions, "a name in code font is in Mathlib or Tau Ceti or is declared in `Suggested.lean`, with two exceptions" | every code-font identifier of the README listed and looked up | 24 declared in `Suggested.lean`; the Mathlib and Tau Ceti names found at the pins; exactly `presentationOfNormLE` and `BaumslagSolitar` found nowhere | sentence true | none |

The rows for the untouched statements stand as in the previous review, of `ad70fff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | CoarseGeometryOfGroupsDictionary §1.2 | main, heading `### 1.2 Coarse Lipschitz maps and quasi-isometries` | yes | coarse Lipschitz maps with coarse Lipschitz coarse inverse |
| 3.3 | CoarseGeometryOfGroupsDictionary §1.4 | main, heading `### 1.4 Word metrics` | yes | word metric; quasi-isometry of finitely generated groups by finite generating families |
| 3.3 Check | QuasiIsometries §5.2 | open pull request of QuasiIsometries, heading `### 5.2 Finite-index subgroups and finite kernels` | yes | inclusion of a finite-index subgroup is a quasi-isometry |

- Change checked: 119 lines (README 114, `Suggested.lean` 5, the module docstring only); no section, target, source, layer or Lean statement added, removed or changed in substance. Against main the folder is new, 867 added lines, and the pull request changes nothing outside it.
- Library declarations opened at the pins: `Group.Presentation.ker_lift` and `Group.Presentation.isFinitelyPresented_iff_exists_finite_presentation` (`Mathlib/GroupTheory/Presentation.lean`), `Group.Generators` (`Mathlib/GroupTheory/Generators.lean`), `Group.Abelianization`, `SimpleGraph.edist`, the `coeff` field of `MonoidAlgebra`, `Representation.freeCocycle` and `TauCeti.GraphOfGroups.baumslagSolitarRelator` in Tau Ceti.
- Cross-roadmap citations resolved: 3 of 3 (table above).
- Sources: 0 new or changed locators; the previous seeded sample and its limits stand.
- Pull request's text: title and description read against this head; nothing contradicted, and its sentence that the branch contains main is now true. `metadata.toml` has `core = true`.
- Automatic checks: all passed. Dependency check: `depcheck: 84 roadmaps, 329 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 132413b306cb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration of `TauCetiRoadmap/DehnFunctions/Suggested.lean`: succeeds, 16 `sorry` warnings and nothing else; no declaration changed, so the previous `#check @name` comparison and one-tactic probes stand.
- Filed text: none found.

Overlap check: the previous audit of CoarseGeometryOfGroupsDictionary, ThompsonGroupF, AsymptoticDimension, HyperbolicGroups, QuasiIsometries, RightAngledArtinGroups, GromovHyperbolicGroups and RelativelyHyperbolicGroupsAndDehnFilling stands; the change adds no object. Quasi-isometries and word metrics belong to CoarseGeometryOfGroupsDictionary; finite-index invariance is cited from QuasiIsometries; area and Dehn functions belong here. The overlap with GromovHyperbolicGroups remains for human review.

Source independence: changed passages only — the reworded passages (descriptions replacing names) compared with 0 sources, since they carry no locator and the main source is unread; no layer added, removed or reordered. Largest share clayMargalit17, 9 of 14 locators; its text and contents remain unread, so the earlier limitation stands.

Research link: Dehn functions as quasi-isometry invariants of finitely presented groups (Alonso 1990; Gersten 1992, 1993), behind the linear isoperimetric characterisation of hyperbolic groups and the theory of filling invariants; README references and Riley, arXiv:math/0603059, §§2.5–2.7.

Scope: mainstream mathematics — geometric group theory: Riley's chapter in Clay–Margalit (eds.), Princeton University Press 2017 (text unread), Alonso, C. R. Acad. Sci. Paris 311 (1990), Gersten, MSRI Publ. 23, Springer 1992 and LMS Lecture Notes 181, CUP 1993 (venues from Riley's bibliography, arXiv:math/0603059, where the headline theorems are stated).

## Filed text

Filed text: none found.

## Not verifiable

- Carried forward: clayMargalit17, Office Hour 8, including the sampled locators, remains unread; no legal copy was found, so neither its wording nor its table of contents was compared.
- Carried forward: gersten92 is paywalled; fox53 and gersten93 were unavailable through the permitted source service; no legal copy was found for alonso90 or lyndonSchupp77. None was requested again.
- Carried forward: the attribution of the lower bound of §4.2 to gersten92 and of the bounded-conjugator statement of §6.1 to gersten93 remains unverified.

## Source issues

- none

## For the human reviewers

- Reuse: §§1.1–1.2 and the corresponding Lean definitions repeat mathlib4 pull request 42005, `Mathlib/Geometry/Group/DehnFunction.lean`, by the same GitHub author. The README's References credit H. L. Su and J. Springer; the licence question is yours.
- Not tested: the main source, Office Hour 8 of clayMargalit17 (9 of 14 locators), could not be read, so neither the wording nor the arrangement was compared with it.
- Ownership: GromovHyperbolicGroups (open, another author) defines area in its §5.2 and proves the linear bound and its independence of the presentation there, citing neither roadmap; which of the two owns area is undecided.
- Route: the description says the proof of §3.3 is not taken from a source and has no machine check. An earlier review followed the sketch and found no gap; the theorem itself is Alonso's.
