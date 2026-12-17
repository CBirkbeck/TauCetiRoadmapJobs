# Review of YangMillsConnectionsAndCaloricGauge (pull request #5317 at c884bf3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 24 lines changed since `9a0f7e4`, with the pull request's title and description read against this head. The two new *In Tau Ceti:* lines (§1.1, §1.3) and the rewritten item (b) of the `Suggested.lean` docstring name 30 library declarations; each exists at the pin under the name given and states what the bullet it is attached to states, with the signs of the README. Accepted with no finding; one small correction and one format note, neither blocking, and nothing is left for a human to decide.

## C01 — Item (b) of the docstring now says the pins have the self-dual projection and the density `⋆⟨F ∧ F⟩`, but §1.5, whose statements these realise, names no declaration

A reader of §1.5 still concludes that its three bullets are open, while the docstring of `Suggested.lean` (lines 37–39, added in this change) cites `Orientation.vectorFormSelfDualPart` and `LinearMap.BilinForm.wedgeDensity`. At the pin, `TauCeti/Analysis/InnerProductSpace/HodgeStar/VectorValued.lean` and `TauCeti/Analysis/PDE/YangMills/SelfDuality.lean` prove the bullets: `Orientation.vectorFormSelfDualPart_add_vectorFormAntiSelfDualPart` and `Orientation.vectorFormInner_vectorFormSelfDualPart_vectorFormAntiSelfDualPart` (the first), `Orientation.wedgeDensity_eq_sub`, `Orientation.abs_wedgeDensity_le`, `Orientation.abs_wedgeDensity_eq_iff` (the second), `Orientation.vectorFormSelfDualPart_comp` with `TauCeti.CompactMatrixStructureGroup.vectorFormInner_matrixAdjointRepresentation_comp` (the first half of the third). Likewise §1.6's *In Tau Ceti:* line names the `γ₀` declarations but not `TauCeti.weitzenbockCurvatureTerm`, `TauCeti.weitzenbockCurvatureTerm_vectorFormSelfDualPart` and `TauCeti.CompactMatrixStructureGroup.abs_vectorFormInner_weitzenbockCurvatureTerm_le`, which are its operator `𝔉`, its identity `𝔉_F(ω) = 𝔉_{F⁺}(ω)` and its cubic bound with the constant `2√6/3`.

The smallest change: give §1.5 an *In Tau Ceti:* line as §§1.1 and 1.3 now have, and add the three names to §1.6's.

## N01 — Untouched text: about 140 README lines and two `Suggested.lean` docstrings cite sources by line numbers of a text extraction

For example "OhTataru-TopClass Lemma 3.4(3), line 1130" in §1.3. The theorem, equation and section numbers are what a reader can use; the line ranges would be dropped.

## Previous findings

The previous report (of `9a0f7e4`) had no finding (no R-numbered point). Its small correction and note:

- C01 (docstring item (b) said the pins have only closed subgroups; §§1.1, 1.3 named no declaration) — repaired: "The pins have the triple (`TauCeti.CompactMatrixStructureGroup`), the smooth gauge identities of §1.3 […]. They lack the curvature of a rough `𝔤`-valued potential"; §§1.1 and 1.3 carry *In Tau Ceti:* lines.
- N01 (line-number locators) — not repaired, untouched text: N01 above.

The repair introduced no false sentence; C01 above is what it leaves beside it.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.3, `TauCeti.gaugeAction` against `O·A = Ad(O)A − (∂O)O⁻¹` | `G = U(1)`, `O = exp(iφ)`; `O = 1` | library: `mulLeftRight (O x) (O x)⁻¹ʳ ∘ A − (∂O)(O)⁻¹ʳ`; `U(1)`: `A − i dφ` both sides; `O = 1`: `A` (`gaugeAction_one`) | same sign and side | none |
| §1.3, `TauCeti.connectionCurvature` against `F_jk = ∂_jA_k − ∂_kA_j + [A_j, A_k]` | `A = i x₁ dx₂` | library `F_{vw} = ∂ᵥA_w − ∂_wA_v + A_vA_w − A_wA_v`; `F₁₂ = i − 0 + 0 = i`, the README Check's value | match | none |
| §1.3, fourth bullet against `rightMaurerCartan_mul`, `_ringInverse`, `fderiv_mul_mul_ringInverse_apply` | `O = exp(iφ)`; general product | `(OO');x = (∂O·O' + O∂O')O'⁻¹O⁻¹ = O;x + Ad(O)(O';x)`; `(O⁻¹);x = −O⁻¹∂O = −Ad(O⁻¹)(O;x)`, scalar: `−i dφ` both; Leibniz term `[O;v, Ad(O)B]`, as README | match, incl. the corrected Leibniz rule | none |
| §1.3, second and third bullets against `connectionCurvature_gaugeAction`, `connectionCovariantDerivative_gaugeAction`, Ricci, `connectionCurvature_bianchi` | statements read | `F[O·A]_{vw} = O F_{vw} O⁻¹ʳ` (`O` of class `C²`, `O x` a unit); `D(O·A)(Ad(O)B) = Ad(O)D(A)B`; `D_vD_wB − D_wD_vB = [F_{vw}, B]`; cyclic sum `= 0` | match; pointwise, as the line says | none |
| §1.1, the triple against `TauCeti.CompactMatrixStructureGroup` | fields; Conventions' `𝔤` | `group : ClosedSubgroup (unitaryGroup n ℂ)`; `innerForm` symmetric, positive definite, invariant under `matrixAdjointRepresentation`; `matrixLieAlgebra = {X : ∀t, exp(tX) ∈ G}`, the Conventions' set | match; index type any `Fintype`, as the line says | none |
| §1.1 bullets against the eight names | each statement read | tangent cone at `g` `= g𝔤` and `g𝔤 = 𝔤g` (`map (mulRight g)`); `⟨Ad(g)X, Ad(g)Y⟩ = ⟨X, Y⟩`, `⟨[X,Y],Z⟩ = −⟨Y,[X,Z]⟩`; `ofTraceForm` uses `−Re tr(XY)`; `restrict` for `H ≤ G`; `blockProd` on `Fin (N₁+N₂)` | match | none |
| Docstring item (b): what the pins have and lack | the three pointwise names; search of the pin for a rough curvature or weak Yang–Mills equation | `LinearMap.BilinForm.vectorFormInner`, `Orientation.vectorFormSelfDualPart`, `LinearMap.BilinForm.wedgeDensity` exist; `wedgeDensity = 2(B(F₀₁,F₂₃) − B(F₀₂,F₁₃) + B(F₀₃,F₁₂))`, on `X(e⁰¹+e²³)`: `2|X|²`, §1.5's Check. The six files of `TauCeti/Analysis/PDE/YangMills/` have only the classical `fderiv` curvature in a normed algebra; no weak equation | true as written | none |

The rows for the untouched statements stand as in the previous review, of `9a0f7e4`.

No changed section adds or changes a citation of another roadmap (the two added lines cite library declarations only), so there is no citation table this round; the *Needs:* lines of §§1.1 and 1.3 are unchanged.

- Source locators checked: 1, OhTataru-TopClass Lemma 3.4(3) (line 1128–1130), the seeded target §1.3; §1.2's text is unchanged, the other seeded targets lie outside the changed passages.
- Library declarations opened at the pin: 30, in `TauCeti/Analysis/PDE/YangMills/StructureGroup/Basic.lean`, `GaugeIdentities.lean`, `LieAlgebraValued.lean`, `SelfDuality.lean`, `WeitzenbockCurvatureTerm.lean`, `TauCeti/Geometry/Lie/Subgroup/Unitary/Matrix.lean` and `TangentSpace.lean`, `TauCeti/Analysis/InnerProductSpace/HodgeStar/VectorValued.lean`, `TauCeti/Algebra/Lie/BracketNorm.lean`; every namespace as cited.
- Cross-roadmap citations resolved: none changed.
- Automatic checks: every check passed; nothing outside the pull request's own folders differs from `main`.
- Dependency check: `depcheck: 40 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 146 and 159); no declaration changed, only the docstring; the five elaborated signatures are as before.
- Pull request text against the head: the paragraph on §§1.1, 1.3 and item (b) describes this change exactly (names, what the pins have, what the headlines lack); 7 READMEs changed; no heading, layer or declaration of this folder removed; three supplier headings added and named. No sentence contradicted, nothing a reader must know unstated.

Overlap check: read GeometricWaveEquations, PDE and CriticalDispersiveScattering on `main`; nothing shared. The other open pull request that touches this folder merges cleanly and the description gives the order.

Source independence: changed passages only; 3 changed passages compared with 1 source (OhTataru-TopClass Lemma 3.4), none shared: the added lines are lists of library names; largest share OhTataru-TopClass, 56 of 150 source citations; no layer added, removed or reordered, so contents not compared again.

Research link: the headline targets are the gauge-theoretic inputs of Oh and Tataru's proof (2017) of the threshold conjecture for the energy-critical hyperbolic Yang–Mills equation: topological classes, the energy gap and `E_GS = 16π²/γ₀²`, the Dichotomy and Threshold Theorems for the heat flow, the caloric manifold. Rests on the README Summary and OhTataru-TopClass Theorem 1.32.

## Not verifiable

- Whether a general-`G` headline needing only item (b) could be written with a few definitions on `TauCeti.CompactMatrixStructureGroup`: not attempted. The stated obstacle was checked: `innerForm` is a form on the subtype `group.matrixLieAlgebra`, and the file's `curvature` of a weak potential is matrix-valued.

## Source issues

- **Error** in OhTataru-TopClass at Lemma 3.4(3): the source says the derivative of `Ad(O)B` has second term `Ad(O)` applied to the bracket of `O;x` with `B`; it should be the bracket of `O;x` with `Ad(O)B`, for `O;x = (∂O)O⁻¹` as its product rule uses; affects a stated result.

## For the human reviewers

- none
