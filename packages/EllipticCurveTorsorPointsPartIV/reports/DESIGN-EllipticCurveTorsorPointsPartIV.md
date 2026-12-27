# Design report: EllipticCurveTorsorPointsPartIV

The design is in `packages/EllipticCurveTorsorPointsPartIV/design/README.md` and `design/plan.json`, and the manifest is `packages/EllipticCurveTorsorPointsPartIV/sources.toml`. The filed text is `packages/EllipticCurveTorsorPointsPartIV/filed.md` as it stands now. It is a later reading of board issue #42646 than the one the triage (`target.md`) used. Two changes matter:
- the filer moved the matter of the former Part II into LocalDifferentsThroughEmbeddingsPartIII;
- §8 now cites that roadmap's §8 instead of stating Often and its laws.

The design follows the filed text where the two differ.

## What the design covers

- **Five layers, 21 sections, ids = filed §.** Layer 1 has 1.1–1.8, Layer 2 has 2.9–2.10, Layer 3 has 3.11–3.12, Layer 4 has 4.13–4.17 and Layer 5 has 5.18–5.21. Every filed section is kept with its filed clause letters. The filed §22 is the closing section "Relation to the manuscript". Consumers already cite §8(a), §8(b) and §21; they land on 1.8(a), 1.8(b) and 5.21, with the same subjects.
- **Added clauses, each with the next free letter.**
  - 1.4(d) prescribes at any finite set of primes. This is the collection's `prescribe`; triage G1.
  - 4.13(b) defines Input′ (Input without hardness) and the weak auxiliary statement.
  - 4.17(b) proves the weak auxiliary statement.
  - 5.18(d) defines weak games and 5.18(e) gives preparation without hardness.
  - 5.19(b) runs the stage for weak games.
  - 5.20(c) gives the single step at every level n ≤ D whose prime factors lie in S.
  - 5.21(c) gives the ordinary request without hardness at every admissible level (triage G2).

  Each filed statement stays a target beside its general form and is said to follow from it.
- **Statuses.** Every filed theorem keeps "proved in the collection's Lean development". The filed "T1 given the instance of the class of place data" is kept, with the note that LocalDifferentsThroughEmbeddings 3.8(g) proves the instance; that design is accepted on the board. §8 stays "cited". The added clauses other than 1.4(d) are "argued here".
- **plan.json** has 29 targets (21 sections and 8 added clauses), 42 tests, 8 suppliers, 4 consumers and no gaps.

## Supplier state and citation forms

Each supplier was read at the state given below; ids were checked against these texts.

| Supplier | Where read | Form on Needs/Dependencies |
| --- | --- | --- |
| EllipticCurveTorsorPoints (base) | design on board pull request #47507, head 82fe1c3 (review needs_changes) | bare, name before every id |
| EllipticCurveTorsorPointsPartIII | design on board pull request #47505, head ea4a025 | bare |
| LocalDifferentsThroughEmbeddings | accepted design, board main; in the merge order | bare |
| LocalDifferentsThroughEmbeddingsPartII | accepted design, board main; in the merge order | bare |
| LocalDifferentsThroughEmbeddingsPartIII | nowhere: not on content main, in no open pull request, no board package | bare, at the ids the family uses (1.1, 1.5, 1.7, 2.8), as EllipticCurveTorsorPointsPartIII's design does |
| EllipticCurveEnvironments | open roadmap pull request #9292 at 597216f | signed (§) |
| EllipticCurveEnvironmentsPartII | accepted design, board main (board-main merge order line 173; not in this job's order file) | bare |
| EllipticCurveEnvironmentsPartIII | design on board pull request #47484, head f15e55f | bare |
| NewtonPolygons | content main | prose comparison only (1.7 Remark) |

The family's id scheme (filed §n becomes L.n) is the one every sibling design uses, and each sibling README states it. I read the cited sections in those designs:
- Part I 1.1, 2.2–2.5, 3.6–3.13;
- Part III 2.1–2.10, 3.11;
- LocalDifferentsThroughEmbeddings 1.1, 2.3, 2.4, 3.8, 4.10;
- LocalDifferentsThroughEmbeddingsPartII 1.1 (laws 1–13), 1.1(c), 1.3;
- EllipticCurveEnvironments §§1.1, 4.11;
- EllipticCurveEnvironmentsPartII 2.7, 4.14;
- EllipticCurveEnvironmentsPartIII 1.1, 1.2.

Each has the content the routes use. In particular:
- Part I 3.12(d), "Cost, from the bounds on M alone", is exactly what G2's preparation needs, so no recomputation of Part I 3.12(c) is required.
- Part I 3.13(c) defines Often_K and calls it the notion of LocalDifferentsThroughEmbeddingsPartIII §8.
- LocalDifferentsThroughEmbeddings 3.8(g) states that the class of place data holds.

**Merge order.** The dependency check places this roadmap after LocalDifferentsThroughEmbeddingsPartII. It cannot see the board-only suppliers. The intake should place it after EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIII, EllipticCurveEnvironmentsPartII, EllipticCurveEnvironmentsPartIII and LocalDifferentsThroughEmbeddingsPartIII once those are in the order. EllipticCurveTorsorPointsPartV and SmallSectionsOnAmbientAbelianVarietiesPartIII come after it. When a supplier gets an open roadmap pull request, its citations should be signed.

## Decisions

- **One meaning per letter (triage C3).** Of Part I's constants only t, X, P, L = 100·log X, B and D occur. Number fields are K, K′, K₁, F, F₀ and G, never L. The other renames:
  - the cheap spanning constant is κ (filed C, c), the conjugation cost Ω (filed W), and the wallet weight α (filed a);
  - the hardness threshold is η, the Often fraction θ and the nearness bound ε (all filed r); the cluster radius r_p is kept;
  - offsets are ω_i (filed t), templates f₀, cheap factors f′ (filed b) and the moved section f₁ (filed s);
  - the set of sections is Φ and the block datum β (both filed B); the block count is ν (filed N);
  - the neighbour sets of a cluster set are Z_R (filed packets B);
  - the Siegel parameter is μ (filed m), and the first degree, stage degree, pair count and sparse count are d_u, J_u, k_u and m_u (filed d₁, J, k₂, m₂);
  - the local parameter is λ, which EllipticCurveEnvironmentsPartIII writes t.

  The dictionary to the suppliers' names is in the Conventions.
- **Tight sections for any family of points.** 1.3(a) defines tightness for any family A(e, i), as the collection's Tight does. 3.12(b) applies it to pins that need not be marks; span_moved assumes no marks.
- **Needs lines (triage C5).** LocalDifferentsThroughEmbeddingsPartIII 1.1 is added to 1.4, 2.9 and 3.11, LocalDifferentsThroughEmbeddingsPartII to 5.19 (law 7), and EllipticCurveTorsorPoints 3.9 to 5.20. 4.13 gets its own Needs line. The NewtonPolygons comparison moves to a Remark in 1.7. Every layer's Dependencies paragraph lists, for each section, the items of its Needs line.
- **Mathlib (triage C6).** 1.1(c) cites `IntermediateField.finrank_sup_le` (Mathlib/FieldTheory/IntermediateField/Adjoin/Basic.lean, namespace IntermediateField, section Supremum) and `IntermediateField.equivMap` (Mathlib/FieldTheory/IntermediateField/Basic.lean, line 809, namespace IntermediateField). 3.11(b) cites `NumberField.house` (Mathlib/NumberTheory/NumberField/House.lean, line 40). I read these at the pinned Mathlib 9a422c5. The brief names no Lean command, so nothing was elaborated.
- **No backticked own names.** The design has no `Suggested.lean`, so every proposed declaration is described in prose. plan.json carries the proposed names.

## Adversarial-pass table

The computations are in a scratch script (pure Python, exact rationals and big integers where possible, logarithms for the parameter inequalities).

| Statement | Instances tried | Values computed (both sides) | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) r_p² < r_p | p = 2, 3, 5 | 1/4 < 1/2; 1/9 < 1/3; 1/25 < 1/5 | holds | none |
| 1.1(a) equality clause | Q = R, dist_e(Y, R) = 1/5 | dist(Q, Y) = 1/5 = dist(Y, R), dist(Q, R) = 0 | the strict hypothesis is needed | Check added |
| 1.1(b) samples, k ≤ p | p = 5, k = 6, ρ_e(V) = 1/5 | ρ(V)⁴ = 1/625 < |5|_e = 1/5, so ρ(5V) = 1/25 ≠ r_5 = 1/5 | k ≤ p needed | Check added |
| 1.1(b) degenerate | k = 1; k = 0 | Y_0 = Q with dist 0 ≤ r_p; empty family | holds | filed Check kept |
| 1.1(c) sizes | good p ≥ 5 against D = 2^(100Bt); K = ℚ(i), K′ = ℚ(√2) | odd prime ∤ power of 2; log 4 ≤ log 2 + log 2 (equality) | holds | none |
| 1.2(b) pin transport | n = 0; n = 1, ω = 0, g fixing K, U ∈ T(K) | correction 0; g·pin(e∘g) = ctr(e) − c(g) − g·U = pin(e) + (U − g∗U) | holds; direction pinned | Convention witness added |
| 1.2(c) separation | ω_i − ω_j ∈ E[N], with p ∤ N and with N = p | ρ = 1 by EllipticCurveEnvironmentsPartIII 1.1(e); for N = p, 1.1(f) there allows ρ⁴ ≥ 1/p < 1 | p ∤ N needed | none |
| 1.3(e) | d = 0, k ≥ 1 | the constant p^k: canonical value p^(−k) = r_p^k at pads over p, p^k = e^(k·log p) at archimedean worlds | the cost k·log p + κ·0 is attained | Check added |
| 1.3(c) | d = 1 | Sects(1, 1) = ℂ·σ_E, σ_E(0) = 0 | d ≥ 2 needed | Check added |
| 1.3(a) k = 0 | r_p^0 = 1 | cheap ⇒ tight | consistent | Check added |
| 1.4(a) | Φ cheap, ε = 1 | fee(f − f₀) ≤ r_p³·1 | holds | none |
| 1.4(c) vs (d) | S′ = {p, q}, p ≠ q; S′ = ∅ | Σ 3·log = 3·log p + 3·log q; cost log J + adelicCost K + H | (c) is (d); (d) degenerate case consistent | (d) added, Check |
| 1.4 exponent 3 | exponent 2 instead | the landing comparison r_p² < r_p² is false | 3 needed | Check added |
| 1.5(b) count | N = 5, J = 10, 12, 13 | 2J = 20, 24 < 25; 26 > 25 | 2J < N² is sharp for the final pair | Check added |
| 1.5(c) | p = 5, k = 2, Z_R empty / full | products 1/25 and ≥ 1/625 | holds | none |
| 1.5 degenerate | ι empty, k = 0 | J − 2 isolated points and a final pair | holds | filed Check kept |
| 1.6(b) normalisation | normalising at a point of green r_p, J = 2, k = 0, p = 5 | γ = 5^(−2); probe value ≥ 5^(−4) against nearness bound 5^(−3) | the comparison fails, so normalising at a point of green 1 is needed | Check added |
| 1.7 | J = 2, Z = {Q, −Q} | y = −λ(Q)², |e(y)| = ρ(Q)² = |e(z)|, #Z = 2 = J | holds | filed Check kept |
| 1.7 non-uniformiser | z² in place of z, J = 4 | ρ^J = |e(z)|², bound 2·#Z ≥ 4 allows #Z = 2 | only bulk J/2; the uniformiser law is what gives J | Check added |
| 1.7 parity | J odd | x_E^(J/2) is not a section (EllipticCurveTorsorPointsPartIII 2.3(c) is for even d) | "J even" used | Check added |
| 1.8(a) threshold | P = 3, J = 2P^200 and J − 1 | (J − 2)/J = 1 − 3^(−200) exactly; (J − 3)/(J − 1) < 1 − 3^(−200) | sharp | Check added |
| 1.8 θ = 0 | Often_K(0, φ) | 0·[K : ℚ] ≤ #∅ = 0 | holds | Check added |
| 2.9(b) degenerate | J = 2 | #ι·k + 2 ≤ 2 forces ι = ∅ or k = 0; Often at 0 holds | consistent | Check added |
| 2.9(b) J > 0 | #ι·k + 2 ≤ J | J ≥ 2, so H″/J is defined | holds | none |
| 2.10(b) | n = 1; n = 2 | K′ = K: [K : ℚ] ≤ [K : ℚ], R_K ≤ R_K + Σ log q; #E[2] = 4 = n² | holds | Check added |
| 2.10(c) sign | Y = nQ, Q₁ = U + Q | Y − pin(e, i) = n(Q₁ − ctr(e)) − ω_i | holds | Convention witness |
| 3.11(a) | k = 0; k > d | conclusion = hypothesis; no injection {1..k} → d zeros, so the supposed failure cannot occur | holds | Check (k = 0) |
| 3.11(b) | ι = ∅, μ = 0 | 0 < 0 false | μ ≥ 1 needed | Check added |
| 3.12(a) | g fixing K | V = 0, K^g = K, f^g = f, paired section f·f′, |z|_w ≤ 1 at finite worlds | reduces to the product case | Check added |
| 3.12(b) in 5.20(b) | d = d_u, F = ℚ(E[D]) | d_u²·D⁴ = X^80000060000 < X^200000000000 = P^(10B) | holds | none |
| 4.13 ℓ(q) | q = 2, 3, 5 | ℓ = 3, 2, 2; gcd = 1 each; constant ℓ = 2 at q = 2 has gcd 2 | the choice is needed | Check added |
| 4.14(a) digits | ℓ ∈ {2, 3}, c ≤ 4, every n < ℓ^(2c): 7722 cases | 0 failures (sum of squares, count ≤ ℓ²c, divisibility); 13 ↦ [1, 2, 2, 2] | holds | Check added |
| 4.14(a) parameters | exponents per P^103; count bound | 2 < 100·log 4 = 138.63; 9(100P^103 + 1) + 2 ≤ P^104 from P = 901 on, and P = X^100 is far larger | holds for every u | none |
| 4.14(c) | q = 2 and q odd; m = 2 | q = 2: r_q⁴ = 1/16 < |2| = 1/2, ρ(2ℓ^c U′) = 1/4 = r_q²; q odd: |2| = 1; four centres of weight 1, sum of weights 4 = m² | holds | Check added (m = 2) |
| 4.15(a) | Σ over (ℤ/k)², k = 1, …, 6 | (0, 0) in each case | holds | Check added (k = 1, 2) |
| 4.15(a) count | Σ k_i² = m² | equals dim Sects(m, 1) | consistent | Check added |
| 4.15(b) factors | q = 5, b = 1, s_e = 5 | r_q^b·s_e = 1 ≤ 1; lower bound r_q^b·ϱ/s_e ≥ r_q^(ν+4+2b) using s_e ≤ q^b | holds | none |
| 4.16(d) | m = 2, ν = 4, b = 1 | 1 + (4 + 4 + 2)·4 = 41 | holds | Check added |
| 4.16(e) | P = 3, 4 (exact) | 1 + (P^104 + 4 + 2P)·P^104 ≤ P^210 true | holds | none |
| 4.17 chain | P = 3 exact (H, H′, R_K), P = 11 (adelicCost), P^214 ≤ e^P | all true; P^214 ≤ e^P from P = 1576 on | holds for every u (P ≥ 2^(100·exp(10^100))) | Check added |
| 4.17 height | M = 2 | height ≤ P^214/4 only | M ≥ p ≥ e^P needed | Check added |
| 5.18(a) | p ≠ q | log q ≤ L = log P < P ≤ log p | holds | Check added |
| 5.18(b) ready cost | P = 3, 10 (exact) | 100(1 + 4P^104)² + 4P^220 ≤ P^230 true | holds | none |
| 5.18 wallet of ℚ(E[D]) | P = 3 | 4·log D = 8·10^8·log 3 ≈ 8.8·10^8 ≤ 3^104 ≈ 10^49.6; localDiff ≤ (1 + 8·10^8)·L ≤ 10^15·L | holds | none |
| 5.19 budget | exponents of X | P^230 = X^23000 < J_u = 8X^30000; 10^9·P·J_u = 8·10^9·X^30100 ≤ X^30200 (X^100 ≥ 8·10^9) | holds | Check added |
| 5.19 local differents | factor 4·10^15 + 1 + 4·10^8 + 400 = 4000000400000401 | ≤ √L, as √L ≥ 10^16 | holds | none |
| 5.19 log J_u | log 8 + 30000·log X | = log 8 + 300·L ≤ 400·L | holds | Check added |
| 5.20(a) height | e^(−P)·D² ≤ 1 and P ≥ 4·10^9 | e^(−P)D² ≤ 1 iff P ≥ 4·10^8·log P (from about P = 10^10); 2 + 2·10^9·P ≤ P² at P = 4·10^9 | holds | none |
| 5.20(a) fraction | J_u against 2P^200 | 8X^30000 ≥ 2X^20000 | holds | none |
| 5.20(b) counts | exponents of X | k_u·2k_u = 128X^59920 < 512X^59920 = m_u·d_u; 2m_u·P = 1024·d_u·X^20; 2 + 6 = 8; k_u/J_u = X^(−40) | holds | Check added |
| 5.20(b) τ = 0 | offsets {0, τ} = {0} | one offset, the two events coincide | consistent | Check added |
| 5.20(c) | n = 1; n = D | E[1] = {0}, height ≤ 2(e^(−P) + 10^9·P) ≤ P²; n = D gives (a) | holds | Check added |
| 5.21 | heights and fractions | X^20·√X = P^(41/200); X^(−40) = P^(−2/5); P²/D² = P^(−399999998) | consistent with the manuscript comparison | Check added |
| 5.21(c) vs (b) | the trivial twist | orbit of 0 is {0}, so it is η-hard only for η ≤ 1 < P^(10B); it satisfies Input′ | (c) applies, the switch does not | Check added |
| Conventions: cluster radius witness | y² = x³ − 2 at 5, Q = (3, 5) | 2Q = (129/100, −383/1000) lies on the curve; |x(2Q)|_5 = 25; ρ = 1/5 = r_5 | holds | witness added |

Context, generality and vacuity:
- Each statement carries its standing hypotheses in its own sentence: number field, good prime, marks, killed by m, and so on.
- The generality equals the collection's Lean wherever the Lean is more general: tight for any family, prescription at finite sets. No statement is narrowed.
- 3.12(b) quantifies over F only through ω_i ∈ E(F) and d²·[F : ℚ] < η.
- The data of 2.9–5.20 are tied to the construction by their hypotheses.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None. The general case, the manuscript's Proposition 2.4 for principally polarised abelian varieties of any dimension over a number field, belongs to the families on the board for abelian varieties (AmbientAbelianVarieties, AbelianTorsorPoints). It is not an extension of this roadmap in its own direction.

## Gaps

None. The filed text writes no addition to another roadmap, and the design needs none. plan.json has an empty gaps list.

## Ownership

- On content main and at the open roadmap heads, I ran `roadmaps grep -i --readme-only` for "harvested point", "tight section", "cluster set", "auxiliary origin", "two prescribed reductions", "block datum", "approximation property of" and "ShaFiniteness/Seed". There were 94 lines, all unrelated: approximation properties of Banach spaces and of local rings, cluster sets in probability and conformal mapping, block data of theta lifts, and roadmaps grouped in multi-roadmap pull requests. No other roadmap plans this construction.
- On the board, the siblings own what is cited (Scope and ownership).
- The roadmaps that compare their constructions with this one are consumers or comparisons: AbelianTorsorPointsPartIII/IV/VI and SmallSectionsOnAmbientAbelianVarietiesPartIII, at the triage stage.
- The homonyms (wallets, switches, harvest, marks, pins, stages, games, readiness, targets) are named once in the Conventions.
- `roadmaps resolve` on the README reports no cross-roadmap citation and no Lean name found nowhere. It did not check Lean names outside TauCetiRoadmap; I checked the Mathlib names at the pin, above.

## Sources

- OAI26TSF (certified; author-page). I opened Definition 2.2 (p. 17), Proposition 2.4 with (2.1) (p. 18), Proposition 2.6 (p. 19), Lemma 2.11 (p. 23), §2.4 and Lemma 2.13 (p. 28), §2.5 and Lemma 2.14 (p. 32), §2.6 (p. 33), Lemma 2.16 (p. 34), §2.7 (pp. 35–36), §2.8 (p. 36), and Definition 2.17 with the conclusion of the proof of Proposition 2.4 (p. 37). The printed running heads equal the page positions (OAI26TSF line 795 reads page 17, line 844 page 18). The eleven comparison lines check against Proposition 2.4: P = log p ∼ (log M)^(1/102), f = P^(−2/5), 1 ≤ D ≤ P^B, the ordinary bound P/D², the switch bound 1 + P·f^(1+1/g), the period threshold C_per·D^(2g)·l^g, log[L_z : ℚ] ≪ P^103 and (2.1). `cited_for` is now 5.20(c), 5.21 and 5.21(c).
- OAI26lib (certified; author-page). All 23 Seed files are in the sources cache, read at commit 25d68c0. Every declaration named on a Locators line was read there, and its hypotheses and conclusion agree with the README's statement. For example:
  - harvest takes `[Pads]`, Even J, `2*J < D^2` and the budget;
  - Game.stage takes `n ≤ u.D`, the S-clean n, `1 ≤ b ≤ u.P` and TightSpan of cost `1e6 * stageDeg u * b`;
  - Game.pair has the bounds X^20·√X and (X^40)⁻¹;
  - span_moved takes `T.Hard r` and `d*d*finrank F < r`, without marks;
  - prescribe is over any Finset of primes.
  `cited_for` now lists every target except 5.20(c) and 5.21(c), whose locator is OAI26TSF.
- Sources I could not read: none. No `needs-references.toml` was written.
- Only these two texts are cited. The statements I take to be new with them are the notions and theorems of 1.2–5.21: marks and pins, cheap and tight sections, forcing, cluster sets, landing, bulk by the Eisenstein-type template, harvest, release, sparse sections, one conjugation, blocks, templates and local targets, the auxiliary origin, games, wallets, the stage, the two steps and the headline. The classical facts their routes use come through the supplier roadmaps: the ultrametric law, root location, Siegel's lemma, the distribution relation and the laws of local differents. The comparison with Eisenstein's criterion is cited to NewtonPolygons §6.1 on main. The digit expansion of 4.14(a) and Σ_(τ∈E[k]) τ = 0 are elementary and proved in the routes.

## Dependency-check output

```
candidate: EllipticCurveTorsorPointsPartIV is not in the merge order yet; checked as if placed after LocalDifferentsThroughEmbeddingsPartII (the intake inserts it when its design is accepted)
depcheck: 164 roadmaps, 927 edges, 0 problem(s)
exit 0
```

No UPWARD and no CYCLE line. This is the run on the final README. An earlier run on the first draft gave 169 roadmaps and 954 edges, also with 0 problems; the counts move between runs as the index of open pull requests refreshes.

## Section-check output

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 3312aa7b2650 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
exit 0
```

A probe on a scratch copy with one bogus signed id, EllipticCurveEnvironments §9.99, on the Needs line of 1.5 was refused as UNRESOLVED, so the signed citations are read. The bare citations of the board-only suppliers are not read by the section check. This is the board's established form for suppliers that are neither on content main nor in an open pull request.

The worker's own scans found no hits: process residue, private paths, LaTeX, pull-request numbers, target ids, TeX residue, long fences and layer ids. No name on the never-cite list occurs.

## Filed text

| Filed § | In the roadmap | Status |
| --- | --- | --- |
| Preamble: scope | Summary; Layer guide | reworded |
| Preamble: statuses | Conventions, "Statuses and sources" | reworded |
| Preamble: class arguments and deep terms | Conventions, "Class arguments and deep terms" | reworded; the instance is cited to LocalDifferentsThroughEmbeddings 3.8(g), and the sentence that this roadmap does not state its proof is kept |
| Preamble: notation and conventions | Conventions | reworded; letters renamed for one meaning each (Decisions) |
| Preamble: owned elsewhere | Scope and ownership; Exact supplier contracts | reworded |
| §1 | 1.1 | reworded (fields K′; Needs adds LocalDifferentsThroughEmbeddings 4.10 and the two Mathlib names) |
| §2 | 1.2 | reworded (offsets ω) |
| §3 | 1.3 | reworded (κ, f′; tight for any family of points, the collection's generality) |
| §4 | 1.4(a)–(c) | reworded; (d) added beside (c), which follows from it |
| §5 | 1.5 | reworded (neighbour sets Z_R) |
| §6 | 1.6 | reworded (template f₀) |
| §7 | 1.7 | reworded; NewtonPolygons moved from the Needs line to a Remark |
| §8 | 1.8 | cited: LocalDifferentsThroughEmbeddingsPartIII 2.8(a)–(b), as filed; the forms applied (the threshold J ≥ 2P^200, the covering over K′ with Z and g_R) are stated |
| §9 | 2.9 | reworded (K′ for fields) |
| §10 | 2.10 | reworded |
| §11 | 3.11 | reworded (μ); status "T1 given the addition used in LocalDifferentsThroughEmbeddingsPartIII 1.7(d)" kept |
| §12 | 3.12 | reworded (Ω, f′, f₁, η) |
| §13 | 4.13(a) | reworded (F₀); (b) added |
| §14 | 4.14 | reworded |
| §15 | 4.15 | reworded (β, ν, ϱ) |
| §16 | 4.16 | reworded |
| §17 | 4.17(a) | reworded (C₃ for Part III's constant); (b) added |
| §18 | 5.18(a)–(c) | reworded (κ, α, p′ ∈ S); (d)–(e) added |
| §19 | 5.19(a) | reworded (J_u, ω); (b) added |
| §20 | 5.20(a)–(b) | reworded (d_u, J_u, k_u, m_u); (c) added |
| §21 | 5.21(a)–(b) | reworded (the labels ordinary and switch become (a) and (b)); (c) added |
| §22 | Relation to the manuscript | reworded; LaTeX line numbers replaced by printed numbers and pages |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; sources.toml | reworded |

Citations of the family are carried as filed, converted from the family's § numbers to section ids by the scheme every sibling README states (Part I §5(b) is EllipticCurveTorsorPoints 2.5(b); LocalDifferentsThroughEmbeddingsPartII §1(b) is 1.3 there). No citation is re-pointed to another roadmap. The filed citations of LocalDifferentsThroughEmbeddingsPartIII are kept although that roadmap exists nowhere yet (Doubts). Neither check refuses them, so no gap is recorded.

## Beyond the filed text

- 1.4(d), prescription at any finite set of primes. The filed §4 notes it as the Lean's form; it is stated here as a target.
- 4.13(b), 4.17(b), 5.18(d)–(e), 5.19(b), 5.20(c) and 5.21(c): the ordinary request without hardness at every level n ≤ D with prime factors in S, with the weak forms on its route (triage G2). Locator: OAI26TSF Proposition 2.4 (p. 18), which asks the period condition only for switches and allows every 1 ≤ D ≤ P^B.
- Conventions with witnesses: the cluster radius on y² = x³ − 2 at 5, the direction of PadIso and the sign of a pin.
- Checks beyond the three filed ones, listed in the adversarial-pass table.
- Downstream consumers: AbelianTorsorPointsPartVI (1.8(a)) and the comparisons of AbelianTorsorPointsPartIII/IV, beside the filed consumers.
- One meaning per letter, with a dictionary to the suppliers' notation.

## Doubts about the filed text

- **LocalDifferentsThroughEmbeddingsPartIII cannot be read.** The filed text cites its §§1, 5, 7–8, and calls it the home of the former Part II's matter. It is not on content main, in no open roadmap pull request and not a board package. The current board package EllipticCurveTorsorPointsPartII still carries that matter under its old name, without the fractions of embeddings of §8. I relied on three things:
  - the filed descriptions (the filed Notation says what Often is; §8 says what its §8(a)–(b) allow);
  - EllipticCurveTorsorPointsPartII's filed §§1, 5 and 7, whose statements match the uses (representative pads, the approximation of sections with its exact conclusion, Siegel's lemma with congruences and its count k·#ι < m·#κ);
  - the collection's Seed/Often.lean (Often.imp, Often.mono, often_cover).

  The citation and the status "cited" stay as filed. If LocalDifferentsThroughEmbeddingsPartIII is never filed, 1.8's statements would need a home, and EllipticCurveTorsorPoints 3.13(c) already defines Often.
- **Plain slips corrected (Needs lines only, triage C5).** §§4, 9 and 11 omitted LocalDifferentsThroughEmbeddingsPartIII §1 (representative pads). §19 omitted LocalDifferentsThroughEmbeddingsPartII (law 7). §20(b) omitted Part I §9 (the degree of the division field). §13 had no Needs line.
- **A loose bound, not a slip.** The §19 route bounds Σ_(s∈S)(log s + 2·log n) by L·(L + 2·log D). The sharper L + 2L·log D also holds; the filed form is kept, being true as L ≥ 1.
- No filed statement was found false, and no filed status contradicts its locator. All 23 Seed files were read as text, without building. No file contains `sorry` or an axiom; the triage's reading is confirmed by the declarations quoted above.
