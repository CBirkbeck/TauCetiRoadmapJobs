# Review of KTheoryFiniteLocalFields (pull request #5313 at cf484cd)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 37 changed lines since `8671a3a`. I checked the two added sections (§1.11 and §6.15), the two added downstream-consumer lines, every supplier citation of the new sections, the ids they take, the merge-base record, the dependency check, the elaboration of the unchanged `Suggested.lean`, and the pull request's text. Both new sections are correct, and their Checks recompute as stated. One finding: §1.11 states its Bockstein identity only modulo 2, the one modulus its consumer uses, although the same proof gives it at every prime invertible in the ring. There are two small corrections, none blocking: the p-power case of §6.15 for algebraically closed fields, and a description that still announces a DerivedModuleAlgebra unit and counts the head does not have. The human reviewers have nothing new to decide.

## Previous findings

The previous review of this folder (at `0bca594`, the pull request that added the roadmap) accepted it with no open finding; nothing is carried over.

## R01 (P2) — §1.11 is stated only modulo 2, the modulus of its one consumer, although its cochain proof gives the identity at every prime invertible in A

Stated only at 2, the section leaves a gap. §1.11 is a property of the étale classes of §1.8, which this roadmap builds for every modulus invertible in the ring. SchemeKTheoryOperations §7.3a (T4, third bullet) states the matching Bockstein compatibility on K-groups for every sequence 0→ℤ/q→ℤ/qr→ℤ/r→0. A later consumer at an odd prime would therefore have to state the group-homology form a second time. The description gives the consumer as the reason: "§1.11 is stated modulo 2; every use in SymplecticReidemeisterTorsionModSquares is modulo 2". That makes this a supplier section shaped by one consumer.

The proof in §1.11 (line 354) uses three facts:

- multiplication by 2 on μ₄^⊗i is reduction followed by inclusion;
- ∂z̃ = 2w̃;
- the reduction is a morphism of theories in the sense of T7.

All three hold with ℓ and μ_(ℓ²)^⊗i, for any prime ℓ invertible in A:

- μ_(ℓ²)^⊗i is étale-locally free of rank one over ℤ/ℓ², so 0→μ_ℓ^⊗i→μ_(ℓ²)^⊗i→μ_ℓ^⊗i→0 is exact.
- Reduction ζ↦ζ^ℓ carries the Kummer boundary for ℓ²-th powers to the boundary for ℓ-th powers, through x↦x^ℓ on 𝔾_m.

The sign is no obstacle. The class has even total degree 2i, so with the usual differential D(f) = d∘f − (−1)^|f| f∘∂ on the Hom complex the cocycle condition reads d(x̃_k(c)) = x̃_(k−1)(∂c). The snake-lemma connecting map then gives β_et(z∖c) = (β_G z)∖c with sign +.

At ℓ = 3 the identity is not vacuous. Take A = 𝔽₇, G = ℤ/3, and χ a faithful character into μ₃(𝔽₇). μ₉ is twisted over 𝔽₇, and 2 is not a cube there. So for the generator z of H₂(G;𝔽₃), the left side β_et(z∖c₁(χ)) is the nonzero Kummer class of a primitive cube root of unity. The right side is nonzero as well: it is the H¹(G)⊗H¹(𝔽₇,μ₃) component of c₁(χ), nonzero because Frobenius acts on μ₉ by 7 ≢ 1 mod 9, evaluated on β_G z ≠ 0.

The smallest change is to state §1.11 for a prime ℓ invertible in A, with:

- m ∈ {ℓ, ℓ²};
- β_G the Bockstein of 0→ℤ/ℓ→ℤ/ℓ²→ℤ/ℓ→0;
- β_et the connecting map of 0→μ_ℓ^⊗i→μ_(ℓ²)^⊗i→μ_ℓ^⊗i→0;
- one clause fixing the sign convention of the Hom complex.

Keep ℓ = 2, the sentence on ℝ and both Checks as the case SymplecticReidemeisterTorsionModSquares §8.2 uses.

## C01 — §6.15 omits the p-power case for algebraically closed fields, which the README's own sources give, and its second Check fails only because E is imperfect

§6.15 says that every extension of algebraically closed fields is included, and its Check at line 1585 says "Invertibility of n cannot be dropped". Read together, they suggest that p-power coefficients fail for algebraically closed fields of characteristic p as well. They do not:

- K-book Theorem VI.1.3 (p.464, a locator this README already gives in §1.6) states rigidity for an inclusion of algebraically closed fields at every modulus.
- For any perfect field F of characteristic p, §1.5 makes multiplication by p bijective on Kₙ(F) for n ≥ 1. Hence Kₙ(F;ℤ/p^ν) = 0 for n ≥ 1 and K₀(F;ℤ/p^ν) = ℤ/p^ν, so restriction is an equivalence for every extension of perfect fields.

The Check's example works only because the separable closure of 𝔽̄_p(t) is imperfect: t has no p-th root there. One sentence would fix it, in the statement or in that Check: "For an extension of perfect fields of characteristic p, in particular of algebraically closed fields, restriction is also an equivalence with ℤ/p^ν coefficients, by §1.5; the example below fails because E is imperfect."

## C02 — The description still announces a DerivedModuleAlgebra unit and counts that the head does not have

The description says "8 new units in 6 supplier roadmaps", "5 gap declarations become ordinary citations" and "README files only (9)". It also gives a table row, a paragraph under *Notes for review* and a shared-folder line to DerivedModuleAlgebra §0.26. At `cf484cd` the pull request:

- changes 8 READMEs and none of DerivedModuleAlgebra;
- adds 7 units in 5 suppliers;
- turns 4 gap tokens into citations: CohomologyOfGroups keeps `gap:homological-low-degree`, which §0.26 was to close.

Text that would be right: "7 new units in 5 supplier roadmaps … 4 gap declarations become ordinary citations … README files only (8)". The DerivedModuleAlgebra row, its paragraph and its shared-folder line would be removed, and CohomologyOfGroups' `homological-low-degree` would be listed among the declarations left open.

## Verified sound

| Statement | Instances | Left side (computed) | Right side (computed) | Result; change |
|---|---|---|---|---|
| §1.11 identity, twisted weight | A=ℝ, G=ℤ/2, ρ=sign, i=1; c₁⁽²⁾(ρ)=x²+xt (twisted Bockstein of x); k=2 and k=1 | k=2: β_et(−1)=t; k=1: β_et(t)=0, since H¹(ℝ,μ₄)→H¹(ℝ,μ₂) is onto | k=2: coefficient of x is t; k=1: β_G z∈H₀(G;𝔽₂) is 0 | Agree; none |
| §1.11 identity, top degree | k=2i+1, any G | z∖c∈H⁻¹=0, so 0 | 2x̃₂ᵢ(w̃)=d(x̃₂ᵢ₊₁(z̃))=0, inclusion injective, so 0 | Agree; none |
| §1.11 at ℓ=3 (R01) | A=𝔽₇, G=ℤ/3, χ faithful into μ₃(𝔽₇); μ₉ twisted (Frobenius acts by 7) | β_et(z∖c₁(χ)) = Kummer class of ζ₃ ≠ 0; 2 is not a cube in 𝔽₇ | twist component of c₁(χ) on H₁(G)⊗H¹(𝔽₇) is nonzero; β_G z≠0 | Both nonzero, equal up to sign convention; R01 |
| §1.11 slant well-defined | change x by Dy, z by ∂w | x_k(z) changes by d(y_k(z)) | x_k(∂w)=d(x_(k+1)(w)) | Both coboundaries; none |
| §1.11 Check 1 | ℝ, i=2 and i=1 | i=2: β(t)=Sq¹t=t², H¹→H² bijective | i=1: β(−1)=[conj(i)/i]=−1≠0; constant sequence: H⁰(ℤ/4)→H⁰(ℤ/2) onto, so 0 | True; none |
| §1.11 Check 2 | ℝ, G=ℤ/2, c=x⊗t, z∈H₂(G;𝔽₂) | z∖(xt)=0, so β_et side 0 | (β_G z)∖(xt)=t≠0; Sq¹(xt)=x²t+xt²≠0 | True; none |
| §6.15 statement | 𝔽̄₅⊂sep. closure of 𝔽̄₅(t), n=3; ℚ̄⊂ℂ, n=4; n=1 | K₁(F;ℤ/3)=0, K₂(F;ℤ/3)=μ₃; n=1: zero spectra | K₁(E;ℤ/3)=0 (Eˣ 3-divisible), K₂(E;ℤ/3)=μ₃; μ₄ on both sides for ℚ̄⊂ℂ | Agree; none |
| §6.15 transfer step | F separably closed imperfect, char 5, F′=F(a^(1/5)), ℓ=3 | tr∘res on K₀: 1↦[F′:F]=5 | 5 invertible on 3-primary Kₙ(F;ℤ/3^ν), so 5x=0 gives x=0 | Sound; none |
| §6.15 Check 1 | ℝ⊂ℂ, n=2 | K₁(ℝ;ℤ/2)⊇ℝˣ/ℝˣ²={±1} | K₁(ℂ;ℤ/2)=ℂˣ/ℂˣ²⊕K₀(ℂ)[2]=0 | True; none |
| §6.15 Check 2 (C01) | 𝔽̄_p⊂E imperfect, n=p; 𝔽̄_p⊂Ω algebraically closed | K₁(𝔽̄_p;ℤ/p)=0; K₁(Ω;ℤ/p)=Ωˣ/p=0 | K₁(E;ℤ/p)∋[t]≠0; for Ω all positive groups vanish (§1.5) | Check true; C01 |
| §6.15 Check 3 | ℚ̄⊂ℂ | ℚ̄ˣ countable; K₁(ℚ̄;ℤ/n)=0, K₂=μ_n | ℂˣ uncountable; K₁(ℂ;ℤ/n)=0, K₂=μ_n | True; none |
| Consumer line 1708 | SymplecticReidemeisterTorsionModSquares §8.2 at head: ℝ, i=2, k=3 | β_et: H¹(ℝ,𝔽₂)→H²: t↦t² | §1.11 with μ₂^⊗2, μ₄^⊗2 constant gives §8.2's identity | True; none |
| Consumer line 1710 | MotivesAndAlgebraicCyclesPartII §7.6 (main): C⊂C′ algebraically closed, n prime to residue characteristic | n invertible in C (char C is 0 or p) | §6.15's hypotheses hold; the consumer cites `gap:suslin-rigidity` with this statement | True in substance; none |
| Headline: Moore (unchanged) | E=ℚ₂ | h{−1,−1}=(−1,−1)₂=−1 | tame boundary of {−1,−1} in 𝔽₂ˣ trivial | Consistent with README; none |
| Headline: Izhboldin (unchanged) | F=𝔽₂(t), degree one | x²=1 gives (x−1)²=0, so x=1 | K₁ᴹ(F)=Fˣ has no 2-torsion | Consistent; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.11 | KTheoryFiniteLocalFields §1.8 | yes (line 263) | yes: equivariant cᵢ(ρ) as pullback of T2's class, m invertible | m=4 needs only 2 invertible |
| §1.11 | SchemeKTheoryOperations §7.3a T2 | yes (head = main) | yes: classes in H^{2i}(GL_N(A);RΓ(Spec A,Γ(i))) | group hypercohomology, trivial G-action |
| §1.11 | SchemeKTheoryOperations §7.3a T7 | yes (head = main) | yes: morphisms of theories carry universal classes to universal classes | ζ↦ζ² checked on products, units, Kummer c₁ |
| §1.11 | Mathlib `groupHomology.inhomogeneousChains` | yes, `Mathlib/RepresentationTheory/Homological/GroupHomology/Basic.lean` | yes: ⊕_{Gⁿ}A complex computing Hₙ(G,A) | trivial ℤ gives free C_•(G) |
| §6.15 | KTheoryFiniteLocalFields §1.1 | yes | yes: coprime decomposition, filtered colimits, transfer, negative groups zero | — |
| §6.15 | KTheoryFiniteLocalFields §1.6 | yes | yes: completed spectrum as holim; Kₙ(𝔽̄_p;ℤ/p)=0 | — |
| §6.15 | KTheoryFiniteLocalFields §6.5a | yes | yes: isomorphism for n≥cd_ℓ−1; separably closed coefficient identification built there | obtained from §3.0a's tower; no circularity |
| §6.15 | GeneralAlgebraicKTheory §7.7 | yes (main) | yes: transfer for finite projective algebras; degree-zero 1↦d, inseparable included | — |

- Record: merge base to head is 37 insertions and 0 deletions; no layer, item or heading is removed or retitled. The ids skip 1.10 and 6.14 because the README writes them as Levine's theorem numbers (lines 491, 1806); the existing numbering is untouched.
- Duplication by object: there is no other statement of separably closed rigidity on main or in the 30 open checkouts. ArithmeticKTheory §5.2 consumes rigidity, SchemeKTheoryOperations §3.6 gives injectivity only, and K3BlochGroups goes through §6.5a. The only analogue of §1.11 is the K-level T4 of SchemeKTheoryOperations §7.3a.
- Overlap check: read SchemeKTheoryOperations, ArithmeticKTheory, RefinedTraceMethods (the results-and-headings list is empty), plus MotivesAndAlgebraicCyclesPartII and K3BlochGroups for the new objects. Owners:
  - Chern classes and their K-level Bockstein compatibility: SchemeKTheoryOperations §7.3a.
  - Étale slant identity: here (§1.11).
  - Separably closed rigidity: here (§6.15).
  - Suslin's characteristic-zero torsion comparison: ArithmeticKTheory §5.2, a consumer.
  - RefinedTraceMethods: nothing shared.
  - No conflicting open pull request (nine change this roadmap; all merge cleanly).
- Sources: the new sections cite none. I compared their wording with K-book Theorem VI.1.3, Remark VI.1.3.2 and the V.6.7.4 route (K-book lines 28097–28159), and with AV §1.3.3 (1.10) (arXiv 2303.13436v1 lines 230–245).
- Automatic checks: the worker's run passed every check. My own gate run passed everything except one flag, which is set aside below. Dependency output: `depcheck: 28 roadmaps, 138 edges, 0 problem(s)`. `lake env lean` on `Suggested.lean`: exactly 5 `sorry` warnings. The file is unchanged since the merge base (8 declarations, no binder lost).
- Pull request text: the title and prose were checked against the folder's change and the head, giving C02. The statements about this folder are true: the ids, the reasons tokens are kept, the hypotheses of §§1.11 and 6.15, and the pinned name `groupHomology.inhomogeneousChains`.
- Source independence: changed passages only. 2 added sections and 2 list lines were compared with 2 texts (K-book, AV), with no shared wording. Largest share: still the K-book, with 81 mentions at this head (the earlier audit counted 79 of about 320 locators); the change adds no locator. No layer is added, removed or reordered, so the earlier contents comparison stands.
- Research link: §6.15 is Suslin's rigidity theorem (Suslin 1983; K-book VI.1.3), which MotivesAndAlgebraicCyclesPartII §7.6 uses for Scholze's motivic K-theory of algebraically closed nonarchimedean fields. §1.11 is the Bockstein compatibility of étale Chern classes that Abdurrahman–Venkatesh (2023, §1.3.3, (1.10)) use for positivity of central L-values. This rests on the README and the texts read.

## Not verifiable

- None in the changed passages. The other fourteen seeded targets (§§2.2–7.6) lie in untouched text the change does not affect, so they were not re-checked here.

Automatic checks set aside as false positives: the check for changes outside the roadmap folder, when run by hand, flags the edited citations in CohomologyOfGroups, RefinedTraceMethodsPartII and SymplecticReidemeisterTorsionModSquares as "not a supplier addition". Those folders are this pull request's own consumer edits, each with its own review.

## Source issues

- none

## For the human reviewers

- Licence (untouched by this change): `TauCetiRoadmap/KTheoryFiniteLocalFields/README.md` lines 1806 and 1808 still link web.archive.org copies, and lines 1817–1818 ResearchGate uploads, as the previous review noted; whether these copies are author-authorised was not checked.
