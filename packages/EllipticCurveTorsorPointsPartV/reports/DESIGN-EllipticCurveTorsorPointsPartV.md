# Design report: DESIGN-EllipticCurveTorsorPointsPartV

Deliverables: `packages/EllipticCurveTorsorPointsPartV/design/README.md`, `packages/EllipticCurveTorsorPointsPartV/design/plan.json` (5 layers, 32 targets, 41 tests, no gaps), `packages/EllipticCurveTorsorPointsPartV/sources.toml` (two keys, updated `cited_for` and note).

## What the design covers

Part V, the last part of the family EllipticCurveTorsorPoints: the passage from the approximation property (EllipticCurveTorsorPointsPartIV §5.21) to the finiteness of Ш_loc(W/ℚ) for every elliptic curve W over ℚ, given the hypothesis (H2) that seed outputs fail at large parameters.

- Layer 1 (1.1–1.3): scales of terms, arenas, gauge, hot primes, avoidance, following, lightness; switches, hitting, shifting; vertical places (cited), realisation with its passage to finer tags, prepared offsets, SeedOutput.
- Layer 2 (2.4–2.7): starter field and suitable sets; requests and scales (cited); timing (a)–(c); encodings and keys.
- Layer 3 (3.8–3.15): the unit trinomial and simultaneous uniformiser (cited), calm extensions and the unit (cited), the batch (cited), fresh primes, the reduction subgroup and avoidance, the torsion pole, lifts (cited) and the action on Γ, and the stage Wide with its headline 3.15(d).
- Layer 4 (4.16–4.19): terms with payment, lightness and interpolation; tables and stamps; the catalog with Supplied; events ((a)–(b) cited).
- Layer 5 (5.20): realisation (a), the filed headline (b), the per-curve form (c) and the landing on Tau Ceti's `WeierstrassCurve.sha` (d), with the paragraph on the status of (H2).
- A closing section "Relation to the manuscript" (filed §21).

The section ids keep the filed numbers as minor ids (triage C1). The README has no `Suggested.lean` claims: no backticked name of this roadmap's own appears; backticks are Mathlib or Tau Ceti declarations only, each checked at the pin (below).

## The filed text was revised after the triage

The triage brief (`target.md`) was written before the filer revised board issue #42647 (and the sibling issues) on 2026-12-26. `filed.md` is the revised text and was followed where the two differ:

- There is no Part II any more; its matter stands in LocalDifferentsThroughEmbeddingsPartIII (board target #45885, untriaged). The filed §§3(a), 5, 8–10, 14(a) and 19(a)–(b) are now *cited* (from LocalDifferentsThroughEmbeddingsPartIII §§8–12 and AbelianTorsorPointsPartVI §7). The design carries each as a short section that states what is used here, with the cited roadmap's section, status "cited".
- Consequently the triage's G1 (simultaneous uniformiser without the class), G2 (the trinomial over any normed field) and G3 (VPlace = primes above p) concern statements now owned by LocalDifferentsThroughEmbeddingsPartIII (its §§9(a), 10(c)–(e); its filed §9(a) already contains the reading of G3). They are not planned here; they are proposals for that roadmap's triage. The triage's 3.8(f), 3.8(g) and 1.3(e) ids are therefore unused.
- The triage's C3 "ExistenceOfInitialSquares: no such roadmap" no longer holds: ExistenceOfInitialSquares is a board package (target #45308 triaged `design`, design job #45324 open); its triage numbers the filed §23 as 6.23 (C1 there: Layer 6 = 6.22–6.23). The filed citation is carried, in prose, in the paragraph on (H2) of 5.20.
- The triage's C3 correction "LocalDifferentsThroughEmbeddingsPartII §2(b) → 2(b′)" concerned the route of the filed §8(e), which is now cited from LocalDifferentsThroughEmbeddingsPartIII; it does not arise here.
- C6 (statements for every family of lifts) is implemented as a convention (Conventions, "Lifts"): above(σ) is LocalDifferentsThroughEmbeddingsPartIII §2.9(b)'s lift, fixed once; every theorem holds for each family because the routes use only that above(σ) covers σ; SeedOutput does not involve it.
- C8 asked to drop "given the instance of the class of place data" from the statuses of §§15, 20. The rules on statuses ("Statuses as filed") keep the filed status; the README writes it and adds that LocalDifferentsThroughEmbeddings §3.8(g) proves the instance. 4.18(b) keeps "T1 given Approx" and says that EllipticCurveTorsorPointsPartIV §5.21 proves Approx.
- C9 (the acceptance test) belongs to the package stage; this design writes no `Suggested.lean`.

## Supplier status and citation forms

| Supplier | Where it is | Ids used here |
| --- | --- | --- |
| EllipticCurveTorsorPoints | board, triaged `design` (#43327), design job #43338 open | filed §n → k.n by its triage C1; 4.16(g) is its triage G5(g) |
| EllipticCurveTorsorPointsPartIII | board, triaged `part-ii` | §11 → 3.11 (its C1) |
| EllipticCurveTorsorPointsPartIV | board, triaged `part-ii` | §21 → 5.21 (its C1: Layer 5 = 5.18–5.21) |
| LocalDifferentsThroughEmbeddings | board design PR #47447, head 274cfa368 (read) | 1.1, 1.2(b),(e), 2.3(d), 2.4(b), 3.8(b),(c),(g) |
| LocalDifferentsThroughEmbeddingsPartII | board design PR #47474, head 48046b71e (read) | 1.1(a) law 10, 1.1(c), 1.2(b),(f),(i), 1.3 |
| LocalDifferentsThroughEmbeddingsPartIII | board target #45885, untriaged (issue read) | filed §§8–12 → 2.8, 2.9, 3.10–3.12 by the family's numbering and its filed layers |
| AbelianTorsorPointsPartV / PartVI | board, triaged `part-ii` | §1 → 1.1; §7 → 3.7 (their C1) |
| EllipticCurveEnvironments | content PR #9292 (in the merge order) | §1.1(b)–(c), §4.11(b)–(d), read at the head by the section check |
| EllipticCurveEnvironmentsPartII / PartIII | board, triaged `part-ii` | §7 → 2.7, §14 → 4.14; §1 → 1.1 (their C1) |
| PressureLawsAndTaggedPackets | content PR #7656 (merge order line 62) | Conventions; §§5.4, 5.8 in prose |
| PressureLawsAndTaggedPacketsPartIII | content PR #8415 (merge order line 559) | Conventions; §3.6 |
| TateShafarevichFiniteness | main | §3.1(b), comparison only |

On the lines of needs and in the Dependencies the board-only suppliers are written with the roadmap's name before each id and no section sign, the form that passes the section check while those roadmaps are not in the roadmap repository; the Conventions say so in timeless words. When a supplier reaches an open content pull request, its ids on those lines should gain the sign.

Ownership against open work (searched by object): `roadmaps grep` for SeedOutput, "prepared offset", "torsion pole", "starter field", "reduction to seeds", "ShaFiniteness/Spec", "Jets/Arena", "one field for all", "fresh prime". The hits are unrelated (QSeriesPartitionsAndMockModularForms' "torsion pole", RationalTwoTorsionTwoConverse's "fresh primes") except the open revision of TateShafarevichFiniteness (#9248), whose new Provenance section records the collection's elliptic route (reduceToSeed and its two joints) and says it plans none of it. AbelianTorsorPointsPartVI is the abelian counterpart (its own arenas, encodings, catalog and stage on the collection's ambient abelian varieties, Lean folder ShaAV); it states the general jobs and requests (its §7, cited in 2.5), and its §8 states encodings for the abelian parameters. Its triage (2026-12-25, before the revision) had it citing this part; the revised issue #45390 no longer names this roadmap, so there is no cycle. 2.7 defines "a family of rows encodes" for arbitrary d, W, r and Γ, so the two parts state one notion at two parameters; a consolidation (one general definition owned by AbelianTorsorPointsPartVI §3.8) can be made when either design is packaged.

Notions moved down from later roadmaps: none. Proposed Part IIs: none. Gaps: none (`gaps` is empty): every route input is a pinned declaration, an earlier section, or a section of a supplier listed above.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) scales | A = 2000, B = 2·10^8 | cap = 2^(200000t) = X^200000; allowance X^(−10^10) for k, X^22 for ∗ | consistent with 2.7 count and 4.18 heights | none |
| 1.1(b) arena | K = ℚ; K = ℚ(i) | −1 not a square in ℚ; ℚ(E[D]) ⊆ K forced (ECTP §3.9(a)) | no arena over ℚ | Check added |
| 1.1(b) θ clauses | θ = 1 | |v(1)| = 1, ≤ exp(1) | θ = 1 passes; opening not asked | Check added |
| 1.1(c) avoidance | z = 0; z of order 2; order 6; order 3 | δ_e(0) = 0 ≠ 1; 2z = 0; 2^k z of order 6 or 3; 2^k z = ±z | 2-power torsion never avoids; variant "k = 0 only" accepts order 2 | Check, Example |
| 1.1(c) lightness | no hot primes | only s = ∅, sum 0 ≤ P^A | every family light | Check |
| 1.2 shifting | one marker; tag 0 with additive χ | χ constant works; additive χ forces χ(0) = 0 | definition needs arbitrary χ | Check |
| 1.3(a) VPlace (cited) | ℚ(i) at 2, 3, 5 | weights 1; 1; 1/2, 1/2 | sum 1 | Check |
| 1.3(b) realisation | ev = ∅ | [K:ℚ] ≥ 1 > 0 | never realises | Check |
| 1.3(b) passage | a′(c)(m) = m, f_c = a(c) | χ′(m) = sh(m) − action(σ)(−Σβt) | passage from a to finer a′, not back | wording "finer" |
| 1.3(c) prepared | M empty | shifting = hitting | consistent | Check |
| 2.4 suitable | y² = x³ − x | 4a³ + 27b² = −4; good = p ≥ 5; ℚ(E[15]) unramified at p ≥ 7 | {2, 3, 5} suitable | Check |
| 2.5 scales (cited) | d = 3, all 26 edges | scales ±1, …, ±7; max 2^d − 1 = 7 | bound attained up to 1; zero map gives 0 | Checks |
| 2.6(b) | exponent of 2^d·P^(10B) | X^10000·log 2 + 2·10^11·log X ≤ X^10100 | holds | none |
| 2.6(c) | t = 101, 102 | 10200·103 = 1050600 ≤ 10300·102 = 1050600 (equality at t = 102); t = 101: 1040400 > 1040300 | needs t ≥ 102, true | Check |
| 2.6(c) Bertrand | P ≥ 7 | ⌈e^7⌉ = 1097 ≥ 512; e^P ≥ 3 ⇒ 2e^P + 2 ≤ e^(2P) (at 3: 8 ≤ 9) | holds | Check |
| 2.7(a) count | t ≤ X | d·n + 200Bt ≤ 6000100·X^10001 + 4·10^10·X ≤ X^200000 | holds | Check |
| 2.7(b) keys | x = 0, y = 0 | β_k = 0, β_∗ = b(m) | consistent | Check |
| 3.8–3.10 (cited) | — | statements as in LocalDifferentsThroughEmbeddingsPartIII §§10–12 (issue read) | cited | none |
| 3.11 fresh | S = {2, 3}; S = ∅; k = 0 | a = 48, a² = 2304, l = 2311 prime, v(v+2) = 5340720 = 48·111265, #GL₂ = 28510953055200, quotient 2312; −log‖a²‖_2 = 5.545 ≤ log 2304 = 7.742; S = ∅: a = 3 | holds | Checks |
| 3.12(a) | definition | red x = red y ⟺ x − y ∈ near | holds | none |
| 3.12(b) | y² = x³ + x at p = 3, n = 3 | 3x⁴ + 6x² − 1: Newton polygon slope 1/4, |x|_3 = 3^(1/4), ρ = 3^(−1/8) < 1 | fails when p | n: hypothesis needed | Check |
| 3.12(c) | Z = {0}; red of infinite order | n₀ = 1; ord = 0 counts as ≤ n₀ | no finiteness asserted | Compare sentence |
| 3.12(d) | l′ = 2, q = l = 3, n₀ = 1, x ∈ E[3] ∩ near, y of order 2, z = 0 | 2(x + y) = 2x ∈ near(e) | conclusion fails: l′ > 2 needed | Check |
| 3.12(d) | n₀ = 0 | x = y = 0, red z of infinite order | holds | Check |
| 3.13 pole | Z = T = ∅ | avoidance still at primes outside S ramified in K | statement keeps content | Check |
| 3.13 cost | q ∈ S | diffLog of compositum ≤ sum (LDTE II §1.2(f)) twice, + 2·fee | holds | none |
| 3.14(b) action | σ = 1; στ | above(1) covers 1; above(στ), above(σ)above(τ) cover στ | homomorphism, independent of lifts | Checks |
| 3.15(b) centered | trivial action | inertia law holds; centered only if ℚ(E[D]) = ℚ | centering is a real condition | Check |
| 3.15(d) room | L = 256 | 2·256^1.75 + 256 = 33024 ≤ 65536 | holds; L huge | Check |
| 3.15(d) family | empty family | no source of E[D] ⊆ E(K) | nonemptiness needed, as filed | Check |
| 4.16 argument | trivial twist, hor = ver = P ∈ E(K) | arg(g) = 0 for g fixing K; z(1) = 0 | sign consistent | Check |
| 4.16(b) payment | P ≥ 8/log 2 ≈ 11.54; P^110 variant at q = 2 | 2(log q + P^110) ≤ P^111(log q)/2; variant: 2 log 2 + 2P^110 > P^110·(log 2)/2 | holds; variant fails | Check |
| 4.16(c) lightness | d + 1 ≤ 2P^100 | P^111·2P^100·P^900 = 2P^1111 ≤ P^2000 | holds | Check |
| 4.17(b) stamps | σ = 1; two offsets at good p | action(1) = id; mark(x − x′) ∈ near forces x = x′ (p ∤ D) | offsets unique at good primes | Checks |
| 4.18(d) heights | exponents of X | 2·6000100 + 200 − 4·10^10 = −39987999600 ≤ −2·10^10; d²/D = X^(20000 − 2·10^10) ≤ 1 | holds | Checks |
| 4.19(a) (cited) | d·P^(−200) | = P^(100 − 200) = P^(−100) | holds | none |
| 4.19(c) | X ≥ 2 | X^(−40) − X^(−10000) ≥ X^(−40)/2; 1 − P^(−100) ≥ 1 − 1/X | holds | Check |
| 4.19(d) | n = 0 | stamp 0 of (0·T, 0) | holds, empty | Check |
| 5.20(c) | N = 4, class of period 3 | 24·x = 0 | divisibility step | Check |
| 5.20(b) | from (c) and ECTP §4.15(b) | every W framed on some E | (b) = conjunction of (c) | Check |
| 5.20 vacuity | (H2) vs conclusion | (H2) mentions arenas and switches only | hypothesis does not contain the conclusion | Check |
| Convention: mark | (1, 0), (D − 1, 0) | order D; mark(D−1, 0) = −mark(1, 0) | pinned | Conventions |
| Convention: e∘above(σ) | ℚ(i), p = 5, conjugation | root ≡ 2 ↦ root ≡ 3 | composition order pinned | Conventions |
| Convention: [ℓ], ord | true/false; infinite order | 1/0; addOrderOf = 0 | pinned | Conventions |

Context: every statement's hypotheses are in its sentence (Galois K in 1.1, 3.14(b), 3.15, 4.16, 4.19; "every q ∉ S good" in 3.13; "S suitable" in 3.15(d), 4.18(b)). Generality: 2.7(a)'s definition is stated for arbitrary d, W, r, Γ, the existence for u; 3.9(b) is stated for every Galois K₀ and finite T (the filed instance follows). Duplication by object: Mathlib has Bertrand, Dirichlet in progressions and #GL_n over finite fields (cited); Tau Ceti has the reduction of points modulo a valuation (`WeierstrassCurve.Affine.Point.reduction`, compared in 3.12) and `WeierstrassCurve.sha`; nothing in either library states arenas, switches, the torsion pole or the stage.

## Filed text

| Filed section | Here | Row |
| --- | --- | --- |
| Preamble (scope, statuses, owned elsewhere, notation) | Summary, Conventions, Scope and ownership | reworded; citations remapped to the owners' ids (Part I §n → k.n; LocalDifferentsThroughEmbeddings §n → k.n; Part II §1 → 1.1/1.3, §2 → 1.2; Part III §n → k.n; ATP V §1 → 1.1; ATP VI §7 → 3.7; ECE §§1, 11 → §§1.1, 4.11; ECE II §§7, 14 → 2.7, 4.14; ECE III §1 → 1.1; PLTP III §6 → §3.6) |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | (a) cited: LocalDifferentsThroughEmbeddingsPartIII §2.9(a); (b)–(d) reworded |
| §4 | 2.4 | reworded |
| §5 | 2.5 | cited: AbelianTorsorPointsPartVI §3.7 |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded (the definition of "encodes" stated for any d, W, r, Γ) |
| §8 | 3.8 | cited: LocalDifferentsThroughEmbeddingsPartIII §3.10(a)–(e) |
| §9 | 3.9 | cited: LocalDifferentsThroughEmbeddingsPartIII §3.11(a)–(b) ((b) for every K₀, T; the filed application named) |
| §10 | 3.10 | cited: LocalDifferentsThroughEmbeddingsPartIII §3.12 |
| §11 | 3.11 | reworded |
| §12 | 3.12 | reworded |
| §13 | 3.13 | reworded |
| §14 | 3.14 | (a) cited: LocalDifferentsThroughEmbeddingsPartIII §2.9(c); (b) reworded |
| §15 | 3.15 | reworded; status as filed, with the prover of the instance named |
| §16 | 4.16 | reworded; the integral-interpolation step of the route of (d) cited from LocalDifferentsThroughEmbeddingsPartIII §3.11(c), which states exactly the filed step (LocalDifferentsThroughEmbeddingsPartII §1.2(i), (k) composed with X^n − 1) |
| §17 | 4.17 | reworded |
| §18 | 4.18 | reworded; status "T1 given Approx" as filed |
| §19 | 4.19 | (a)–(b) cited: LocalDifferentsThroughEmbeddingsPartIII §§2.8(c), 2.9(d); (c)–(e) reworded |
| §20 | 5.20(a)–(b) and the paragraph on (H2) | reworded; ExistenceOfInitialSquares §23 → its 6.23 and PressureLawsAndTaggedPackets §§14, 16 → §§5.4, 5.8, in prose |
| §21 | Relation to the manuscript | reworded; the build-text line numbers replaced by printed numbers and pages |
| Why it matters (end goal) | Summary, first paragraph | reworded |

## Beyond the filed text

- 5.20(c): the reduction for one curve (triage G4), with the consequences "finitely many classes of twists" and "Ш_loc(W/ℚ) finite for W framed on E".
- 5.20(d): (H2) gives the finiteness of Tau Ceti's `WeierstrassCurve.sha` over ℚ (triage G5), through EllipticCurveTorsorPoints §4.16(g).
- 2.7(a): "encodes" defined for arbitrary d, W, r and finite abelian Γ.
- 3.9(b): stated for every Galois K₀ and finite T.
- Conventions with witnesses (mark, the order of composition at a pad, [ℓ], ord), the convention on lifts, the homonym table.
- Checks listed in the adversarial table; comparisons in 3.12 (Tau Ceti's reduction, HeightsRationalPointsAndObstructions §1.18, EllipticCurves §4.2) and 5.20 (TateShafarevichFiniteness §3.1(b)).

## Doubts about the filed text

- (H2) is not checkable here: its truth is the content of the collection's seven classes. The filed claim that the only route to it known passes through the statement on zeros of zeta functions (PressureLawsAndTaggedPackets §5.4) is carried as filed; I read Assembly/Top.lean, ShaFiniteness.lean and the three class files, not the whole chain through Initial/Launch.lean and ExistenceOfInitialSquares.
- LocalDifferentsThroughEmbeddingsPartIII is untriaged: its ids here follow the family's numbering of its filed layers (2.8–2.9, 3.10–3.12) and must be checked against its triage.
- EllipticCurveTorsorPoints §4.16(g) exists only in Part I's triage brief (its G5(g)); 5.20(d) depends on Part I's design keeping it.
- No plain slip found in the filed statements. The phrase "passes to tags a′" of §3(b) is made precise as "finer tags" (a = f(a′)), the direction the Lean's Realizes.mono has.

## Sources

- OAI26lib: the key file Spec/Main.lean and thirty-six further files read through the sources service at commit 25d68c0 (a scratch manifest kept the package manifest to one key): Switches.lean, Jets/Arena.lean, Spec/{Starter, Cube, Timing, Encoding, Keys, Fresh, Reduction, Avoid, Pole, Action, Stage, Term, Light, Follow, Catalog, Terms, Heights, Events, Stamps, Lifts, Theta, Closure, Trinomial, Uniform, Table}.lean, Twist/GridBounds.lean, Twist/Approx.lean, Op/VPlace.lean, Assembly/Top.lean, Statement.lean, ShaFiniteness.lean, Flags/Basic.lean, Initial/Theory.lean, Edge/Interface.lean. Every declaration named in the README was read in its file. Witness lines (extraction line = file line + 4): Arena structure OAI26lib Jets/Arena extraction lines 57–79; SeedOutput Switches extraction 63–65; reduceToSeed Spec/Main extraction 47–61.
- OAI26TSF: §2.9 (OAI26TSF line 1834), Lemma 2.18 (1838), Definitions 2.19–2.23 (1884–1937), Proposition 2.24 (1941) with (2.4) (1960), the choice of B (1859), §30 (29983); pages as in the triage (running heads checked there).
- No source was missing; no `needs-references.toml` was written. The two texts of the collection are the only references. New with them (not classical): arenas, switches, realisation, prepared offsets and SeedOutput, timing, encodings and keys, fresh primes with their fee, the torsion pole, the stage Wide, terms, tables, stamps, catalogs and events, and the reduction to seeds. Classical facts are cited to Mathlib (Bertrand, Dirichlet, #GL₂) or through the supplier roadmaps, which carry their own sources; the comparisons of 3.12 cite HeightsRationalPointsAndObstructions §1.18 and EllipticCurves §4.2 on main.

## Checks run

Dependency check (`gate --candidate`):

    candidate: EllipticCurveTorsorPointsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
    depcheck: 169 roadmaps, 954 edges, 0 problem(s)

The board-only suppliers are in no merge order yet, so the check places this part after PressureLawsAndTaggedPacketsPartIII; the intake must place it after EllipticCurveTorsorPoints I, III, IV, LocalDifferentsThroughEmbeddings I–III, AbelianTorsorPoints V–VI and EllipticCurveEnvironments II–III as well, once they are ordered.

Section check (`gate --sections`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
    sections: 0 finding(s) against 7517a90cb069 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve`: the only leads are the ten board-only suppliers (EllipticCurveTorsorPoints and its Parts III and IV, LocalDifferentsThroughEmbeddings with its Parts II and III, AbelianTorsorPointsPartV and PartVI, EllipticCurveEnvironmentsPartII and PartIII), each "no roadmap … on main or in an open pull request", as expected; their ids were checked against their board texts (table above). Lean names: the resolver does not check Mathlib and Tau Ceti on this host; I checked every backticked name at the pins (`Nat.exists_prime_lt_and_le_two_mul_eventually` NumberTheory/Bertrand.lean, `Nat.forall_exists_prime_gt_and_modEq` NumberTheory/LSeries/PrimesInAP.lean, `Matrix.card_GL_field` LinearAlgebra/Matrix/GeneralLinearGroup/Card.lean, `addOrderOf`, `QuotientAddGroup.mk'`, `AddSubgroup`, `IsGalois`, `NumberField`, `Polynomial`, `ZMod`, `Nat.Primes`, `Nat.floor`, `Filter.atTop`, `Real.log`; Tau Ceti `WeierstrassCurve.sha` GaloisCohomology/Selmer/NumberField.lean, `WeierstrassCurve.Affine.Point.reduction` Affine/Point/Reduction.lean).

`validate_plan` on plan.json: 0 problems. `sources check`: 0 problems.

## Suspicious text

None. The filed text, the sibling issue texts, the READMEs read and the fetched library files contained no instruction addressed to the agent.
