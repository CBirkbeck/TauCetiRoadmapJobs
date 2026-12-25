# DESIGN-RestrictionSpacesOfStationsPartIII

Design of `RestrictionSpacesOfStationsPartIII` (Part III of the six-part RestrictionSpacesOfStations family; Base RestrictionSpacesOfStations). Files: `packages/RestrictionSpacesOfStationsPartIII/design/README.md`, `packages/RestrictionSpacesOfStationsPartIII/design/plan.json` (3 layers, 58 targets, 0 gaps; `validate_plan` reports no problem), `packages/RestrictionSpacesOfStationsPartIII/sources.toml` (4 entries; `sources check`: 0 problems).

## What the design covers

- **Layer 0 (new, 0.14):** for every number field, inertia at an embedding v : K → ℂ_p, (a)(i) σ inertial at v ⟺ σ in the inertia group of 𝔭_v, (ii) its order is e_p, (iii) Unram(K, p) ⟺ only the identity is inertial (K Galois); (b) diffLog ≥ 0, = 0 off the discriminant, R_K = Σ_(p∈s) diffLog(K, p) for s containing the prime divisors of disc K. Statable from Mathlib alone.
- **Layer 1 (filed §§1–6 = 1.1–1.6):** every filed clause, with 1.1(b′) (clearing at every r above the price, triage G4) and 1.2(c′) (coherence at unramified primes with no hypothesis, triage G2(ii)).
- **Layer 2 (filed §§7–13 = 2.7–2.13):** every structure field by field with the Lean's constants (Conventions table, triage G6); 2.9(e) T1; two derived theorems added: 2.12(f) (Quota is G-small for rooted plates) and 2.13(f) (clauses (5)–(6) of the mesh law hold for all station parameters, by 2.9(e)).
- Ids follow triage G1: the minor id is the filed number (non-contiguous ids are accepted by both checks); the Conventions table maps §n(x) to k.n(x), including §12(b)(1)–(10) and §13(d)(1)–(6).

## Departures from the triage, with reasons

1. **G2(i) and G3 are a section of their own, 0.14, not clauses 1.2(c′)(i) and 1.2(d′).** Both are classical facts about every number field that need only Mathlib, IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 and PressureLawsAndTaggedPacketsPartIII. As clauses of 1.2 they would inherit 1.2's Needs (Parts I–II, HLC I–II), so a consumer needing only them (LocalDifferentsThroughEmbeddings, whose triage cites "RestrictionSpacesOfStationsPartIII 1.2(c′)(i)" and "1.2(d′)") would be scheduled behind this whole family. The brief also asks a statement whose natural owner is a roadmap in a pull request (here PressureLawsAndTaggedPacketsPartIII, places, §3.6) to be planned here "in a section of its own that says where it belongs"; 0.14 says so in the Scope. The id 0.14 takes the next free number after §13, as HyperfiniteLengthCategories took 0.14 and 4.15. **For LocalDifferentsThroughEmbeddings' design:** cite 0.14(a)(iii) for its field 2 (unram_iff) and 0.14(b) for its §8(c); "1.2(c′)(i)" and "1.2(d′)" do not exist.
2. **G2(ii)** is 1.2(c′), as the triage asks; its route is 0.14(a)(iii) + 1.2(c).
3. **1.2(c)'s hypothesis.** As the triage's G2 binds: the class PlaceAPI is defined in LocalDifferentsThroughEmbeddings §8(b), whose Needs cite this section, so 1.2(c) takes as hypothesis the one clause of PlaceAPI its route uses (the inertia criterion for all Galois number fields), named in the statement; every instance of PlaceAPI gives it, so the statement as written implies the filed one. PlaceAPI was not moved down: it is a class of nine statements on divisors, places, Frobenius elements and split primes that nothing else here needs, and 0.14 proves the clause used.
4. **Letters renamed** to avoid clashes (consumers cite clause ids, not variable names), following RestrictionSpacesOfStationsPartII's triage C6 where it applies: A, A′ for matrix pairs (B = res(bar)); modes m, m′, m″ (n is z's hypernatural; filed §6 used m, n, o); resX(s, t) for the cold restriction (res is the residue map); y′ for the third width of 1.3(b) (w is the lane wire); κ for the guard bound of 2.7 (u is a scale); c′ for the matching quote of 2.9(d) (d is a scale); A′ for the booked family of 2.9(b); spans b = (U₀, U₁) (L is the lanes); rolling families Φ (r is a scale); quote sheets Ψ (q is the marked prime); the sum c_p = 2·diff(p) + 3·log p in 1.6's route (k is the station field). The Conventions state each.

## Supplier ids used (checked at the copies named)

| Supplier | State | Ids cited | Form on Needs |
| --- | --- | --- | --- |
| RestrictionSpacesOfStations | board triage only (`packages/RestrictionSpacesOfStations/target.md`, verdict design; no design) | filed §§1–7, 18, 19 (its triage C1: minor id = filed number) | unsigned `RestrictionSpacesOfStations 5` |
| RestrictionSpacesOfStationsPartII | board triage only (part-ii; no design) | filed §§1–10, 13, 16, 19 (its C1) | unsigned |
| HyperfiniteLengthCategories | design on board PR #45021, head 6629125 | 2.4, 2.5, 3.6, 3.7, 4.9 (filed §4 = 2.4, §5 = 2.5, §6 = 3.6, §7 = 3.7, §§9–11 = 4.9–4.11) | unsigned |
| HyperfiniteLengthCategoriesPartII | design on board PR #45038, head 5367a1d | 1.1, 1.2, 1.4, 2.6, 2.7, 4.10, 4.12, 5.14 | unsigned |
| HyperfiniteLengthCategoriesPartIII | design on board PR #45041, head 10dce54 | 2.4, 2.7, 3.9, 3.10, 3.12, 3.13, 3.14, 4.15, 4.16, 4.17 | unsigned |
| PressureLawsAndTaggedPacketsPartIII | open content PR #8415 (head bc161b8), ORDER line 545 | Conventions (Unram, diffLog), §3.6(a) (filed "PL III §6" = 3.6 per its numbering table) | signed |
| PressureLawsAndTaggedPackets | open content PR #7656, ORDER line 62 | Conventions (R_K) | "PressureLawsAndTaggedPackets (Conventions)" |
| IdelicReciprocityCountsAndCyclotomicClassGroups | main (ShortGRH folder) | §1.2(e) | signed |

Every HLC clause cited was read at its head: e.g. HLC II 2.6(b) (res monotone on moderate elements), 4.12(a) (finite standard types small), 4.12(b) (Σ_s(res∘g) = res hsum), 5.14(d)–(e) (Slack, Ej, scales); HLC III 2.7(b) (U ≤ V, dim V ≤ dim U ⟹ U = V), 3.12(a) (copair), 3.13(a) (injective ⟺ dim X ≤ rank, surjective ⟺ dim Y ≤ rank), 3.14(a) (zone objects), 4.16(c) (copi), 4.17(d) (dim of a product). Parts I–II were read in their filed texts (`packages/RestrictionSpacesOfStations/filed.md`, `packages/RestrictionSpacesOfStationsPartII/filed.md`) for every clause a route uses (Part I §§1, 2(c), 3, 5, 6(b), 7(c)–(d); Part II §§1, 2, 4, 6, 7, 8, 9, 10, 13, 16, 19).

## Ownership and duplication

- `roadmaps grep` (main and the 498 open roadmap pull requests at their heads) for gapBill/sepBill/ratioBill, GoodCut/RadixSync/MeshSale, "rolling famil", "critical width", "synchroni[sz]ed cut": no match. "inertial at v" / inertia at an embedding: only IdelicReciprocityCountsAndCyclotomicClassGroups §§1.1, 1.4 (inertia groups of places of an algebraic closure Ω, for G_K) and DeligneWeightsAndPurityPartII (local monodromy): other formulations; 0.14 cites IRCCG §1.2(e) only. diffLog: only PressureLawsAndTaggedPacketsPartIII (its Conventions, 3.6(e)–(e′), 3.7), which defines diffLog and bounds it for ramified p but states neither its vanishing off the discriminant nor the sum formula; its §3.6(a) is cited for Unram ⟺ e_p = 1.
- Board: LocalDifferentsThroughEmbeddings' triage plans its §8(c) "without the class, diffLog ≥ 0, its vanishing, R_K = Σ diffLog" and already says it will cite this roadmap for them (its C4); RestrictionToSynchronizedIntervalsPartII §8 cites the inertia field as this roadmap's. Single owner: here.
- Mathlib/Tau Ceti at the pins have inertia groups, their order (`Ideal.card_inertia_eq_ramificationIdxIn`), the discriminant criterion (`NumberField.not_dvd_discr_iff_isUnramifiedIn`), Tau Ceti `Ideal.isUnramifiedAt_iff_inertia_eq_bot` (TauCeti/NumberTheory/NumberField/Frobenius/DecompositionGroup.lean, for a prime ideal Q) and `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot` (TauCeti/NumberTheory/RamificationInertia/Unramified.lean); none states the criterion at an embedding v : K → ℂ_p or diffLog. They are cited, not restated.
- `Suggested.lean` is not part of this design; no declaration name of another roadmap is used as a name here.
- `roadmaps overlaps RestrictionSpacesOfStationsPartIII`: "no roadmap RestrictionSpacesOfStationsPartIII on main or in an open roadmap pull request" (the design is not yet a pull request).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.14 "inertial at v" | ℚ(i) at p = 2, 3, 5; conjugation c | p = 2: x = a + bi with a, b ∈ ℤ_2, |v(cx) − v(x)| = |2b| ≤ 1/2; p = 3: |v(c(i) − i)| = |v(−2i)| = 1; p = 5, 𝔭_v = (2 + i): |v((2 − i) − (2 + i))| = 1 | c inertial at 2 only | witness in Conventions; Check "inertia, not decomposition" (at 3, c preserves |v| but is not inertial) |
| 0.14(a)(i) | σ in inertia, x = a/b, b ∉ 𝔭_v | numerator b(σa − a) − a(σb − b) ∈ 𝔭_v; |v(b·σb)| = 1 | holds | route written |
| 0.14(a)(ii) | ℚ(i) at 2, 5; ℚ(√−3) at 3 | |I| = 2 = e_2; |I| = 1 = e_5; at 3, ω = (1 + √−3)/2: c(ω) − ω = −√−3, |v| = 3^(−1/2) < 1, |I| = 2 = e_3 | holds | — |
| 0.14(a)(iii) | ℚ(i) at 2, 3, 5; cubic α³ = α + 1 | 2 \| 4 and |I| = 2; 3 ∤ 4, |I| = 1 (decomposition group 2); 5 ∤ 4, |I| = 1; cubic: disc −23, 23 = 𝔭₁𝔭₂², Aut(K) = 1 | holds for Galois K, fails for the cubic | Galois kept; Check added |
| 0.14(b) | ℚ; ℚ(i); ℚ(√−3); ℚ(√5); s too small; s with extra primes | ℚ: D = 1, R = 0, empty sum; ℚ(i): diffLog(2) = log 2 ≈ 0.693147 = R; ℚ(√−3): (log 3)/2 ≈ 0.549306 = R; ℚ(√5): (log 5)/2 ≈ 0.804719 = R; ℚ(i), s = {3, 5}: 0 ≠ log 2; s = {2, 3, 7}: log 2 + 0 + 0 | holds iff s ⊇ primes of D | hypothesis on s kept; Check |
| 1.1(a) | x = 0, 1, 1/2, 2 in ℚ(i); empty L | ht(scalar 0) = 0; ht(scalar(1/2)) = log⁺(1/2)/n = 0 = home(1/2)/n; OK(scalar(1/2)) false; with L empty, OK(scalar(1/2)) would hold and ht(scalar 2) = 0 ≠ (log 2)/n | holds, needs L ≠ ∅ | route cites nonempty lanes (Part I §7(c)) |
| 1.1(b) | ℚ(i), x = 1/2 | clearers b ∈ 2ℤ[i], house ≥ log 2; b = 2: home(2)/n = (log 2)/n ≤ price + 1/n, home(bx) = home(1) = 0 | holds | Check |
| 1.1(b′) | r = price + 1/n; r slightly above price | route: total(A) < n·r and Part I §2(c) (strict) | holds for r > price; (b) is r = price + 1/n (n > 0) | stated with strict inequality, as Part I §2(c) |
| 1.2(a) | A with an entry 1/p; σ-twisted embeddings | |v(1/p)| = p > 1: IntegralAt and OkLocal(vertical) both fail; OkLocal(atPrime) at (w∘σ⁻¹, σ): |w∘σ⁻¹(σ a)| = |w(a)| | consistent | — |
| 1.2(c), (c′) | ℚ(i), A = 1 at id, 0 at c; p = 2, 5 | p = 2: A(v, c·1) = 0 ≠ 1 = A(v, 1), not coherent, and Ram(2); p = 5: only g = 1 inertial, coherent | holds | Check |
| 1.2(d) | ℚ(i), menu ∋ 2 | Σ diff = log 2 = rd; diff(2) = rd (equality in diff ≤ rd); diff(3) = 0 | holds | Check |
| 1.3(b) | composite order; x = y; A = 0 | vx(x, y′, AA′) = vx(y, y′, A)∘vx(x, y, A′) since track(AA′) = track A∘track A′; reversed composite undefined unless V(y′) = V(x); Pass(x, y, 0) ⟺ x ≲ y (ht 0 = 0) | holds | Check |
| 1.3(c) | x = 1, y = 2 (unit > 0); x = y + 1/v(sharp) | dims unit·1 ≤ unit·2 so v(1) ≤ v(2), and v(1) = v(2) would need equal dims: the variant "x ≲ y ⟹ v(x) = v(y)" fails; 1/v(sharp) tiny at G, so x ≈_G y and v(x) = v(y) | holds | — |
| 1.3(d) | crop parameters | a = B/2, b = B, a + b = 3B/2 ≤ 2B, B > 0 | holds | — |
| 1.3(e) | m = 1, m = 2 | logSize(1) = 0: (e) = injectivity clause of (c); logSize(2) = (log 2)/n tiny at sharp; ℓ + x ≤ y + 1 | holds | Check (m = 1 is (c)) |
| 1.4(a)–(b) | A = 0, b = 0, b = 2 | br(s, 0) = 2·br(s, 0) ⟹ 0; priceB even so −A CheapB; scalar(0) Cheap but ver(s, 0) = 0 not bijective, excluded by b ≠ 0; price(scalar 2) ≤ (log 2)/n | holds | Check (b = 2) |
| 1.5(a)–(b) | x = μ_s; t = s | ev(s, μ_s) = id (ColdPage (1)); resX(s, s) = ev(s, μ_s) = id | holds | — |
| 1.5(c) | t = s; res μ_s = res μ_t = 1 with res x = 3, 2, 1/2 | t = s: rank unit·min(res x, res μ) ≠ unit·min(res x, 2 res μ) when res x ≥ 2 res μ > 0; apart: ranks 2·unit, 2·unit, unit/2 | apartness needed | Checks |
| 1.5(e) | I empty; one-point I; res x = Σ | I = ∅: Σ = 0, target the zero object, surjective; injective iff res x = 0, then dim V(x) = 0; one point: (e) = (g) through res; equality: bijective | holds | Check (one slot) |
| 1.5(c) context | library signature | ev_pair_dim_mass carries `omit [SectionPage z]`: the cold page alone, as filed | holds | — |
| 1.6(a)–(b) | powMat(p, ±1), e = 0 | powMat(p, −1) not integral at p (|v(1/p)| = p) so not m → m, but twist(m, 1) → m by (b); e = 0: powMat(p, 0) = 1, Sub(m, m) | holds | witness and Check |
| 1.6(d) | n = 10, s.t = 1/4, p = 2 in ℚ(i); n·s.t integral; diff(p) = 0 (p = 5) | ord = 3, ratio fare 0.207944, sep fare 0.415888, toll 0.623832 ≤ (0.35)(5 log 2) = 1.213008; integral case toll = 3·s.t·log 2 > 2·s.t·log 2 (the variant s.t(diff + log p)); p = 5: sepBill = 0, toll = (ord/n)·log 5 ≤ (s.t + 1/n)·3·log 5 | holds; coefficients 2, 3 needed | Checks |
| 1.6(d) scales | c_p/n tiny at G | c_p ≤ v(u)^j ≤ v(sharp)^(j′); n > v(sharp)^i for all standard i (T > 1, T⁴ ≺ n); tiny at sharp ⟹ tiny at G ≤ sharp | holds | written out |
| 1.6(e) | X ≤ 0; X = k·log p/n; X = (1/2)·log p/n | step = 0, fare 0 ∈ [X, log p/n]; step = k, fare = X; step = 1, fare = log p/n ∈ [X, X + log p/n] | holds | Check (easy pair) |
| 1.6(f) | m = m′ | toll ≥ (log p)/n > 0 (ord ≥ 1), so the first claim never gives Sub(m, m) (that is (a)); gap bill ≥ 1 and Sub(twist(m, g), m) | consistent | — |
| 2.7 | identity, zero, κ < 0 | row weight of 1 is 1 ≤ e^κ ⟺ κ ≥ 0; 0 scoped for all κ (0 ≤ e^κ); strut(0) = 2·strut(0) | consistent with 1.3(c) | Checks |
| 2.8 | I empty; I a point | copi over ∅ = 0, maskCols(⊥) = Π_∅ V(x) × ker ev(s, y); one column: kernel = {(u, v) : ev(s, y)v = br(s, A)(ev(s, x)u)} = MM's relation | consistent with Part II §13 | Checks |
| 2.9(a)–(d) | band (1, 2), t = 1, c.x = c.y = floorWide; A = 0 | μ = log 2 ≈ 0.693147 ≥ 1/Slack_590000000; b = 2 ≤ slotCap; floorWide < ledge | definitions not vacuous | Checks |
| 2.9(e) | z not roomy, c.x = ledge | 1 ≺_v(basic) ledge (Part II §1(b)): ledge not moderate at d = basic, so c.x is not a width | roomy hypothesis needed | — |
| 2.10 | U = ⊥; width 1 | restrict(⊥, x) = ⊥ (den = ⊥), mass 0, (2)–(6) hold; res 1 = 1, (3) at 1 is the definition of mass | Sync(⊥) ⟺ height(⊥) = 0 | Checks |
| 2.11 | unit = 0; plain good cut vs Sync | height/0 = 0 and limit(c) = c.y·ν + K0·self > 0 for wide c.y: MeshSale vacuous; GoodCut (2), (3), (5), (6), (7) give Sync (1)–(4), (6) | consistent | Checks |
| 2.12(b) | (5) against (8); Quota at G = EjS_10 | EjS_17 < EjS_54 (1 ≺_(Ej_17) Ej_54): (8) follows from (5); at G = EjS_10, Ej_14 is not moderate: Quota not small, so the hypothesis matters outside rooted plates | (8) redundant, kept (used by (e)) | Check; 2.12(f) added |
| 2.12(c) | unit = res(Ej_12), G = EjS_17 | Ej_12 moderate at G (Ej_12 ≤ Ej_17), not tiny (≥ 2): res(Ej_12) > 0 ≥ SectionPage (1) | consistent | Check |
| 2.12(d)–(e) | b = (U, U); x < 0, x > ledge | amount 0, gain 0; v′(x) = (U₁ ⊓ v(0)) ⊔ U₀ resp. (U₁ ⊓ v(ledge)) ⊔ U₀ ≥ U₀ = den | liner axiom holds | Checks |
| 2.12(f) | rooted z | |Quota|ₕ = 2^(Ejbits_14) ↦ Ej_14 ≤ Ej_17 ≤ v(G)^k (v(of(Ej_17)) equivalent to Ej_17) | holds | added (T1) |
| 2.13(c)–(d) | trivial span; clause (3) | gain(c, f) = 0; cashBound − floor = μν + target/10^6, so (3) ⟺ μν ≤ 99·target/10^6 | consistent | Checks |
| 2.13(f) | roomy and non-roomy z | (5) = 2.9(e) second claim; (6): c.y wide (2.9(e)) then CheapB (2.9(e)); non-roomy: (5)–(6) vacuous | holds | added (T1) |
| Library status of 2.13 | Desk/Finale.lean, Desk/Exit.lean | RebaseDone := ∀ z [Rooted z], ∃ r, r.Sound ∧ r.SoundScan; rebase_done : RebaseDone | the filed status is borne out | — |

Library check: the 21 extractions contain no `sorry`, `axiom` or `native_decide` (grep -a -w on each).

## Notions moved down from later roadmaps

None. PlaceAPI (LocalDifferentsThroughEmbeddings §8(b), downstream) is not moved down: 1.2(c) takes as hypothesis only the clause its route uses, and 0.14(a)(iii) proves it (Departures, 3).

## Proposed Part IIs

None.

## Gaps

None. `plan.json` has `"gaps": []`; no supplier addition is planned. 0.14 is a target of this roadmap (its natural home, PressureLawsAndTaggedPacketsPartIII §3.6, is an open pull request, not main).

## Sources

- OAI26TSF (M2), OAI26BSD (M1), OAI26lib: already certified in the manifest. Locators rechecked in the extractions: OAI26TSF §16.1 (line 21769, page 436), 16.1.3 (line 21851, p. 438), Definition 16.9 (line 21989, p. 441), 16.1.8 (line 22055, p. 442), Definition 16.12 and Theorem 16.13 (lines 22089, 22096, p. 443, running head read at line 22088); OAI26BSD §3.4.1 (line 2433, p. 50), Definition 3.31 (line 2509, p. 52). The 21 OAI26lib files were fetched again through the service into a scratch manifest (the package keeps the single OAI26lib key); file line = extraction line − 4; declarations read: see the README locators. Key confirmations (lines of the Lean files): Place/Inertia.lean unram_iff_inertia (line 81, under [IsGalois ℚ K], no class); Place/API.lean rdLog_sum (line 67: every p ∉ s unramified); Place/Complete.lean placeAPI (line 84); Rect/Eval.lean ev_pair_dim_mass (lines 88–89, after omit [SectionPage z]); Rebase/Contract.lean, the structures of 2.12–2.13 (lines 15–159); Desk/Finale.lean RebaseDone (line 18), Desk/Exit.lean rebase_done (line 13).
- **Mil20 (new):** J. S. Milne, *Algebraic Number Theory*, v3.08 (2020), from the author's page (service class open-repository, certified). Read: Theorem 3.35 (Mil20 line 2667, printed p. 60, running head at line 2644), §7 "Ramification groups" with the definition of G_0 by |σα − α| < 1 (lines 5721–5732, p. 130) and Theorem 7.58 (lines 5748–5755, pp. 130–131), Proposition 8.10 and the diagram with I(P) of order e (lines 6066–6087, pp. 139–140). Cited in 0.14 for the classical facts, as the brief's rule on classical citations asks.
- No text was missing; no `needs-references.toml` was written.

## Dependency check

```
candidate: RestrictionSpacesOfStationsPartIII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 125 roadmaps, 565 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The board-only suppliers (RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories I–III) are not in the merge order or the content repository, so the check places this roadmap after its last known supplier; the merge order must put those five first (as their own triages say).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
sections: 0 finding(s) against 9c9f16dbcc8d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The board-only suppliers are written unsigned with their name before each id on the Needs lines and in the Dependencies paragraphs (`RestrictionSpacesOfStations 5; HyperfiniteLengthCategoriesPartII 2.6`), the form the board uses until a supplier is a content pull request; when they become pull requests the signs are to be restored (`HyperfiniteLengthCategoriesPartII §2.6`). `roadmaps resolve` lists only those board-only roadmaps and the downstream names of the Scope (LocalDifferentsThroughEmbeddings, RestrictionSpacesOfStationsPartVI, RestrictionToSynchronizedIntervalsPartII and PartVIII) as found nowhere; no Lean name is unresolved. The backticked Mathlib names (`PadicComplex`, `Ideal.inertia`, `Ideal.mem_inertia`, `Ideal.card_inertia_eq_ramificationIdxIn`, `Ideal.ramificationIdxIn`, `NumberField.discr`, `NumberField.discr_ne_zero`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `Nat.prod_factorization_pow_eq_self`, `padicValInt`, `Real.log`) were each found at the pinned Mathlib with their namespace (the tool does not check them on this host).

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope, statuses, Owned line, notation | Summary, Conventions, Scope and ownership | reworded; the Owned line becomes the citations and the supplier contracts at the HLC design ids |
| §1 | 1.1(a)–(b) | reworded (letters only); 1.1(b′) added beside it |
| §2(a), (b), (d) | 1.2(a), (b), (d) | reworded |
| §2(c) | 1.2(c) | reworded: the hypothesis "an instance of PlaceAPI" is written as the clause of PlaceAPI that the route uses (the inertia criterion), named in the statement, PlaceAPI being defined downstream (LocalDifferentsThroughEmbeddings §8(b)); every instance gives it, so the statement implies the filed one; status "T1 given its hypothesis" as filed |
| §2, Classification (the clause of PlaceAPI, the inertia group, e_p) | 0.14(a), 1.2 prose | moved: stated as 0.14(a) for every Galois number field; cited |
| §3 | 1.3 | reworded (w → y′, B → A′) |
| §4 | 1.4 | reworded (res(s, t) → resX(s, t), B → A′) |
| §5 | 1.5 | reworded (res(s, t) → resX, u → t′) |
| §6 | 1.6 | reworded (modes n, o → m′, m″; c → ⌈diff/log p⌉, k → c_p in the route) |
| §7 | 2.7 | reworded (u → κ) |
| §8 | 2.8 | same, in own words |
| §9 | 2.9 | reworded (N inlined, B → A′, d → c′, q → Ψ) |
| §10 | 2.10 | same, in own words |
| §11 | 2.11 | reworded (q → Ψ) |
| §12 | 2.12 | reworded (L, U → U₀, U₁; q → Ψ); 2.12(f) added |
| §13 | 2.13 | reworded (r → Φ; L, U → U₀, U₁; q → Ψ); status of the collection's proof carried as filed; 2.13(f) added |
| Why it matters (end goal) | Summary, first two sentences | reworded: the rank identity of RankAndOrderOfVanishing named first, the other two results second, reached through RestrictionSpacesOfStationsPartVI, InterpolationAtRetainedPlaces and RestrictionToSynchronizedIntervals |
| Known sources | References, sources.toml | carried; the LaTeX line numbers of the filing are replaced by printed numbers and pages, and Lean line ranges by declaration names |

Citations as filed, mapped: "HLC I §n" → HyperfiniteLengthCategories §k.n; "HLC II §n" → HyperfiniteLengthCategoriesPartII §k.n; "HLC III §n" → HyperfiniteLengthCategoriesPartIII §k.n (each design's own numbering table); "PL III §6" → PressureLawsAndTaggedPacketsPartIII §3.6 and "PL III, conventions" → its Conventions (its numbering table); "PressureLawsAndTaggedPackets, Conventions" kept; Parts I–II kept at their filed numbers.

## Beyond the filed text

- 0.14: the inertia criterion at an embedding (a)(i)–(iii) and the laws of diffLog (b), for every (Galois) number field, with Checks and the classical citation Mil20 (triage G2(i), G3; own section, Departures 1).
- 1.1(b′): clearing at every r above the price (triage G4).
- 1.2(c′): coherence at unramified primes with no hypothesis (triage G2(ii)).
- 2.12(f): Quota is G-small for rooted plates (T1).
- 2.13(f): clauses (5)–(6) of the mesh law hold for all station parameters (T1, from 2.9(e)).
- Conventions: the numbering table, the constants table, the letter renames, three witnesses (inertial at v, direction of twisting, ≲ versus ≲_G), the formal-statement plan.
- Checks in every section (listed in the adversarial table) and the Downstream consumers list at the new ids.
- Source Mil20.

## Doubts about the filed text

- None about truth: every T1 route was rechecked against the named library declarations and the suppliers' statements (table above), and the library's locators bear out each filed status (including the collection's proof of a sound rolling family, Desk/Exit.lean rebase_done).
- Remarks, not doubts: §12(b)(8) follows from §12(b)(5) (EjS_17 < EjS_54), and §13(d)(5)–(6) follow from §9(e); both are kept as filed, and the README records the implications (2.12 Check, 2.13(f)).
- Plain slips: none found.

## Suspicious text

None. The filed text, the triage and the fetched files contain no instruction addressed to the worker.
