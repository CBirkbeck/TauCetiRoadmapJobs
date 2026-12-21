# FIX-DESIGN-ResolutionInPositiveCharacteristicPartV~2

Repair of the design (`packages/ResolutionInPositiveCharacteristicPartV/design/README.md`, `design/plan.json`) after review REV-DESIGN-ResolutionInPositiveCharacteristicPartV. There are 7 findings: F01 is disputed, F07 is applied differently, and F02–F06 are applied. C01, C02 and N01 are applied too. `sources.toml` is unchanged.

## F01 (P1) — disputed

Citations unchanged. The base's package README, the text that lands on main, numbers the cited section §3.3 (*Smoothness off a subspace, resolving, and regularity*) and has no §3.4; only the accepted design says §3.4. Citing §3.4 would break at the port. The Conventions bullet now names the section's title beside §3.3.

## Evidence for F01

- The base package is read-only at its board pull-request head `f12922e` (`packages/ResolutionInPositiveCharacteristic/README.md`). Its Layer 3 headings are `### 3.1 Spans and principal spans` (line 169), `### 3.2 Localisations and domination` (line 202) and `### 3.3 Smoothness off a subspace, resolving, and regularity` (line 227). There is no `### 3.4`. Its own Dependencies line (line 260) says "3.3 uses 3.1, 3.2, …".
- The package's §3.3 holds the predicates this README uses: smoothness off, resolving with the support clause and the smooth-and-monomial clause, blow-up points and charts, and regular ⇔ formally smooth. These are exactly the contents of the accepted design's §3.4. The package closed the numbering gap and moved the old Layer 5 to Layer 4 as well.
- The package's own reviews check this section as §3.3. REV-PKG-ResolutionInPositiveCharacteristic~3 (board commit `bf3adf8`) has the rows "3.3 corrected blow-up points" and "3.3 resolving", and its citation table cites "3.3 | LocalUniformization Layer 2 / §2.6".
- The design report of this roadmap already recorded the choice: the design cites the base at the package's numbering, unchanged between package heads `6db56a8` and `f12922e`. The head is still `f12922e`.
- §3.1 (spans) and §3.2 (domination) have the same number in both texts, as the review says.

## F02 (P2) — applied

§1.2 API: "unit ideal exactly when some mark is a unit of A" → "when …; the converse can fail when A is not local". New bullet: for local R ⊇ A, boundary a unit for R ⇔ some mark a unit of R (argument of base §3.1(a)). New Check: marks {t, 1 − t}. Needs, Dependencies, plan: §3.1.

## F03 (P2) — applied

§4.3: the last subdivision clause now reads "every **old** index active for F′ was active for F", old indices being the images under J ⊔ T → J ⊔ (T ⊔ {∗}). A new Check records the zero-radius instance; the plan statement and a test follow. Source: `active_of_star_mem_active`, G/Cox/Ray.lean, `embedIndex i`.

## F04 (P2) — applied

§3.2, Check *Orthogonality is needed*: the family is now h_c for c ∈ k^×, and the count uses "k^× is infinite". The Check adds that the frame (t) is orthogonal at c = 0, with h_0(1 + t) = 0 = max(h_0(1), h_0(t)). The plan test is updated to match.

## F05 (P2) — applied

§5.5 route, step 3: "a ≥ 0 off the new active set, which lies in the old inactive set" → the new frame's inactive indices lie among F₀'s (4.2(b)). Admissibility and ⟨e_j − a, w₀(x)⟩ ≥ 0 are taken for F₀; refinement of the comparisons of D′ gives the vector bound (OAI26lib, G/Center/AmplePresentation.lean, `exists_of_anchored`).

## F06 (P2) — applied

§1.3 route, step 3: "the term of the largest class dominates" → "of the **smallest** class", with a sentence fixing Mathlib's order (smaller class = infinitely larger elements; 0 alone has the top class), and "the classes of nonzero elements are finitely many, c₁ < ⋯ < c_s". Enumeration, the map to ε^i and the rank-two Check unchanged.

## F07 (P2) — applied differently

plan.json: the gap tokens are gone from 1.2–2.4, whose target: edges were already there; the vocabulary gap entries now record these as this roadmap's own sections 1.1–1.4 and 2.1–2.4. 3.2 and 7.3 now cite `PurityForFlatCohomology §5.11` and `DerivedDeRhamCohomology §0.27`. Each external gap's `detail` holds its full unit, with its *Needs:* line. A design fix cannot write `additions.json` or `additions/`.

## Evidence for F07

- This job may edit only the design README, plan.json and sources.toml. `additions.json` and `additions/<slug>.md` belong to the package stage: the package lane's `additions.package_problems` requires a record for each plan `gaps` slug. Those records will cover the two supplier units and the two own-section records.
- The precedent for accepted designs is LanglandsParametersAndPacketsDictionary. Its accepted-design commit holds only `design/`, `reports/`, `sources.toml` and `target.md`; its `additions.json` first appears in its package submission.
- The ids were computed with the worker's `additions.next_ids` and `accepted_ids` on content main `73c82ec`. PurityForFlatCohomology Layer 5 ends at §5.10, so the next id is 5.11. DerivedDeRhamCohomology Layer 0 ends at §0.26, so the next id is 0.27.
- A search of the open heads (`roadmaps grep --readme-only --fixed '### 5.11 '` and `'### 0.27 '`) finds neither id under these roadmaps. `roadmaps overlaps PurityForFlatCohomology` lists no open pull request that changes PFC.
- The README contracts now state each addition's own prerequisites in prose: DerivedDeRhamCohomology §0.23 and Mathlib for §0.27, and Mathlib for §5.11. They are not on a *Needs:* line, which would be read as this roadmap's own.
- The plan now also lists `roadmap:LocalUniformization §2.6` (6.2, 7.3) and `roadmap:SchemeAndStackFoundations §4.26` (7.3), the README's Needs of those sections. The base package's `additions.json` at `f12922e` adds them under those ids.
- `validate_plan` returns `[]`, and no `gap:` token remains in any prerequisite.

## Small corrections and format notes

- C01, applied: the §4.3 Check heading is now "A rational subdivision with zero coordinate remainders", and the plan test is renamed to match. The computation is unchanged and was recomputed: remainders 0 and 0, s = 1, radii (0, 0, 2), weights −2 and 0.
- C02, applied: the §2.2 API now reads "Scalar multiples of parameters, a·q with a ∈ ℚ and q ∈ P, …", and the plan api matches.
- N01, applied: §4.6 adds "When X is empty there is no active lattice, and the pair is (0, 0)". This matches the library's `maxIndex := ⨆ x, …` in ℕ (G/Cox/LatticeIndex.lean, lines 52–59). The plan 4.6 statement matches.

## Pattern sweep

- F02 pattern (citing base §3.1(a) for a member of a generating set, where it gives a member of the span): §6.2 route step 2 had the same shortcut. It now says the argument of §3.1(a) is applied to the members of t as generators, and that R·span(t) ≠ 0. No other "unit of A" or "unit ideal exactly" claim was found. 6.2 and 7.4 state the local criterion and are unchanged.
- F03 pattern: the other subdivision clauses already range over old indices. The §4.6 route step 5 ("the active index of positive remainder was not active before") and the §4.5 route (b) use the corrected reading. No other "every index active for F′" occurs.
- F05 pattern: every other inclusion of inactive sets was checked (4.2 API, 4.3 route step 4, 5.2, 7.1). They run new-inactive ⊆ old-inactive, as they should.
- F06 pattern: no other "largest class"; the other uses of "largest" concern indices, values and real numbers.
- F04 pattern: the 2.1 Check "not orthogonal for −ord_(t−1)" uses c = 1 and is correct.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 API, global direction | M = {1}; M = {t, 1 − t} in k[t] | {1}: 1 is a unit, boundary A. {t, 1−t}: boundary (t, 1−t) ∋ t + (1−t) = 1, so = A; t and 1−t are not units of k[t] | forward holds, converse fails | "exactly" dropped; Check added |
| 1.2 API, local | R = k[t]_(t), k[t]_(t−1), M = {t, 1−t}; M = {t} at k[t]_(t) | at (t): 1−t is a unit and R·M = R. At (t−1): t is a unit. {t} at (t): R·t = m_R ≠ R and t is not a unit | both sides agree in all four cases | new bullet |
| 1.3 finite-rank step | Γ = ℤ² lex, a = (1,0), b = (0,1); 1 + ε in ℝ* | n·b < a for every n, so mk a < mk b and a dominates; a ↦ ε, b ↦ ε². mk 1 = 0 < mk ε (Mathlib `archimedeanClassMk_epsilon_pos`), and 1 dominates in 1 + ε | "smallest class dominates" holds | wording fixed |
| 2.2 API (C02) | q = depth, a = −2, 0, ½ | (−2 depth, −2 depth) by negation then ×2; a = 0 gives (0, 0); ½ by the nonnegative-rational rule | holds | wording |
| 3.2 Check | c = 1, c = 0; U = span{1, t} | h_1(t−1) = −1 < 0 = max(0, 0). h_0(1+t) = 0 = max(0, −1). h_1-value ≤ −1 ⇔ a + b = 0 ⇔ b(t−1) | c ∈ k^× not orthogonal; c = 0 orthogonal | family restricted to k^× |
| 4.3 last clause | X = {x}, J = ∅, T = {τ}, ρ = 0, r = 1, q = 1 | s = 0 (0 − s ≥ 0); radii (0, 0); old active for F′ = {τ} ⊆ {τ}; all active for F′ = {τ, ∗} ⊄ {τ} | old-index reading admits the subdivision; the all-index reading admits none | clause corrected; Check added |
| 4.3 Check (C01) | deg (−1,−1), (1,−1), ρ (1,1), r (1,1), q 2 | ⟨deg, r⟩ = −2 and 0, so remainders 0 and 0; axes 1 − s ≥ 0, so s = 1; radii (0,0,2); chars (−1,−1,−1), (1,−1,0); weights −2 and 0; ∗ has radius 2 and is inactive, so the last clause is vacuous | consistent | heading only |
| 4.6 index pair (N01) | X = ∅; the index-2 frame | ⨆ over ∅ in ℕ is 0, count 0, so (0, 0). Index-2: (2, 1) → (1, 1) | holds; 4.6's hypothesis excludes X = ∅ | sentence added |
| 5.5 route step 3 | identity refinement of the 5.1 line frame at depth δ > 0 | old = new active {j₀, m}, inactive {j₁}. a = e_m for z_(j₁): a_(j₁) = 0 ≥ 0. d = e_(j₁) − e_m: d_(j₁) = 1 ≤ 1, so admissible. ⟨d, w₀⟩ = 0 − (−δ) = δ ≥ 0. (deg_(j₁) − deg_m)_τ = 0 − (−1) = 1 ≥ 0 | new inactive ⊆ old inactive (equality); the old clause {j₀, m} ⊆ {j₁} fails | route corrected |
| 6.2 route step 2 | R = k[t]_(t), t = {t + t², t} | R·span(t) = R·t; the argument gives t + t² or t, both in t and both generators (t + t² = t·unit) | holds | wording |
| §0.27 unit Checks | k[t]_(t); cusp at 0; 𝔽_p(s^(1/p)) over 𝔽_p(s) | {t} p-spans (k perfect); cusp: embdim 2 + trdeg κ 0 = 2 > 1 = trdeg R; d(s^(1/p)) ≠ 0 and L ⊗_K L is nonreduced, so L is not formally smooth | hold | moved into the plan's gap `detail` |
| §5.11 unit Check | p = 2, 3 | 𝔽_p-rational lines p + 1, plus 0 and E: 5 and 6 = p + 3; σ = id gives every subspace | holds | moved into the plan's gap `detail` |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ResolutionInPositiveCharacteristic §3.1 | base package head `f12922e`, line 169 | yes: (a), a generator of a principal span over a local algebra, by an argument on generators | board-only roadmap; structural UNRESOLVED |
| 1.2 | ResolutionInPositiveCharacteristic §3.3 | package head, line 227 | yes: smoothness off, resolving | F01 |
| 6.2 | ResolutionInPositiveCharacteristic §3.1 | package head, line 169 | yes | route wording only |
| 3.2 | PurityForFlatCohomology §5.11 (layer form on the Needs line) | planned; next free id on main | the unit in plan `gaps[semilinear-systems].detail` states (c) | package writes the addition |
| 7.3 | DerivedDeRhamCohomology §0.27 (layer form on the Needs line) | planned; next free id on main | the unit in plan `gaps[p-bases-of-local-rings].detail` states (a)–(c) | package writes the addition |

## Checks run

Dependency check (`gate --candidate … --only ResolutionInPositiveCharacteristicPartV`):

```text
candidate: ResolutionInPositiveCharacteristicPartV is not in the merge order yet; checked as if placed after ResolutionInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The counts are the same as in the review's run of the unedited README.

Section check (`gate --sections …`):

```text
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:146: ResolutionInPositiveCharacteristic §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:146: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1064: ResolutionInPositiveCharacteristic §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1064: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1175: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1201: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
sections: 6 finding(s) against 73c82ecef7e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All six lines say that no roadmap is named ResolutionInPositiveCharacteristic. That roadmap is the base: its design is accepted on the board and its package is in review, but it is neither on content main nor in an open roadmap pull request. The check therefore cannot resolve any section of it, including §3.1, which the review confirmed exists. These lines are structural and clear when the base lands. The unedited README gave 5 of them; the sixth is the §3.1 citation that F02 adds to 1.2's Needs line, because the new API bullet uses §3.1(a). There are no CYCLE, HELD, NO-NEEDS or UNSECTIONED lines.

`design.validate_plan`: `[]`. Summary: 7 layers, 29 targets, 43 tests, 4 gaps (4 for suppliers, two of them this roadmap's own sections).

There is no `Suggested.lean` at the design stage, so nothing was elaborated and there was no `#check` comparison.

## Notes for the maintainer

- F01 depends on which text of the base counts. The citations follow the base package, the text that will be ported. If the package's numbering changes before it lands, the five §3.3 citations change with it: Conventions, 1.2, 6.2, 7.3, 7.4, the Dependencies lines, and Scope and contracts.
- The two supplier units, PurityForFlatCohomology §5.11 and DerivedDeRhamCohomology §0.27, are written out in full in plan.json `gaps[].detail` for the package stage to copy into `additions/`. The package also adds an OAI26lib entry to each supplier's references and the two own-section records, `graded-marked-vocabulary` and `valuation-family-vocabulary`, to `additions.json`.
- No name that another roadmap cites has changed.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| §3(a), subdivision: "when ∗ is active, every active index was active before" | 4.3 | corrected: F03. New wording: "every old index active for F′ was active for F", with old indices the images of J ⊔ T |
| §3(e), the index pair | 4.6 | reworded: the empty-X convention (0, 0) is added (N01); the statement is unchanged |
| §4, route of (b)–(c): "a ≥ 0 off the new active set (within the old inactive set)" | 5.5 route | corrected: F05. New wording: the indices inactive for the new frame lie among those inactive for F₀; admissibility and the weight comparison are for F₀ |
| §5, route of (b): "a generator g ∈ t, Part I §5(b)" | 6.2 route | reworded: the argument of base §3.1(a) is applied to the members of t |
| §7 and every other section | as before | none touched |

## Beyond the filed text

- 1.2 has the local boundary criterion and the Check with marks {t, 1 − t}. These are vocabulary moved down from Part II; the filed text of this roadmap does not state them.
- 4.3 has the Check on the zero-radius subdivision.
- The plan's gap `detail` fields hold the full units of the two supplier additions, each with its *Needs:* line.

## Doubts about the filed text

None beyond the two corrections recorded above (F03, F05).

## Suspicious text

None. The review, the base package and its reviews, and the library files were read as data.
