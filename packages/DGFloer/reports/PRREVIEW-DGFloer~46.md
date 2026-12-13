# Review of DGFloer (pull request #5291 at 2e24c0c)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review at the same head as the previous review (0 changed lines in the folder), this time reading the pull request's title and description against the change. Every sentence of the description agrees with the head and the pinned Tau Ceti, and the sentence the previous review corrected ("Every Own item in Layers 0–2 …") has been replaced by one that matches the change. There is no finding; four small corrections (three on untouched text, for a separate pull request) and three format notes are carried over, none blocking. Nothing is left for a human to decide.

## C01 — The mod-2 vanishing headline of `Suggested.lean` is proved at the pin, by a declaration the new sentence of 1.4 does not name

The sentence the change adds to 1.4 (`README.md` lines 563–565) gives Tau Ceti's form as `TauCeti.isUniquelyTwoDivisible_homotopyGroup_of_subsingleton_singularHomology`, over a ring `k ≃+* ZMod 2`. The same file (`TauCeti/AlgebraicTopology/Homotopy/ModTwoVanishing.lean`) also has `TauCeti.isUniquelyTwoDivisible_homotopyGroup_of_isZero_singularHomology_mod_two`, whose hypotheses are those of `bijective_sq_homotopyGroup_of_mod_two_acyclic`: any universe, the `ℤ`-module `ULift (ZMod 2)`. A scratch copy of the Lean statement closes from it in three lines (`ModuleCat.isZero_iff_subsingleton` for the hypothesis, `TauCeti.isUniquelyTwoDivisible_iff` for the conclusion; rerun this round, no error), so the `sorry` asks an implementer for nothing.

Name that declaration in the sentence as well, and treat the Lean statement as the file already treats the source's Lemma 3.41: list it in the module docstring as pinned and not restated.

## C02 — Untouched text: the Checks of 0.1 give the identity cube the boundary `(1) − (0)`, the opposite of the convention 1.1 states

`README.md`, the first and third Checks of 0.1 (lines 262 and 266). The paragraph of 1.1 (line 300) says "the cubical boundary of a `1`-cube `c` is `c(0) − c(1)`", which is the pinned formula (`TauCeti.rawCubicalChainComplex_d_rawCubicalChainOfCube` in `TauCeti/AlgebraicTopology/Singular/Cubical/ChainComplex.lean`), so the identity cube of `I` has boundary `(0) − (1)`. The change neither touches nor relies on the two Checks. For a separate pull request: write the boundary as `(0) − (1)`, or say that the fundamental chain of `I` with its standard orientation is minus the identity cube.

## C03 — Untouched text: seven supplier gaps inherited from `main`

`gap:genus-zero-stable-map-compactness` is cited in Layer 7 (`README.md` lines 2275 and 2320) and set out as a contract under "What AnalyticStableMaps must provide" (lines 4700–4729). For a separate pull request: state the compactness package as a new section at the end of AnalyticStableMaps' layer on compactness and cite it, or state it in this roadmap.

## C04 — Untouched text: the supplier contracts name a Tau Ceti declaration and a file that are not at the pin

`README.md` line 4581, in the supplier contracts from Tau Ceti: no declaration `TauCeti.singularChainFiltration` exists at the pin (the string occurs only inside longer names such as `isZero_homology_cokernel_singularChainFiltration`), and `TauCeti/AlgebraicTopology/Singular/FilteredSpace` is a directory there (`Basic.lean`, `Exhaustive.lean`). For a separate pull request: name the declaration that carries the filtration and the file as it is.

## N01 — "over any ring `k ≃+* ZMod 2`" omits that `k` lies in the universe of `Y`

In the new sentence of 1.4 (line 564): the declaration has `{k : Type u} [CommRing k]` and `{Y : Type u}`. A clause "in the universe of `Y`" would say so.

## N02 — Untouched text: source locators that are line numbers of a private text extraction

About sixty places, for example "`barraud-cornea-serre` lines 541–557" in 0.1 (line 248). A reader holding the paper cannot resolve them; the lemma or proposition number beside each is enough. For a separate pull request.

## N03 — Untouched text: the heading of Layer 0 has no blank line before it

`## Layer 0` (line 235) follows the last bullet of the conventions directly. For a separate pull request.

## Previous findings

- none: the previous review, of the same head, had no finding (R). Of its small corrections, C02 (the description's "Every Own item in Layers 0–2 is now on Tau Ceti main") is repaired: the description now reads "Mod-2 vanishing (1.4) and two examples of Layers 0 and 2 are in Tau Ceti; this names the declarations." Its C01, C03, C04, C05 stand as C01–C04 here; its N01–N03 stand.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Description: "README-only … touches only the DGFloer roadmap"; "`Suggested.lean` is unchanged" | diff against `main`, inside and outside the folder | one file, `README.md`, 6 insertions and 3 deletions; nothing outside the folder; 0 Lean declarations changed | true | none |
| Description, 1.4 bullet: coefficients in any `k ≃+* ZMod 2`, conclusion `IsUniquelyTwoDivisible` | `#check` of the declaration at the pin | `{k : Type u} [CommRing k] (e : k ≃+* ZMod 2) {Y : Type u} [SimplyConnectedSpace Y]`, `H_{i+1}(Y; k)` subsingleton; conclusion `IsUniquelyTwoDivisible (Additive (π_ (n+2) Y y))` | true | N01 (README sentence) |
| 1.4 against the Lean headline `bijective_sq_homotopyGroup_of_mod_two_acyclic` | scratch proof from the `ℤ`-module sibling; negative control `Y = S²` | proof closes, no error; `H₂(S²; 𝔽₂) = 𝔽₂ ≠ 0` and `π₂ = ℤ` not 2-divisible, so hypothesis and conclusion fail together | true; proved at the pin | C01 |
| Description, Layer 0 bullet: `C^□_*(Ω pt) ≅ C^□_*([0,∞))` | `bijective_cubicalChainDGAlgHom_lengthHom`, read in source | `[Subsingleton X]`; `cubicalChainDGAlgHom R (lengthHom x)` bijective, inverse induced by constant loops | true | none |
| Description, Layer 2 bullet: `Circle.freeLoopHomotopyEquiv : C(S¹, S¹) ≃ₕ ℤ × S¹` | definition read in source; `f = id`, `f` constant `z` | `f ↦ (f.circleDegree, f 1)`: `id ↦ (1, 1)`, constant `↦ (0, z)`; inverse `(n, z) ↦ (w ↦ z·wⁿ)` | true | none |
| Description: the 1.1 sign correction "has since landed on main separately" | history of the folder on `main`; line 300 of the head | `main` carries the change "the cubical Hurewicz isomorphism in degree one sends a loop to minus its cube"; the diff of this pull request has no line of 1.1 | true | none |
| Title: "sync Layers 0–2 with Tau Ceti" | the three hunks | one hunk in each of Layers 0, 1 and 2, each naming a pinned declaration | consistent | none |
| The record: README at the merge base against the head | layer by layer | 12 layers on both sides; 0 headings, items or Lean declarations removed | kept | none |

The rows of the previous review for statements not listed here stand as in the previous review, of `2e24c0c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | AlgebraicTopology §4.10 | yes, on `main` | yes: CW approximation and weak equivalences | unchanged by the diff; as in the previous review |
| 1.4 | AlgebraicTopology Stages 5.5, 8.3, 8.8c | yes, on `main` | yes: Serre applications, absolute Hurewicz, Eilenberg–MacLane models | as above |

- Source locators checked: 0. The folder did not change since the previous review, and the three sentences the pull request adds carry no source locator; the README flags none as unverified.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 5: the two mod-2 theorems (`AlgebraicTopology/Homotopy/ModTwoVanishing.lean`), `TauCeti.isUniquelyTwoDivisible_iff` (`Algebra/Module/LocalizedModule/TwoDivisible.lean`), `bijective_cubicalChainDGAlgHom_lengthHom` (`AlgebraicTopology/DGLocalSystem/Point.lean`), `Circle.freeLoopHomotopyEquiv` (`Topology/Circle/FreeLoop.lean`).
- Cross-roadmap citations: the diff adds none; no cited id is dropped by an open pull request and none is defined only by an open revision.
- Elaboration of `TauCetiRoadmap/DGFloer/Suggested.lean`: seven `sorry` warnings (lines 83, 109, 142, 165, 195, 218, 244), nothing else. One-tactic probe: the mod-2 headline only (C01); the file is unchanged.
- Dependency check: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The automatic checks all pass; nothing changes outside the folder.
- Overlaps: the one other open pull request that touches this roadmap (the marking of core roadmaps) merges cleanly with this head.
- Description against the change: 7 statements checked (table above), none contradicted; the change removes no section, headline or declaration and adds or drops no supplier, so nothing is left unstated.
- Downstream use: not repeated (an incremental re-review).

Overlap check: read DGFloerPartII, HeegaardFloer, FukayaTheory, HamiltonianFloerOperations; nothing shared. The change adds no object.

Source independence: changed passages only: 0 lines changed since the previous review; the 3 passages the pull request adds were compared with 0 sources (none carries a source locator) and with the docstrings of the three cited Tau Ceti declarations, none shared beyond the formula `f ↦ (deg f, f 1)`; largest share `bdho-cotangent`, as on `main`; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: The headline targets are Theorems A, C, J, K, L and M of Barraud–Damian–Humilière–Oancea (2024), built on their DG Morse homology (2023), Barraud–Cornea (2004) and Abouzaid's Viterbo theorem (2013); the changed 1.4 feeds their Theorem 5.15. Rests on the README's references.

## Not verifiable

- The description's "the declarations cited were checked against Tau Ceti main": Tau Ceti beyond the pin was not read; the three declarations exist at the pin with the statements the description gives.

## Source issues

- none

## For the human reviewers

- none
