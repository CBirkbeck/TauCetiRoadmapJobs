<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47711#issuecomment-8117766612 -->
Review (claude) of 4b89702

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources, none shared; largest share OAI26lib, 20 of the 21 locator lines (OAI26TSF is cited in the closing comparison only); contents compared with OAI26lib (no table of contents) and with OAI26TSF §2.9: independent.

**Research link:** the headlines are the step "one field for all switches" (OAI26TSF, Proposition 2.24) and the reduction that OpenAI's 2026 machine-written preprint and its Lean library use toward the Tate–Shafarevich conjecture for elliptic curves over ℚ, as TateShafarevichFiniteness §§2.1 and 3.1 formulate it; rests on the README's Summary and on both sources as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the unrefereed OAI26lib (openai/math), which carries 3.15(d) (Spec/Stage.lean, wide) and 5.20(b) (Spec/Main.lean, reduceToSeed), both read at commit 25d68c0. Field: number theory. No cited author matches the pull request's author. Fit: serves TateShafarevichFiniteness on main.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding. Every statement I recomputed holds, the fifteen sampled sections agree with the formal library at their locators, all 33 cited supplier sections exist and state what is used, and `Suggested.lean` elaborates with no theorem (none of the headlines is statable at the pins, and the module docstring says why). There are two small corrections (one sentence on statuses that claims more provenance than the cited file has; three roadmaps named in the present tense that have no text anywhere) and three format notes, none blocking.

## C01 — The sentence on statuses says every T1 theorem restates a declaration of the formal library, and two clauses of 1.3(a) do not

A reader who opens the cited file to read 1.3(a) against it will not find two of its clauses. The Conventions, under "Statuses" (line 54), say that a theorem marked T1, other than 5.20(c) and 5.20(d), restates a declaration of the collection's library proved there, at the locators given. The locator of 1.3(a) is SF/Op/VPlace.lean; that file (63 lines) declares the quotient, `mk`, a representative, the weight as a fraction of the ring maps, its positivity and the two sum formulas, and nothing about primes of O_K. The bijection of VPlace(K, p) with the primes above p and the formula #c = e_𝔭·f_𝔭 = [K_𝔭 : ℚ_p] are argued in the README from LocalDifferentsThroughEmbeddings §§3.5(e) and 3.9(b); the route is complete and both clauses are true (ℚ(i) at 2, 3, 5: classes of sizes 2; 2; 1 and 1).

The smallest change: add 1.3(a)'s two clauses to the exceptions of that sentence ("…other than 5.20(c), 5.20(d) and the comparison of 1.3(a) with the primes above p, which are argued here"), as the sentence already does for 3.8(e).

## C02 — Three roadmaps are named, in the present tense and one with a section id, that have no text a reader can open

A reader who looks for them finds nothing. LocalDifferentsThroughEmbeddingsPartIII is named in 1.3(a), 3.8, 3.9, 3.10, 3.14(a), 4.19 and in Scope and ownership as the roadmap the general statements "belong with"; it is not on main, not among the open roadmap pull requests, not in the merge order, and has no folder among the board's packages. AbelianTorsorPointsPartVI is said to "treat" jobs and requests (2.5), to "write encodings and keys of the same shape" (2.7), to "treat" arenas, encodings, catalog and stage (Scope) and to "take" eight items from this part (Downstream consumers); on the board it is a filed target only, with no design and no place in the merge order. The paragraph on (H2) cites ExistenceOfInitialSquares "its section 6.23"; that roadmap too is a filed target only, so no heading carries the id 6.23.

No stated result depends on any of the three (this roadmap owns the statements, and says so). The smallest change: say in each place that the roadmap is planned and outside this one ("belongs with a planned roadmap on number fields inside ℂ, LocalDifferentsThroughEmbeddingsPartIII"; "the planned AbelianTorsorPointsPartVI would take…"), and cite the closing statement of ExistenceOfInitialSquares in words, without the id.

## N01 — Six suppliers are cited on the needs lines without the section sign

The needs lines and the Dependencies write `EllipticCurveTorsorPoints 1.1`, `LocalDifferentsThroughEmbeddingsPartII 1.2` and the like for six roadmaps, and the Conventions (line 46) explain the two forms. The house form is the roadmap's name with `§`. The name stands before every id, so no id is ambiguous; the sign and the removal of the explaining sentence are for the port.

## N02 — Three Checks and one Compare line use supplier sections their needs lines do not list

The first Check of 1.1 uses EllipticCurveTorsorPoints §3.9(a); the Check of 2.4 uses EllipticCurveTorsorPoints §3.10(c); the Layer 1 Examples use EllipticCurveEnvironmentsPartII §4.14(a); the Compare line of 3.8 uses PressureLawsAndTaggedPacketsPartIII §3.6(d′). List them, or mark them "used by the Check only".

## N03 — "the catalogues of SimultaneousFeasibilityOfPrices"

That roadmap writes "catalog" and "catalogs" throughout; a reader searching for "catalogue" finds nothing there.

## Verified sound

**Elaboration.** `lake env lean` on `packages/EllipticCurveTorsorPointsPartV/Suggested.lean`, from the content checkout: exit 0, no error, no warning, no `sorry` (the file states no theorem); the only message is the type of `WeierstrassCurve.sha`. One import (the Tau Ceti module that declares `sha`), no `set_option`, no sorry'd data, no declaration, so the one-tactic probe and the `#check @name` comparison have nothing to run on. No padding.

**Headline theorems** (from the Summary): one field for all requests (3.15(d)); realisation (5.20(a)); the reduction to seeds (5.20(b)–(c)); Tau Ceti's Ш (5.20(d)). None is statable at the pins: each needs the metrized theta model with its δ_e and ρ_e, the canonical height, local differents and inertia at isomorphisms ℂ ≅ ℂ_p, and arenas or SeedOutput built on them; I confirmed that none of these carriers is in the pinned Mathlib or Tau Ceti (the conclusion of 5.20(d), `WeierstrassCurve.sha`, is at the pin; its hypothesis is not). The module docstring names all four with what each lacks. Nothing stands in for them.

**Library declarations opened at the pin** (24 backticked names; the ones a statement rests on, with file): `Nat.exists_prime_lt_and_le_two_mul_eventually` (hypothesis 512 ≤ n; NumberTheory/Bertrand.lean), `Nat.forall_exists_prime_gt_and_modEq` (q ≠ 0, a coprime to q; NumberTheory/LSeries/PrimesInAP.lean), `Nat.exists_infinite_primes`, `Matrix.card_GL_field`, `IsDedekindDomain.exists_forall_sub_mem_ideal` (distinct primes, exponents e i; RingTheory/DedekindDomain/Ideal/Lemmas.lean), `NumberField.Embeddings.card`, `IsGalois.card_aut_eq_finrank`, `IsAlgClosed.exists_root` (degree ≠ 0), `algebraicClosure`, `PadicComplex`, the instance for the compositum of two Galois intermediate fields (FieldTheory/Galois/GaloisClosure.lean), Tau Ceti `WeierstrassCurve.sha` and `WeierstrassCurve.Affine.Point.reduction` (its docstring and body: infinity and points with a pole of x go to (0 : 1 : 0), as 3.12 says).

**Sources, the sampled sections.** Read in OAI26lib at commit 25d68c0, file by file, and compared field by field with the README: 1.1 and 1.2 (SF/Jets/Arena.lean: cap, Index, dF, lvl, allowance, Arena with its 16 fields, h, Hot, Avoid, Follows, Light, Switch, Hit, CanShift); 1.3 (SF/Switches.lean: Realizes with mass and branches, Realizes.mono, Offsets, target, Prepared, SeedOutput; SF/Op/VPlace.lean, see C01); 2.4 (Sp/Starter.lean); 2.5 (Sp/Cube.lean, scale_bounds); 2.6 (Sp/Timing.lean: Timing, Timing.input with period = m and killed, timing, private dyadic with the constant 10200 and pick_prime); 2.7 (Sp/Encoding.lean, Sp/Keys.lean); 3.10 (Sp/Closure.lean: batch_bound through last_break, batch_unram); 3.12 (Sp/Reduction.lean, Sp/Avoid.lean); 3.14 (Sp/Lifts.lean, Sp/Action.lean); 3.15 (Sp/Stage.lean: Source, mark, Centered, Ready, Pole, Wide, wide, private starter_exc and room; the route of the README follows the term step by step); 4.16 (Sp/Term.lean in full; declarations of Sp/Light.lean and Sp/Follow.lean); 4.17 (Sp/Table.lean); 4.18 (Sp/Catalog.lean in full; declarations of Sp/Terms.lean and Sp/Heights.lean); 5.20 (Sp/Main.lean: private realize, reduceToSeed with hypotheses Seed.Approx and "for every E, eventually no SeedOutput"; SF/Assembly/Top.lean: impossible with exactly the seven classes named; ShaFiniteness.lean: main; SF/Statement.lean: Sha, MainStatement; SF/Initial/Theory.lean and Launch.lean (six class arguments); SF/Edge/Interface.lean; SF/Flags/Basic.lean; SF/Ops/Theory.lean, SF/Ops/Proof.lean, SF/Tape/Proof.lean, fetched for this review through the sources service). Every declaration name the README gives for these sections is in the file it names. No author-flagged unverified locator exists.

**The manuscript's locators** (OAI26TSF): §2.9 opens on printed p. 37 with Lemma 2.18; Definition 2.19 p. 38; Definitions 2.20–2.22 p. 39; Definition 2.23 and Proposition 2.24 p. 40; the setting (geometrically simple X over F) p. 16; §30 "Proof of finiteness and applications" p. 599. The twelve differences were read against the text: items 1, 2, 3, 4, 5, 6, 8, 9, 10 and 12 match what the manuscript states (for instance W = 2^⌊30001·log₂P⌋ and m₀ = ⌊P^100⌋ on p. 38; (2.4) on p. 40).

**Adversarial pass.**

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, scales | t arbitrary | P = X^100; D = X^(100B) = X^(2·10^10) = P^B; d = X^10000 = P^100; P^101 = 2^(10100t), P^103 = 2^(10300t) | consistent | none |
| 1.1(c) avoidance | z = 0; order 2; order 6; order 3 | δ_e(0) = 0 ≠ 1; 2z = 0 fails at k = 1; orders of 2^k·z: 6, 3, 3, …; ±z | Check true; the variant δ_e(z) = 1 would admit order 2 | none |
| 1.2 shifting | one marker; equal tags; χ additive | χ constant works; a(m) = a(m′) forces sh(m) + action(σ)(Σβ_i(m)t_i) equal; additive χ with tag 0 forces sh(m) = action(σ)(−Σβt) | both Checks true | none |
| 1.3(a) | ℚ(i) at 2, 3, 5 | e·f = 2·1; 1·2; 1·1 twice; weights 1; 1; 1/2 + 1/2 | sums 1; class size = local degree | C01 (provenance only) |
| 1.3(b) passage | a = f_c∘a′ | χ∘f_c(a′(m)) = χ(a(m)); f may depend on c = mk(v∘σ), χ on σ | holds; one way only | none |
| 1.3(b) mass | ev = ∅ | [K : ℚ] ≥ 1 > 0 | never realises | none |
| 2.4 | y² = x³ − x | 4a³ + 27b² = −4; good primes: all p ≥ 5; ℚ(E[15]) may ramify at 5 | {2, 3, 5} suitable, minimal | none |
| 2.5 | d = 3; zero map; d = 1 | scales of the 26 edges: {±1, …, ±7} (enumerated), none 0; zero map 0; d = 1: ±1 < 2 | holds; nonzero edge needed | none |
| 2.6(b) | exponents | log(2^d·P^(10B)) = X^10000·log 2 + 2·10^11·log X ≤ X^10100 | holds | none |
| 2.6(c) | t = 101, 102; P = 7 | 10200·102 = 1040400 > 10300·101 = 1040300; 10200·103 = 1050600 = 10300·102; e^7 = 1096.63, ⌈·⌉ = 1097 ≥ 512; 2e^P + 2 ≤ e^(2P) once e^P ≥ 3 (8 ≤ 9) | holds from t = 102 | none |
| 2.7 | count; x = 0, y = 0 | d·n + 200Bt ≤ 6000100·X^10001 + 4·10^10·X ≤ X^200000; Σβ·ver = b·Σε_i o_i + horiz + y = tag | holds | none |
| 3.8(c), (d) | n = 2: w = 10; w = e − 1; ℂ_2, w = 0; ℂ_5, w = 1 | roots 10.0990; 2.17752 ≤ 2.71828; ±1 with \|2\|_2 = 1/2; (1 ± √5)/2 with \|√5\|_5 = 5^(−1/2) | hypotheses needed, Checks true | none |
| 3.8(e) | ℚ(i), S = {2, 5} | w = 5(1 + i): 2^(−1/2) at 2, 1/5 at both places over 5; 2 + i: 1/5 and 1 | holds; CRT route sound (elements of 𝔭² have absolute value ≤ rad² < rad) | none |
| 3.9(a) | ℚ ⊆ ℚ(i) at 2 and 5 | diffLog(ℚ(i), 2) = (2·log 2)/2 = log 2 > 0, not calm; at 5 calm, 0 ≤ 0 | consistent | none |
| 3.9(b) | the two roots e(zθ), e(g zθ) | both roots for (n, e(z w)); \|e(z w)\| = rad(K₀, e∘z) < 1; q ∤ n as n is a larger prime; 3.8(d) applies | route sound | none |
| 3.10(a) | F = ℚ(2^(1/3)), q = 3 | (x − 1)³ − 2 = x³ − 3x² + 3x − 3; v₃(108) = 3, c = log 3 = 1.0986; closure: e = 6, exponent 1 + 2·3 = 7 (disc 2⁴·3⁷), (7/6)·log 3 = 1.2817 ∈ (c, 2c] | holds; c alone fails | none |
| 3.11 | S = {2, 3}; S = ∅ | b = 6, a = 48; l = 2311 prime (trial division to 47); v(v + 2) = 5340720 = 48·111265; #GL₂(ℤ/2311) = 28510953055200, quotient 2312; 8·log 2 = 5.545 ≤ log 2304 = 7.742; fee = 8.436; l = 7: 2016 divides 48²·7 = 16128 | holds | none |
| 3.12(b) | y² = x³ + x at 3 | ψ₃ = 3x⁴ + 6x² − 1; x² = −1 ± 2/√3, \|x²\|₃ = 3^(1/2), \|x\|₃ = 3^(1/4); ρ = 3^(−1/8) < 1 | p ∤ n needed | none |
| 3.12(d) | l′ = 2, q = l = 3; n₀ = 0 | 2(x + y + 0) = 2P ∈ near(e); n₀ = 0: x = y = 0, red z of infinite order, 2^k·red z ≠ 0 | l′ > 2 needed; degenerate case holds | none |
| 3.13 | Z = ∅; q ∉ V ∪ {l, l′} | no clause on b; such q is unramified in L and both division fields, so in K | avoidance clause consistent; Z ∪ {0} in 3.15 needed | none |
| 3.14 | composition; ℚ(i), p = 5 | (e∘above(σ))\|_K = e\|_K∘σ; e(i) ≡ 2 ↦ e(−i) ≡ 3; τ⁻¹σ inertial at v∘τ when στ⁻¹ is at v | conventions pinned | none |
| 3.15(d) | L = 256; exc = S | 2·256^(7/4) + 256 = 33024 ≤ 65536; Σ_S diffLog(K, q) ≤ Σ_S (2L√L + 2 fee); hot q with F_i ramified lies in U ∖ S | holds, route complete | none |
| 4.16(b), (c) | q = 2; exponents | 2(log q + P^110) ≤ P^111·(log q)/2 once P·log 2 ≥ 8 (P ≥ 11.54); with P^110 it fails: 2·log 2 + 2P^110 > 0.347·P^110; 111 + 900 + 100 = 1111 ≤ 2000 | holds | none |
| 4.16(d) | the identity g(σ)·A − A | with Q′ = above(τ)⁻¹∗hor: g(σ)·A − A = Q′ − g(σ)∗Q′ = z(σ) − z(τ); g(σ)·above(τ)⁻¹ covers σ⁻¹ | holds | none |
| 4.17(c) | s_i = μ_i − action(σ)⁻¹ν_i | action(σ)(−Σβs) + action(σ)(Σβμ) = Σβν = sh | holds | none |
| 4.18(d) | exponents of X | 2·6000100 + 200 − 4·10^10 = −39987999600 ≤ −2·10^10; 4/D ≤ X^(−10^10); d²/D = X^(20000 − 2·10^10) ≤ 1; 2(1 + X^20.5) ≤ X^22 | holds | none |
| 4.19(a)–(c) | n = 4, sets of 3 and 2; I = ∅ | 3 + 2 − 4 = 1 = (1/2 − 1/4)·4; all maps witness the empty family; X^(−40) − X^(−10000) ≥ X^(−40)/2 | sharp, holds | none |
| 5.20(a) | the two sums | Σβ·ver_j(o(mk(v∘σ))) is the tag at mk(v∘σ); Σβ·hor_j(o(mk v), ℓ) is the target at v | matches 1.3(c) | none |
| 5.20(c) | N = 4 | periods ≤ 3 divide 24; classes killed by 24 finite (EllipticCurveTorsorPoints §4.17(c)) | holds | none |
| 5.20(b), (d) | hypotheses | (b) is (c) for every E with a frame (§4.15(b)), then §4.17(d); (d) adds §4.16(g); (H2) quantifies arenas, not cocycles | not circular | none |

**Supplier citations.** The texts were read as they are now: EllipticCurveEnvironments at its open head; PressureLawsAndTaggedPackets and its Part III at their open heads; EllipticCurveTorsorPoints, LocalDifferentsThroughEmbeddings, its Part II and EllipticCurveEnvironmentsPartII as packages at their board heads; EllipticCurveTorsorPointsPartIV and EllipticCurveEnvironmentsPartIII as designs on the board. None of them cites this roadmap on a needs line.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.3, 2.5, 2.6, 2.7, 3.15 | EllipticCurveTorsorPoints 1.1 | yes | yes | (a) parameter and scales, (b) limits, (c) horiz, edge, tag |
| 1.1, 1.2, 3.12, 3.14 | EllipticCurveTorsorPoints 2.2 | yes | yes | E(K), algebraic points |
| 3.12, 4.17, 4.19 | EllipticCurveTorsorPoints 2.3 | yes | yes | (e), with the last clause on ρ at finite worlds |
| 1.2, 2.4, 4.18 | EllipticCurveTorsorPoints 2.4 | yes | yes | (a) cofinitely many good primes; (b) quadratic, invariant, height(Σ) ≤ #s·Σ |
| 2.6, 4.16, 4.17, 4.18, 4.19 | EllipticCurveTorsorPoints 3.6 | yes | yes | twisted action, centres and both transports |
| 4.18 | EllipticCurveTorsorPoints 3.7 | yes | yes | (c) finite orbits |
| 2.4, 3.11, 3.13, 3.14, 3.15 | EllipticCurveTorsorPoints 3.9 | yes | yes | (a), (b) |
| 3.13, 3.14 | EllipticCurveTorsorPoints 3.10 | yes | yes | (c) |
| 3.11 | EllipticCurveTorsorPoints 3.11 | yes | yes | (b), for p ∤ m |
| 2.6, 3.15, 4.18, 4.19, 5.20 | EllipticCurveTorsorPoints 3.13 | yes | yes | Input (six clauses), Fine, Often, Approx |
| 2.6, 4.18, 4.19, 5.20 | EllipticCurveTorsorPoints 4.14 | yes | yes | (b), (d), (e) |
| 5.20 | EllipticCurveTorsorPoints 4.15 | yes | yes | (a), (b) |
| 5.20 | EllipticCurveTorsorPoints 4.16 | yes | yes | (d), (LE), (g) |
| 5.20 | EllipticCurveTorsorPoints 4.17 | yes | yes | (c), (d) |
| 4.19 | EllipticCurveTorsorPointsPartIV 1.8 | yes | yes | (a); that design attributes it to LocalDifferentsThroughEmbeddingsPartIII, see C02 |
| 4.18, 5.20 | EllipticCurveTorsorPointsPartIV 5.21 | yes | yes | the approximation property holds |
| 1.1, 3.10 | LocalDifferentsThroughEmbeddings 1.1 | yes | yes | (e) |
| 1.1, 2.4, 3.8, 3.9, 3.10, 3.12, 3.14, 3.15, 4.16 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | (a), (b), (c), (e) |
| 1.1, 1.2, 3.9, 4.19 | LocalDifferentsThroughEmbeddings 2.3 | yes | yes | (a), (d) |
| 3.9, 3.14, 4.16 | LocalDifferentsThroughEmbeddings 2.4 | yes | yes | (a) localDiff = (δ/e)·log p; (b) ur, inertia |
| 1.3, 3.8, 3.14 | LocalDifferentsThroughEmbeddings 3.5 | yes | yes | (d); (e): the embeddings inducing 𝔭 number e_𝔭f_𝔭 |
| 1.1, 2.4, 3.13, 3.14, 3.15, 4.16 | LocalDifferentsThroughEmbeddings 3.8 | yes | yes | inertial elements (its Conventions and (b)2), (c), (g) |
| 1.3, 3.8 | LocalDifferentsThroughEmbeddings 3.9 | yes | yes | (a), (b) |
| 3.9, 3.10, 3.13, 3.14, 3.15, 4.16 | LocalDifferentsThroughEmbeddingsPartII 1.1 | yes | yes | laws 2, 3, 4, 8, 9, 10; (c) |
| 3.8, 3.9, 3.10, 3.13, 3.14, 4.16 | LocalDifferentsThroughEmbeddingsPartII 1.2 | yes | yes | (a), (b), (b′)(i), (f), (h), (i), (k) with (j) |
| 3.9, 3.10, 3.13, 3.14, 3.15, 4.16 | LocalDifferentsThroughEmbeddingsPartII 1.3 | yes | yes | the class holds |
| 1.1, 3.13, 3.15 | EllipticCurveEnvironments §1.1 | yes | yes | (b), (c) |
| 1.1, 1.2, 2.4, 3.14 | EllipticCurveEnvironments §4.11 | yes | yes | (b), (c), (d) |
| 3.12 | EllipticCurveEnvironmentsPartII 2.7 | yes | yes | ρ = max(1, \|x\|)^(−1/2), even, ultrametric at primes |
| 3.13, 4.17 | EllipticCurveEnvironmentsPartII 4.14 | yes | yes | (c) δ = ρ at a place over a good prime |
| 3.12 | EllipticCurveEnvironmentsPartIII 1.1 | yes (design) | yes | (e); see For the human reviewers |
| 1.1, 1.3 | PressureLawsAndTaggedPackets (Conventions) | yes | yes | Arch K, R_K, finite places |
| 1.1 | PressureLawsAndTaggedPacketsPartIII (Conventions) | yes | yes | Unram, diffLog |

In prose: PressureLawsAndTaggedPackets §§5.4 and 5.8 (zeros on the line; Destruction uses 5.4) and PressureLawsAndTaggedPacketsPartIII §3.6(d′) exist and say what the README says; TateShafarevichFiniteness §§2.1(iii) and 3.1(b) on main, HeightsRationalPointsAndObstructions §1.18 and EllipticCurves §4.2 likewise.

**Duplication audit.** Searched the open roadmaps and main, by object, for the places above a prime as classes of embeddings, the simultaneous uniformiser, roots of X^n − wX − 1, fresh primes, the torsion pole, prepared offsets and seed outputs: the hits are other objects (Bers's simultaneous uniformization, irreducibility of unit trinomials, places of curves). The one overlap is PressureLawsAndTaggedPacketsPartIII §3.6(d′), the case S = {p} of 3.8(e), which the README cites as a comparison. The open revision of TateShafarevichFiniteness records the collection's elliptic route in a Provenance section, names (LE), the reduction and seed outputs, and says it plans none of them: no second owner. (LE) and Ш_loc are EllipticCurveTorsorPoints §4.16's, cited. No overlap fact was reported for this roadmap, and I found none.

Overlap check: read EllipticCurveEnvironments, PressureLawsAndTaggedPacketsPartIII, TateShafarevichFiniteness (main and its open revision); nothing shared (the one-prime uniformiser is PressureLawsAndTaggedPacketsPartIII's and is cited).

**Supplier order.** The dependency check:

    depcheck: 175 roadmaps, 1031 edges, 0 problem(s)

The section check (pull-request number and commit ids left out of the two lines):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

By hand: EllipticCurveEnvironmentsPartII, LocalDifferentsThroughEmbeddings, its Part II, EllipticCurveTorsorPoints and its Part IV stand at lines 173, 638, 639, 640 and 641 of the merge order, this roadmap at 642. No `gap:` token, no "must provide" line; `additions.json` is empty and the plan declared no addition.

**Completeness.** 20 sections, each with its hypotheses, a locator, a needs line and a status; five layers with Examples and Dependencies. Every Check recomputed above is true and separates a named wrong variant. Process residue: none found (no pull-request number, date, hand-off note or machine path in the README, the Lean file or the manifest). `metadata.toml`: `topic = "math.NT"`, `core = true`, right for number theory. The manifest records both cited works.

Downstream use: 5.20(b)/(d), finiteness of Ш_loc(W/ℚ) and of `WeierstrassCurve.sha` from (H2), 6 clauses: W over ℚ with Δ ≠ 0 → Mathlib; Ш_loc and (LE) → EllipticCurveTorsorPoints §4.16; `sha` → Tau Ceti; (H1) → EllipticCurveTorsorPointsPartIV §5.21; (H2), "for every E, SeedOutput(E, u) fails for all large u" → 1.3(d) with EllipticCurveTorsorPoints §1.1(a) for "large u"; the passage → 5.20(c) and EllipticCurveTorsorPoints §§4.15(b), 4.17(d), 4.16(g).
Downstream use: 3.15(d), Wide(E, S, u) for all large u, 7 clauses: suitable S → 2.4; source fields → 3.15(a); finite set of algebraic points → EllipticCurveTorsorPoints §2.2; centered arena → 1.1(b), 3.15(b), 3.14(b); pole → 3.15(b), 3.13; readiness and opening → 3.15(b), 3.9; the bound 2(log q + P^110) → 3.10(a).
Downstream use: SeedOutput(E, u), for a roadmap stating (H2), 4 clauses: arena → 1.1(b); switch, hit, shift → 1.2; realisation and the places above p → 1.3(a)–(b); prepared offsets → 1.3(c) with EllipticCurveTorsorPoints §1.1(c).
In Lean: not statable (above); the docstring's reason holds against the suppliers as they are (their carriers are declared only in other roadmaps' files, which this file may not import).

**Copyright.** Twelve passages put beside their source: the definitions of arena, hot prime, avoidance, switch, stamp, row, source field and readiness against the library's docstrings and field names; the Check "why two fresh primes" against the proof of Lemma 2.18 (OAI26TSF line 1847); the description of the three classes against the class declarations; items 4 and 9 of the closing comparison against Definition 2.21 and Proposition 2.24. No sentence is shared; the longest common run is a title of three words. The library is a folder of files with no table of contents; the README's order of sections is forced by its needs lines (3.9 needs 3.8; 3.13 needs 3.9, 3.11, 3.12; 3.15 needs 2.4 and 3.9–3.14; Layer 4 needs 3.15; 5.20 needs all), and 3.10–3.12 stand in an order of the roadmap's own. No table, figure or data is taken over; `Suggested.lean` declares nothing.

Source independence: 12 passages compared with 2 sources, none shared; largest share OAI26lib, 20 of the 21 locator lines (OAI26TSF is cited in the closing comparison only); contents compared with OAI26lib (no table of contents) and with OAI26TSF §2.9: independent.

Research link: the headlines are the step "one field for all switches" (OAI26TSF, Proposition 2.24) and the reduction that OpenAI's 2026 machine-written preprint and its Lean library use toward the Tate–Shafarevich conjecture for elliptic curves over ℚ, as TateShafarevichFiniteness §§2.1 and 3.1 formulate it; rests on the README's Summary and on both sources as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the unrefereed OAI26lib (openai/math), which carries 3.15(d) (Spec/Stage.lean, wide) and 5.20(b) (Spec/Main.lean, reduceToSeed), both read at commit 25d68c0. Field: number theory. No cited author matches the pull request's author. Fit: serves TateShafarevichFiniteness on main.

Filed text: 21 sections compared; departures: none. The sections filed as "cited" (§§3(a), 5, 8–10, 14(a), 19(a)–(b); board issue 42647) are stated here with routes, because the roadmaps they were filed against have no text to cite; each statement is carried with its hypotheses. Three filed citations follow their statement to the roadmap that states it now, each checked above: the base parameter, edges and tags to EllipticCurveTorsorPoints §1.1; the transport of ρ under isometries of pads to EllipticCurveTorsorPoints §2.3(e); the monotonicity of fractions of embeddings to EllipticCurveTorsorPointsPartIV §1.8(a). The headline (§20(b)), its two hypotheses and every filed status are as filed; (H2) stays a hypothesis.

## Not verifiable

- The locators of the sections outside the sample (3.8, 3.9, 3.11, 3.13: Sp/Trinomial.lean, Uniform.lean, Theta.lean, Fresh.lean, Pole.lean, Twist/GridBounds.lean) were not opened; for 4.19 I read the declaration lists of Sp/Events.lean and Sp/Stamps.lean only.
- The three files of lean/OAI/NumberTheory/HeckeWeil/AR named in the paragraph on (H2), and SF/Flags/Canonical.lean beyond its declaration list, were not opened.
- "Section 6.23" of ExistenceOfInitialSquares cannot be checked: that roadmap has no text with headings (C02).
- The author's statement that the content repository's tools read the sign-less citations of N01 as 103 supplier edges was not reproduced: the six suppliers are not in the content checkout, so the two checks above see none of those citations.
- Automatic checks set aside as false positives: the six cross-roadmap citations reported as found on no main and in no open pull request; the roadmaps are packages or designs on the board, and I read each cited section there.

## Source issues

- none

## For the human reviewers

- EllipticCurveEnvironmentsPartIII, cited once (3.12, its 1.1(e)), is in no merge order and its design has been returned for changes three times; clause (e) is in that design. EllipticCurveTorsorPoints depends on the same clause.
- Six suppliers exist only on the board (four packages, two designs); their citations were read at board heads and will need re-reading when those roadmaps reach the roadmap repository.
- The filed text cited LocalDifferentsThroughEmbeddingsPartIII and AbelianTorsorPointsPartVI for eight statements; neither has a text, so this package states them. When those roadmaps are written, one owner must be chosen.
- (H2) is a hypothesis; the README says the only known route to it passes through a statement on zeros of zeta functions (PressureLawsAndTaggedPackets §5.4). Both sources are machine-written and unrefereed (Apache-2.0).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4b89702de8d680b0f047bb26c767e7ab4940f451", "job": "REV-PKG-EllipticCurveTorsorPointsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
