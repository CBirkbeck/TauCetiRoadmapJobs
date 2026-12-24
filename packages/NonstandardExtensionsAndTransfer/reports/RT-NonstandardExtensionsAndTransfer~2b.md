<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44570#issuecomment-8029830448 -->
Red team round 2 pass b (claude) of 6866b3d

Verdict: accepted

**Source independence:** 11 passages compared with 3 sources (GN: proofs of Theorems 8.21, 8.26, 8.27, 8.28 beside the routes of 4.9(a), 3.4(c), 3.4(d), 4.9(c); DGL: proofs of Propositions 2.66, 2.67 and Theorem 2.78, the statement of Theorem 2.80 and the Notation beside 3.4(a)–(b), 4.7, 4.8 and 5.12; ADH: proofs of Lemmas 3.5.10–3.5.11 beside the route of 0.13), none shared: the same arguments in other words, runs of at most five common words; largest share GN, 19 of 38 citations of printed sources in the layers (DGL 16, ADH 3); contents compared with GN §8 and DGL Chapter 2: independent (both put the standard part first and GN puts saturation before overflow; 0.13, §1.1(d)–(e), 3.6, 4.8, 5.11, 5.12, 5.15 match no section of either; the order of Layers 1 to 4 is forced by the *Needs:* lines of 2.3, 3.4, 3.5 and 4.7).

**Research link:** Layers 1–4 are the framework of nonstandard methods in combinatorial number theory (Di Nasso, Goldbring and Lupini, 2018, Chapter 2, read); Layer 5 and §1.1(d)–(e) are the classical counterparts of the hyperfinite arguments of the OpenAI formal library (2026) toward statements on elliptic L-functions and ranks; README Summary and both sources.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for the fourth headline (§5.11, residues of hyperfinite sums at convex subrings), which no printed source states and OAI26lib carries (HMeasure.lean, REval.lean, read). Headlines 1–3: DGL (arXiv v2 read; the manifest names Springer LNM 2239, 2019, not opened); 0.13: ADH, Ann. of Math. Studies 195, Princeton 2017 (arXiv v7 read). Field: logic. No author match found.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2) in this second pass. One small correction and one format note, neither blocking. Round 1 raised no finding; its six small corrections and three format notes are all repaired at this head, and no repair introduced an error (table below). The whole README (530 lines) and the whole `Suggested.lean` (235 lines) were read again and recomputed, with fresh attention to what round 1 could not reach: the nine files of the formal library other than Saturation.lean (now opened, declaration by declaration), the Tau Ceti declarations of §1.1(d) with their hypotheses, the clause-by-clause claim of 5.15 that each listed result has a route by transfer alone, and the reach of §5.11(g).

## Round 1: every earlier remark, checked at this head

Round 1 had no P1 or P2 finding in either pass. Its small corrections and format notes:

| Round 1 remark | Repaired passage at this head | Status |
|---|---|---|
| pass a, C01 (Part IV named as a consumer) | Downstream consumers: "The planned roadmaps HyperfiniteLengthCategories (Parts I–III, V and VI), SimultaneousNearMinimizers and VerticalFluxReductionPartII cite this roadmap" | repaired. Witness: the filed text of Part IV on the board does not name this roadmap; those of Parts I–III, V, VI, SimultaneousNearMinimizers and VerticalFluxReductionPartII do (§§3, 5(e), 6, 7(a), 8, 11(f)). |
| pass a, C02 (where 0.13 belongs) | Layer 0 opening and Scope: "They belong to the valuation theory of ordered fields, in the roadmap ValuationsOfOrderedFields and its layer on convex valuation rings" | repaired. That roadmap is a filed target on the board, so naming it is allowed; no edge is created (dependency check below). |
| pass a, C03 (§1.14(d) restated the definition of proper) | §1.14(d): "Properness is not inherited: the diagonal image of a proper ultrapower is an elementary substructure that is not proper"; §5.15(d): "which need not be proper: the diagonal image d(𝔉) is the trivial extension" | repaired; recomputed: along a non-principal U on ℕ, [i ↦ i] ∉ d(ℕ), while the sort ℕ of d(𝔉) is d(ℕ). True. |
| pass a, C04 = pass b, C02 (`[Infinite K]`, `hX` unused) | docstrings of `nonempty_iInter_of_isGood` ("for finite `K` the conclusion is `hfip` at `Finset.univ`"), `stdPart_hsum_linear` and `residue_hsum_le_of_null` ("for `X` empty every sum is `0` and the conclusions hold as well") | repaired in the "keep and explain" form. Both docstring claims recomputed and true; the filed text (board issue 41519, §§8 and 11) carries "κ infinite" and "X nonempty", so keeping them is no departure. |
| pass a, N01 (§3.4 citation split) | "(a) and (b) are DGL, Propositions 2.66(2)–(3) and 2.67, p. 19; (c) and (d) are GN, Theorems 8.24–8.27, pp. 53–54 (internal induction 8.26, overflow and underflow in *ℝ 8.24–8.25, infinitesimal prolongation 8.27)" | repaired; each number opened (DGL lines 1111–1124; GN lines 2247–2271) and matches its clause. |
| pass a, N02 (`sequence_bound`) | Conventions, Sources: "Hull.lean, declaration Stage.sequence_bound" | repaired; Hull.lean declares `sequence_bound` inside `namespace Stage` (its lines 62 and 96). |
| pass b, C01 (DGL proves §4.7(a) on ℕ) | §4.7: "For an ultrafilter on ℕ that is not principal, (a) is DGL, Theorem 2.78, p. 21, proved there by a diagonal choice of the same kind, with the remark after its proof that it extends to every countably incomplete ultrafilter" | repaired; DGL lines 1197–1211 say this, printed p. 21; Definition 2.71 and Theorem 2.78 are in References. |
| pass b, N01 (5.15 *Needs:*) | 5.15 *Needs:* and Layer 5 Dependencies now begin "0.13, 1.1, 1.2, 1.14, 2.3, …" | repaired; no cycle (section check below). |

## C01 — Clause (g) of 5.11 carries "(e)" over to every ordered field K, but the closing sentence of (e) does not survive the change

§5.11(g) says that (e) holds for every convex subring of *K "with *K in place of *ℝ" (line 404). Read literally this includes the last sentence of (e), that for the ring of finite elements the residue map followed by the isomorphism of §0.13(e) is st and the laws are (a)–(d). That sentence needs an ordered embedding ℝ → *K, which §0.13(e) assumes and a general K does not give: for K = ℚ and U principal, *ℚ = ℚ, the finite elements are ℚ and the residue field is ℚ, not ℝ. The laws of (e) themselves do carry over (their route uses only the ordered field, §3.6(d) and 0.13(a)–(d); recomputed for K = ℚ). It would be enough to write "Then the laws of (e), without its closing sentence on the standard part, and (f) without (2) and (3), hold …".

## N01 — The *Needs:* line of 5.10 omits 2.3, whose notion clause (d) uses

§5.10(d) is about an internal set X and an internal map F (2.3), and its route cites §3.4(e) and §3.5(d)–(e); the *Needs:* line (line 380) and the Layer 5 Dependencies list 1.2, 3.4 and 3.5 only. 2.3 is reached through 3.4, so no order changes; add "2.3" to both lists.

## Verified sound

Counts: 16 declarations of `Suggested.lean` read (10 theorems, 6 definitions) and compared with their elaborated types; 15 sections with every clause, route, Check and Example read; 42 locators opened in this pass (GN 19, DGL 20, ADH 3) and 31 declarations of the formal library in ten files; 48 Check and Example bullets recomputed; 6 supplier citations on *Needs:* lines and 6 prose comparisons opened; the Tau Ceti and Mathlib declarations listed below opened at the pins.

### Headline theorems and `Suggested.lean`

Headlines of the Summary: (H1) Łoś's theorem for many-sorted structures; (H2) properness exactly for countably incomplete U, and countable saturation; (H3) overspill; (H4) standard parts of hyperfinite weighted sums and residues at convex subrings up to null sets. H2: `const_surjective_nat_iff`, `countable_saturation` (and `nonempty_iInter_of_isGood`); H3: `overspill`; H4: `stdPart_hsum_linear`, `stdPart_hsum_mono`, `stdPart_hsum_sq_le`, `residue_hsum_le_of_null`, `exists_null_of_hsum_mem_nonunits`. H1, transfer, the internal definition principle and 1.14/5.15 are named in the module docstring as not statable, with the missing carrier (a many-sorted language; the pin has `FirstOrder.Language` for one sort only). No padding found by the one-tactic probe; no `sorry`'d data, no `set_option`, no `lemma`, no `variable` line; every Lean name occurs in the README and the reverse; the header follows the module form used on main.

### Adversarial pass: the table

W is an ultrafilter on ℕ that is not principal, N = [i ↦ i].

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `exists_ultrafilter_wellOrderedProduct`, §1.1(e) | C = ∅; C = {0}; C = {0<1}; C = ω+1 at c = ω | ∅: product a point, vacuous. {0}: both sides "W₀-most a, q a", V = W₀. {0<1}: V = {S : W₁-most a₁, W₀-most a₀, (a₀,a₁) ∈ S}, both sides agree at c = 0, 1. ω+1: the condition at c = ω makes V the product of W_ω (outer) with the restriction of V below ω; the marginals of the finite products are compatible (the (n+1)-fold product restricted to the first n coordinates is the n-fold one). Route (i)–(iii): at c′ > c the set {c ≤ c″ < c′} is in the tail filter | true | none |
| Check "direction of the product" | x(0) > x(1) | for every a₂ the set {a₁ > a₂} is cofinite, in W: holds V-most | agrees with the Lean at c = 1, p a x = (x 0 > a) | none |
| `const_surjective_nat_iff` | U principal; U = W; U countably complete | true/true; false/false (N ≠ const n; {i ≥ n} ∈ W, empty intersection); fibres of x form a countable partition, one in U | true | none |
| `internalSet`, `IsInternal`, `hyperfiniteSet`, `internalApply`, `hsum` | σ = const s; [i ↦ {0..i}]; F = [i ↦ (· + i)] at N; S = [i ↦ {1..i}], F = const 1 | *s; {M ≤ N}; 2N; [i ↦ i] = \|X\| | the README's objects | none |
| `overspill`, §3.4(a)–(e) | B = {M ≤ N}; U principal, B = ℕ; C of (b) second claim; prolongation set at n ∈ ℕ | that N; excluded by `hU`; every infinite N lies in C, so C ∩ ℕ ≠ ∅; for m ≤ n ∈ ℕ, m·\|s(m)\| < 1 | true | none |
| §3.5, §3.6 | \|{N..N}\| = 1; telescoping g = n², N = 3; E_{n ≤ N} n/N | 1; 1+3+5 = 9; (N+1)/(2N), st = 1/2 | true | none |
| `countable_saturation`, §4.7 | X_n = {0 < x < 1/n}; U principal, X_n = {m ≥ n}; A empty | 1/N common; excluded by `hU`; `hfip 0` false | true | none |
| `IsGood`, `nonempty_iInter_of_isGood`, §4.8 | K = ℕ; U principal with X α = {m ≥ n(α)}; route f(s) = J_{#s} ∩ {⋂ S_α ≠ ∅} | G_n = ⋂_{s ⊆ {0..n}} f s refines every f: every U is good at ℕ; principal U is good at every K and the intersection is empty, so `hU` is needed; f antitone, f(∅) = I, s_i finite | true | none |
| §4.8(b), §4.9(a)–(d) | X = *ℕ along W; X₀ = ∅, X ≠ ∅ = Y; N_m = N − m | ≤ 𝔠 sets X ∖ {x}, empty intersection; no map X → ∅; ⌊N/2⌋ ≤ N − m | true | none |
| §0.13(a)–(e) | ℤ_(2) ⊆ ℚ; ℝ(t), t infinitesimal, x = −t; A ⊆ A′ = ℝ(t); P_2 in ℚ | 1/2 ∈ [0,1] ∖ ℤ_(2); π(−t) = π(0) with −t < 0; m_{A′} = {0} ⊆ m_A; ℚ | true; (e) is `ofArchimedean_stdPart` with `ofArchimedean_injective` | none |
| `stdPart_hsum_linear`, §5.11(a) | X = {1..N}, w = 1/N, F = G = 1, a = b = 1/2; C < 0; X = ∅ | \|1\| ≤ 1; 1 = ½ + ½; `hF` false; 0 ≤ 0 and 0 = 0 | true | none |
| `stdPart_hsum_mono`, §5.11(b) | w = 1, F = 1/N, G = 0; w = 1/N, F(1) = N | st F ≤ st G but I(F) = 1: excluded by `hm`; st F(1) = 0 (junk value), I(F) = 1: excluded by `hF` | true with both hypotheses | none |
| `stdPart_hsum_sq_le` | w = 1/N, F = n/N, G = 1 | (1/2)² ≤ (1/3)·1 | true | none |
| `residue_hsum_le_of_null`, (f)(1) | A finite elements, ν = {1}, F = 1_{1}, G = 0; A = *ℝ | I(F) − I(G) = 1/N ∈ m_A; m_A = {0}, conclusion I(F) ≤ I(G) | true | none |
| `exists_null_of_hsum_mem_nonunits`, (f)(2) | F = 1_{1}; F = 0 | c = 1/N, b = N^{−1/2}, ν = {1}, I(1_ν) = 1/N ≤ b; ν = ∅ | true | none |
| §5.11(e), (f)(3), (f)(4), (g) | (e) monotonicity with π(ε) → 0⁺; A = finite ⊆ A′ = P_N, point {1}; K = ℚ, U principal | a ≤ b + e·m for all e > 0 gives a ≤ b; 1/N null at A, a unit at P_N; laws of (e) hold in ℚ, its closing sentence does not (residue field ℚ) | laws true | C01 |
| §5.10(a)–(d), §5.12 | x = −N, r = −5; F = 1 − 1/n on {n ≥ 1}; evens in {1..N} | st(−N) = 0 > −5, so "finite" is needed and stated (Mathlib `stdPart_le_of_le` has `0 ≤ mk x`); sup 1 attained at an infinite n; ⌊N/2⌋/N ≈ 1/2 | true | N01 |
| §1.14, §5.15(a)–(d) | identity of 𝔉; each clause of (a) for a transfer route: §2.3(c) internal choice, §3.5(a) "*S hyperfinite iff S finite", §3.5(c) first sentence, §5.12(c) | trivial extension: not proper, ℕ internal; choice is transfer of the axiom of choice for R ⊆ A × B; e(S) ∈ *Fin(A) iff S ∈ Fin(A), with ext injective; "a set of cardinality n is {a₁..a_n}" for each n; internal bijection by transfer | true | none |
| Check 5.15 "saturation is not a consequence of properness" | the union of an elementary chain 𝔐₀ ≺ 𝔐₁ ≺ …, each with an element c_n of *ℕ above *ℕ of the one before | the sets {x > c_n} are internal, have the finite intersection property and empty intersection | true | none |

Context: no `variable` line; `↑C` and `↑n` are `Filter.Germ.const`; `a • F` is the germwise action, `w * F ^ 2` is `w * (F ^ 2)`; `A.nonunits` is `ValuationSubring.nonunits` (contains 0).

### Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at its open head | yes: the paragraph on countably incomplete ultrafilters gives the three equivalent forms and the principal and countable cases | also used by the Conventions |
| 4.7 | MetricUltraproductsOfNormedRings §5.1 | yes, at its open head | yes: any filter, n → ∞ along it, nonempty X_i, P_m(i) decreasing and nonempty for most i | the sets A are nonempty, as 𝒮 requires |
| 4.7 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes (the map tending to infinity) | |
| 4.8 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes (members with empty intersection) | |
| 5.10 | MetricUltraproductsOfNormedRings §3.1 | yes | yes: a real family bounded for U-most i has exactly one limit along U | (c) |
| 5.10 | MetricUltraproductsOfNormedRings §3.5 | yes | yes: along a countably complete U every family is bounded U-most and a class is 0 exactly when its terms vanish U-most | (b) |

Comparisons opened: MetricUltraproductsOfNormedRings §§3.6 and 5.3; SaturationAndQuantifierElimination §§0.3 and 0.4 on main (Keisler's theorem with `Countable L.Symbols` and `¬ CountableInterFilter U`); MeasurableCardinalsAndUltrapowers §2.1 and Layer 4 on main. Each says what the README says of it. No citation has the form the tools misread. The end-goal roadmaps of the Summary are named as goals, not as suppliers, and create no edge.

Pinned declarations opened in this pass: Tau Ceti `FirstOrder.Language.aElementary_iSup` (nonempty index, directed family, any fragment), `aElementary_firstOrder_iff`, `Fragment.firstOrder`, in the three files the README names; Mathlib `ArchimedeanClass.stdPart` (junk value 0 off the finite elements), `stdPart_eq_zero`, `stdPart_le_of_le`, `lt_of_stdPart_lt`, `mk_sub_pos_iff`, `mk_sub_stdPart_pos`, `stdPart_map_real`, `ofArchimedean`, `ofArchimedean_injective`, `ofArchimedean_stdPart`, `FiniteResidueField.mk`; `Filter.Germ.compTendsto`, `map₂`, `LiftRel`, `LiftPred`, `instField`, `instLinearOrder`, `instIsStrictOrderedRing`, `const_lt_iff`; `Ultrafilter.map`, `bind`, `of`, `Filter.hyperfilter`; `boundedFormula_realize_cast`; `Substructure.isElementary_of_exists`; `ValuationSubring.nonunits`; `Set.OrdConnected`; `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul`, `card_union_add_card_inter`, `card_product`; `Hyperreal`, `Hyperreal.stdPart_coe`. Each is in the file the README gives.

Formal library (OAI26lib), ten files opened: Boot.lean `G`; Hull.lean `Stage.sequence_bound`; Runtime.lean `tr_eq`, `tr_and`, `tr_or`, `tr_not`, `tr_ex`, `tr_all`; Internal.lean `IPred`, `ipred_ext`, `IsHFinite`, `hcard`; Saturation.lean `extend_seq`, `overspill`, `saturation_ipred`, `saturation`; StrongSat.lean `strong_sat` (predicates indexed by ℕ → ℕ on an internally finite type of bounded internal cardinality, as the README says); Extrema.lean `nearMax_exists`, `Legal.exists_mod_bound`, `Legal.exists_max`, `Legal.exists_min`; HMeasure.lean `heval_const`, `heval_mono`, `heval_add`, `heval_cs`, `heval_prod`, `heval_comm`; REval.lean `reval`, `reval_res`, `reval_mono`, `reval_add`, `reval_cs`, `reval_comm`; StdPart.lean `HasSt` with `unique`, `add`, `mul`, `le`. All exist with the forms the README gives them.

Locators opened, with the printed page read from the running head: GN Theorems 1.9 (p. 6), 1.11 (p. 7), 2.19 (p. 16), Exercise 1.10, Lemmas 8.6–8.7 (p. 49), Example 8.9 and Theorem 8.11 (p. 50), Exercise 8.16 (p. 51), Definition 8.17, Exercise 8.19, Theorem 8.21 (p. 52), Definition 8.22, Corollary 8.23, Theorems 8.24–8.27 (pp. 53–54), Theorem 8.28 (p. 54); DGL Definition 2.1, Proposition 2.41 (p. 14), Definition 2.44 and Theorem 2.46 (p. 15), Proposition 2.50 (p. 16), Definition 2.53 (p. 17), Proposition 2.60 (p. 18), Definition 2.64, Remark 2.65, Propositions 2.66–2.67 (p. 19), Definitions 2.71, 2.73 and Exercise 2.72 (p. 20), Proposition 2.75 and Theorem 2.78 (p. 21), Theorem 2.80 (p. 22), Theorem A.12 and Corollary A.13 (p. 110), the definition of δ(A, I) in the Notation; ADH Lemmas 3.5.10–3.5.11 (p. 148) and the ordered residue field (p. 149). Each supports the claim it is cited for, with the restrictions the README states.

Policy: the pull request changes only the package folder and its reports; no gap token, no "must provide", no pull-request number, no machine path in the README or the docstrings; every section has a *Needs:* line and a locator or the statement that it is the roadmap's own. The one planned statement (convex subrings) is section 0.13 of this roadmap, with the sentence saying where it belongs, and its record in `additions.json` names this roadmap as supplier.

Dependency check, as run:

```
depcheck: 106 roadmaps, 467 edges, 0 problem(s)
```

Section check, as run:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MetricUltraproductsOfNormedRings (#7675 at bab5dad)
sections: 0 finding(s) against 2cd83c7b4018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Filed text

Compared with the filed text of board issue 41519, §§1–12 and its unnumbered parts, clause by clause. Every lettered clause is carried with its hypotheses and quantifier order in 1.1, 1.2, 2.3, 3.4, 3.5, 3.6, 4.7, 4.8, 4.9, 5.10, 5.11, 5.12; the status (every route complete) is carried by the Routes convention; the closing clause of filed §8(b) on the hyperfinite set {0, …, N} is in the route and the Check of 4.8. The filed citations of MetricUltraproductsOfNormedRings follow that text to its present ids (§§3.1, 3.5, 3.6, 5.1, 5.3, and LengthSpacesAndPointedLimitsDictionary §1.7 for countable incompleteness); those of ValuationsOfOrderedFields, which is neither on main nor an open pull request, are carried as Mathlib's declarations and as section 0.13 here, as the accepted design planned. The end goal of the filed "Why it matters" is the Summary's first paragraph, in the README's own words. No filed statement was found false. Beyond the filed text: 0.13, 1.14, 5.15, §3.6(d), §5.11(g), the Lean file and the Tau Ceti citation, reviewed like the rest (C01 concerns §5.11(g)).

Filed text: 12 sections compared; departures: none

Source independence: 11 passages compared with 3 sources (GN: proofs of Theorems 8.21, 8.26, 8.27, 8.28 beside the routes of 4.9(a), 3.4(c), 3.4(d), 4.9(c); DGL: proofs of Propositions 2.66, 2.67 and Theorem 2.78, the statement of Theorem 2.80 and the Notation beside 3.4(a)–(b), 4.7, 4.8 and 5.12; ADH: proofs of Lemmas 3.5.10–3.5.11 beside the route of 0.13), none shared: the same arguments in other words, runs of at most five common words; largest share GN, 19 of 38 citations of printed sources in the layers (DGL 16, ADH 3); contents compared with GN §8 and DGL Chapter 2: independent (both put the standard part first and GN puts saturation before overflow; 0.13, §1.1(d)–(e), 3.6, 4.8, 5.11, 5.12, 5.15 match no section of either; the order of Layers 1 to 4 is forced by the *Needs:* lines of 2.3, 3.4, 3.5 and 4.7).

Research link: Layers 1–4 are the framework of nonstandard methods in combinatorial number theory (Di Nasso, Goldbring and Lupini, 2018, Chapter 2, read); Layer 5 and §1.1(d)–(e) are the classical counterparts of the hyperfinite arguments of the OpenAI formal library (2026) toward statements on elliptic L-functions and ranks; README Summary and both sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for the fourth headline (§5.11, residues of hyperfinite sums at convex subrings), which no printed source states and OAI26lib carries (HMeasure.lean, REval.lean, read). Headlines 1–3: DGL (arXiv v2 read; the manifest names Springer LNM 2239, 2019, not opened); 0.13: ADH, Ann. of Math. Studies 195, Princeton 2017 (arXiv v7 read). Field: logic. No author match found.

The `Scope:` line is the earlier review's, carried as it stands; the decision it names is still in force, and in this pass HMeasure.lean and REval.lean were opened.

## Not verifiable

- The printed page "p. iv" of DGL's Notation and Conventions: the definition of δ(A, I) is there (DGL lines 116–117), but the extraction shows no page numeral on that page.
- The Springer edition of DGL and the Princeton edition of ADH: the README cites the arXiv versions, which were read; the printed numbering was not compared.
- What the consumers' own READMEs say: HyperfiniteLengthCategories and its parts, SimultaneousNearMinimizers and VerticalFluxReductionPartII exist on the board as filed targets only; their filed texts cite the sections the Downstream consumers paragraph names, and nothing more could be compared.
- Elaboration: no Lean was run in this pass; the elaborated types of the 16 declarations were read, not recomputed.

## Source issues

- **Error** in GN at Theorem 8.21, printed p. 52: the source says every map from a small subset of an internal set A into an internal set B extends to an internal map A → B; it should be assumed that B is nonempty or A is empty; affects a stated result.
- **Misprint** in DGL at Proposition 2.75 (proof), printed p. 21: the source says the family for a point a consists of the finite Y ⊆ X with a ∈ X; it should be a ∈ Y; affects nothing.
- **Misprint** in DGL at Notation and Conventions, printed p. iv: the source defines Fin(S) as the set of F ⊆ X with X finite; it should be the set of finite F ⊆ S; affects nothing.

## For the human reviewers

- Licence: OAI26lib (openai/math, commit 25d68c0) is recorded in `sources.toml` as Apache-2.0, class `author-page`, machine-written and not refereed; the README cites it by file and declaration and copies no line.
- Scope: the fourth headline (§5.11) rests on no printed source, only on OAI26lib; the `Scope:` line takes it as covered by the maintainers' decision 1.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6866b3da10834b01b7828f8f059d02a8762532c6", "job": "RT-NonstandardExtensionsAndTransfer~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
