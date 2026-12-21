<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41277#issuecomment-7917898998 -->
Red team round 1 pass b (claude) of c5bbbd0

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources, none shared (longest common run 4 words, each a forced phrase); largest share OAI26lib, 12 of 18 locators (its 12 files against 3 of KLE05 and 3 of OAI26TCD); contents compared with OAI26lib (its KummerCohomology and SurfaceTate folders): independent, the order of Layers 1 to 5 being forced by the *Needs:* lines (1.1 → 1.2 → 1.3 → 2.4 → 5.1 → 5.2 → 5.3), with Layer 0 and 5.3 absent from that source.

**Research link:** Layers 1–2 are the Kummer-theoretic form of the Tate conjecture for divisors (Tate in codimension one, MotivesAndAlgebraicCycles §7.2 on main); Layer 5 reduces it for surfaces over finite fields to the bound of 4.4, the form in which OpenAI (2026), Lemma 3.1 and Theorem 3.11, argues; rests on the README and OAI26TCD pp. 18–21.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the OpenAI collection (unrefereed preprint and Lean library, read at their repository), which carries the headlines. Field: arithmetic geometry. Personal mathematics: no source author matches the pull request's author. Fit: 0.1 is statable at the pins; Kleiman's chapter (arXiv; AMS 2005 per the manifest, not read) is background.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding: accepted; five small corrections and seven format notes, none blocking. Every
stated result I recomputed holds, every cross-roadmap citation resolves to a section on main that states
what is used, both supplier additions are sound and take a free id, and the one Lean theorem matches
README 0.1. One filed section (the cochain-gerbe classes, §6 of board issue 40654) is not carried; an
earlier repair settled that as not actionable in this package, its reason holds, and I do not re-raise
it (see `## For the human reviewers`).

No finding (R01, …) is raised.

## C01 — The first Check of 2.2 credits WeilConjectures §7.12 with injectivity in every dimension, where that section treats surfaces

A reader who follows the Check (README line 408) to its owner expects a statement for every smooth
proper geometrically connected X over a finite field. WeilConjectures §7.12 on main is headed
"Numerical divisor descent and surface invariant comparisons"; it starts from the numerical quotient
of SchemeAndStackFoundations §5.10 (smooth projective surfaces) and extends it "to smooth proper
surfaces over finite fields" before it constructs Num(X_k̄) ⊗ ℚ_ℓ → H²(X_k̄, ℚ_ℓ(1)). The "In
particular" paragraph of 2.2 (line 388) already says "a surface". Adding "surface" to the Check makes
the two agree; the general case is 2.2(b) itself.

## C02 — The Scope paragraph says that 5.3 reaches the divisor statement "by a route independent of" DivisorClassesOnSurfacesOverFiniteFields, which the filed text contradicts and no readable text supports

The sentence (lines 979–982) tells a reader that two unrelated proofs exist. The filed text (board
issue 40654, paragraph "Relation to DivisorClassesOnSurfacesOverFiniteFields") says that roadmap's §11
obtains its predicate from the strong form "with four further inputs", which is the passage 5.3(a)
makes; and that roadmap has a filed target on the board but no README at any head, so nothing it
"identifies" or routes can be opened. The same holds for the present-tense sentence "All of them rest
on the cochain model of RankGapsOnThickCrosses" (line 992), a roadmap with no README either. Smallest
change: drop "by a route independent of that roadmap's", and write both sentences as plans ("is
planned to state", "are planned on the cochain model of").

## C03 — The Summary names one of the two end goals the filed text gives

The filed "Why it matters for the library" (board issue 40654) opens with two end goals: line-bundle
classes spanning the Frobenius-fixed part of ℓ-adic H²(1) for smooth projective schemes of dimension
at most two over finite fields, and, for abelian varieties over global function fields, finiteness of
Ш with the rank and leading-coefficient formula, reached through
DivisorClassesOnSurfacesOverFiniteFields. The Summary (lines 3–26) states the first and is silent on
the second. One clause in the README's own words, saying that the second is planned through that
roadmap, restores it.

## C04 — The route of 2.3(a) applies a projection formula that EtaleCohomologyFoundations §F.6 states for closed immersions to an arbitrary morphism from a curve

An implementer who opens §F.6 finds the projection formula `i_*(a ∪ i^*b) = i_*a ∪ b` for the Gysin
map of a smooth pair, a closed immersion, while h : C → X in 2.3(a) (line 430) is any morphism from a
curve: the normalisation of a singular curve, a finite cover of its image, a constant map. The
statement is right and the cited sections suffice, with one step the route omits: factor h as its
graph C → C × X, a closed immersion of smooth projective schemes to which §F.6 applies, followed by
the projection C × X → X, whose trace is §0.11's smooth trace with its composition law (both sections
are already on the *Needs:* line). Saying so in the route removes the gap.

## C05 — The Scope paragraph records the formal library's proofs of 4.2 and 5.1 and omits 5.2, which the filed text also files as proved there

The filed §5(b) has the status "proved in the collection's Lean development". The library paragraph
of Scope (lines 1005–1007) lists "the forms of 4.2 and 5.1" for Strong.lean and
SurfaceStrongProof.lean and stops. I opened SurfaceStrongProof.lean (OAI26lib lines 124–154): its
`surface_piece` treats the three dimensions exactly as the route of 5.2 does (zero, the curve case,
then the exclusion statement with `br_birational` and `strong_of_bound`), and the instance of
`SurfaceStrong` assembles the components. Adding "and 5.2 (surface_piece and the SurfaceStrong
instance)" to that sentence carries the filed status.

## N01 — The *Needs:* lines of 0.1, 1.1, 1.2 and 1.3 cite the two new supplier sections by layer and title
At the port they read `GroupSchemesOverABase §4.10` and `SchemeAndStackFoundations §2.26`, as the
routes, Dependencies paragraphs and contracts already do.

## N02 — "the section this roadmap adds at the end of …" (lines 957–958, 1068, 1105) describes the change, not the state
Once ported, "§2.26" and "§4.10" alone say what a reader needs.

## N03 — Several Checks use results that the section's *Needs:* line neither lists nor marks as used by the Check only
The second Check of 4.2 uses the Riemann hypothesis of the Weil conjectures and names no owner; 2.2
names WeilConjectures §7.12, SchemeAndStackFoundations §5.10 and
AlgebraicModuliForArithmeticGeometryPartII §2.12(b); 0.1 the same §2.12(b); 4.3
EtaleCohomologyFoundations §0.9 and SchemeAndStackFoundations §2.16.

## N04 — Line 29 of `Suggested.lean` is about 150 characters long
It is inside the module docstring; break it after "`H²(C, h⁻¹μ_n)`,".

## N05 — `sources.toml` lists sections that do not cite the source, and names board paths
`cited_for` of OAI26TCD lists 1.2, 2.3 and 5.3 and that of OAI26lib lists 1.1–5.2, while the README
cites OAI26TCD only in Scope and References and OAI26lib only in 3.1, 3.2, 4.1, 4.5, Scope and
References. Both `version_note`s point to `packages/…/sources.toml` of two other board packages,
paths that do not exist in the roadmap repository.

## N06 — The §2.26 unit writes its four proposed names in italics where SchemeAndStackFoundations writes proposed names in code font
`brauer_kummer_sequence` in §2.22 against *kummer_transition*, *ellAdic_kummer_sequence*,
*ellAdic_tower_strict*, *ellAdic_kummer_kernel*.

## N07 — Two notations of 2.3 and the title are not explained
Hⁱ(X, ℚ_ℓ(j)) for j ≠ 1 (H²ᵈ⁻²(X, ℚ_ℓ(d−1)), the target of tr_X) is used in 2.3 and Conventions (v)
defines only the twist 1. The title names twisted bundles and hermitian pencils, neither of which
occurs in this part; one sentence that the name is the series' would tell a reader so.

## Questions for the author

- 4.1 (Frobenius germs) and 4.3 (pairs) cite no source for their definitions, and the References
  list no file for them; the filed Source lines name files of the formal library for both (its
  Frobenius-germ and scheme-pair files). I could not open those files: they are not among the texts
  recorded for this roadmap. Are the definitions meant as this roadmap's own, or should the files be
  recorded and cited by declaration?
- 3.2's example "for a regular integral X and a dense open U" (line 573) omits "noetherian", which
  3.1 and PurityForFlatCohomology §7.9 assume. Is the locally noetherian case intended?

## Supplier citations

Every row was opened in the roadmap on main (c1c913c); none of the five open revisions of
SchemeAndStackFoundations drops or renumbers a cited id, and none adds a §2.26.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | degree multiplies under finite surjective maps of integral proper curves |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | numerical triviality on integral closed curves; names `NumericallyTrivial` |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | yes | yes | Num(X/k) = Pic/`numericallyTrivialClasses` |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | yes | yes | Pic_(X/k) for every proper X, separated, locally of finite type |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.4 | yes | yes | 0 → Pic(X) → Pic_(X/k)(k) → Br(X^aff); zero over algebraically closed k |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | yes | yes | Pic^τ = ⋃[n]⁻¹(G⁰) open, closed, finite type; points = numerically trivial classes; proper X |
| 0.1 | GroupSchemesOverABase §4.6 | yes | yes | G⁰ open, quasi-compact, geometrically irreducible |
| 0.1 | GroupSchemesOverABase Layer 4 (§4.10, the addition) | unit in the package; 4.9 is the layer's last unit, 4.10 free | yes | surjectivity of [n], divisibility of G(k) |
| 0.1 | SchemeAndStackFoundations §2.11 | yes | yes | `hilbert90`, Kummer sequence exact on X_ét for n invertible |
| 0.1 | EtaleCohomologyFoundations §0.9 | yes | yes | Kummer c₁ for n invertible on a qcqs scheme |
| 1.1 | SchemeAndStackFoundations §2.1 | yes | yes | `pullback_δ` |
| 1.1 | SchemeAndStackFoundations §2.11 | yes | yes | as above |
| 1.1 | SchemeAndStackFoundations §2.22 | yes | yes | `brauer_kummer_sequence`, Br′ = torsion of H²(X_ét, 𝔾_m), `pullback` |
| 1.1 | SchemeAndStackFoundations Layer 2 (§2.26, the addition) | unit in the package; 2.25 is the layer's last unit, 2.26 free and named nowhere | yes | *kummer_transition* |
| 1.1 | EtaleCohomologyFoundations §0.9 | yes | yes | as above |
| 1.1 | EtaleCohomologyFoundations §F.0.3 | yes | yes | pullback identities of μ_n |
| 1.2 | SchemeAndStackFoundations §2.26 (addition) | as above | yes | sequence, strictness, finite generation |
| 1.2 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness for proper X over separably closed k |
| 1.3 | SchemeAndStackFoundations §2.26 (addition) | as above | yes | *ellAdic_kummer_kernel* |
| 2.1 | EtaleCohomologyFoundations §0.11 | yes | yes | smooth trace, Tr c₁(O(1)) = 1, curve duality |
| 2.1 | EtaleCohomologyFoundations §F.0.3 | yes | yes | coefficient reductions |
| 2.1 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cl(D) = c₁(O(D)); Tr ∘ cl = deg |
| 2.1 | SchemeAndStackFoundations §2.16 | yes | yes | `curve_Gm_cohomology`, smooth curve over algebraically closed k |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | every invertible sheaf on a regular proper curve is O(D) |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | normalisation form; smooth curves over perfect fields |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | yes | yes | Num |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes | yes | Num free of finite rank, any proper X, any field |
| 2.3 | EtaleCohomologyFoundations §0.11 | yes | yes | trace |
| 2.3 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness |
| 2.3 | EtaleCohomologyFoundations §F.6 | yes | yes, with the step of C04 | projection formula stated for smooth pairs |
| 2.3 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cl and proper pushforward |
| 2.3 | SchemeAndStackFoundations §5.1 | yes | yes | divisor class comparison |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | normalisation of an integral curve |
| 2.4 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness |
| 3.1 | PurityForFlatCohomology §7.4 | yes | yes | regular local rings and their strict henselisations factorial |
| 3.1 | PurityForFlatCohomology §7.9 | yes | yes | (b): injectivity and torsion, noetherian integral regular |
| 3.1 | SchemeAndStackFoundations §2.22 | yes | yes | Br′ |
| 4.1 | SchemeAndStackFoundations §0.9 | yes | yes | spreading out |
| 4.1 | SchemeAndStackFoundations §0.29 | yes | yes | scheme Frobenius, Tau Ceti's |
| 4.1 | EtaleCohomologyFoundations §F.0.4 | yes | yes | topological invariance, Frobenius interfaces |
| 4.1 | EtaleCohomologyFoundations §F.10.2 | yes | yes | q-power pullback = geometric action; Checks q and q⁻¹ on μ_(ℓⁿ) |
| 4.3 | EtaleCohomologyFoundations §0.7 | yes | yes | abelian j_!, triangle j_!j^*K → K → i_*i^*K, any scheme |
| 4.3 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness |
| 4.3 | SchemeAndStackFoundations §2.1 | yes | yes | pullback |
| 4.3 | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact` |
| 5.1 | DeligneWeightsAndPurity §0.12 | yes | yes | weights under finite extension |
| 5.1 | DeligneWeightsAndPurity §1.7 | yes | yes | H¹ of a geometrically connected curve pure of weight 1 |
| 5.1 | EtaleCohomologyFoundations §§F.3, F.10.2 | yes | yes | as above |
| 5.3 | MotivesAndAlgebraicCycles §2.7 | yes | yes | étale realisation |
| 5.3 | MotivesAndAlgebraicCycles §7.2 | yes | yes | Tate in codimension p; "strong Tate" there is another notion, as 4.2 says |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §2.8 | yes | yes | norm, Nm ∘ pr^* = [n] |
| 5.3 | SchemeAndStackFoundations §2.11 | yes | yes | `hilbert90` |
| 5.3 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_cohomology_limits` |
| 5.3 | SchemeAndStackFoundations §3.5 | yes | yes | `lineBundleNorm`, `_baseChange` |
| 5.3 | SchemeAndStackFoundations §5.1 | yes | yes | divisor class comparison |
| 5.3 | EtaleCohomologyFoundations §§F.3, F.4.2 | yes | yes | finiteness; RΓ of the limit and lim¹ |
| 5.3 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cycle class of divisors is c₁ |
| GroupSchemesOverABase §4.10 (addition) | its 4.5, 4.6 | yes | yes | `exists_reduced_subgroup` over a perfect field; connected ⇒ finite type, geometrically connected |
| SchemeAndStackFoundations §2.26 (addition) | its §2.11, §2.22 | yes | yes | Kummer sequence, `hilbert90`, `brauer_kummer_sequence` |

1.2 and 1.3 (cited in 2.2's statement and Checks: WeilConjectures §7.12,
SchemeAndStackFoundations §5.10, AlgebraicModuliForArithmeticGeometryPartII §2.12) exist and state
what the comparisons say, with the reservation of C01.

## The checks

    depcheck: 66 roadmaps, 238 edges, 0 problem(s)
    sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Every supplier is on main and, where the merge order lists it, earlier than
this roadmap (EtaleCohomologyFoundations, DeligneWeightsAndPurity, MotivesAndAlgebraicCycles,
EtaleDualityAndPerverseSheaves, WeilConjectures, PurityForFlatCohomology,
AlgebraicModuliForArithmeticGeometryPartII, the last immediately before it).

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 and `exists_pow_eq_pow_of_numericallyTrivial` | Enriques Y, char ≠ 2, n = 2; elliptic E over ℂ; O(1, −1) on ℙ¹ × ℙ¹; X = ∅; n = 0 | Pic = ℤ¹⁰ ⊕ ℤ/2, 2·Pic = (2ℤ)¹⁰ ⊕ 0, ω ∉ 2·Pic, ω² = 1 so m = 2; E(ℂ) divisible, m = 1; degrees 0 on the diagonal and 1 on ℙ¹ × {y}, O(m, −m) an n-th power iff n ∣ m; Pic = 1; (0 : k) ≠ 0 false, so n = 0 excluded | true; the Lean binders (k, `IsAlgClosed`, `IsProper x`, m before a and n) equal the README's | none |
| Conventions (iii) | Spec ℚ, n = 3; Spec ℝ, n = 2; Spec ℂ ⊔ Spec ℂ, n = 3; n = 1 | μ₃(ℚ) = 1 against 3 sections; H²(ℝ, μ₂) = Br(ℝ)[2] = ℤ/2; H⁰(X, ℤ/3)ˣ = (ℤ/3)ˣ², u = (1, 2); φ(1) = 1 | true; equivalent to the filed form (ζⁱ − 1 a unit for n ∤ i) | none |
| Conventions (v), tower | Spec ℝ, ℓ = 2 | group cohomology of ℤ/2 acting by −1 on ℤ/2ⁿ: H² = A^G/N·A = {0, 2ⁿ⁻¹} = ℤ/2; transition is ×2 on Br[2ⁿ⁺¹] → Br[2ⁿ], zero; limit 0 = T₂ Br(ℝ) | true | none |
| 1.1(c), §2.26 *kummer_transition* | both morphisms of Kummer sequences | (ζᵐ, uᵐ, id): squares commute as (uᵐ)ⁿ = uᵐⁿ, δ_n = t ∘ δ_mn, ×m on H²(𝔾_m); (incl, id, uᵐ): c₁ ↦ δ_mn(Lᵐ) = m·c₁; ℙ¹: trace 1 ↦ ℓ in ℤ/ℓ² | true | none |
| 1.2(a), §2.26 sequence | ℙ¹; Spec ℝ; Spec ℚ_p, n = 2 | ℤ_ℓ ≅ ℤ_ℓ, T_ℓ = 0; 0 → 0 → 0 → 0; Pic = 0, H² = ℤ/2 = Br[2], Br/2 = 0 | true; right exactness from surjective transitions of Pic/ℓⁿ | none |
| 1.2(b), §2.26 strictness | general site, i = 0, m = 0; the recursion | sets W_n = {w : incl(w) = x_(n+m)} are cosets of im δ_n; (ℓ, ℓ, id) maps the sequence at n + 1 to that at n since (ζ^ℓ)^(ℓⁿ) = ζ^(ℓⁿ⁺¹), so im δ_(n+1) ↠ im δ_n; ℓᵐ·w_(n+m) = incl(tᵐ w_(n+m)) = incl(w_n) = x_(n+m); completeness: a compatible family in the images is itself a point of the limit | true for every scheme and every i | none |
| 1.2(c) | Spec ℂ(t), i = 1 | ℂ(t)ˣ/ℓ = ⊕_a ℤ/ℓ infinite; limit = ℓ-adic completion of ⊕_a ℤ ⊃ ⊕_a ℤ_ℓ | hypothesis needed | none |
| 1.3, §2.26 kernel | Enriques, ℓ = 2; ⊔_ℕ ℙ¹ | Br′ finite, T₂ = 0, S = H² with torsion; lim (∏ℤ)/ℓⁿ = ∏ℤ_ℓ, a span element has coordinates in Σ a_jℤ, finitely generated | true; finite generation needed | none |
| 2.1 | ℙ¹; ℙ¹ ⊔ ℙ¹; real conic without points | c₁(O(1)) ↦ 1; ℤ_ℓ², class (1, −1) ≠ 0 of total degree 0; Pic = 2ℤ; Pic/ℓⁿ ≅ ℤ/ℓⁿ gives Pic⁰ ⊂ ℓⁿ·Pic | true | none |
| 2.2 | abelian surface with ρ < 6; Enriques with ℤ₂-coefficients; X = ∅; non-reduced proper X | W ≠ 0 outside N; c₁(ω) ≠ 0 with all curve degrees 0; Num = 0; integral curves are reduced, so normalisations map to X | true; restriction to N and ℚ_ℓ needed | C01 |
| 2.3 | ℙ²; ℙ¹ × ℙ¹; disconnected surface | 1; (a − b)(a + b) = 0, (a − b)·a = −1; N ∩ N^⊥ = 0 by 2.2 and codim N^⊥ ≤ dim N | true without Hodge index | C04 |
| 2.4 | ℙ², ℙ¹ × ℙ¹; E × E′ with Hom = 0; [m] on an abelian surface; d ≥ 3 | W = 0 = V_ℓ; 6 − 2 = 4; m² on both; dim W = b₂ − dim A₁, so (a) iff dim A₁ = ρ | true | none |
| 3.1, 3.2 | DVR; Spec ℂ → ℙ¹_ℝ; Spec ℂ → Spec ℝ; flat Spec L → X | flat local O_(X,x) → L is faithfully flat, so 𝔪_x L = 0 and x is generic; field epimorphism is an isomorphism; ℤ/2 → 0 not injective in both negative controls | true | none |
| 4.1 | 𝔸¹ with model over 𝔽_p; Spec k ⊔ Spec k with the 𝔽_(p²) model; ℙ¹ over 𝔽̄₂, ℓ = 3; Galois convention on μ_n(k) | F_n: T ↦ T^(pⁿ); F₁ swaps the points, F₂ = id; F₁^*c₁(O(1)) = 2c₁(O(1)), ν₁^* fixes it, product 2 = p; (Spec g)^* on Γ(𝔾_m) is g, so g ↦ (id × Spec g)^* is the left action and σ acts on μ_n by ζ ↦ ζ^q, arithmetic | true; F_n^* = pⁿ(ν_n^*)⁻¹ on twisted coefficients | none |
| 4.2 | ν_e^* = −1 on ℤ₃; T_ℓ = 0; n = 0; ℓ = p | Fix(ν_e) = 0, Fix(ν_2e) = ℤ₃; trivially strong; ν₀ = id; the criterion divides by nothing | true; "all multiples", not n = e, is the right quantifier | none |
| 4.3 | (ℙ¹, {0, ∞}), m invertible; the same with p = m = 2; (ℙ¹, {0}); Z = ∅, Z = X | H⁰ = 0, H¹ = coker(ℤ/m → (ℤ/m)²) = ℤ/m, π an isomorphism on H²; Artin–Schreier gives H¹ = H² = 0 for ℙ¹, so H²(X, Z) = 0, H¹(X, Z) = ℤ/2; 0; π an isomorphism, 0 | true | none |
| 4.4 | t-dependent bound; b = 0; B = 0; ℓ = char k; ℙ², Z = ∅; change of root datum | b = ℓᵗ always kills; trivial; v = 0 needs 1 ≤ b ≤ 0, so B ≥ 1; only t = 0, group 0, B = 1; class a has degree a on a line; order of u·β equals that of β for a unit u | the definition is not vacuous for ℓ ≠ char k | none |
| 4.5 | Y = ℙ² with X = Y, D a line | π(v) curve-zero in H²(ℙ², ℤ/ℓᵗ) forces π(v) = 0, β = 0, B = 1 | consistent; agrees with the library's `Exclusion` and `Bound` | none |
| 5.1 | weights on H¹(Z, ℚ_ℓ(1)); n = 0; ℙ¹ × ℙ¹, Z = ∅ | pⁿ·p^(−n/2) = p^(n/2) ≠ pⁿ for n ≥ 1, so F_n^* − pⁿ is invertible on the image of H¹(Z); at n = 0 both are 1; B!·ℓ^(a+b)·x = 0 gives x = 0 | true | none |
| 5.2 | components of dimension 0, 1, 2 | Spec k: H² = 0; curve: 2.1(d); surface: Excl(k), 5.1, 3.2, 4.2 | true | C05 |
| 5.3 | Spec F ⊔ Spec F; non-split quadric; the converse | H² = 0; invariants ℚ_ℓ(a + b), Σ_g g·a = a + b = c₁(pr^*Nm O(1, 0)); with semisimplicity invariants of H² surject onto those of H²/N | true in every dimension | none |
| GroupSchemesOverABase §4.10 | 𝔾_a, n = p; ℤ/2, n = 2; 𝔾_m, n = p; 𝔾_m over ℝ; μ_p over 𝔽_p; n < 0 | [p] = 0; image {0}, étale; differential 0; −1 not a square; t^(p+1) = t, G_red trivial; inversion has differential −1 | true; both Lean statements match (binders `LocallyOfFiniteType`, `ConnectedSpace`; `Smooth`) | none |

## Verified sound

- Declarations read: 3 (the theorem of `Suggested.lean` and the two of the GroupSchemesOverABase
  unit), each against its README statement and the elaborated type on record; no `set_option`, no
  sorry'd data, no `lemma`, no definition, no padding (the one theorem is the integral statement of
  0.1 and follows from nothing at the pins).
- Headline theorems: 0.1 (stated); 2.2 and 2.4, 5.1, 5.2 and 5.3 (not statable; the module docstring
  names each with what it lacks). I confirmed the lacks at the pin: no Hilbert 90 for schemes,
  `kummerSequence` only on the big site, `GmEtale` and `muEtale` used in no other file, so no
  comparison f⁻¹𝔾_m → 𝔾_m or f⁻¹μ_n → μ_n.
- Targets read: 18 sections of the README and the 2 supplier units, every line.
- Library names checked at the pins: 30, all present with the files the contracts give
  (`NumericallyTrivial` is degree zero on every integral closed curve of dimension one;
  `WeierstrassCurve.Affine.zsmul_surjective` is over a separably closed field; the pins have no
  theorem on multiplication by n for group schemes, Mathlib's group-scheme files included).
- Locators verified: 3 of KLE05 (Remark 5.25, p. 51; Theorem 6.3, pp. 52–53; Proposition 6.12,
  p. 57), 3 of OAI26TCD (Lemma 3.1 and display (3.1), p. 18; Definitions 3.2–3.3, p. 19; Theorem
  3.11, p. 21), and 12 files of OAI26lib opened (Generic, Exclusion, CurveZero, Strong, Birational,
  SurfaceStrongProof with the cited declarations; Kummer, LimExact, Strict, Tate, CurveDetection,
  SurfaceDecomposition for what the Scope paragraph says of them, including that `curve_detect` and
  `surface_lift` assume a field algebraic over a finite field).
- Checks tested: 65 (README and the two units), each recomputed or derived from the section it tests; none false, none vacuous.
- Sibling citations checked: 58 rows above; ownership searched by object on main and at the open
  heads (Tate module of the Brauer group, the ℓ-adic Kummer limit, divisibility of numerically
  trivial classes, multiplication by n on group schemes, Frobenius germs, the strong property): no
  other owner. The supplier additions: §4.10 and §2.26 are the next free ids of their layers on main
  and at every open revision; each unit has a title, a statement, a route from its own needs and no
  record line; `additions.json` gives the layers' headings as the suppliers write them.
- Filed text: 6 sections compared, with the Conventions and the two closing paragraphs; departures:
  none raised (§6 is not carried; settled as not actionable in this package by the repair of the
  second package review, finding F01 there, whose reason I checked: RankGapsOnThickCrosses has a
  filed target on the board and no README, and is neither on main, nor an open pull request, nor in
  the merge order). Rows marked corrected in the repair reports (§§2(b), 2(d), 3(a), 3(b), 4(b),
  4(d), 5(a)) were checked against the "In particular" clauses and stand.

## Not verifiable

- The texts of DivisorClassesOnSurfacesOverFiniteFields and RankGapsOnThickCrosses: each has a
  filed target on the board and no README at any head, so what the Scope section says of them
  (C02) and ownership against them could not be compared.
- The formal library's files on Frobenius germs and scheme pairs: not among the recorded texts.
- Elaboration: no Lean was run in this pass; the elaborated types are those on record for this head.
- KLE05's book-chapter numbering: the arXiv version was read, as the manifest says.

Source independence: 9 passages compared with 3 sources, none shared (longest common run 4 words, each a forced phrase); largest share OAI26lib, 12 of 18 locators (its 12 files against 3 of KLE05 and 3 of OAI26TCD); contents compared with OAI26lib (its KummerCohomology and SurfaceTate folders): independent, the order of Layers 1 to 5 being forced by the *Needs:* lines (1.1 → 1.2 → 1.3 → 2.4 → 5.1 → 5.2 → 5.3), with Layer 0 and 5.3 absent from that source.
Research link: Layers 1–2 are the Kummer-theoretic form of the Tate conjecture for divisors (Tate in codimension one, MotivesAndAlgebraicCycles §7.2 on main); Layer 5 reduces it for surfaces over finite fields to the bound of 4.4, the form in which OpenAI (2026), Lemma 3.1 and Theorem 3.11, argues; rests on the README and OAI26TCD pp. 18–21.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the OpenAI collection (unrefereed preprint and Lean library, read at their repository), which carries the headlines. Field: arithmetic geometry. Personal mathematics: no source author matches the pull request's author. Fit: 0.1 is statable at the pins; Kleiman's chapter (arXiv; AMS 2005 per the manifest, not read) is background.

## Source issues

- none

## For the human reviewers

- **Filed text.** §6 of board issue 40654 (classes carried by cochain gerbes, the bridge, the addition to AlgebraicModuliForArithmeticGeometry) is absent; README lines 984–996 defer it to a planned Part IV because RankGapsOnThickCrosses is not in the merge order.
- **Ownership.** 5.3 makes the passage from the strong property to the divisor statement, which the filed text assigns to DivisorClassesOnSurfacesOverFiniteFields §11; that roadmap has no README yet (README lines 979–982).
- **Ownership.** The ℓ-adic Kummer limit is placed in SchemeAndStackFoundations as §2.26, as filed; an earlier repair report notes it can be moved back into this roadmap's Layer 1 if preferred.
- **Licence.** OAI26TCD and OAI26lib are recorded as `author-page` from a public repository under Apache-2.0 with an unfilled copyright line (`sources.toml`); nothing of them is reproduced.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5bbbd0f25b72567c76466763ec59215e2144074", "job": "RT-TwistedBundlesAndHermitianPencils~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
