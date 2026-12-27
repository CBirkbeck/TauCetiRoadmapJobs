# Repair report: FIX-DESIGN-EllipticCurveTorsorPoints~2

One review: `REV-DESIGN-EllipticCurveTorsorPoints` (findings F01, F02; small correction C01; no format notes). Files changed: `packages/EllipticCurveTorsorPoints/design/README.md` and `packages/EllipticCurveTorsorPoints/design/plan.json`. `sources.toml` is unchanged.

## F01 (P1) — applied differently

Change: AmbientAbelianVarietiesPartV and AbelianTorsorPointsPartV were not suppliers but consumers, so citing them closed two cycles. The base parameter, horizontal sums, edges and tags (1.1) and the twists of T² (3.6, 3.8(a)–(b), 4.14) are now stated here with their own routes. The other four suppliers were checked against their texts. When they are accepted is not actionable in this package.

**Two of the six were consumers: the cycles, and the repair.**

- *AbelianTorsorPointsPartV.*
  - Its filed text takes the base parameter from this roadmap. Its §1(a) says "a base parameter (ET Part I §1(a))", and its §1 Needs line is "ET Part I §1(a), (c); …". Its Notation adds that the abelian Lean receives the base parameter of ET Part I §1(a) through the elliptic files.
  - Its triage (`packages/AbelianTorsorPointsPartV/target.md`, final target 1.1 and C2, C3) binds its design to cite EllipticCurveTorsorPoints 1.1(a), (c) and 3.13(c). It also states its own edges and tags on (ℤ/D)^(2n), with a Compare line to 1.1(c).
  - The collection's Lean agrees. ShaFiniteness/Base.lean declares `Param`, `IsEdge`, `tag` and `horiz` itself (file lines 17 and 153–158). ShaAV/SF/Base.lean declares `ParamV` with first field `base : Param` (file line 35) and its own `IsEdgeV`, `tagV` and `horizV`.
  - So "1.1 needs AbelianTorsorPointsPartV §1.1" was a cycle. The section the design cited states no base parameter: it consumes this one.
- *AmbientAbelianVarietiesPartV.*
  - Its triage (`packages/AmbientAbelianVarietiesPartV/target.md`, "No merge" and Suppliers) lists EllipticCurveTorsorPoints as earlier in the order of supply, with 3.7(e) and 4.17(a) on its Needs lines. It reads this roadmap's 3.6 and 4.14 as statements to compare with ("Compare lines 3.6, 3.10, 3.12, 4.14"). Its Consumers list names no EllipticCurveTorsorPoints.
  - Its filed §2 Needs line cites "EllipticCurveTorsorPoints §14".
  - This roadmap's own triage (`target.md`, C4) lists the suppliers without either Part V. It also says "No Needs line names a consumer: never … AmbientAbelianVarieties".
  - The elliptic Lean defines its twist on its own: ShaFiniteness/Twist/Defs.lean, `structure Twist` (OAI26lib line 25 of the worker's extraction), with no ShaAV import. Its classes and periods are in ShaFiniteness/Descent/Class.lean.
  - So "3.6/3.8/4.14 need AmbientAbelianVarietiesPartV §1.2" was a cycle as well. Also, AmbientAbelianVarietiesPartV's filed §13 has clauses (a)–(d) only, so "AmbientAbelianVarietiesPartV §4.13(e)" (3.6 Remark, 4.16(f) route, Scope) pointed at nothing.

What changed in the README (plan.json follows each change):

- **1.1.** The citations of AbelianTorsorPointsPartV §1.1(a)–(b) are replaced by the definitions themselves, which (a) and (c) already wrote out in full. The route of (c) reads "Definitions". The Needs line and the Dependencies list Mathlib only.
- **3.6.**
  - (a) defines a twist by the cocycle presentation: cocycle law, algebraic values, vanishing on fixer K_T, centres with the first and second laws, and a real point. The filed text gave this presentation and the Lean uses it.
  - (b) states that ∗ is an action, with c(1) = 0 and g∗(P + Q) = g∗P + g·Q. Its route proves the laws instead of citing them.
  - The Remark no longer cites the nonexistent §4.13(e).
- **3.8(a)–(b).** These get a route of their own. Choose one g_j for each of the [K : ℚ] restrictions to K (LocalDifferentsThroughEmbeddings §1.2(b)–(c)); every g∗P lies in {g_j∗Q : Q ∈ O_K(P)}. The Needs line now cites LocalDifferentsThroughEmbeddings §1.2.
- **4.14.**
  - (a), (b), (c) and (e) are stated here.
  - The route of (b) uses the orbit sum: n·c = ∂(−s). The orbit of 0 is finite because c(g) depends only on g restricted to K_T.
  - The routes of (c) and (e) check the laws of a twist for the shift and the scaling. They also show period(T) ≤ |n|·period(n·T), including the case period 0.
  - The Needs line now cites LocalDifferentsThroughEmbeddings §1.2.
- **Other places.**
  - The Conventions list of family citations drops both Part Vs.
  - The Summary's placement paragraph says this roadmap states the base parameter and the twists, and names the two Part Vs as building on them.
  - 4.16(f) loses its comparison with the nonexistent §4.13(e).
  - Scope and ownership: "owns" now lists the base parameter, horizontal sums, edges and tags. The cited items and the §4.13 comparison are removed. "Does not treat" adds the parameters of the abelian case.
  - The `### From TauCetiRoadmap.AmbientAbelianVarietiesPartV` and `### From TauCetiRoadmap.AbelianTorsorPointsPartV` contracts are removed. The LocalDifferentsThroughEmbeddings §1.2 contract adds 3.8 and 4.14.
  - Downstream consumers gains an entry for each Part V, with the ids their triages use.
  - plan.json: the two supplier entries are removed, the `AmbientAbelianVarietiesPartV §1.2` prerequisites become `LocalDifferentsThroughEmbeddings §1.2`, the ATP V prerequisite of 1.1 is removed, and both Part Vs are added as consumers.

Ownership of the moved material was searched with `roadmaps grep` on main and at the open roadmap pull-request heads ("base parameter"; "centre … pad"; "second law"). Only unrelated uses turned up, so no other roadmap owns these objects. Neither moved notion belongs to a supplier earlier in the order.

**The four other suppliers: what I checked, and why the rest is not actionable here.** Their texts now exist on the board, though not on content main or in a roadmap pull request:

- LocalDifferentsThroughEmbeddings: design accepted on board main, at line 637 of the board's current `merge-order/ORDER.txt`. The job's copy of ORDER.txt predates this. Its package is under review (head 2e52dd2).
- EllipticCurveEnvironmentsPartII: design under review, head 11bcfa6.
- EllipticCurveEnvironmentsPartIII: design under review, head f15e55f.
- LocalDifferentsThroughEmbeddingsPartII: design under review, head 48046b7.

I read every cited section at those heads (for LocalDifferentsThroughEmbeddings, both the accepted design and the package). None of them cites this roadmap except as a downstream consumer, so no other cycle exists.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2, 2.3, 3.6, 3.9, 4.16 | LocalDifferentsThroughEmbeddings §1.1(a), (d), (e) | yes | yes | extension of embeddings to AutC; z ∈ K iff fixed by fixer K; elements fixed by all of AutC are rational; g(x) ∈ alg iff x ∈ alg |
| 2.2, 3.6–3.9, 3.13, 4.14, 4.16, 4.17 | LocalDifferentsThroughEmbeddings §1.2(a)–(h) | yes | yes | number fields and finite orbits (a); restrictions to ℂ and to ℂ_p (b); index [K : ℚ] (c); hull (e); fld_K, orb_K, Stab and the degree formula (f)–(h) |
| 2.5, 3.6, 3.10 | LocalDifferentsThroughEmbeddings §2.3(a), (d), (e), (f) | yes | yes | alg ⊆ padAlg e; e′⁻¹∘e fixes padQ e; isometry on padAlg e; density |
| 3.10, 3.13 | LocalDifferentsThroughEmbeddings §2.4(a)–(b) | yes | yes | localDiff; inertia e fixes padQ e |
| 2.4 Remark, 4.15 | LocalDifferentsThroughEmbeddings §§3.5(c), (e) and 3.6(c) | yes | yes | ht = absLogHeight₁ = psum of log⁺; place normalisation; grouping by places |
| 3.11, 3.12 | LocalDifferentsThroughEmbeddings §3.8(a)–(b) | yes | yes | adelicCost; statements 7 and 8 |
| 2.5, 3.10 | LocalDifferentsThroughEmbeddings §4.10(a) | yes | yes | \|n\|_w = 1 iff p ∤ n; \|p\|_w = 1/p |
| 2.3, 2.4 | LocalDifferentsThroughEmbeddings §4.11(a)–(c) | yes | yes | w·g, place_K (equal iff w = w′·g, g fixing K), Over, field-finite, averages |
| 2.4, 4.15 | LocalDifferentsThroughEmbeddings §4.12(a)–(c) | yes | yes | asum = psum on functions Over K; monotone, invariant; asum(log\|x\|) = 0 for algebraic x |
| 3.10, 3.11 | LocalDifferentsThroughEmbeddingsPartII §1.1(a) laws 2, 9 | yes | yes | law 2 is inertia within the residue disc; law 9 is localDiff = diffLog for Galois K |
| 3.10, 3.12 | LocalDifferentsThroughEmbeddingsPartII §1.1(c), §1.3 | yes | yes | Unram(K, p) iff inertia e′ fixes K at every pad e′ at p; the class holds |
| 3.11 | LocalDifferentsThroughEmbeddingsPartII §1.2(e), (e′) | yes | yes | (e′) gives statement 7 of LocalDifferentsThroughEmbeddings §3.8(b) without the class of place data, and statement 8 from it |
| 2.3, 2.5, 3.10, 3.13 | EllipticCurveEnvironmentsPartII §2.7(a)–(d) | yes | yes | ρ at archimedean places and over primes; ultrametric law; integrality; √\|Δ\|·ρ(P − Q) bound; every ξ is x(P); \|Δ\|_w = 1 at a good prime |
| 2.3, 2.4 | EllipticCurveEnvironmentsPartII §2.8(a) | yes | yes | quadratic functions and their laws |
| 2.3 | EllipticCurveEnvironmentsPartII §3.11(a)–(b) | yes | yes | transport ratio; r(x + y)r(x − y) = r(x)²r(y)² |
| 4.15 | EllipticCurveEnvironmentsPartII §3.13 | yes | yes | every theta model carries a metric datum |
| 2.3–2.5 | EllipticCurveEnvironmentsPartII §4.14(b)–(d) | yes | yes | slack; Z ∈ [1/s_w, s_w]; δ(P)²δ(Q)²\|x(P) − x(Q)\| = δ(P + Q)δ(P − Q) |
| 3.10 | EllipticCurveEnvironmentsPartIII §1.1(e) | yes | yes | ρ_w = 1 on nonzero points of G_n when \|n\|_w = 1 |
| 3.11 | EllipticCurveEnvironmentsPartIII §2.9(d) | yes | yes | a multiplicative map f : H → A is trivial on some K ≤ H with [G : K] dividing [G : H]·#A |
| 4.15 | EllipticCurveEnvironmentsPartIII §§3.10, 3.11, 3.13(b)–(c) | yes | yes | the short curve is a curve of type (a, b); changes of variables; naturality |
| 4.15 | EllipticCurveEnvironmentsPartIII §4.17(a) | yes | yes | admissible model over ℤ, which EllipticCurveEnvironments §4.14(c) defines as a₁ = a₂ = a₃ = 0 with Δ ≠ 0 |

No id or clause letter needed correcting. What remains is the review's request that these four have texts on content main or in a roadmap pull request, and places in the merge order. That depends on the board accepting their designs and ordering them. No edit of this package can settle it, so this part is not actionable here. The section check's 54 `UNRESOLVED` lines (below) are exactly these citations. They will resolve when each supplier opens its roadmap pull request.

I kept the signed form (`LocalDifferentsThroughEmbeddings §1.2`) rather than a name-only form that would silence the check. The citations are exact and checked, and the next review can read them.

## F02 (P1) — applied

The review is right. With x(0) = y(0) = 0, the pair (0, 0) is no point of y² = x³ + 1: it gives y² = 0 but x³ + 1 = 1.

- plan.json 4.15c: "Q_P = (x(P), y(P))" → "Q_P … with coordinates (x(P), y(P)) for P ≠ 0, and the point at infinity for P = 0". A degenerate test is added for P = 0.
- The README already said this. I added the same instance as a Check of 4.15(c): Q_0 = O, both sides are 0, and the pair (0, 0) is no point of the curve.

I searched for the same construction elsewhere. In README 4.15(c), Q_P is correct, and the route's "P ↦ Q_P is an isomorphism E(K) → W_(a,b)(K)" holds with it. Mathlib's `naiveHeight_eq_logHeight₁` treats 0 through `xRep` (Mathlib/NumberTheory/Height/EllipticCurve.lean:43–46), so the naive-height step holds at P = 0. The 2.3 Remark takes coordinates only for points with no 2ⁿP = 0. No other coordinate pair is formed at 0.

## Small corrections

- C01, applied: `WeierstrassCurve.Affine.Point.map_eq_self_of_mem_inertiaSubgroup` now points to TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Inertia.lean. That file declares it at line 138, beside the other two declarations of the entry at lines 115 and 161. The entry now lists all three under that file.

## Checks

Dependency check (`gate --candidate … --only EllipticCurveTorsorPoints`):

```text
candidate: EllipticCurveTorsorPoints is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 162 roadmaps, 902 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections … --name EllipticCurveTorsorPoints`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 54 finding(s) against 432677686cec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- All 54 findings are `UNRESOLVED: … : <Supplier> §x: no roadmap has that name`. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Before this repair there were 56. The four AbelianTorsorPointsPartV and AmbientAbelianVarietiesPartV lines are gone. Two LocalDifferentsThroughEmbeddings §1.2 lines are new: the Needs lines of 3.8 and 4.14, where §1.2 replaced AmbientAbelianVarietiesPartV §1.2.
- By supplier: LocalDifferentsThroughEmbeddings 30, EllipticCurveEnvironmentsPartII 11, LocalDifferentsThroughEmbeddingsPartII 7, EllipticCurveEnvironmentsPartIII 6. They are the board-only citations of F01.

| README line | supplier | sections reported UNRESOLVED |
| --- | --- | --- |
| 95 | LocalDifferentsThroughEmbeddings | §1.1; §1.2 |
| 127 | EllipticCurveEnvironmentsPartII | §2.7; §2.8; §3.11; §4.14 |
| 127 | LocalDifferentsThroughEmbeddings | §1.1; §4.10; §4.11 |
| 153 | EllipticCurveEnvironmentsPartII | §2.8; §4.14 |
| 153 | LocalDifferentsThroughEmbeddings | §4.12 |
| 177 | EllipticCurveEnvironmentsPartII | §2.7; §4.14 |
| 177 | LocalDifferentsThroughEmbeddings | §2.3; §4.10 |
| 208 | LocalDifferentsThroughEmbeddings | §1.1; §1.2; §2.3 |
| 235 | LocalDifferentsThroughEmbeddings | §1.2 |
| 261 | LocalDifferentsThroughEmbeddings | §1.2 |
| 282 | LocalDifferentsThroughEmbeddings | §1.1; §1.2 |
| 317 | EllipticCurveEnvironmentsPartII | §2.7 |
| 317 | EllipticCurveEnvironmentsPartIII | §1.1 |
| 317 | LocalDifferentsThroughEmbeddings | §2.3; §2.4; §4.10 |
| 317 | LocalDifferentsThroughEmbeddingsPartII | §1.1; §1.3 |
| 348 | EllipticCurveEnvironmentsPartIII | §2.9 |
| 348 | LocalDifferentsThroughEmbeddings | §3.8 |
| 348 | LocalDifferentsThroughEmbeddingsPartII | §1.1; §1.2; §1.3 |
| 378 | LocalDifferentsThroughEmbeddings | §3.8 |
| 378 | LocalDifferentsThroughEmbeddingsPartII | §1.1; §1.3 |
| 406 | EllipticCurveEnvironmentsPartII | §2.7 |
| 406 | LocalDifferentsThroughEmbeddings | §1.2; §2.3; §2.4 |
| 444 | LocalDifferentsThroughEmbeddings | §1.2 |
| 472 | EllipticCurveEnvironmentsPartII | §3.13 |
| 472 | EllipticCurveEnvironmentsPartIII | §3.10; §3.11; §3.13; §4.17 |
| 472 | LocalDifferentsThroughEmbeddings | §3.5; §4.12 |
| 515 | LocalDifferentsThroughEmbeddings | §1.1; §1.2; §2.3 |
| 541 | LocalDifferentsThroughEmbeddings | §1.2 |

`roadmaps resolve` on the README lists six leads, all known:

- the four board-only family names on the Conventions line;
- AmbientAbelianVarietiesPartIII §10, in 2.4(c), which records where the filed text placed the Cauchy–Schwarz addition (no Needs line);
- LocalDifferentsThroughEmbeddingsPartIII §8, in 3.13(c), which names the home of Often, stated here.

No Lean name is unfound. This design has no `Suggested.lean`; nothing was elaborated.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(c) horiz, edge, tag (now defined here) | d = 1 for the arithmetic, q₀ = (1, 0), x = (3), z = (0, 1), e = (−1), b = 1 | horiz = (3, 0); tag = (3 − 1)·(1, 0) + (0, 1) = (2, 1); tag at b = 0 is (3, 1) = horiz + z; difference (−1, 0) = b·e₀·q₀ | agrees with the existing Check; e = 0 and e = (2) are not edges | none |
| 3.6(a)–(b): ∗ is an action, c(1) = 0 | trivial twist; c = −∂R with R = (1, √2) on y² = x³ + 1 and h with h(√2) = −√2 | trivial: g∗P = g·P. For −∂R: h·R = −R, so c(h) = 2R; c(h²) = 0 = c(h) + h·c(h) = 2R − 2R; 2R = (−7/8, 13√2/32), and 169/512 = 169/512 on the curve | the action law holds. The right-action variant fails by the Conventions witness | none |
| 3.6(b): g∗(P + Q) = g∗P + g·Q | c = −∂R as above, any P, Q | both sides equal g·P + g·Q − g·R + R | holds; the variant g∗P + g∗Q would add c(g) twice (2R ≠ 0 at h) | stated |
| 3.6(a) centres and real point | shift of the trivial twist by R: ctr(e) = R, P_∞ = R | first law g·R + (R − g·R) = R; second law the same; real point the same | a twist; constant centres are allowed here because the cocycle compensates (compare the Check with c = 0) | none |
| 3.8(b) new route | trivial twist, K = ℚ(√−3), P with x(P) = (1 + √−3)/2, y(P) = 0; trivial twist at P = 0 with K = ℚ | S = {P, conj·P} has 2 = [K : ℚ]·1 elements and contains the whole orbit; at P = 0, r ≤ 1, and the trivial twist is 1-hard but not 2-hard (S = {0}) | sharp at P = 0 | none |
| 4.14(b) period divides orbit size | shift by R as above | orbit of 0 = {0, 2R}, so n = 2 and s = 2R; n·c(h) = 4R and ∂(−s)(h) = h·(−2R) + 2R = 4R; period 1 divides 2. Reading the period as the orbit size would give 2 ≠ 1 | holds | route written |
| 4.14(b) period ≥ 1, hardness | trivial twist; any twist | orbit of 0 has ≤ [K_T : ℚ] elements, so the period divides a positive integer; trivial twist: period 1 and 1-hard | holds; every twist has a finite period | route written |
| 4.14(c) shift | trivial twist, P = R | c′ = −∂R; Q = 0 ∈ T(ℚ) gives R ∈ (T − R)(ℚ), since g∗′R = g·R − g·R + R = R | the equivalence holds both ways (g∗′(Q + P) = g∗Q + P) | route written |
| 4.14(e) scaling | n = −1; n = 2 on a class of order 6; n = 0 | −T: period(T) = period(−T), equality; 2T has period 3 and 6 ≤ 2·3; n = 0 would give period(T) ≤ 0 (existing Check) | holds; the period-0 branch is vacuous for twists by (b) | route written |
| 4.15(c) at P = 0 (F02) | a = 0, b = 1, K = ℚ | Q₀ = O; height(0) = 0 (2.4(b)) and ĥ(O) = 0; the pair (0, 0) gives 0 ≠ 1 | holds with the point at infinity | Check added; plan fixed |
| Downstream entries | the filed texts and triages of both Part Vs | AbelianTorsorPointsPartV: ET Part I §1(a), §1(c), §13(c), which are 1.1(a), 1.1(c), 3.13(c). AmbientAbelianVarietiesPartV: 4.17(a); Compare 3.6, 3.10, 3.12, 4.14 | consistent | entries added |

## Notes for the maintainer

- **Consequences for AmbientAbelianVarietiesPartV.**
  - Its triage cites "EllipticCurveTorsorPoints 3.7(e)" for the orbit–degree formula. This design has no 3.7(e): the formula is LocalDifferentsThroughEmbeddings §1.2(h), as the design report said.
  - Its design should cite LocalDifferentsThroughEmbeddings §1.2(h). Its citations of 4.17(a) and its Compare lines (3.6, 3.10, 3.12, 4.14) stay valid.
  - It must not be listed as a supplier of this roadmap: this roadmap precedes it.
- **AbelianTorsorPointsPartV** cites 1.1(a), (c) and 3.13(a), (c), (d). Those ids are unchanged, and 1.1 now states what it takes.
- **Merge order.** With both Part Vs consumers, this roadmap's suppliers in the family are EllipticCurveEnvironments (I–III) and LocalDifferentsThroughEmbeddings (I–II). The Conventions line says so.
- **Unchanged.** No name of this roadmap that others cite changed. Every id and clause letter is kept.
- **Sources.** To check the ownership direction I read two further OAI26lib files: ShaFiniteness/Base.lean and ShaAV/SF/Base.lean, at the manifest's commit. I read them through a scratch manifest and recorded nothing in `sources.toml`. No text was requested.

## Beyond the filed text

- Routes written here for 3.6(b), 3.8(a)–(b) and 4.14(b), (c), (e). The filed text cited AmbientAbelianVarietiesPartV for them.
- The Check at 4.15(c) for P = 0, and the matching plan test.
- Downstream consumer entries for AbelianTorsorPointsPartV and AmbientAbelianVarietiesPartV.

## Doubts about the filed text

- The filed "Owned elsewhere" and §§1, 6, 8, 14 name AmbientAbelianVarietiesPartV §2 and §13(e), and AbelianTorsorPointsPartV §1(a)–(b), as owners. Those roadmaps' own filed texts take the same objects from this one. AbelianTorsorPointsPartV §1 says "base parameter (ET Part I §1(a))" and its Needs line is "ET Part I §1(a), (c)". AmbientAbelianVarietiesPartV §2's Needs line is "EllipticCurveTorsorPoints §14".
- The filed citations are therefore circular, and were corrected under F01.
- AmbientAbelianVarietiesPartV's filed §13 has no clause (e).

## Filed text

| Filed section | Where in the roadmap | Row |
| --- | --- | --- |
| §1 | 1.1 | corrected: F01. Filed: "(a) A parameter u is a base parameter (AbelianTorsorPointsPartV §1(a)): …"; "(c) … are those of AbelianTorsorPointsPartV §1(b)". Now the base parameter is defined here, and horiz, edges and tags are defined by the formulas the filed (c) itself gives. Constants and sizes are unchanged. |
| §6 | 3.6 | corrected: F01. Filed: "a twist (AmbientAbelianVarietiesPartV §2(a)) … The Lean uses the following cocycle presentation of AmbientAbelianVarietiesPartV §2(c) …; by (b) the two forms give the same twists"; "(b) The laws … are LocalDifferentsThroughEmbeddings §2(g) and AmbientAbelianVarietiesPartV §2(a)–(b)". Now the filed cocycle presentation is the definition, and the laws listed in (b) are stated as filed, with a route written here. |
| §8 | 3.8 | corrected: F01. Filed: "(a) and (b) are the last clause of AmbientAbelianVarietiesPartV §2(d)". Now (a)–(b) are stated as filed, with a route through LocalDifferentsThroughEmbeddings §1.2(b)–(c). |
| §14 | 4.14 | corrected: F01. Filed: "those of AmbientAbelianVarietiesPartV §2(a)", "By §2(d) there", "the shift … (§2(c) there)", "the scaling of §2(c)–(d) there". Now (a)–(e) are stated as filed, with routes written here. |
| §15 | 4.15 | same. A Check was added to the added clause (c); plan 4.15c corrected (F02). |
| §16 | 4.16 | same. The added clause (f) loses its comparison with the nonexistent AmbientAbelianVarietiesPartV §4.13(e). |
