# Review of DGFloer (pull request #5291 at ee88256)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 30 changed lines since `52ce718`. The four changed passages (the cubical Hurewicz sign in 1.1 and its two Checks, the Tau Ceti form of mod-2 vanishing in 1.4, the examples of Layers 0 and 2) were read against the pinned Tau Ceti, and each says what the cited declaration says. One finding: the corrected 1.1 now states the cubical boundary of a `1`-cube as `c(0) − c(1)`, and the two Checks of 0.1 still give the identity cube the boundary `(1) − (0)`, so the README contradicts itself and the Checks are false for the chains Layer 0 uses. There are five small corrections and three format notes; nothing is left for a human to decide.

## R01 (P2) — The Checks of 0.1 give the identity cube the boundary `(1) − (0)`, the opposite of the convention the corrected 1.1 states

An implementer fixing the orientation of the fundamental chains of 0.1 from its Checks gets the sign that 1.1, forty lines later, says is wrong, and every representing chain system of Layers 5 and 8 inherits the choice. The new text of 1.1 (line 300) says "the cubical boundary of a `1`-cube `c` is `c(0) − c(1)`", which is the pinned convention: `TauCeti.rawCubicalChainComplex_d_rawCubicalChainOfCube` (`TauCeti/AlgebraicTopology/Singular/Cubical/ChainComplex.lean`) gives `d c = Σ_i (−1)^i (face i 0 c − face i 1 c)`, so for the identity cube of `I` the value is `(0) − (1)`. The first Check of 0.1 (line 262) reads "`I` has fundamental chain the identity cube, with boundary `(1) − (0)`", and the third (line 266) repeats `(1) − (0)` for `[0, 1] ⊔ S¹`. Both were consistent with the old 1.1 ("a path and its cube agree in `H₁`, with no sign"); the change corrects 1.1 and leaves them behind, although Layer 0 says its chains are Tau Ceti's.

The smallest repair is in the two Checks: either keep the identity cube and write its boundary as `(0) − (1)`, or, if the fundamental chain of `I` with its standard orientation is meant to have boundary `(1) − (0)`, say that it is minus the identity cube. The second Check (the square) should then be read against the same formula.

## C01 — The mod-2 vanishing headline of `Suggested.lean` is proved at the pin, by a declaration the new sentence of 1.4 does not name

The new sentence of 1.4 (line 561) says Tau Ceti states the theorem as `TauCeti.isUniquelyTwoDivisible_homotopyGroup_of_subsingleton_singularHomology`, the form over a ring `k ≃+* ZMod 2`. The same file (`TauCeti/AlgebraicTopology/Homotopy/ModTwoVanishing.lean`) also has `TauCeti.isUniquelyTwoDivisible_homotopyGroup_of_isZero_singularHomology_mod_two`, whose hypotheses are exactly those of `bijective_sq_homotopyGroup_of_mod_two_acyclic`: any universe, the `ℤ`-module `ULift (ZMod 2)`. A scratch copy of the Lean statement closes from it in four lines (`ModuleCat.isZero_iff_subsingleton` for the hypothesis, `TauCeti.isUniquelyTwoDivisible_iff` and `zpow_ofNat` for the conclusion), so the `sorry` asks an implementer for nothing.

Name that declaration in the sentence as well, and treat the Lean statement as the file already treats the source's Lemma 3.41: list it in the module docstring as pinned and not restated.

## C02 — Another open pull request rewrites the same paragraph and Checks of 1.1, and the two do not merge

The pull request "DGFloer: the cubical Hurewicz isomorphism in degree one sends a loop to minus its cube" (#4332, same author) changes the same lines of 1.1 with the same correction in other words (it cites `TauCeti.singularCubicalHomologyIso_inv_cubicalHurewicz_circleGenLoop` and `HomotopyGroup.cubicalHurewiczHom_zero_eq_neg_hurewiczCubicalHomologyAddEquiv` in the Checks); the two heads conflict in `TauCetiRoadmap/DGFloer/README.md`. The description names neither the other pull request nor an order. Say which of the two carries the 1.1 correction and close or rebase the other.

## C03 — The description's "Every Own item in Layers 0–2 is now on Tau Ceti main" is not what the head records

The head still words as owned, with no Tau Ceti declaration named: the fundamental chains of manifolds with corners (0.1), the Hurewicz isomorphism in an arbitrary universe (1.1; the cubical form cited is stated for `X : TopCat.{0}`), the independence of the Pontryagin–Thom collapse from the tube (1.5), the local triviality of evaluation on `Diff(M)` (1.6). A reader of the description would expect those items to carry declarations. Text that matches the change: "The cubical form of 1.1, mod-2 vanishing in 1.4 and two examples are now in Tau Ceti; this names the declarations and corrects the sign in 1.1."

## C04 — Untouched text: seven supplier gaps inherited from `main`

`gap:genus-zero-stable-map-compactness` is cited in Layer 7 (`README.md` lines 2268 and 2313) and set out as a contract in the supplier contracts (the six bullets of lines 4686–4703). The change does not touch them. For a separate pull request: state the compactness package as a new section at the end of the supplier's layer on stable maps and cite it, or state it in this roadmap.

## C05 — Untouched text: the two small corrections of the previous review do not apply here

They concerned the third bullet of 4.1 as another pull request (#4342) rewrites it; that text is not on this branch, and the two pull requests merge cleanly.

## N01 — "over any ring `k ≃+* ZMod 2`" omits that `k` lies in the universe of `Y`

In the new sentence of 1.4 (line 562): the declaration has `{k : Type u}` and `{Y : Type u}`. A clause "in the universe of `Y`" would say so.

## N02 — Untouched text: source locators that are line numbers of a private text extraction

For example "`hatcher-at` lines 7250–7255" in the third Check of 1.1 (line 318), next to the changed Checks. A reader holding the book cannot resolve them; the theorem number (Hatcher, Theorem 2A.1, proof) is enough. For a separate pull request.

## N03 — Untouched text: layer headings without a preceding blank line

`## Layer 0` (line 234) follows the last bullet of the conventions directly. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1: the cubical Hurewicz isomorphism sends a loop to minus its `1`-cube | `hurewiczCubicalHomologyAddEquiv_ofMul_of_mk` at the pin; `S¹`; constant loop | Pin: image `= −cubicalHurewicz ℤ γ`. Boundary of a `1`-cube: `face 0 0 − face 0 1 = c(0) − c(1)`. Constant loop: both sides `0` | true | none |
| 1.1 Check 1: Stage 8.3's map sends the standard loop to the cube's class | composite of the two cited signs | `hurewiczHom = −hurewicz₁` (one sign), comparison of Stage 8.3's class with the cube: no sign; total `+1`; Tau Ceti's: `−1` | true | none |
| 1.1 Check 2: a path and its cube differ by `−1` in `H₁` | model interval | Image of the `1`-simplex has boundary `(1) − (0)`; identity cube `(0) − (1)`; the sum is a cycle in contractible `I`, so a boundary | true | none |
| 0.1 Checks 1 and 3 (untouched, contradicted by the change) | identity cube of `I` in Tau Ceti's chains | README: `(1) − (0)`; pin: `(0) − (1)` | false as written | R01 |
| 1.4: Tau Ceti's form of mod-2 vanishing | declaration read at the pin; scratch proof of the Lean headline | `k : Type u`, `e : k ≃+* ZMod 2`, `SimplyConnectedSpace Y`, conclusion `IsUniquelyTwoDivisible (Additive (π_ (n+2) Y y))`, i.e. `x ↦ 2 • x` bijective; headline closes from the `ℤ`-module sibling | true | C01, N01 |
| Layer 0 example: `C^□_*(Ω pt) ≅ C^□_*([0, ∞))` | `bijective_cubicalChainDGAlgHom_lengthHom` | `[Subsingleton X]`; the DG algebra map induced by the duration is bijective, inverse from constant loops | true | none |
| Layer 2 example: `𝓛S¹ ≃ ℤ × S¹` | `Circle.freeLoopHomotopyEquiv`; `f = id`, `f` constant | `toFun f = (f.circleDegree, f 1)`: `id ↦ (1, 1)`, constant `z ↦ (0, z)`; degree-`0` component `≃ S¹` through constants | true | none |
| The record: README at the merge base against the head | layer by layer | 12 layers on both sides; no heading, item or Lean declaration removed; four passages reworded, no statement dropped | kept | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | AlgebraicTopology Stage 8.3 | yes, on `main` | yes: the Hurewicz map whose degree-one value is the negative of Tau Ceti's | citation unchanged by the diff; the changed sections add no cross-roadmap citation |
| 1.4 | AlgebraicTopology §4.10 | yes, on `main` | yes: CW approximation of path-connected spaces and weak-equivalence invariance of homology | cited by the one-step lemma on which the changed mod-2 vanishing paragraph rests (its own *Needs:* is that lemma); citation unchanged by the diff |
| 1.4 | AlgebraicTopology Stage 5.5 | yes, on `main` | yes: the fibration long exact sequence and the homological Serre spectral sequence with coefficient maps, no finite-type restriction | as above; used with `𝔽₂` coefficients over a simply connected base |
| 1.4 | AlgebraicTopology Stage 8.3 | yes, on `main` | yes: the absolute Hurewicz theorem for an `(n−1)`-connected pointed space | as above; only bijectivity is used, so the sign of the degree-one map does not enter |
| 1.4 | AlgebraicTopology Stage 8.8c | yes, on `main` | yes: the functorial `K(A, n)`, its uniqueness (Hatcher Proposition 4.30) and the loop identification through the based path fibration | as above |

- Source locators checked: 3 (`bdho-cotangent` Proposition 5.11 at line 4154 and Theorem 5.12 at line 4204; `hatcher-at` Theorem 2A.1 at line 7230); of the fifteen seeded targets only 1.4 meets the change, and the changed sentence there carries no locator.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 11, among them `hurewiczCubicalHomologyAddEquiv` and its value on a loop (`Homotopy/Hurewicz/One/Cubical.lean`), `GenLoop.hurewicz_hom_one_eq_neg_loopClass` (`Hurewicz/One/Comparison.lean`), `rawCubicalChainComplex_d_rawCubicalChainOfCube`, `singularToCubical_app_f_zero_simplexChain`, the two mod-2 theorems, `IsUniquelyTwoDivisible`, `bijective_cubicalChainDGAlgHom_lengthHom`, `Circle.freeLoopHomotopyEquiv`. All nine names the diff adds exist there.
- Cross-roadmap citations: the diff adds none; AlgebraicTopology, DGFloerPartII, ExponentialSumsAndCircleMethodPartII, StableHomotopyKTheory and TangentialBordism cite Layer 0 or Layer 1 items 1–4, whose ids and subjects are unchanged.
- Elaboration of `TauCetiRoadmap/DGFloer/Suggested.lean`: seven `sorry` warnings (lines 83, 109, 142, 165, 195, 218, 244), nothing else. The file is unchanged; the one-tactic probe was run on the mod-2 headline only (C01).
- Dependency check: `depcheck: 30 roadmaps, 141 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The automatic checks all pass; nothing changes outside the folder.
- Overlaps: ten other open pull requests touching this roadmap merge cleanly with this head; one conflicts (C02). No cited id is dropped and none is defined only by an open revision.
- The description against the head: the four bullets hold; the opening sentence does not (C03); "`Suggested.lean` is unchanged" holds.
- Downstream use: not repeated (a review of a change); the statements the change touches are the sign of 1.1, consumed by DGFloerPartII 1.3 and by Layer 10 item 4 through `H₁(Ω²Q) ≅ π₃(Q)`, where only bijectivity is used.

Previous review (of another pull request on this roadmap): it had no finding. Its two small corrections concern text not on this branch (C05); its two format notes are not repaired and lie in untouched text (N02, N03).

Overlap check: read DGFloerPartII, HeegaardFloer, FukayaTheory, HamiltonianFloerOperations; nothing shared. The change adds no object; the cubical Hurewicz form stays this roadmap's 1.1.

Source independence: changed passages only: 4 passages compared with 2 sources (`bdho-cotangent` §5, `hatcher-at` §2.A) and with the docstrings of the cited Tau Ceti declarations; none shared with the sources (the sentence on the two boundary conventions follows the library's docstring, a formula that can be written one way); largest share `bdho-cotangent`, as on `main`; the arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: The headline targets are Theorems A, C, J, K, L and M of Barraud–Damian–Humilière–Oancea (2024), built on their DG Morse homology (2023), Barraud–Cornea (2004) and Abouzaid's Viterbo theorem (2013); the changed 1.1 and 1.4 feed their Proposition 5.11 and Theorem 5.15. Rests on the README's references and `bdho-cotangent` §5.

## Not verifiable

- "Every Own item in Layers 0–2 is now on Tau Ceti main": checked at the pin only, where the items listed in C03 have no declaration; Tau Ceti's main branch beyond the pin was not read in full.

## Source issues

- none

## For the human reviewers

- none
