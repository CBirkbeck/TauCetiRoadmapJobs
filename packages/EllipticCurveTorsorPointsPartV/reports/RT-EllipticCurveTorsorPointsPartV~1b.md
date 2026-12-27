<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47711#issuecomment-8118414325 -->
Red team round 1 pass b (claude) of 4b89702

Verdict: needs_changes

**Source independence:** 21 passages compared with 2 sources (the 12 items of the closing comparison, the Summary's first headline and 3.13 against OAI26TSF §2.9, pp. 37–40; 1.1, 1.2, 1.3(b)–(d), 3.9, 3.15(a)–(c), 4.18(a) and 5.20 against the OAI26lib files Jets/Arena, Switches, Spec/Theta, Spec/Stage, Spec/Catalog and Spec/Main), none shared beyond formulas and lists of hypotheses that can be written one way; largest share OAI26lib, 20 of the 21 locator paragraphs; contents compared with OAI26lib: independent (it is a folder of Lean files with no table of contents; five sections merge two or three files each, and the order of the sections is forced by the needs lines 1.2←1.1, 1.3←1.2, 3.9←3.8, 3.13←3.9, 3.11, 3.12, 3.15←3.9–3.14, Layer 4←Layers 1–3, 5.20←all). Ten of the roughly 37 library files the README cites were read; the others were not (see the human reviewers' section).

**Research link:** The headline is the last step of the finiteness of Ш of elliptic curves over ℚ in OpenAI (2026): manuscript §2.9 (Proposition 2.24) and §30, and the formal library's reduceToSeed. Its conclusion is the finiteness of Ш(E/ℚ), which TateShafarevichFiniteness on main formulates. Rests on the README's Summary and on OAI26TSF and OAI26lib Spec/Main.lean, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib (github.com/openai/math, unrefereed; reduceToSeed, Arena, Switch, SeedOutput, Wide read there). Field: number theory, passes. No cited author matches the pull request's author. Nine suppliers are not yet on main.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) 3.12(b) rests on EllipticCurveEnvironmentsPartIII 1.1(e), a roadmap this one may not yet consume

   An implementer of 3.12(b) (a point of order prime to p keeps its order under red_e) is sent to a section nobody can open as a supplier: EllipticCurveEnvironmentsPartIII is not on main, is not an open pull request of the roadmap repository, and is absent from the merge order (this roadmap is at line 642; EllipticCurveEnvironments is at 93 and its Part II at 173; there is no Part III line). On the board it has a filed target only; the latest review of its design in this checkout (`packages/EllipticCurveEnvironmentsPartIII/reports/REV-DESIGN-EllipticCurveEnvironmentsPartIII~3.md`, line 4) reads "needs_changes", and no accepted design text is in the tree. The citation stands on the needs line of 3.12 (line 395), in the route of 3.12(b) (line 387), in the Conventions table (line 42), in the Dependencies of Layer 3 (line 485) and under `### From TauCetiRoadmap.EllipticCurveEnvironmentsPartIII` (lines 734–736). 3.12(b) carries 3.12(d), 3.13 (the torsion pole), 3.15(d) and so both headlines, and the first Check of 4.17. The package already met the same situation for LocalDifferentsThroughEmbeddingsPartIII and resolved it by writing the statements here; this one was left as a citation.

   The smallest repair is the same move: state the clause in this roadmap, as a clause of 3.12 with its own route from EllipticCurveEnvironmentsPartII 2.7 (the disc function and its ultrametric law) and the local parameter x/y on near(e), with the sentence saying that it belongs with the local parameter of EllipticCurveEnvironmentsPartIII, and drop that roadmap from the needs line, the Dependencies, the Conventions table and the supplier contracts. Test it on the instance of the first Check of 3.12: at p = 3 on y² = x³ + x the points of order 3 lie in near(e), so the hypothesis |n|_e = 1 must remain in the clause. (If only the good primes were wanted, HeightsRationalPointsAndObstructions §1.18 on main owns the injectivity of reduction on prime-to-p torsion at good reduction; but 3.12(b) and (d) are stated at every pad, and the Check of 3.12(d) uses a pad at 3, so the general clause is the one to write.)

2. **F02** (P2) The Conventions say every T1 theorem other than 5.20(c)–(d) restates a declaration proved in the formal library; 1.3(a) and 2.5 state more than the library has

   A reader takes the sentence under **Statuses** (line 54) as the statement of what is machine-checked, and the maintainers' scope decision rests on that. It is not true of two T1 items. In OAI26lib, Op/VPlace.lean declares VPlace, mk, rep, mk_eq_mk, weight, the Nonempty and Fintype instances, weight_pos, sum_weight_mul and sum_weight, and nothing else: the bijection of VPlace(K, p) with the primes of O_K above p, and the size e_𝔭·f_𝔭 = [K_𝔭 : ℚ_p] of a class, which 1.3(a) states and whose route (line 142) argues from LocalDifferentsThroughEmbeddings 3.5(e) and 3.9(b), are not declarations of that file. Spec/Cube.lean states `Job u`, `Requests u = Fin u.d ⊕ Job u` and `scale_bounds (i : Requests u)` for the d and Γ of a parameter u only, with finiteness as an instance; 2.5 (line 188) is stated "for every d ≥ 1 and every finite abelian group Γ" with the count (3^d − 1)·#Γ. Both items are true and their routes are complete; only the claim about the library is too strong.

   Repair: extend the list of exceptions in that sentence, for example "other than 5.20(c), 5.20(d), the clauses of 1.3(a) on the primes above p and the size of a class, and 2.5 beyond the d and Γ of a parameter, which are argued here". The status lines of 1.3 and 2.5 need no change.

**Summary.** Two findings (both P2), two small corrections and one format note. Every identity, inequality, Check and worked example of the twenty sections was recomputed and none is false; every supplier clause that could be read states what is used. The two findings are a supplier that this roadmap may not consume yet (3.12(b)) and one sentence of the Conventions that says more about the formal library than the library contains.

Source independence: 21 passages compared with 2 sources (the 12 items of the closing comparison, the Summary's first headline and 3.13 against OAI26TSF §2.9, pp. 37–40; 1.1, 1.2, 1.3(b)–(d), 3.9, 3.15(a)–(c), 4.18(a) and 5.20 against the OAI26lib files Jets/Arena, Switches, Spec/Theta, Spec/Stage, Spec/Catalog and Spec/Main), none shared beyond formulas and lists of hypotheses that can be written one way; largest share OAI26lib, 20 of the 21 locator paragraphs; contents compared with OAI26lib: independent (it is a folder of Lean files with no table of contents; five sections merge two or three files each, and the order of the sections is forced by the needs lines 1.2←1.1, 1.3←1.2, 3.9←3.8, 3.13←3.9, 3.11, 3.12, 3.15←3.9–3.14, Layer 4←Layers 1–3, 5.20←all). Ten of the roughly 37 library files the README cites were read; the others were not (see the human reviewers' section).

Research link: The headline is the last step of the finiteness of Ш of elliptic curves over ℚ in OpenAI (2026): manuscript §2.9 (Proposition 2.24) and §30, and the formal library's reduceToSeed. Its conclusion is the finiteness of Ш(E/ℚ), which TateShafarevichFiniteness on main formulates. Rests on the README's Summary and on OAI26TSF and OAI26lib Spec/Main.lean, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib (github.com/openai/math, unrefereed; reduceToSeed, Arena, Switch, SeedOutput, Wide read there). Field: number theory, passes. No cited author matches the pull request's author. Nine suppliers are not yet on main.

## C01 — Three roadmaps that have no text are spoken of in the present tense as owners or consumers

LocalDifferentsThroughEmbeddingsPartIII is on no branch, in no open pull request and has no board package, yet 1.3(a), 3.8, 3.9, 3.10, 3.14(a), 4.19 and the Scope paragraph say the statements "belong with" its fractions of embeddings, places above a prime and auxiliary Galois fields (lines 131, 278, 310, 339, 430, 582, 690). AbelianTorsorPointsPartVI is a filed target without a design, yet 2.5 says it "treats" jobs and requests, 2.7 that it "writes encodings and keys of the same shape", and the Downstream consumers that it "takes" eight items (lines 192, 239, 686). The paragraph on (H2) cites "ExistenceOfInitialSquares, its section 6.23" (line 642), an id that no readable text carries (its filed target has §23 in Layer 6). A reader who searches for any of the three finds nothing. Say once, in Scope and ownership, that these roadmaps are planned and not yet written, and write "would treat", "would take"; nothing else changes.

## C02 — The monotonicity of Often in the field, used in 4.19(e), ends in a citation of a roadmap that does not exist

4.19(e) (line 595) passes Often from F_i to K by EllipticCurveTorsorPointsPartIV 1.8(a). That section exists and states the monotonicity, but in its accepted design its status is "cited" from LocalDifferentsThroughEmbeddingsPartIII 2.8(a), with no route (`packages/EllipticCurveTorsorPointsPartIV/design/README.md`, lines 282–292). This roadmap already owns the counting of fractions of embeddings (4.19(a)–(b)); a third clause there would close the chain in one line: for number fields K ⊆ K′, each ring map K → ℂ_p has exactly [K′ : K] extensions to K′, so the set s′ of the maps K′ → ℂ_p restricting into s has #s′ = [K′ : K]·#s ≥ a·[K′ : ℚ], and a pad e with e|_K′ ∈ s′ has e|_K ∈ s.

## N01 — Two needs lines omit a section their statements use

4.18(c)–(d) use Ind, level and allowance of 1.1(a), and 4.19(c) uses "can shift" of 1.2; neither id is on the needs line of its section (lines 564, 599). Both are reached through 4.16 and 4.17, so no order changes.

## Questions for the author

- 3.15(d), 5.20(b)–(d) and the status lines of 3.8 and 3.9 say "T1 given the instance of the class of place data" while the routes written here use no class and LocalDifferentsThroughEmbeddings 3.8(g) proves the instance. The filed text (§15, §20, board issue 42647) has this status, so it is carried; would "T1" with the sentence on the collection's route read more plainly? I could not decide this from the filed text alone.

## Verified sound

Counts: 0 Lean declarations (one `#check`, of `WeierstrassCurve.sha`, whose elaborated type is `{K} [Field K] [NumberField K] (W : WeierstrassCurve K) → AddSubgroup (H1 …)`, as the docstring says); 20 sections read with every lettered clause; 14 locators into OAI26TSF verified (§2 p. 16; §2.9 and Lemma 2.18 p. 37; Definition 2.19 p. 38; Definitions 2.20–2.22 p. 39; Definition 2.23, Proposition 2.24 and (2.4) p. 40; the choice of B and m₀, W p. 38; §30 p. 599; the printed page numbers equal the page positions, read from the running heads); 10 of the cited OAI26lib files read (Spec/Main, Jets/Arena, Switches, Spec/Stage, Spec/Catalog, Spec/Theta, Op/VPlace, Spec/Cube, Spec/Events, Spec/Closure) and the declarations the README names found in each; 53 Checks and the 5 Examples paragraphs read, every one with a computation recomputed; 106 supplier citations checked (table below); 14 Mathlib and 2 Tau Ceti declarations opened at the pins with the files the README gives.

Headline theorems (from the README): one field for all requests, 3.15(d); realisation, 5.20(a); the reduction to seeds, 5.20(b)–(c); Tau Ceti's Ш, 5.20(d). None statable at the pins; each is named in the module docstring with the carriers it lacks.

### The adversarial pass

| statement | instances tried | values on each side | result |
| --- | --- | --- | --- |
| Parameters (Conventions) | exponents of X | P = X^100; D = X^(100B) = X^(2·10^10) = P^B; d = X^10000 = P^100; P^101 = 2^(10100t), P^103 = 2^(10300t); log P = 100 log X = L | agree |
| 1.1(a) | A = 2000, B = 2·10^8 | cap = X^(100A) = X^200000; X^(−50B) = X^(−10^10) | agree |
| 1.1 Checks | K = ℚ; z of order 2^j; z of order 6 | no i in ℚ; δ_e(2^j z) = δ_e(0) = 0 ≠ 1; 2^k z has order 6 (k = 0) or 3 | hold |
| 1.2 Checks | M of one element; a(m) = a(m′) | χ constant works; χ additive forces sh(m) + action(σ)(Σβt) = χ(0) = 0; equal tags give equal sh + action(σ)(Σβt) | hold |
| 1.3(a) | ℚ(i) at 2, 3, 5; sum of weights | one class of 2 maps (weight 1) at 2 and 3; two classes of 1 map (1/2, 1/2) at 5; Σ e_𝔭f_𝔭/n = 1 | holds |
| 1.3(b) passage | a = f∘a′; a′(c)(m) = m | χ′ = χ∘f_c gives χ′(a′) = χ(a); with a′ = id every hit shifts (χ(m) = sh(m) + action(σ)(Σβt)) | holds, one way only |
| 1.3 Mass | ev = ∅ | [K : ℚ] ≥ 1 > 0 | holds |
| 2.4 Check | y² = x³ − x | 4a³ + 27b² = −4; good primes p ≥ 5; ℚ(E[15]) unramified at p ≥ 7 (p ∤ 15); {2, 3, 5} suitable | holds |
| 2.5 | d = 1, 3; all ε_i = 1; least index i₀ | 3^d − 1 edges (2, 26); max scale 2^d − 1 = 1, 7; scale = 2^(i₀)·(odd) ≠ 0 | holds |
| 2.6(b) | exponents | log(2^d P^(10B)) = X^10000 log 2 + 2·10^11 log X ≤ X^10100; m ≤ \|scale\|·period < 2^d·period | holds |
| 2.6(c) | t = 101, 102; P = 7 | 10200·102 = 1040400 > 10300·101 = 1040300 (fails); 10200·103 = 1050600 = 10300·102 (holds); ⌈e^7⌉ = 1097 ≥ 512; 2e^P + 2 ≤ e^(2P) for e^P ≥ 3 | holds for t ≥ 102 |
| 2.7(a) | row count; x = 0, y = 0 | d·n + 200Bt ≤ 6000100·X^10001 + 4·10^10·X ≤ X^200000; digits in {0, 1}; all β = 0 | holds |
| 2.7(b) | expansion | Σβ·hor = [ℓ]bγ + horiz; Σβ·ver = bΣε_i o_i + horiz + y = tag | agree |
| 3.8(c) | n = 2, w = 10; w = e − 1 | root 10.099 > e with \|w\| + 1 = 11 > e; root 2.1775 ≤ 2.7183 at equality | holds; hypothesis needed |
| 3.8(d) | ℂ_2, n = 2, w = 0; ℂ_5, n = 2, w = 1 | roots ±1, \|2\|_2 = 1/2 < 1 (p ∣ n); roots (1 ± √5)/2, \|√5\|_5 = 5^(−1/2) < 1 (\|w\| = 1) | both hypotheses needed |
| 3.8(e) | K = ℚ(i), S = {2, 5}; S = ∅ | w = 5(1 + i): 2^(−1/2) at 2, 1/5 at both places over 5; 2 + i has value 1 at one place over 5; w = 0 for S = ∅ | holds |
| 3.9(a) | ℚ(i)/ℚ at 2 and 5 | not calm at 2, diffLog(ℚ(i), 2) = 2·log 2/2 = log 2 > 0; calm at 5, diffLog = 0 | holds |
| 3.9(b) | root equation; T = ∅ | g(θ)^n − 1 = g(w)g(θ), of value rad(K₀, e∘g)·1; q ∤ n as n is a prime above T; nothing asked for T = ∅ | holds |
| 3.10(a) | F = ℚ(2^(1/3)), q = 3 | disc(X³ − 2) = −108, v₃ = 3, c = log 3; batch ℚ(2^(1/3), ζ₃) has disc −2⁴·3⁷, diffLog = (7/6) log 3 ∈ (c, 2c] | holds; c alone fails |
| 3.11 | S = {2, 3}; S = ∅; k = 0 | b = 6, a = 48, a² = 2304; l = 7: #GL₂ = 2016 ∣ 48²·7 = 16128 (quotient 8); l = 2311 prime: v(v + 2) = 5340720 = 48·111265, δ = 1 + 48·2318 = 111265, #GL₂ = 28510953055200; fee(S, 2) = 0.693 + 7.742 = 8.436 ≥ 8 log 2 = 5.545; b = 1, a = 3 | holds |
| 3.12(b) | y² = x³ + x at p = 3 | ψ₃ = 3x⁴ + 6x² − 1; x² = −1 ± (2/3)√3; \|x\|₃ = 3^(1/4); ρ = 3^(−1/8) < 1 | p ∤ n needed |
| 3.12(d) | l′ = 2 with q = l = 3; n₀ = 0 | 2(x + y + 0) = 2P ∈ near(e); n₀ = 0 gives x = y = 0, ord(red z) = 0 (infinite order), 2^k·red z ≠ 0 | holds; l′ > 2 needed |
| 3.13 | Z = ∅; T = ∅; q ∉ V ∪ {l, l′} | no avoidance asserted for Z = ∅ (3.15 uses Z ∪ {0}); such q is unramified in K, so not in the clause | holds |
| 3.14 | K = ℚ(i), p = 5, σ conjugation | (e∘above(σ))(i) = e(−i) ≡ 3 when e(i) ≡ 2; στ⁻¹ inertial at v gives τ⁻¹σ inertial at v∘τ | holds |
| 3.15(d) | L = 256; #S ≤ L^(1/4) | 2·256^(7/4) + 256 = 33024 ≤ 65536; the three chains diffLog(K) ≤ diffLog(K₁) ≤ diffLog(K₀) ≤ 2c with c = L√L (over S) and c = log q + P^110 (hot q) | holds |
| 4.16(b)–(c) | q = 2; P^110 for P^111 | P^111·(log q)/2 ≥ 4P^110·(log q/log 2) ≥ 2 log q + 2P^110; with P^110 the right side is P^110·0.347 < 2P^110; (d + 1)P^1011 ≤ 2P^1111 ≤ P^2000 | holds |
| 4.16(d) | covering | g(σ)·above(τ)⁻¹ covers σ⁻¹τ·τ⁻¹ = σ⁻¹; g(σ)·A − A = H − g(σ)∗H with H = above(τ)⁻¹∗hor | agree |
| 4.17(b)–(c) | σ = 1; shift identity | action(σ)(−Σβ(μ − action(σ)⁻¹ν)) + action(σ)(Σβμ) = Σβν | agree |
| 4.18(d) | exponents of X | 2·6000100 + 200 − 4·10^10 = −39987999600 ≤ −2·10^10; 4X^(−2·10^10) ≤ X^(−10^10); d²/D = X^(20000 − 2·10^10) ≤ 1; 2(1 + X^20.5) ≤ X^22 | holds |
| 4.19(a) | n = 4, #s = 3, #s′ = 2; I = ∅ | #(s ∩ s′) ≥ 1 = (b − a)n; 3/8 would need 2; Often(K, 1, true) by the set of all maps; d·P^(−200) = P^(−100) | sharp |
| 4.19(b)–(c) | ℚ(i), p = 5, a = 1/2 | exactly one of two branches; X^(−40) − X^(−10000) ≥ X^(−40)/2; 1 − P^(−100) ≥ 1 − 1/X | holds |
| 4.19(d) | n = 0; coarse vertical point | stamp 0 of (0·T, 0); Σε_i(P_i − 2^i ctr_T) reduces to mark(Σε_i o_i) = ver_j(o)(∗) | holds |
| 5.20(a) | tags and targets | Σβμ = tag(o(mk(v∘σ)), ε, x, y, b); Σβν = horiz(o(mk v), x) + [ℓ]bγ; d + 1 fields F_0, …, F_(d−1), F_j | agree with 1.3(c) |
| 5.20(c) | N = 4; trivial twist | periods ≤ 3 divide 24; the trivial twist has period 1 and is killed by 1, so N ≥ 2 | holds |

Lean versus README: `Suggested.lean` has no theorem; its docstring's description of 3.15(d) and 5.20(a)–(d) agrees with the README (the conclusion of (d) through EllipticCurveTorsorPoints 4.16(g), which exists and states the finiteness of `WeierstrassCurve.sha` under (LE)).

README against the formal library: the fields of Arena and Switch, Hit, CanShift, Avoid, Follows, Light (Jets/Arena.lean), Realizes with its two bounds, target, Prepared with its order of quantifiers (one switch for both ℓ), SeedOutput (Switches.lean), Source, Centered, Ready, Pole, Wide with the nonempty finite family (Spec/Stage.lean), Calm, Opens and the statement of theta (Spec/Theta.lean), Rates and Supplied (Spec/Catalog.lean), batch_bound and batch_unram for any F (Spec/Closure.lean), and reduceToSeed with its two hypotheses (Spec/Main.lean) are what 1.1–1.3, 3.9, 3.10, 3.15, 4.18 and 5.20(b) say.

Pinned declarations opened: `Nat.exists_prime_lt_and_le_two_mul_eventually` (512 ≤ n), `Nat.forall_exists_prime_gt_and_modEq`, `Nat.exists_infinite_primes`, `Matrix.card_GL_field`, `IsDedekindDomain.exists_forall_sub_mem_ideal`, `NumberField.Embeddings.card`, `IsGalois.card_aut_eq_finrank`, `IsAlgClosed.exists_root`, `algebraicClosure`, `PadicComplex`, the Galois instance of a compositum (FieldTheory/Galois/GaloisClosure.lean), `addOrderOf`, `QuotientAddGroup.mk'`, `Real.log`; Tau Ceti `WeierstrassCurve.sha` and `WeierstrassCurve.Affine.Point.reduction` (its definition sends 0 and the affine points with 1 < v(x) to (0 : 1 : 0), as the comparison of 3.12 says).

Comparisons with main: HeightsRationalPointsAndObstructions §1.18, EllipticCurves §4.2, TateShafarevichFiniteness §§2.1(iii) and 3.1 exist and say what the Compare lines say.

Needs lines: every id of another roadmap carries that roadmap's name (family roadmaps without the sign, the others with it, as the Conventions announce); no list after a single opener, no shorthand.

### Supplier citations

The five family suppliers were read in their accepted designs in this checkout (`packages/<Name>/design/README.md`), EllipticCurveEnvironments, PressureLawsAndTaggedPackets and its Part III in their package READMEs.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | EllipticCurveTorsorPoints 1.1 | yes | yes | (a) parameter and scales, (c) edges |
| 1.1 | EllipticCurveTorsorPoints 2.2 | yes | yes | E(K), algebraic points |
| 1.1 | EllipticCurveEnvironments §1.1 | yes | yes | (b) grids G_n ≅ (ℤ/n)² |
| 1.1 | EllipticCurveEnvironments §4.11 | yes | yes | (b) good primes, (c) δ_w, (d) δ_w(0) = 0 |
| 1.1 | LocalDifferentsThroughEmbeddings 1.1 | yes | yes | Amb, AutC, fixing |
| 1.1 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | restrictions |
| 1.1 | LocalDifferentsThroughEmbeddings 2.3 | yes | yes | pads |
| 1.1 | LocalDifferentsThroughEmbeddings 3.8 | yes | yes | "inertial at v" in statement 2 of (b); the README writes the definition out |
| 1.1 | PressureLawsAndTaggedPackets (Conventions) | yes | yes | Arch K, finite places, R_K |
| 1.1 | PressureLawsAndTaggedPacketsPartIII (Conventions) | yes | yes | Unram, diffLog (with its 3.6) |
| 1.2 | EllipticCurveTorsorPoints 2.2 | yes | yes | |
| 1.2 | EllipticCurveTorsorPoints 2.4 | yes | yes | height |
| 1.2 | EllipticCurveEnvironments §4.11 | yes | yes | δ_e |
| 1.2 | LocalDifferentsThroughEmbeddings 2.3 | yes | yes | |
| 1.3 | EllipticCurveTorsorPoints 1.1 | yes | yes | (c) horiz, tag |
| 1.3 | LocalDifferentsThroughEmbeddings 3.5 | yes | yes | (e) the maps inducing 𝔭 number e_𝔭f_𝔭 |
| 1.3 | LocalDifferentsThroughEmbeddings 3.9 | yes | yes | (a) centre, (b) equal centres iff equal absolute values |
| 1.3 | PressureLawsAndTaggedPackets (Conventions) | yes | yes | |
| 2.4 | EllipticCurveTorsorPoints 2.4 | yes | yes | (a) all but finitely many primes good |
| 2.4 | EllipticCurveTorsorPoints 3.9 | yes | yes | (a) |
| 2.4 | EllipticCurveEnvironments §4.11 | yes | yes | |
| 2.4 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | composita are number fields |
| 2.4 | LocalDifferentsThroughEmbeddings 3.8 | yes | yes | (c) cofiniteness of Unram |
| 2.5 | EllipticCurveTorsorPoints 1.1 | yes | yes | (c) edges |
| 2.6 | EllipticCurveTorsorPoints 1.1 | yes | yes | (b) limits |
| 2.6 | EllipticCurveTorsorPoints 3.6 | yes | yes | twists, killed |
| 2.6 | EllipticCurveTorsorPoints 3.13 | yes | yes | (a) Input: p ∉ S, P ≤ log p ≤ 2P, p ≤ M, log M ≤ P^103, killed, P^(10B)-hard |
| 2.6 | EllipticCurveTorsorPoints 4.14 | yes | yes | (b) hardness from the period, (e) scaling |
| 2.7 | EllipticCurveTorsorPoints 1.1 | yes | yes | |
| 3.8 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (a)–(c) |
| 3.8 | LocalDifferentsThroughEmbeddings 3.5 | yes | yes | (d), (e) |
| 3.8 | LocalDifferentsThroughEmbeddings 3.9 | yes | yes | (b) |
| 3.8 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes | yes | (a) uniformisers, (b′)(i) idx = e_𝔭 |
| 3.9 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (e) hull, Galois criteria |
| 3.9 | LocalDifferentsThroughEmbeddings 2.3 | yes | yes | (a) |
| 3.9 | LocalDifferentsThroughEmbeddings 2.4 | yes | yes | (b) ur, inertia |
| 3.9 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes | yes | laws 2, 4; (c) |
| 3.9 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes | yes | stab, idx, rad; (f) with c = 0 |
| 3.9 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes | yes | the class holds |
| 3.10 | LocalDifferentsThroughEmbeddings 1.1 | yes | yes | (e) |
| 3.10 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (a), (e) |
| 3.10 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes | yes | laws 3, 8, 9, 10 |
| 3.10 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes | yes | (h) last break |
| 3.10 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes | yes | |
| 3.11 | EllipticCurveTorsorPoints 3.9 | yes | yes | (b) degree divides #GL₂(ℤ/m) |
| 3.11 | EllipticCurveTorsorPoints 3.11 | yes | yes | (b), for p ∤ m, no goodness asked |
| 3.12 | EllipticCurveEnvironmentsPartII 2.7 | yes | yes | (a)–(b): ρ = max(1, \|x\|)^(−1/2), even, ultrametric |
| 3.12 | EllipticCurveEnvironmentsPartIII 1.1 | no text may be consumed | not checkable | R01 |
| 3.12 | EllipticCurveTorsorPoints 2.2 | yes | yes | (a) |
| 3.12 | EllipticCurveTorsorPoints 2.3 | yes | yes | (e) |
| 3.12 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (b) |
| 3.13 | EllipticCurveTorsorPoints 3.9 | yes | yes | (b) |
| 3.13 | EllipticCurveTorsorPoints 3.10 | yes | yes | (c) good p ∤ m |
| 3.13 | EllipticCurveEnvironments §1.1 | yes | yes | (c) a point of order n |
| 3.13 | EllipticCurveEnvironmentsPartII 4.14 | yes | yes | (c) δ = ρ at a standard place |
| 3.13 | LocalDifferentsThroughEmbeddings 3.8 | yes | yes | (c) |
| 3.13 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes | yes | (c) |
| 3.13 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes | yes | (f) composita |
| 3.13 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes | yes | |
| 3.14 | EllipticCurveTorsorPoints 2.2 | yes | yes | |
| 3.14 | EllipticCurveTorsorPoints 3.9 | yes | yes | (a) |
| 3.14 | EllipticCurveTorsorPoints 3.10 | yes | yes | (c) |
| 3.14 | EllipticCurveEnvironments §4.11 | yes | yes | good primes are ≥ 5 |
| 3.14 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (b) |
| 3.14 | LocalDifferentsThroughEmbeddings 2.4 | yes | yes | |
| 3.14 | LocalDifferentsThroughEmbeddings 3.5 | yes | yes | (d) |
| 3.14 | LocalDifferentsThroughEmbeddings 3.8 | yes | yes | |
| 3.14 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes | yes | (c) |
| 3.14 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes | yes | (a) the maps congruent to e\|_K on O_K |
| 3.14 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes | yes | |
| 3.15 | EllipticCurveTorsorPoints 1.1 | yes | yes | |
| 3.15 | EllipticCurveTorsorPoints 3.9 | yes | yes | |
| 3.15 | EllipticCurveTorsorPoints 3.13 | yes | yes | (b) Fine |
| 3.15 | EllipticCurveEnvironments §1.1 | yes | yes | |
| 3.15 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | |
| 3.15 | LocalDifferentsThroughEmbeddings 3.8 | yes | yes | |
| 3.15 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes | yes | (c): localDiff ≤ log p + log[K : ℚ]; law 10 |
| 3.15 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes | yes | |
| 4.16 | EllipticCurveTorsorPoints 3.6 | yes | yes | (b) dependence on g\|_K; centres over padQ e |
| 4.16 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | |
| 4.16 | LocalDifferentsThroughEmbeddings 2.4 | yes | yes | |
| 4.16 | LocalDifferentsThroughEmbeddings 3.8 | yes | yes | (c) |
| 4.16 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes | yes | |
| 4.16 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes | yes | (b), (f), (i), (k) |
| 4.16 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes | yes | |
| 4.17 | EllipticCurveTorsorPoints 2.3 | yes | yes | (e) ρ_(w·g)(P) = ρ_w(g·P) |
| 4.17 | EllipticCurveTorsorPoints 3.6 | yes | yes | (b) g∗ctr(e∘g) = ctr(e) |
| 4.17 | EllipticCurveEnvironmentsPartII 4.14 | yes | yes | |
| 4.18 | EllipticCurveTorsorPoints 2.4 | yes | yes | (b) |
| 4.18 | EllipticCurveTorsorPoints 3.6 | yes | yes | |
| 4.18 | EllipticCurveTorsorPoints 3.7 | yes | yes | (c) finite orbits |
| 4.18 | EllipticCurveTorsorPoints 3.13 | yes | yes | (d) Approx, with the two heights and rates |
| 4.18 | EllipticCurveTorsorPoints 4.14 | yes | yes | (e) |
| 4.18 | EllipticCurveTorsorPointsPartIV 5.21 | yes | yes | the approximation property holds |
| 4.19 | EllipticCurveTorsorPoints 2.3 | yes | yes | last clause of (e) |
| 4.19 | EllipticCurveTorsorPoints 3.6 | yes | yes | (b) |
| 4.19 | EllipticCurveTorsorPoints 3.13 | yes | yes | (c) Often |
| 4.19 | EllipticCurveTorsorPoints 4.14 | yes | yes | (e) centres of n·T |
| 4.19 | EllipticCurveTorsorPointsPartIV 1.8 | yes | yes | (a); its own support is C02 |
| 4.19 | LocalDifferentsThroughEmbeddings 2.3 | yes | yes | (d) |
| 5.20 | EllipticCurveTorsorPoints 3.13 | yes | yes | |
| 5.20 | EllipticCurveTorsorPoints 4.14 | yes | yes | (b), (d) |
| 5.20 | EllipticCurveTorsorPoints 4.15 | yes | yes | (a), (b) |
| 5.20 | EllipticCurveTorsorPoints 4.16 | yes | yes | (d), (LE), (g) |
| 5.20 | EllipticCurveTorsorPoints 4.17 | yes | yes | (c), (d) |
| 5.20 | EllipticCurveTorsorPointsPartIV 5.21 | yes | yes | |

Merge order: EllipticCurveTorsorPoints (640), its Part IV (641), LocalDifferentsThroughEmbeddings (638), its Part II (639), EllipticCurveEnvironments (93), its Part II (173), PressureLawsAndTaggedPackets (62) and its Part III (560) precede this roadmap (642). The dependency check printed:

    depcheck: 177 roadmaps, 1053 edges, 0 problem(s)

The section check printed:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
    sections: 0 finding(s) against cde074ff3b10 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither check can read the suppliers that are board packages only; neither reports EllipticCurveEnvironmentsPartIII (R01).

Ownership: searched by object in main and the open heads for the unit trinomial, the simultaneous uniformiser, places above a prime as classes of embeddings, the batch, fresh primes and seed outputs; the only overlap is PressureLawsAndTaggedPacketsPartIII 3.6(d′) (the case S = {p} of 3.8(e)), which the README names. No supplier addition is made (`additions.json` is empty), and none is needed for a roadmap on main: every supplier section used is in a roadmap that is itself not on main.

Policy: no pull-request number, no `lemma`, no `set_option`, no line number of a library file, no machine path; the pull request changes only the package folder.

Filed text: 21 sections and the preamble compared; departures: none. Recorded moves, each forced by the merge order and each carrying the filed statement: §§3(a), 8, 9, 10, 14(a), 19(a)–(b) (filed "cited" from LocalDifferentsThroughEmbeddingsPartIII, which has no text) and §5 (filed "cited" from AbelianTorsorPointsPartVI, a target whose filed text cites this roadmap) are stated here with routes; the filed citations of AbelianTorsorPointsPartV §1 and of Part III §11(e) follow to EllipticCurveTorsorPoints 1.1 and 2.3(e), which state the same objects (read there); PressureLawsAndTaggedPackets §§14, 16 are its 5.4 and 5.8; Part IV §21 is its 5.21. Statuses of §§15, 18 and 20 are carried; (H2) stays a hypothesis; the twelve differences of §21 are all present.

## Not verifiable

- EllipticCurveEnvironmentsPartIII 1.1(e): no design text of that roadmap is in the tree (R01).
- The suppliers that are board packages were read in their accepted designs; the texts of their packages, if later than the designs, are not in this checkout.
- About 27 of the OAI26lib files the README cites (Spec/Starter, Timing, Encoding, Keys, Trinomial, Uniform, Fresh, Reduction, Avoid, Pole, Lifts, Action, Term, Light, Follow, Table, Terms, Heights, Stamps; Twist/GridBounds; Statement; Assembly/Top; ShaFiniteness.lean; the files of the seven classes) were not opened; the description of the three classes in the paragraph on (H2) was compared with the filed text only.
- Elaboration: no Lean was run; the file has one `#check`, whose printed type is the one quoted above.

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib has the largest share of the locators (20 of 21 locator paragraphs); 10 of about 37 cited files were read, at commit 25d68c0. Wording and arrangement were not compared with the other files.
- **Licence.** 1.1 and 1.2 list the fields of the library's structures `Arena` and `Switch` one for one, in prose (lean/OAI/NumberTheory/ShaFiniteness/Jets/Arena.lean, Apache-2.0; the filed text says the licence's copyright line is not filled in).
- **Suppliers.** Six cited roadmaps exist only as board designs (not on main, no open pull request); one of them, EllipticCurveEnvironmentsPartIII, has no accepted design and no merge-order line (R01).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4b89702de8d680b0f047bb26c767e7ab4940f451", "job": "RT-EllipticCurveTorsorPointsPartV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
