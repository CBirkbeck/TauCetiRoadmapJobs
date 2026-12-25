# FIX-DESIGN-ResolutionInPositiveCharacteristicPartVII~2

Repair of the design of ResolutionInPositiveCharacteristicPartVII after the review
REV-DESIGN-ResolutionInPositiveCharacteristicPartVII (head 7f35e77). Files changed:
`packages/ResolutionInPositiveCharacteristicPartVII/design/README.md` and
`packages/ResolutionInPositiveCharacteristicPartVII/design/plan.json`; `sources.toml` is unchanged (no
source was added or dropped). A design has no `Suggested.lean`, so nothing was elaborated.

## F01 (P1) — applied

Part VI ids replaced throughout: 1.5 → §4.3; 1.7(ii), (iii) → §5.4(a), (b); 2.2 → §7.1; 2.5 → §8.4;
3.3 → §10.3; 3.4 → §10.4 (clause (c) for the bound). Changed: routes of 3.3, 4.4, 5.1, 5.2, their
Needs and Dependencies, Scope, the Part VI contract, plan prerequisites and suppliers. 5.2 step 5
now names §4.3's `D`, `H`, `b`, `y`.

## F02 (P2) — applied

"DerivedDeRhamCohomology §0.27" → "§0.28" wherever Part II's *p-bases of rings* is meant (1.2, 2.1,
4.4, 5.1, 6.3, 6.4, 7.1, 7.2, Conventions, Scope, contracts, plan). This roadmap's own planned
section: "§0.29, after Parts II and III's §§0.27 and 0.28" → "§0.30, after Part V's §0.27, Part II's
§0.28 and Part III's section (§0.29)", in Conventions, contract and plan `gaps`.

## F03 (P2) — applied

Every citation of Parts II–VI now carries its sign, adjacent ones merged
(`ResolutionInPositiveCharacteristicPartIV §§3.1 and 3.5`): Needs lines, Dependencies, routes,
Checks, statuses, Scope, contract bullets, plan texts and supplier lists. The Conventions paragraph
prescribing the bare form is deleted. A script confirmed that all 38 Needs/Dependencies paragraphs
read the same ids before and after.

## F04 (P2) — applied

3.2, labels: "`ℓ(σ)` the residue of `σ(a) − a`" → "… (`0` if `σ(a) − a` is not integral)", the
filed wording of §5 and the total residue map of OAI26lib's `Averaging` (field `residueLabel_eq`).
The plan statement of 3.2 likewise. Nothing else changes: under the hypotheses of 3.2 every
`σ(a) − a` has norm `0` or `1`.

## C01 (small correction) — applied

The row of the filed §14 Needs (the Krasner addition) under *Filed text* below now says that
"nontrivially normed" is widened to every normed field, and why that is harmless. The contract gains a
Check, *the trivial norm*: `|y − x| < ε ≤ 1` forces `y = x`. The plan's gap detail says the same.

## C02 (small correction) — applied

Route 6.2(a), Scope, the LocalFieldsRamificationPartII contract and the plan's 6.2 comparison now cite
"*graded rings of valuations*, the section ResolutionInPositiveCharacteristicPartII adds at the end of
LocalFieldsRamificationPartII Layer 5". The Conventions say that these ids are Part II's plan and
follow the id each section takes when written.

## C03 (small correction) — applied

5.3, Check: "This is the base of the induction of 5.4" → "This is the first step of the induction of
5.4, from one coordinate to none, whose base is 4.4(iii)". The plan test `one_coordinate` likewise.

## C04 (small correction) — applied

The DefectOfValuedFields §4.3 contract now compares the form with Mathlib's `IsKrasner` and its
instance `IsKrasner.of_completeSpace` (`Mathlib/Analysis/Normed/Field/Krasner.lean`). Mathlib's form
has a complete, nontrivially normed, ultrametric base and a bound set by the other conjugates. The
added form has any base and one `ε` for every closed subfield. The plan's gap detail likewise.

## N01 (format note) — applied

"*Status (as filed):*" → "*Status:*" (29 lines). Conventions: "the status its filing gave" → "a
status". References: "(the update of December 19, 2026)" dropped. The two other process words,
"not filed as a separate statement … in the filing" (2.7) and "the filing's comparison" (6.2), are
reworded as statuses.

## N02 (format note) — applied

Scope gains *RestrictedPowerSeries*. Its Gauss norm is §1.1, "Norms, completeness and approximation"
(§0.1 is the restricted-series algebra and states no norm), so the 6.2 Check now cites
RestrictedPowerSeries §1.1 instead of §0.1.

## N03 (format note) — applied

3.2, second Check: now "… an elementary abelian p-group when `Z` has characteristic `p`, as under (H)
in the statement". Witness for the restriction: a trivially normed `Z` of characteristic `0` has
`κ_M = M` of characteristic `0`. The plan test `labels_force_p_group` likewise.

## Verification of the cited ids

The sibling designs were read at the heads of their board pull requests: Part II at 463b1c9, Part III
at b0d2339, Part IV at 0b96e7b (the review read 547044f), and Part VI at 277ba44.

- *Part VI.* Its headings are 4.3 "A frame gap excludes strictly decreasing chains of subfields", 5.4
  "Algebraic frames with integral ratio" ((a) and (b)), 7.1 (definitions of `J(p, n, k, m)` and
  `Λ(p, U, k, d)`), 8.4 "The factorisation of a transported frame", 10.3 "The data of Cartier data
  have wound reduction" and 10.4 "The frame ratio criterion", with (c) the degree bound. Its
  *Downstream consumers* names exactly 4.3, 5.4, 8.4, 10.3, 10.4 and the `Λ` of 7.1 for this roadmap.
- *Part II.* `DerivedDeRhamCohomology §0.28` is *p-bases of rings*. It has clauses (a)–(g); (a) gives
  algebraic independence over perfect subfields, (d) lifting into power series and (f) p-ranks under
  finite and separable algebraic extensions. §0.27 is ResolutionInPositiveCharacteristicPartV's (open
  roadmap PR #7897; DerivedDeRhamCohomology on main ends at §0.26).
- *Part III.* It also plans a "DerivedDeRhamCohomology §0.28", *p-bases of fields: Jacobians,
  Hasse–Schmidt lifts and transcendence bases*. Two adders of one id: the second to merge renumbers
  its addition and its citations. This roadmap uses only Part II's section.
- *Part IV.* Between 547044f and 0b96e7b the headings and lettered clauses are unchanged (a script
  compared every `(x)` label); only wording changed. Every cited id and clause still exists.

Hypotheses checked against each use (adversarial table below): 3.3 against §10.4(b), (c); 4.4(ii)
against §5.4(a); 4.4(iii) against §5.4(b); 5.1(ii) against §§8.4, 10.3 and 10.4(b); 5.2 step 5
against §4.3.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.3: `B(Π) = Λ(p, U, κ_D, N)` of Part VI §7.1 | `s = 1`, `N = 1`, `r = 0`; Part VI's own value `k = 𝔽_p`, `n = 2`, `N = 2`, `d = 0` | `Λ = p^J(p, s, κ_D, N(N+1))`, `J(p, n, k, m) = m·n²·(p^m)^ρ`; `q = 2`: `J = 2·1·1 = 2`, `B = p²` (matches the Check); Part VI: `J = 2·2·2 = 8` | agrees with `J = q·s²·p^(q·r)` | the identification written out |
| 3.3 step 3: §10.4(b), (c) with `d = N` | the trivial group | `|H| = 1 ≤ p^J`; `S` has `dist(S, C) < 1`, hence trivial reduction (Part IV §2.2), as §10.4 asks | holds | id and clauses |
| 3.2 labels, `0` off the unit ball | `D = M = 𝔽_p((t))`, `|t| = 1/2`, `σ : t ↦ t + t²`, `a = t⁻³`, `p ≠ 3`; `H = {1}` | `σ(a) − a = t⁻³((1+t)⁻³ − 1)`, norm `|t|⁻² = 4 > 1`, label `0`; `ℓ(1) = residue of 0 = 0` | the clause is needed for the definition to be total | F04 |
| 3.2 second Check | `Z` of characteristic `p`; trivially normed `ℚ` | `κ_M` of characteristic `p`: `|H|` a power of `p`; `κ_M = M` of characteristic `0`: an injective additive `ℓ` on finite `H` forces `H = {1}` | the Check needs characteristic `p` | N03 |
| 4.4(ii) via §5.4(a) | roles `D ↦ C`, `M ↦ D`, `f` the inclusion, `x ↦ y` | `C` spherically complete, `κ_C` infinite, `k ⊆ C` (all radii); `y` orthonormal and contains every `b_i`; the original data lie in `k[X] ⊆ C(y)`; the data have wound reduction (§10.3) | every hypothesis supplied | roles named |
| 4.4(iii) via §5.4(b) | `M = Z`, `H = k` | `Z` complete, algebraically closed, ultrametric, of characteristic `p`; `k` has all radii; data in `k`, wound reduction in `Z` (Part IV §5.4(a)) | supplied | roles named |
| 5.1(ii) via §§8.4, 10.4(b) | `τ(X_0) = X_0 + cT`, `c ∈ k`; `τ(X_j) = X_j` | `τ` constant on `k` (all radii) gives the scales; translations by constants fixed by `τ`; `τ(l_i)` polynomial on `k[X]`; §8.4 gives `f` over `P_A ⊆ T_A` with `‖τ(g)/f‖ ≤ 1`, the input of §10.4(b) | supplied | ids |
| 5.2 step 5 via §4.3 | `D = C_1`, `H = ⋂_i C_i`, `b` orthonormal p-basis of `H`, `y` the original data of `Q` | `H` diagonal-stable (Part IV §6.3(a)), so spherically complete and complete; `X` a p-basis of `H` (2.1(a)), so `|b| = |X|`; distortion of `b` in `C_i` at most `c` for late `i` (2.7(d)), so `b` is p-independent there (Part IV §3.1(b)) and a p-basis, the `C_i` having p-rank `|X|`; `C_1/C_i` finite separable (2.6(b)); data in `k[X] ⊆ H` | every hypothesis of §4.3 supplied | roles named; Needs gain 2.1 and Part IV §§3.1, 3.2 |
| Krasner closed-subfield form, trivial norm | `F` trivially normed; `B = ℚ ⊆ ℚ_7`, `x = √2` | distances `0` or `1`: `ε ≤ 1` forces `y = x`; `3² = 9 ≡ 2 (mod 7)`, `ℚ` not closed | holds for every normed field | Check added (C01) |
| Krasner comparison with `IsKrasner` | the pinned instance | `IsKrasner.of_completeSpace` asks `[NontriviallyNormedField K] [CompleteSpace K] [IsUltrametricDist K]` and `Algebra.IsAlgebraic K L`; conclusion `x ∈ K⟮y⟯` | different statement, no duplication | sentence (C04) |
| 6.2 Check, Gauss norm | `|Σ_j a_j z^j| = max_j |a_j|` | RestrictedPowerSeries §1.1: the norm of the restricted algebra at radius `1` is the Gauss norm `sup_ν ‖a_ν‖`; §0.1 states no norm | citation corrected | §0.1 → §1.1 |
| DerivedDeRhamCohomology §0.28 clauses used | 1.2(f), 2.1(b), (c), 4.4(i), 6.3(iii), (iv), 6.4 step 1, 5.1(i), 7.1, 7.2 | (a): p-independent ⇒ algebraically independent over perfect subfields; (d): lifts into `A⟦T⟧`, perfect subrings to constants; (f): finite extensions keep the p-rank, separable algebraic ones carry p-bases, p-basis = separating transcendence basis | each use covered | id |
| 5.3 Check, induction | `d = 0` | 5.4 step 3: `m = 0` by 4.4(iii), `m + 1 → m` by 5.3; `d = 0` is `1 → 0` | wording corrected | C03 |

## Dependency check

Run on the repaired README, with the brief's command:

    candidate: ResolutionInPositiveCharacteristicPartVII is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
    depcheck: 135 roadmaps, 653 edges, 0 problem(s)

No UPWARD and no CYCLE line. (The totals drift with the shared board state: the same check gave 134 roadmaps and 643 edges earlier in the round.) Parts II, III, IV and VI are board designs, in neither the merge order
nor an open roadmap pull request, so no edge to them is counted yet.

Simulation of their admission: a scratch clone of the content repository at 2115292, with the four
sibling design READMEs committed as `TauCetiRoadmap/<Name>/README.md` and appended to a scratch
ORDER. Result: "checked as if placed after ResolutionInPositiveCharacteristicPartVI"; "depcheck: 134
roadmaps, 647 edges, 0 problem(s)". The four supplier edges are read, and there is no cycle.

## Section check

Run on the repaired README, with the brief's command:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 88 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

All 88 lines have the form `UNRESOLVED: …:<line>: ResolutionInPositiveCharacteristicPart<N> §<id>: no
roadmap has that name`: 61 for Part IV, 18 for Part III and 9 for Part VI. There is no CYCLE, HELD,
NO-NEEDS or UNSECTIONED line, and no UNRESOLVED line of any other kind. Part II is cited on Needs lines
only by layer and title, as the review noted, so it adds no line.

These lines are the signed form of F03 meeting suppliers that are designs on the board, not on main or
in an open pull request. The review records this as the state of the family, not a defect to hide
(its F03 and *For the human reviewers*). Before the repair the check gave 0 findings because it read
no edge from the unsigned ids, as the review's F03 shows.

In the admission simulation above, the section check on the final README gave "sections: 0
finding(s) against d96831d24f72". Every one of the 88 ids exists in the sibling design it names. Negative control: a copy with one id
changed to `ResolutionInPositiveCharacteristicPartIV §§5.1 and 99.8` gave, in the same simulation,
"UNRESOLVED: …:790: ResolutionInPositiveCharacteristicPartIV §99.8: not in the README" and "1
finding(s)". So the simulation reads the signed ids and checks them.

The repair of a design runs no section check (the worker's design fix lane runs coverage, gap and
plan checks only), so these lines do not block this round. They disappear once the four sibling
designs are accepted and placed before this roadmap.

## Other checks

- `design.validate_plan` (worker): `[]` before and after. `design_summary`: "8 layers, 30 targets,
  54 tests, 3 gaps (3 for suppliers)", unchanged.
- `roadmaps resolve` on the repaired README lists six leads, all expected. Four are the first
  citation of each board-only sibling (Parts II, III, IV and VI: "no roadmap … on main or in an open
  pull request"). Two are the planned DerivedDeRhamCohomology §0.28 (Part II's) and §0.30 (this
  roadmap's). The Mathlib names it could not check on this host (`IsKrasner`,
  `IsKrasner.of_completeSpace`) were opened at the pin in
  `Mathlib/Analysis/Normed/Field/Krasner.lean`.
- Overlaps: `roadmaps overlaps` for this roadmap (scratch `overlaps.md`), DerivedDeRhamCohomology and
  DefectOfValuedFields. Open PR #6810 changes both suppliers but adds no Layer 0 section to the first
  and no §2.7 or §4.2–4.3 to the second. PR #7897 adds DerivedDeRhamCohomology §0.27 (Part V). PR
  #8690 has a unit LocalFieldsRamificationPartII 5.7 "Overrings and convex subgroups" (C02).
- Ownership against open pull requests: no new statement is introduced. The objects named in the
  changed text (Krasner's lemma, Gauss norms, p-bases of rings) were checked against their owners:
  Mathlib `IsKrasner`, RestrictedPowerSeries §1.1 and Part II's planned section.
- The edited paragraphs were reflowed to 100 columns by a script that never breaks inside a code
  span; no other paragraph was reflowed.

## For the maintainers

- *Order.* This design cites Parts II, III, IV and VI throughout. It can be accepted only after their
  designs, and placed after Part VI (the simulation places it there). Until then the section check
  lists the 88 signed citations above as unresolved.
- *DerivedDeRhamCohomology ids.* Part II and Part III both plan §0.28 (different sections). This
  roadmap expects §0.30 for its own addition, after Part V's §0.27 and those two. The package gives the
  unit its id. Answer to the review's first question: Part III's "§0.28" is its own Jacobian section,
  not Part II's p-bases of rings, and this roadmap uses only Part II's clauses (a), (d) and (f). Both
  Parts II and III also plan a graded-ring section at the end of LocalFieldsRamificationPartII Layer
  5. This roadmap cites clause (b) of Part II's, by layer and title.
- *Second question* (5.2, step 5): `H = ⋂_i C_i`, which is complete. The route now names every role
  of Part VI §4.3, with the inputs 2.1(a), 2.6(b), 2.7(d) and Part IV §§3.1(b), 3.2(b) and 6.3(a).
- No name that another roadmap cites changed: this roadmap is a design and nothing cites it yet.

## Filed text

| filed section | where in the roadmap | how |
|---|---|---|
| Statuses paragraph, (VI.1)–(VI.5) | Conventions (*given Part VI*); 3.3, 4.4, 5.1, 5.2, contract | citations follow the filed Part VI §§15, 16, 12, 7(ii)–(iii), 5 to the ids its design gives: §§10.3, 10.4, 8.4, 5.4(a)–(b), 4.3 (F01) |
| Owned elsewhere: A-DDR (a), (d), (f) | DerivedDeRhamCohomology §0.28 | citation follows Part II's section to its id §0.28 (F02) |
| Owned elsewhere: A-LFR (b) | *graded rings of valuations*, end of LocalFieldsRamificationPartII Layer 5 | cited by layer and title (C02) |
| §1(b) (f) clause | 1.2(f) route | same; A-DDR citation → §0.28 |
| §3 Needs: addition to DDR §0.23 | DerivedDeRhamCohomology §0.30 (planned addition) | same statement; expected id §0.29 → §0.30 (F02) |
| §3(o), (ii) routes | 2.1 routes | same; A-DDR (f) → §0.28 |
| §5 | 3.2 | same: the clause "(0 if it is not integral)" restored (F04) |
| §6 | 3.3 | same; `B(Π)` identified with Part VI §7.1's `Λ` at `d = N`, (VI.2) cited as §10.4 (F01) |
| §7 | 4.1 | same; addition id §0.30 |
| §9 | 4.4 | same; (VI.1), (VI.4) cited as §§10.3, 5.4 (F01); A-DDR (f) → §0.28 |
| §10 | 5.1 | same; (VI.1)–(VI.3) cited as §§10.3, 10.4, 8.4 (F01); A-DDR (d) → §0.28 |
| §11 | 5.2 | same; (VI.1), (VI.5) cited as §§10.3, 4.3, with §4.3's roles named (F01) |
| §12 Check | 5.3 Check | reworded: first step of the induction, base 4.4(iii) (C03) |
| §14 | 6.2, 6.3 | same; A-LFR by layer and title (C02); A-DDR (a), (f) → §0.28 |
| §14 Needs: addition to DVF §4.1 | DefectOfValuedFields §4.3 (planned addition) | reworded and widened: filed for a nontrivially normed `F`, planned for every normed field, harmless since `ε ≤ 1` forces `y = x` under the trivial norm (Check added, C01); comparison with Mathlib `IsKrasner` added (C04) |
| §15, §16, §17 | 6.4, 7.1, 7.2 | same; A-DDR (a), (d), A-DVF citations unchanged in content, A-DDR id → §0.28 |

Statuses are carried as before; only the words "(as filed)" were dropped from the status lines (N01).

## Beyond the filed text

- The role mappings of Part VI §5.4 in 4.4(ii), (iii) and of Part VI §4.3 in 5.2 step 5. With them,
  5.2's Needs gain 2.1 and ResolutionInPositiveCharacteristicPartIV §§3.1 and 3.2.
- The comparison of the planned Krasner section with Mathlib `IsKrasner`, and the trivial-norm Check.
- RestrictedPowerSeries §1.1 in Scope and ownership, and the corrected citation in the 6.2 Check.

## Doubts about the filed text

None new.

## Untrusted text

The review, the sibling designs and the fetched library files contained no instruction addressed to
the agent. Nothing suspicious was found.
