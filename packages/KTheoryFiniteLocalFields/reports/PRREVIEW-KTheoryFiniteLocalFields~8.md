# Review of KTheoryFiniteLocalFields (pull request #5313 at 75279ac)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `8671a3a`. I checked the two added sections (§1.11 and §6.15) with their Checks recomputed, the two added downstream-consumer lines, every supplier citation of the new sections, the ids they take, the merge-base record, the dependency check, the elaboration of the unchanged `Suggested.lean`, and the pull request's text. The previous review's finding and both of its small corrections are repaired, and no finding, small correction or format note remains. The human reviewers have nothing new to decide; one licence question on untouched reference links is carried over.

## Previous findings

- R01 (§1.11 stated only modulo 2): repaired. §1.11 now reads "Let A be a commutative ring, ℓ a prime invertible in A", with m ∈ {ℓ,ℓ²}, β_G the Bockstein of 0→ℤ/ℓ→ℤ/ℓ²→ℤ/ℓ→0, β_et the connecting map of 0→μ_ℓ^⊗i→μ_(ℓ²)^⊗i→μ_ℓ^⊗i→0, and the Hom-complex differential fixed as d∘f − (−1)^n f∘∂. The case ℓ = 2 over ℝ and both earlier Checks are kept, and a third Check at ℓ = 3 over 𝔽₇ pins the sign.
- C01 (§6.15, the p-power case): repaired. The statement now adds "for an extension F ⊂ E of perfect fields of characteristic p > 0 restriction is an equivalence with ℤ/p^ν coefficients", and the second Check says the failure needs E imperfect and gives the algebraic closure of 𝔽̄_p(t) as the contrast.
- C02 (description counts): repaired. The description says "7 new units in 5 supplier roadmaps", "5 gap declarations become ordinary citations" and "README files only (8)"; the head changes 8 READMEs, adds 7 units in 5 suppliers (DerivedModuleAlgebra §0.26 among them), and removes exactly 5 gap tokens.

## Verified sound

| Statement | Instances | Left side (computed) | Right side (computed) | Result; change |
|---|---|---|---|---|
| §1.11 identity, sign, general ℓ | total degree 2i, D f = d∘f − (−1)^n f∘∂ | component of Dx̃ on C_k: d∘x̃_k − x̃_(k−1)∘∂ = 0, so d(x̃_k(z̃)) = ℓx̃_(k−1)(w̃) | ℓ· = inclusion∘reduction on μ_(ℓ²)^⊗i, so connecting map gives [x_(k−1)(w)] | Sign +; none |
| §1.11 map of Kummer sequences | ζ↦ζ^ℓ, x↦x^ℓ, identity | (x^ℓ)^ℓ = x^(ℓ²) | identity after ℓ²-th power: x^(ℓ²) | Squares commute; none |
| §1.11 coefficient sequence, i ≥ 2 | ζ^⊗i generator of μ_(ℓ²)^⊗i | kernel of (ζ↦ζ^ℓ)^⊗i is ℓ·μ_(ℓ²)^⊗i, order ℓ | quotient cyclic of order ℓ = μ_ℓ^⊗i | Exact; none |
| §1.11 Check 3, chain | G=ℤ/3, [g\|1]+[g\|g]+[g\|g²] | ∂ = ([1]−[g]+[g])+([g]−[g²]+[g])+([g²]−[1]+[g]) | 3[g] | True; none |
| §1.11 Check 3, values | A=𝔽₇, η³=ω, Frob η = η⁷ | u = ω^(0+0+1) = ω; β_et(u): Frob ↦ v⁷/v = v⁶ = u² = ω² | C₁ component at [g]: Frob ↦ η⁶ = ω² | Equal, nonzero; none |
| §1.11 Check 3, other convention | D′f = d∘f + (−1)^n f∘∂, n=1 | C₂ component ω^(−c): u′ = ω⁻¹, left Frob ↦ ω⁻² = ω | C₁ component unchanged: Frob ↦ ω² | ω ≠ ω², sign − as stated; none |
| §1.11 Checks 1–2 (ℓ=2, ℝ) | i=2: β(t)=t²; i=1: conj(s)/s=−1; G=ℤ/2, c=x⊗t | z∖(x⊗t)=0, β_et side 0 | (β_G z)∖(x⊗t)=t≠0; Sq¹(xt)=x²t+xt² | True as before; none |
| §1.11 top degree | k=2i+1 | z∖c ∈ H⁻¹ = 0 | ℓx̃₂ᵢ(w̃)=d(x̃₂ᵢ₊₁(z̃))=0 in degree 0 | Agree; none |
| §6.15 perfect case | F perfect, char p; n=0,1,≥2 | K₀(F;ℤ/p^ν)=ℤ/p^ν; K₁: K₁/p^ν=0 and ℤ[p^ν]=0 | n≥2: Kₙ/p^ν=0, Kₙ₋₁[p^ν]=0 | π₀ iso by rank, rest zero; none |
| §6.15 all n, algebraically closed | char p, n=p^ν·m, p∤m; char 0 | ℤ/p^ν factor: perfect case | ℤ/m factor: invertible case | Equivalence for every n; none |
| §6.15 transfer step | F separably closed, char 5, F′=F(a^(1/5)), ℓ=3 | tr∘res = [F′:F] = 5 on K(F;ℤ/3^ν) | 5 invertible on 3-primary groups | qx=0 ⇒ x=0; none |
| §6.15 Check 2 | 𝔽̄_p ⊂ E sep. closure of 𝔽̄_p(t); Ω alg. closure | K₁(𝔽̄_p;ℤ/p)=0; K₁(E;ℤ/p)∋[t]≠0 | K₁(Ω;ℤ/p)=Ωˣ/(Ωˣ)^p=0 | True; none |
| §6.15 Checks 1, 3 | ℝ⊂ℂ, n=2; ℚ̄⊂ℂ | ℝˣ/(ℝˣ)²=ℤ/2; ℚ̄ˣ countable | K₁(ℂ;ℤ/2)=0; ℂˣ uncountable, K₂(−;ℤ/n)=μ_n both | True; none |
| Consumer line 1709 | SymplecticReidemeisterTorsionModSquares §8.2 at head | Needs line: "KTheoryFiniteLocalFields §§1.8, 1.11"; use at ℝ, i=2, k=3 | §1.11 at ℓ=2: β_et(c₃₁(z))=c₂₂(β_G z) | True; none |
| Consumer line 1711 | MotivesAndAlgebraicCyclesPartII §7.6 on main | asks: F⊂E algebraically closed, n invertible in F, K(F;ℤ/n)→K(E;ℤ/n) equivalence | §6.15 first sentence, separably closed case | True; none |
| Headline: Moore (unchanged) | E=ℚ₂ | (−1,−1)₂ = −1 | tame boundary of {−1,−1} in 𝔽₂ˣ trivial | Consistent; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.11 | KTheoryFiniteLocalFields §1.8 | yes | yes: equivariant cᵢ(ρ) as pullback of T2's class, every m invertible in A | covers m=ℓ and m=ℓ² |
| §1.11 | SchemeKTheoryOperations §7.3a T2 | yes (head; §7.3a unchanged by this pull request) | yes: classes in H²ⁱ(GL_N(A);RΓ(Spec A,Γ(i))) | group hypercohomology |
| §1.11 | SchemeKTheoryOperations §7.3a T7 | yes | yes: a morphism compatible with products, units and first Chern classes carries universal classes to universal classes | unit: ℤ/ℓ²→ℤ/ℓ in weight 0 |
| §1.11 | Mathlib `groupHomology.inhomogeneousChains` | yes, `Mathlib/RepresentationTheory/Homological/GroupHomology/Basic.lean` | yes: the complex of inhomogeneous chains | trivial ℤ gives free C_•(G) |
| §6.15 | KTheoryFiniteLocalFields §1.1 | yes | yes: coefficient sequence, Chinese-remainder equivalence, filtered colimits, transfer, negative groups zero | — |
| §6.15 | KTheoryFiniteLocalFields §1.5 | yes | yes: multiplication by p bijective on Kₙ(A), n≥1, for every perfect 𝔽_p-algebra; not for K₀ | perfect case uses n≥1 only |
| §6.15 | KTheoryFiniteLocalFields §1.6 | yes | yes: completed spectrum as homotopy limit; p-power groups of 𝔽̄_p vanish | — |
| §6.15 | KTheoryFiniteLocalFields §6.5a | yes | yes: isomorphism in degrees n ≥ cd_ℓ−1; separably closed coefficient identification | d=0 gives all n≥0 |
| §6.15 | GeneralAlgebraicKTheory §7.7 | yes (main, "Transfer maps and the projection formula") | yes: transfer for finite extensions | inseparable included |

- Record: merge base to head is 38 insertions and 0 deletions in `README.md`; no layer, item or heading is removed or retitled; `Suggested.lean` is unchanged. §1.11 follows §1.9 and §6.15 follows §6.13 at the ends of their layers; 1.10 and 6.14 are skipped because the README already writes them as theorem numbers of a source.
- Duplication by object: no other statement of rigidity for separably closed or perfect fields, or of the slant-product Bockstein identity, on main or in the open checkouts. K3BlochGroups' rigidity is for K₃^ind under purely transcendental extension; SchemeKTheoryOperations §7.3a T4 has only the K-level Bockstein compatibility.
- Overlap check: read SchemeKTheoryOperations, ArithmeticKTheory, RefinedTraceMethods; Chern classes and their K-level Bockstein compatibility are owned by SchemeKTheoryOperations §7.3a and cited; the slant identity (§1.11) and separably closed rigidity (§6.15) are owned here; nothing shared with ArithmeticKTheory or RefinedTraceMethods. Nine open pull requests change this roadmap; all merge cleanly with this head.
- Library declarations opened: 1 (`groupHomology.inhomogeneousChains`). Cross-roadmap citations resolved: 4 (table above) and 2 consumer lines.
- Automatic checks: all passed in the worker's run. Dependency output: `depcheck: 28 roadmaps, 138 edges, 0 problem(s)`. `lake env lean` on `Suggested.lean`: 5 `sorry` warnings and nothing else; 8 declarations, no binder lost.
- Pull request text: title and prose checked against the folder's change and the head; the counts, the table row for this roadmap and the note on the hypotheses of §§1.11 and 6.15 agree with the head.
- Source independence: changed passages only; the 2 added sections and 2 list lines cite no source and add no locator; compared at the previous head with 2 texts (K-book, Abdurrahman–Venkatesh), none shared, and the repairs since are computations of this roadmap's own; largest share K-book, 76 lines of the README cite it; no layer added, removed or reordered, so the contents were not compared again.
- Research link: §6.15 is Suslin's rigidity theorem (Suslin 1983; K-book Theorem VI.1.3), used by MotivesAndAlgebraicCyclesPartII §7.6. §1.11 is the Bockstein compatibility of étale Chern classes that Abdurrahman–Venkatesh (2023, §1.3.3, (1.10)) use, as SymplecticReidemeisterTorsionModSquares §8.2 cites it. Rests on the READMEs and the texts read at the previous head.

## Not verifiable

- None in the changed passages. The fifteen seeded targets (§§2.2–7.2) lie in untouched text that the change neither cites nor alters, so they were not re-read against their sources in this review of the change.

Automatic checks set aside as false positives: the check for changes outside the roadmap folder, when run by hand on this folder alone, reports the edited citations in CohomologyOfGroups, RefinedTraceMethodsPartII, SpectralSequencesAndConvergencePartII and SymplecticReidemeisterTorsionModSquares as changes that are not supplier additions; those folders are this pull request's own, each with a review of its own.

## Source issues

- none

## For the human reviewers

- Licence (untouched by this change): `TauCetiRoadmap/KTheoryFiniteLocalFields/README.md` lines 1807 and 1809 link web.archive.org copies and lines 1818–1819 ResearchGate uploads; whether these copies are author-authorised was not checked.
