# Review of TensorEndomorphismLocalizations (pull request #6764 at 63e01f6)

**Verdict:** needs changes

**Summary.** Needs changes, for three reasons, none of them a false statement: the mathematics of all ten sections was recomputed against Galindo–Rowell–Ruan §§2–3 and the other sources and every locator is now right. The tower theorem of §§2.1–2.2 can be written against the pinned libraries, so `Suggested.lean` should state it and its docstring's reason for not doing so is wrong (R01). Two objects have a second owner: the braiding-unitarity theorem of §4.1 is also added to CategoricalOperatorAlgebras by pull request #6785 (R02), and the finite copower of §0.2 is already planned by PivotalSpherical §6.5 on main (R03). There is one small correction and one format note; two points are left for the human reviewers.

Of the previous review's remarks: C01–C06 and N01–N03 are repaired (the locators, the index set `i∈Irr(A)` in §1.2, the sentence of §0.1, the proposed Yang–Baxter names, the owner of braiding unitarity, the home of the integral-summand lemma, the code spans, the pull-request number, the reference list). R01 is partly repaired: the docstring now names the four headlines and what each lacks, but see R01 below. N04 is repaired except for the docstring's title line (N01 below).

## R01 (P2) — The tower theorem of §§2.1–2.2 is statable at the pins, but `Suggested.lean` states only an algebra fact with no object of the roadmap in it

An implementer reading the Lean file as the acceptance test still finds one statement, `image_factor_of_equal_kernel`, about arbitrary algebras over a commutative ring, and a docstring (lines 14–18) saying that the existence of the maps `Φₙ` with tensor compatibility "require §0.2's finite copower functor K⊙U … §1.2's single intertwiner". Those are ingredients of the proof, not carriers of the statement. The statement needs tensor powers of an object, the endomorphism algebra, the Frobenius–Perron dimension and tensor powers of a vector space, and all four exist at the pins: `TauCeti.tensorPow` and `TauCeti.tensorPowAddIso` (`TauCeti/CategoryTheory/Monoidal/TensorPow/Basic.lean`), `TauCeti.frobeniusPerronDim` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`), Mathlib's `Algebra R (End X)` for a linear category, and the monoidal category `ModuleCat ℂ`. The following elaborates at the pins with `sorry` as its only warning (the fusion hypotheses are those of `frobeniusPerronDim`):

```lean
theorem exists_tensor_endomorphism_tower {C : Type u} [Category.{v} C] [Abelian C]
    [MonoidalCategory C] [MonoidalPreadditive C] [RigidCategory C] [Linear ℂ C] [MonoidalLinear ℂ C]
    [IsFiniteSemisimpleCategory C] [∀ X Y : C, FiniteDimensional ℂ (X ⟶ Y)] [Simple (𝟙_ C)]
    [EssentiallySmall.{w} C] [Finite (SimpleClasses C)] [BraidedCategory C]
    (X : C) (hX : ¬ Limits.IsZero X) (m : ℕ) (hm : frobeniusPerronDim ℂ X ^ 2 = m) :
    ∃ (W : ModuleCat.{0} ℂ) (Φ : ∀ n, End (tensorPow X n) →ₐ[ℂ] End (tensorPow W n)),
      Module.Finite ℂ W ∧ Nontrivial W ∧ (∀ n, Function.Injective (Φ n)) ∧
      ∀ (n k : ℕ) (u : End (tensorPow X n)) (v : End (tensorPow X k)),
        (Φ (k + n) (End.of ((tensorPowAddIso X n k).inv ≫ (u.asHom ⊗ₘ v.asHom) ≫
            (tensorPowAddIso X n k).hom))).asHom =
          (tensorPowAddIso W n k).inv ≫ ((Φ n u).asHom ⊗ₘ (Φ k v).asHom) ≫
            (tensorPowAddIso W n k).hom := by
  sorry
```

The smallest repair: state this theorem (in this or an equivalent form; the Yang–Baxter equation for the image of `c_X,X` under `Φ 2` can be added as a conjunct, being an equation between morphisms of `ModuleCat ℂ`), and correct the first bullet of the docstring to say what is actually missing for the rest of it (the trace identity needs the sum over simple classes of traces on `Hom(S, Xⁿ)`; the value `dim W = a·D_A` needs the subcategory `⟨X⊗X̄⟩`). The bullets for §3.1 (kernels in `ℂ[Bₙ]`: no braid action on `tensorPow` at the pin), §3.2 and §4.1 I checked and they stand. The auxiliary theorem may stay as the marked sanity statement it now is.

## R02 (P2) — Braiding unitarity has two owners: §4.1 here and the section CA2d that pull request #6785 adds to CategoricalOperatorAlgebras

Whoever implements the two roadmaps would prove Galindo's Theorem 3.2 twice. The scope section says this roadmap "also owns the braiding-unitarity theorem needed by §4.1" (line 301) and §4.1 says "This theorem is a target of §4.1" (line 289). Pull request #6785, by the same author, adds to `TauCetiRoadmap/CategoricalOperatorAlgebras/README.md` a section "CA2d. Unitary semisimple modules and Morita transport" whose text (its line 851) reads "Prove that every braiding on a unitary fusion category is unitary", with the same source and the same remark on the corrected proof; its AccessibleTensorTowersAndCompactReconstruction names CA2c–CA2d as the owner. The theorem is a statement about unitary fusion categories with no localization in it, so its home is CategoricalOperatorAlgebras. The previous review asked for the theorem to be a target here because main does not state it; that remains true, and what is new is the second copy.

The smallest change keeps the statement in §4.1 while CA2d is not on main and changes the ownership sentences, as §0.3 already does for the integral-summand lemma: say in §4.1 and in the scope section that the theorem belongs to CategoricalOperatorAlgebras, layer CA2, and is proved once; and in the description name #6785 as the pull request that states it there, with the order in which the two merge (the second to merge drops its copy and cites the first).

## R03 (P2) — The finite copower `K⊙U` built in §0.2 is already planned by PivotalSpherical §6.5 on main

Two roadmaps would each build the copower of an object by a finite-dimensional vector space. The Conventions say "Construct the copower functor and its canonical comparisons from finite biproducts and linear Hom spaces, transporting between bases" (lines 38–39) and §0.2 "Build finite copowers K⊙U, their evaluation maps, tensor comparisons" (line 114). `TauCetiRoadmap/PivotalSpherical/README.md` on main, §6.5, already has: "tensoring a finite-dimensional vector space with an object means its finite copower. Supply this copower API and its basis-independent comparison" (line 288), and lists "finite copowers" among what that subsection specifies. Neither pinned library has it, so one of the two roadmaps builds it and the other cites.

A roadmap on main is the earlier owner. Either cite `PivotalSpherical §6.5` on the Needs line of §0.2 for the copower and its independence of the basis, with a `### From PivotalSpherical` entry in the contracts, and keep here what that section does not state (the comparisons `U⊗(K⊙V) ≃ K⊙(U⊗V) ≃ (K⊙U)⊗V`, the identification `End(K⊙U) ≃ End(K)⊗End(U)`, injectivity of `T ↦ T⊙1_U`, and the Hilbert structure of §4.1); or, if scheduling §0.2 behind that section is unwanted, say in the scope section that the copower functor and its basis independence are the API of PivotalSpherical §6.5 and are built once.

## C01 — `metadata.toml` has no `core = true`

The file holds only `topic = "math.QA"`. The roadmap is algebra (fusion categories, braid representations), and its neighbours FiniteTensorAndExactModuleCategories and BraidedFusionAndModularData carry `core = true` after the same topic. Without the key, workers that choose core roadmaps pass it over. Add the line.

## N01 — Process lines in the README and the Lean docstring

The README ends with "Prepared aided by Muse Spark and Codex." (line 384) and the module docstring repeats it (line 36); the docstring also fixes the statement "At Lean 4.37.0-rc1, Tau Ceti f98bd9c3 and Mathlib 9a422c5b" (line 10), which is out of date at the next pin, and its title is "Suggested interfaces for …" where the house form is "<title>: target signatures". Credit belongs in the pull request's description, where it already is.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 equal algebra kernels ⇔ injective map on `Aₙ` (GRR Def. 2.1, GHR Prop. 4.12) | n = 1; B₂≃ℤ with σ↦ζ, σ↦ζ²; X = 1 | n=1: both kernels 0; group kernels 3ℤ = 3ℤ, σ−ζ ↦ 0 vs ζ²−ζ ≠ 0; X=1: augmentation ideal | true, Checks true | none |
| §0.2 positive powers, copower, trace uniqueness (GRR §2.1, Lemma 2.5; EGNO Cor. 4.11.4 p. 80) | Ising σ (period 2, h=2); X = 1; X = 0 | `[S⊗H:T]` on {1,ψ} = all-ones matrix, primitive, Perron vector (1,1); X=1: End = ℂ; X=0 excluded by standing hypothesis | true | R03 |
| §0.3 integral summands, `H⊗U ≃ d_U·H` (EGNO Lemma 3.5.6 p. 59, Prop. 3.3.6; GRR Lemma 2.3) | Fibonacci a+bφ∈ℤ; Ising H=1+ψ, U=ψ; T≺Xⁿ | b=0; H⊗ψ = ψ+1 = 1·H; `T⊗T̄ ≺ (X⊗X̄)ⁿ` so d_T² ∈ ℤ | true | none |
| §1.1 `[N:Y]=d_Y·d_X`, `as ∣ [N:Y]`, M (GRR Lemma 3.2) | Ising σ (a=1,s=2); pointed X; X = 2·1 in Vec; X = σ⊕σ | N=2σ, 2=√2·√2, M=σ; N=M=X̄; N=2·1, M=1, M⊗X=2H; N=4σ, as=4, M=σ, M⊗X=2H | true | none |
| §1.2 `dim W = a·D_A`, identity (4) (GRR §3.2, Lemma 3.3) | Ising; X=2·1; i∈Irr(A) | dim K_i = a·d_i: 1,1 → W dim 2 = 1·2; K₁ dim 2, W dim 2 = 2·1; no zero block | true | none |
| §2.1 `αₙ`, block identity, `βₙ`, `Φₙ` (GRR (5), (6)) | n=1,k=1; source/target of βₙ | `W²⊙M → M⊗(W⊙M)⊗X → M³⊗X²`; `αₙ=(1_M⊗βₙ)(1⊙η)`; `βₙ: W^{n−1}⊙U → Mⁿ⊗Xⁿ` | true | none |
| §2.2 tensor and trace identities (GRR Thm 3.1 (2)) | u=1_X; compatibility with u⊗1_X; Ising n=2, e onto 1 | 1=1; `Tr Φₙ₊₁(u⊗1) = w·Tr Φₙ(u)`; 4·1/2 = 2 | true | R01 |
| §3.1 localization, multiplicities `wⁿd_i/d_Xⁿ` | pointed; Ising n=1,2 | w=1, R scalar; 2·√2/√2=2; 4·1/2=2 for 1 and ψ, total 4 = dim W² | true, Check true | none |
| §3.2 `g∣a`, classification of P, least dimension (GRR Prop. 3.4, (7)) | unit multiplicity in `g(M₀⊗X)≃aH`; P general; X=2·1 | a = g·[M₀⊗X:1]; `a²s[P:Y] = k·as·g[M₀:Y]` ⇒ P=(kg/a)M₀; least dim 2 = rank needed for M₂(ℂ) | true | none |
| §4.1 unitary case, braiding unitarity (GRR Lemma 3.3; Galindo Thm 3.2 in arXiv v3) | proof of Thm 3.2 re-read | `τ_{S,Y}=c_{S,Y}` from naturality; `c_{S,X}=(u⊗1)*c_{S,Y}(1⊗u)` unitary | true | R02 |
| Headline: tower `Φₙ` | scratch statement at the pins | elaborates, `sorry` only | statable, absent | R01 |
| `image_factor_of_equal_kernel` | f=g; zero algebra; trial proof via `Ideal.quotientKerAlgEquivOfSurjective`, `Ideal.Quotient.liftₐ` | φ = inclusion; φ = 0; skeleton elaborates up to two routine goals | true, marked auxiliary | R01 |
| Conventions: Yang–Baxter interface | linked Mathlib file at the cited commit | defines `rTensorMid`, `lTensorMid` (with `TensorProduct.assoc`), `YangBaxterEquation`, `BraidedVectorSpace` with no invertibility; none at the pin | as described | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | BraidImageFiniteness §0.1 | yes, at its open head | yes: `Bₙ → Aut(Tₙ(X))`, reparenthesisation, braided-functor transport | group level; linear extension built here |
| §0.2 | FiniteTensorAndExactModuleCategories §§0.1–0.2, 0.5 | yes, on main | yes: finite models, tensor and duality, positive FP character | — |
| §0.2 | BasedRingsAndFusionGradings §§1.1–1.2, 3.1–3.2 | yes, at its open head | yes: unique positive character, algebraic integrality, faithful and universal gradings | — |
| §0.3 | BasedRingsAndFusionGradings §§1.2, 3.3 | yes | yes: algebraic integers, square classes; Lemma 3.5.6 not a target there | stated here with its home, correct |
| §4.1 | CategoricalOperatorAlgebras CA1a, CA2a | yes, on main | yes: C*-categories, unitary tensor duality | braiding unitarity not on main (R02) |

- Source locators checked against the text: 21 (GRR Def. 2.1, §2.1, Lemmas 2.3, 2.5, 3.2, 3.3 with (4), Thm 3.1 with (2), (5), (6), §§3.1–3.2, Prop. 3.4 with (7); EGNO Prop. 3.3.6, Lemma 3.5.6 p. 59, Cor. 4.11.4 p. 80, Def. 9.6.1 p. 285; GHR Def. 1.2, Prop. 4.12; Galindo Thm 3.2 and Remark 3.1 of arXiv v3).
- Library declarations opened at the pin: `TauCeti.tensorPow`, `TauCeti.tensorPowAddIso`, `TauCeti.frobeniusPerronDim`, `TauCeti.IsTensorGenerator`, `TauCeti.tensorPowShiftIso`; no Yang–Baxter name, no copower and no braid-group action on tensor powers in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 5 rows above, all found; AccessibleTensorTowersAndCompactReconstruction (open) cites §§0.1, 0.2, 3.1, 4.1 of this roadmap.
- Dependency check: `depcheck: 96 roadmaps, 414 edges, 0 problem(s)`; section check: `0 finding(s)`; 21 local Needs edges recounted, acyclic.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning; its one declaration keeps all seven instance binders.
- Downstream use: sufficiency theorem (GRR Thm 3.1; used by AccessibleTensorTowersAndCompactReconstruction), 9 clauses: braided fusion category → Conventions, FiniteTensorAndExactModuleCategories §§0.1–0.2; FPdim → its §0.5 and `TauCeti.frobeniusPerronDim`; a√s, A → §0.3; copower → §0.2 (and PivotalSpherical §6.5, R03); W → §1.2; Φₙ → §2.1; tensor and trace → §2.2; kernels → BraidImageFiniteness §0.1 with §§0.1, 3.1; unitary → §4.1 with CategoricalOperatorAlgebras CA1a, CA2a. In Lean: statable in part, absent (R01).
- Downstream use: uniqueness of the normalized positive trace (used by AccessibleTensorTowersAndCompactReconstruction §0.2), 4 clauses: tower with u↦u⊗1_X → §0.2; tracial, normalized → §0.2; nonnegative on idempotents → §0.2; value d_S/d_Xⁿ → Conventions, §0.2.
- Filed text: none found.

Overlap check: read AccessibleTensorTowersAndCompactReconstruction, WeaklyGroupTheoreticalBraidImages, BraidImageFiniteness, BasedRingsAndFusionGradings, UniversalAbelianTensorFactorizations, PivotalSpherical, BraidedFusionAndModularData, ConcreteFusionCategories, CategoricalOperatorAlgebras; tensor-power braid representation: BraidImageFiniteness, cited; FP character: FiniteTensorAndExactModuleCategories, cited; braiding unitarity: here and CategoricalOperatorAlgebras CA2d of #6785 (R02); finite copower: here and PivotalSpherical §6.5 (R03); nothing else shared.

Source independence: 12 passages compared with 4 sources; longest shared run nine words (the description of the subcategory of summands of sums of positive powers, GRR line 204), otherwise at most five; largest share GRR, 14 of 20 locators; contents compared with GRR §§2–3: ten sections against nine subsections, not one to one (§§2.1, 2.5 and the opening of §3 merge into 0.2; §3.3 splits into 2.1, 2.2, 3.1; unitary clauses gathered in Layer 4), order of Layers 1–3 forced by the Needs lines 1.2→1.1, 2.1→1.2, 2.2→2.1, 3.1→2.2, 3.2→3.1: independent.

Research link: the sections are the sufficiency half of the Rowell–Wang localization conjecture (Rowell–Wang 2012; Galindo–Hong–Rowell 2013), as proved in Galindo–Rowell–Ruan (arXiv 2026), Theorem 3.1 and Proposition 3.4; AccessibleTensorTowersAndCompactReconstruction uses them for necessity. Rests on GRR §1 and the README.

Scope: mainstream mathematics — quantum algebra; the notions (localization, FP dimension, integrality) are in Galindo–Hong–Rowell, IMRN 2013 (Crossref), Rowell–Wang, Comm. Math. Phys. 311 (2012) (Crossref), EGNO, AMS 2015 (read); the headline theorem is in the unpublished arXiv preprint 2611.27972v2, counted together with these. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Rowell–Wang, *Localization of unitary braid group representations*: not read; its venue is from Crossref and its role from GRR §1.
- The arXiv licence of 2611.27972 that the README describes: the listing page was not read.

## Source issues

- none

## For the human reviewers

- Licence: §§1.1, 1.2 and 2.1 follow the proofs of Lemmas 3.2, 3.3 and Theorem 3.1 of arXiv:2611.27972v2 step by step in that preprint's notation (N, M, H, U, K_i, L_i, π, η, δ, αₙ, βₙ, Φₙ); no sentence is shared.
- Licence: `README.md` line 384 and `Suggested.lean` line 36 read "Prepared aided by Muse Spark and Codex."
