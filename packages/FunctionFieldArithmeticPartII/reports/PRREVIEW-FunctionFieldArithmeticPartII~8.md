# Review of FunctionFieldArithmeticPartII (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `88b1f7a`. The change closes two supplier gaps by citing new sections: AlgebraicCurves §12F for the completed-lattice dictionary (§§6.5, 6.7 and the supplier contract) and AlgebraicVectorBundles §1.3 for section coordinates (§1.64 and the contract). Both sections exist at this head, have hypotheses that cover the use, and state what is cited, including the sign π_x⁻¹ ↦ O_X(x), the weighted degree, the product of coordinates and the unit coordinate 1. Accepted with no finding: three small corrections and two format notes, none blocking; three of the five concern untouched text and belong in a separate pull request. Nothing is left for a human to decide.

## C01 — AlgebraicVectorBundles §1.3 is cited in the proof route of §1.64 but in no *Needs:* line

Someone who reads the *Needs:* lines to see what a target rests on will not see the new supplier section. The route of §1.64 (line 1426) now cites AlgebraicVectorBundles §1.3, but its *Needs:* line (line 1442) lists neither §1.3 nor L0A–L0B. The supplier's new consumer entry in this pull request says that §§1.8, 1.31 and 1.64 all take their coordinates from §1.3. The routes of §1.8 (line 239) and §1.31 (line 732, "their coordinate evaluation is multiplication") do use exactly that clause, but both still cite only L0A–L0B. The fix would be to add "AlgebraicVectorBundles §1.3" to the *Needs:* lines of §1.64 and, if the supplier's entry is to stand, of §§1.8 and 1.31. Otherwise the supplier's entry could be narrowed to §1.64.

## C02 — Untouched text: five supplier gaps remain declared

`gap:coherent-site-universe-lifts` and `gap:finite-diagonalizable-coarse` (SchemeAndStackFoundations §§1.18, 1.23) are still declared, at lines 2610, 2627, 2698 and 2751. So are `gap:zero-dimensional-dm-residual-gerbes` (SchemeAndStackFoundations §1.20, line 7298), `gap:invertible-sheaf-universe-lifts` (AlgebraicVectorBundles L0A–L0B, lines 2610 and 2627) and `gap:normal-proper-hyperplane-covers` (EtaleCohomologyFoundations §F.0.2, line 8197). Their contracts stand at lines 9496–9500, 9514 and 9540. Each can be repaired the same way as the two this change closes: state the statement in its supplier as a new section at the end of the named layer and cite it, or state it in this roadmap if it is special to it. The text predates this change.

## C03 — Untouched text: §3.157, line 5941, names `TauCeti.AlgHom.convInv_apply`, which the pinned libraries do not declare

`convInv_apply` occurs nowhere in the pinned Mathlib or Tau Ceti. The pointwise formula for the convolution inverse, f⁻¹(h) = f(S h), is `WithConv.algHom_inv_apply` in `TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean`. The fix is to replace the name in the *Needs:* line of §3.157. This was raised before and remains open.

## N01 — The contract under "From TauCetiRoadmap.AlgebraicVectorBundles" (lines 9510 and 9512) writes a bare "§1.3", but this README has its own §1.3 (root comparison wrapping exponent, line 97)

The heading makes the meaning clear, but a tool that resolves section ids, or a reader who searches for "§1.3", lands on this roadmap's own section. "AlgebraicVectorBundles §1.3", as line 1426 writes it, would avoid that.

## N02 — Untouched text: 558 source locators are line numbers of a text extraction

An example is "line 7248 — Lemma A.5 proof, p. 518" under §§6.5 and 6.7. Almost every one is followed by the theorem and page, so dropping "line N" loses nothing.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.64 route: root equation through §1.3's coordinate multiplication | ℤ/4, n=2, f=3, u=3, y=1; ℤ/9, n=2, f=0, y=3 and y=0 | u·y²=3=f, and 3 is not a square mod 4; 1·9≡0, 1·0=0; y_b=w·y_a gives 0=3w, impossible for a unit w | holds; Checks agree | none |
| Contract 9510: z⊗w ↦ zw, unit section ↦ 1 | ℤ[ε]/(ε²), y=1+ε; ℤ/4, y=2; g⊗g | (1+ε)²=1+2ε; 2·2=0 with 2≠0; 1·1=1, g⊗g ↦ g | matches §1.3 bullets 2–3 and its Check | none |
| Contract 9510: exponents 0, 1, 2 and zero section | y=0, n=0,1,2 | n=0: unit section, coordinate 1; n=1: 0; n=2: 0 | holds for positive powers only, as stated | none |
| Contract 9512: pullback acts on coordinates through φ | Spec 𝔽_p→Spec ℤ, coordinate p; section g | φ(p)=0; φ(1)=1, so g ↦ g | matches §1.3 bullet 4 and its Check | none |
| §6.5 route: transition coefficients are units away from a finite divisor (§12F (iii)) | O_X(x) on ℙ¹ over 𝔽₃, x=(t), standard frames | a_x=τ_η∘τ_x⁻¹=π_x⁻¹, not a unit; a_y=1 for y≠x; lattice ≠Ô_y only at x | holds | none |
| §6.7 route: completed lattice of O_X(−E(a)) at x is a_xÔ_x (§12F (i)–(ii)) | a=t at 0 on ℙ¹; a=π_x⁻¹ | Λ_x(−E(a))=π_x^(ord a_x)Ô_x: tÔ_0, O(−[0]); π_x⁻¹Ô_x, O_X(x). Wrong sign O(E(a)) gives t⁻¹Ô_0 | holds | none |
| §6.7 *Needs:* §12F hypotheses cover the use | X smooth, projective, geometrically connected over 𝔽_q, q odd; §12F: regular proper curve over any k | smooth ⇒ regular, projective ⇒ proper; closed points ↔ places via `CodimensionOnePoint.equivPlace` | covered | none |
| Contract 9526: weighted degree preserved | ℙ¹ over 𝔽₃, x: t²+1=0 (−1 a non-square mod 3), idele (t²+1)⁻¹ at x | E=−[x], O_X(x), degree −(−1)·[κ(x):𝔽₃]=2; an unweighted count gives 1 | matches §12F (iv) | none |
| Sign against YZ19 Lemma A.5 (§6.5 "reciprocal of the printed ratio") | O_X(x)⊂F, τ_η the identity, τ_x multiplication by π_x | printed τ_x∘τ_η⁻¹ = π_x; roadmap's τ_η∘τ_x⁻¹ = π_x⁻¹, matching the lemma's ϖ_x⁻¹ ↦ O_X(x) | roadmap right; source misprint | none |
| Pinned idele divisor sign | `TauCeti.IdeleGroup.divisor`, `quotientUnitIdelesEquiv_mk` | div a = Σ_P ord_P(a_P)·P = E(a); x ↦ ofAdd(divisor x) | agrees with E(a) of §§6.5–6.7 and §12F | none |
| Headlines `rootChartComparison_injective_iff`, `_surjective_iff` (unchanged) | A=ℤ, n=2, f=2; f=0 | §1.65 det = (−1)^((n−1)E) f^E, E=1: −2 ≠ 0, injective, −2 not a unit, not surjective; f=0: det 0, not injective | consistent with README | none |
| Headline `rootChartCoaction_eq_includeRight_iff` (unchanged) | A=𝔽₂, f=1, n=2 (n divisible by the characteristic) | δ(a+bt)=a+b·h⊗t versus a+b·1⊗t; equal iff b·(h−1)⊗t=0 iff b=0 | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.64 (route, line 1426) | AlgebraicVectorBundles §1.3 | yes, at this head (Layer 1, label L0A) | yes: tensor of sections has product coordinates, coord(g)=1, `freePUnitIsoUnit` sends t to coord(t); ringed spaces, so Spec B for every B | absent from *Needs:* (C01) |
| §1.64 (route) | AlgebraicVectorBundles L0A–L0B | yes, on main | yes: tensor sections and unit comparisons | unchanged clause |
| §1.64 (*Needs:*, line 1443) | SchemeAndStackFoundations §§3.3–3.7 | yes, on main | yes: §3.4 `picardGroupoid X` for every scheme X, π₁ ≅ Γ(X,O)^×, so automorphisms of O on Spec B are unique unit multiplications | unchanged item; only §3.4 is used, §§3.3, 3.5–3.7 concern curves |
| §6.5 (route, line 7423) | AlgebraicCurves §12F | yes, at this head | yes: (iii) equivalence onto lattice families, Λ_x=Ô_x for all but finitely many x | §6.5 *Needs:* cites AlgebraicCurves Layer 12, which contains 12F |
| §6.5 (*Needs:*, line 7437) | FunctionFieldArithmetic §§2–4 | yes, on main | yes: completed adeles at all places (Layer 2), §2.1 lattices a_v ∈ π_v^(−D_v)O_v, Layer 4 intro F_v ≅ κ(v)((T)) at places of every degree | unchanged item; §4.8's idele-to-divisor sign is opposite to E(a), but §6.5 does not use §4.8 |
| §6.7 (route 7476, *Needs:* 7485) | AlgebraicCurves §12F | yes | yes: (i)–(ii) Λ_x(−E(a))=a_xÔ_x; (iii) used for the arbitrary framed line | hypotheses cover the use (row above) |
| §6.7 *Needs:* | FunctionFieldArithmetic §§2–4 | yes, on main | yes: §2.1 A(D) with a_v ∈ π_v^(−D_v)O_v, same sign as Λ(D) | unchanged item |
| §6.7 *Needs:* | SchemeAndStackFoundations §§3.3–3.7 | yes, on main | yes: §3.4 Picard groupoids, §3.7 Picard stacks | unchanged item |
| §6.7 *Needs:* | AlgebraicCurves Layer 12 | yes, on main | yes: 12D divisors and O_X(D) | unchanged item |
| Contract, line 9510 | AlgebraicVectorBundles §1.3 | yes | yes: z⊗w ↦ zw, unit section ↦ 1 | bare "§1.3" (N01) |
| Contract, line 9512 | AlgebraicVectorBundles §1.3 | yes | yes: tensor isomorphisms, free unit, pullback f^♯t ↦ φ(coord t) | — |
| Contract, line 9526 | AlgebraicCurves §12F | yes | yes: (ii) π_x⁻¹ ↦ O_X(x); (iv) degree −Σ ord_x(a_x)[κ(x):k] | — |

- Previous findings: none (the previous review accepted with no finding). Its two remarks on untouched text that are still open are repeated as C03 and N02. Its two format notes on the ClassicalArithmeticCompletion contract concern text this change leaves alone.
- Merge base against head: 10 layers, none removed or retitled; no heading, item, Check or Lean declaration removed. Removed text: two gap tokens (lines 1426, 7485), two "must provide" contracts (9512, 9526) and two "requested" phrases (7423, 7476), each replaced by a citation. No sentence elsewhere still describes either closed request: line 7530's "completed-lattice dictionary used in the preceding comparison" now reads as §12F, and the docstring of `Suggested.lean` still correctly lists the completed-lattice gluing functor as absent at the pins.
- Library declarations opened at the pin: `TauCeti/FieldTheory/FunctionField/Idele/Basic.lean` (`divisor`, `divisor_surjective`, `divisor_eq_zero_iff`, `quotientUnitIdelesEquiv`); `TauCeti/Algebra/Category/ModuleCat/Sheaf/Free/Basic.lean` (`freePUnitIsoUnit`, `freeBasis`). Further names from §§12F and 1.3 were confirmed present by file: `exists_coeff_eq_neg_ord`, `isoSheafOfCoeffEq_hom_sheafι` (WeilDivisor/Scheme/Picard.lean), `eulerDegree_eq_relativeDegree`, `exists_map_mem_sections_iff_codimensionOne`, `tensorProductFreePUnitIsoRight/Left`, `tensorTrivialRightIso`, `pullback_δ_app_unit_tmul`, and Mathlib's `pullbackPushforwardAdjunction_homEquiv_pullbackObjUnitToUnit` and `pullback_map_ιFree_comp_pullbackObjFreeIso_hom`. `WithConv.algHom_inv_apply` is at `TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean`.
- Cross-roadmap citations resolved: 12 (table above). AlgebraicCurves and AlgebraicVectorBundles are on `main`; §12F follows 12E and §1.3 follows §1.2 in their layers. The other open pull requests that change this README (#4186, #4189, #4349, #4355, #4396, #4628 and #4629) all change only line 6671, the same ModularCurves citation,, so none overlaps these 14 lines.
- Automatic checks: all passed; the only note concerns the form of the import header. Dependency check: `depcheck: 30 roadmaps, 149 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line). Elaboration of `Suggested.lean` (unchanged by this pull request): exit 0, with three `declaration uses sorry` warnings (lines 89, 97, 107) and nothing else.
- Seeded sample: none of the 15 targets (§§1.14, 1.65, 1.78, 1.95, 1.108, 3.4, 3.10, 3.50, 3.53, 3.55, 3.78, 3.178, 5.13, 5.18, 7.21) lies in changed or affected text. The README marks no locator as unverified. One locator in affected text was checked: YZ19 Lemma A.5 and its proof, p. 518 (YZ19 lines 7248–7289).
- Title and description against this folder: AlgebraicCurves §12F and AlgebraicVectorBundles §1.3 are listed as closing this roadmap's declarations, and the change is README only. Both hold. The order "#4355 → this pull request" is stated for this folder.
- Overlap check: read AlgebraicModuliForArithmeticGeometry, NeronModelsAndSemistableAbelianVarietiesPartII and StableReductionPartII; nothing shared. The two objects the change hands to suppliers have one owner each, AlgebraicCurves §12F (completed lattices and rationally framed line bundles) and AlgebraicVectorBundles §1.3 (free-sheaf section coordinates). A search of `main` and of the open heads for lattice families and rationally framed line bundles finds no other owner.

Source independence: changed passages only; 7 passages (the changed lines 1426, 7423, 7476, 7485, 9510, 9512 and 9526) compared with 3 texts (YZ19 Lemma A.5 proof, p. 518; AlgebraicCurves §12F; AlgebraicVectorBundles §1.3), none shared. The largest share of locators is TV17, 236 of 558. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layers 4–10 build the ramified geometric class field theory on the root Picard stack that Yun–Zhang 2019 (Appendix A, Lemma A.5 and Proposition A.12) use for the higher Taylor-expansion formula. Layers 1–3 develop the infinite root stacks of Talpo–Vistoli 2017. This rests on the README overview and on YZ19 Lemma A.5, which was read.

## Not verifiable

- none in the changed text.

## Source issues

- **Misprint** in YZ19 at Lemma A.5, proof, p. 518: the source says the isomorphism to ideles sends a fully framed line to the ratios τ_x∘τ_η⁻¹, which gives O_X(x) the idele ϖ_x; it should be τ_η∘τ_x⁻¹, consistent with the lemma's ϖ_x⁻¹ ↦ O_X(x); affects nothing.

## For the human reviewers

- none
