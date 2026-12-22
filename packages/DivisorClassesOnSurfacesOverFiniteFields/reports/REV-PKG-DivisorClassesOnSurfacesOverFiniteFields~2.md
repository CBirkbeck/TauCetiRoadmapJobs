<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42846#issuecomment-7956852344 -->
Review (claude) of f3e4003

Verdict: accepted

**Source independence:** 12 passages compared with 8 sources this round (41 with 11 in the first), none shared beyond statements of hypotheses; largest share OAI26TCD, 25 of the 113 citations by source key in the layers; contents compared with OAI26TCD (Parts I–III): independent, the README's layers run in the reverse of the source's order.

**Research link:** Layers 1–5 state, given the surface case, the reductions of de Jong–Morrow (2019), Ambrosi (2018) and Kahn (2023), Milne's theorems on zeta values (1975, 1986, 1988) and the Kato–Trihan theorem (2003) in the Geisser–Suzuki normalization (2020); Layers 6–10 state the top of the OpenAI manuscript (2026). Rests on the README's sources, read.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps carried by the OpenAI mathematics collection) meets the published-mathematics test for §9.1 and Layer 10, carried only by OAI26TCD and its statement files (unrefereed). Field: arithmetic geometry. Layers 1–5 rest on refereed sources read here: J. Eur. Math. Soc. 21 (2019), Essent. Number Theory 2 (2023), Amer. J. Math. 108 (1986), J. Number Theory 208 (2020). No cited author is the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted. The one finding of the first round is repaired: §5.3 (b) now states the adelic description of the cohomology of a locally free sheaf on the base curve, with a route through two sections of SchemeAndStackFoundations that state what the route uses, and I recomputed its Check. The fifteen sampled targets agree with their sources at the locators given, the dependency and section checks are clean, `Suggested.lean` elaborates with no message and rightly states nothing, and the filed text is carried without departure. There are three small corrections and one format note, none blocking.

## Repairs of the first round

- **F01 (the adelic step of §5.3 (b))**: repaired. The statement now reads "`H⁰(B, E)` and `H¹(B, E)` are finite and are the kernel and the cokernel of the diagonal map `E(K) → E(𝔸_K)/E(𝒪_𝔸)`, so every Haar measure on `E(𝔸_K)` gives `E(𝔸_K)/E(K)` the measure `q^(−χ(B, E))` times that of `E(𝒪_𝔸)` (GS20, Proposition 3.2 and its proof, stated there for `E = Lie 𝒜`)", and the route derives it from "the localization sequences of cohomology with supports (SchemeAndStackFoundations §2.7)". I opened §2.7 on main: it states `supports_localization_triangle` with its long exact sequence and excision, `localCohomology_module_comparison`, flat base change and flat excision, and the Check `H¹_m(R) ≅ K/R` for a discrete valuation ring; §2.6 states the vanishing on affine schemes and finiteness over a proper Noetherian base. GS20 line 256–310 has Proposition 3.2 with this proof. The citation of §3.3 is gone from the needs line, the Layer 5 Dependencies, the Scope list and the contract.
- **C01 (the id §2.26 is taken by several additions)**: nothing to change, as said then; it stands as C02 below, since main still ends Layer 2 of SchemeAndStackFoundations at §2.25.
- **C02 (the two needs lines in title form)**: settled as not actionable in the package. The reason holds: a needs line that cites by id a section existing only as this package's unit is refused by the section check, and the title form names the layer that will hold the unit.
- **C03 (the needs line of §5.1)**: repaired: "SchemeAndStackFoundations §§2.1, 2.2, 2.22 and 4.13", with the locators at the two claims of the route.
- **C04 (the comparison sentence of §10.4)**: repaired: "every base is good, a smooth connected scheme of dimension one over a field being integral and noetherian with every closed point of coheight one … the bases are the curves `B` of the Conventions, with `K` their function field".
- **C05 (the list lines of the two units)**: nothing to change in a package, which carries the units only.
- **N01, N02**: repaired: the docstring names `CategoryTheory.Pseudofunctor.IsGerbe`, and the four Tau Ceti entries carry their files; I opened all five at the pin.

The repaired pattern (a route step attributed to a supplier section that does not state it) I looked for in the sampled sections; C01 and C03 below are what I found, both in routes and neither touching a statement.

## C01 — The route of §2.2 uses the purity of `H¹` and lists no section for it

An implementer who schedules §2.2 from its needs line does not see that the step "with the Kummer sequences … and the Hochschild–Serre sequence … it makes `Pic(Y) ⊗ ℤ_ℓ → H²(Y, ℤ_ℓ(1))` onto" needs the kernel `H¹(Gal(k̄/k), H¹(Y_k̄, ℤ_ℓ(1)))` of `H²(Y, ℤ_ℓ(1)) → H²(Y_k̄, ℤ_ℓ(1))^Γ` to be finite, that is, that `1` is not an eigenvalue of Frobenius on `H¹(Y_k̄, ℚ_ℓ(1))`, and the finite generation of the adic group over `k`. The README's own Check of §3.3 shows that the step fails without it: for `𝔾_m` both sides of `(C_ℤ)` are zero while `E/P = ℤ_ℓ`. The route of §3.3 (b) spells the same argument out with DeligneWeightsAndPurity §7.15 and EtaleCohomologyFoundations §§F.4.2 and F.4.4.

The smallest change: add to the needs line of §2.2 and to the Layer 2 Dependencies the sections that give it for a smooth projective `Y`, WeilConjectures §3.2 (which §§2.1 and 2.3 already list) and EtaleCohomologyFoundations §§F.4.2 and F.4.4, and one clause in the route saying that the kernel is finite by the weights of `H¹`.

## C02 — The id `SchemeAndStackFoundations §2.26` is added by several pull requests at once

Three open roadmap pull requests (those that add TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses and RankGapsOnThickCrossesPartII) each add a section §2.26 to Layer 2 of SchemeAndStackFoundations, on other subjects (the `ℓ`-adic Kummer sequence; étale direct images along integral morphisms; the two-lattice sequence), and board packages carry the same units. None states the universe comparison. Main still ends Layer 2 at §2.25 and JacobianChallenge's Layer E at §E.7, so the ids this package carries are the right ones today; the second to merge renumbers its addition and its citations.

## C03 — The last step of the route of §10.6 passes between two notions of projectivity without saying how

(R₀) asks for `f` projective in the sense of §10.1, a closed immersion into `X × Proj ℤ[x_i]`. The route ends "the blow-up of a finitely generated ideal sheaf of a projective `k`-scheme is projective over it (StableReduction §4.1)", and §4.1 proves the blow-up "a projective morphism in the sense of §2.5" of that roadmap, with `𝒪(1)` relatively ample. A reader has to supply the passage: `𝒪(1)` twisted by the pullback of a high power of an ample bundle of `X` is ample on the proper `k`-scheme `Y`, which embeds `Y` in a projective space over `k`, and with `f` gives the closed immersion. The route is marked as an outline and the implication is true, so one clause naming this step is enough.

## N01 — The Scope list for SchemeAndStackFoundations is shorter than the contract

The Scope paragraph lists §§0.9 … 5.7 and §2.26 but not §§2.1, 2.2, 2.22, 3.4, 5.1 and 5.10, which the layers cite and the contract "From TauCetiRoadmap.SchemeAndStackFoundations" lists (the Leray spectral sequence, added to §5.1 in the repair, among them).

## Verified sound

**Elaboration.** `lake env lean packages/DivisorClassesOnSurfacesOverFiniteFields/Suggested.lean`, run from the content checkout: exit 0, no message. The file has eight imports, all present at the pins, one module docstring and an empty namespace: no declaration, no `sorry`, no `set_option`. The one-tactic probe and the `#check @` comparison have nothing to try.

**Headline theorems (step 7).** From the Summary: divisors and one-cycles given SurfaceTate(p) (§§3.3, 3.4); one surface (§§2.1–2.3); Birch and Swinnerton-Dyer given SurfaceTate(p) (§§5.2, 5.4); SurfaceTate(p) from `(P′)_p` and J6–J8 (§9.1); the statement-file forms (§§10.3, 10.5, 10.8). The docstring names each as not statable with the carrier lacking, and the reasons hold at the pins: `AlgebraicGeometry.Scheme.GmEtale` and `muEtale` exist on the small étale site (TauCeti/AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean) with no short exactness there; `kummerSequence` is on the big site (TauCeti/AlgebraicGeometry/Sites/Big/Kummer.lean); nothing relates `LineBundleClass` to `Sheaf.H` in degree one. No statable headline is absent and nothing is padding.

**Names at the pins, opened this round.** Mathlib: `ContinuousCohomology.tateShafarevich` (RepresentationTheory/Homological/ContCohomology/Sha.lean), `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff` (LinearAlgebra/Dual/Lemmas.lean), `AlgebraicGeometry.Scheme.ord` (AlgebraicGeometry/OrderOfVanishing/Basic.lean), `MeasureTheory.Measure.addHaarMeasure` (MeasureTheory/Measure/Haar/Basic.lean). Tau Ceti: `CategoryTheory.Pseudofunctor.IsGerbe`, `TauCeti.subsingleton_brauerGroup_of_finite`, `TauCeti.asymptoticSpectrum`, `TauCeti.CoordTensor`, `TauCeti.CoordTensor.restrictLE`, `AlgebraicGeometry.Scheme.IdealSheafData.blowup` and `blowupToBase`, `TauCeti.IsFunctionField`, `TauCeti.Place`, `TauCeti.Place.degree`, `AlgebraicGeometry.Scheme.preservesSheafification_smallEtaleTopology_addCommGrpCat_uliftFunctor`. All exist. The three `Comparator.*` names are the statement files' own, cited as locators.

**Sources: the seeded sample (15 targets).** Read at the locator in the cached texts.

| target | locator | what the text has there | agrees |
| --- | --- | --- | --- |
| 2.2 | MIL86, Lemma 9.1, p. 349; Proposition 6.3, p. 333; Lemmas 6.1, 6.2, Corollary 6.4; MIL88, §8, p. 100; OAI26TCD, Lemma 13.1, p. 62 | for `r = 1` and the weak Tate statement at one `ℓ`, `H²(X, 𝔾_m)` finite (MIL86 line 1556); Gabber's theorem used in the proof of 6.3 (line 1111); the corrections (MIL88 line 1107) | yes |
| 2.3 | TAT66, Conjecture (C), p. 426; MIL86, Theorem 0.2, p. 299, Proposition 9.2, p. 350; MIL88, Proposition 6.4, p. 94, Remarks 6.5, 6.7, pp. 94–95 | hypothesis "1 not a multiple root for all `ℓ`"; `α₁ = χ(O) − 1 + dim PicVar` (MIL88 line 935); `Br¹ = H²(X, 𝔾_m)` and the identification with (C) (lines 959–969) | yes |
| 3.1 | MOR19, Theorem 4.3, Lemma 4.2, Proposition 4.1, Corollary 1.5 | present at lines found by number; the first round read them in full | yes |
| 3.5 | MOR19, Theorem 1.4 (= 0.2), Corollary 1.5, Theorem 2.6, Corollary 3.4 | `k` perfect (line 41); the three conditions; the pencil and the single exceptional divisor of the source's proof (lines 330–353) | yes; the README's (b), (c) replace the two steps, as it says |
| 4.2 | OAI26TCD, Proposition 13.2, proof, p. 63 | henselizations and completions give the same local conditions (line 3128) | yes |
| 4.5 | GS20, Conjectures 2.1, 2.2, Corollary 4.5 | lines 228–241, 500 | yes |
| 5.1 | TAT66, Theorem 3.1, p. 424; GEI21, Theorem 1.1 and (1), pp. 1–2; OAI26TCD, p. 63 | proper, regular of dimension 2, connected geometric fibres, a section; `Br(V) = 0` for a complete curve (TAT66 lines 242–248); the formula with indices (GEI21 line 27) | yes |
| 5.3 | GS20, Conjecture 2.2, Propositions 3.2, 4.1–4.4 | Proposition 3.2 with `q^(−χ)` and its proof by excision, localization and approximation (lines 256–310) | yes |
| 6.2 | ArithmeticTensorPrices §§8.5, 9.2 (b), 9.3 (b), (c) | wires `F(E_ab(q)) = W({a, b})·log₂ q`; the price system of (b); for a geometric price the Euclidean wire pseudometric and `V₁` | yes |
| 7.1 | OAI26TCD, Definitions 2.1–2.3, p. 8 | lines 357–396; the rank of `v ↦ (R_1v, …, R_Dv)` at line 396 | yes |
| 8.2 | OAI26TCD, Definitions 3.5, 3.6, pp. 19–20 | lines 1000–1018 | yes |
| 10.2 | none (the README's own argument; SchemeAndStackFoundations §2.26 is the unit) | — | — |
| 10.3 | OAI26CC, TateDivisorsSurface.lean, the two theorems | `∃ P, ∀ ℓ, ∃ T, ∀ k X f, Projective f → krullDim X ≤ 2 → ∀ Ω h, range = fixed set` (lines 331–350) | yes, quantifier for quantifier |
| 10.5, 10.8 | OAI26CC, FunctionFieldBSD.lean, `Comparator.birch_swinnerton_dyer` and `formula` | nine conjuncts in the order (1)–(9); `q^χ·∏ᶠ c_v` | yes |

Page numbers were read from the printed heads (TAT66: the article begins at 415 on the second page of the file, so Theorem 3.1 is on p. 424, (C) on p. 426, Theorem 5.2 on p. 436; MIL86 and MIL88 from their running heads). Every cited work has a manifest entry (16 entries, none added).

**Adversarial table** (the changed passages, the sampled targets, the headlines).

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.3 (b), adelic description | `E = O` on `ℙ¹` | kernel `𝔽_q`, cokernel `0`, `χ = 1`; `μ(𝔸_K/K) = q^(−1)`, the classical `q^(g−1)` at `g = 0` | holds | none |
| same | `E = O(−2·∞)` on `ℙ¹` | `μ(E(𝒪_𝔸)) = q^(−2)`, `h⁰ = 0`, `h¹ = 1`, `χ = −1`; `q·q^(−2) = q^(−1)`; with `q^χ`: `q` and `q^(−3)` | holds; sign pinned | none |
| same, the measure step | index count | `E(𝒪_𝔸) → E(𝔸_K)/E(K)` has kernel `H⁰` and image of index `#H¹`, so the measure is `μ(E(𝒪_𝔸))·#H¹/#H⁰` | `q^(−χ)` | none |
| same, route | `U′ = 𝔸¹`, `Z = {∞}` | `0 → 𝔽_q → 𝔽_q[t] → K/O_∞ → 0`; `H¹_m(R^r) = (K/R)^r` for a discrete valuation ring | exact | none |
| 5.3 (b), `vol` | `E₀ ⊗ 𝔽_q(t)`, `U = ℙ¹`; `U = 𝔸¹` | `vol = 1/q^(−1) = q = 1·q·1`; `(N₀/q)/q^(−1) = N₀ = q·(N₀/q)` | holds | none |
| 4.5 | `E₀ ⊗ 𝔽_q(t)` | `(1 − α/q)(1 − ᾱ/q) = N₀/q`, `L(A, 1) = q/N₀²`; right side `#Ш·q/N₀²` | `#Ш = 1`; `q^(−χ)` would give `q²` | none |
| 2.2, the step to `H²(Y, ℤ_ℓ(1))` | `𝔾_m` | `(C_ℤ)` trivially true, `E/P = ℤ_ℓ ≠ 0` | the step needs purity of `H¹`; the statement, for projective `Y`, holds | C01 |
| 2.2, at `p` | ranks | `rank Pic(Y) = ρ(Y) = rank H²(Y, ℤ_p(1))`, so `T_p` is torsion-free of rank `0` | `T_p = 0` | none |
| 2.3 | `ℙ²`; `E × E′`, traces `a ≠ b` | `1 = 1`; `∏(q − α_iβ_j) = q²·Res = q³(a − b)²`, left side `(a − b)²/q`; right side `#Br/q` | `#Br = (a − b)²` | none |
| 2.1 Check | `E × E`, ordinary | eigenvalues `q, q, α², q, q, ᾱ²`: multiplicity `4 = 2 + rank End(E)` | equal | none |
| 3.5 (c) | two conics over `𝔽₅` | `(±1, ±1, 1)` on both: `1 + 1 = 2`, `1 + 2 = 3`; four points, Bézout `4`; degrees `1` against `4` | ratio `1/4` | none |
| 3.5 (b), the norm | a prime divisor with stabiliser of order `ef` | `φ^*φ_*D′ = ef·Σ` conjugates `= Σ_g g^*D′` | `φ^*M = n⁻¹Σ_g g^*M̃` | none |
| 3.5 Check | `Θ ⊂ Jac(C)`, genus 3 | `h⁰(Θ) = 1`: no pencil; `3Θ` very ample, `n = 3` or `4` prime to `p` | (c) fails, (b) applies | none |
| 6.2 | unit square | `V₁ = 2`; side `Φ = √2`; diagonal `2^(√2/2) = 1.6325… ≤ 2` | holds | none |
| 7.1 | `diag(π₅, π₆)` against `I₂ ⊗ π₈` on `κ^32` | rank of the difference `3 + 2`, fraction `5/32`; `ρ(π_j ⊗ π_k) = jk/256` | holds | none |
| 8.2 | `1 + xE₂₁ + xyE₁₂`, `d = 2` | `u₀₀ = I`, `u₁₀ = E₂₁`, `u₁₁ = E₁₂`, `u₀₁ = 0`; `xy ≡ 0` modulo `x` and modulo `y` | holds | none |
| 9.1 (a) | `d = t^14`, `R < q·t^13`, `s < 2t²` | `qAR < q²A·t^13 ≤ t^14` for `t ≥ q²A`; `Cs/R < 2C·t^(−11) ≤ t^(−10)` for `t ≥ 2C`; `log dim W = O(log t)` | J6 applies | none |
| 10.3 | dimensions `0, 1, 2` mixed; `X = ∅` | components by §1.3 (a): §1.4 and SurfaceTate(p); both sides `0` for `∅` | holds | none |
| 10.4 comparison (repaired) | `ℙ¹_(𝔽_q)`; `ℙ¹_(𝔽_(q²))` over `𝔽_q` | integral, noetherian, residue fields `𝔽_(q^d)`; the second is not geometrically connected, so not a base | holds | none |
| 10.5, 10.8 | `A = Spec K` | `Ш = 0`, `L = 1`, order `0`, formula `1·1/(1·1)·q⁰·1 = 1 ≠ 0` | holds | none |
| 10.6 | `X` smooth, `a = O_X` | `I = O_X`, `f = id`, `E = ∅`, empty product `1` | holds | C03 (route wording) |
| addition §E.8 | `E₁ × E₂` | an abelian surface is in no `ℙ³`, `h⁰ = Γ²/2 ≥ 5`, genus `1 + Γ²/2 ≥ 6 > 2` | proper subvariety | none |
| addition §2.26 | constant sheaf `ℤ` on a point | `ℤ` against `ULift ℤ`; the zero map is no isomorphism | Check discriminates | none |

**Supplier citations, every section and the two units.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | EtaleCohomologyFoundations §0.9 | yes, main | yes | the Kummer first Chern class of a line bundle |
| 1.1 | EtaleCohomologyFoundations §F.3 | yes, main | yes | finiteness of torsion cohomology over a separably closed field |
| 1.1 | EtaleCohomologyFoundations §F.4.2 | yes, main | yes | adic cohomology as the limit of the finite levels |
| 1.1 | EtaleCohomologyFoundations §F.4.4 | yes, main | yes | integral finiteness |
| 1.1 | EtaleCohomologyFoundations §F.4.5 | yes, main | yes | rational realization, finite-dimensional cohomology |
| 1.1 | EtaleCohomologyFoundations §F.4.6 | yes, main | yes | the continuous `G_k` action on geometric cohomology |
| 1.1 | SchemeAndStackFoundations §3.4 | yes, main | yes | Picard groups, `picardToClassGroup` |
| 1.2 | MotivesAndAlgebraicCycles §2.4 | yes, main | yes | cycle maps from Chern classes |
| 1.2 | MotivesAndAlgebraicCycles §2.7 | yes, main | yes | `EtaleRealization k ℓ` for any `k`, `ℓ ≠ char k` |
| 1.2 | MotivesAndAlgebraicCycles §7.2 | yes, main | yes | the Tate predicates, with finite-extension restriction and norm and the integral form over a finite field |
| 1.2 | SchemeAndStackFoundations §3.4 | yes, main | yes | Picard groups, `picardToClassGroup` |
| 1.2 | SchemeAndStackFoundations §5.1 | yes, main | yes | `chow_divisorClass_comparison` |
| 1.2 | PurityForFlatCohomology §7.4 | yes, main | yes | `isRegularLocalRing_uniqueFactorizationMonoid` |
| 1.2 | EtaleCohomologyFoundations §F.3 | yes, main | yes | finiteness of torsion cohomology over a separably closed field |
| 1.2 | EtaleCohomologyFoundations §F.4.2 | yes, main | yes | adic cohomology as the limit of the finite levels |
| 1.2 | EtaleCohomologyFoundations §F.4.4 | yes, main | yes | integral finiteness |
| 1.2 | EtaleCohomologyFoundations §F.4.6 | yes, main | yes | the continuous `G_k` action on geometric cohomology |
| 1.3 | MotivesAndAlgebraicCycles §7.2 | yes, main | yes | the Tate predicates, with finite-extension restriction and norm and the integral form over a finite field |
| 1.4 | EtaleCohomologyFoundations §0.11 | yes, main | yes | the smooth trace and curve duality |
| 1.4 | MotivesAndAlgebraicCycles §2.7 | yes, main | yes | `EtaleRealization k ℓ` for any `k`, `ℓ ≠ char k` |
| 1.4 | FunctionFieldArithmetic §0.2 | yes, main | yes | `exists_divisor_degree_eq_one` over a finite constant field |
| 2.1 | MotivesAndAlgebraicCycles §2.2 | yes, main | yes | perfect Poincaré pairings of a Weil cohomology |
| 2.1 | MotivesAndAlgebraicCycles §2.7 | yes, main | yes | `EtaleRealization k ℓ` for any `k`, `ℓ ≠ char k` |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes, main | yes | `Num(X/k)` free of finite rank for `X` proper over any field |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes, main | yes | finiteness of rational τ-classes over a finite field |
| 2.1 | WeilConjectures §1.4 | yes, main | yes | the determinant expression of the zeta function |
| 2.1 | WeilConjectures §3.2 | yes, main | yes | the integral, `ℓ`-independent projective Weil factors |
| 2.2 | SchemeAndStackFoundations §2.11 | yes, main | yes | Kummer sequences, `fppf_kummer_sequence` included |
| 2.2 | SchemeAndStackFoundations §2.15 | yes, main | yes | `hochschildSerre_galois_covering`, limits |
| 2.2 | SchemeAndStackFoundations §2.22 | yes, main | yes | the cohomological Brauer group |
| 2.2 | EtaleCohomologyFoundations §F.3 | yes, main | yes | finiteness of torsion cohomology over a separably closed field |
| 2.3 | MotivesAndAlgebraicCycles §0.4 | yes, main | yes | algebraic equivalence over the ground field |
| 2.3 | SchemeAndStackFoundations §2.11 | yes, main | yes | Kummer sequences, `fppf_kummer_sequence` included |
| 2.3 | SchemeAndStackFoundations §5.10 | yes, main | yes | numerical equivalence and the Hodge index theorem on a surface |
| 2.3 | ReductiveGroupsPartII §RG2.3.7 | yes, main | yes | Lang's theorem |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes, main | yes | finiteness of rational τ-classes over a finite field |
| 2.3 | WeilConjectures §3.2 | yes, main | yes | the integral, `ℓ`-independent projective Weil factors |
| 2.4 | CrystallineCohomology §CR.4.7 | yes, main | yes | crystalline comparison, Frobenius and slopes |
| 2.4 | CrystallineCohomology §CR.4.8 | yes, main | yes | logarithmic Hodge–Witt sheaves |
| 2.4 | SchemeAndStackFoundations §2.10 | yes, main | yes | the comparison morphisms between the fppf and étale topologies |
| 2.4 | SchemeAndStackFoundations §2.11 | yes, main | yes | Kummer sequences, `fppf_kummer_sequence` included |
| 2.4 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes, main | yes | Katz–Messing: crystalline and `ℓ`-adic Weil factors agree |
| 2.4 | MotivesAndAlgebraicCycles §2.9 | yes, main | yes | the crystalline realization |
| 3.1 | LefschetzPencilsAndVanishingCycles §3.4 | yes, main | yes | existence of Lefschetz pencils |
| 3.1 | LefschetzPencilsAndVanishingCycles §3.5 | yes, main | yes | pencils over finite fields and in characteristic two |
| 3.1 | LefschetzPencilsAndVanishingCycles §5.11 | yes, main | yes | Frobenius polynomials of the fibres |
| 3.1 | DeligneWeightsAndPurity §9.12 | yes, main | yes | invariant and vanishing cohomology are orthogonal complements |
| 3.1 | EtaleCohomologyFoundations §F.7 | yes, main | yes | projective bundles, blow-ups, weak Lefschetz |
| 3.1 | CrystallineCohomology §CR.3.5 | yes, main | yes | crystalline weak Lefschetz |
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes, main | yes | Katz–Messing: crystalline and `ℓ`-adic Weil factors agree |
| 3.1 | MotivesAndAlgebraicCycles §2.9 | yes, main | yes | the crystalline realization |
| 3.2 | MotivesAndAlgebraicCycles §7.2 | yes, main | yes | the Tate predicates, with finite-extension restriction and norm and the integral form over a finite field |
| 3.2 | SchemeAndStackFoundations §0.9 | yes, main | yes | limits of schemes and spreading out |
| 3.2 | SchemeAndStackFoundations §3.5 | yes, main | yes | `lineBundleNorm`, `sectionNorm` |
| 3.2 | SchemeAndStackFoundations §4.12 | yes, main | yes | generic flatness |
| 3.2 | SchemeAndStackFoundations §4.13 | yes, main | yes | regular schemes; `bertini_smoothness`; over a perfect field the regular locus is the smooth locus |
| 3.2 | SchemeAndStackFoundations §4.16 | yes, main | yes | `IsAlteration` |
| 3.2 | SchemeAndStackFoundations §4.19 | yes, main | yes | `alteration_theorem` over a field |
| 3.2 | EtaleCohomologyFoundations §0.8 | yes, main | yes | finite traces: the finite locally free trace and its composite with pullback |
| 3.2 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes | étale topological invariance (purely inseparable maps) |
| 3.2 | EtaleCohomologyFoundations §F.6 | yes, main | yes | smooth purity, Gysin maps, cycle classes |
| 3.2 | EtaleCohomologyFoundations §G.2 | yes, main | yes | Nagata compactification |
| 3.2 | DeligneWeightsAndPurity §7.12 | yes, main | yes | weight bounds over a finite field |
| 3.2 | DeligneWeightsAndPurity §8.3 | yes, main | yes | generic mixedness of `R^i f_*` |
| 3.2 | DeligneWeightsAndPurity §9.6 | yes, main | yes | hard Lefschetz |
| 3.3 | EtaleCohomologyFoundations §0.9 | yes, main | yes | the Kummer first Chern class of a line bundle |
| 3.3 | EtaleCohomologyFoundations §F.4.2 | yes, main | yes | adic cohomology as the limit of the finite levels |
| 3.3 | EtaleCohomologyFoundations §F.4.4 | yes, main | yes | integral finiteness |
| 3.3 | EtaleCohomologyFoundations §F.4.6 | yes, main | yes | the continuous `G_k` action on geometric cohomology |
| 3.3 | SchemeAndStackFoundations §2.11 | yes, main | yes | Kummer sequences, `fppf_kummer_sequence` included |
| 3.3 | SchemeAndStackFoundations §2.15 | yes, main | yes | `hochschildSerre_galois_covering`, limits |
| 3.3 | DeligneWeightsAndPurity §7.15 | yes, main | yes | purity for proper smooth varieties over a finite field |
| 3.4 | DeligneWeightsAndPurity §9.6 | yes, main | yes | hard Lefschetz |
| 3.4 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes | étale topological invariance (purely inseparable maps) |
| 3.4 | MotivesAndAlgebraicCycles §2.7 | yes, main | yes | `EtaleRealization k ℓ` for any `k`, `ℓ ≠ char k` |
| 3.5 | MotivesAndAlgebraicCycles §2.9 | yes, main | yes | the crystalline realization |
| 3.5 | CrystallineCohomology §CR.3.2 | yes, main | yes | base change and perfectness |
| 3.5 | CrystallineCohomology §CR.3.3 | yes, main | yes | the crystalline first Chern class |
| 3.5 | CrystallineCohomology §CR.3.4 | yes, main | yes | crystalline Frobenius |
| 3.5 | EtaleCohomologyFoundations §F.7 | yes, main | yes | projective bundles, blow-ups, weak Lefschetz |
| 3.5 | SchemeAndStackFoundations §0.12 | yes, main | yes | henselization of a pair |
| 3.5 | SchemeAndStackFoundations §0.14 | yes, main | yes | henselian pairs, Elkik |
| 3.5 | SchemeAndStackFoundations §0.15 | yes, main | yes | `popescu_desingularization` |
| 3.5 | SchemeAndStackFoundations §3.5 | yes, main | yes | `lineBundleNorm`, `sectionNorm` |
| 3.5 | SchemeAndStackFoundations §4.13 | yes, main | yes | regular schemes; `bertini_smoothness`; over a perfect field the regular locus is the smooth locus |
| 3.5 | SchemeAndStackFoundations §4.19 | yes, main | yes | `alteration_theorem` over a field |
| 3.5 | SchemeAndStackFoundations §5.1 | yes, main | yes | `chow_divisorClass_comparison` |
| 3.5 | SchemeAndStackFoundations §5.7 | yes, main | yes | `K_0`, `G_0`; `chow_blowup_formula` |
| 4.1 | HeightsRationalPointsAndObstructions §1.0a | yes, main | yes | the group of points of an abelian variety |
| 4.1 | JacobianChallenge §E.3 | yes, main | yes | the dual abelian variety |
| 4.1 | JacobianChallenge §E.4 | yes, main | yes | biduality and base change of the dual |
| 4.1 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes, main | yes | the Néron mapping property |
| 4.1 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, main | yes | the global Néron model over a Dedekind base |
| 4.2 | SchemeAndStackFoundations §0.14 | yes, main | yes | henselian pairs, Elkik |
| 4.2 | SchemeAndStackFoundations §0.15 | yes, main | yes | `popescu_desingularization` |
| 4.2 | SchemeAndStackFoundations §0.31 | yes, main | yes | G-rings under henselization and completion |
| 4.2 | SchemeAndStackFoundations §2.10 | yes, main | yes | the comparison morphisms between the fppf and étale topologies |
| 4.2 | SchemeAndStackFoundations §2.15 | yes, main | yes | `hochschildSerre_galois_covering`, limits |
| 4.3 | ArithmeticGaloisRepresentations §6.3 | yes, main | yes | local Euler factors |
| 4.3 | NeronModelsAndSemistableAbelianVarieties §5.6 | yes, main | yes | the local Euler polynomial at bad places |
| 4.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, main | yes | the rational trace formula for all powers of Frobenius |
| 4.3 | EtaleCohomologyFoundations §F.4.5 | yes, main | yes | rational realization, finite-dimensional cohomology |
| 4.4 | HeightsRationalPointsAndObstructions §0.10 | yes, main | yes | polarized function fields |
| 4.4 | HeightsRationalPointsAndObstructions §0.19 | yes, main | yes | `neronTateHeight` |
| 4.4 | HeightsRationalPointsAndObstructions §0.21 | yes, main | yes | `neronTateForm` |
| 4.4 | HeightsRationalPointsAndObstructions §1.10 | yes, main | yes | Lang–Néron (`fg_points_mod_trace`) |
| 4.4 | HeightsRationalPointsAndObstructions §1.11 | yes, main | yes | the height kernel over a function field |
| 4.4 | JacobianChallenge §E.3 | yes, main | yes | the dual abelian variety |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, main | yes | the global Néron model over a Dedekind base |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes, main | yes | the invariant-differential lattice, locally free of rank `g` |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, main | yes | the component group |
| 4.5 | SchemeAndStackFoundations §2.6 | yes, main | yes | quasi-coherent cohomology: vanishing on affines, finiteness over a proper Noetherian base |
| 5.1 | AdicCoefficientsAndComparisonsPartII §0.11 | yes, main | yes | resolution of quasi-excellent surfaces |
| 5.1 | JacobianChallenge §D.8 | yes, main | yes | the Jacobian over any field |
| 5.1 | SchemeAndStackFoundations §2.1 | yes, main | yes | pullback and higher direct images on sites |
| 5.1 | SchemeAndStackFoundations §2.2 | yes, main | yes | `leray_spectral_sequence`; the Čech spectral sequence |
| 5.1 | SchemeAndStackFoundations §2.22 | yes, main | yes | the cohomological Brauer group |
| 5.1 | SchemeAndStackFoundations §4.13 | yes, main | yes | regular schemes; `bertini_smoothness`; over a perfect field the regular locus is the smooth locus |
| 5.2 | JacobianChallenge §E.3 | yes, main | yes | the dual abelian variety |
| 5.2 | JacobianChallenge Layer E (abelian varieties in Jacobians) | the unit this package adds as §E.8; Layer E ends at §E.7 on main | yes | the closed immersion into a Jacobian over an infinite field |
| 5.2 | AbelianSchemesAndArithmeticModuli §A6.3 | yes, main | yes | images of homomorphisms are abelian subvarieties |
| 5.2 | AbelianSchemesAndArithmeticModuli §A6.5 | yes, main | yes | `poincareReducibility` |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes, main | yes | the invariant-differential lattice, locally free of rank `g` |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, main | yes | the component group |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §2.3 | yes, main | yes | Chevalley decomposition over a perfect field |
| 5.3 | ReductiveGroupsPartII §RG2.3.7 | yes, main | yes | Lang's theorem |
| 5.3 | SchemeAndStackFoundations §2.6 | yes, main | yes | quasi-coherent cohomology: vanishing on affines, finiteness over a proper Noetherian base |
| 5.3 | SchemeAndStackFoundations §2.7 | yes, main | yes | localization triangle, excision, local cohomology |
| 6.1 | AsymptoticSpectra §1.2 | yes, main | yes | the duality theorem for the asymptotic spectrum |
| 6.1 | AsymptoticSpectra §3.1 | yes, main | yes | restriction is a Strassen preorder |
| 6.2 | ArithmeticTensorPrices §8.5 | yes, main | yes | geometric prices |
| 6.2 | ArithmeticTensorPrices §9.2 | yes, main | yes | sums, labels, wires |
| 6.2 | ArithmeticTensorPrices §9.3 | yes, main | yes | prices for the trivial absolute value |
| 6.3 | SpectralPointsOfPlacedTensors §1.1 | yes, open head | yes | grouping along maps of party types |
| 6.3 | SpectralPointsOfPlacedTensors §1.2 | yes, open head | yes | labels and wires |
| 6.3 | SpectralPointsOfPlacedTensors §1.3 | yes, open head | yes | placed tensors and ordinary sums |
| 6.3 | ArithmeticTensorPricesPartII §8.4 | yes, open head | yes | dual-test prices, short elements, the laws |
| 8.1 | AlgebraicModuliForArithmeticGeometry §§4.1–4.3 | yes, main | yes | gerbes, bandings, neutralizations |
| 8.3 | SchemeAndStackFoundations §1.21 | yes, main | yes | root stacks |
| 9.1 | ArithmeticTensorPrices §8.5 | yes, main | yes | geometric prices |
| 10.2 | EtaleCohomologyFoundations §0.9 | yes, main | yes | the Kummer first Chern class of a line bundle |
| 10.2 | SchemeAndStackFoundations §2.1 | yes, main | yes | pullback and higher direct images on sites |
| 10.2 | SchemeAndStackFoundations Layer 2 (universe invariance of sheaf cohomology) | the unit this package adds as §2.26; Layer 2 ends at §2.25 on main | yes | comparison of `Sheaf.H` across universes; C02 |
| 10.3 | ArithmeticTensorPrices §8.5 | yes, main | yes | geometric prices |
| 10.4 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes, main | yes | the Néron mapping property |
| 10.4 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes, main | yes | the component group |
| 10.5 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, main | yes | the global Néron model over a Dedekind base |
| 10.6 | SchemeAndStackFoundations §4.13 | yes, main | yes | regular schemes; `bertini_smoothness`; over a perfect field the regular locus is the smooth locus |
| 10.6 | StableReduction §4.1 | yes, main | yes | blowups are projective |
| 10.7 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes, main | yes | the global Néron model over a Dedekind base |
| addition §E.8 | JacobianChallenge §D.8 | yes, main | yes | the Jacobian over any field |
| addition §E.8 | JacobianChallenge §§E.1–E.4 | yes, main | yes | cube relation, projectivity, dual, biduality |
| addition §E.8 | SchemeAndStackFoundations §2.6 | yes, main | yes | Serre vanishing |
| addition §E.8 | SchemeAndStackFoundations §2.20 | yes, main | yes | Serre duality |
| addition §E.8 | SchemeAndStackFoundations §4.13 | yes, main | yes | `bertini_smoothness` |
| addition §2.26 | SchemeAndStackFoundations §2.1 | yes, main | yes | pullback of cohomology classes |
| addition §2.26 | SchemeAndStackFoundations §2.2 | yes, main | yes | the Čech spectral sequence |
| addition §2.26 | SchemeAndStackFoundations §2.5 | yes, main | yes | slice sites |

Each row was resolved this round against today's main (the section opened and the statement used found in it), and the section check below read every citation again; SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII are read at the heads of the pull requests that add them, and both are earlier in the merge order (lines 519 and 521 against 522). In §2.2 the route also uses the purity of `H¹` (C01), which no cited section is listed for.

**The two additions.** Unchanged since the first round. Each carries the next free id of its layer on today's main (Layer 2 of SchemeAndStackFoundations ends at §2.25, Layer E of JacobianChallenge at §E.7), no roadmap on main cites either id, and neither statement is made by any of the three pull requests that also add a §2.26. Each is in the generality of its supplier, has a needs line, no record line and no gap.

**Duplication and ownership.** No other owner of the Artin–Tate formula, the Kato–Trihan theorem, the adelic description for a locally free sheaf (Tau Ceti has the divisor-sheaf case only, as the repair says) or `Ш` over a function field. MotivesAndAlgebraicCycles §7.2 owns the Tate predicate and is cited.

Overlap check: read TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation, ArithmeticTensorPricesPartII, ArithmeticTensorPrices, LefschetzPencilsAndVanishingCycles, CrystallineCohomologyPartII (the lists and, for the first, its addition to SchemeAndStackFoundations); geometric prices: ArithmeticTensorPrices §8.5, cited; dual-test prices: ArithmeticTensorPricesPartII §8.4, cited; Lefschetz pencils: cited; the id §2.26 shared with three additions (C02); nothing else shared.

**Supplier order.** Dependency check:

```
depcheck: 80 roadmaps, 313 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 693f400a329f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward citation, no cycle, no gap token and no "must provide" line in the README, the Lean file or the units; no machine path, pull-request number or LaTeX delimiter.

**Completeness and organisation.** 38 sections in 10 layers, each with a needs line, each layer with Examples and Dependencies. The layers are the roadmap's own, from the divisor predicates to the joints; the source cited most runs the other way. `metadata.toml` has `topic = "math.AG"` and `core = true`.

**Downstream use.**
- Downstream use: BSD(A) for every `A` over a global function field given SurfaceTate(p) (§5.4), 7 clauses: `K`, places, completions → Conventions and Tau Ceti `TauCeti.IsFunctionField`, `TauCeti.Place`, `TauCeti.Place.Completion`; `A`, `A^∨`, `𝒜` → §4.1; `Ш(A/K)` → §4.2; `L(A, s)` and its order → §4.3; `Reg` → §4.4; `c_v`, `χ(B, Lie 𝒜)` → §4.5; SurfaceTate(p) → §1.2.
- Downstream use: divisor Tate in characteristic `p` given SurfaceTate(p) (§3.3), 4 clauses: `Pic X` → Tau Ceti `LineBundleClass`; `H²(X_(K^s), ℚ_ℓ(1))` with its Galois action → §1.1 and EtaleCohomologyFoundations §§F.4.2–F.4.6; the Kummer class → EtaleCohomologyFoundations §0.9; Tate in codimension one → MotivesAndAlgebraicCycles §7.2.
- Downstream use: the divisor headline of the statement file given a geometric price and J6–J8 for every `p` (§10.3 (c)), 5 clauses: packages → §§10.1, 10.2; geometric price → ArithmeticTensorPrices §8.5; J6, J7, J8 → §§7.3, 8.4, 8.5; dimension at most one → §1.4; the integral form → §1.2 (c) with MotivesAndAlgebraicCycles §7.2.
- In Lean: none of the three is statable at the pins, for the reasons checked under the headline theorems.

**Copyright.** Twelve passages of the README set beside their sources this round: §5.3 (b) and its route against GS20, Proposition 3.2 and proof (the same idea, other words, and the colimit and the flat excision that the source passes over); §2.2 against MIL86, Lemma 9.1; §2.3 against MIL88, 6.4–6.7; §3.5 against MOR19, 1.4 and 1.5; §5.1 against TAT66, 3.1, GEI21, 1.1, and OAI26TCD, p. 63; §§5.2 and the unit §E.8 against OAI26TCD, Proposition 13.2; §§7.1 and 8.2 against OAI26TCD, Definitions 2.1–2.3 and 3.5–3.6; §§10.3 and 10.5 against the two statement files. What is shared is hypotheses of the statements being stated; no proof text, table or list of examples is taken over. `Suggested.lean` has no declaration.

Source independence: 12 passages compared with 8 sources this round (41 with 11 in the first), none shared beyond statements of hypotheses; largest share OAI26TCD, 25 of the 113 citations by source key in the layers; contents compared with OAI26TCD (Parts I–III): independent, the README's layers run in the reverse of the source's order.

Research link: Layers 1–5 state, given the surface case, the reductions of de Jong–Morrow (2019), Ambrosi (2018) and Kahn (2023), Milne's theorems on zeta values (1975, 1986, 1988) and the Kato–Trihan theorem (2003) in the Geisser–Suzuki normalization (2020); Layers 6–10 state the top of the OpenAI manuscript (2026). Rests on the README's sources, read.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps carried by the OpenAI mathematics collection) meets the published-mathematics test for §9.1 and Layer 10, carried only by OAI26TCD and its statement files (unrefereed). Field: arithmetic geometry. Layers 1–5 rest on refereed sources read here: J. Eur. Math. Soc. 21 (2019), Essent. Number Theory 2 (2023), Amer. J. Math. 108 (1986), J. Number Theory 208 (2020). No cited author is the pull request's author.

Filed text: 14 sections compared; departures: none. Board issue 40539: §§1–3 are §§10.1, 10.2, 10.4; §4 is §§6.1–6.3; §5 is §10.6; §§6–8 are §§7.1–7.3 and 8.1–8.5, named inputs with the filed hypotheses and constants (`t^(−10)`, `s ≍ t²`, `P ≍ t^12·d³`, `h = q + 1`, `d ≥ qAR`, workspace `O(R^(2(q+1)))`); §9 is §9.1 with the lemma (★) as the unit for SchemeAndStackFoundations; §10 is §1.2; §11 is §10.3; §§12, 13 are §§10.7 and 10.8; §14 is Layers 2, 3 and 5. The repair changed no filed statement or status: §10.4's definitions stand as filed, and the two changed routes belong to the part beyond the filed text.

**Beyond the filed text.** The classical proofs behind the filed §14 (Layers 2, 3, 5 with routes and Checks), Layer 4, the comparison at the end of §10.4, §10.5, §10.7 (c), the two units, the Downstream consumers, and since the repair the adelic description of §5.3 (b) for every locally free sheaf. Reviewed with the rest.

## Not verifiable

- KT03 (Kato–Trihan): recorded as uncertified, not read; §5.3 (a) rests on its statement as GS20, Conjecture 2.2, and OAI26TCD, §1.1, report it.
- GAB83 (Gabber): recorded as waived, not read; its use is as MIL86 reports it in the proof of Proposition 6.3.
- The files of OAI26lib behind §§6.3, 10.6 and 10.7 are outside this round's sample and were not opened again; the first round read the Resolution files.
- The proofs of J6–J8, of `(P_L)` and of (R) are outside the roadmap and were not examined.

Automatic checks set aside as false positives: the lead that JacobianChallenge has no §E.8 (it is this package's unit), and the three `Comparator.*` names found nowhere in the pinned libraries (they are names of the statement files, cited as locators).

## Source issues

- **Gap** in MOR19 at Corollary 1.5, proof, pp. 8–9: the source places a smooth ample divisor in a pencil inside its own linear system and uses one exceptional divisor; it should assume or produce a pencil and allow one exceptional divisor for each component of the base locus; affects the proof.

## For the human reviewers

- Scope: the headline of §9.1 and all of Layer 10 are carried only by an unrefereed, machine-written manuscript and its Lean files (OAI26TCD, OAI26CC, OAI26lib); the `Scope:` line applies the maintainers' decision 1 to them.
- Licence: OAI26TCD, OAI26CC and OAI26lib are recorded as `author-page` under the repository's Apache-2.0 licence, whose copyright placeholder is not filled in (filed text, board issue 40539, licence field).
- Not tested: KT03 and GAB83 were not read (uncertified and waived); two results of Layers 2 and 5 rest on them through other sources' reports.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f3e4003fcfb88857291367766273fd352bca7dc9", "job": "REV-PKG-DivisorClassesOnSurfacesOverFiniteFields~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
