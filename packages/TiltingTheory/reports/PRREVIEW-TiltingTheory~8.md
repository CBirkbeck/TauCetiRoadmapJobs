# Review of TiltingTheory (pull request #6445 at fc44360)
Folder: `TauCetiRoadmap/RepresentationTheory/TiltingTheory/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines changed since `180d73c` finds no finding. The only change is the `*Needs:*` line of T3.0c, which now names the Mathlib instance that gives exactness of filtered colimits of modules; the instance exists at the pin with the stated universe and file. No small correction and no format note; the three questions for the human reviewers stand unchanged.

## Previous findings

- (The previous report had no finding R01.) N01 — repaired: "Exactness of filtered colimits of modules via Mathlib’s instance `AB5 (ModuleCat.{u} R)` in `Mathlib/Algebra/Category/ModuleCat/AB.lean`."

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| T3.0c, semi-free modules are K-flat (the statement the changed `*Needs:*` line serves) | filtration `0 = F₀ ⊆ F₁ ⊆ …` with graded-split steps, `N` acyclic; `D = R`, `F = R` | each `Fᵢ ⊗ N → Fᵢ₊₁ ⊗ N` injective with quotient a sum of shifts of `N`; `H(colim Fᵢ ⊗ N) = colim H(Fᵢ ⊗ N) = 0` needs exact ℕ-indexed colimits of `R`-modules: `AB5 (ModuleCat.{u} R)`, `R : Type u`, any ring | holds; the cited instance gives exactly the step used (ℕ is a small filtered category) | none |

The rows for untouched statements stand as in the previous review, of `180d73c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| T3.0c | DGAInfinity §1.3 | yes | yes | DG modules and bimodules; citation unchanged by the diff |
| T3.0c | DGAInfinity §5.1 | yes | yes | derived categories and semi-free resolutions; unchanged |
| T3.0c | DGAInfinity §6.3 | yes | yes | Morita equivalences; unchanged |

- Library declarations opened at the pin: 1. `instance : AB5 (ModuleCat.{u} R)` for `(R : Type u) [Ring R]` in `Mathlib/Algebra/Category/ModuleCat/AB.lean`; `AB5` is `AB5OfSize.{v, v}` of `Mathlib/CategoryTheory/Abelian/GrothendieckAxioms/Basic.lean` (exact colimits over small filtered categories). The README's name, universe and file agree with the pin.
- Cross-roadmap citations resolved: 3 (DGAInfinity §§1.3, 5.1, 6.3, headings present on main).
- Source locators checked: none; the diff adds or changes no source locator, and none of the eight seeded targets lies in the changed line.
- Elaboration: `Suggested.lean` (unchanged since `180d73c`) elaborates with 19 `sorry` warnings and nothing else.
- Dependency check output: `depcheck: 37 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed on this head. Changes outside the folder: none.
- Pull request text: read against this head; the changed line alters nothing the title or description states (T3.0c, the supplier sections and the 19 `sorry` targets are as described).
- Record: the diff adds, removes or renames no layer, heading or Lean declaration.
- Overlap check: read RealizationAndSimpleMindedCollections, LocalizationOfDGCategories, StratifiedAlgebras, ArtinAlgebras, NoncommutativeFlatness, DGAInfinity, DerivedModuleAlgebra; nothing shared beyond what the previous review recorded (the one-sided K-flat criterion over a DG algebra is owned here in T3.0c; DerivedModuleAlgebra §0.2 has the commutative case, cited).

Source independence: changed passages only; 1 passage compared (the `*Needs:*` line of T3.0c, which cites no source and shares no wording with one); largest share K21, as in the previous review; no layer is added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 3 states Rickard's derived Morita theorem (1989) and Miyashita's equivalences (1986), the Chen–Ye (2016) and Chen (2023) pseudo-identity factorizations, and the negative answers to Rickard's 1991 question by Hu–Xi–Zhang and Jinbi Zhang (arXiv 2026); Layer 2 is Auslander–Reiten (1991). Rests on the README's references and the texts read.

## Not verifiable

- [AH] Definition 3.2 and Remark 3.3: the host of the symposium text is in no licence class of the sources service (untouched).
- [KeT] §6.1: an image scan read through OCR; its printed pages could not be confirmed (untouched).
- [Ri], [Ri91], [Miy86], [BB], [HRS], [AR], [AS], [Bass], [W94], [Ha88], [CPS86]: publisher pages, untouched citations, as in the previous review.

## Source issues

- none

## For the human reviewers

- **Scope.** The headline T3.0e rests on two arXiv preprints of 2026, [HXZ] (2608.09062v2) and [JZ] (2608.15031v1), not yet refereed; HXZ's acknowledgements say an AI system suggested the condition of its Lemma 4.3. The obstruction computation was rechecked in an earlier review.
- **Licence.** [AH] is linked on `www.mathsoc.jp` (README reference list), a host the sources service does not classify; the text was not read.
- **Not tested.** [Ke94] is an image scan on the author's page, read through OCR: §6.3 and §§8.2–9.2 were legible enough to compare, but several lines of the proof of the lemma in §6.3 were not.
