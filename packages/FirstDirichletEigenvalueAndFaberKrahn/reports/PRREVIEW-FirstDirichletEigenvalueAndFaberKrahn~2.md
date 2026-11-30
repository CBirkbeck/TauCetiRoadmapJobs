# Review of FirstDirichletEigenvalueAndFaberKrahn (pull request #3220 at f3d733d)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. The three sentences on coercivity over bounded sets now carry "positive dimension", and the new Check on the one-point space in dimension 0 was recomputed and holds. There are no findings, no small corrections and no format notes; `Suggested.lean` elaborates with `sorry` as its only warning. Two points remain for the human reviewers, as before.

## Previous findings

- R01 — repaired: "coercivity holds on every bounded `Ω` in positive dimension" (1.3, line 114); "as on every bounded set of positive dimension" (Summary, line 9); first Check of 1.3 restricted likewise, with a new dimension-0 negative control (lines 132–134).
- N01 (format note) — repaired: the module docstring now says "every headline theorem of the README is statable at the pins and is stated here".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.3 commentary: coercivity on bounded sets of positive dimension | `(0, 1)` in dimension 1; `ι = ∅`, one point; pinned `Fin (n + 1)` section | Poincaré: `π² ∫u² ≤ ∫u′²`, `C > 0` exists; point: form `≡ 0`, no `C`; library derives it on `Fin (n + 1)` only | holds |
| 1.3 new Check (dimension 0) | `ι = ∅`, `Ω` the one-point space, `φ = 1` | volume `1`, `∫ φ² = 1`, `∇φ = 0`, quotient `0/1 = 0`, so `λ₁ = 0`; `IsCoercive` needs `C·‖u‖² ≤ 0` with `C > 0`, `‖1‖ = 1`: none | holds |
| 1.3 first Check (positivity) | `(0, 1)`; one point | `λ₁ = π² > 0`; point excluded by the new qualifier (`λ₁ = 0` there) | holds |
| 1.3 statement against the dimension-0 Check | `ι = ∅`, `Ω` nonempty | no `hcoercive` exists, so the statement is vacuous; no clash with `λ₁ = 0` | consistent |
| Dimension-0 cases of 3.1, 3.2, 3.4 against the new Check | one point | 3.1: ball equals `Ω`, `0 ≤ 0`; 3.2: `h = 0`, `0 ≤ 0`; 3.4: hypothesis fails | consistent |

The rows for the untouched statements stand as in the previous review, of `863ab8a`.

- Changed passages: 3 README passages and 1 docstring sentence read against the diff; no Lean statement changed.
- Library declarations opened at the pin: Mathlib `IsCoercive` (`∃ C, 0 < C ∧ ∀ u, C * ‖u‖ * ‖u‖ ≤ B u u`); Tau Ceti `TauCeti.PDE.firstDirichletEigenvalue_pos` (`TauCeti/Analysis/PDE/Spectrum/Basic.lean` line 358: needs coercivity, boundedness, symmetry, nonemptiness, any finite `ι`) and the `Euclidean` section (line 598, on `Fin (n + 1)`).
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `sorry` the only warning (10 theorems); the 13 elaborated signatures are unchanged since the previous review.
- Pull request text: title and description read against this head; no sentence is contradicted (the description says "with a coercive energy form, bounded or not" and makes no claim about every bounded set); nothing changed outside the folder.
- Seeded sample: only 1.3 falls in the changed passages; the changed text carries no source locator.

Overlap check: read Isoperimetry, PDE (main and its open revision), GeometricMeasureTheory, GaussianIsoperimetryAndClusters, MarkovDiffusionOperators, ProjectionsSlicesAndKakeya; nothing shared. PDE §4.4 owns the library eigenvalue on bounded sets, this roadmap the `[0, ∞]`-valued infimum on arbitrary open sets, joined by 1.3; Isoperimetry owns the estimate of §5.2 that 3.1 cites. The change adds no object.

Source independence: changed passages only; 4 passages compared with 2 sources, none shared (the added sentences have no counterpart in either source); largest share Brasco2018, 6 of 10 locators; contents compared with Brasco2018 in the previous review: independent, and the change adds, removes and reorders no layer.

Research link: 3.4 is the `p = 2` case of the Hersch–Protter estimate that Brasco (2018) extends to the `p`-Laplacian; 3.1–3.3 are the Faber–Krahn and Cheeger bounds that Kawohl–Fridman (2003) use to study `λ_p → h` as `p → 1`. Rests on both sources as read.

## Not verifiable

- Hersch (1960), Protter (1981) and Cheeger (1970): not opened; the README attributes through Brasco and Kawohl–Fridman and gives them no locator.
- The source of Isoperimetry §5.2 (Bianchi–Gardner–Gronchi–Kiderlen, Theorem 5.8): not re-read; only the section's statement on main was compared with the contract here.

## Source issues

- **Misprint** in Brasco2018 at §1.1, p. 2, the sentence after (1.1): the source says the equality (1.1) is sharp; it should be that the inequality (1.1) is sharp; affects nothing.

## For the human reviewers

- **Scope.** The route of 3.4 (a vector field from the distance function) is the author's own, not taken from a refereed source; Brasco2018 proves the statement by a polyhedral reduction. The five steps were recomputed in the previous review.
- **Licence.** Brasco2018 is cited as the arXiv preprint v1; whether its numbering matches a published version was not checked. KawohlFridman2003 was read from the DML-CZ archive.
