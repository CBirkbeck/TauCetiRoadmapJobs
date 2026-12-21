<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41400#issuecomment-7924155154 -->
Red team round 2 pass a (claude) of 1005c6b

Verdict: accepted

**Source independence:** 19 passages compared with 3 sources (OAI26lib in 8 of its files, Jan16, Stacks), none shared beyond formulas, declaration names and statements the mathematics forces; largest share OAI26lib, 42 of the README's 51 source locators (Jan16 3, Stacks 6); contents compared with the module tree of OAI26lib as cached (its Resolution, Blowup, CommonField, LocalAlgebra and FunctionFieldBSD/Resolution folders): independent. Layers 5 and 6 each gather modules of several folders, eight module subjects are moved to suppliers, and the order of Layers 3 to 9 is forced by the needs (5 needs 3 and 4; 6 needs 3 and 5; 7 needs 5 and 6; 8 needs 2; 9 needs 8).

**Research link:** (R)_k and 9.4 give both clauses of the hypothesis "resolution of singularities holds over L" of Jannsen (arXiv 2009, Annals 2016), Definition 4.18, which his Theorem 4.19 on Kato complexes assumes; LogicAndDefinabilityInNumberTheoryPartII takes the same hypothesis over 𝔽₂. Rests on Jan16 as read here and on README 9.4.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying this reduction. The field is algebraic geometry; Jannsen, Annals of Mathematics 183 (2016), supplies the downstream resolution hypotheses. Native scheme, blow-up and regular-local-ring APIs provide the starting point. The decision covers the source's publication-status limitation.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; four small corrections and two format notes, none blocking. Every finding of round 1 is repaired at this head, and no repair introduced an error. The second full pass found no false statement, no missing hypothesis, no unowned prerequisite and no departure from the filed text. The 35 declarations of `Suggested.lean`, the 25 sections of the README and the eight supplier units were read whole and recomputed on the instances in the tables below.

Source independence: 19 passages compared with 3 sources (OAI26lib in 8 of its files, Jan16, Stacks), none shared beyond formulas, declaration names and statements the mathematics forces; largest share OAI26lib, 42 of the README's 51 source locators (Jan16 3, Stacks 6); contents compared with the module tree of OAI26lib as cached (its Resolution, Blowup, CommonField, LocalAlgebra and FunctionFieldBSD/Resolution folders): independent. Layers 5 and 6 each gather modules of several folders, eight module subjects are moved to suppliers, and the order of Layers 3 to 9 is forced by the needs (5 needs 3 and 4; 6 needs 3 and 5; 7 needs 5 and 6; 8 needs 2; 9 needs 8).

Research link: (R)_k and 9.4 give both clauses of the hypothesis "resolution of singularities holds over L" of Jannsen (arXiv 2009, Annals 2016), Definition 4.18, which his Theorem 4.19 on Kato complexes assumes; LogicAndDefinabilityInNumberTheoryPartII takes the same hypothesis over 𝔽₂. Rests on Jan16 as read here and on README 9.4.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying this reduction. The field is algebraic geometry; Jannsen, Annals of Mathematics 183 (2016), supplies the downstream resolution hypotheses. Native scheme, blow-up and regular-local-ring APIs provide the starting point. The decision covers the source's publication-status limitation.

## Round 1: each earlier finding at this head

Round 1 had two passes; their findings are named here by pass and number.

| earlier remark | state at 1005c6b | witness |
|---|---|---|
| pass b, F01 (P2): the unit on fractional colons cited a library lemma about colons inside the ring | repaired | `additions/colons-localisation-factorial.md`, route of (a), now reads "(a): `⊆` is clear; if `M = A·m₁ + ⋯ + A·m_r` and `x·mᵢ ∈ S⁻¹A` for every `i`, a common `s ∈ S` has `s·x·mᵢ ∈ A`"; its *Needs:* line names no `IsLocalization.map_colon`; (a) now asks `0 ∉ S`. Recomputed on A = k[x], M = (x), S = {xⁿ}: both sides are k[x, x⁻¹]. |
| pass a, F01 and pass b, F02 item 1 (P2): the filed clause "if M ⊆ A and M·R = R for a point R, then R is a localisation of A" was missing | repaired | `additions/blowup-points-of-submodules.md`, clause (f): "if `M ⊆ A` and `R·M = R` for a blow-up point `R` of `M` over `A`, then `R` is the localization of `A` at the prime `m_R ∩ A`", with its route and two Checks; the README contract line for LocalUniformization §2.6 lists (f). Route recomputed: g ∈ M ⊆ A a unit of R, so g ∉ 𝔭, A_𝔭·M = A_𝔭, A_𝔭 is dominated by R, minimality gives R = A_𝔭. Both Checks recomputed (A_(x) for M = (x, y); the fractional M = A + A·(y/x), where y/x ∉ A_(x, y)). |
| pass b, F02 item 2 (P2): the filed form of the stability statement was missing | repaired | `additions/stable-large-powers.md`, clause (a′): "if every member `g` of some generating set of `𝔦` has `g^m·x ∈ 𝔦^{d+m}` for some `m ≥ 0`, then `x ∈ 𝔦^d`", beside the colon form (a), with route. Recomputed: with s generators and one m ≥ 1, every product of s(m − 1) + 1 generators contains some gᵢ^m, so 𝔦^(s(m−1)+1)·x ⊆ 𝔦^(d+s(m−1)+1) and (a) applies. |
| pass a, F02 and pass b, F02 item 3 (P2): the comparison with ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.5, 7.15 was missing | repaired | *Nearby objects*, first bullet: "…by a sequence of blow-ups in smooth centres (ResolutionOfSingularitiesCharacteristicZero §5.1). An invariant chooses the centres, and canonicity glues them (ResolutionOfSingularitiesCharacteristicZero §5.5) … §7.15 also has a form with one blow-up: on a regular Noetherian quasi-excellent ℚ-scheme, one blow-up whose centre avoids the locus where the pair is already strictly monomial makes the ideal invertible and étale-locally a monomial". Opened on main: §5.1 (smooth permissible blow-ups), §5.5 (lifting of local isomorphisms), §7.15 third paragraph ("semi-strict principalization in one blowup") say this. |
| pass a, C02 and pass b, N03: the *Needs:* lines cite a supplier layer where one section is used | not changed, for a reason that holds | The sections do not exist on main until the units are applied, and a *Needs:* citation of a section that main lacks is refused by the section check. Conventions, *Sections added to suppliers*, gives each id, and every Dependencies paragraph names the exact section. The lines change at the port. |
| pass a, C01 and pass b, C06: two adders of SchemeAndStackFoundations §0.32 | stands as one remark (C04 below) | The open revision of SchemeAndStackFoundations still adds its own §0.32. |
| pass a, C03 and pass b, C01: a Part II described as existing | repaired | *Downstream consumers*: "A planned Part II … would have GAR_k … as its subject …; no roadmap of the library proves GAR_k." |
| pass a, C04: three *Needs:* lines omitted an input | repaired | 5.3 names Mathlib `Algebra.instFormallySmoothMvPolynomial` (the instance is declared in `namespace Algebra` of `Mathlib/RingTheory/Smooth/Basic.lean`; opened); 5.6 and 7.1 name IntegralClosureOfIdealsAndReductions §1.1. |
| pass a, C05: 8.1 does not use perfectness | repaired | 8.1: "The route uses no perfectness of k: a scheme smooth over any field has regular local rings, and the other steps hold over every field." True: `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` asks only a locally Noetherian base with regular local rings, and `isProjectiveOver_blowup` any ring. |
| pass b, C02: an unsourced claim about the literature | repaired | Summary: "the library records resolution for surfaces and threefolds and otherwise takes it only as a hypothesis"; *Nearby objects* likewise. Opened on main: AdicCoefficientsAndComparisonsPartII §§0.11, 0.12; LogicAndDefinabilityInNumberTheoryPartII, Conventions (RS(𝔽₂)) and §1.3b. |
| pass b, C03: strongly quasi-projective against H-quasi-projective | repaired | Conventions, *Reading the library*: "…so (f, g) is quasi-compact exactly when f is." Recomputed: the projection p of S × Proj ℤ[x_i] is separated and quasi-compact, f = p∘(f, g); for I = ∅ both notions force X = ∅. The source's class is "(f, g) an immersion, f quasi-compact" (OAI26lib, GEO/Proj/Defs.lean: IsQuasiProjective; opened). |
| pass b, C04: "Noetherian" redundant in 1.1 | repaired | 1.1: "R′ a local ring … (so φ is onto and R′, a quotient of R, is Noetherian)". |
| pass b, C05: "Noetherian" for "locally Noetherian" after 2.2 | repaired | "For X integral and locally Noetherian and I ≠ 0 …"; agrees with `isProper_blowupToBase_of_isLocallyNoetherian` and `isIntegral_blowup` as opened. |
| pass a, N01: the filed Check for smooth X | repaired | 2.3, Check *Smooth X*. |
| pass a, N02 and pass b, N01: section comments of the Lean file | repaired | `IsMonomialIdeal` under Layer 1, the integral-closure definitions under Layer 2, `IsHProjective`, `IsHQuasiProjective`, `ResolutionByProjectiveModifications` under Layer 8, `ResolutionHypothesis` under Layer 9. No statement changed. |
| pass b, N02: wording on how the text was made | repaired in part, the rest kept with a reason | "it is read here as text, and no build of it is relied on"; "this roadmap adds" stays until the units are supplier sections. |
| pass b, question on 4.2 | repaired | 4.2: "That is principalisation on Spec A, stated in K: the affine case of 7.1 without its clause on integrally closed powers." |

No repair introduced an error: each changed sentence was recomputed (rows of the adversarial table marked "changed in round 1").

## C01 — The condition on ν-fold intersections that step 7 of 9.4 attributes to Jannsen's Definition 4.18 is not in that definition

A reader who opens Definition 4.18 to compare it with step 7 ("…so it is smooth of codimension ν, which is the condition of Jan16, Definition 4.18", line 791) finds only the words "simple normal crossing divisor" there. The condition itself, that the irreducible components are smooth and every ν-fold intersection is empty or smooth of pure dimension d − ν, is recalled at the start of Jannsen's §2, right after RS2(U), on printed p. 14 of arXiv v2 (Jan16 lines 639–644); Definition 4.18 (printed pp. 39–40, Jan16 lines 1889–1897) uses the term. The mathematics of step 7 is right. The smallest change: "…which is the condition Jannsen recalls at the start of his §2 (p. 14 of arXiv v2) and uses in Definition 4.18".

## C02 — The unit added to LocalUniformization as §0.5 calls a point a "centre", while that roadmap's Conventions call a morphism a centre and its image the "centre point"

`additions/centres-of-local-subrings.md` defines, for a local subring T of the function field, "a *centre* of T on X is a point x such that T dominates O_X,x". LocalUniformization on main already has, in its Conventions (*Centres on schemes*), a centre of a valuation V on an integral scheme: a morphism Spec V → X restricting to the generic point on Spec K, whose image of the closed point is the *centre point*. For T a valuation ring the two agree (a point x with V dominating O_X,x is the centre point of the morphism Spec V → Spec O_X,x → X, and conversely), but the unit does not say so, and a reader of the supplier would meet one word for a morphism and for a point. One sentence in the unit would join them: "for T the valuation ring of V, the centres of T are the centre points of the centres of V of the Conventions". Nothing in Layer 6 or 7.1 of the README changes.

## C03 — The README describes, clause by clause, a roadmap that cannot be read yet

*Downstream consumers* (line 813) says of DivisorClassesOnSurfacesOverFiniteFields that it "records a resolution statement (R) and its weaker form (R₀)" and matches its (R) with 2.3 "clause by clause". That roadmap is planned: it is not on main, not in the merge order, and on the board it has a triage note and no README. The triage note does name (R) and (R) ⇒ (R₀) as records, so the first sentence is supported; the clause-by-clause match rests on the filed §13 of board issue 40622 alone. The bullet already says "a planned roadmap"; it would be exact with the comparison in the conditional as well ("its (R), as filed, is (R)_k of 2.3 …"), as the first bullet was put after round 1.

## C04 — SchemeAndStackFoundations §0.32 is added by this package and by an open revision of that roadmap

The open revision of SchemeAndStackFoundations adds a §0.32 on G-rings under strict henselization; this package adds §0.32 on flat monomorphisms. The second to merge renumbers its addition and its citations (here: Conventions, the *Needs:* and Dependencies of Layer 9, Scope and ownership, the contract line, `additions.json`). Until then a tool that resolves this README's "SchemeAndStackFoundations §0.32" against the open revision finds a section of another subject.

## N01 — "Its §6.2" and "its §6.1" in *Nearby objects* read as this roadmap's own sections

Line 857 writes "Its §6.2 compactifies … through the projective closure of its §6.1" for sections of ResolutionOfSingularitiesCharacteristicZero. This README has sections 6.1 and 6.2 of its own (realisations, ideal sheaves as markings). Write "ResolutionOfSingularitiesCharacteristicZero §§6.1 and 6.2".

## N02 — A Check that would pin the direction of domination in the blow-up-point definition

`IsBlowupPoint` asks R ≤ S for every S that R dominates. The plausible wrong variant asks it for every S that dominates R, which no local ring but a valuation ring could meet. The unit's Check on the order valuation ring excludes "principal without minimality"; a line saying that R₀ = k[x, y/x] at (x, y/x) is dominated by that valuation ring and not equal to it would exclude the reversed variant too. Offered, not required.

## Verified sound

Counts: 35 declarations read (23 definitions, 12 theorems) and compared with their elaborated types; 25 README sections and 8 supplier units read whole; 51 README source locators, of which 34 opened in this pass (25 declarations of OAI26lib in 12 files, Jan16 Definition 4.18 with its printed pages 39–40 and the recall in §2, the 7 Stacks tags with their lemma numbers 39.1, 41.1, 44.1, 44.3, 44.5, 44.7, 44.8); 91 Checks read (66 in the README, 25 in the units), those with a value recomputed in the tables; 27 supplier citations checked (table below); 32 library declarations opened at the pins with their hypotheses, and the declaring file of 33 further names confirmed.

Dependency check, output:

    depcheck: 68 roadmaps, 249 edges, 0 problem(s)

Section check, output:

    sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Policy. The pull request changes only `packages/ResolutionInPositiveCharacteristic/` (README, `Suggested.lean`, `additions.json`, eight units, metadata, the sources manifest, reports). No `set_option`, no `lemma`, no sorry'd data, no `gap:` token or "must provide" line, no pull-request number, machine path or extraction line number in the README, the Lean file or the units. No Lean was run in this pass.

Headline theorems (README Summary): 7.2; 8.1; 9.1(a), 9.1(b), 9.2(a), 9.2(c), 9.3(a), 9.3(b), 9.4(c) given (R₀)_k; 9.4(a), 9.4(b) given (R)_k. All eleven are stated in `Suggested.lean`; 9.2(b) is the case S = Spec K of 9.2(a) and the docstring says it is not restated. Padding, by the one-tactic probe: none. `isReesChartBlowup_iff` is no headline, but its converse needs the universal property and a gluing argument, and it is what makes the Lean form of (R)_k (Tau Ceti's blow-up) the filed form (Rees charts).

Ownership. Searched by object on main and at the open heads: H-projective morphisms, blow-up points of a submodule, centres of local subrings (C02 for the neighbouring notion in the supplier's Conventions), multi-Rees algebras of fractional modules, colon stability of powers, integrally closed ideal sheaves, flat monomorphisms and local rings, log resolution with marked ideals. No second owner. No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap.

### Declarations of `Suggested.lean`

Context: `universe u`; `section Ideals` has `{R : Type*} [CommRing R]`; `section Schemes` and `section Projectivity` have `{X Y : Scheme.{u}}`; `section FunctionFields` has `{k K : Type u} [Field k] [Field K] [Algebra k K]`. Every theorem carries `(k : Type u) [Field k] [PerfectField k]` in its own signature.

| declaration | context used | instance tried | value on each side | result |
|---|---|---|---|---|
| `IsMonomialIdeal` | R local | n = 0; 0 in a domain; (y² − x³) in k[x, y] at 0 | span{1} = ⊤; a generator 0 has class 0, dependent; y² − x³ ∈ m² | monomial; not; not; as §4.26 |
| `IsIntegralOverIdeal` | R | zero ring; I = (x², y²), xy; index i = deg | p = 1 has a root only in the zero ring; T² − x²y² has coefficient of T⁰ in I²; exponent deg − deg = 0 gives ⊤ | as IntegralClosureOfIdealsAndReductions §1.1 |
| `IsIntegrallyClosedIdeal` | R | I = (x, y)² | ord f ≥ 2 forced | as §1.1 |
| `IsIntegrallyClosedIdealSheaf` | X | U = ∅; (x², y²) on 𝔸² | no x ∈ U, no condition beyond the zero ring; xy integral, not in I | as README 2.1 |
| `IsReesChartBlowup` | X, Y | I = ⊤; I = ⊥ on Spec k | Proj R[t] = Spec R; Proj k = ∅ so Y = ∅ | square is that of Tau Ceti `isPullback_blowupChart` (opened) |
| `isReesChartBlowup_iff` | X, Y | X = ∅; I = ⊥ on Spec k | no nonempty U, Y = ∅ = blow-up; both sides Y = ∅ | iff holds |
| `HasSNCMarks` | Y | D = ∅; 𝔸¹, D = {0, 1}, J = (x²(x − 1)); two data components sharing a component | empty index, divisor ⊤, J = ⊤; components (x), (x − 1) give J; shared component has stratum of codimension 1 ≠ 2 | clause (d) of §4.26 |
| `IsLogResolution` | X, Y, own `{k}` | X regular, U = X, f = id, k perfect | all ten conjuncts hold with the empty datum | as README 2.3, conjunct for conjunct |
| `LogResolutionByOneBlowup` | own binders | a = ⊤ on regular X; 𝔽_p(t), y² = x^p − t | I = ⊤; C regular, 2y = p·x^(p−1) = 0 at y = 0, so `Smooth (U.ι ≫ π)` fails | true; false over that imperfect k, as the Check says |
| `IsLocalizationOf` | k, K | A = k[t², t³], R = k[t] at (t) | d(0) ≠ 0 gives linear term d(0)·t ∉ A | not a localisation |
| `IsDominatedBy` | k, K | k[x] at (x) inside k(x) | x⁻¹ ∈ k(x), x⁻¹ ∉ S | not dominated |
| `IsPrincipalOver` | k, K | M = ∅ or {0} | span = ⊥ = span{0} | principal, x = 0 allowed |
| `IsUnitFor` | k, K | M = {0}; M = {x, x² + 1}, R = k[x] | ⊥ ≠ 1; span = R = 1 | not a unit; a unit |
| `IsSmoothOff` | k, K | cusp with a = {t², t³}; a = {1} | localisations off the origin are regular; local ring at the cusp not formally smooth | smooth off a; not smooth off A |
| `IsBlowupPoint` | k, K | M = {0}; A = k[x, y], M = {x, y}, R = A at (x) | span = ⊥ excluded; R is the chart at y localised at (x/y) | none; a point |
| `cutIdeal` | k, K | R = k[t] at (t), M = {t², t³} | R ∩ R·M = (t²) | as README 3.1 |
| `Resolves` | k, K | cusp, I = a; I = {t²} | charts k[t], k[t, t⁻¹], cut ideal (t²); chart A itself, singular point | resolves; does not |
| `IsGrading` | k, K, own `{J}` | J = ∅; k[x, y] by degree | one index, P 0 = A; direct sum of homogeneous parts | as README 4.1 |
| `IsFiniteHomogeneousSpan` | k, K, own `{J}` | (x + y²) by total degree | component x missing | not a span |
| `GAR` | own binders, K and J in `Type u` | A = K = k; A = k[x], a = (x); J = ∅ cusp | I = ⊤; I = (x); I = a | not refuted on degenerate cases; quantifiers as README 4.2 |
| `logResolutionByOneBlowup_of_gar` | `[PerfectField k]` | k imperfect | conclusion false there (above) | hypothesis present |
| `IsHProjective`, `IsHQuasiProjective` | X, Y | n = 0; 𝔸¹ → Spec k | Y ⨯ Proj ℤ[x₀] = Y; immersion, not closed | as Stacks 01W8(2), 01VW(2) |
| `ResolutionByProjectiveModifications` | own binders | cuspidal cubic; U = X smooth | ℙ¹ → X; identity | as README 8.1 |
| `resolutionByProjectiveModifications_of_logResolutionByOneBlowup` | `[PerfectField k]` | a = I(X ∖ U), B = ∅ | V(a) = X ∖ U ≠ X, regular on U | route of 8.1 |
| `exists_resolution_isIso_over_regular_points` | own | X smooth | U = X, f = id | holds |
| `exists_resolution_of_flat_mono` | own | X = ∅; j = id on regular Z | empty square cartesian; Y = Z | holds |
| `exists_relative_model` | own | S = B, g = id | Z = X, Y from 9.1(b) | holds; quasi-compact g used for the image |
| `exists_curve_model` | own | B = ℙ¹, X = ℙ¹_K; X = Spec K; X = ∅ | dim 2 = 1 + 1; 1 = 1 + 0; excluded, since Mathlib's `GeometricallyConnected` asks connected, hence nonempty, fibres (opened) | holds |
| `exists_projective_smooth_model` | own | K = k | X = Spec k | holds |
| `exists_lift_of_valuationRing` | own | R a field; cusp with k[[t]] | lift at the generic point; normalisation | holds |
| `exists_snc_compactification` | own | X projective; 𝔸¹ | boundary ∅, an SNC support (the empty datum); {∞} | holds |
| `ResolutionHypothesis` | own | U = ∅; U = Spec k ⊔ 𝔸¹ | X = ∅; Spec k ⊔ ℙ¹ with boundary {∞} | as Jan16, Definition 4.18 |
| `resolutionHypothesis_of_logResolutionByOneBlowup` | `[PerfectField k]` | regular proper X | a = ⊤, X̃ = X | holds |
| `exists_smooth_compactification` | own | 𝔸¹ | ℙ¹ | holds |

No declaration has lost a section binder: each `def` mentions every variable its statement needs, and the standing hypothesis of each theorem is in its own signature.

### The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 | exponents e = (2, 1); n = 0; cusp without retraction | ∑ᵢ eᵢaᵢⱼ = eⱼ and row sums ≥ 1 force a permutation matrix; 𝔞 = φ(R)·R′ = R′; m′·k[t] = (t²) while m′ needs 2 generators | holds; retraction needed | none |
| 2.1 | (x², y²); (x, y)ⁿ | xy integral, not in I; ni + (d − i)·ord f ≤ d·ord f gives ord f ≥ n | both directions | none |
| 2.2(a), (b) | I = ⊤; I = 0 on Spec k; T = k[x, y] at 0; T = k[x, y/x] at 0 | Proj R[t] = Spec R; Proj empty, no lift though 0·T is principal; (x, y)T not principal; (x)T | iff holds with I(U) ≠ 0 | none |
| paragraph after 2.2 (changed in round 1) | line with infinitely many origins | integral, locally Noetherian, not quasi-compact; the three lemmas ask no more | holds | none |
| 2.3, (R)_k | X regular, a = ⊤; 𝔽_p(t) curve; cusp; X smooth, a = (x², y²) | I = ⊤; not smooth at y = 0; (t², t³)ⁿ = {ord ≥ 2n} (t^(3n+1) = t^(2n)·t^(n+1)); hypothesis on a holds for every a ≠ 0 | Checks true | none |
| 3.1(a)–(c) | k[x], span{x, x² + 1}; N = 0; M = 0 | bx² + ax + b constant only for a = b = 0; 0 principal for every M; 0 principal, not a unit | locality and nonzero needed | none |
| 3.2(a)–(c) | k[t², t³] ⊆ k[t] at (t); k[x] at (x) in k(x) | t ∉ A_𝔭; x a unit above only | hold | none |
| 3.3 | 𝔽_p(t), y² = x^p − t; cusp, I = a, I = A·t²; M = 0 | base change gives y² = (x − s)^p, not regular; charts k[t], k[t, t⁻¹]; chart A; no point | perfectness needed; resolves; does not | none |
| 4.1, 4.2 | J = ∅; (x + y²); a = A; origin of the plane | one degree; x missing; points are the A_𝔭 by (b) and (f); a = (x) in k[x, y/x] | hold | none |
| 4.2 gloss (changed in round 1) | J = ∅, A = k[x, y], a = (x, y) | GAR gives support, smooth points, monomial cut ideal; no clause on powers | "7.1 without its clause on powers" exact | none |
| 5.1(a)–(c) | ℙ¹; (k[x], k[x², x³]); (x·k[x], (x⁻¹ − 1)·k[x⁻¹]) | join k[x, x⁻¹]; k[x] at (x) not a localisation of the cusp; unit against a proper ideal at x = 1 | hold | none |
| 5.2 | ℙ¹, V₀ = span{1, x}, V₁ = span{1, y} | D₀₁ = x·k[x], F₀₁ = x⁻¹·k[x], product k[x]; D_ii = F_ii = A_i; V_i ⊆ F_li | six clauses of a system | none |
| 5.3 | one chart; clearing with x²·k[x], d = x; step 7 at a point where t_δ(i) is a unit | B = A[a·t_∗][t₀, t₀′], n = 0; xⁿ ∈ (x²) iff n ≥ 2; S a localisation of R[g_j t_j] | envelope; smooth off b | none |
| 5.4 | H = B; one chart, H = x·B | I = D with exponent 1; I = x²·k[x] (exponent 1) and I′ = x·k[x] (exponent 0) | formula recomputed term by term | none |
| 5.5(a)–(c) | lift at the origin of the line; retraction to 0 | u/v ∈ ε(K) equals u(1)/v(1); t_δ(i) in the prime | each use of minimality recomputed: T ∩ ε(K) local and dominated by ε(R) | none |
| 5.6 | unit marking; cusp with a = A; d = 0 on k[x], a = (x) | I = A; singular point a non-smooth blow-up point; I⁰ = k loses the support | d ≥ 1 needed | none |
| 6.1–6.3 | ℙ¹; doubled origin; {0}, {0, ∞}; blow-up of the origin | charts k[x], k[x⁻¹]; two centres of k[x] at (x); compatible over k[x, x⁻¹]; stalks are the local localisations of two charts | separatedness used where needed | none |
| 7.1, 7.2 | a = (x, y), B = {(x, y²)}; B = {(x)} | c = (x², xy², xy, y³), V = {0}; c = (x², xy), V = V(x) | hypothesis V(b) ⊆ V(a) needed | none |
| 8.1 with its sentence on perfectness (changed in round 1) | cuspidal cubic; k = 𝔽_p(t) | ℙ¹ → X; (R)_k false, implication empty, each step holds over any field | sentence true | none |
| 8.2 | identity of ℙ¹; conic; n = 0; O on ℙ¹ | O(1); O(2); O_X; a map to P(V) with O(1) ↦ O is constant | holds by the definition of AlgebraicModuliForArithmeticGeometry §1.4 | none |
| images along flat monomorphisms | 𝔸¹ ∖ {0} ⊆ 𝔸¹ against the origin | image 𝔸¹, base change a point, image of the base change empty | flatness needed | none |
| 9.1, 9.2(a) | j = id; g = id; X = ∅ | Y = Z; Z = X; empty square | hold | none |
| 9.2(c) | ℙ¹ × ℙ¹; B = Spec k; X = Spec 𝔽_(p²)(t) | 2 = 1 + 1; Y ≅ X, dim Y = dim X; idempotent in 𝔽_(p²) ⊗ 𝔽_(p²) | each hypothesis needed; `GeometricallyConnected.comp` asks the two universally open morphisms the route supplies | none |
| 9.3 | K = k; cusp with k[[t]] | Spec k; (f, [1 : t]) proper immersion, so closed | hold | none |
| 9.4 | X projective; 𝔸¹; torus; U = ∅ | a = ⊤; {∞}; {0, ∞}; X = ∅ | as Jan16, Definition 4.18; C01 for the locator of the intersection condition | C01 |
| Conventions, strongly quasi-projective (changed in round 1) | I = ∅; 𝔸¹ → Spec k | X = ∅ on both sides; (f, [1 : t]) quasi-compact immersion | agree | none |
| *Nearby objects*, §7.15 (changed in round 1) | a = (x²y³) on 𝔸²_ℚ | strictly monomial everywhere, centre empty there; (R)_k takes I = (xy), Cartier, identity | sentences true | none |
| §0.32 | squaring map; closed point of 𝔸¹ | x ↦ x² not onto; k[x] at (x) → k not injective | both hypotheses needed | none |
| §4.26 (a)–(d) | (y² − x³); xy(x + y); 𝔸² with (x²y); V(x) with (x, y); node; 𝔸¹, D = {0, 1}; V(I) through z with one branch | not monomial; three primes against dimension 2; t₁²t₂; (x, y) not principal; I(C)_z prime but in m²; one component per irreducible component; a component through z is one minimal prime of I_z | hold; in (d) the exponent is the order at the generic point of the component | none |
| §0.5 (a)–(c) | ℙ¹; doubled origin | one centre; two | hold; C02 for the name | C02 |
| §2.6 (a)–(f) | (x, y); order valuation ring; M²; A at (x); M = A + A·(y/x) | charts k[x, y/x], k[x/y, y]; dimension 1 against 2; chart at x² is k[x, y/x]; R·M = R and R = A_(x); y/x ∉ A_(x, y) | hold (f changed in round 1) | none |
| §6.8 | (x, y); g = (1 + x)⁻¹ | degree-2 part (x, y)²t²; R[Mt] = R[gt] | hold | none |
| §6.9 (a), (a′), (b) | k[ε]/(ε²); (x², y²); (x, y); s = 2, m = 2 | (𝔦^(d+1) : 𝔦) = (ε) ≠ 0 = 𝔦^d; x^(2d−1)y integral, not in 𝔦^d; chart at x² is k[x, x⁻¹, y]; 3 factors from 2 generators | hold (a′ changed in round 1); route of (a): H_n = 0 for n ≥ D + c, Artin–Rees shift c′, N = D + c + c′ | none |
| §10.4 (a), (b) | k[x], M = (x), S = {xⁿ}; k[x, y], M = y⁻¹(x, y); quadric cone | both sides k[x, x⁻¹]; (A : M) = yA, double colon y⁻¹A; (A : M) = (y, z), v(x/y) = −1 | hold (route changed in round 1) | none |
| §2.9 (a)–(e) | ⊔ ℙⁿ_k over ⊔ Spec k; 𝔸¹; I = ∅ | projective in Tau Ceti's sense (a finite-type module, opened), no bound on n; not proper; X = ∅ | hold | none |

### Supplier citations

All sections of the README are new.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1, 5.6, 7.1, Conventions | IntegralClosureOfIdealsAndReductions §1.1 | main | yes | integral closure of an ideal |
| 2.1, 7.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main | yes | closure commutes with localisation; closedness is local |
| 5.2 | IntegralClosureOfIdealsAndReductionsPartII Layer 10 (§10.4) | unit; Layer 10 on main ends at §10.3 | yes | clauses (a), (b) |
| 5.3 | IntegralClosureOfIdealsAndReductionsPartII Layer 6 (§6.8) | unit; Layer 6 on main ends at §6.7 | yes | grading and polynomial form |
| 5.6 | IntegralClosureOfIdealsAndReductionsPartII Layer 6 (§6.9) | unit | yes | clause (b), through (a′) |
| 1.1, 2.3, 3.3, 7.1, 7.2, 9.4 | SchemeAndStackFoundations Layer 4 (§4.26) | unit; Layer 4 on main ends at §4.25 | yes | clauses (a)–(d) |
| 9.1, 9.2 | SchemeAndStackFoundations Layer 0 (§0.32) | unit; Layer 0 on main ends at §0.31 | yes | C04 |
| 9.2 | SchemeAndStackFoundations §0.8 | main | yes | flatness over Dedekind bases |
| 9.2 | SchemeAndStackFoundations §4.9 | main | yes | formal functions and Stein factorisation, with Zariski's connectedness theorem |
| 6.1, 6.2, 6.3, 7.1 | LocalUniformization Layer 0 (§0.5) | unit; Layer 0 on main ends at §0.4 | yes | C02 |
| 3.3, 5.5, 5.6, 6.3, 7.1 | LocalUniformization Layer 2 (§2.6) | unit; Layer 2 on main ends at §2.5 | yes | clauses (a)–(f) |
| 8.1, 8.2, 9.1, 9.2, 9.3, 9.4 | StableReduction Layer 2 (§2.9) | unit; Layer 2 on main ends at §2.8 | yes | clauses (a)–(e) |
| 8.2 | StableReduction §2.5 | main | yes | relative Proj and its base change |
| 8.2 | AlgebraicModuliForArithmeticGeometry §1.1 | main | yes | P_S(E), O(1), base change |
| 8.2 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | relative very ampleness by an immersion into P_S(E) |
| *Nearby objects* | ResolutionOfSingularitiesCharacteristicZero §5.1 | main | yes | principalisation by smooth blow-ups |
| *Nearby objects* | ResolutionOfSingularitiesCharacteristicZero §5.5 | main | yes | lifting of local isomorphisms |
| *Nearby objects* | ResolutionOfSingularitiesCharacteristicZero §§6.1, 6.2 | main | yes | projective closure; SNC compactification; N01 |
| *Nearby objects* | ResolutionOfSingularitiesCharacteristicZero §7.15 | main | yes | one-blow-up semi-strict principalisation |
| *Nearby objects* | AdicCoefficientsAndComparisonsPartII §§0.11, 0.12 | main | yes | surfaces; threefolds in the proper sense |
| *Nearby objects*, Downstream | LogicAndDefinabilityInNumberTheoryPartII, Conventions and §1.3b | main | yes | RS(𝔽₂) is Jannsen's Definition 4.18 at L = 𝔽₂, both clauses as 9.4 has them |
| *Nearby objects* | SchemeAndStackFoundations §4.19 | main | yes | de Jong's alterations |
| unit §6.8 | IntegralClosureOfIdealsAndReductionsPartII §6.3 | main | yes | multi-Rees algebras of ideals |
| unit §6.9 | IntegralClosureOfIdealsAndReductions §1.1 | main | yes | integrally closed ideal |
| unit §4.26 | SchemeAndStackFoundations §4.17 | main | yes | strict normal crossings divisors |
| units §0.5, §2.6 | LocalUniformization §§0.1, 2.1 | main | yes | domination; local blow-ups along an ideal are localisations of a chart |
| unit §2.9 | StableReduction §2.5 | main | yes | relative Proj |

### Filed text

| filed section (board issue 40622) | where | status |
|---|---|---|
| §1 | 2.1–2.3; unit §4.26 | reworded; the blow-up is Tau Ceti's, identified with the filed one by 2.2(a); (R) is the conjunction of (R)_k over perfect fields of positive characteristic, said in 2.3 |
| §2 | unit §2.9; 8.2; Conventions | moved; cited: Tau Ceti `IsProjectiveOver` for projectivity over a ring |
| §3 | 8.1 | same statement; the twist theorem cited: Tau Ceti `eventually_isAmple_mul_pullback_pow` |
| §4(a)–(h) | 9.1(a), 9.1(b), 9.2(a), 9.2(b), 9.2(c), 9.3(a), 9.4(c), 9.3(b) | reworded |
| §5 | 3.1–3.3, 4.1, 5.1; unit §2.6 | moved; the clause restored in round 1 is (f) |
| §6 | 4.2 | same; status carried in *Comparison with the source* |
| §7 | 5.2–5.5 and step 1 of 5.6; units §6.8, §10.4 | reworded; its statement is the first conjunct of 5.6 |
| §8 | 5.6; unit §6.9 | reworded; the filed clause (a) is (a′) |
| §9 | 6.1–6.3; 2.2; unit §0.5 | reworded; gluing cited: Tau Ceti `existsUnique_comap_ι_eq` |
| §10 | 7.1 | same |
| §11 | 7.2; unit §4.26 (c) | same |
| §12 | *Where the characteristic enters*; *Nearby objects*; 8.1 | carried, (e) since round 1 |
| §13 | *Downstream consumers* | moved; C03 |

Filed text: 13 sections compared; departures: none

## Not verifiable

- GAR_k, and the source's closed terms for it and for (R)_k: nothing was built by anyone on this board, and no refereed text states them. The README asserts none of them; its theorems are implications, and those were checked.
- The filed status "proved in the collection's Lean development": the statements were found at their locators with proof terms (`supported_log_resolution`, `affine_resolution`, `Available`, `smooth_compactify`, `lift_valuation`, `projective_of_blowup`, opened here); the import closure was not followed.
- The clause-by-clause match of (R) of DivisorClassesOnSurfacesOverFiniteFields with 2.3: that roadmap has no README anywhere this pass could read (C03).
- Whether the cited modules of the source belong to what the maintainers' decision describes as "tensor geometry and what is built on it": the cached module tree of the source has no folder of that name, and the three modules opened for this (Resolution/Supported, Resolution/Graded/AffineResolution, FunctionFieldBSD/Resolution/Instance) import only Mathlib and modules of its Resolution, Smooth, CommonField, FunctionFieldBSD/Resolution and Transcendence/Geo folders. The `Scope:` line is carried from round 1 as it stood.
- The locators into OAI26lib other than the 25 declarations named above were not reopened in this pass; round 1 found each declaration in the module named.
- Elaboration at this head: no Lean was run here. The comparison of signatures rests on the elaborated types of the file as it stands.
- The venue of Jan16 (Annals of Mathematics 183): read as arXiv v2 only.

## Source issues

- none

## For the human reviewers

- Licence: `LogResolutionByOneBlowup`, `IsLogResolution`, `IsIntegrallyClosedIdealSheaf`, `GAR`, `Resolves`, `IsGrading`, `IsFiniteHomogeneousSpan` and `exists_curve_model` follow, conjunct for conjunct, declarations of github.com/openai/math (RES/Statement.lean, RES/Graded, FFR/Curve.lean), Apache-2.0, under other names.
- Licence: the copy of OAI26lib is recorded as `author-page`; the repository's LICENSE has an unfilled copyright placeholder, as the filed text notes.
- Not tested: OAI26lib has the largest share of the locators; 12 of its files were opened in this pass and 39 in round 1; wording and arrangement were compared with those only.
- C04: this package and the open revision of SchemeAndStackFoundations both add a §0.32; whichever merges second renumbers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1005c6b43e3634b26c5b4507bd0edd9cabf029ed", "job": "RT-ResolutionInPositiveCharacteristic~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
