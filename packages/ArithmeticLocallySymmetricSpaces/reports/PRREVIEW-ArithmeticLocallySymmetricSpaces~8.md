# Review of ArithmeticLocallySymmetricSpaces (pull request #4371 at a98a092)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1 changed lines since `14cbec9`. The one added sentence, which fixes `K_1(N)` in the `T_p` Check of ALS.3.3 as the subgroup `c ≡ 0, d ≡ 1 mod N`, was recomputed: with that level and right translation by the cosets of `K diag(p,1) K` the operator is the classical `T_p` (with the other subgroup, `a ≡ 1, c ≡ 0`, it would be `⟨p⟩⁻¹T_p`), and it agrees with AdelicAlgebraicGroups §5.2 and the sibling roadmaps of this pull request. No finding; one small correction (the description does not mention this folder) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The description does not say that this roadmap is touched

A reader of the description learns of changes to AdelicImagesAndModularCurves, ChromaticHomotopyTheory, PerfectoidShimuraVarieties, KatoEulerSystems and the modular-curve family, but not that ArithmeticLocallySymmetricSpaces gains a sentence; the head adds one line to its README (the Check `heckeAction_modularCurve_Tp` of ALS.3.3, line 2466). One sentence in the description would do, for example: "ArithmeticLocallySymmetricSpaces ALS.3.3: the `T_p` Check now says that its `K_1(N)` is the conventional `c ≡ 0, d ≡ 1` subgroup; no statement, section or Lean declaration changes."

## N01 — The added sentence writes its mathematics outside code spans and points to "earlier" without a section

In the Check of ALS.3.3 (line 2466) `K_1(N)`, `GL₂`, `c≡0,d≡1` and `PGL_n` stand in running text, unlike every other line of the Check, and "defined earlier" leaves the reader to find the place. It would read better as: "Here `K_1(N)` is the compact open subgroup of `GL_2(Ẑ)` with `c ≡ 0, d ≡ 1 mod N` (AdelicAlgebraicGroups §5.2), not the local subgroup `K_1(v)` of `PGL_n` of ALS.0.10."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| ALS.3.3 Check `heckeAction_modularCurve_Tp` with the added convention `K_1(N) = {c≡0, d≡1}` | Cosets `(p j; 0 1)`, `j<p`, and `(1 0; 0 p)` of `K diag(p,1) K`; rational inverses reduced mod N | First `p`: inverse `≡ (p⁻¹ ∗; 0 1)` lies in K, gives `f((τ−j)/p)`. Last: needs `σ_p ≡ (p⁻¹ 0; 0 p)`, gives `⟨p⟩f(pτ)`. Sum = `T_p`. | True as stated | None |
| Same Check, the wrong model `K_1^{pt}(N) = {a≡1, c≡0}` | Same cosets | First `p` cosets each need `σ_p⁻¹`: `⟨p⟩⁻¹Σ f((τ−j)/p)`; last gives `f(pτ)`. Sum = `⟨p⟩⁻¹T_p = T_p^*`. | Differs from `T_p`; the added sentence excludes it | None |
| Do the two models differ at all | `N=13, p=2`: `S_2(Γ_1(13))` has dimension 2, characters of order 6. `N=1` | `N=13`: `a_2 = (−3±√−3)/2`, not real, so `T_2 ≠ T_2^*`. `N=1`: both subgroups are `GL_2(Ẑ)`, operators equal. | The sentence tests something for `N=13`, is vacuous for `N=1` | None |
| "Not the `PGL_n` local subgroup defined earlier" | ALS.0.10 (iii), `n=2` | `K_1(v)` there: image in `PGL_n(O_v)` of `g ≡ (1 ∗; 0 SL_{n−1}) mod ϖ_v`; a local subgroup at one place, top-left normalised. | A different object, as the sentence says | None |
| Degree of the operator (weight-two normalisation) | `k=2`, `p∤N` | `p+1` cosets on both sides; the factor `p^{k/2−1}` is 1 at `k=2`. | Agrees | None |

- Source locators: the change adds none; the seven targets of the seeded sample lie in untouched passages that the change does not affect, so none was re-read.
- Cross-roadmap consistency resolved at this head: AdelicAlgebraicGroups §5.2 (`K₁(N)`: `c ≡ 0`, `d ≡ 1 mod N`), ShimuraVarieties conventions (conventional `K₁(N)` against `K₁^{pt}(N)`), ModularCurvesPartII conventions, GL2AutomorphicRepresentationsAndTransfer (`K₁(N)` display): 4 of 4 agree with the added sentence.
- Record against the merge base: 9 layers, none removed, retitled or added; 0 headings and 0 Lean declarations changed.
- Lean: `Suggested.lean` is unchanged; elaboration exits 0 with two `sorry` warnings and no other message; the 3 elaborated signatures were compared with their README statements, no binder lost. The one-tactic probe and the downstream-use check were not repeated: no declaration or headline changed.
- Dependency check output: `depcheck: 51 roadmaps, 254 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no `*Needs:*` line and no supplier.
- Automatic checks: all passed at this head. Changes outside the folder: only the sibling roadmap folders the pull request owns; nothing outside `TauCetiRoadmap/`.
- Open pull requests #4355 and #4396 also change this README (15 lines each); both merge cleanly with this folder's one added line (their conflicts with this pull request lie in other folders).
- Overlap check: read PotentialAutomorphyInfrastructure, AdelicAlgebraicGroups, AutomorphicFormsOnReductiveGroups; the level subgroup `K₁(N)` of `GL₂` is owned by AdelicAlgebraicGroups §5.2 and only named here, in a Check; nothing else shared by the change.
- Source independence: changed passages only; 1 passage compared with 0 sources (it cites none and is a statement of convention in a dozen words), none shared; no layer added, removed or reordered, so the arrangement and the locator shares were not recounted.
- Research link: the README's summary and references place the roadmap as the finite-level integral cohomology with Hecke operators used by Newton–Thorne 2016, Calegari–Geraghty 2018 and Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne 2023 for torsion Galois representations and modularity over CM fields; rests on the README.

## Not verifiable

- The Eichler–Shimura identification in the Check is taken with the standard uniformisation `τ = g_∞·i ↦ [g_∞, 1]` of the component of 1 (AdelicAlgebraicGroups §5.2); the Check itself does not name it, and no source is cited for it.

## Source issues

- none

## For the human reviewers

- none
