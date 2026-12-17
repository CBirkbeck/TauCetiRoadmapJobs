# Review of CotangentLagrangian (pull request #6794 at 108139c)
Folder: `TauCetiRoadmap/SymplecticGeometry/CotangentLagrangian/`
**Verdict:** needs changes

**Summary.** An incremental re-review: this folder has not changed since the head the previous review read (`4c201a8`); the one commit since then edits `TauCetiRoadmap/ModularFunctorsAndAnomalyReconstruction/Suggested.lean` only. Both findings of the previous review therefore stand: the Maslov index μ of §2.5 is the inertia index τ that WrappedFukayaCategoriesDictionary §9.4 already owns on `main`, and the opening paragraph of §2.5 defines again the linear Lagrangian predicates that Tau Ceti has. The two small corrections and four format notes also stand; nothing is left for a human to decide.

## R01 (P2) — The Maslov index μ of §2.5 is the inertia index τ that WrappedFukayaCategoriesDictionary §9.4 already states on `main`, so the triple index has two owners

An implementer would build the signature of a Lagrangian triple twice, with the same laws (invariance, alternation, vanishing for a repeated Lagrangian, direct sums, sign change with the form), under two names and with no stated comparison. WrappedFukayaCategoriesDictionary §9.4 ("The inertia index of three Lagrangians", on `main`) defines τ(λ₁, λ₂, λ₃) as `sigPos q − sigNeg q` for `q(x₁,x₂,x₃) = σ(x₁,x₂) + σ(x₂,x₃) + σ(x₃,x₁)` on `λ₁ × λ₂ × λ₃`; §2.5 (lines 687–699) defines μ as the signature of `B(a,b) = ω(a₂,b₁)` on `(λ₁+λ₂)∩λ₃` and cites neither §9.4 nor Tau Ceti's `LinearMap.BilinForm.lerayForm`. The two integers agree: on `(ℝe₁, ℝe₂, ℝ(e₁+e₂))` with `ω(e₁,e₂) = 1`, μ is the sign of `B(a,a) = ω(e₂,e₁) = −1`, and τ is the signature of `q = ab − bc − ca`, whose doubled matrix has trace 0 and determinant 2, hence eigenvalues 2, −1, −1 and signature −1. (The previous review also found μ = τ on 4500 exact rational triples.)

§2.5 cannot simply cite §9.4: WrappedFukayaCategoriesDictionary takes §§1.2 and 2.3 of this roadmap, so the citation would close a cycle. The repair that keeps one owner is to state the new material where §9.4 can be cited: in ModularFunctorsAndAnomalyReconstruction itself, or as a section added at the end of Layer 9 of WrappedFukayaCategoriesDictionary. That section cites §9.4 for τ and its laws and states only what §9.4 lacks: the model on `(λ₁+λ₂)∩λ₃` with the equality μ = τ, a proof of the four-term identity (§9.4 only cites it), the group cocycle with its normalisation, the central extension and the change of base Lagrangian, and the rational-to-real comparison. GeometricTopology §1.7 and ModularFunctorsAndAnomalyReconstruction then cite that section instead of §2.5.

## R02 (P2) — The opening paragraph of §2.5 asks to define symplectic orthogonals and Lagrangian subspaces, which Tau Ceti already has and §2.3 of this README already records

Read as written, the paragraph (lines 679–685) produces a further copy of library definitions, and the `*Needs:*` line, which names Mathlib only, confirms that reading: "define symplectic orthogonal subspaces and Lagrangians λ=λ⊥. Develop dimension, symplectic-isomorphism transport … lemmas." Over ℝ these are `TauCeti.SymplecticForm.orthogonal`, `TauCeti.SymplecticForm.IsLagrangian` and `TauCeti.SymplecticForm.IsLagrangian.two_mul_finrank` (`TauCeti/Geometry/Symplectic/Lagrangian/Basic.lean`), which §2.3 lists by name. Over any field, ℚ included, Tau Ceti states the Lagrangian condition as `B.orthogonal L = L` for a nondegenerate reflexive bilinear form, and `LinearMap.BilinForm.lerayForm` with its isometry invariance `LinearMap.BilinForm.lerayForm_map` (`TauCeti/LinearAlgebra/BilinearForm/Lagrangian/Leray/Reduction.lean`) is stated for that predicate.

Smallest change: replace "define … and Lagrangians λ=λ⊥. Develop dimension, symplectic-isomorphism transport" by a citation of §2.3 and of these declarations, name them in the `*Needs:*` line, and keep as targets only what the library lacks (the orthogonal direct sum, the reversal of the form, and the comparison of a rational form with its real extension).

## C01 — The Source line of §2.5 gives no place in Gilmer–Masbaum, and that paper does not contain the four-term identity

A reader cannot find "the finite-dimensional Maslov definition" (line 719) by that name. In arXiv:0912.4706v3 the definition of Lagrangians and of μ is the first paragraph of §2; the sign change under odd permutations and the vanishing for a repeated Lagrangian are Lemma 2.1; the cocycle is formula (2) of §3. The paper states neither the four-term identity nor direct-sum additivity (it refers to Walker and Turaev), so the central identity of §2.5 has no locator; with R01 repaired it has the one §9.4 gives (Kashiwara–Schapira, Theorem A.3.2). The same line names Andersen–Ueno, which the References do not list; the convention meant is their Definition 2.5 and the paragraph after it (arXiv:math/0611087v1, §2).

## C02 — Two laws of §2.5 are named but not stated: "orientation reversal" and "a symplectic group action"

An implementer has to guess both. For a vector space, "orientation reversal" (line 696) should say that the index computed with −ω is −μ(λ₁, λ₂, λ₃). "For a symplectic group action and fixed L" (line 701) should say: a group G acting on V by linear maps preserving ω, with c : G × G → ℤ.

## N01 — The `*Needs:*` line of §2.5 names `QuadraticForm.sigPos` and `QuadraticForm.sigNeg`, which are not declared under those names at the pin

At the pinned Mathlib `sigPos` and `sigNeg` are root-level (`Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`; only that file's module docstring writes the prefixed names). The commit since the last review corrects exactly this in ModularFunctorsAndAnomalyReconstruction's Lean file; line 712 of this README still has the prefixed names, and not in code font.

## N02 — Layer 2's Dependencies, the scope paragraph and the guide to the layers do not mention §2.5

"Within the layer, §2.1 needs §2.0 and §2.4 needs §2.1; §2.2 and §2.3 need neither" (line 739) lists every other section of the layer. If §2.5 stays, a clause would place it.

## N03 — Untouched text: `Suggested.lean` uses a name the pinned Mathlib deprecates

`contMDiff_subtype_val` occurs at twelve places (lines 122–296); the pin asks for `contMDiff_subtypeVal`. The file elaborates; these are its only warnings besides `sorry`.

## N04 — Untouched text: two points of form in Layer 4

The anchor line before the Layer 4 heading (line 1001) is linked from no roadmap. In §4.1 the differential is written `η − r*η` where the target of the same section has `η − r*(i*η)`.

## Previous findings

- R01 — not repaired: §2.5 unchanged, "define μ(λ₁,λ₂,λ₃) as the integer sigPos−sigNeg after realification", with no citation of WrappedFukayaCategoriesDictionary §9.4. Written again as R01.
- R02 — not repaired: lines 679–681 unchanged, "define symplectic orthogonal subspaces and Lagrangians λ=λ⊥"; the `*Needs:*` line names Mathlib only. Written again as R02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| R01: μ of §2.5 against τ of WrappedFukayaCategoriesDictionary §9.4 | (ℝe₁, ℝe₂, ℝ(e₁+e₂)), ω(e₁,e₂)=1 | μ: B(a,a)=ω(e₂,e₁)=−1. τ: q=ab−bc−ca; 2q has trace 0, det 2, eigenvalues 2,−1,−1; signature −1 | equal; same invariant | R01 |
| R02: predicates of the first paragraph of §2.5 | Tau Ceti at the pin | `SymplecticForm.orthogonal` and `IsLagrangian` are defs in `Lagrangian/Basic.lean`; `IsLagrangian.two_mul_finrank` there; `lerayForm`, `lerayForm_map` in `Leray/Reduction.lean` | already in the library | R02 |
| N01: names in the `*Needs:*` line | Mathlib at the pin | `def sigPos : ℕ` declared with no enclosing `QuadraticForm` namespace; §9.4 on `main` says the same | prefixed names absent | N01 |

The rows for the other statements of §2.5 stand as in the previous review, of `4c201a8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.5 (unchanged) | no other roadmap (its `*Needs:*` names Mathlib only) | — | — | the uncited owners are R01 and R02 |

- Change since `4c201a8`: 0 lines in this folder; one file outside it, in ModularFunctorsAndAnomalyReconstruction, a folder that is the pull request's own. Nothing changed outside the pull request's own folders.
- Library declarations opened at the pins: 7 (Mathlib `sigPos`, `sigNeg`; Tau Ceti `SymplecticForm.orthogonal`, `SymplecticForm.IsLagrangian`, `SymplecticForm.IsLagrangian.two_mul_finrank`, `LinearMap.BilinForm.lerayForm`, `LinearMap.BilinForm.lerayForm_map`).
- Cross-roadmap citations resolved: WrappedFukayaCategoriesDictionary §9.4 read again on `main` (its definition of τ, and its `*Needs:*` lines citing CotangentLagrangian §§1.2 and 2.3); the consumers' citations of §2.5 (GeometricTopology §1.7, ModularFunctorsAndAnomalyReconstruction, five `*Needs:*` lines) read at this head.
- Automatic checks: the targeted build passes with `sorry` and the twelve deprecation warnings of N03; the anchor line is N04. Dependency check: `depcheck: 40 roadmaps, 132 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 8 `declaration uses sorry` warnings and 12 deprecation warnings, no error. The file is unchanged, so the binder comparison and the one-tactic probe were not repeated.
- The pull request's text: the sentence on this folder ("§2.5: the actual finite-dimensional Maslov form/signature, four-term identity and normalized integer cocycle") agrees with the head; the commit since the last review changes nothing it describes.
- Seeded sample: none of the sampled sections is in a changed passage (there is none); §2.5's locators are as in C01.

Overlap check: read ContactGeometry, IntegrableSystems and HamiltonianReduction on `main` and the open HamiltonianSystems and SymplecticGeometry: nothing shared with §2.5. The triple index is owned by WrappedFukayaCategoriesDictionary §9.4 on `main` (R01).

Source independence: changed passages only: no passage changed since `4c201a8`, so none was compared again; the previous comparison (3 passages, 2 sources, none shared) stands. Largest share CannasDaSilvaLSG, 17 of the 21 lines that cite a source. Contents not compared: no layer added, removed or reordered.

Research link: Layer 4 is Weinstein's Lagrangian neighbourhood theorem (1971) and Gotay's coisotropic embedding theorem (1982), consumed by FukayaTheory and HeegaardFloer. The new §2.5 is the Maslov index of Walker and Turaev as used by Gilmer–Masbaum (2013) for extended mapping class groups and TQFT. This rests on the README's sources and on GilmerMasbaum §§1–3.

Scope: mainstream mathematics — the pull request adds §2.5 to a roadmap on `main`; its statement is in Gilmer–Masbaum, Forum Math. 25 (2013) 1067–1106 (journal reference read on the arXiv record of 0912.4706) and Kashiwara–Schapira, Sheaves on Manifolds, Springer 1990, §A.3 (as cited on `main`, not opened). No cited author matches the pull request's author.

## Not verifiable

- Kashiwara–Schapira §A.3 (the four-term identity's locator proposed in C01): not in the sources cache; taken from WrappedFukayaCategoriesDictionary §9.4, which records it as uncertified.

## Source issues

- none

## For the human reviewers

- none
