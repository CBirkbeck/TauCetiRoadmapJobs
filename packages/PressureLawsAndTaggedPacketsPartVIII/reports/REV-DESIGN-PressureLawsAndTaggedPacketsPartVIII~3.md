<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43516#issuecomment-8019728479 -->
Review (claude) of fbaec87

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (the statements of the eight sections against the seven library files, the four manuscript places, and the comparison sentences of 2.5 and 3.7); none shared beyond formulas and at most five consecutive words in the description of the manuscript's compatible vectors (OAI26RHE line 12933); largest share OAI26lib, about 150 of about 160 locators; contents compared with OAI26lib: a folder of modules with no table of contents; the eight sections correspond to its seven files in the order the `*Needs:*` lines force (1.2 → 2.3 → 2.4 → 2.5 → 3.6 → 3.7 → 3.8, each needing the one before, with 1.1 beside 1.2), and the three layers are the roadmap's own grouping: independent.

**Research link:** the triform, tiles and the reference folio are the Lean form of the ternary operation of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), Lemma 3.122 with Definitions 3.123 and 3.124, used in that collection's formal proof of its packet estimates; README Summary and OAI26RHE pp. 251–253.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for the OpenAI library, whose declarations tri.sign, decompose, Compatible.close and Game.folio I opened; the manuscript is an unrefereed preprint. Field: mathematics. Personal mathematics: author OpenAI, no match with the pull request's author. Fit: rests on the family's Parts V and VI and Mathlib's Cramer's rule.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding and the one small correction of the second round are repaired, and I found no new finding. I recomputed all eight sections in full, compared each with its library file and the manuscript at the locators, and resolved the citations of PressureLawsAndTaggedPacketsPartVI against its open pull request. There are two small corrections and no format note, none blocking; the citations of PressureLawsAndTaggedPacketsPartV still point at a part that is only a filing, which is reported to the human reviewers.

## The remarks of the second round

**The finding (P2), the Check "Signs" of 3.8: repaired.** The Check now reads: "The constant signal 0 is integer of size 0 (the image of the integer 0) but is not a sign, and its square is 0 ≠ 1: a sign is more than an integer signal of size 0. The constant signal 2 is a sign exactly when K has characteristic 3, where 2 = −1 and 2² = 4 = 1; in every other characteristic it is not (2 = 1 would give 1 = 0, and 2 = −1 gives 3 = 0), and its square 4 is not 1." On the instance that refuted the old sentence (characteristic 3): 2 = −1 is in {1, −1} and 4 = 1, as now stated. In every other characteristic 4 − 1 = 3 ≠ 0, so 4 ≠ 1; in characteristic 2 the constant 2 is 0, not 1. The non-example 0 holds in every field (0 ≠ ±1 since 1 ≠ 0) and separates a sign from "integer of size 0" (abs(0) ≤ e^0). The plan's test for 3.8 carries the same text.

**The small correction, the reference-folio headline: repaired.** The headline now reads "In a live game over any field K, for every real ρ ≥ 32, every sign v … has, at budget ρ + 1, a folio …", which are the hypotheses of 3.8(d).

**The repaired patterns elsewhere.** A numerical claim over an arbitrary field K: the Checks "Signs against rates" and "The cut on the product term" of 1.1, "Characteristic 2" and "Characteristic 3" of 3.8, and the route of 3.8(d); each holds in every characteristic or names its characteristic (rows below). A headline with an unbound parameter: none is left; headlines 2, 3 and 4 bind ρ ≥ 32, and headline 1 has no ρ.

## C01 — Two roadmaps named in the Conventions for other meanings of a word are filings on the board, and the sentence does not say so

Under "Words with other meanings" (line 39) the README says that stencils and fences "are not those of ActivationOfProjectedProductsPartIV" and that a folio "is not a folio of boards of ObstructionToMixing". Neither roadmap is on main or in an open roadmap pull request; both are filings on the board, so a reader who looks for them finds nothing. The same paragraph says "planned in" for PressureLawsAndTaggedPacketsPartVII, PartIX and PartX. Say "planned in" (or "of the planned roadmap") for these two as well. No statement depends on it.

## C02 — The route of 2.5(d) uses the size laws of integer signals, and the `*Needs:*` line of 2.5 does not list their section

The route of 2.5(d) (line 227) passes from size ρ to size q = 10¹¹ρ, from 10¹⁷ρ to 10¹⁸ρ and from 10²⁴ρ to 10²⁵ρ, which is the law "size a gives size b for b ≥ a" of PressureLawsAndTaggedPacketsPartVI §3.9(a); the route of 3.8(d) cites that clause for the same step and its `*Needs:*` line lists §3.9. The `*Needs:*` line of 2.5 (line 229) and the Dependencies paragraph of Layer 2 list PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4 and 3.13 only. Add 3.9 to both (`PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9 and 3.13`). The order of the build does not change: 2.5 needs 2.4, which lists §3.9.

## Adversarial table

Values are mine, computed this round. γ = e^(−256ρ), Θ = e^(10⁷ρ), ε = e^(−10⁹ρ).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.8 Check "Signs" (repaired) | char 0, 2, 3, 5 | 0: 0 ≠ ±1, 0² = 0 ≠ 1, abs(0) ≤ 1. 2: char 3: 2 = −1, 4 = 1; char 2: 2 = 0 ≠ 1, 4 = 0 ≠ 1; char 5: 2 ∉ {1, 4}, 4 ≠ 1; ℚ: 4 ≠ 1 | holds in every field | none |
| Summary, headline 4 (repaired) | ρ = 32 | bound by "for every real ρ ≥ 32"; 3.8(d) asks a resolution, ρ ≥ 32 | hypotheses agree | none |
| 1.1(b) shift, difference | shift_1 | s_p(X_1X_2X_0) − sel(X_1, X_2X_0) − sel(X_2, X_0X_1) − sel(X_0, X_1X_2): the same four terms; difference: telescopes through tri(Y_0, X_1, X_2) and tri(Y_0, Y_1, X_2) | holds | none |
| 1.1(c) grading, ink | B = Ge; h a hue | product in B(d_0 + (d_1 + d_2)); sel(X_i, X_jX_k) with P = B(d_i), Q = B(d_j + d_k), V = B(Σd); ink: sel(x, yz) with P = V = h, Q = A; sel(y, zx) with P = A, Q = V = h | holds | none |
| 1.1(d), headline 1 | x = 1; x² = 1; char 2 | x³ = x; s_p(x) − 3·sel(x, 1) = −2·s_p(x); x = 1: 0 = 0; char 2: s_p(x) − 3s_p(x) = −2s_p(x) = 0 | holds | none |
| 1.1(e) exclusion, Check | rates (0.96, 0.02, 0.02)·r_p; X_0 = 0 | 0.96 > 0.91: first select = product term; 0.02 < 0.89: others 0; total 0; X_0 = 0: 0 by linearity | holds | none |
| 1.1(g), Checks | κ = (0.5, 0.1), c = 0.7; corner, c = 0.9 | 0.6 < 0.7 and 0.3 < 0.4; corner: 0.91 < 0.9 fails; 1 − t + η < 1 iff η < t | holds | none |
| 1.1(f) | J empty | X_0 = 0, both sides 0 | holds | none |
| 1.2(a) keep, flip, clip | ε < ε′; a < b | a − ε′ < a − ε: cut fixes; a + ε < a + ε′: cut kills; flip: Slope(−l, −a − ε), Slope(l, a − ε); clip: b − ε ≤ b, −(b + ε) < −(a + ε) | holds | none |
| 1.2(b), Checks | (1, 1); (0.4, 1) | N = 2, labels −2, −1, 0, 1, 4 ≤ 6, λ_2 = 2 ∈ (1, 3]; N = 4, 8 labels ≤ 15, λ_4 = 1.6; general: λ_(−N) ≤ −H − δ, H + δ ≤ λ_N < H + 2δ ≤ 3H, 2N < 2y + 4 ≤ 6y for y ≥ 1 | holds | none |
| 1.2(c) against the bins of the supplier | ticks kδ, s = s′ = −H | t_(−N) < −H and H < t_N are the supplier's t_a < s and −r < t_b; 2N ≤ e^g is b − a ≤ e^g; size 65g | holds | none |
| 1.2(d), Check on N | x of rate r > 0; N = ⌈H/δ⌉ at (1, 1) | sum = high(l, λ_(−N))x − high(l, λ_N)x = x − 0, as λ_(−N)r < −Hr and Hr < λ_Nr; without + 1: λ_1 = 1 = H, strictness fails | holds | none |
| 2.3(a), Check | ρ = 32 | 6e^(512ρ) ≤ e^(600ρ); 6e^(1.01·10⁹ρ), 48e^(1.01·10⁹ρ) ≤ e^(10¹⁰ρ); 3e^(256ρ) + 4 ≤ 7e^(256ρ) ≤ Θ; γ = e^(−8192), 6e^(16384) ≤ e^(19200) | holds | none |
| 2.3(d) budgets | ρ = 32 | lines 42 ≤ 63 ≤ e^8 ≈ 2981; slopes 32·10⁵ = 3.2·10⁶ ≤ 10⁷, 5·10⁴ρ ≤ 10⁵ρ − 8; signs: 32·4ρ = 128ρ, 2γ ≤ e^(−128ρ), 3ρ + 1 ≤ 4ρ; bins: 32·1000ρ + 1 ≤ 10⁵ρ, 900ρ + 2 ≤ 1000ρ, 900 − 600 ≥ 10; together 2ρ + 2 ≤ 3ρ − 8 | holds | none |
| 2.4(b) fences | a = b = 1, λ = −1, μ = 0.5 | sizes 65·4q = 260q, 32·4q = 128q ≤ 1000q; shelves abs ≤ 3e^(256ρ) + 1 ≤ 3Θ; a·shelf + b·shelf = abs(aλ + bμ) − (a + b)γ ≥ (a + b)(−2γ + γ); sample: 0.5 − 2γ ≥ −2γ, other orientation −0.5 − 2γ < −2γ | holds | none |
| 2.4(b) refinement and count | q ≥ 10¹⁰ρ | e^(10¹⁰ρ) ≤ e^(1000q); 65·1000q ≤ 10⁶q; clipped labels: (a + b)(min + γ) ≤ a·s_0 + b·s_1 ≤ a·max + b·max; e^(2000ρ) ≤ e^(2q − 1); 2000 + 3·10¹⁰ ≤ 10¹¹ | holds | none |
| 2.5(b), Checks | (1, 0, 0), γ = 1/2; (1, 2, 0), (2, 1, 0), γ = 1; γ = −1 | case 1: Δ = t_1 − t_2 ≥ 1/2; case 2: Δ((2, 0, 1), t) = (t_0 − t_2) + (t_1 − t_2) ≥ 2; case 3: Δ((0, 2, 1), t) = −(same) ≤ −2; j = 0 fails at t = (2x, x, 0): 2x − 2x = 0; γ = −1, s = 0: 0 < 1 | holds; absolute value needed in case 3 | none |
| 2.5 Check, determinant | Δ((1,0,0),(0,1,0)); swapped | 1; −1; expansion of the 3 × 3 determinant with rows (1,1,1), s, t gives the same six terms | holds | none |
| 2.5(d), headline 2 | ρ = 32 | ρ + 3 ≤ 2ρ; 10⁶·10¹¹ = 10¹⁷; e^(10¹¹ρ) ≤ e^(10¹⁸ρ − ρ − 3); 10⁶·10¹⁸ = 10²⁴ ≤ 10²⁵; raw length 2 + 2 = 4, cut length 6; γ² = e^(−512ρ) | holds | C02 |
| 3.6(b), headline 3, Checks | s = (1,0,0), t = (0,1,0), u = (0.5,0.3,0.2), v = (0.4,0.4,0.2) | ζ = (0.1, −0.1, 0), σ′ = 0.1, τ = −0.1, ζ_0Δ = 0.1, ζ_1Δ = −0.1; general: abs(ζ_0)·abs(Δ) ≤ 2·8ε·6Θ, so abs(ζ_0) ≤ 96εΘ/γ² ≤ e^(−ρ)/2 iff 192 ≤ e^((10⁹ − 10⁷ − 513)ρ); at ρ = 32: 5.26 − 3.168·10¹⁰ ≤ −16416 | holds | none |
| 3.6(c) | v·s < λ − 4ε; v·s > λ + 4ε | v·s + 2ε < λ: both cuts kill; λ + ε < v·s − 2ε: both fix; cover: v·s − 2ε ≥ −3Θ − 2ε ≥ −8Θ | holds | none |
| 3.7(b), (c) | v_j = 0; v_j > 0 | v_j = 0: σ_j ≤ e^(−ρ), Z_j = Z′_j = x^tile_j, m_j = 0, T(0, 0) = A; v_j > 0: q = (i_j, v_j·r_p) a point, abs(r_q/r_p − σ_j) ≤ e^(−ρ); Σd = r_p, Σm = k | holds | none |
| 3.7 Checks | (1/3,1/3,1/3); (0.95,0.05,0) | 1/3 > e^(−32); third coordinate 0 ≤ e^(−ρ), m_2 = 0 | holds | none |
| 3.8(a), Check | ρ = 32 | 2·10¹¹ + 2·10¹⁰ = 2.2·10¹¹ ≤ 10¹²; 7.04·10¹² ≤ 3.2·10¹³ | holds | none |
| 3.8(d), Checks | char 0, 3, 2 | Σ_π value_π = Σ_t tri_w(E_t.x) = tri_w(v, v, v) = −2·s_p(e v); char 3: −2 = 1; char 2: v = 1, s_p(1) = 0 and (−2)⁻¹ = 0, both sides 0 | holds over every field | none |
| Conventions, witnesses | l = (0; 0, 1); shifts | other = (0; 1, 2); meet = (0; 0, 1), (0; 0, 2); away = (0; 1, 2), (0; 2, 1), first rays those of −meet; shift_1(a, b, c) = (b, c, a); 7·3·2 = 42 | holds | none |

## Duplication, ownership and suppliers

By object: no roadmap on main and no open roadmap pull request states a triform, slope bins, a reference folio or maps that carry admissible sums, other than the parts of this family that cite them from here (PressureLawsAndTaggedPacketsPartIX, open, takes 1.1(a), (b), (d), (f), 2.3(a), 2.5(a), (c), 3.6(a), 3.7(a) and 3.8(a)–(c) under the ids this design gives them). "Stencil" occurs on main in roadmaps on finite differences and in open roadmaps of the family ArithmeticTensorProductFormula, for other objects. The pinned Tau Ceti is not consumed. Mathlib at the pin: `Matrix.adjugate_mul` and `Matrix.adjugate_fin_two` (`Mathlib/LinearAlgebra/Matrix/Adjugate.lean`), `Matrix.det_fin_two` (`Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`), `Fintype.sum_prod_type` (the additive form of `Fintype.prod_prod_type`, `Mathlib/Data/Fintype/BigOperators.lean`), `Int.ceil` (`Mathlib/Algebra/Order/Floor/Defs.lean`). TateShafarevichFiniteness and DispersiveHarmonicAnalysis are on main; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open roadmaps earlier in the merge order.

Overlap check: read PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartIV, ArithmeticTensorProductFormulaPartVII, PressureLawsAndTaggedPacketsPartXII; nothing shared (PartVI owns the stage calculus, the selector and cut words, which this design cites; PartIX consumes the triform, patches and folios and owns corrections and tokens). No open pull request changes this roadmap, drops an id it cites, or defines one it cites only in a revision.

Supplier citations, resolved this round. PressureLawsAndTaggedPacketsPartVI is now an open pull request that adds the roadmap (head 513bead); I read it there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.5, 1.6, 2.7 | yes | yes: products of Ge and Le (1.3(a)), at most one rate (1.3(b)), s_p(1) = 0 (1.3(d)), marker laws (1.3(e)); maps linear for R, Hardy ports, forms, location of an input with 0 ≤ a ≤ r (1.5(a)–(c)); tracks All, scalar, T(0, 0) = A (1.6); the selector a form of rate r_p, its regimes for x of a rate above hi and below lo, select(x, 1) = s_p x for positive x (2.7(b)–(d)) | the supplier fixes a set J of axes and a spindle ι; seven axes with spindle 6 is its 1.5(f), 2.7(e) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9 | yes | yes: the two cut laws at a rate (1.3(e)); slopes, boxes, matching (1.4(b)–(d)); bins for monotone ticks, b − a ≤ e^g, size 65g, with t_a < s and −r < t_b (3.9(d)) | |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9, 3.13 | yes | yes: one cut of size 32g, a scatter with takes at 0 and slopes e^(−32g) on turn(l, u), a difference of size a + 1 (3.9(a)–(c)); words over another axis keep Mark and commute with high and box (3.13(a)) | |
| 2.4, 2.5 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9, 3.13 | yes | yes: forks of meet and away (1.4(a)); boxes at a rate r ≥ 0 with a ≤ b (1.4(c)); reads chain and keep slopes on other axes (3.13(a)) | C02 for 2.5 |
| 3.6, 3.7, 3.8 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 1.6, 3.9, 3.13 | yes | yes: a rooted element with Slope(l, a) and a slice at rate r ≥ 0 (1.4(b)); Like gives slice differences in the hue (1.6(a)); act(u) keeps All ports (3.13(a)) | |
| 1.1–3.8 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | no: a filing on the board, no design and no pull request | compared with the contract PressureLawsAndTaggedPacketsPartVI states for the same sections at its head (stages, ports, Ge, Le, rates, Mark, Slope, hues; watches with positive rooted values, the compact move at −e^(32g), bind with c + 1 ≤ a, n tasks when n ≤ e^(a − b)): the two agree | under Not verifiable |

Dependency check:

```
candidate: PressureLawsAndTaggedPacketsPartVIII is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
note: supplier PressureLawsAndTaggedPacketsPartVI of PressureLawsAndTaggedPacketsPartVIII is not in the merge order; it must be inserted before PressureLawsAndTaggedPacketsPartVIII
depcheck: 108 roadmaps, 490 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. Section check: 14 lines, all of one kind (PressureLawsAndTaggedPacketsPartV §2.3 six times, §2.4 eight):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartVI (pull request 8419 at 513bead)
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVIII/README.md:82: PressureLawsAndTaggedPacketsPartV §2.3: no roadmap has that name
sections: 14 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The 25 lines for PressureLawsAndTaggedPacketsPartVI of the earlier rounds are gone, since that part now has a pull request. The 14 that remain are true of the tree: PressureLawsAndTaggedPacketsPartV is neither on main nor in a pull request. As in the first two rounds I do not raise them as a finding: the citations are the ones the filed text makes (board issue 40984, "Owned elsewhere": Part V §§3 and 4), stating stages and games here would plan that part a second time, and no edit of this README clears them. The plan declares no gap and the README has no "must provide" line. Every list of another roadmap's sections on a `*Needs:*` line or in a Dependencies paragraph carries the full name and `§§`.

Source independence: 14 passages compared with 2 sources (the statements of the eight sections against the seven library files, the four manuscript places, and the comparison sentences of 2.5 and 3.7); none shared beyond formulas and at most five consecutive words in the description of the manuscript's compatible vectors (OAI26RHE line 12933); largest share OAI26lib, about 150 of about 160 locators; contents compared with OAI26lib: a folder of modules with no table of contents; the eight sections correspond to its seven files in the order the `*Needs:*` lines force (1.2 → 2.3 → 2.4 → 2.5 → 3.6 → 3.7 → 3.8, each needing the one before, with 1.1 beside 1.2), and the three layers are the roadmap's own grouping: independent.

Research link: the triform, tiles and the reference folio are the Lean form of the ternary operation of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), Lemma 3.122 with Definitions 3.123 and 3.124, used in that collection's formal proof of its packet estimates; README Summary and OAI26RHE pp. 251–253.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for the OpenAI library, whose declarations tri.sign, decompose, Compatible.close and Game.folio I opened; the manuscript is an unrefereed preprint. Field: mathematics. Personal mathematics: author OpenAI, no match with the pull request's author. Fit: rests on the family's Parts V and VI and Mathlib's Cramer's rule.

## Verified sound

- Sampled sections, 8 of 8, each read against its library file at commit 25d68c0 (fetched through the sources service from the authors' repository). Triform.lean: Interior with bounds 0 and 0.95 and total 1, corner = (0.9, 0.01), tri, sign for positive x with x·x = 1 and value (−2)·(slice), shift, lin1–lin3, diff, rate, grade over an additive commutative monoid, ge, graded, mark off the spindle, track, ink, exclude with 0.95·r < d_0, shape, Triple with its port, map and sub laws, Watch.tri_sum (OAI26lib lines 62–84, 114–118, 132–135, 179–181, 218–219, 242–244, 308–312). Binning.lean: Bounded, Near, mono, keep, flip, clip with 0 ≤ ε, Matches.keep, Mesh with n = ⌈rad/step⌉ + 1, edges, short, bound, near, mesh at size 65g for at most e^g labels, cover with the two markers at −rad·r. Preparation.lean: 32 ≤ p, exponents −256, 10⁷, −10⁹, the three meshes, room, sizes 600 and 10¹⁰, After, Small, Prepared with its three clauses, after_iff, Small.bound, Prepared.take, prepare at 2p. Separation.lean: sizes 2000, 3·10¹⁰, 10¹¹; Stencil with 3·radius; Row; Spec; Fence; Sound; Total; Total.trans; shelf; orient; clip; refine_row at 3q with Spec at 1000q and length 1; separate at q with 10¹⁰p ≤ q, 0 ≤ a, 0 ≤ b and Spec at 10⁶q, length 2. Triangle.lean: det, pick with the absolute value, Triangle on axes 0 and 1 with gap² ≤ abs(det), Tile with 10²⁵p and raw length 4, index_size 2·10¹¹, second at 10¹⁸p, decompose at p + 1, cut of length 6, Sound.read, fits. Simplex.lean: Pair with 2·10¹⁰, Compatible extending Interior with 4·eta, cramer, Compatible.close and anchor at e^(−p), Near.mark, Near.label and Near.cover off the spindle, post of length 2, Fits.sum, Fits.compatible. Patch.lean: Share, Children, Spare, Patch, value, Replaces, reference, fits, ink, Funded, track, Pages with 10¹², Folio, Sound and Eval with (−2)⁻¹ and "eventually in n", Sign as "1 or −1 at each index", Sign.int at 0, Sign.sq, Game.folio under CharZero at p + 1. All 153 names on the eight Locators lines exist in their files.
- Manuscript locators: Lemma 3.122 on p. 251 (OAI26RHE line 12806); Definition 3.123 and the paragraph after it, with raw minus the selectors at 0.9, on p. 252 (lines 12881–12893); "Three slots" from p. 252 to p. 253 (lines 12898–12931; six axes, the seventh for the selectors, an inverse-polynomial distance to the hull); Definition 3.124 and the claim after it on p. 253 (lines 12932, 12944); printed page numbers read from the running heads (lines 12805, 12860, 12915). The README's descriptions of these passages are accurate and in its own words. The author flagged no locator as unverified.
- All 25 Checks and the three witnesses of the Conventions evaluated: each is true and tests something.
- The eight `*Needs:*` lines and three Dependencies paragraphs: no cycle, no forward reference, no later roadmap; C02 is the one use not listed.
- No machine path, pull-request number, LaTeX delimiter, `gap:` token, "must provide" line or word of the process in the README or the plan; the plan's `gaps` list is empty and its consumer is PressureLawsAndTaggedPacketsPartIX. The manifest was not changed by this review. A design has no Lean file: this lane does not elaborate, and nothing was elaborated.
- Downstream use: the reference folio (3.8(c), (d); consumer PressureLawsAndTaggedPacketsPartIX, which cites 3.8(c) at its head), 6 clauses: field K → Mathlib; live game → PressureLawsAndTaggedPacketsPartV §2.4(b) (planned id); resolution → 2.3(a); sign → 3.8(a); Get at ρ + 1 → PressureLawsAndTaggedPacketsPartV §2.4(a), (c); folio with Sound → 3.8(a) with 2.5(a), 3.6(a), 3.7(a).
- Downstream use: decomposition into tiles (2.5(d)), 5 clauses: live game → as above; integer signal of size ρ → PressureLawsAndTaggedPacketsPartV §2.4(a); tiles and Sound → 2.5(a); Total → 2.4(a) with 1.1(f); the count → 2.4(b).
- Downstream use: the identity on signs (1.1(d)), 4 clauses: stage and point → PressureLawsAndTaggedPacketsPartV §2.3(d), (e); positive → §2.3(e); triform → 1.1(a) with PressureLawsAndTaggedPacketsPartVI §2.7; slice → PressureLawsAndTaggedPacketsPartV §2.3(d).
- Filed text: 8 sections compared, with the paragraphs before them (board issue 40984); departures: none. The repair touched no filed section. Every clause §1(a)–§8(c) is carried under its letter with its status; §8(c) keeps characteristic 0 and "proved in the collection's Lean development", with 3.8(d) beside it; the citations of Parts V and VI follow those parts to the ids planned for them. Regular maps, which the filed text lists under Part VI, are defined in 1.1(a), as the first two rounds recorded: Part VI at its head defines maps linear for a stage and no such notion, and 1.1(a) says that every map linear for R is regular. Beyond the filed text: 1.1(g), 2.5(b) for every γ > 0, 3.8(d), the Checks and witnesses; all true.

## Not verifiable

- PressureLawsAndTaggedPacketsPartV has no design, no pull request and no place in the merge order. Its cited ids §§2.3 and 2.4 are the ones the family plans; I compared every use with what PressureLawsAndTaggedPacketsPartVI states of those sections at its head and with the library's statements read in the files above, and found no disagreement, but the headings do not exist yet.
- PressureLawsAndTaggedPacketsPartVI is a draft pull request; its ids can still move.
- The library's Stage.lean, Form.lean, Knife.lean, Rates.lean, Boxes.lean, Scatter.lean and CutWord.lean, behind the statements of Parts V and VI, were not opened this round; the library was read as text and not built.
- Automatic checks set aside as false positives: none. The 14 unresolved lines of the section check are true of the tree as it is.

## Source issues

- none

## For the human reviewers

- Sequencing: PressureLawsAndTaggedPacketsPartV is a filing on the board with no design; the 14 section citations of its §§2.3 and 2.4 in this README resolve only when that part exists under the planned ids. PressureLawsAndTaggedPacketsPartVI is a draft pull request (head 513bead).
- Scope: 3.8(d) (every field) and 1.1(g) (every knife) go beyond the OpenAI library, which has the reference folio in characteristic 0 and the corner knife only; the README proves both in a few lines.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fbaec87f30811ccc641ed4a6d24238834cb0b5a2", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartVIII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
