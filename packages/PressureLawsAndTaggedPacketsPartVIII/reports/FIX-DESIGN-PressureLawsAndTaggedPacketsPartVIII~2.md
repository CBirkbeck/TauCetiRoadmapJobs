# FIX-DESIGN-PressureLawsAndTaggedPacketsPartVIII~2

The repair answers the review REV-DESIGN-PressureLawsAndTaggedPacketsPartVIII of the design at fe6e8b8. The review has one finding (F01, P2), four small corrections (C01–C04) and two format notes (N01, N02). All of them are applied. Files changed: `packages/PressureLawsAndTaggedPacketsPartVIII/design/README.md` and `packages/PressureLawsAndTaggedPacketsPartVIII/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

I verified the finding.
- **First headline.** 2.5(a) asks abs(Δ(L.s, R.s)) ≥ γ² = e^(−512ρ), and in the third case of 2.5(b) Δ is negative. For s = (2, 1, 0) and γ = 1, j = 2 gives Δ(shift_2 s, t) ≤ −2.
- **Second headline.** It fails without Σ = 1. Take s = (1, 0, 0), t = (0, 1, 0), u = (0, 0, 0) and v = (0, 0, 1). Then Δ = 1, u·s = v·s = 0 and u·t = v·t = 0, but the third coordinates differ by 1.

Changes:
- Summary, decomposition headline: "whose determinant is at least e^(−512ρ)" → "… at least e^(−512ρ) in absolute value". I also added "at every watch of the scope" to the reading clause, as in 2.5(d).
- Summary, closeness headline: "For two stencils … determinant at least e^(−512ρ), two weight triples" → "For a real ρ ≥ 32 and two stencils on two axes, with labels of absolute value at most 3e^(10⁷ρ) whose determinant is at least e^(−512ρ) in absolute value, two interior triples (entries in [0, 0.95], sum 1)".

The reviewer's wording is extended with two hypotheses:
- ρ ≥ 32, because the headline otherwise leaves ρ free.
- The label bound abs(s_j) ≤ 3Θ, taken from the stencils of 2.4(a). The route of 3.6(b) uses it through abs(s_m − s_2) ≤ 6Θ.

The pattern search for "determinant" found one more occurrence, in the 2.5 Locators: "the determinant bound γ²" → "the bound abs(Δ) ≥ γ²". The other occurrences (2.5(a), 2.5(b), the 2.5 and 3.6 routes, the 2.5 Checks) already state the absolute value or compute an exact value.

## Small corrections and format notes (all applied, none disputed)

- **C01.** Conventions, "The parts of the family cited here": Parts V and VI are now called parts of the family planned in the same numbering. The ids cited are the ones planned for their sections: Part V 2.3 and 2.4, Part VI 1.3, 1.4, 1.5, 1.6, 2.7, 3.9 and 3.13, with their minor ids.
  - "Words with other meanings": Part IX's Sound, Part VII's Near, and Part X's layouts and Funded are now each "planned in" their part.
  - Scope, Boundaries: the tie and the power lemma, and the corrections and tokens, are now "outside this roadmap and planned in" PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartIX respectively.
  - Every planned id was checked. Part V's ids against its triage's id table: Layer 2 = §§3–5 → 2.3–2.5. Part VI's against its board design (branch `DESIGN-PressureLawsAndTaggedPacketsPartVI`, commit 3fd8c8d). That design has headings 1.3, 1.4, 1.5, 1.6, 2.7, 3.9 and 3.13 with the clauses this roadmap uses: 1.3(b), (d), (e); 1.4(a)–(d); 1.5(a)–(c); 1.6(a); 2.7(b)–(d); 3.13(a).
- **C02.** *Needs:* lines and Dependencies paragraphs:
  - 2.3: PressureLawsAndTaggedPacketsPartV §2.4 → §§2.3 and 2.4, on its *Needs:* line and in the Layer 2 Dependencies.
  - 3.7: added 2.3, on its *Needs:* line and in the Layer 3 Dependencies.
  - 3.8: added 2.3, on its *Needs:* line and in the Layer 3 Dependencies.
  - plan.json: `target:2.3a` added to the prerequisites of 3.7a and 3.8a. 2.3b already listed Part V §2.3.
- **C03.** "This roadmap owns" (1.1) now lists regular maps: maps carrying admissible sums. Every map linear for a stage in the sense of PressureLawsAndTaggedPacketsPartVI §1.5 is one.
  - Part VI's board design defines maps linear for R as additive, K-homogeneous and keeping admissible sums. It has no notion called regular, so 1.1(a) is the owner, and PressureLawsAndTaggedPacketsPartIX can cite 1.1(a).
  - Ownership check: nothing on main or in an open roadmap pull request owns maps that carry a stage's admissible sums. `roadmaps grep -i 'admissible sum'` finds only "admissible summand" in GeometryOfNumbersAndQuadraticArithmetic and an unrelated line of ComputationalNumberTheory.
- **C04.** The Check "The cut on the product term" now reads "…= 1, which, when 1 ≠ 0 in A, has rate 0 and not r_p (a nonzero element has at most one rate)…". This is correct: in A = 0, 1 = 0 has every rate. If 1 ≠ 0, then 1 has rate 0 (Part VI §1.3(a)), and r_p > 0 cannot also be a rate of 1 (§1.3(b)).
- **N01.** Process words removed:
  - Conventions, Numbering: it now says that the sections carry minor ids 1 to 8 and are also cited by them alone (§1–§8). The table headers are now "Minor id | Section | Subject".
  - The sentence on added clauses now reads: 1.1(g) and 3.8(d) are general forms stated beside 1.1(e) and 3.8(c), each of which is a case of its general form; 2.5(b) is stated for every γ > 0 together with its case at the gap.
  - "(The filed text writes e_p …)" → "(Here e is reserved for watches, so the slice at p is written s_p and not e_p.)"
  - 2.5(b): "this is the filed lemma, which (d) uses" → "In particular this holds at the gap γ = e^(−256ρ) of a resolution, the case (d) uses."
  - plan.json: the same change in the 2.5b statement. Both supplier notes "(its filed §§…; triaged, not yet designed)" → "(ids planned for its sections with minor ids …)". The note on Part VI was no longer true, since its design now exists on the board.
- **N02.** In 3.8 pages are now π: f_π, value_π, x^tile_π, Z_π, Replaces_π, Σ_π, in (a), in the route of (b) and in the route of (d). k stays the count of a track in T(k, r_p) and in Funded. The Letters convention gains "pages are π (3.8(a))".

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, decomposition headline (abs) | s = (2, 1, 0), γ = 1 (case j = 2); s = (1, 2, 0), γ = 1 (j = 1) | Δ(shift_2 s, t) = −((t_0 − t_2) + (t_1 − t_2)) ≤ −2, abs ≥ 1 = γ²; Δ(shift_1 s, t) ≥ 2 | holds with abs; the signed form fails in case j = 2 | F01 |
| Summary, closeness headline | the review's u = (0,0,0), v = (0,0,1) with s = (1,0,0), t = (0,1,0); u = (0.5,0.3,0.2), v = (0.4,0.4,0.2) | first pair: Σu = 0, so it is excluded by "sum 1"; second pair (the sample of the 3.6 Checks): u·s − v·s = 0.1 > 8ε, so no two labels are within 4ε of both means, and the headline does not apply, which agrees with abs(ζ_0) = 0.1 > e^(−ρ) | holds: for compatible pairs the route gives abs(ζ_m) ≤ 96εΘ/γ² ≤ e^(−ρ)/2 | F01 |
| closeness, side condition at ρ = 32 | ρ = 32 | 192εΘ ≤ e^(−ρ)γ² ⟺ 192 ≤ e^((10⁹ − 10⁷ − 513)·32) = e^(3.168·10¹⁰ − 16416); log 192 ≈ 5.26 | holds | none |
| closeness, label bound needed | labels s = (M, 0, 0), t = (0, M, 0) | the route's bound grows with abs(s_m − s_2), abs(t_m − t_2) ≤ 6Θ; the headline now carries abs(s_j), abs(t_j) ≤ 3Θ as 2.4(a) does | hypothesis added from 2.4(a) | F01 |
| 1.1 Check, product term | A = 0; A ≠ 0 | A = 0: 1 = 0 has every rate, including r_p; A ≠ 0: 1 has rate 0 (Part VI §1.3(a)), and since r_p > 0 ≠ 0, 1 has no rate r_p (§1.3(b)) | holds with "when 1 ≠ 0 in A" | C04 |
| 2.5(b), case at the gap | γ = e^(−256ρ), ρ = 32 | γ = e^(−8192) > 0, so the lemma for every γ > 0 applies; γ² = e^(−16384) = e^(−512ρ) | holds | N01 |
| regular maps (owned list) | f = x ↦ xy; f = act(post(β)); Part VI §1.5's linear maps | Tot(g, x) gives Tot(g·y, x·y) (Part VI §1.2(a)); act(u) is linear for R (Part VI §3.13(a)), hence regular; a regular map need not be additive, and Triple(f ∘ D, f(x)) uses only the three Tot steps | holds | C03 |
| 3.7, 3.8 needs 2.3 | the use of ρ, e^(−ρ), Funded(ρ, …), e^(10¹²ρ) | all are constants of a resolution (2.3(a)); 2.3 is earlier than 3.7, so no cycle (simulated section check: 0 findings) | holds | C02 |
| 2.3 needs Part V §2.3 | After(f, l, a, x): f(s_p x) ∈ Mark(l, a·r_p) at every point p | Mark and points are Part V §2.3(e) | holds | C02 |
| Numbering table | minor ids of 1.1, 1.2, 2.3, 2.4, 2.5, 3.6, 3.7, 3.8 | 1, 2, 3, 4, 5, 6, 7, 8 | holds | N01 |
| Part VI planned ids | its board design's headings | 1.3 Rates, slabs and markers; 1.4 Lines, boxes, slopes and matching; 1.5 Linear maps, blades, forms and doubles; 1.6 Hues and tracks; 2.7 Knives and the selector kernel; 3.9 Integer signals; 3.13 Cut words | match minor ids 3, 4, 5, 6, 7, 9, 13 | C01 |
| 3.8 with pages π | the third law of (b) | Σ_π value_π(Z_π) ∈ T(k, r_p) by 3.7(c) and the closure of tracks under sums; s_p(e u) = (−2)^(−1)·Σ_π … ∈ T(k, r_p) by the closure under scalars | holds; the two letters no longer clash | N02 |

## Checks

**Dependency check** (`gate --candidate … --only PressureLawsAndTaggedPacketsPartVIII`):

```
candidate: PressureLawsAndTaggedPacketsPartVIII is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
depcheck: 91 roadmaps, 372 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

**Section check** (`gate --sections … --name PressureLawsAndTaggedPacketsPartVIII`): exit 1, 39 findings, all of one kind. For example:

```
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVIII/README.md:82: PressureLawsAndTaggedPacketsPartV §2.3: no roadmap has that name
sections: 39 finding(s) against 273b08f11f77 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- Counts: PressureLawsAndTaggedPacketsPartV §2.3 ×6 and §2.4 ×8; PressureLawsAndTaggedPacketsPartVI §1.3 ×6, §1.4 ×5, §1.5 ×1, §1.6 ×3, §2.7 ×1, §3.9 ×4, §3.13 ×5.
- There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- The review counted 38; the 39th is the Part V §2.3 citation that C02 adds to the *Needs:* line of 2.3.
- All 39 say "no roadmap has that name". The two suppliers exist only on the board: Part V as a triaged target, Part VI as a design on a board branch. Neither is on main or in a roadmap pull request.
- No edit of this README clears these lines without removing the § signs, which would drop real supplier edges.

**Simulated section check.** I made a scratch clone of the content repository at 273b08f. In it I put the Part VI board design README at `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVI/README.md`, and a stub for Part V with headings 1.1, 1.2 and 2.3–2.5.
- Result: `sections: 0 finding(s)`.
- Negative control: a copy of this README citing PressureLawsAndTaggedPacketsPartVI §3.97 on the 3.7 line gives "UNRESOLVED: …:302: PressureLawsAndTaggedPacketsPartVI §3.97: not in the README".
- The clone was deleted afterwards.

**Lean.** A design has no `Suggested.lean`, so nothing was elaborated and no `#check` comparison applies.

**Gate failures listed in the brief:** none.

## Notes for the maintainers

- No name or id that other roadmaps cite changed. The section ids, the clause letters and the predicate names stay as they were.
- The page index of 3.8 is now π. This is notation only; Part IX's filed text uses its own letters.
- PressureLawsAndTaggedPacketsPartVI now has a design on the board (commit 3fd8c8d). The review's "Not verifiable" item for Part VI can now be checked against it: every cited id and clause exists there with the content this roadmap uses.
  - That design does not define regular maps. They are owned here (1.1(a)), and Part IX should cite them from here.
  - If Part VI's design later adds the notion to its §1.5, this roadmap could cite it there instead.
- The review's question for the author: Part IX's consumer entry names 3.8(a)–(c). 3.8(d) holds over every field, and 3.8(c) is its case of characteristic 0. Part IX may cite 3.8(d) wherever it works over a general field. No change was needed here.
- Ownership against open pull requests was checked for the one notion this repair makes explicit (regular maps), using the roadmaps index of main and the open heads. Nothing else new was added.

## Beyond the filed text

- In the Summary's closeness headline, two hypotheses that the filed text's §6 leaves to its definitions are now stated: ρ ≥ 32 and the label bound of stencils.
- The ownership line for regular maps (1.1(a)).
- No new target, Check or source.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Owned elsewhere (Regular maps, given as Part VI §5) | 1.1(a); Scope and ownership | reworded: defined in 1.1(a) and now listed as owned here, because PressureLawsAndTaggedPacketsPartVI §1.5 plans maps linear for a stage (whose last clause is this property) and no notion called regular |
| Owned elsewhere (the ids of Parts V and VI) | Conventions, "The parts of the family cited here" | cited: PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 and PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 1.5, 1.6, 2.7, 3.9 and 3.13, now described as the planned ids (C01) |
| Notation and conventions (e_p) | Conventions, "Stages, points and watches" | reworded: e_p is written s_p, with the reason stated without reference to the filed text |
| Scope paragraph (consumers, Parts VII and IX) | Conventions "Words with other meanings"; Scope, Boundaries | reworded: "planned in" those parts (C01) |
| §3 (Needs) | 2.3 *Needs:* | same statements; the line adds PressureLawsAndTaggedPacketsPartV §2.3 (C02) |
| §5(b) | 2.5(b) | same: stated for every γ > 0, with its case at the gap of a resolution stated beside it |
| §5(d), §6(b) | 2.5(d), 3.6(b); Summary headlines | same in the layers; only the Summary's restatements changed (F01) |
| §7 (Needs) | 3.7 *Needs:* | same statements; the line adds 2.3 (C02) |
| §8(a)–(b) | 3.8(a)–(b) | reworded: the page index k → π (N02); the line *Needs:* adds 2.3 (C02) |
