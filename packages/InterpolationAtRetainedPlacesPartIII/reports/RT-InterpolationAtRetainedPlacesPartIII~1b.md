<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46658#issuecomment-8098495691 -->
Red team round 1 pass b (claude) of 2a5be24

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources (the nine comparison lines, 3.11(f), 3.11 Check 1 and the docstring's premiere), none shared beyond a hypothesis list of seven words; largest share OAI26lib, 28 of 28 Locators lines; contents compared with OAI26lib only through the folder list of the manifest (one of its files is readable here): Layers 2, 4 and 5 have the scope of its folders Arrow, Ambient/Acoustics and Ambient/Gallery, the layering is the filed text's, and the order is forced by the needs 2.10 → 1.2, 3.11 → 1.2 and 2.6, 5.20 → 4.17 and 5.24 → 3.11.

**Research link:** Delivered (3.11(f)) is the formal counterpart of the statement side of Theorem 15.1 of OpenAI (2026), Finiteness of Tate–Shafarevich groups, and 4.14 of the entropy bound of its Theorem 8.19; the collection's formal derivations on zeros and ranks of elliptic L-functions and on Ш apply them. Rests on the README Summary and on OAI26TSF as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance and fit: the three headlines are carried by openai/math, lean/OAI (Ambient/Delivered.lean read; the rest by the README's locators), with unrefereed preprints OAI26TSF and OAI26BSD. Field: number theory, mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The still bound 4.15(c) is stated without the prime number theorem but its route applies 4.14, which assumes it, and the filed sentence saying where that hypothesis is supplied is not carried

   A reader who follows the route of 4.15(c) (line 512: "Otherwise apply 4.14 with η = ε …") is left with an undischarged hypothesis: 4.14 (line 470) assumes "PrismAPI, WAPI and the qualitative prime number theorem", while 4.15(c) (line 505) is stated "Under PrismAPI, WAPI and Laws of the setup of the theater" only, with status "T1 given 4.14". Nothing in the route, in the *Needs:* line of 4.15 (line 515) or in its Dependencies sentence (line 673) says where the prime number theorem comes from; the Mathlib names for it stand only on the *Needs:* line of 4.14, marked "for 4.14′ only". The same hole is inherited by 4.16(d), 4.18(d) and 4.19, which are stated under PrismAPI, WAPI and Laws and reach 4.14 only through 4.15(c).

   The filed text settles this and the package dropped it: in the filed text of board issue 41810, the paragraph "What the statuses mean" says that the qualitative prime number theorem is "a hypothesis of §14, supplied by its closed term inside the proof of §15(c) and through it §§16(d), 18(d), 19". The README carries the first half (Conventions, line 36; 4.14) and not the second; this is a departure from the filed text as well as a gap in a route marked T1.

   The statement of 4.15(c) is true as written, because the hypothesis is a theorem: `Chebyshev.isEquivalent_theta_id` is in the pinned Mathlib (Mathlib/NumberTheory/LSeries/WeakPNT.lean), and composing it with `Real.tendsto_exp_atTop` by `Asymptotics.IsEquivalent.comp_tendsto` gives θ(e^t) − e^t = o(e^t), as Conventions says. Smallest repair: in the route of 4.15(c) add "the qualitative prime number theorem that 4.14 assumes is supplied from Mathlib (Conventions)"; add the three Mathlib names to the *Needs:* line of 4.15 and to its Dependencies sentence; and restore the filed sentence in the Conventions bullet on PrismAPI, WAPI and the prime number theorem ("it is a hypothesis of 4.14 and 4.28(b) only; 4.15(c) supplies it, and through 4.15(c) so do 4.16(d), 4.18(d) and 4.19"). Tested on the instance: with that sentence the route of 4.15(c) has every hypothesis of 4.14 (K Galois from the theater, Laws, PrismAPI, WAPI, the prime number theorem, e separated by 4.15(b), 0 < ε ≤ 1/4 by 4.13(a)–(b), B ≥ 0, w = N² ≥ 1, and the three inequalities by 4.13(c)–(d) and 4.15(b)).

One finding (P2), five small corrections and two format notes. The finding is a one-sentence repair. No stated result was found false: every identity, inequality and Check that can be computed was recomputed (table under Verified sound), and every cited supplier section was opened where a text of the supplier exists.

## C01 — The sentence "Every theorem of 1.1–5.26 has a declaration with a closed term at its locator" covers a statement the package itself added

Conventions, line 35, gives every theorem of 1.1–5.26 the status "has a declaration with a closed term at its locator", and lists as "written here" only 2.29, 4.28, the primed clauses, the Checks and the worked values. The third bullet of 1.1(a) (line 69: table(A) is the image of (R(A_ij)) under `Matrix.compAlgEquiv`), with "table(A) = table(coeff A)" in the first bullet, is not in the filed §1, has no name in the Locators line of 1.1 (line 82), and the package's own report lists "the Mathlib form of the integer table (1.1(a))" among the additions. The statement is true (recomputed below on ℚ(i)); only its status sentence is off. Add "the Mathlib form of the table in 1.1(a)" to the list of what is written here.

## C02 — The numbering sentences for Parts I and II of the family leave out sections those roadmaps have

Conventions, line 32, says InterpolationAtRetainedPlaces numbers its sections "1.1–1.4, 2.5–2.11, 3.12–3.14, 4.15, 5.16–5.19 and 6.20–6.21" and Part II "1.1–1.9, 2.10–2.15, 3.16–3.19, 4.20–4.27 and 5.28–5.34". The accepted design of InterpolationAtRetainedPlaces has a section 5.22 after 5.19, and that of InterpolationAtRetainedPlacesPartII has 5.35 and 5.36 after 5.34 (its 5.29 names 5.36 as the stock theorem). No citation is affected (every cited id exists), but a reader who checks an id against these ranges is misled. Say "5.16–5.19 and 5.22" and "5.28–5.36", or drop the ranges.

## C03 — In 4.16 "Rows" and "rows" are two different index sets and nothing says so

The route of 4.16(a) (line 540) says "the lanes of the stage are Pad × Rows with ratio pad": there Rows = L × Arch K, of cardinality rods (InterpolationAtRetainedPlacesPartII §1.2(a)). The same section defines RowLabel(r) = r × rows (line 527) and its Check sums "Σ_rows mass(site(i, c)) = 2N·ω(c)" (line 554): there rows = Fin 2N, the rows of the stage of SimultaneousArithmeticRealization §2.8. The computation is right only when the two are kept apart (W = (#(Pad × Rows)/pad)·Σ ω = rods·Σ ω, and E(r) = n·#r·2N·W); a reader who identifies them gets #rows = rods. Add the pair to "Words with two meanings", or write the first as L × Arch K.

## C04 — The *Needs:* line of 5.26 omits a section its text uses, and seven Checks use sections their *Needs:* lines do not list

5.26(c) asserts "Regatta holds (RestrictionSpacesOfStationsPartVI §5.31(a))" (line 833), but the *Needs:* line of 5.26 (line 837) and its Dependencies sentence list only §§1.1, 1.2 and 1.4 of that roadmap; add §5.31. The Checks of 1.2 (HyperfiniteLengthCategoriesPartIII §§2.22 and 4.17, RestrictionSpacesOfStationsPartII §3.8), 2.3 and 2.29 (HyperfiniteLengthCategoriesPartIII §§2.22 and 3.23), 2.7 (HyperfiniteLengthCategoriesPartIII §3.13), 2.10 (InterpolationAtRetainedPlacesPartII §1.2), 3.11 (InterpolationAtRetainedPlacesPartII §2.13) and 4.17 (RestrictionSpacesOfStationsPartII §1.3) use sections that are on no *Needs:* line of their section; list them marked "for the Checks only", as the suppliers of this family do.

## C05 — The Check "Virtuosity cannot be bought by a vacuous predicate" concludes more than it shows

The Check of 3.12 (line 430) ends "So the theorem is not applicable with P ≡ false". What it shows is conditional: Choreography(false) fails as soon as one internal scenery with Premises exists, and the premises theorem gives one for every soundstage with ★-value K0 and an internal square root of −1. That such a soundstage exists is stated by no section cited in 3.12 (InterpolationAtRetainedPlacesPartII §1.1 defines soundstages; it exhibits none). If none existed, Choreography(false) and Delivered would both hold vacuously and the theorem would apply. Write "is not applicable with P ≡ false as soon as one such soundstage exists", or cite the section that exhibits one.

## N01 — "Pod" in 4.19 is used without a definition

Lines 620, 628 and 639 write |Pod|ₕ; the README defines Pad and Quota only. Pod = ★Pad is InterpolationAtRetainedPlacesPartII §5.28, which 4.19 cites: say so at first use.

## N02 — "hypothesis (4)" in the second Check of 3.12 refers to a numbering the theorem does not carry

Line 431 says "the K0 of hypothesis (4)"; 3.12(c) lists its hypotheses without numbers. Number them in (c), or write "the hypothesis on uniform fees".

## Verified sound

Counts: Suggested.lean declarations read: 0 (the file declares nothing; its module docstring read in full, 63 lines). README targets read: 28 sections (1.1–1.2, 2.3–2.10, 2.29, 3.11–3.12, 4.13–4.19, 4.28, 5.20–5.26) with their primed clauses, all 989 lines. Checks tested: 58, none false; one concludes more than it shows (C05). Source locators verified: 11 of 11 printed locators of OAI26TSF and OAI26BSD; 1 of 51 files of OAI26lib (Ambient/Delivered.lean). Mathlib names opened at the pin: 14 of 14. Supplier citations checked: 123 section ids over 27 sections (table below).

**Suggested.lean.** No declaration, no `set_option`, no `lemma`, no sorry'd data; `module` with one Mathlib import, which is itself a `module` file at the pin. The three headline theorems of the Summary (the premiere 3.12(c), the strict entropy bound 4.14, the action of the hall 2.7, 2.9 and 2.10(a)) are each named in the docstring with the carriers they lack. I confirmed that the pinned Tau Ceti has no soundstage, playhouse or length category at a scale (its "length categories" are finite-length abelian categories, in CategoryTheory/Abelian/HaradaSai.lean and CategoryTheory/Subobject/Length.lean, as the docstring says), and that 1.1(a), 4.13 and 4.16(a), the only statements statable at the pins, are not headlines: 4.13 is algebra on real variables, 4.16(a) is `NumberField.Embeddings.card`. No padding, no statable headline absent.

**Mathlib at the pin.** `LinearMap.toMatrix'`, `Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_mulVec_repr` (LinearAlgebra/Matrix/ToLin.lean); `AlgHom.mapMatrix` (Data/Matrix/Basic.lean); `Matrix.compAlgEquiv` (Data/Matrix/Composition.lean); `convexHull_min` (Analysis/Convex/Hull.lean); `ge_of_tendsto`; `Real.tendsto_exp_atTop` (Analysis/SpecialFunctions/Exp.lean); `Chebyshev.isEquivalent_theta_id` (NumberTheory/LSeries/WeakPNT.lean, θ ~ id at infinity); `Asymptotics.IsEquivalent.comp_tendsto`; `NumberField.Embeddings.card` (NumberTheory/NumberField/InfinitePlace/Embeddings.lean, for an algebraically closed target); `ZMod.valMinAbs`, `ZMod.coe_valMinAbs` (Data/ZMod/ValMinAbs.lean).

**Ownership.** Searched the roadmaps on main and the open heads for the strict entropy bound, the graph criterion, showpieces, offers and the integer table: no second owner. HyperfiniteLengthCategoriesPartIII §3.11(d) states the elementwise graph criterion and §3.12(c) dim graph f = dim X; neither states 2.29. PressureLawsAndTaggedPacketsPartIV §3.6(b) takes offers and moves inside its route (steps 2–4 and 7) and states neither as a clause. Both owners are not on main (an accepted design; an open pull request), so stating 2.29 and 4.28 here, each with its sentence on where it belongs, is what the rule asks; `additions.json` records both with this roadmap as supplier and no unit file.

**Policy.** No pull-request number, machine path, gap token, "must provide", `lemma` or `set_option` in README.md or Suggested.lean. The pull request changes only this package's folder.

**Dependency check.**

```
depcheck: 157 roadmaps, 829 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (9131 at 6d21986); RestrictionSpacesOfStationsPartII (9230 at c369113); RestrictionSpacesOfStationsPartIII (9112 at cd41dea); GlobalAndLocalRegisters (9167 at e7d3cee); SimultaneousFeasibilityOfPrices (8975 at a3ca37f); PressureLawsAndTaggedPackets (7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (8422 at 9924448); ActivationOfProjectedProductsPartII (8982 at 63c359e); RestrictionSpacesOfStationsPartVI (9166 at befb4d3)
sections: 0 finding(s) against 09c0d3a637f4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) table, block formula | K = ℚ(i), b = (1, i), L a point; A = 1/2 over ℚ | R(i) columns: i·1 ↦ (0, 1), i·i ↦ (−1, 0), so table(i) = [[0, −1], [1, 0]], square −1; act(1/2) = 0, table(1/2) = 0 ≠ 1/2·1 | holds; integrality needed, as the Check says | status sentence, C01 |
| 1.1(b)–(c) | M = 0 against A = 1/2; strut(0 + 0) | 0 satisfies the matrix identity but A is not OK; strut(0) = 2·strut(0) | holds | none |
| 1.2 unit of the big rack | two copies of a line; diagonal of K × K | dim 2 = 2·1; diagonal has dim 1, projections sum 2 | holds | none |
| 2.3(a) report and answer | syndrome z arbitrary; x ∈ X | element (0, 0, (z₁₁, a z₁₁), …) has syndrome z, so dim dom R = 4·dim V; Y ≤ vert R and dim vert R ≤ dim Y | holds | none |
| 2.3(b) four queries | x = (p, a p) | answers (a x₁, b x₂); (0, a p + b p − c p); (0, s a p − b t p); (0, c a p − d b p) | holds | none |
| 2.3 Check, add on V = K | a = b = id, c = 0; char ≠ 2 and 𝔽₂ | kernel of the report: 2x = 0; image dim 6 > 5, and 5 ≤ 5 over 𝔽₂ where c = a + b | holds | none |
| 2.3(c), (e) | u = 0; a = 0 | X ≤ F(X × X); dim V ≤ e and dim ker 0 = dim V | holds, sharp | none |
| 2.29 | K × K; 0 × K; diagonal | (dim R, dim dom R) = (2, 1), (1, 0), (1, 1): only the last meets dim R ≤ 1 ≤ dim dom R | holds; both hypotheses needed | none |
| 2.4(a) | f = 0, a = 0, b = id; g = 0 | (0 × 0)(graph 0) = ⊥ ≠ graph id; g∘f links for every f | surjectivity and injectivity needed, as stated | none |
| 2.4(b) | I empty | 0 = 0·dim ker a | holds | none |
| 2.6(b), (d) | pad = 1, 2 | dim U = 2·res(volume), dim snd U ≤ res(volume), so dim fst U = res(volume); returnTo_0∘part_0 kills pad 1 | holds | none |
| 2.7(b) | tol = 0, tol = 1; a not valid | bounds 0 and dim hall; Ready gives nonnegative entries and Valid (SimultaneousArithmeticRealization filed §2(e); InterpolationAtRetainedPlacesPartII §1.7(c)) | holds; junk value excluded | none |
| 2.9(a) square law | Voice's square clause at (b, d, a, c); tables 0 | Squares(b, d, a, c) under Square(a, b, c, d) gives play a∘play b = play c∘play d; Vote vacuous at 0 | holds | none |
| 2.10(b) kernel bound | pad arbitrary > 0 | dim ker play a = res(pad)·dim ker(recital gate a) ≤ res(tol)·res(pad)·dim booth | holds | none |
| 3.11(f) Delivered | against Ambient/Delivered.lean | ∃ K0 ≥ 10^12 ∀ s (s.K0 = ★K0, internal i² = −1) ∃ z b: sound, Premiere, Gauges(mid, big) | agrees clause for clause | none |
| 3.12(c) | P ≡ false; K0 < 10^12 | Virtuosity(false) vacuous; Choreography(false) fails if a scenery with Premises exists | holds; Check conditional | C05 |
| 4.13(a)–(e) | N = 10^6 and general N | ε ≤ H^(−10^10); n^(−100) ≤ 10^(−6·10^6); N(nN + 1) ≤ n⁴; 2N^13 ≤ n and 4 ≤ N^88; 200·log(1/ε) ≤ N² and 200·ε^97 ≤ 1 | hold; the dial is satisfiable (needs 10^14·log N ≤ N^(1/10000), true for N = e^(10^6)) | none |
| 4.14 | J empty; one entry of order 26 on (1, 2) over ℚ, η = 1/32, w = 10; η = 1/4; e empty | 0 ≤ 0; breadth·η = 0.8125, ℓ = 18.0218, ℓ·η = 0.5632, 17 ≤ ℓ, bound 102500·e^(−10) = 4.6535·#J against 387.17·#J; no family at η = 1/4, w = 10; ℓ(∅) = 0 < 8 | holds | none |
| 4.14 route, steps 2 and 5 | a = e^(−t) | wt_K·μ_tube ≤ 1/a ≤ (ℓ − 6 − B − w)/a; a·μ_tube = η²/(1 + η²) (1/17 at η = 1/4, 1/65 at 1/8) | holds | none |
| 4.15(a)–(b) | band (1, 2), trim 0.1; band (1, 1.2); non-ringed terms | core (1.105171, 1.809675), ℓ = 0.493147; 0.182322 < 0.2; Σ_ringed ≥ x − #I·2N·trim | holds | none |
| 4.15(c) | x < fold; x ≥ fold | f = 0; B + 7 + N² ≤ nx − 2nN²·trim by 4.13(d); H ≤ rods·ε^101 | holds; prime number theorem not discharged in the route | R01 |
| 4.16(a), (c), (d) | ℚ(i), #L = 3; one slot at the shard one | rods = 6; attendance = 2N·ω(c), W = rods·ω(c), E = 2nN·rods·ω(c) = attendance·par; rods·ε^101 ≤ mass·par/n | holds | C03 |
| 4.17(a)–(c) | ℤ/4; Within(0, s), Within(0, t); (1/2)·2 over ℚ | 0, 1, 2, 3 ↦ 0, 1, 2, −1; 2 ≤ e; 2e^x + 1 ≤ e^(x + 2); act(1/2)∘act(2) = 0 ≠ 1 | holds | none |
| 4.18(b), (d) | span = 0; pad = 1, x_0 = 0 | width + N^10 ≤ n(span − fold); Within(−n·fold) forces 0; rate ≤ 3/n | holds | none |
| 4.19(b) | cube(0) | b = (2·Ej_14 + 1)/n | holds | N01 |
| 4.28(b) | η = 1/4, ℓ = breadth = 4; ℓ ≥ 6 and ℓ < 6 | bill = 1.1875 ≤ 1.25; bill·(ℓ − 6) ≤ ℓ − 5 − 6η < ℓ − 4 ≤ ℓ − 4η·breadth; window inside the band since η² + η < 2η; denominator e^(−t)·bill | holds, with ℓ(e) and breadth(e) weighted by wt_K as in PressureLawsAndTaggedPackets §2.6 | none |
| 4.28(c) | one lane | sensor clause at h = B, β = w: ht_y″ − ht_y′ ≤ −d·(e_y′ − e_y″) + 100·e^(−w)/a, using e_y″ ≤ e_y′ | holds | none |
| 5.20–5.23 | T a point; U = ⊥; f = 0 | 2·pad spools; Tapped(⊥, f); Tapped(U, 0) fails for U ≠ ⊥ | holds | none |
| 5.22(b) | fine x | count(x) < Γ ≤ M ≤ M^5 from 1 ≺ Γ and Γ ≤ M (GlobalAndLocalRegisters §2.5) | holds | none |
| 5.24–5.25 | x ≤ 0, x ≥ bar; y = μ_s; empty cart | axis(0) = ⊥; unit·res x; kernel of evaluation from Ej_14 + 1 sections | holds | none |
| 5.26 | Fair | three pages and twenty fields (RestrictionSpacesOfStationsPartVI §1.2) | holds | C04 |
| Conventions witnesses | band (1, 2), thickness 1; η = 1/4 | ℓ = μ = 0.693147; 1/17 = 0.058824 | hold | none |

### Supplier citations

"Open head" is the head of the open pull request that adds the roadmap; "board design" is the accepted design of the roadmap on the board's main branch (no roadmap text exists yet); for SimultaneousArithmeticRealization see Not verifiable.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §§1.4, 1.7, 1.21 | open head | headings found | kits, station parameters, regular representation; clauses not opened |
| 1.1 | RestrictionSpacesOfStationsPartII §§1.2, 1.3 | open head | yes (1.3(a) opened) | coeff, act, coord_L as used; 1.2 heading only |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.7 | open head | yes | represents (with OK), grid motor law |
| 1.1 | HyperfiniteLengthCategories 2.5 | board design | heading found | transfer |
| 1.2 | RestrictionSpacesOfStations §5.17 | open head | yes | gauge with δ, lip, ht a weight |
| 1.2 | RestrictionSpacesOfStationsPartII §1.4 | open head | heading found | motors, chassis |
| 1.2 | RestrictionSpacesOfStationsPartIII §§2.7, 2.12 | open head | yes | grid motor; mesh parameters 10^9 ≤ K0, bar moderate |
| 1.2 | GlobalAndLocalRegisters §§2.5, 4.12, 5.13, 5.15 | open head | yes | d = 1/l; compiler pairing (f); mill (i); yield (a) |
| 1.2 | HyperfiniteLengthCategories 4.12 | board design | heading found | packing |
| 1.2 | HyperfiniteLengthCategoriesPartII 5.14 | board design | heading found | scale sequences; clause (e) not opened |
| 1.2 | InterpolationAtRetainedPlacesPartII 1.1, 1.6, 1.8 | board design | yes | levels EjS_17, EjS_50; strut, pick, poke; l = Ej_15, L = Ej_16, pad = EjN_14 |
| 2.3 | RestrictionSpacesOfStations §3.13 | open head | yes | whole objects, byMap |
| 2.3 | HyperfiniteLengthCategoriesPartIII 2.4, 3.9, 3.10, 3.11, 3.12, 3.13 | board design | yes | 3.9(c), 3.10(b), 3.11(b), (d), 3.12(a), (c) as used |
| 2.4 | RestrictionSpacesOfStations §3.13 | open head | yes | (b) byMap laws, (c) kernels of block maps |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.12, 3.13, 4.15, 4.17 | board design | yes | 3.13(a)–(b), 4.15(c) block, 4.17(a)–(c) |
| 2.4 | ObstructionToMixingPartII 1.1 | board design | yes | actions of a stock |
| 2.5 | SimultaneousArithmeticRealization 2.7, 3.13, 3.14, 3.15 | filed text only | yes, in the filed §§7, 13–15 | Meets, Direct, Echo, Voice, extra, PlainSum |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | open head | yes | Blanket (b), Prices with the convex hull (c) |
| 2.5 | GlobalAndLocalRegisters §§2.6, 3.10, 5.13 | open head | yes | 2.6(d); bounded readers are 3.10(ii); 5.13(v) |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.6 | board design | heading found | val, res |
| 2.5 | InterpolationAtRetainedPlacesPartII 1.3, 1.7 | board design | yes | productions (c); reindexing (b) |
| 2.6 | GlobalAndLocalRegisters §5.13 | open head | yes | (iv) volume bound, (v) |
| 2.6 | RestrictionSpacesOfStations §§3.13, 5.17 | open head | yes | whole; ht a weight |
| 2.6 | HyperfiniteLengthCategoriesPartII 2.6 | board design | heading found | res multiplicative |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9, 3.13, 4.17 | board design | yes | 3.9(c), 3.13(b), 4.17(d) |
| 2.6 | InterpolationAtRetainedPlacesPartII 1.5, 1.6, 1.7 | board design | yes | performance, airy, rate(full) = 2·volume |
| 2.7 | SimultaneousArithmeticRealization 1.2, 3.15 | filed text only | yes, in the filed §§2, 15 | Ready(tol, ·), graph and active clauses |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.7 | board design | yes | rate(gate a) = volume; Ready gives Valid |
| 2.8 | SimultaneousArithmeticRealization 3.14 | filed text only | yes, in the filed §14 | Echo with 4·vol(S) |
| 2.8 | GlobalAndLocalRegisters §5.13 | open head | yes | (v) zone of a product |
| 2.9 | SimultaneousArithmeticRealization 1.2, 3.14, 3.15 | filed text only | yes, in the filed §§2, 14, 15 | Square, Missing, post, pre; slot laws; Voice |
| 2.9 | RestrictionSpacesOfStations §3.13 | open head | yes | byMap laws |
| 2.9 | InterpolationAtRetainedPlacesPartII 1.6, 1.7 | board design | yes | slot laws; Sharp |
| 2.10 | ObstructionToMixingPartII 1.1 | board design | yes | action with scalar and gate |
| 2.10 | HyperfiniteLengthCategoriesPartIII 4.17 | board design | yes | weights on products |
| 2.10 | InterpolationAtRetainedPlacesPartII 1.6, 1.7 | board design | yes | lane arrows poke∘strut∘pick; cost(gate a) = 0 |
| 2.29 | HyperfiniteLengthCategoriesPartIII 3.9, 3.11, 3.12 | board design | yes | 3.9(c), 3.11(b), (d), 3.12(a) |
| 3.11 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.16, 4.18, 5.19 | open head | headings found | clauses not opened |
| 3.11 | RestrictionSpacesOfStationsPartIII §§2.7, 2.8, 2.9, 2.12 | open head | yes | grid action (c); maskCols; clients, carts, Sale; 2.12(c) heading only |
| 3.11 | ObstructionToMixingPartIII 6.21 | board package | yes | Veto (b) |
| 3.11 | InterpolationAtRetainedPlacesPartII 1.1, 1.6, 1.7, 1.8, 1.9 | board design | yes | rolls, Sharp, playhouse, Canopy |
| 3.11 | HyperfiniteLengthCategories 3.6 | board design | heading found | internal maps |
| 3.12 | InterpolationAtRetainedPlacesPartII 1.4, 1.8, 2.13, 2.14, 2.15, 3.19 | board design | yes | premises theorem, Booking, Provisions, Choreography(c), with the hypotheses used |
| 3.12 | ObstructionToMixingPartIII 6.21 | board package | yes | the goal (d) |
| 3.12 | SimultaneousArithmeticRealization 3.15, 4.16, 4.17 | filed text only | yes, in the filed §§15(e), 16(a), 17(a) | Audience, Hospitality, Uniform |
| 3.12 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | Ready (d) |
| 3.12 | GlobalAndLocalRegisters §5.15 | open head | yes | delivery (d) |
| 3.12 | HyperfiniteLengthCategories 2.5 | board design | heading found | transfer |
| 3.12 | PressureLawsAndTaggedPackets §2.1 | open head | yes | world rules, tag rule, WAPI |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §4.9 | open head | yes | (c) WAPI from PrismAPI, (d) WAPI holds |
| 4.13 | SimultaneousArithmeticRealization 2.7 | filed text only | yes, in the filed §7 | the six bounds of the route |
| 4.14 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9, 2.1, 2.3, 2.5, 2.6 | open head | yes (1.9, 2.1, 2.3, 2.5, 2.6 opened) | desks, simple tag, Grading image, Laws, Harvest both clauses; 1.6–1.8 headings only |
| 4.14 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9 | open head | yes | PrismAPI, its proof, WAPI |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §3.6 | open head | yes | (b) Harvest for every setup with Laws |
| 4.15 | RestrictionSpacesOfStations §1.6 | open head | heading found | stamps |
| 4.15 | PressureLawsAndTaggedPackets §2.6 | open head | yes | separated, ℓ, breadth |
| 4.15 | InterpolationAtRetainedPlaces 1.3, 2.9 | board design | yes | entry(n, s, σ); 2.9(a) profile bounds and Trim |
| 4.15 | InterpolationAtRetainedPlacesPartII 1.2 | board design | yes | sceneries |
| 4.16 | SimultaneousArithmeticRealization 2.8, 2.9, 2.10 | filed text only | yes, in the filed §§8–10 | rows = Fin 2N, W, E(r), Z(r), ε^100 ≤ mass |
| 4.16 | PressureLawsAndTaggedPackets §1.8 | open head | heading found | flow laws |
| 4.16 | InterpolationAtRetainedPlaces 2.6 | board design | yes | (a) finite subadditivity |
| 4.16 | InterpolationAtRetainedPlacesPartII 1.2 | board design | yes | lanes Pad × Rows, ratio pad |
| 4.17 | ActivationOfProjectedProductsPartII §§1.2, 1.3 | open head | yes | types (b); 1.3(d) capacity |
| 4.17 | SimultaneousArithmeticRealization 3.13 | filed text only | yes, in the filed §13 | lift, tone |
| 4.17 | InterpolationAtRetainedPlaces 1.1, 1.3, 1.4, 2.7 | board design | yes | marks, hues, crayons, spray, act; 2.7(b) not opened |
| 4.17 | InterpolationAtRetainedPlacesPartII 1.6, 3.16 | board design | yes | Raw; paths and walk |
| 4.17 | PressureLawsAndTaggedPackets §2.5 | open head | yes | Laws |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.8 | open head | yes | PrismAPI holds |
| 4.18 | PressureLawsAndTaggedPackets §§2.3, 2.5 | open head | yes | Grading kernel clause |
| 4.18 | SimultaneousArithmeticRealization 3.13 | filed text only | yes, in the filed §13(b) | tuned, Fit(N^10, s^5, …) |
| 4.18 | InterpolationAtRetainedPlaces 1.1, 1.4, 2.6 | board design | yes | mark laws; 2.6(a) |
| 4.18 | InterpolationAtRetainedPlacesPartII 3.16, 3.17 | board design | yes | common denominator, form; flyers, Print, raw(x) = n(x − 2·fold) |
| 4.19 | InterpolationAtRetainedPlacesPartII 5.28, 5.29, 5.30, 5.33, 5.34 | board design | yes | OffBook bounds, Fit, master ≤ fader, cube, card, Keeps |
| 4.28 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.5, 2.6 | open head | yes | sensor clause with rewards; entries |
| 4.28 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes | PrismAPI |
| 4.28 | PressureLawsAndTaggedPacketsPartIV §§3.4, 3.6 | open head | yes | 3.4(b); 3.6(a) and the route of (b), steps 1, 2, 4, 7 |
| 5.20 | SimultaneousArithmeticRealization 2.8, 3.13, 3.15 | filed text only | yes, in the filed §§8, 13, 15 | Pair(r), plain slots, Quality |
| 5.20 | GlobalAndLocalRegisters §3.9 | open head | yes | (a) projects |
| 5.20 | InterpolationAtRetainedPlacesPartII 1.6 | board design | yes | Stereo ≅ Π_Pad Raw |
| 5.21 | GlobalAndLocalRegisters §§3.7, 3.9, 5.13 | open head | yes | fine, (v); 3.7 heading only |
| 5.21 | HyperfiniteLengthCategories 2.5 | board design | heading found | transfer |
| 5.21 | InterpolationAtRetainedPlaces 6.21 | board design | yes | (a) orePi |
| 5.21 | InterpolationAtRetainedPlacesPartII 1.8, 5.29 | board design | yes | playhouse; adverts, tickets |
| 5.22 | SimultaneousArithmeticRealization 2.9, 3.13 | filed text only | yes, in the filed §§9, 13(e) | Z(r) = n·E(r); Direct |
| 5.22 | GlobalAndLocalRegisters §§2.5, 2.6, 5.13 | open head | yes | Γ ≤ M, 1 ≺ Γ; 2.6(d); (v) |
| 5.22 | HyperfiniteLengthCategoriesPartII 1.2 | board design | heading found | moderate; clause (d) not opened |
| 5.23 | RestrictionSpacesOfStations §§5.17, 5.18 | open head | yes | reduction law; dim red_p(U) = active(p)·dim U |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.7 | board design | yes | (b) |
| 5.24 | GlobalAndLocalRegisters §5.13 | open head | yes | (v) |
| 5.24 | RestrictionSpacesOfStations §5.17 | open head | yes | weights |
| 5.24 | RestrictionSpacesOfStationsPartII §§1.4, 3.8 | open head | yes (3.8 opened) | SectionPage |
| 5.24 | HyperfiniteLengthCategoriesPartII 2.6 | board design | heading found | res |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.1, 1.2, 1.8, 1.9, 3.17, 5.28, 5.29, 5.33, 5.34 | board design | yes | Size, Spot, Handy, earn, cubeKey, cardKey |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 | open head | yes | PrismAPI |
| 5.25 | RestrictionSpacesOfStationsPartII §§3.8, 3.9, 3.13, 5.19 | open head | yes (3.8, 3.9 opened) | ColdPage (4); 3.13 and 5.19 headings only |
| 5.25 | RestrictionSpacesOfStationsPartIII §§2.8, 2.9 | open head | yes | Check "No columns"; clients, cashBound, Sale |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.28, 5.29, 5.32, 5.33, 5.34 | board design | yes | NilSale, cart, cartKey |
| 5.25 | PressureLawsAndTaggedPacketsPartIII §3.8 | open head | yes | PrismAPI holds |
| 5.26 | RestrictionSpacesOfStationsPartVI §§1.1, 1.2, 1.4 | open head | yes | buoyant data, Fair with twenty fields, Regatta; §5.31(a), used in (c), is not on the line (C04) |
| 5.26 | InterpolationAtRetainedPlacesPartII 2.15, 5.28 | board design | yes | Provisions, OffBook |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | open head | yes | WAPI |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9 | open head | yes | primed clauses |

Prose citations outside *Needs:* lines, also opened: SimultaneousNearMinimizers §4.21 (readiness, open head); SimultaneousArithmeticRealizationPartV §5.24(c) (Audience under WAPI and PrismAPI, open head); EntropyAndSourceCoding §1.1 (on main, heading); ObstructionToMixingPartIII §6.21 theorem (the goal holds).

**Sources.** OAI26TSF: Theorem 8.19 (p. 175, line 8643), §8.2.6 (p. 180, line 8927; unramified prime at 8942, prime number theorem at 8970, Chebotarev at 8993), 15.1.1 (p. 398, line 19872), Theorem 15.1 and Definition 15.2 (p. 399, lines 19906, 19918), 15.1.4 and Definition 15.8 (p. 401, lines 20017, 20024; the height bound at 20044–20053), §15.2 (p. 406, line 20276; the implication rule at 20383); the running head of p. 402 confirms that printed pages equal positions. OAI26BSD: Definition 3.42 (four scales) and Proposition 3.43 (p. 63, lines 3067, 3077), Definition 3.44 (p. 68, line 3341). Each of the nine lines of "What the manuscripts state" describes what its locator holds. OAI26lib: Ambient/Delivered.lean agrees with 3.11(f).

Filed text: 27 sections compared (with the scope, status, ownership, notation and purpose paragraphs); departures: R01. The repointing of the prime number theorem from "PL §15(b)" to Mathlib, of "GLR I §10" to GlobalAndLocalRegisters §3.10(ii) and of zones to HyperfiniteLengthCategoriesPartIII §2.6 are the plain slips the earlier reports record; the names Bare, Ledger, shift, RankEcho, drive, lead, attendance, pegs, top, stall, carousel and Within are rewordings that Conventions declares; statuses T1, T2 and "given" are as filed in every section; the end goal of the filed purpose paragraph is the Summary's first sentence.

Source independence: 12 passages compared with 3 sources (the nine comparison lines, 3.11(f), 3.11 Check 1 and the docstring's premiere), none shared beyond a hypothesis list of seven words; largest share OAI26lib, 28 of 28 Locators lines; contents compared with OAI26lib only through the folder list of the manifest (one of its files is readable here): Layers 2, 4 and 5 have the scope of its folders Arrow, Ambient/Acoustics and Ambient/Gallery, the layering is the filed text's, and the order is forced by the needs 2.10 → 1.2, 3.11 → 1.2 and 2.6, 5.20 → 4.17 and 5.24 → 3.11.

Research link: Delivered (3.11(f)) is the formal counterpart of the statement side of Theorem 15.1 of OpenAI (2026), Finiteness of Tate–Shafarevich groups, and 4.14 of the entropy bound of its Theorem 8.19; the collection's formal derivations on zeros and ranks of elliptic L-functions and on Ш apply them. Rests on the README Summary and on OAI26TSF as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance and fit: the three headlines are carried by openai/math, lean/OAI (Ambient/Delivered.lean read; the rest by the README's locators), with unrefereed preprints OAI26TSF and OAI26BSD. Field: number theory, mathematics. No cited author matches the pull request's author.

## Not verifiable

- **SimultaneousArithmeticRealization** (cited by 2.5, 2.7–2.9, 3.12, 4.13, 4.16–4.18, 5.20 and 5.22; 24 ids). No roadmap of that name is on main, in an open pull request or in the merge order, and the board has no accepted design of it, only its filed text. I checked every use against that filed text (§§2, 7–10, 13–17), where each statement used is found, and the layer digits 1, 2, 3, 4 agree with the filed layer split (§§1–6, 7–11, 12–15, 16–17). Whether the ids 1.2, 2.7–2.10, 3.13–3.15, 4.16 and 4.17 will be its section ids cannot be known until it has a text. The package's own report records this state.
- **Suppliers that are accepted designs only** (HyperfiniteLengthCategories and its Parts II, III and V, InterpolationAtRetainedPlaces and its Part II, ObstructionToMixingPartII): checked against the designs on the board's main branch, not against roadmap text. The rows marked "heading found" were resolved to a heading without opening the clause.
- **OAI26lib beyond Ambient/Delivered.lean.** The other fifty files named on the Locators lines are not in the sources cache, and the service would not read a further file. So the declaration names on those lines, the status "has a declaration with a closed term at its locator", and the sentence "The library proves (d) for whole V only" (2.3) were not checked.
- **Statements whose truth rests on the library's scale tactic** (1.2(d), 4.19(a)–(c), status T2): the scale comparisons were read against InterpolationAtRetainedPlacesPartII §§5.28–5.30 and are consistent; they were not recomputed from the scale sequences.

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib carries all 28 Locators lines, and only its file Ambient/Delivered.lean could be read: wording and arrangement were not compared with the other files. Layers 2, 4 and 5 have the scope of its folders Arrow, Acoustics and Gallery; the layering is the filed text's.
- **Licence.** The manifest records openai/math at commit 25d68c0 as Apache-2.0 and "author-page"; I did not open the repository's LICENSE file. The README restates definitions of that formal library section by section, by design of the filed text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2a5be24ee033400fc8c6c222d40f872b0b9420a2", "job": "RT-InterpolationAtRetainedPlacesPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x75"} -->
