# Review of HeightsRationalPointsAndObstructions (pull request #7685 at 2ce376f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `784cd2c`. The change is the supplier addition §2.30, on direct images of twisted modules along finite locally free morphisms. Its four clauses hold: the weight is kept, ranks multiply by the degree, the projection formula holds, and base change holds. Its two Checks compute correctly, its supplier citations resolve to sections that state what it uses, and both Lieblich locators support the weight-one case that it generalises. There is no finding. There are five small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — The *Needs:* line of §2.30 cites the whole of SchemeAndStackFoundations Layer 0, although its own route names the one section it uses, §0.32

Read as written, the line makes §2.30 wait for all 39 sections of that layer at this head, including G-rings (§0.31) and Frobenius (§0.34), which it never uses. The line also carries a description in prose where an id belongs. In §2.30 (line 1439) the *Needs:* line reads "SchemeAndStackFoundations Layer 0 (its section on direct images along finite locally free morphisms: ranks and the projection formula)", while the route in the same paragraph says "by SchemeAndStackFoundations §0.32". That section (SchemeAndStackFoundations README, line 2661 at this head) states exactly the rank, projection-formula and base-change facts used. The fix is to write "SchemeAndStackFoundations §0.32" on the *Needs:* line. If you wish, also drop the parenthetical "(gerbes and bandings)" after AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2.

## C02 — The README's supplier lists do not record the new needs of §2.30

Layer 2's `### Dependencies` (line 1456) names SchemeAndStackFoundations §§0.8–9 and 2.22, and no section of AlgebraicModuliForArithmeticGeometry. The SchemeAndStackFoundations and AlgebraicModuliForArithmeticGeometry entries of `## Exact supplier contracts` (line 108) list neither SchemeAndStackFoundations §0.32 nor AlgebraicModuliForArithmeticGeometry §§4.1–4.2. A reader of the contracts therefore misses what §2.30 takes from them. The fix is to add a sentence at the end of each, for instance "Section 2.30 uses SchemeAndStackFoundations §0.32 and AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2."

## C03 — The base-change clause of §2.30 does not say whether X̃ must be noetherian

§2.6a defines twisted modules only over a noetherian base, but §2.30 claims base change "along every X̃→X". For a non-noetherian X̃, such as the spectrum of a polynomial ring in infinitely many variables, the base-changed modules fall outside that definition. Both readings are true. f_𝒢 is affine, and the direct image of quasi-coherent modules along an affine morphism commutes with every base change (for schemes, Tau Ceti's `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`, in `AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean`). So this is a choice for the README, not an error. Either write "along every X̃→X with X̃ noetherian", or say that the clause is about quasi-coherent modules on 𝒢 ×_X X̃.

## C04 — Untouched text: README, References, line 3099, the Lieblich entry gives arXiv math/0511244 the wrong title

§2.30 cites "Lieblich Lemma 3.1.3.5 and Proposition 4.1.1.1", and a reader looks that up through this entry, which reads "M. Lieblich, Moduli of twisted sheaves (arXiv math/0511244), §3.1". The paper at that arXiv id is Lieblich, *Twisted sheaves and the period-index problem*, Compos. Math. 144 (2008), no. 1, 1–31. Its title page and the Crossref record of DOI 10.1112/S0010437X07003144 both show this. The link and the locators of §§2.6a, 2.6c and 2.30 fit that paper; only the title does not. The fix, for a separate pull request, is to correct the title and to widen the section to §§3.1 and 4.1.1.

## C05 — SchemeAndStackFoundations §0.32, which §2.30 cites, is also added with other subjects by two other open pull requests

#4629 adds a §0.32 "G-rings under strict henselization", and #7690 adds a §0.32 "Flat monomorphisms induce isomorphisms of local rings". The second to merge renumbers its addition and its citations. If that is this pull request, §2.30's citations of §0.32 must follow the new id: the one in the route, and the one on the *Needs:* line once C01 is applied.

## N01 — §2.30 uses TeX-style braces outside code spans

`f_{𝒢*}` and `f_𝒢^*E` (line 1439) and `ζ^{2·2}` (line 1443) are written with `_{…}` and `^{…}`. Put them in code spans, or write them in Unicode (ζ⁴ for the last).

## N02 — `TwistedModule.pushforward` is in code font, but `Suggested.lean` does not declare it

A proposed name in code font reads as a declaration. Either write it in prose or declare it. The consumer RankGapsOnThickCrosses repeats the same name in its supplier contract.

## Previous findings

The previous AI review of this folder read a different pull request (#3027 at 7a67de5). Its one remark, N01, is about the code-font names of §§5.9b.1–5.17f.2, which #3027 adds and this head does not contain, so it does not apply here. N02 above makes the same point for the one name this change adds. That review had no finding and no small correction.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.30 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, on main and at this head (README line 1908) | yes: `IsGerbe`, and `relativePullback`, which says that the base change of a relative gerbe is a relative gerbe, so 𝒢 ×_X X′ is a gerbe over X′ | unchanged by this pull request |
| 2.30 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, on main and at this head (line 1982) | yes: abelian bandings compatible with restriction; "restricting the intrinsic band to V gives the intrinsic band of the restricted gerbe" | unchanged by this pull request |
| 2.30 | SchemeAndStackFoundations Layer 0; the route names §0.32 | §0.32 is added at this head (line 2661) | yes: *rank_pushforward* (constant rank r·m), *affineProjectionFormula* (for affine f and any quasi-coherent G), and base change for affine f via Tau Ceti | cited as a whole layer (C01); the id is contested (C05) |

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §2.30: the weight is kept | Bμ₃×X, i=2, X′=X⊔X; n=1; n=p=char k | The direct image has inertia ζ↦ζ² on both summands, so weight 2. A model multiplying by the degree gives 4≡1 mod 3. For n=1 the weight is 0. μ_p is diagonalisable, so the ℤ/p-grading is kept. | holds | none |
| §2.30: rank d·r | d=2, r=1; d=0 (X′=∅); t↦tᵖ on 𝔸¹ with r=2; degrees (2,1) over Spec k⊔Spec k | 2=2·1; 0=0·r; 2p=p·2; in the last case the ranks are (2r, r), not constant, so the constant-degree hypothesis is needed | holds | none |
| §2.30: projection formula | E=O (weight 0); X′=X⊔X with E of weight j | f_*(F′⊗f^*E) = F′₁⊗E ⊕ F′₂⊗E = (F′₁⊕F′₂)⊗E; the weight is i+j on both sides | holds | none |
| §2.30: base change | X̃=Spec κ(x); X̃ non-noetherian | The fibre (f_*F′)⊗κ(x) is the sections over 𝒢′_x (SchemeAndStackFoundations §0.32, *pushforward_fibre*). For non-noetherian X̃ the clause is true for quasi-coherent modules but outside §2.6a's carrier. | holds; the carrier is unclear | C03 |
| §2.30: route, inertia of 𝒢′ | f_𝒢 is representable by schemes | I_𝒢′ = I_𝒢 ×_𝒢 𝒢′, since a representable map has trivial relative inertia; the μ_n-band restricts (AlgebraicModuliForArithmeticGeometry §4.2) | holds | none |
| §2.30, Check 1 | n=3, i=2, two-sheeted trivial cover | ζ^(2·2)=ζ⁴=ζ in μ₃, which is not ζ²; rank 1 goes to 2=2·1 | true, and it rules out the degree-multiplied model | none |
| §2.30, Check 2 | X′=∅, degree 0 | f_*0=0, and 0=0·r for every r | true | none |
| Lieblich, Lemma 3.1.3.5 (printed p. 10), proof | 𝔾_m-gerbe, weight one | The proof pushes a locally free twisted sheaf forward along the finite locally free 𝒳×_X Y→𝒳 and gets a locally free twisted sheaf (lieblich2008 lines 416–418) | supports the weight-one case | none |
| Lieblich, Proposition 4.1.1.1 (printed p. 19), proof | field extension of degree d | rank m pushes forward to rank md (lieblich2008 lines 858–859) | supports the rank clause for fields | none |
| §2.6a weight convention (cited by §2.30) | neutral gerbe Bμ_n | A weight-i module is an O-module with μ_n acting by ζ^i, which agrees with Check 1 and with the consumer's §2.7 convention | consistent | none |

- Source locators checked against the text: 2 (Lieblich Lemma 3.1.3.5, p. 10, and Proposition 4.1.1.1, p. 19, in arXiv v4). The venue (Compositio Math. 144, 2008) was checked against the DOI's Crossref record. The README marks no locator as unverified, and none of the fifteen seeded targets lies in, or cites, the changed text.
- Library declarations opened at the pin: Tau Ceti `isIso_pushforwardBaseChange_app_of_isAffineHom` (`AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean`), `isFiniteLocallyFree_pushforward` and `rank_pushforward_unit_apply` (`AlgebraicGeometry/VectorBundle/Pushforward.lean`), and `pushforwardTensorPullbackIso` (`AlgebraicGeometry/VectorBundle/ProjectionFormula.lean`). The pinned Mathlib and Tau Ceti have no twisted modules, no modules on gerbes and no inertia action.
- Cross-roadmap citations resolved: 3. AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2 were checked on main and at this head; SchemeAndStackFoundations §0.32 at this head.
- Record: no heading, layer, item or Lean declaration is removed or retitled. §2.30 is appended after §2.29 and before the layer's Examples, with the next free id. `Suggested.lean` is unchanged.
- Duplication: direct images of twisted modules are stated nowhere else, on main or in the open roadmap pull requests (searched by object). #3027, the other open change to this roadmap, does not add §2.30 and does not conflict with this head in this folder.
- Dependency check: `depcheck: 70 roadmaps, 271 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 784cd2cc8ac9`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 `declaration uses sorry` warnings and no error. Of the worker's checks, only the TeX-syntax scan failed (N01). The added lines contain no hidden characters, no links, no HTML and no gap wording.
- Filed text: none found.

Downstream use: RankGapsOnThickCrosses §2.7(ii), that Φ_a respects direct images along finite locally free maps, has 5 clauses. The μ_n-gerbe structure on 𝒢 ×_X X′ comes from AlgebraicModuliForArithmeticGeometry §§4.1 (`relativePullback`) and 4.2. The twisted-module carrier comes from §2.6a. The kept weight comes from §2.30. The rank d·r comes from §2.30 via SchemeAndStackFoundations §0.32 *rank_pushforward*. The projection formula and base change come from §2.30 via SchemeAndStackFoundations §0.32 and Tau Ceti `isIso_pushforwardBaseChange_app_of_isAffineHom`.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeightsPartII, ArakelovGeometryAndAbelianHeights and ArithmeticDynamics (on main), and TwistedBundlesAndHermitianPencils (open); nothing shared. None of them owns twisted modules or their direct images.

Source independence: changed passages only. 4 passages (the statement, the route and the two Checks) were compared with 1 source, lieblich2008 (the proofs of Lemma 3.1.3.5 and Proposition 4.1.1.1). The longest shared run is 3 words, "finite locally free", which is forced terminology. The largest share is lieblich2008, with 2 of the 2 locators in the changed text. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: §2.30 is the direct image of twisted sheaves along finite locally free maps that Lieblich (Compositio Math. 2008) uses to reprove Gabber's theorem and in his period-index reductions. This README's §§2.6a–2.6d (the Gabber comparison, after Lieblich 2008 and de Jong's *A result of Gabber*) use it. The link rests on the README's sections and on the source as read.

Scope: mainstream mathematics — the added §2.30 is stated in the proofs of Lemma 3.1.3.5 and Proposition 4.1.1.1 of Lieblich, *Twisted sheaves and the period-index problem*, Compositio Math. 144 (2008) 1–31. The venue was verified through its DOI's Crossref record, and the text read at arXiv math/0511244v4. The field is algebraic geometry. The author of the pull request is not the source's author.

## Filed text

Filed text: none found.

## Not verifiable

- The numbering of the published Compositio version of Lieblich's paper: it is behind a paywall. Its numbering was read in arXiv v4, which this README's reference entry links without a version.

## Source issues

- none

## For the human reviewers

- none
