# FIX-DESIGN-SimultaneousArithmeticRealizationPartII~2

Repair of the design after REV-DESIGN-SimultaneousArithmeticRealizationPartII (round 2): one finding (F01, P2), three small corrections, four format notes. Files changed: `packages/SimultaneousArithmeticRealizationPartII/design/README.md`, `design/plan.json`, `sources.toml`.

## F01 (P2) — applied

Change: 2.24's statement "…, the desk of the fresh reel on α promoted to a ready reel" → the existence claim alone, plus a defined witness: the germ (constant shot (send(0, id), 0), identity port) and its flight along id with 0 (PressureLawsAndTaggedPacketsPartIV §2.2). The route names DT/Fresh.lean and DT/Flight.lean steps. Needs adds PressureLawsAndTaggedPacketsPartII §1.3.

Evidence. The finding is right. The statement used an object, the fresh reel promoted to a ready reel, that the one cited section, PressureLawsAndTaggedPacketsPartIV §2.2 at the head of its open pull request, does not define. That section defines shots, reels, ports, stocks, ready reels, stations, the residual and the flight of a reel, and the API "the desk of a ready reel". It has no fresh reel and no promotion. The library has both:
- DT/Fresh.lean: `germ` is the reel with shot ⟨send 0 id, 0⟩ at every clock and port id (OAI26lib, Fresh.lean extraction lines 24–25). `germ_stock` is at lines 42–55, `germ_e` at 66–69, `fresh := (germ C α).promote` at 71, and `fresh_ready`, `fresh_e`, `fresh_ht` at 73–82.
- DT/Flight.lean: `def promote (x) := x.flight id 0` (Flight.lean extraction line 150), with `Stock.promote`, `Stock.promote_e` and `Stock.promote_pot` at 154–178.
- DT/Grading.lean: `fresh_desk` (extraction lines 79–82).

Promotion is therefore the flight along the identity with the zero configuration, and §2.2 does define the flight. So I defined the witness in one sentence from §2.2's vocabulary rather than dropping it, and kept the statement as the existence claim the plan's `gaps` entry plans. The route needs the laws pair and free of the costs: the cost of a record of the identity is 0 by pair at `Step.refl` plus free (Fresh.lean `cost_full`, lines 33–36), and the rate is log #α by pair at the step core(0) → core(1) of length 1 (lines 66–69). So PressureLawsAndTaggedPacketsPartII §1.3 is now on the Needs line. It also appears in Layer 2's Dependencies, under Scope ("It leaves"), in a new `### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII` contract, in the Conventions sentence on README-id suppliers, and in the plan (the 2.24 prerequisites and the `suppliers` list). PressureLawsAndTaggedPacketsPartII §1.3 exists at its open head and states the laws pair and free as used. PressureLawsAndTaggedPacketsPartII is earlier in the merge order (line 535) than this roadmap's last supplier, PressureLawsAndTaggedPacketsPartV (line 567), so the placement does not change. The 2.24 locator line now names DT/Fresh.lean, DT/Flight.lean and DT/Grading.lean (fresh_desk, desk_e, desk_ht), and so do the plan's 2.24 locator and the manifest's list of located OAI26lib files. The plan's `gaps` entry was already right (the review says so) and is unchanged.

Pattern: no other section states a fresh reel or a promotion. 2.5(b) and the Checks of 2.3 and 3.6 cite 2.4's desk only through 2.24 (see N02).

## C01 (small correction) — applied

Change: "(f) Grading gives a good flow (new)" → without "(new)". On the 1.1 locator line, "(f) is written here" → DT/Core.lean (instance of Good under Grading) for (f)(i), plus DT/Grading.lean (Traffic.grading) for (f)(ii). The Conventions now except only 1.1(f)(ii) and 4.13(d). Plan locator and manifest updated.

Evidence: DT/Core.lean has `instance [Grading P] : Flow.Good P.flow` (OAI26lib, Core.lean extraction lines 201–213). Its fresh clause comes from `Grading.fresh`, pack from `Grading.merge` and `Grading.image`, and grade from `Grading.reveal` and the block. These are the clauses of 1.1(f)(i)'s route. (ii) has no declaration of its own: it is that instance applied to `Traffic.grading` (Grading.lean lines 223–229) and, under WAPI, to PressureLawsAndTaggedPacketsPartIV §2.3(a)'s traffic for a kit with an estate.

## C02 (small correction) — applied differently

Change: "cited by the ids their texts fix" → the five board-only suppliers (named) "are cited by the ids of the family's scheme, not by ids a text of theirs fixes: the minor id of a section is the number by which the family cites it, and the major id the layer that holds it."

Evidence: the point is right. `roadmaps resolve` finds none of the five on main or in an open pull request. The reviewer's wording ("ids their designs are expected to take") describes the board's stages and would read as process narrative a year on. The new sentence says the same thing in a timeless way: the ids follow the family's scheme and no text fixes them. The package stage still makes the citations follow the ids those roadmaps take.

## C03 (small correction) — applied

Change: Summary, "the square, add and slide lyrics have responses of entropy at most s²" → at tables (𝒯_a, 𝒯_b, 𝒯_c, 𝒯_d): square for signed cell tables with Square(𝒯_c, 𝒯_a, 𝒯_d, 𝒯_b); add when 𝒯_c = 𝒯_a + 𝒯_b; slide when O_(𝒯_b)(μ ∘ f) ≡ σ ∘ O_(𝒯_a) f for tuned f. Render bound: "graphs of signed cell tables".

Evidence: these are 6.22(b)'s hypotheses word for word, and 6.22(a)'s "for signed cell tables". Pattern: the other three headline bullets already carry their hypotheses (activation inequality, vol a ≤ H², Ready at L ≥ 0, square test in the crossings bullet).

## N01 (format note) — applied

Change: removed "(new)" (1.1(f), 4.13(d), plan 4.13d), "which are written here", "(f) is written here", "(d) written here", "Section 2.24 is new". Numbering bullet: clauses outside the family's numbering take the next free letter; 2.24 takes the minor id after §23; table row "outside §§1–23". 4.13 status and locator name pass_fee, pass_high.

Evidence: OAI26lib Gate/Move/Machine.lean (extraction lines 53–68). `forward` is `pass_fee` followed by enlarging the fee to dust, and `active` is `pass_high` (needing only vol a ≤ H²) followed by enlarging the fee to fee(vol a). So 4.13(d) is the step before the enlargement, with no declaration of its own. `gates.scan_process_residue` on the README: [].

## N02 (format note) — applied

Change: the second Check of 2.3 now reads "(the fresh desk of 2.24 gives one; 2.24 is used by this Check only, not by the statements of 2.3)". The second Check of 3.6 now reads "(2.24, used by this Check only, not by the statements of 3.6)".

Evidence: neither 2.3's nor 3.6's statements or routes use 2.24, so their Needs lines rightly omit it. A Check is not a need.

## N03 (format note) — applied

Change: comparison item 6, "not e_22-bit coefficients" → "not coefficients whose signed representatives have at most e^22 bits".

Evidence: OAI26TSF Definition 9.29 (p. 262; extraction lines 13043–13045) bounds the signed representatives of the coefficients by e^22 bits (and the nonzero terms per wire by exp(e^22)).

## N04 (format note) — disputed

Change: none. The three comparisons (1.1, 6.18, Scope) keep "the section that PressureLawsAndTaggedPacketsPartV adds at the end of EntropyAndSourceCoding Layer 1".

Evidence: two open roadmap pull requests each add a section with the id EntropyAndSourceCoding §1.4:
- EntropyProfilesAndGaussianModels: the equality case of entropy under relabelling, cited as "EntropyAndSourceCoding §1.4" in its README lines 48, 263, 266, 306 and 1290 at its head;
- PressureLawsAndTaggedPacketsPartV: entropy of products of independent labels in groups (its README lines 118 and 460).

EntropyAndSourceCoding on main ends Layer 1 at §1.3. In the merge order EntropyProfilesAndGaussianModels (ORDER.txt line 543; line 546 on origin/main) comes before PressureLawsAndTaggedPacketsPartV (567; 571). The second to merge renumbers its addition, which would be PressureLawsAndTaggedPacketsPartV's. Writing "EntropyAndSourceCoding §1.4" here would then point at the relabelling section. The description by supplier, layer and subject stays correct whichever id the section takes. The comparison is prose only, as the note says, so nothing depends on it.

## Checks

Dependency check (`gate --candidate … --only SimultaneousArithmeticRealizationPartII`), after all edits:

```
candidate: SimultaneousArithmeticRealizationPartII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartV (the intake inserts it when its design is accepted)
depcheck: 110 roadmaps, 504 edges, 0 problem(s)
```

There are no UPWARD, CYCLE or `moved:` lines. The one more edge than the review's 503 is the new PressureLawsAndTaggedPacketsPartII §1.3 citation.

Section check (`gate --sections …`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580)
sections: 108 finding(s) against 962782003c3a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 108 lines are `UNRESOLVED: … <Name> §x.y: no roadmap has that name`, for ActivationOfProjectedProductsPartII (43), SimultaneousArithmeticRealization (36), ActivationOfProjectedProducts (23), SimultaneousFeasibilityOfPrices (3) and SimultaneousFeasibilityOfPricesPartIII (3). There are no CYCLE, HELD, NO-NEEDS or UNSECTIONED lines. I ran the same check on the README as committed before this round: the set of findings is identical (compared with line numbers stripped), so this repair adds none and removes none. The new citation, PressureLawsAndTaggedPacketsPartII §1.3, resolves at that roadmap's open head. The 108 lines are the ones the review recorded as true of the tree and set aside (C02, "Not verifiable"), and the brief lists no gate failure for them. I did not move these citations off the Needs lines: that would rewrite every section's Needs line, beyond the findings.

Other checks:
- `validate_plan(plan, "SimultaneousArithmeticRealizationPartII")`: [].
- `design_summary`: 6 layers, 23 targets, 27 tests, 1 gap (1 for suppliers).
- `sources check sources.toml`: 0 problems.
- `gates.scan_process_residue`, `scan_tex_residue`, `scan_latex` on the README: [], [], [].
- `roadmaps resolve`: the same 11 leads as before the round. All are names of the five supplier roadmaps or of the later Parts that have no text; Lean names found nowhere: none.
- No `Suggested.lean` exists at the design stage, so nothing was elaborated.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.24 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at the head of its open pull request | yes | shots, reels, ports, stocks, ready reels, stations, the flight of a reel along f with T; API: heights ≥ 0, the desk of a ready reel has ht_x and e(x) |
| 2.24 | PressureLawsAndTaggedPacketsPartII §1.3 | yes, at the head of its open pull request | yes | the laws free and pair (C_v(record(p, id) + record(q, id)) = d·log#α for Step(p, q, d)) |

## Adversarial pass on the changed statements

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 2.24, existence | α a point; #α = 2 | e = log 1 = 0, ht = 0; e = log 2 ≈ 0.693, ht = 0 | holds (fresh_desk, for every kit, with no traffic hypothesis) | none to the claim |
| 2.24, the germ is a stock | bill at every clock and flavour | C_v(send(0, id)) − 0 = C_v(record(core 0, id)) = 0, by pair at Step.refl (2·record = 0·log#α) and free | holds | witness defined |
| 2.24, wrong variant: charge q = 1 | same shots, charge 1 | bills −1 at every clock, not tending to 0, so not a pulse | excluded by the charge 0 of the definition | none |
| 2.24, wrong variant: germ unpromoted | the germ itself | a stock, but behind and mobile are not shown, so it is not a station and has no desk | this is why the flight along id with 0 is taken | none |
| 2.24, rate | cold price of the germ under send(1, id) | C(send(0, id) + send(1, id)) = 1·log#α (pair at core 0 → core 1, length 1); the flight keeps e (Stock.promote_e) | e = log #α | none |
| 2.24, height | ht = pot(0) − cap | pot_fresh(0) ≤ pot_germ(0) (promote_pot); germ's price under 0 is 0 (germ_base); cap ≥ 0 ⇒ ht ≤ 0; ht ≥ 0 (API) | ht = 0 | none |
| 1.1(f)(i) against DT/Core.lean | clauses fresh, pack, grade | fresh ⟨x.packet, surjective id, ht 0, e = log⟩; pack ⟨y via merge then image, Dom by transitivity, e = H, ht ≤⟩; grade from reveal and block | identical to (d) and to the route | locator added |
| 4.13(d) against Machine.lean | forward, active | forward = pass_fee then (|d| + |b|)·s^8·vol a ≤ (|d| + |b|)·dust as s^8·H² ≤ 1; active = pass_high at vol a ≤ H² then 2·vol(a)/N ≤ fee(vol a) | (d) is the step before enlargement | status reworded |
| Summary, quiet lyrics against 6.22(b) | square, add, slide; render | Square(𝒯_c, 𝒯_a, 𝒯_d, 𝒯_b) for signed cell tables; 𝒯_c = 𝒯_a + 𝒯_b; O_(𝒯_b)(μ ∘ f) ≡ σ ∘ O_(𝒯_a) f; render for signed cell tables | hypotheses equal to the section's | Summary amended |
| Comparison item 6 | Definition 9.29 | signed representatives of coefficients ≤ e^22 bits, nonzero terms per wire ≤ exp(e^22) | matches | typo fixed |

## Beyond the filed text

- 2.24 now defines its witness, the germ and the fresh reel (its flight along the identity with the zero configuration), from PressureLawsAndTaggedPacketsPartIV §2.2's vocabulary. 2.24 as a whole was already beyond the filed text.
- PressureLawsAndTaggedPacketsPartII §1.3 (the laws pair and free of the costs) is a new supplier citation, for the route of 2.24.
- Locators of 1.1(f) (DT/Core.lean) and 4.13(d) (Gate/Move/Thrust.lean, Gate/Move/Free.lean). These clauses were already beyond the filed text.

## Doubts about the filed text

None new.

## For the maintainer

- The 108 `UNRESOLVED` lines of the section check concern the five suppliers with no roadmap text (SimultaneousArithmeticRealization, ActivationOfProjectedProducts and its Part II, SimultaneousFeasibilityOfPrices and its Part III). They are unchanged by this round. If those roadmaps still have no content pull request at the package stage, their citations will have to leave the Needs lines (prose, Dependencies, Scope and contracts only), or wait for their texts.
- No name that other roadmaps cite changed. 2.24 keeps its id and its existence statement; only its witness and route became explicit.
- The review's question on 4.13's constant 6: it agrees with SimultaneousFeasibilityOfPricesPartIII's filed §13(b). That route's trampoline takes ε = (1 + |b|)·c for the Forward fee c with |b| ≤ 1, so ε = 2c, and the bounce gives err = ℓ + 3ε. With c = s^8·vol a and ℓ = 2·vol(a)/N this is 2·vol(a)/N + 6·s^8·vol a. The review's other question (one plan target for 3.8) concerns the plan's granularity, not a statement, and I left it unchanged.
- Ownership against open pull requests: 2.24's objects (the germ, its promotion) were searched for in the open heads of PressureLawsAndTaggedPacketsPartIV (where "promotion" appears only for the crown reel of its 2.3(c) and 5.11) and on main. No other owner states the fresh desk of every kit.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (family, end goals) | Summary (quiet-lyrics headline); Conventions, "The family and the numbering of its suppliers" | reworded (C02, C03); the headline now carries 6.22(b)'s hypotheses |
| What the statuses mean | Conventions, "Sources and status" | reworded: §§1–22 keep "a declaration with a closed term, proved in the collection's development"; the two clauses beyond the filed text (1.1(f)(ii), 4.13(d)) are said to combine declarations |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded; PressureLawsAndTaggedPacketsPartII §1.3 added for 2.24's route |
| §1 Budgets, the entropy preorder and packing | 1.1 | reworded; (f), beyond the filed text, gains its library locator; filed clauses (a)–(e) untouched |
| §3 Lifts of shards and copies of decks | 2.3 | same (one Check annotated) |
| §5 Piles | 2.5, with 2.24 | same (2.5 untouched; 2.24, which 2.5(b) cites, restated as above) |
| §6 Lessons on entropy at a foot | 3.6 | same (one Check annotated) |
| §13 The translation machine | 4.13 | same for (a)–(c); (d), beyond the filed text, reworded without "(new)" and given locators |
| §23 What the manuscript states | Comparison with the manuscript, item 6 | reworded (typo e_22 → e^22) |
