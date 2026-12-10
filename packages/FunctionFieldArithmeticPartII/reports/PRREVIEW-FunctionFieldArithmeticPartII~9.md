# Review of FunctionFieldArithmeticPartII (pull request #5304 at 840ca8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `88b1f7a`. The change turns two supplier gaps into citations of sections this pull request adds: AlgebraicCurves §12F for the completed-lattice dictionary (§§6.5 and 6.7 and the supplier contract) and AlgebraicVectorBundles §1.3 for section coordinates (§1.64 and the contract). I re-read both sections at this head, where they are unchanged since the last reviewed head, and recomputed the sign π_x⁻¹ ↦ O_X(x), the weighted degree, the lattice a_xO_x of O_X(−E(a)) and the coordinate product; each agrees with what the changed lines say. Accepted with no finding: three small corrections and two format notes, none blocking, of which two corrections and one note concern untouched text. Nothing is left for a human to decide.

## C01 — AlgebraicVectorBundles §1.3 is cited in the proof route of §1.64 but in no *Needs:* line

A reader who uses the *Needs:* lines to see what a target rests on does not find the new supplier section. The route of §1.64 (line 1426) cites AlgebraicVectorBundles §1.3, while its *Needs:* line (line 1443) names neither §1.3 nor L0A–L0B. The consumer entry this pull request adds to AlgebraicVectorBundles says that §§1.8, 1.31 and 1.64 take their coordinates from §1.3; the routes of §1.8 (line 239) and §1.31 (line 732, "their coordinate evaluation is multiplication") do use that clause but still cite only L0A–L0B. Adding "AlgebraicVectorBundles §1.3" to the *Needs:* line of §1.64, and to those of §§1.8 and 1.31 if the supplier's entry is to stand, would make the two sides agree; narrowing the supplier's entry to §1.64 would too. This remark was made at the previous head and is not repaired.

## C02 — Untouched text: five supplier gaps remain declared

`gap:coherent-site-universe-lifts` and `gap:invertible-sheaf-universe-lifts` (lines 2610, 2627), `gap:finite-diagonalizable-coarse` (lines 2698, 2751), `gap:zero-dimensional-dm-residual-gerbes` (lines 7290, 7298) and `gap:normal-proper-hyperplane-covers` (lines 8189, 8197) are still declared, with their contracts in the supplier section (lines 9496–9500, 9514, 9540). Each has the repair this change applies to the other two: state the statement in its supplier (SchemeAndStackFoundations §§1.18, 1.20, 1.23; AlgebraicVectorBundles L0A–L0B; EtaleCohomologyFoundations §F.0.2) as a new section at the end of the named layer and cite it, or state it in this roadmap if it is special to it. The text predates this change.

## C03 — Untouched text: §3.157 (README line 5941) names `TauCeti.AlgHom.convInv_apply`, which the pinned libraries do not declare

`convInv_apply` occurs nowhere in the pinned Mathlib or Tau Ceti. The pointwise formula for the convolution inverse, f⁻¹(h) = f(S h), is `WithConv.algHom_inv_apply` in `TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean`; replacing the name in the *Needs:* line of §3.157 repairs it.

## N01 — The contract under "From TauCetiRoadmap.AlgebraicVectorBundles" (lines 9510 and 9512) writes a bare "§1.3", and this README has a §1.3 of its own

The heading makes the meaning clear, but a reader who searches for "§1.3" lands on this roadmap's own section. "AlgebraicVectorBundles §1.3", as line 1426 writes it, would avoid that. Not changed since the previous head.

## N02 — Untouched text: the source locators carry line numbers of a text extraction

For example "line 7248 — Lemma A.5 proof, p. 518" under §§6.5 and 6.7; 620 such "line N" occur. Nearly every one is followed by the theorem or section and the printed page, so dropping "line N" loses nothing.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.64 route: root equation u·yⁿ=f through §1.3's coordinate product | ℤ/4, n=2, f=3, u=3, y=1; ℤ/9, n=2, f=0, y=3 and y=0; ℤ/4, y=0, w=±1 | 3·1²=3=f, squares mod 4 are 0,1 so no y²=3; 9≡0 and 0=0; 0=3w and 3=0·w impossible; (±1)²=1 so both labels are arrows | holds; Checks agree | none |
| Contract line 9510: z⊗w ↦ zw, unit section ↦ 1 | coordinates z=2, w=2 over ℤ/4; g⊗g | §1.3 second bullet: coord(z)·coord(w)=0 with z≠0; g⊗g ↦ g, coord(g)=1 | matches §1.3 | none |
| Contract line 9510: exponents 0, 1, 2; zero section | y=0, n=0, 1, 2 | n=0: unit section, coordinate 1; n=1: 0; n=2: 0·0=0 | "positive powers" is needed and stated | none |
| Contract line 9512: pullback on coordinates | Spec 𝔽_p → Spec ℤ, coordinate p; section g | φ(p)=0; φ(1)=1 so g ↦ g | matches §1.3 third bullet | none |
| §6.5 route: transition coefficients are units off a finite set (§12F (iii)) | O_X(x) ⊂ F, τ_η the inclusion, τ_x multiplication by π_x | a_x=τ_η(τ_x⁻¹(1))=π_x⁻¹; a_y=1 for y≠x; lattice O_y·τ(L_y)=a_yO_y differs from O_y only at x | holds; agrees with the Check of §6.5 | none |
| §6.7 route: completed lattice of O_X(−E(a)) at x is a_xO_x (§12F (i)–(ii)) | a=t at t=0 on ℙ¹; a=π_x⁻¹ | D=−E(a): Λ_x(D)=π_x^(−D(x))O_x=π_x^(ord a_x)O_x: tO_0 for O(−[0]); π_x⁻¹O_x for O_X(x). O(E(a)) would give t⁻¹O_0 | holds | none |
| §6.7 *Needs:* §12F: hypotheses cover the use | X smooth projective geometrically connected over finite k; §12F: regular proper curve over any k | smooth ⇒ regular; projective ⇒ proper; integral, so `equivPlace` (separated, valuative existence) applies | covered | none |
| Contract line 9526: weighted degree and sign | ℙ¹ over 𝔽₃, x: t²+1=0 (squares mod 3 are 0,1), idele (t²+1)⁻¹ at x | E=−[x]; §12F (iv): −(−1)·[κ(x):𝔽₃]=2, bundle O_X(x); unweighted count 1 | matches | none |
| Sign against YZ19 Lemma A.5 (§6.5 "reciprocal of the printed ratio") | O_X(x), τ_η identity, τ_x multiplication by π_x | printed ratio τ_x∘τ_η⁻¹ gives π_x; roadmap's τ_η∘τ_x⁻¹ gives π_x⁻¹, the lemma's ϖ_x⁻¹ ↦ O_X(x) | roadmap right; see Source issues | none |
| Pinned idele divisor | `TauCeti.IdeleGroup.divisor`, coefficient lemma | coefficient at P is ord of x_P; `divisor_inv`: divisor x⁻¹ = −divisor x | equals E(a) of §§6.5–6.7 and §12F | none |
| Headlines `rootChartComparison_injective_iff`, `rootChartComparison_surjective_iff` (unchanged) | A=ℤ, n=2, f=2; f=0; n=1, f=0 | basis 1, t⊗1, 1⊗t, t⊗t ↦ 1, h⊗t, 1⊗t, 2h: det ±2, injective, not surjective; f=0: t⊗t ↦ 0; n=1: A → A identity | as stated | none |
| Headline `rootChartCoaction_eq_includeRight_iff` (unchanged) | A=𝔽₂, n=2, f=1, b=a+ct; n=1 | δ(b)−1⊗b=c(h⊗t−1⊗t), zero iff c=0; n=1: chart is A, every b fixed and a coefficient | as stated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.64 (route, line 1426) | AlgebraicVectorBundles §1.3 | yes, at this head | yes: tensor of sections has the product of coordinates, coord(g)=1, `freePUnitIsoUnit` sends t to coord(t); stated for ringed spaces | absent from the *Needs:* line (C01) |
| §1.64 (route) | AlgebraicVectorBundles L0A–L0B | yes, on main | yes: tensor sections and unit comparisons | unchanged clause |
| §1.64 (*Needs:*) | SchemeAndStackFoundations §§3.3–3.7 | yes, on main | yes: §3.4 Picard groupoid of a scheme, automorphisms of O are units | unchanged item |
| §6.5 (route, line 7423) | AlgebraicCurves §12F | yes, at this head | yes: (iii) equivalence onto lattice families with Λ_x=O_x for all but finitely many x | *Needs:* cites AlgebraicCurves Layer 12, which contains 12F |
| §6.5 (*Needs:*) | FunctionFieldArithmetic §§2–4 | yes, on main | yes: completed adeles and local fields at all places | unchanged item |
| §6.7 (route line 7476, *Needs:* line 7485) | AlgebraicCurves §12F | yes | yes: (i)–(ii) give Λ_x(−E(a))=a_xO_x; (iii) the arbitrary framed line | hypotheses cover the use (row above) |
| §6.7 (*Needs:*) | FunctionFieldArithmetic §§2–4 | yes, on main | yes: §2.1 completed adelic lattices | unchanged item |
| §6.7 (*Needs:*) | SchemeAndStackFoundations §§3.3–3.7 | yes, on main | yes: Picard groupoids and stacks | unchanged item |
| §6.7 (*Needs:*) | AlgebraicCurves Layer 12 | yes, on main | yes: 12D divisors and O_X(D) | unchanged item |
| Contract, line 9510 | AlgebraicVectorBundles §1.3 | yes | yes: z⊗w ↦ zw, unit section ↦ 1 | bare "§1.3" (N01) |
| Contract, line 9512 | AlgebraicVectorBundles §1.3 | yes | yes: tensor isomorphisms, free unit, pullback through φ | — |
| Contract, line 9526 | AlgebraicCurves §12F | yes | yes: (ii) π_x⁻¹ ↦ O_X(x); (iv) degree −Σ ord_x(a_x)[κ(x):k] | — |

- Previous review: accepted with no finding, so there is no finding to check for repair. The folder is identical to the head it read; its remarks C01, C03, N01 and N02 are not repaired and are repeated, C02 likewise. Between that head and this one AlgebraicCurves changed only in §10.7 and in the prerequisites of §12G; §12F, AlgebraicVectorBundles §1.3 and both consumer entries are unchanged.
- Merge base against head: 10 layers, none removed or retitled; no heading, item, Check or Lean declaration removed. The removed text is two gap tokens, two "must provide" contracts and two "requested" phrases, each replaced by a citation.
- Source locators checked against the text: 1 (YZ19 Lemma A.5 and its proof, printed p. 518; YZ19 lines 7248–7289). Seeded sample: none of the 15 targets (§§1.1, 1.28, 1.63, 2.7, 3.6, 3.72, 3.76, 3.102, 3.103, 3.189, 5.9, 7.1, 7.15, 7.16, 10.16) lies in changed or affected text; the README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti/FieldTheory/FunctionField/Idele/Basic.lean` (`divisor`, `divisor_inv`, `divisor_eq_zero_iff`, `divisor_surjective`, `quotientUnitIdelesEquiv`), `TauCeti/AlgebraicGeometry/Scheme/Place/Proper.lean` (`equivPlace`). Confirmed present by file: `exists_map_mem_sections_iff_codimensionOne`, `exists_coeff_eq_neg_ord`, `isoSheafOfCoeffEq_hom_sheafι`, `eulerDegree_eq_relativeDegree`, `finiteDimensional_cohomology_trivial_of_isCurveOver`, `freePUnitIsoUnit_inv`, `freeBasis_apply`, `tensorProductFreePUnitIsoRight`, `pullback_δ_app_unit_tmul`, `rightUnitor_hom_app_tmulRight`, and Mathlib's `pullbackObjFreeIso`, `pullbackPushforwardAdjunction_homEquiv_pullbackObjUnitToUnit`, `pullback_map_ιFree_comp_pullbackObjFreeIso_hom`, `unitToPushforwardObjUnit_val_app_apply`.
- Cross-roadmap citations resolved: 12 (table above). AlgebraicCurves and AlgebraicVectorBundles are on `main`; §12F follows 12E and §1.3 follows §1.2 in their layers.
- Automatic checks: all passed; the one note is about the form of the import header. Dependency check output: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line). Elaboration of `Suggested.lean` (unchanged by this pull request): three `declaration uses sorry` warnings (lines 89, 97, 107), nothing else. The six elaborated signatures were compared with the README statements; no binder is lost.
- Title and description against this folder: the description lists AlgebraicCurves §12F and AlgebraicVectorBundles §1.3 as written for this roadmap, and gives the order "this pull request → #4355" for this folder; both agree with the head. The other open pull requests listed as touching this pull request conflict only in other folders.
- Downstream use (change review): the statement the changed text serves is §6.7, idele gluing, 4 clauses: completed lattice of O_X(−E(a)) → AlgebraicCurves §12F (i)–(ii); equivalence with rationally framed lines → §12F (iii); fully framed groupoid and root frames → §6.5; adelic carriers → FunctionFieldArithmetic §§2–4 and `TauCeti.IdeleGroup`.
- Overlap check: read AlgebraicModuliForArithmeticGeometry, NeronModelsAndSemistableAbelianVarietiesPartII, StableReductionPartII; nothing shared. The two objects the change hands to suppliers have one owner each: AlgebraicCurves §12F (completed lattices and rationally framed line bundles) and AlgebraicVectorBundles §1.3 (coordinates of sections of the free rank-one sheaf).

Source independence: changed passages only; 7 passages (lines 1426, 7423, 7476, 7485, 9510, 9512, 9526) compared with 3 texts (YZ19 Lemma A.5 and proof; AlgebraicCurves §12F; AlgebraicVectorBundles §1.3), none shared; largest share TV17, 199 of 458 locator lines; no layer added, removed or reordered, so contents not compared.

Research link: Layers 4–10 build the ramified geometric class field theory on the root Picard stack that Yun–Zhang 2019 (Appendix A, Lemma A.5) use for the Taylor expansion of L-functions; Layers 1–3 develop the infinite root stacks of Talpo–Vistoli 2017. Rests on the README overview and on YZ19 Lemma A.5, which was read.

## Not verifiable

- none in the changed text.

## Source issues

- **Misprint** in YZ19 at Lemma A.5, proof, p. 518: the source says the isomorphism to ideles sends a fully framed line to the ratios τ_x∘τ_η⁻¹, which gives O_X(x) the idele ϖ_x; it should be τ_η∘τ_x⁻¹, consistent with the lemma's ϖ_x⁻¹ ↦ O_X(x); affects nothing.

## For the human reviewers

- none
