# Review of LocalizationOfDGCategories (pull request #3788 at 573e65c)
**Verdict:** needs changes

**Summary.** Changes are needed: the telescope hypothesis does not specify the required cofinality of tails, and the quiver example identifies a pretriangulated hull with a bounded derived category over an unrestricted coefficient ring. Several non-examples also fail over the zero ring. There are three findings, one small correction and no format notes; the build and dependency checks pass. Source-access limitations and the unpublished rigidity reference remain for human consideration.

## R01 (P2) — Cofinal initial products do not suffice for the telescope in §3.4

An implementer needs the stronger cofinality condition that makes the telescope local. In `TauCetiRoadmap/LocalizationOfDGCategories/README.md`, line 526, the hypothesis is “classes `y_1, y_2, …` whose products are cofinal in `S`”. Take a field `F`, `A = F × F`, `e = (1,0)`, `S = {1,e}`, `y₁ = e` and `yᵢ = 1` for `i ≥ 2`. This is a countable central Ore set, and every initial product is `e`, divisible by every element of `S`. Nevertheless, the telescope `A →ᵉ A →¹ A →¹ …` has `H⁰ = A`, since its tail is constant. The required localization is `eA ≅ F`; multiplication by `e` is not invertible on the telescope's second summand.

BCL, Proposition 5.14(2)(a–b), printed page 31 of arXiv:1505.01146v3, requires initial products in `S` and a divisibility condition on **every tail**. In the README's left Ore convention, require every `s ∈ S`, for every starting index `m`, to be a right factor of some reversed tail product `yₙ⋯yₘ`, with the corresponding reversed initial products in `S`. Alternatively, define the denominator category and require the actual diagram into it to be cofinal; divisibility-cofinal initial products alone do not say this. State the condition explicitly and retain the example above as a negative control.

## R02 (P2) — The quiver example requires a field, rather than an arbitrary commutative coefficient ring

The example promises objects that the pretriangulated hull does not contain. In the Layer 4 example, `TauCetiRoadmap/LocalizationOfDGCategories/README.md`, lines 627–632, “`pretr C ≃ Dᵇ(kQ)`” and the descriptions of the projectives as simple or indecomposable use more than Convention 1's arbitrary commutative ring. Worked example 5, lines 1162–1164, repeats the bounded-derived-category comparison. DGAInfinity §5.4, `TauCetiRoadmap/DGAInfinity/README.md`, lines 1187–1192 on main, identifies the hull with finite semi-free modules; §5.5 distinguishes it from the whole derived category.

For `k = F₂[ε]/(ε²)`, the representation `F₂` supported at vertex 1 lies in `Dᵇ(kQ)` but not in that hull: its resolution over `k` has multiplication by `ε` in every positive step, so `Torᵏᵢ(F₂,F₂) = F₂` for every `i ≥ 0`. Evaluation at vertex 1 takes a finite semi-free `kQ` complex to a perfect `k` complex, ruling out this representation. Also, `h₁` has the proper nonzero submodule `εh₁`, so it is not simple. The smallest repair is to assume that `k` is a field in these two examples, specify bounded derived categories of finite-dimensional modules, and write `H⁰(pretr C)` for the triangulated category being compared. The general localization theorems need no restriction.

## R03 (P2) — The nonvanishing Checks require a nonzero ground ring

Several proposed negative controls become positive examples under the stated conventions. For example, the Check of §3.1, `TauCetiRoadmap/LocalizationOfDGCategories/README.md`, line 493, says “the module `k[x]/(x)` is not local”. With `k = 0`, both this module and `k[x]` are zero, and multiplication by `x` is their bijective identity. Likewise, the non-Ore Checks in §0.1, lines 210–215, and §2.5, lines 453–457, become the zero ring with its unique denominator submonoid: the Ore equations have the unique solution, `(1−ts)sᵐ = 0`, and the asserted failure of flatness disappears. BCL's cited Example 5.18, printed page 32, explicitly assumes a field.

Add `k ≠ 0` locally to these non-examples and their repetition in Worked example 2. The same qualification is needed for §4.1's strict-pushout counterexample (lines 572–574), §5.2's assertion of nonzero even-degree cohomology (line 727), and §6.6's assertion that the matrix Morita equivalence cannot be quasi-fully faithful (lines 973–976): at `k = 0` the compared algebras and Hom modules are all zero. Keep the general constructions over arbitrary commutative rings.

## Deferred findings

- D01 — resolved: DGAndStableInfinityCategories §§1.1, 1.3, 5.1 and Scope now own these inputs and identify LocalizationOfDGCategories solely as a consumer.

## C01 — The generated summary still imposes the removed projectivity hypothesis

The description's `<!-- roadmap-summary -->` block says that rigidity holds “when source cohomology is projective and target Hom cohomology has no negative weight degrees”. The revised §6.8, `TauCetiRoadmap/LocalizationOfDGCategories/README.md`, lines 1065–1085, removes projectivity and uses a nonpositive cofibrant replacement instead. Replace that clause by “when source Hom cohomology is concentrated in weight degree zero and target Hom cohomology has no negative weight degrees”.

## Questions for the author

- What example or exact reference witnesses the nonsurjectivity asserted in §0.3, line 251, of `Z*(H⁰(pretr C)) → Z*(H*(C))`? I verified the definitions and the formal commutative example, but did not find a witness in the cited passages. This remains an unverified question, not a finding.

## Verified sound

Earlier review accounting:

- R01 — repaired: §1.2 now cites “ModelCategoryTheory Part ModelCategories §§2.1–2.2, 3.2–3.3, 5.1–5.2”; these are the Quillen, homotopy-pushout/properness and transfer sections on main. §§1.1 and 1.3 now cite DGAndStableInfinityCategories.
- R02 — not repaired: deferred (D01). The present external-head resolution is recorded under Deferred findings.
- C01 — repaired: the description now says “DGAInfinity, ModelCategoryTheory Part ModelCategories and EnhancedDerivedSheaves are on main”.
- C02 — repaired: §6.3 now has “*Needs:* §§2.4, 4.2, 5.3, 6.1; DGAInfinity §§5.1, 7.1.”
- C03 — repaired: §6.8 now uses “a cofibrant replacement … whose Homs lie in δ-degrees `≤ 0`”; projectivity of cohomology is absent.
- N01 — repaired: §6.1 explicitly applies EnhancedDerivedSheaves E5:abstract.6 to `Cᵒᵖ`.
- N02 — repaired: Worked example 5's continuation belongs to its list item.

The tested headlines are the algebra localization and smashing-module comparison; the DG/Drinfeld/Verdier comparisons; central Hom and module fractions; and formality, derived transformations and rigidity. The native Lean acceptance statements cover graded Ore localization, degree-zero triangulated fractions and weighted truncation formality. The module docstring names the other headlines and their missing carriers.

| Statement | Instances tried | Constructed value | Required/comparison value | Result; change |
|---|---|---|---|---|
| Conventions 1–3, 10: handedness and shifts | Right module; degree-two multiplier | `Mⁿ → Mⁿ⁺²`; fraction `t⁻¹a` | Map `M → M[2]`; degree `deg a−2` | Agree |
| Conventions 5, 7: signs and weights | Odd `s,f`; `w=1`, `ω(X⟨a⟩)=a` | `sf=−fs`; δ-degree of `tʲ` is `−2j+2j=0` | Koszul sign `−1`; diagonal degree `0` | Agree |
| §0.1: graded Ore localization | `F[t]`, degree `t=2`; zero ring | `(t⁻¹)` degree `−2`; zero components all `0` | Laurent grading `F·tʲ` in degree `2j`; zero grading | Agree |
| §0.1: Ore cancellation Check | `B=k⟨s,t⟩/(st−1)`, `k=0` | `(1−ts)sᵐ=0`; unique Ore witnesses | README requires nonzero and non-Ore | R03 |
| §0.2: graded-central denominators | `Λ(t)` over `Q`; odd `F₂[t]` | `t²=0`, localization `0`; in characteristic two Laurent ring | Signed centrality forces `2t²=0`, not `t²=0` universally | Agree; BCL §5.2 plus signed calculation |
| §0.3: centers and restriction | `F[x,y]/(xy)` in degree zero | Both actions of `x` send `1` to `x`; act on `y` by `0` | Central endomorphism with the same values | Agree; general nonsurjectivity remains a question |
| §0.4: localized graded Homs | One object, `F[t]`, degree `2` | `t⁻¹·t=1`; degree sum `−2+2=0` | Identity in degree `0` | Agree; Balmer Construction 3.5, BIK 2015 Lemma 3.5 |
| §1.1: projective complexes | Sphere `F[0]`; disk `F →¹ F` | Cohomology `F` and `0`; disk contracts | Sphere generator; acyclic projective disk | Agree; Hovey text unavailable |
| §1.2: derived versus strict pushout | `Z/2` twice over `Z` | Strict pushout `Z/2`; derived `H⁻¹` contains `F₂` | Derived Tor contribution `Tor₁ᶻ(F₂,F₂)=F₂` | Agree; BCL §2, Schwede–Shipley preprint Theorem 3.1(3) |
| §1.3: flat replacements | Two isomorphic objects, every Hom `F` | All Hom cohomology `F` in degree zero | One-object `F` gives the same Homs and essential image | Agree; Toën Proposition 2.3 |
| §1.4: quasi-functors | Source and target one-object `F` | Right quasi-representable bimodule is `F` | One isomorphism class in `Hqe(F,F)` | Agree; Toën Corollaries 4.8–4.9 |
| §2.1: universal localization | `F[x]`, invert `x`; invert a nilpotent | `F[x,x⁻¹]`; acyclic localization | Maps choose an inverse; nilpotent unit forces `1=0` | Agree; BCL Definition 3.3, Theorem 3.10 |
| §2.2: explicit inversion model | `st−1=d h`, `ts−1=d h′` | `[s][t]=[t][s]=1` | Two-sided inverse on cohomology | Agree; BCL §3.3, Proposition 3.20, p. 16 |
| §2.3: strict/derived criterion | `A=F[x]`, `B=F[x,x⁻¹]` | `Torᵢᴬ(B,B)=0` for `i>0`; `B⊗ᴬB=B` | All three comparison maps induce identity on `B` | Agree; BCL Definitions 3.12–3.13, Proposition 3.15, Theorem 4.18 |
| §2.4: homological epimorphism | Same `A→B`; identity localization | `B⊗ᴸᴬB=B`; `A⊗ᴸᴬA=A` | Multiplication is the identity comparison | Agree; BCL Proposition 3.17, Corollary 4.29 |
| §2.5: noncommutative fractions | `F⟨x,y⟩`, invert `x`, `F≠0` | Reduced word `yx⁻¹y`; no left fraction `x⁻ⁿa` | Free-product localization, not Ore fractions | Agree for nonzero coefficients; R03 at `k=0` |
| §2.5: cohomology and base change | `F[x]`, `F[y]`, invert `x,y` | Tensor gives `F[x±¹,y±¹]` in degree zero | Localization of tensor gives the same algebra | Agree; BCL Theorem 5.1, Corollary 5.2, Proposition 6.1 |
| Layer 2: derived quotient | `A=F×F`, kill `e=(1,0)` | Inverting `1−e` leaves `0×F` | Quotient by `AeA` is the second factor | Agree; BCL Proposition 9.2 |
| §3.1: local modules | `F[x]`, modules `F`, `F[x]`, Laurent ring | `x`: zero, injective/non-surjective, bijective | Locality: false, false, true; localizations `0,B,B` | Agree for `F≠0`; R03 at `k=0`; BCL Definitions 4.2, 4.4, Theorem 4.26 |
| §3.2: Bousfield/Verdier kernel | `A=Z`, invert `p`, `M=Z/p` | `M⊗Z[1/p]=0`; `RHom(Z/p,Z[1/p])=0` | Cone generator is torsion; localized object orthogonal | Agree; BCL Proposition 7.2; Krause §4.9 |
| §3.3: compact quotient | Empty denominators; denominator `1` | Kernel `0`; cone of identity `0` | `Perf(A)/0=Perf(A)` | Agree; BCL Theorem 7.3; Neeman text unavailable |
| §3.4: telescope | `A=F×F`, `y₁=e`, later `yᵢ=1` | Cofinal initial products `e`; telescope `H⁰=A` | Localization `eA=F` | R01; BCL Proposition 5.14(2), p. 31 |
| §3.4: central module fractions | `A=F[x]`, `M=A/(x²)` | Localized cohomology `0` | `M⊗ᴸᴬF[x±¹]=0` | Agree; BCL Propositions 5.14–5.15 |
| §4.1: Toën localization | Free arrow; already invertible `x` | Arrow becomes an isomorphism; Laurent endomorphisms remain Laurent | Homotopy pushout preserves already inverted maps | Agree; Toën Corollaries 8.7–8.8, Drinfeld §3.7.1; R03 for strict-pushout non-example |
| §4.2: localized modules | Arrow category, vector-space diagram | Local objects have invertible structure map | Modules over two isomorphic objects have the same property | Agree; Toën Corollary 8.8 |
| §4.3: Drinfeld comparison | Arrow `1→2`, cone of representable map | Killing cone makes `h₁→h₂` invertible | Toën localization identifies the two generators | Agree; Drinfeld §§3.4–3.6, Proposition 4.6(ii) |
| §4.4: Verdier comparison | Arrow category over field `F` | Quotient generated by one exceptional object; End `F` | `Dᵇ(fd F)` | Agree; Drinfeld Theorem 3.4, DGAInfinity §7.2 |
| §4.5: one object | `A=F[x]`, invert `x` | End of localized object `F[x±¹]` | Algebra localization `LₓA=F[x±¹]` | Agree; BCL Corollary 4.27 with Toën module comparison |
| Layer 4 / Worked example 5 | `k=F₂[ε]/ε²`, vertex-1 `F₂` | `Torᵏᵢ(F₂,F₂)=F₂` in every degree | Finite semi-free objects have bounded perfect evaluations | R02 |
| §5.1: central fraction headline | `Perf(Z)`, invert integers prime to `p` | End of `Z`: `Z_(p)`; End of `Z/p`: `F_p` | Ordinary localized Homs give exactly these groups | Agree; Balmer Theorem 3.6; BIK 2015 Lemma 3.5 |
| §5.1: torsion and cones definitions | Denominators `{1}`; denominators containing `0` | Torsion only zero objects; respectively every object | Cones of identities generate zero; cones of zero contain every object as retract | Agree |
| §5.1: square on a cone | `p:Z→Z`, cone `Z/p` | `p²` acts by `0` | Claimed square action `0` | Agree; Balmer Proposition 3.7 |
| §5.1: thick closure theorem | Same `p`; denominators all powers of `p` | Cones and their thick closure have bounded `p`-power torsion | Each perfect torsion object killed by a power of `p` | Agree |
| §5.1: numerator theorem | Morphism `1/p:Z[1/p]→Z[1/p]` | Precompose by `p`: numerator `1` | Image of integral identity | Agree |
| §5.1: kernel iff | `id` of `Z/p`, invert `p`; `id` of `Z` | First localizes to `0`, killed by `p`; second survives | Existential annihilator true, respectively false | Both directions tested |
| §5.1: denominators invertible | `p` on `Z[1/p]` | Inverse multiplication by `1/p` | Isomorphism | Agree |
| §5.2: central DG fraction headline | `F[t]`, degree `2`, invert `t` | Hom cohomology `F·tʲ` in all even degrees | Graded localization has precisely these components | Agree for `F≠0`; R03 for nonvanishing over zero ring |
| §5.3: module/Kan fractions | `M=F[t]/t²`; `M=F[t]` | Localizations `0`; `F[t±¹]` | Objectwise fractions `0`; Laurent module | Agree |
| §5.4: bigraded localization | Bidegree `t=(-2,2)` | Component `(-2j,2j)=F·tʲ`; `(0,0)=F` | Graded fractions have exactly those degrees | Agree |
| §5.5: graded one-object comparison | `A=F[t]`, degree `2` | Algebra localization has `t⁻¹` in degree `−2` | End cohomology of central category localization matches | Agree |
| §6.1: two-sided bar | `A=Z[ε]/ε²`, augmentation to `Z` | Bar/Tor has `Z` in every nonpositive cohomological degree | Underived tensor has only degree-zero `Z` | Derived distinction verified; Drinfeld §3.6, DGAInfinity §2.4 |
| §6.2: quotient coend | `C=B=F`, quotient by its object | Adjoin `h` with `dh=1`: acyclic Hom | Cone of identity `F→F` is acyclic | Agree; Drinfeld §1.3.1 |
| §6.3: epimorphism equivalence | Identity functor; functor to zero category | Tensor counit identity; respectively `0→0` | Restriction fully faithful in both cases | Agree; Pauksztello Theorem 3.9, Nicolás–Saorín §4 |
| §6.4: base change must use local modules | `A=F[x]`, `M=N=F`, invert `x` | Before localization, `H⁰=H⁻¹=F` | After localization, both modules and tensor are `0` | README excludes the false unrestricted comparison |
| §6.5: derived versus strict end | `C=F[x]`, diagonal coefficient | `HH⁰=A`, `HH¹=A·∂ₓ` | Strict center alone is `A` in degree zero | Derived end retains degree one |
| §6.6: Morita invariance | Generators `F` and `F²`; ordinary category of `F` | `HH*(F)=F` in degree zero | `HH*(M₂(F))=F` in degree zero | Agree; Toën §8.1, Theorem 7.2; R03 for zero-ring non-example |
| §6.6: derived enveloping necessary | Base `Z`, algebra `F₂` | Derived Hochschild cohomology `F₂[u]`, degree `u=2` | Strict enveloping computation gives only `F₂` in degree zero | README's negative control distinguishes them |
| §6.7: formality headline | `Z[ε]/ε²`, degree `ε=−1`, `dε=2` | `H⁰=F₂`, all other cohomology zero | Quotient to `F₂` is a quasi-isomorphism without projective cohomology | Agree; Schnürer Propositions 4–5, Canonaco–Stellari Lemma 4.5 |
| §6.7: weighted/sheared formality | `t` bidegree `(-2,2)`; target weight odd | δ-degree `tʲ=0`; transported differential `−d` | Degree-zero truncation; signed target-shift differential `−d` | Agree with DGAInfinity shift convention and RSW §1.5 |
| §6.8: rigidity headline | Source `F`; bimodules `F` and `F[1]` | Derived ends have cohomology in degrees `0`, respectively `−1` | First satisfies conclusion; second violates the explicit vanishing hypothesis | Hypothesis separates the examples; GLV Proposition 2.5.1, Lemma 2.5.5 |
| §6.8: functors and higher transformations | Ordinary `F[x]` source and target | Degree-zero transformations are central families; `HH¹=A·∂ₓ` survives | Rigidity only excludes negative degrees | Agree; GLV Proposition 3.4.4 |

- Source checks: 15 seeded sections examined; at least 30 individually numbered BCL locators and 15 legal source texts read, including BCL's explicit models, flatness, local-module, telescope and compact-quotient results; Toën's localization and Morita results; and Drinfeld's quotient formulas. The inaccessible original locators and edition limitations are listed below.
- Native declarations inspected at the pins include 12 decisive definitions/theorems: `OreSet` (Mathlib/GroupTheory/OreLocalization/OreSet.lean:53), `triangEnvelope` and its retract closure (Mathlib/CategoryTheory/Triangulated/Generators.lean:133,153), `isLocal` (Mathlib/CategoryTheory/Localization/Bousfield.lean:54), `coeAlgEquiv` and `gradedAlgebra` (Mathlib/RingTheory/GradedAlgebra/Basic.lean:354,365), `DGCategory` and `dgHomComplex` (TauCeti/CategoryTheory/DG/Basic.lean:81,87), `IsQuasiEquivalence` (TauCeti/CategoryTheory/DG/QuasiEquivalence.lean:148), and the zero-object/numerator/kernel localization results (TauCeti/CategoryTheory/Triangulated/VerdierLocalization.lean:132,175,189). The grading near-matches presuppose the decomposition; they do not prove the Ore grading.
- Supplier citations resolved against 4 supplying roadmaps: DGAInfinity on main, Conventions 3–8, §§1.2–1.3, 2.4, 3.1, 3.5, 5.1–5.2, 5.4–5.5, 6.3–6.4, 7.1–7.2, 8.1 and Layer 8 Examples; DGAndStableInfinityCategories §§1.1–1.3, 5.1 at #7173; ModelCategoryTheory Part ModelCategories §§2.1–2.2, 3.2–3.3, 5.1–5.2 on main; EnhancedDerivedSheaves E5:abstract.6 on main. InfinityCategoryTheory's two named Parts are boundary citations, not supply edges.
- Dependency output: `depcheck: 58 roadmaps, 205 edges, 0 problem(s)`; section output: `sections: 0 finding(s) against a2d81be06133 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- All worker automatic checks passed, including the targeted build. Independent `lake env lean` elaboration completed with exactly 9 `sorry` warnings and no errors; no automatic failure was set aside.
- All 13 declarations were inspected with `#check @name`; the 9 theorem signatures retain the standing hypotheses they need. The lighter binders of `torsion`, `cones` and `IsGradedCentral` agree with their definitions. Nothing was changed.
- One-tactic probes on copies closed none of the 9 admitted theorems with `rfl`, `simp` or `infer_instance`; inspection of the pinned approximation lemmas also found no exact one-lemma replacement for the central fraction theorem before its triangulation and approximation hypotheses are proved.
- The folder is new at the merge base: 3 added files, no removed sections or declarations, no changed fingerprints to classify, and no edits outside the folder. Metadata has `core = true`; the tracked checkout remains unchanged.

Downstream use: derived localization `L_S A`, 7 clauses: DG algebra → `TauCeti.IsDGAlgebra`; cohomology classes → `TauCeti.IsDGAlgebra.Cohomology`; derived under-category → §1.2 and ModelCategoryTheory Part ModelCategories §§2.1–2.2; inversion → §2.1; units → Mathlib `IsUnit`; derived free product → §1.2; Ore cohomology comparison → §§0.1, 2.5. This is the first headline of the overview and Layer 2. The absent derived under-category prevents its direct Lean signature; the docstring records that obstruction.

Downstream use: `H* Hom_{C_S}(X,Y) ≅ S⁻¹H* Hom_C(X,Y)`, 8 clauses: small DG category → `TauCeti.DGCategory`; cohomology category → §0.3; central action on the triangulated hull → §0.3; homogeneous denominators → Convention 6 and §0.2; pretriangulated envelope and cones → DGAInfinity §5.4; DG quotient → DGAInfinity §7.1; full DG subcategory → `TauCeti.DGFullSubcategory`; fraction comparison → §5.1 and DGAInfinity §7.2. This is the overview's central-localization headline. Its degree-zero triangulated component is in Suggested.lean; the DG quotient and graded-center carriers are documented as missing.

Downstream use: formality and rigidity in a weight grading, 7 clauses: graded DG category → Convention 7; object weights and δ-degree → Convention 7; truncation zigzag → §6.7; derived transformation complex → §6.5; invariance under the zigzag → §6.6; equivariant bimodules/quasi-functors → Convention 7 and §1.4; natural families and rigidity → §6.8. These are the overview's final headlines. The non-equivariant formality signature elaborates on native DG categories with `ω : C → ℤ`, no projectivity or flatness binder; the module docstring accounts for the missing equivariant and derived-bimodule signatures.

Overlap check: read DGAndStableInfinityCategories (#7173), DGAInfinity (main and #6850), TensorTriangularGeometryDictionary (main and #5447), DerivedInfinityCategories (#2270), RealizationAndSimpleMindedCollections (#3787), and RationalHomotopyModels (main). Model structures and the `Hqe` description belong to DGAndStableInfinityCategories; DG foundations, pretriangulated hulls, derived modules, quotients, Morita theory and Hochschild cochains to DGAInfinity; central graded localization here is cited by TensorTriangularGeometryDictionary, which owns its tensor/support refinements. Derived infinity categories, realization functors and characteristic-zero commutative rational-homotopy models have different targets. The supplied board-package index contains no additional package entries. No dropped citation, second copy, conflicting head or newly duplicated headline was found.

Source independence: 20 passages compared with 10 sources, including the seeded localization passages and additional bar, derived-end, formality and rigidity prose; no non-forced copying identified. BCL has the largest share, 49 of 126 explicit author-name citation introductions before References. Its contents were read: Layer 2 combines §§3, 4.2, 5, 6 and 9; Layer 3 combines §§4, 5.2 and 7; Layers 0 and 4–6 have different mathematical scopes. The algebra-to-module order is required by §§2.1 and 3.1, not a chapter-by-chapter plan. Inaccessible texts are excluded from this wording certification.

Research link: BCL (2018) develops derived localization for noncommutative algebra, K-theory and Hochschild invariants; Toën (2007) and Drinfeld (2004) supply derived Morita theory and DG quotients. BIK (2015) supplies central triangulated localization; Schnürer (2011) uses formality in equivariant sheaf theory. These connections are stated in the sources read, not inferred from the PR's motivation alone.

Scope evidence: the targets are homological algebra and category theory. The headline literature is refereed except the explicitly identified Genovese–Lowen–Van den Bergh extension, whose DG categories, t-structures and quasi-functors use the refereed theory above. The cited authors and repository owners do not identify their work as the contribution of PR author `kim-em`; no personal manuscript of that account is cited. The lowest layer starts from native graded rings and Ore localization, and the DG carrier already exists in Tau Ceti. Venues were checked using the [BCL institutional author record](https://research.lancaster-university.uk/en/publications/derived-localisation-of-algebras-and-modules/), [Toën's Springer page](https://link.springer.com/article/10.1007/s00222-006-0025-y), [Drinfeld's publisher page](https://www.sciencedirect.com/science/article/pii/S0021869303005829), [Schnürer's author publication list](https://www.math.uni-bonn.de/people/oschnuer/), and the journal metadata on the [BIK](https://arxiv.org/abs/1305.1668) and [Canonaco–Stellari](https://arxiv.org/abs/1605.00490) records.

Scope: mainstream mathematics — BCL, Adv. Math. 328 (2018); Toën, Invent. Math. 167 (2007); Drinfeld, J. Algebra 272 (2004); BIK, Math. Proc. Cambridge 158 (2015); Schnürer, Math. Z. 267 (2011); Canonaco–Stellari, J. Geom. Phys. 122 (2017). Venues verified through publisher/author records; rigidity's preprint uses these refereed notions.

## Not verifiable

- Hovey, Theorem 2.3.11 and §2.3: the source service found no legal text; its citation is independently present in BCL §2 and the supplier, but the original theorem was not read.
- Stenström, Chapter II: no legal text found by the source service; the Ore statements were compared with BCL §5.2 and the pinned definitions instead.
- Năstăsescu–Van Oystaeyen, Chapter 8: the service resolved only the paywalled Springer volume; the citation remains uncertified, with no attempt to bypass access.
- Hovey–Palmieri–Strickland, Theorem 3.3.7: the AMS DOI endpoint returned HTTP 403; Balmer's citation was read, not the original theorem.
- Neeman, Theorem 2.1: the Numdam DOI request failed with a connection reset; BCL Theorem 7.3 and DGAInfinity's compact-object statements were read instead.
- Dwyer, Noncommutative localization in homotopy theory: the service could not certify an accessible Cambridge text; no alternate host was tried.
- Keller, Derived invariance of higher structures on the Hochschild complex: the service's bibliographic request failed; the diagonal Morita comparison was checked in Toën §8.1 and the current DGAInfinity §8.1 contract.
- Schwede–Shipley: the accessible preprint numbers the associative-monoid model theorem 3.1(3), not the cited published 4.1(3); the published numbering was not directly verified.
- The arXiv versions of BCL (v3), Toën (v7), Drinfeld (v7), BIK 2015 (v2), Schnürer (v1), RSW (v1), Canonaco–Stellari (v3) and GLV (v1) were used; their cited numbered passages were read, but the corresponding publisher editions were not collated line by line.
- The general nonsurjectivity assertion in §0.3 was not established; see Questions for the author.

## Source issues

- **Misprint** in BCL, arXiv:1505.01146v3, at Example 5.18, printed p. 32: the source says that `t` becomes invertible in the localization of `A` before introducing `A`; it should be the localization of `B`; affects nothing.
- **Misprint** in Tabuada, Une structure de catégorie de modèles de Quillen sur la catégorie des dg-catégories, at §2, preprint p. 3: the source says that the differential of `r₂` is `fg` minus the identity of object 1; it should be the identity of object 2, as in the English statement on p. 2; affects nothing.

## For the human reviewers

- Genovese–Lowen–Van den Bergh, arXiv:2212.12564, supplies the ungraded rigidity statement as an unpublished preprint; §§6.7–6.8 supply the weighted translation using the published formality and shear results.
- The original reference checks listed under Not verifiable remain incomplete; any decision to waive those checks should distinguish them from the source comparisons actually performed.
