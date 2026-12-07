# Review of LocalizationOfDGCategories (pull request #3788 at bc1fd44)

**Verdict:** needs changes

**Summary.** Changes are needed for three findings, all in the material added to Layer 6 since the last review; the four earlier findings are repaired. The formality and rigidity statements of §§6.7–6.8 are vacuous as written: under Convention 7 the δ-degree of a morphism is not well defined, and the hypothesis "concentrated in δ-degree 0" forces every object to be zero when the weight is nonzero (P1). The Morita invariance of derived ends in §6.6 is false over a general commutative ring without a flatness hypothesis (P2). The formality theorem is statable at the pins and is absent from `Suggested.lean` (P2). There are two small corrections and one format note, none blocking; the sourcing of Layer 5 and of §§6.7–6.8 is left to the human reviewers.

## R01 (P1) — Under Convention 7 the δ-degree is not a function of the morphism, so the hypothesis of §§6.7–6.8 holds only for categories whose objects are all zero

§6.7 asks that "`H^n Hom(X, Y⟨γ⟩) = 0` whenever `n + w(γ) ≠ 0`" (line 919), with `X`, `Y` objects of `C` and `γ ∈ Γ`. In Convention 7, `Γ` acts on the objects, so every object `Z` is `(Z⟨−γ⟩)⟨γ⟩` for every `γ`, and one Hom complex `Hom(X, Z)` is assigned the δ-degree `n + w(γ)` for every `γ` at once. Take `γ₀` with `w(γ₀) ≠ 0`. The triple `(X, X, 0)` gives `H^n End(X) = 0` for `n ≠ 0`; the triple `(X, X⟨−γ₀⟩, γ₀)` has the same Hom complex `End(X)` and gives `H^n End(X) = 0` for `n ≠ −w(γ₀)`. So `H⁰ End(X) = 0` and every object is zero in `H⁰(C)`: for `w ≠ 0` the theorem, the rigidity lemma of §6.8 (whose hypothesis `n + w(γ) < 0` kills all of `H(M)` in the same way) and the fourth headline of the overview say nothing. The truncation "at the degree `−w(γ)`" (line 927) is likewise not a subcomplex of `Hom(X, Z)` determined by `X` and `Z`.

The README's own example fails the hypothesis. In the category of the Check of §5.4 with `w = id`, the identity of `X` is a nonzero class of degree `0` in `Hom(X, (X⟨−1⟩)⟨1⟩)`, of δ-degree `1`; and `H^{−2} Hom(X, (X⟨1⟩)⟨1⟩) = k·t` has δ-degree `−1`. So the second Check of §6.7, "has `H^{n,γ} ≠ 0` only for `n = −γ`" (line 950), is true for the pairs `(Y, Y)` only, and the theorem as quantified does not apply to it. This is the argument the Check of §5.4 already makes for one object ("Convention 7 makes `H^{n,γ}` independent of `γ`"), applied to the pair `X`, `X⟨1⟩`.

The smallest change is to make the degree a datum on objects: a function `ω : Ob C → ℤ` with `ω(X⟨γ⟩) = ω(X) + w(γ)`, the δ-degree of a morphism `X → Z` of cohomological degree `n` being `n + ω(Z) − ω(X)`. Then `τ^{δ≤0} C(X, Z)` is the truncation of `Hom(X, Z)` at degree `ω(X) − ω(Z)`, composition adds δ-degrees, the hypotheses of §§6.7–6.8 read `H^n Hom(X, Z) = 0` unless `n = ω(X) − ω(Z)` and `H^n M(a, b) = 0` for `n < ω(a) − ω(b)`, and the example has `ω(X⟨a⟩) = a` with `Hom(X⟨a⟩, X⟨a + 2j⟩) = k·tʲ` in degree `−2j`, δ-degree `0`. Equivalently, state everything for `X`, `Y` in a fixed set of representatives of the `Γ`-orbits. Convention 7 (lines 123–126), the overview and Checks two of §6.7 and §6.8 need the same change.

## R02 (P2) — §6.6 is false over a general commutative ring: Morita invariance of derived ends needs homotopically flat categories or bimodules over `C ⊗^L Cᵒᵖ`

§6.6 claims, for every quasi-fully faithful derived Morita equivalence `F : C → D` and "for every `D`-bimodule `M`", that restriction `∫^R_D M → ∫^R_C M(F−, F−)` is a quasi-isomorphism (lines 883–889), the derived end being `RHom(C, M)` in DGAInfinity's derived category of bimodules. DGAInfinity §1.3 defines bimodules as modules over the strict tensor product `Cᵒᵖ ⊗ C`, and Convention 1 lets `k` be any commutative ring.

Take `k = ℤ`, `D` the one-object category of `ℤ/2`, `C` that of a cofibrant DG algebra `A` with a quasi-isomorphism `F : A → ℤ/2`, and `M = ℤ/2`. Then `F` is a quasi-equivalence, `Dᵒᵖ ⊗ D = ℤ/2` and `∫^R_D M = RHom_{ℤ/2}(ℤ/2, ℤ/2)` is `ℤ/2` in degree `0`. On the other side `Aᵒᵖ ⊗ A` computes `ℤ/2 ⊗^L_ℤ ℤ/2`, with cohomology `𝔽₂[e]/(e²)`, `|e| = −1`, so `RHom_{Aᵒᵖ ⊗ A}(A, ℤ/2)` has cohomology `𝔽₂[u]`, `|u| = 2`: its `H²` is `ℤ/2`, the classes of the square-zero extensions `ℤ/4` and `𝔽₂[ε]` of `ℤ/2`. Restriction along `F ⊗ Fᵒᵖ` is not an equivalence either, since `Aᵒᵖ ⊗ A → ℤ/2` is not a quasi-isomorphism. The sources carry the hypothesis: Keller's invariance theorem (Section 3.2) assumes the algebras and the bimodule cofibrant over `k`, Toën (Section 8.1) defines Hochschild cohomology over `C ⊗^L Cᵒᵖ`, Drinfeld 1.3.2 passes to `D(A ⊗^L A°)` without flatness, and DGAInfinity §8.1 states its invariance "over a field (or with `k`-projective Hom complexes and the cofibrant replacements)".

The smallest change is to state §6.6 for `C` and `D` homotopically flat over `k` (or to define the derived end over `C ⊗^L Cᵒᵖ`, as §1.4 already does for quasi-functors), and to correct the last sentence of Convention 8, since derived categories of bimodules do need the hypothesis. §6.8 uses §6.6 to replace `C` by `H^{δ=0} C` for a `C` that is not assumed flat, and the overview states the invariance without hypothesis; both need the same clause.

## R03 (P2) — The formality theorem of §6.7 is statable at the pins and absent from `Suggested.lean`

The module docstring says the truncation formality "is statable over Tau Ceti's DG categories, but this file imports only Mathlib" (lines 46–47). That is not a reason: the file may import the individual `TauCeti.*` modules it uses, and the theorem is the roadmap's fourth headline. The following elaborates at the pins with `sorry` as its only warning (case `Γ = 0`; `universe v u`, `open CategoryTheory TauCeti`, after `import TauCeti.CategoryTheory.DG.QuasiEquivalence`):

```lean
theorem probe_formal {R : Type v} [CommRing R] {C : Type u} [DGCategory R C]
    (h : ∀ (X Y : C) (n : ℤ), n ≠ 0 → Limits.IsZero ((dgHomComplex R X Y).homology n)) :
    ∃ (T : Type u) (_ : DGCategory R T) (D : Type u) (_ : DGCategory R D)
      (F : EnrichedFunctor (CochainComplex (ModuleCat.{v} R) ℤ) T C)
      (G : EnrichedFunctor (CochainComplex (ModuleCat.{v} R) ℤ) T D),
      F.IsQuasiEquivalence ∧ G.IsQuasiEquivalence ∧
        ∀ (X Y : D) (n : ℤ), n ≠ 0 → Limits.IsZero ((dgHomComplex R X Y).X n) :=
  sorry
```

State it (in this or a sharper form naming `H⁰(C)`), with the import, and drop the sentence of the docstring.

## C01 — The counit bar resolution cited in §6.1 exists only in an open revision of EnhancedDerivedSheaves, which the description does not name

§6.1, its `*Needs:*` line, Scope and the supplier contracts cite "EnhancedDerivedSheaves E5:abstract.6" (lines 762, 773, 1068, 1180). EnhancedDerivedSheaves on main stops at E5:abstract.5; the section "E5:abstract.6 Bar and cobar resolutions of an adjunction", with the fourth Check the README refers to, is added by pull request #3923. The description's dependency list names #2270 and #2269 only. Name #3923 there, so that the merge order is visible.

The description's prose is also written for an earlier head: "It builds on DGAInfinity (Layers 1 and 5–7)" leaves out what Layer 6 now takes from DGAInfinity §2.4, §§3.1 and 3.5 and §8.1, and the supplier EnhancedDerivedSheaves. A sentence that would be right: "It builds on DGAInfinity (Layers 1–3 and 5–8), EnhancedDerivedSheaves E5:abstract.6 (added by #3923), …".

## C02 — The monoidal example of §6.8, item 3, needs the target to be one of the source categories

Item 3 offers "a monoidal or braided structure on `H^{δ=0} C′_{≥0}`" (line 1003) as data that lift. Items 1 and 2 lift functors out of categories whose cohomology is concentrated in δ-degree `0` and projective, into `C′_{≥0}`, which is only assumed to have no negative δ-cohomology. A product `H^{δ=0} C′_{≥0} ⊗ H^{δ=0} C′_{≥0} → H^{δ=0} C′_{≥0}` lifts to a quasi-functor into `C′_{≥0}`, but the composites in the associativity constraint need `C′_{≥0}` as a source, so the example needs `C′_{≥0}` itself to have projective cohomology concentrated in δ-degree `0`. Say so, or give the example for a category `C` of the first kind inside `C′`.

## N01 — In §6.5 (lines 841–843) the strict end is the kernel of the first Hochschild differential on the column `s = 0`, a subcomplex; "the cocycles of the column `s = 0` killed by" it describes only its closed elements.

## Questions for the author

- In §5.2, which source states the universal property of `C → C_S` in `Hqe` for denominators of nonzero degree? The route through Toën's localization of the shift closure looks right, but no locator is given and I found no published statement.
- In §6.8, does the rigidity lemma hold for a `C` that is not homotopically flat, with bimodules over the strict `Cᵒᵖ ⊗ C`? The route passes through §6.6, which needs flatness (R02); I did not find a counterexample with projective cohomology.

## Verified sound

| Statement | Instances tried | Values computed (README / check) | Result | Change |
|---|---|---|---|---|
| §1.1 projective model structure | `ℤ/2` over `ℤ`; Mathlib `CochainComplex.Plus.modelCategoryQuillen` | not cofibrant, replacement `ℤ →2 ℤ` / same; scoped instance exists | holds; Hovey not read | none |
| §1.2 model category of DG algebras | BCL Def 2.12, Thm 2.14, Prop 2.6; SS Thm 3.1(3) of arXiv v1; `ℤ/2 ∗^L_ℤ ℤ/2` | cofibrant ⇒ flat ⇒ left proper / as stated; `H^{−1} ∋ e ≠ 0` | holds | none |
| §2.2 explicit models | BCL §3.3, Prop 3.20, Rem 3.11 | `Q` on `s, t, h_{nm}`; flat `A`: replace `k⟨S,S⁻¹⟩` only / as stated | holds | none |
| §2.5 cohomology of `L_S A` | BCL Thm 5.1, Cor 5.2, 5.3, 5.8, 5.14(1), 5.16, 5.17, 6.1, Cor 3.24; `k⟨x,y⟩`, `k[x]` | iff on `L_S(H(A))`, then `H(L_S A)` / same; `xᵐy = vx` unsolvable | holds (earlier R02 repaired) | none |
| §0.1 Check 2 | `B`, `B′ = B ∗ k⟨y⟩`; BCL Ex 5.18 | `S` left Ore in `B`, right Ore condition without cancellation; `B′[S⁻¹]` flat on neither side / same | holds (earlier R04 repaired) | none |
| §3.2 Bousfield and Verdier | BCL Def 7.1, Prop 7.2, text before Prop 7.6; `A = ℤ`, `S = {p}` | `A⟦−|s|⟧ → A`; torsion = `Loc(A/s)` / `ℤ/p` generates `p`-power torsion | holds | none |
| §4.2 modules over `L_S C` | Toën Cor 8.8, Thm 7.2(1), Cor 7.6 | quasi-fully faithful, image inverts `S`; `RHom_c(Ĉ, D̂) ≃` bimodules / as stated | holds | none |
| §4.4 Verdier comparison | objects of `C` generate `H⁰(pretr C / B_S)` | `pretr(L_S C) ≃ pretr C / B_S` / Verdier quotient by DGAInfinity §7.2 | holds | none |
| §4.5 one-object categories | BCL Cor 4.27 | localization of `A` as module is `L_S A` / `REnd(L_S A) = L_S A` | holds | none |
| §5.1 central localization | Balmer Constr 3.5, Thm 3.6, Prop 3.7, Lemma 3.8; `Perf(ℤ)` | `ℤ_(p)`, `ℤ/p`, `ℤ/q ≅ 0`; `ℚ`, `ℤ/p ≅ 0` / same; `Z` retract of `cone(s_Z)` | holds | none |
| §5.1 relative form | `g : X → Z`, `Z = cone(t_W)` | `h∘t_X = ±t_W∘h = 0`, `g∘t_X² = p∘t_W∘f = 0` / nilpotent as claimed | holds | none |
| §5.2 `C_S` | `End = k[t]`, `|t| = −2` | `k[t, t⁻¹]`, even degrees / same | holds; universal property unsourced | question |
| §5.3 Kan extensions | variance of `∫^Y M(Y) ⊗ C_S(X, Y)`; `k[x]/(x²)` | left module `C_S(X, −)`, flat colimit of representables / extension `0` | holds | none |
| §5.4 Check | objects `X⟨γ⟩`, `t` of bidegree `(−2, 2)` | `H^{−2j,2j}(X, X) = k·tʲ` / same on the pair `(X, X)` | holds (earlier R03 repaired) | none |
| §6.1 bar constructions | `ℤ[ε]/(ε²)`, `M = N = ℤ`; `d = cofib(id → GF)` | `Tor_n = ℤ` all `n` / diagonal slots `C(X,X)/k` | holds | C01 (citation) |
| §6.2 quotient Homs | Drinfeld 1.3.1, 1.3.2, 3.6(i) | cone formula; bimodule iso if flat, else over `A ⊗^L A°` / as stated | holds | none |
| §6.3 homological epimorphisms | Pauksztello Thm 3.9; Nicolás–Saorín §4 Lemma; Drinfeld 4.6(ii) | equivalent conditions for DGAs; DG categories / as stated | holds | none |
| §6.4 Check 2 | `A = End(ℤ →p ℤ)`, `D = ℤ/p` | `A/p = End(𝔽_p ⊕ 𝔽_p⟦1⟧)`, `φψ + ψφ = 1 ≠ 0` / not graded central | holds | none |
| §6.5 derived ends | `k[x]`; variance of `Hom_k(M(b) ⊗ N(a), E)` | `HH⁰ = k[x]`, `HH¹ = k[x]∂_x` / same; duality with `B(M, C, N)` | holds | N01 |
| §6.6 Morita invariance | `k = ℤ`, `A ≃ ℤ/2 → ℤ/2`, `M = ℤ/2` | README: quasi-iso / `H²`: `0` on `D`, `ℤ/2` on `C` | false without flatness | R02 |
| §6.7 formality, `Γ = 0` | `ℤ[ε]/(ε²)`, `dε = 2` | `H = ℤ/2` in degree `0`; `τ^{≤0}A = A → ℤ/2` / same | holds | none |
| §6.7 formality, `w ≠ 0` | `(X, X, 0)` and `(X, X⟨−γ₀⟩, γ₀)`; §5.4 category | `H⁰End(X) = 0` forced; `id_X` has δ-degree `0` and `1` | vacuous | R01 |
| §6.8 rigidity, `Γ = 0` | column `s`: `Hom(Λ^{⊗s}, H^{n−s}M)`; `C = k`, `M = k⟦1⟧`; `k[u]` | zero for `n < s`; `E₂^{0,0}` = natural families / `H^{−1} = k` | holds given §6.6; `w ≠ 0` vacuous | R01, R02 |
| Lean `nonempty_oreSet_of_isGradedCentral` | `sr = Σ ± r_m s`; `rs = 0 ⇒ sr = 0` | Ore condition and cancellation hold with `GradedRing` in the signature | holds (earlier R01 repaired) | none |
| Lean `triangEnvelope_cones_eq_torsion` | `s_Z = 0`: `cone = Z ⊕ Z⟦1⟧`; `1 ∈ S`, `0 ∈ S` | retract in the envelope; torsion `= 0`, `= ` everything | holds | none |
| Lean fraction statements | `g = L(f′)L(u)⁻¹`, `s_X = u∘m` | `L(s_X) ≫ g = L(m ≫ f′)` / as stated | holds | none |
| Headline formality in Lean | scratch statement over `TauCeti.DGCategory` | elaborates, `sorry` only | statable, absent | R03 |

- Source locators checked against the text: 41 (BCL 21, Toën 8, Drinfeld 6, Balmer 4, Pauksztello 1, Nicolás–Saorín 1); Keller's Section 3.2 and Theorem 4.6 read for §6.6.
- Library declarations opened at the pin: Mathlib `CategoryTheory/Triangulated/Generators.lean` (`triangEnvelope` stable under retracts), `Algebra/Homology/ModelCategory/Injective.lean`, `RingTheory/GradedAlgebra/HomogeneousLocalization.lean`; Tau Ceti `CategoryTheory/DG/Basic.lean`, `CategoryTheory/DG/QuasiEquivalence.lean`, `CategoryTheory/DG/HomotopyCategory.lean`, `CategoryTheory/Triangulated/VerdierLocalization.lean`, `CategoryTheory/Triangulated/LocalizingClosure.lean`, `RingTheory/GradedAlgebra/Localization.lean`.
- Cross-roadmap citations resolved: DGAInfinity on main (Conventions 3–8, §§1.2, 1.3, 3.1, 3.5, 5.1, 6.1, 6.3, 6.4, 8.1, 8.4, Layer 8 Examples); ModelCategories at its open head (§§1.4, 3.3, 3.4, 3.5, 4.1, 6.1, 6.4); EnhancedDerivedSheaves on main (no E5:abstract.6) and at the head of #3923 (E5:abstract.6 and its fourth Check); RealizationAndSimpleMindedCollections at its open head (Layers 5–6).
- Earlier review: R01–R04, C01–C09 and N01–N03 are all repaired at this head.
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing in the pull request lies outside the roadmap folder.
- Elaboration of `Suggested.lean` at the pin: eight `sorry` warnings and nothing else. `#check @` types compared with the README for all 12 declarations: every theorem keeps its binders; `torsion` and `cones` mention all they need.
- One-tactic probes (`simp`, `rfl`, `infer_instance`, `aesop`) close none of the eight theorems.
- Overlap check: read DGAInfinity (main and its open revision), RationalHomotopyModels, StablePeriodicCurved, ZigzagPreprojective (main), ModelCategories, DerivedInfinityCategories, EnrichedLocalization, SimplicialCategories, RealizationAndSimpleMindedCollections and the open revision of EnhancedDerivedSheaves. Shared objects and owners: DG quotients, derived categories, Morita theory, Hochschild cochains and `A∞` formality belong to DGAInfinity and are cited; the counit bar resolution belongs to EnhancedDerivedSheaves (open revision, C01); the projective model structure on diagrams belongs to ModelCategories §7.2, that on complexes of `k`-modules to this roadmap. Nothing else is shared.

Downstream use: derived localization `L_S A`, 7 clauses: DG algebra → `TauCeti.IsDGAlgebra`; classes `S ⊆ H(A)` → `TauCeti.IsDGAlgebra.Cohomology`; derived under-category → §1.2 with ModelCategories §3.3; `S`-inverting → §2.1; units of `H(B)` → Mathlib `IsUnit`; derived free product → §1.2 with ModelCategories §3.5; `H(L_S A) ≅ S⁻¹H(A)` in the Ore case → §§2.5, 0.1.

Downstream use: fraction theorem `H* Hom_{C_S}(X, Y) ≅ S⁻¹ H* Hom_C(X, Y)`, 8 clauses: small DG category → `TauCeti.DGCategory`; `H*(C)` → §0.3; `Z*(H*(C))` → §0.3; denominator set → Convention 6, §0.2; `pretr C` and cones → DGAInfinity §5.4; Drinfeld quotient → DGAInfinity §7.1; full subcategory → `TauCeti.DGFullSubcategory`; the isomorphism → §5.1 relative form with DGAInfinity §7.2.

Downstream use: formality and rigidity in a weight grading, 6 clauses: `Γ`-graded DG category → Convention 7; δ-degree of a morphism → no provider (R01); truncation zigzag → §6.7; derived end → §6.5; invariance under the zigzag → §6.6 (R02); natural families on `H^{δ=0}` → §6.8.

Source independence: 16 passages compared with 7 sources (BCL Definition 2.12, Theorems 2.14 and 5.1, Corollary 5.16, Definition 7.1, Example 5.18; Balmer Theorem 3.6, Proposition 3.7, Lemma 3.8; Toën Corollaries 4.8, 8.7, 8.8; Drinfeld 1.3.1, 3.3; Keller Section 3.2; Pauksztello Theorem 3.9), none shared beyond forced phrases of four to six words; largest share BCL, 45 of 88 locators; contents compared with BCL: independent (Layer 2 draws on its Sections 3, 4.2, 5, 6, 9 out of order, Layer 3 on Sections 4, 5.2, 7, and Layers 0, 1, 4, 5, 6 rest on other sources).

Research link: Layers 2–3 formalize Braun–Chuang–Lazarev's derived localisation (2018); Layer 4 Toën's localization of dg-categories (2007) against Drinfeld's DG quotients (2004); Layer 5 carries Balmer's central localization (2010, Theorem 3.6) to DG categories; §6.6 extends Keller's derived invariance of the Hochschild complex (2003). Rests on the README's references and on those texts, which I read.

## Not verifiable

- Hovey, *Model categories*, Theorem 2.3.11 and Section 2.3 (§1.1): no legal copy found; the theorem number is confirmed only through BCL's citation of it.
- Schwede–Shipley: read in arXiv v1, where the result is Theorem 3.1(3); the published number 4.1(3) is confirmed only through BCL's citation. Pauksztello and Nicolás–Saorín were read in arXiv v1.
- Stenström, Năstăsescu–Van Oystaeyen, Tabuada, Neeman, Krause, Dwyer, Hovey–Palmieri–Strickland: outside the sample and not read.

## Source issues

- **Misprint** in BCL at Example 5.18, p. 32 (arXiv v3): the source says `t` becomes invertible in the localisation of `A`, before `A` is introduced; it should be the localisation of `B`; affects nothing.

## For the human reviewers

- No cited source states the Layer 5 fraction theorem for DG categories with central denominators of nonzero degree or bidegree; the README assembles it from Balmer 2010, Theorem 3.6, and Drinfeld's quotients (README §§5.1–5.2).
- §§6.7–6.8 (truncation formality in a weight grading, the rigidity lemma) cite no source; the README gives its own proof routes.
- Keller's *Derived invariance of higher structures on the Hochschild complex* is cited as a 2003 preprint; it was read on its author's page.
- The pull request description states that the roadmap was drafted with Claude Opus 5.5 and has not yet been reviewed by a human.
