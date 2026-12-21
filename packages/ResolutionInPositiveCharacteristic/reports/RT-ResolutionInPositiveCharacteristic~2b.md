<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41400#issuecomment-7924399532 -->
Red team round 2 pass b (claude) of 1005c6b

Verdict: accepted

**Source independence:** 11 passages compared with 3 sources (OAI26lib in 9 of its modules, Jan16, Stacks), none shared beyond formulas, declaration names and definitions that can be written in one way; largest share OAI26lib, 41 of the README's 49 source citations (Jan16 2, Stacks 6); contents compared with OAI26lib's arrangement in folders (Resolution: Statement, Supported, Principalization, NormalCrossings, Graded, Atlas; FunctionFieldBSD/Resolution; Blowup; CommonField; LocalAlgebra): independent. Layers 3–4, 5 and 6 each gather modules of several folders, eight subjects are moved to suppliers, and the order 3 → 4 → 5 → 6 → 7 → 8 → 9 is forced by the needs lines (4.2 needs 3.3; 5.6 needs 4.2; 6.3 needs 3.3; 7.1 needs 5.6 and 6.3; 8.1 needs 2.3; 9.1 needs 8.1).

**Research link:** (RS)_k of 9.4 is the resolution hypothesis of Jannsen (arXiv 2009, Annals 2016), Definition 4.18, which his Theorem 4.19 on Kato complexes assumes; LogicAndDefinabilityInNumberTheoryPartII takes it over 𝔽₂. Rests on Jan16, read here, and on the README's Downstream consumers.

**Scope:** in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions") meets the tests of published and personal mathematics and of importance for 7.2, 8.1, 9.1–9.3 and 9.4(c): each is a declaration of github.com/openai/math, read at commit 25d68c0. Field: algebraic geometry. (RS)_k: Jannsen, Annals of Mathematics 183 (2016), read as arXiv v2. Lowest rung: Tau Ceti's blow-ups.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; four small corrections and three format notes, none blocking. Every finding of the first round is repaired at this head (one repair left the README's contract line a hypothesis behind the unit it describes: C04). The second pass found no false statement, Check, route or Lean signature in the 26 sections, the eight supplier units and the 35 declarations; the new remarks concern a sentence about the planned consumer, a clash of vocabulary inside one supplier, and a locator.

Source independence: 11 passages compared with 3 sources (OAI26lib in 9 of its modules, Jan16, Stacks), none shared beyond formulas, declaration names and definitions that can be written in one way; largest share OAI26lib, 41 of the README's 49 source citations (Jan16 2, Stacks 6); contents compared with OAI26lib's arrangement in folders (Resolution: Statement, Supported, Principalization, NormalCrossings, Graded, Atlas; FunctionFieldBSD/Resolution; Blowup; CommonField; LocalAlgebra): independent. Layers 3–4, 5 and 6 each gather modules of several folders, eight subjects are moved to suppliers, and the order 3 → 4 → 5 → 6 → 7 → 8 → 9 is forced by the needs lines (4.2 needs 3.3; 5.6 needs 4.2; 6.3 needs 3.3; 7.1 needs 5.6 and 6.3; 8.1 needs 2.3; 9.1 needs 8.1).

Research link: (RS)_k of 9.4 is the resolution hypothesis of Jannsen (arXiv 2009, Annals 2016), Definition 4.18, which his Theorem 4.19 on Kato complexes assumes; LogicAndDefinabilityInNumberTheoryPartII takes it over 𝔽₂. Rests on Jan16, read here, and on the README's Downstream consumers.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions") meets the tests of published and personal mathematics and of importance for 7.2, 8.1, 9.1–9.3 and 9.4(c): each is a declaration of github.com/openai/math, read at commit 25d68c0. Field: algebraic geometry. (RS)_k: Jannsen, Annals of Mathematics 183 (2016), read as arXiv v2. Lowest rung: Tau Ceti's blow-ups.

## The findings of the first round, at this head

Each was opened at this head; the instance that refuted the original was recomputed on the repaired text.

- **F01 of pass b (the unit on fractional colons cited a lemma about colons inside the ring): repaired in the unit.** The route of (a) in `additions/colons-localisation-factorial.md` now reads "(a): `⊆` is clear; if `M = A·m₁ + ⋯ + A·m_r` and `x·mᵢ ∈ S⁻¹A` for every `i`, a common `s ∈ S` has `s·x·mᵢ ∈ A`", and the *Needs:* line names `Submodule.mem_div_iff_forall_mul_mem`, `IsLocalization`, `IsFractionRing`, `UniqueFactorizationMonoid` only. On A = k[x], M = (x), S = {xⁿ}: (A : M) = x⁻¹A, both sides of (a) are k[x, x⁻¹]. The repair also added "with `0 ∉ S`" to (a); the README's contract line for the same section did not follow (C04).
- **F01 of pass a and item 1 of F02 of pass b (the filed clause on blow-up points over which M ⊆ A is a unit): repaired.** The unit `additions/blowup-points-of-submodules.md` has "(f) if `M ⊆ A` and `R·M = R` for a blow-up point `R` of `M` over `A`, then `R` is the localization of `A` at the prime `m_R ∩ A`", with its route and two Checks; the README's contract line for LocalUniformization §2.6 carries (f), and the Checks "The unit span" of 4.2 and "Unit marking" of 5.6 cite "(b) and (f)". Route recomputed: g ∈ M ⊆ A is a unit of R, so g ∉ 𝔭 = m_R ∩ A; an element a/s of A_𝔭 that is a unit of R has a ∉ 𝔭; minimality gives R ⊆ A_𝔭 ⊆ R. On A = k[x, y], M = (x, y): R = A_(x) has R·M = R and is a localisation of A; for M = A + A·(y/x) the point k[x, y/x] at (x, y/x) has R·M = R and y/x ∉ A_(x, y), so M ⊆ A is needed.
- **Item 2 of F02 of pass b (the filed form of the stability statement): repaired.** `additions/stable-large-powers.md` has "(a′) with `A`, `𝔦` and `N` as in (a), let `d ≥ N` and `x ∈ A`; if every member `g` of some generating set of `𝔦` has `g^m·x ∈ 𝔦^{d+m}` for some `m ≥ 0`, then `x ∈ 𝔦^d`", (b) ends "by (a′)", and the contract line lists (a′). Count recomputed: with s generators and one m ≥ 1, a product of s(m − 1) + 1 generators contains some g_i^m, the other s(m − 1) + 1 − m factors lie in that power of 𝔦, so 𝔦^(s(m−1)+1)·x ⊆ 𝔦^(d+s(m−1)+1) and (a) applies. In k[ε]/(ε²), d = 2, g = x = ε: g·x = 0 ∈ 𝔦³ and x ∉ 𝔦² = 0, so the nonzerodivisor is needed.
- **F02 of pass a and item 3 of F02 of pass b (the comparison with the one-blow-up form in characteristic zero): repaired.** *Nearby objects* now cites ResolutionOfSingularitiesCharacteristicZero §§5.1 and 5.5 at its two claims and says of §7.15: "on a regular Noetherian quasi-excellent ℚ-scheme, one blow-up whose centre avoids the locus where the pair is already strictly monomial makes the ideal invertible and étale-locally a monomial in a regular system of parameters". I opened §7.15 on main: its third paragraph proves exactly this ("semi-strict principalization in one blowup"), and §§5.1, 5.5, 6.1, 6.2 exist under those numbers.
- **Small corrections and notes of the first round.** C03 of pass a and C01 of pass b: "A planned Part II of this roadmap … would have GAR_k … as its subject; no roadmap of the library proves GAR_k" (applied). C04 of pass a: the needs line of 5.3 names `Algebra.instFormallySmoothMvPolynomial` (the instance is in `Mathlib/RingTheory/Smooth/Basic.lean`, in the namespace `Algebra`), and those of 5.6 and 7.1 name IntegralClosureOfIdealsAndReductions §1.1 (applied). C05 of pass a: 8.1 says "The route uses no perfectness of k" (applied; true, since `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` and `isProjectiveOver_blowup` have no perfectness hypothesis). C02 of pass b: the unsourced sentence on the literature is replaced by what main records (applied). C03 of pass b: Conventions identify the source's strongly quasi-projective morphisms with the H-quasi-projective ones (applied; checked against the source's definition, an immersion `(f, g)` with `f` quasi-compact). C04 of pass b, C05 of pass b, N01 of pass a, N02 of pass a with N01 of pass b, the question on 4.2: applied. C02 of pass a with N03 of pass b (needs lines that cite a supplier layer): left for the port with a reason that holds, the sections not being in the suppliers yet; not raised again. C01 of pass a with C06 of pass b: N03 below.
- **No repair introduced an error.** The added Check "Smooth X" of 2.3, the sentence on perfectness in 8.1, the new gloss of 4.2 ("the affine case of 7.1 without its clause on integrally closed powers") and the new sentence of Conventions were each recomputed (table below).

## C01 — The Summary says the planned consumer takes (R)_k as an input of its second end goal; the board's plan for that roadmap takes it for no headline

A reader of the Summary (line 3: "That roadmap takes (R)_k below as its input for the second, and the weaker form (R₀)_k behind both") expects DivisorClassesOnSurfacesOverFiniteFields to state its function-field theorem given (R)_k. That roadmap is not on main; on the board, `packages/DivisorClassesOnSurfacesOverFiniteFields/target.md` (its item G3 and its list "R. Records") plans (R) and (R) ⇒ (R₀) as records of the source's formal route which "no headline takes … as hypotheses", the function-field statements being given another input. The filed text (board issue 40622, "Why it matters") says the weaker thing: the log resolution statement is the input named for the second goal, and in the source collection's formal proofs the weaker form is used behind both. The last bullet of *Downstream consumers* already has the right wording ("inputs of the formal route to its function-field statement").

The smallest change keeps the two end goals and says whose route uses the statement: "In the source's formal route, (R)_k below is the input named for the second, and the weaker form (R₀)_k is used behind both." The clause-by-clause description of that roadmap's (R) in *Downstream consumers* (line 813) is in the present tense about a text that does not exist yet; "would record" would do.

## C02 — The unit added to LocalUniformization as §0.5 calls a point a centre, where that roadmap's Conventions call a morphism a centre and its image the centre point

A reader of LocalUniformization who meets §0.5 after the Conventions finds one word with two meanings. The Conventions of LocalUniformization on main ("Centres on schemes") say: on an integral scheme X, a centre of V is a morphism c : Spec V → X restricting to the generic point (`IsCentre V c`), "the *centre point* is the image of the closed point", and "a centre is unique when X is separated". The unit `additions/centres-of-local-subrings.md` defines, for a local subring T of K, "a *centre* of T on X is a point x such that T dominates O_{X,x}": for T = V this is the supplier's centre point, and (b) is the supplier's uniqueness sentence extended from valuation rings to local subrings. Nothing in the unit is false.

One sentence in the unit would join the two: "For T a valuation ring these are the centre points of the centres of the Conventions, and (b) is their uniqueness on a separated X." Or the unit would say "centre point" throughout, and the README's 6.1 and 6.3 with it.

## C03 — The condition on ν-fold intersections is not in Jannsen's Definition 4.18 but in his §2

Step 7 of the route of 9.4 (line 791) ends "which is the condition of Jan16, Definition 4.18". Definition 4.18 (printed pp. 39–40; Jan16 lines 1889–1897) uses the words "simple normal crossing divisor" and does not say what they mean; the condition the step verifies (irreducible components smooth, every ν-fold intersection empty or smooth of pure codimension ν) is recalled in §2, after the condition RS2(U) (printed p. 14; Jan16 lines 639–644). A reader who opens Definition 4.18 to compare does not find it. Write "the condition Jan16 recalls in §2 (p. 14) for the simple normal crossings of Definition 4.18", and add "§2, p. 14" to the Jan16 entry of the References.

## C04 — The README's contract line for the unit on fractional colons lacks the hypothesis 0 ∉ S that the unit now has

After the repair of the first round, (a) of `additions/colons-localisation-factorial.md` reads "for a multiplicative set `S ⊆ A` with `0 ∉ S` and `M` finitely generated"; the README's line for IntegralClosureOfIdealsAndReductionsPartII §10.4 under *Exact supplier contracts* (line 920) still reads "(a) for a multiplicative set S ⊆ A and M finitely generated". For 0 ∈ S the ring S⁻¹A is zero and is no subring of K, so the equality of subsets of K that (a) states has no meaning; the use in 5.2 (steps 3 and 5) localises at a prime, where 0 ∉ S. Add "with 0 ∉ S" to the contract line, so that the README and the unit state the same thing.

## N01 — (RS2)_k in 9.4 does not say that the open immersion is over k

The README's (RS2)_k (line 768) asks for "an open immersion U → X into a scheme X smooth and projective over k"; the Lean `ResolutionHypothesis` asks `j ≫ X ↘ Spec (.of k) = π`, as 9.4(a) does in words ("over k"). Add "over k".

## N02 — Step 5 of 6.3 uses that the blow-up is proper, which its needs line does not name

"Y … is separated as Y → X is proper" rests on `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase_of_isLocallyNoetherian`; the needs line of 6.3 names the integrality and the isomorphism off the centre only (the declaration is reached through 2.2, in the paragraph after its route). Name it.

## N03 — Two adders of SchemeAndStackFoundations §0.32

This package and the open revision of SchemeAndStackFoundations that adds a section on G-rings both add §0.32 at the end of Layer 0: the second to merge renumbers its addition and its citations.

## Verified sound

Counts: 35 declarations of `Suggested.lean` read (23 definitions, 12 theorems), each against its README statement and its elaborated type; 26 README sections and 8 supplier units read whole; 39 locators verified (31 declarations of OAI26lib in 9 modules: RES/Statement.lean, AG/Blowup.lean, BL/LocalRings.lean, FFR/Curve.lean, FFR/Compactify.lean, FFR/Spec.lean, GEO/Proj/Defs.lean, RES/Graded/AffineResolution.lean, RES/Graded/Basic.lean; Jan16 Definition 4.18 at its printed pp. 39–40; the 7 Stacks tags: 01VM is Definition 39.1 on printed p. 86, 01VW Definition 41.1(2), 01W8 Definition 44.1, 01W9 and 01WC Lemmas 44.3 and 44.5 on p. 102, 01WE and 01WF Lemmas 44.7 and 44.8); 34 Checks recomputed (28 in the README, 6 in the units), none false, none vacuous; 27 supplier citations checked on main (table below); about 55 library names of the README and the units located at the pins, 22 of them opened and their hypotheses read.

Dependency check, as run:

    depcheck: 68 roadmaps, 249 edges, 0 problem(s)

Section check, as run:

    sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Policy. The pull request changes only `packages/ResolutionInPositiveCharacteristic/` (README, `Suggested.lean`, `additions.json`, the eight units, metadata, manifest, reports). No `set_option`, no `lemma`, no `sorry` in a definition, no gap, no "must provide", no pull-request number, no machine path and no `line N` of a source in the README, the Lean file or the units. No unit carries a record line; the only unit that cites a source (StableReduction §2.9, the Stacks tags) does so with locators the README's References give. All seven suppliers of the units and of the needs lines are on main; the units' ids (§§0.32, 4.26; 0.5, 2.6; 6.8, 6.9, 10.4; 2.9) are one past the last unit of their layers on main (§§0.31, 4.25; 0.4, 2.5; 6.7, 10.3; 2.8).

Headline theorems (README Summary): 7.2; 8.1; 9.1(a), 9.1(b), 9.2(a), 9.2(c), 9.3(a), 9.3(b), 9.4(c) given (R₀)_k; 9.4(a), 9.4(b) given (R)_k. All eleven are stated in `Suggested.lean`, each naming the roadmap's own objects; 9.2(b) is the case S = Spec K of 9.2(a) and is named in the docstring as not restated. Padding: none (no declaration restates a definition, mirrors a Check or treats a boundary case; `isReesChartBlowup_iff` needs the universal property and a gluing argument, and is what makes the Lean form of (R)_k the filed one).

Lean against README. No Lean was run in this pass; the comparison rests on the file and on the elaborated types as computed for this head, in which no declaration has lost a binder (`IsMonomialIdeal` keeps `[IsLocalRing R]`; the definitions of Layers 3–4 keep `{k K} [Field k] [Field K] [Algebra k K]`; every theorem carries `[PerfectField k]` in its own signature). `IsLogResolution` has the ten clauses of LR in the order of 2.3; `LogResolutionByOneBlowup` has `a ≠ ⊥`, regularity off `a.support`, `B : Finset` with supports in `a.support`, `I.support = a.support`, `a.support.compl` as U and `∀ n, 1 ≤ n`; `IsReesChartBlowup` has the square of Tau Ceti's `isPullback_blowupChart` (same four sides); `HasSNCMarks` is clause (d) of the unit for SchemeAndStackFoundations §4.26; `IsBlowupPoint` begins with `Submodule.span A M ≠ ⊥`; `GAR` quantifies K and J in the universe of k; `IsPullback i (𝟙 X) f j` and `IsPullback i f p g` have the sides of the squares of 9.1(b) and 9.2(a); `exists_snc_compactification` states the "in particular" form of 9.4(a), equivalent to SNC(Y ∖ X, ∅) on the regular Noetherian Y by (b) of the unit. `IsIntegralOverIdeal` has the body of the declaration of that name in `TauCetiRoadmap/IntegralClosureOfIdealsAndReductions/Suggested.lean`, in this roadmap's namespace; no fully qualified name of another roadmap is declared.

Ownership. Searched by object on main and at the open heads: H-projective morphisms (named in passing in K3SurfacesAndSymplecticBoundedness, in a Check; no owner), blow-up points, centres of local subrings of the function field (LocalUniformization has them for valuation rings in its Conventions: C02), flat monomorphisms and local rings (Mathlib has `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono` and the open-immersion theorem only), integrally closed ideal sheaves, log resolution with marked ideals, monomial ideals of regular local rings. No second owner. Projectivity over an affine base is Tau Ceti's `AlgebraicGeometry.Scheme.IsProjectiveOver`, which SchemeAndStackFoundations §4.19 also names; the README cites the declaration.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1, 5.6, 7.1, Conventions | IntegralClosureOfIdealsAndReductions §1.1 | main | yes | integral over an ideal and the closure as an ideal |
| 2.1, 7.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main | yes | "Localization and the reduced ring" |
| 5.2 | IntegralClosureOfIdealsAndReductionsPartII Layer 10 (§10.4) | unit; Layer 10 on main ends at §10.3 | yes | (a), (b); C04 |
| 5.3 | IntegralClosureOfIdealsAndReductionsPartII Layer 6 (§6.8) | unit; Layer 6 on main ends at §6.7 | yes | (a) grading, (b) polynomial form |
| 5.6 | IntegralClosureOfIdealsAndReductionsPartII Layer 6 (§6.9) | unit | yes | (b), through (a′) |
| 1.1, 2.3, 3.3, 7.1, 7.2, 9.4 | SchemeAndStackFoundations Layer 4 (§4.26) | unit; Layer 4 on main ends at §4.25 | yes | (a) in 1.1 and 3.3, (c) in 7.2, (b) and (d) in 2.3 and 9.4 |
| 9.1, 9.2 | SchemeAndStackFoundations Layer 0 (§0.32) | unit; Layer 0 on main ends at §0.31 | yes | N03 |
| 9.2 | SchemeAndStackFoundations §0.8 | main | yes | flatness over Dedekind bases |
| 9.2 | SchemeAndStackFoundations §4.9 | main | yes | formal functions, Stein factorisation, connectedness |
| 6.1, 6.2, 6.3, 7.1 | LocalUniformization Layer 0 (§0.5) | unit; Layer 0 on main ends at §0.4 | yes | (a)–(c); C02 |
| 3.3, 5.5, 5.6, 6.3, 7.1 | LocalUniformization Layer 2 (§2.6) | unit; Layer 2 on main ends at §2.5 | yes | (a)–(f) |
| 8.1, 8.2, 9.1, 9.2, 9.3, 9.4 | StableReduction Layer 2 (§2.9) | unit; Layer 2 on main ends at §2.8 | yes | (a)–(e) |
| 8.2 | StableReduction §2.5 | main | yes | relative Proj and projective morphisms |
| 8.2 | AlgebraicModuliForArithmeticGeometry §1.1 | main | yes | projective bundles and twists |
| 8.2 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | very ample relative to f: an immersion into P_S(E) over S with L ≅ i*O(1), E quasi-coherent |
| unit §0.5 | LocalUniformization §0.1 | main | yes | domination as the order of `LocalSubring` |
| unit §2.6 | LocalUniformization §2.1 | main | yes | local blow-ups |
| unit §6.8 | IntegralClosureOfIdealsAndReductionsPartII §6.3 | main | yes | extended and multi-Rees algebras |
| unit §6.9 | IntegralClosureOfIdealsAndReductions §1.1 | main | yes | integrally closed ideals |
| unit §4.26 | SchemeAndStackFoundations §4.17 | main | yes | strict normal crossings divisors |
| unit §2.9 | StableReduction §2.5 | main | yes | relative Proj, base change |
| Nearby objects | ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.5, 6.1, 6.2, 7.15 | main | yes | §7.15 read whole |
| Nearby objects | AdicCoefficientsAndComparisonsPartII §§0.11, 0.12 | main | yes | surfaces; threefolds in the proper sense |
| Nearby objects, Downstream | LogicAndDefinabilityInNumberTheoryPartII Conventions, §1.3b | main | yes | RS(𝔽₂) is Jannsen's Definition 4.18 at L = 𝔽₂; §1.3b is projective resolution of threefolds |
| Nearby objects | SchemeAndStackFoundations §4.19 | main | yes | de Jong's alterations |
| Scope | WeightedResolutionCharacteristicZero | main | not a supplier | named as the owner of characteristic zero only |
| Summary, Downstream | DivisorClassesOnSurfacesOverFiniteFields | board package, no README | not a supplier | C01 |

### The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 | exponents e, matrix (a_ij); ε(c) ∈ m; n = 0 | ∑ᵢ eᵢaᵢⱼ = eⱼ summed over j gives ∑ᵢ eᵢ(∑ⱼ aᵢⱼ) = ∑ᵢ eᵢ with row sums ≥ 1, so all row sums are 1; ψ(ε(a)) = ε(a), so (ψ(m)) = (m); 𝔞 = R′ | holds | none |
| `IsMonomialIdeal` | n = 0; the ideal 0 of a domain | span{1} = ⊤; a generator 0 has class 0, not independent | as the unit | none |
| 2.1, both Checks | (x², y²); (x, y)ⁿ | (xy)² ∈ I², xy ∉ I; ni + (d − i)·ord f ≤ d·ord f gives ord f ≥ n | hold | none |
| 2.2(a), (b), `isReesChartBlowup_iff` | X = ∅; I = ⊤; I = 0 on Spec k; T = k[x, y] at the origin | Y = ∅ on both sides; Proj R[t] = Spec R; Proj k = ∅ while 0 is principal; (x, y)T not principal, no lift | iff holds; I(U) ≠ 0 needed in (b) and present | none |
| 2.3, (R)_k | regular X, a = ⊤; y² = x^p − t over 𝔽_p(t); cusp; X = Spec k | I = ⊤, empty datum, divisor ⊤ with support ∅; m = (y) at y = 0 and 2y = p·x^(p−1) = 0; (t², t³)ⁿ = {ord ≥ 2n} (exponents 2n, 2n + 1 and all above occur); a = ⊤ forced | true; false over the imperfect field | none |
| 2.3, Check "Smooth X" (added) | X = 𝔸², a = (x², y²) | every local ring regular, so every a ≠ 0 is admitted; conclusion: f⁻¹a monomial along f⁻¹V(a) | holds given (R)_k | none |
| `HasSNCMarks` against SNC(D, M) | D = ∅; 𝔸¹ with D = {0, 1}, J = (x²(x − 1)); component ⊤; two equal components; infinite M | empty index, divisor ⊤; components (x), (x − 1); empty stratum, vacuous; stratum of codimension 1 ≠ 2, not transverse; J(V) = ∏(tᵢ)^eᵢ on any V where Eᵢ(V) = (tᵢ), the datum being finite | equivalent on regular Noetherian Y | none |
| 3.1 | k[x], M = span{x, x² + 1}; N = 0 | R·M = R; bx² + ax + b is constant only for a = b = 0; 0 principal | locality and nonzero needed | none |
| 3.3, Resolves | cusp with I = a and I = A·t² | support clause holds for both (t³ a unit of R makes t² one); charts k[t], k[t, t⁻¹] against A itself | I = a resolves, I = A·t² fails in the second clause only | none |
| 4.2 gloss (changed) | J = ∅, perfect k | support clause, regular blow-up points, monomial cut ideal: the conclusions of 7.1 on Spec A except the powers | exact | none |
| 5.1(a) | x in every B_𝔪·M | s·x ∈ M with s ∉ 𝔪, so {b : bx ∈ M} lies in no maximal ideal | holds | none |
| 5.2 | ℙ¹; i = j | D₀₁ = x·k[x], F₀₁ = x⁻¹·k[x]; D_ii = F_ii = A_i, 1 ∈ F_li, V_i ⊆ F_li | six clauses hold | none |
| 5.3 | clearing with B′ = k[x], b′ = (x²), d = x; steps 4, 5, 7 | xⁿ ∈ (x²) iff n ≥ 2; t ⊆ ε(a_l)R_l for every l gives S·b ⊆ S·ε(a_i), and t_δ(i)^(n+1)·h ∈ b gives the converse; b ⊆ B·(t_δ(i)) gives a unit t_δ(i) | holds | none |
| 5.4 | one chart, H = x·B | I = x²·k[x] with exponent 1; I′ = x·k[x] with exponent 0 | both are centres | none |
| 5.5(c) | T ∩ ε(K) for local T; retract | nonunits are m_T ∩ ε(K); `Algebra.FormallySmooth.of_split` with P = S, f = φ, g = ε gives R formally smooth | holds | none |
| 5.6 | cusp with a = A; exponent 0 | A_m is a blow-up point of every unit I, not regular; I⁰ = k loses the support | hypotheses needed | none |
| 6.1, 6.3 | T a local localisation of A_i ∨ A_j; minimality | T = (O_x)_𝔭 with 𝔭 = m_x; the lift of Spec S sends the closed point to y and the generic point to the generic point, so R ⊆ S | holds | none |
| 7.2 step 1 | a = (x, y), B = {(x, y²)}; B = {(x)} | c = (x², xy, y³), V = {0}; c = (x², xy), V = V(x) ≠ V(a) | hypothesis V(b) ⊆ V(a) needed | none |
| 8.1 | U = X; cuspidal cubic; imperfect k | a = ⊤; ℙ¹ → X; no step uses perfectness | holds | none |
| 8.2 | O on ℙ¹; conic; n = 0 | V ⊗ O → O factors through V → k, a constant map; O(2); O_X | holds by the definition cited | none |
| `IsHProjective`, unit §2.9 (c) | M finite over a ring R; M = 0 | R^(n+1) → M gives Proj Sym M ⊆ ℙⁿ_R; Proj R = ∅ | H-projective over Spec R iff `IsProjectiveOver R`, over every ring | none |
| Conventions, strongly quasi-projective (added) | I = ∅; pr separated and quasi-compact | X = ∅ on both sides; (f, g) quasi-compact iff f is | agree | none |
| 9.1(b), 9.2(a) | j through U; pasting | Y ×_Z X = f⁻¹(U) ×_U X = X; Y ×_B S = Y ×_Z (Z ×_B S) = Y ×_Z X | hold | none |
| 9.2(c), `exists_curve_model` | B = ℙ¹, X = ℙ¹_K; B = Spec k; X = Spec 𝔽_(p²)(t); h ∉ O_B,b | 2 = 1 + 1; Y ≅ X; idempotent in 𝔽_(p²) ⊗ 𝔽_(p²); h⁻¹ ∈ m_b ⊆ m_y and h ∈ O_Y,y give 1 ∈ m_y | holds; hypotheses needed | none |
| 9.3 | K = S⁻¹A′; cusp with k[[t]] | K = S̄⁻¹A with A the image of A′, Frac A = K; (f, [1 : t]) a closed immersion | hold | none |
| `ResolutionHypothesis`, 9.4 | X′ = ∅ in (RS1); U = ∅; U not dense in X | U dense and nonempty forces f⁻¹(U) ≠ ∅; X = ∅; a whole component is no strict normal crossings support | no trivial witness; as Jan16, Definition 4.18 | C03, N01 |
| unit §6.9 (a), (a′), (b) | k[ε]/(ε²); (x², y²); chart of (x, y) at x² | (0 : ε) = (ε) ≠ 0; x^(2d−1)y integral over 𝔦^d, not in it; k[x, x⁻¹, y] | hold | none |
| unit §10.4 | k[x], M = (x), S = {xⁿ}; k[x, y], M = y⁻¹(x, y); 0 ∈ S | k[x, x⁻¹] on both sides; (A : M) = yA; S⁻¹A = 0 | holds with 0 ∉ S | C04 |
| unit §2.6 (b), (f) | S·M = S·h dominated by a localisation R of A[M/g] | g/h ∈ S and h/g ∈ R, so g/h is a unit of S and M/g ⊆ S | hold | none |
| unit §0.5 | doubled origin; T a valuation ring | two centres; the supplier's centre point | holds | C02 |
| unit §0.32 | x ↦ x²; closed point | not onto; not injective | both hypotheses needed | none |

Filed text: 13 sections compared; departures: none.

## Not verifiable

- The modules of OAI26lib that the README cites and this pass did not open (all of RES/Atlas, RES/Supported.lean, RES/Principalization.lean, RES/NormalCrossings.lean, CF, LA, IC, the rest of BL and of FFR): their declaration names are taken from the README and from the first round, which found each in its module. The routes were recomputed from the README's own steps and do not depend on them.
- Elaboration of `Suggested.lean` and of the units' statements: no Lean was run in this pass.
- That Lean accepts the source's terms for GAR_k and (R)_k: nothing was built by anyone on this board, and the README asserts neither.
- The venue of Jan16 (Annals of Mathematics 183 (2016)): taken from the manifest; the text read is arXiv v2.
- What DivisorClassesOnSurfacesOverFiniteFields states: it has no README, on main or on the board; only its target text on the board was read (C01).

## Questions for the author

- The supplier units carry no Lean declarations, and LocalUniformization, StableReduction, SchemeAndStackFoundations and IntegralClosureOfIdealsAndReductionsPartII each have a `Suggested.lean`. None of the eight units is a headline of its supplier, so I read this as right; is it meant?

## Source issues

- none

## For the human reviewers

- Licence: `IsLogResolution`, `LogResolutionByOneBlowup`, `IsIntegrallyClosedIdealSheaf`, `IsGrading`, `IsFiniteHomogeneousSpan`, `IsSmoothOff`, `Resolves`, `GAR` and `exists_curve_model` follow, conjunct for conjunct, declarations of github.com/openai/math (RES/Statement.lean, RES/Graded/Basic.lean, FFR/Curve.lean), Apache-2.0, under other names.
- Licence: the manifest records the copy of OAI26lib as `author-page`; the filed text notes that the repository's LICENSE has an unfilled copyright placeholder.
- Not tested: OAI26lib has the largest share of the locators; 9 of its modules were read in this pass, so wording was compared with those only.
- N03: this package and an open revision of SchemeAndStackFoundations both add §0.32; a maintainer may want to fix which merges first.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1005c6b43e3634b26c5b4507bd0edd9cabf029ed", "job": "RT-ResolutionInPositiveCharacteristic~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
