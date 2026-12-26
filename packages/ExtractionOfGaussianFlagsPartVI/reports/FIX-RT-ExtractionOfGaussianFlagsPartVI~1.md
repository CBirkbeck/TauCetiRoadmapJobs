# FIX-RT-ExtractionOfGaussianFlagsPartVI~1

Repair after the red-team round 1, passes a and b, on the package head ca55bcb. There are two findings, `~1a/F01` (P2) and `~1b/F01` (P1), plus eight small corrections and three format notes. Files changed: `packages/ExtractionOfGaussianFlagsPartVI/README.md`, `Suggested.lean` and `additions/polya-finite-exchangeable-prediction-identity.md`. These files are unchanged: `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the addition's `.lean`.

## RT-ExtractionOfGaussianFlagsPartVI~1b/F01 (P1) — not actionable in this package: ExtractionOfGaussianFlagsPartV has only a filed text and a triage on the board (no design, no merge-order line, no content pull request); its design, admission and placement before this roadmap belong to the intake and a human, and stating its seventeen sections here would plan it a second time

The finding is right about the facts. I checked again this round: the only board PR for Part V is its target submission. Board main and the content repository have no design or README for it, and `merge-order/ORDER.txt` lists Parts I–IV and VI but not V. The finding is the same in substance as REV-DESIGN F01, which FIX-DESIGN~2 marked not actionable for the same reason. The reviewer says that reason still holds and that the sequencing is for a human. The filed text gives Part V ownership of the calculus of rays. So the brief's rule "what another roadmap plans is imported by name and section, never planned again" rules out stating those sections here.

The reviewer names two sentences that can be fixed now; I fixed both:
- Conventions, "The family's suppliers": "for ExtractionOfGaussianFlagsPartV, Layer 1 holds §§1–4, …" → "for ExtractionOfGaussianFlagsPartV, by the numbering that its own specification fixes, Layer 1 holds §§1–4, …".
- 4.13 Classification: "its form for martingale differences is the section ExtractionOfGaussianFlagsPartV adds there" → "… is a section that ExtractionOfGaussianFlagsPartV plans as an addition to RandomMatrices, beside its §2.5". Part V's filed text plans this addition as "Addition to RandomMatrices §2.5 (finite replacement for martingale differences)". RandomMatrices on main has §2.5 for independent coordinates only.

## RT-ExtractionOfGaussianFlagsPartVI~1a/F01 (P2) — applied

Docstring of `ramp`: "It equals the floor `⌊x⌋` on the first `1 - 1/S` …" → "For `S ≥ 1` it equals the floor …; for `S = 1` it is the identity. The formula also accepts `S = 0`, where it gives `⌊x⌋ + 1` everywhere; the theorem below assumes `1 ≤ S`." At S = 0 the body is `max ⌊x⌋ (⌊x⌋ + 1 + 0) = ⌊x⌋ + 1`. Other uses of the formula are already scoped: README 2.5 says "an integer S ≥ 1", the 2.5 Check "S ≥ 1 is needed" covers S = 0, and the module docstring item says `S ≥ 1`. None needed a change.

## Small corrections and format notes

All are applied except 1a/N02.
- **1a/C01**: Summary, "the flags and rays of the HyperfiniteLengthCategories family" → "the flags of the HyperfiniteLengthCategories family, and the rays of ExtractionOfGaussianFlagsPartV". This matches the Conventions bullet "The family's objects" (rays: ExtractionOfGaussianFlagsPartV §3.10).
- **1a/C02**: added `HyperfiniteLengthCategoriesPartII 5.14` to the needs lines and the Dependencies entries of 2.4, 2.7, 3.10, 4.13, 4.14 and 5.16. Each route uses (C1):
  - 2.4: ρ_A ≤ h/(2·pearl).
  - 2.7: fade ≤ rawRad/K, and N^(1/2) above every power of Q_505000000.
  - 3.10: |effect| ≤ atomRad.
  - 4.13: 2|t|·clip³·δ² ≤ 1.
  - 4.14: f·J ≥ 1, with log 2 ≤ 1 from §5.14(a).
  - 5.16: 1/res(b*) ≺_peak share.
  No order changes; the edge already existed through 1.1.
- **1a/C03, 1b/C01** (settled once): the 1.3 Check "A rectangle of complements" is now stated for a read set a with ā its complement in Pairing. Its image (ink a, ink full, ink ā, ∅) is a rectangle of sets of dots; a dot outside block 0 lies in none of the four sets and satisfies the first alternative. So Ξ_z(a) + Ξ_z(ā) ≈_rich Ξ_z(full). The Check also gets a negative control: for a set S of dots, (S, ink full, Dot ∖ S, ∅) is never a rectangle. This is pass b's witness, generalised; pass a's "either reading" holds only when the complement is taken inside block 0. Same pattern: the 1.3 Examples line now reads "of complementary read sets". The 2.4(b) route was already stated "for every read set a" and is unchanged.
- **1a/C04**: Mirror (3.10) and Shadow (3.11) now say ≈_peak on both sides: the hypothesis at the peak of the scale of d's room, the conclusion at the peak of the scale of e's room. This matches OAI26lib Play/Move.lean `Mirror` (`≈ᵣ[peak G]` → `≈ᵣ[peak H]`, extraction lines 85–88) and Play/Connect.lean `Shadow` (lines 40–43). The quantifiers over tokens, read sets and signs are now explicit.
- **1a/C05**: the consumer notes are corrected.
  - Summary: "through VerticalFluxReduction, which takes the extraction theorem … as one input of its refinement step" → "through the vertical flux reduction of VerticalFluxReductionPartIII, which takes the extraction theorem … as one of its two inputs".
  - Downstream consumers: VerticalFluxReductionPartIII takes the theorem "as ExtractionOfGaussianFlags §2.8 states it and 5.17 proves it" as one of the two inputs of its reduction, the strictification theorem of VerticalFluxReduction being the other; VerticalFluxReductionPartII proves its flux theorem through that reduction. VerticalFluxReduction (Part I) is no longer listed as a consumer: its design takes only powers and matrices of maps from ExtractionOfGaussianFlags §1.1.
  - Parts II, III and IV "name this roadmap" (their designs give no section). Part V's filed text names §§16(c) and 17, i.e. 5.16(c) and 5.17.
  - Evidence: VerticalFluxReduction design, Summary and Downstream consumers; VerticalFluxReductionPartIII filed §18 and its "Roadmaps cited" (Part VI §17); VerticalFluxReductionPartII filed route of (A); the ExtractionOfGaussianFlagsPartII/III/IV designs (consumer lines); Part V filed scope.
- **1b/C02**: added the table row "the map u ↦ u/δ on integer weights (1.2) | dequant | point". OAI26lib Play/Round.lean `point v i = v i / δ`, extraction lines 23–24 and 30.
- **1b/C03**: the second conjunct `(c (⌊a⌋ + 1) - c ⌊a⌋) / S ≤ 1 / S` is removed from `mean_sq_floor_sub_ramp_le`; it is `hlip ⌊a⌋ (⌊a⌋ + 1)` divided by S. The README's 2.5(f) now puts the Lean name after the first bound and adds "which is at most 1/S by the Lipschitz bound". The docstring and the module docstring say the same.
- **1a/N01**: dropped "(M2)" after OAI26TSF in the statuses bullet.
- **1b/N01**: the needs line of the unit added to PolyaUrnsAndExchangeableSequences now opens "1.2 (for the urn of the Checks);". The supplier writes its own ids bare on needs lines; 1.2 precedes 1.6, so there is no cycle.
- **1a/N02**: not applied now. The note itself makes it conditional ("once those roadmaps are in the content repository"). The board-only suppliers still have no content pull request, and a signed id of a board-only supplier gives `UNRESOLVED` lines in the section check.

## Adversarial pass on what changed

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `ramp` docstring | S = 0; S = 1; S = 2 at x = 0.3, 0.75; S = 4 at 1/2, 9/10 | ramp_0(x) = ⌊x⌋ + 1; ramp_1(x) = x; ramp_2(0.3) = max(0, −0.4) = 0 = ⌊0.3⌋ (0.3 < 1 − 1/2), ramp_2(0.75) = 0.5, slope 2 on [0.5, 1); ramp_4(1/2) = 0, ramp_4(9/10) = 3/5 | true for S ≥ 1; S = 0 stated as the junk case | docstring scoped |
| `mean_sq_floor_sub_ramp_le` (first bound only) | S = 1, a = 9/10, c = id; S = 2, a = 3/5, c = id; S = 3, a = 1/2, c = id; S = 1, c = 10x | 0.81 ≤ 1; 1/50 ≤ 1/2; shifts 1/2, 5/6, 7/6 give squares 0, 1/4, 0, mean 1/12 ≤ 1/3, and h = (0, 0, 1, 1) telescopes; 81 > 10 (Lipschitz needed) | true; the elaborated type has the binders of 2.5(f) | second conjunct removed |
| 1.3 Check, rectangle of complements | Pairing = {u₁, u₂}, a = {u₁}, repeats = 2; S = ∅ and S = Dot as sets of dots | u₁: (T, T, F, F), first alternative; u₂: (F, T, T, F), second; dot (1, u₁): (F, F, F, F), first; S = ∅: (1, u₁) is (F, F, T, F), both fail; S = Dot: (T, F, F, F), both fail | true for read sets; false for sets of dots | restated, negative control added |
| Mirror, Shadow | the Lean definitions; d = e, g = g′ (identity cable Check of 3.10) | `≈ᵣ[peak G]` → `≈ᵣ[peak H]`; for d = e both sides are at the same peak and Mirror(d, d, g, g) is the implication p → p | agree | precisions named |
| needs lines with §5.14 | the six routes | a (C1) step is in each route (listed above); the §5.14 edge already reached each section through 1.1 | no new order | needs lines extended |
| Summary and consumer lines | the VerticalFluxReduction design; VFR II and III filed texts; EGF I–V | VFR I's needs cite ExtractionOfGaussianFlags §1.1 only; VFR III §18 assumes the extraction theorem (EGF §8); EGF I names §§16(c), 17; EGF II–IV name this roadmap | true as rewritten | rewritten |
| dequant row | Play/Round.lean `point` | point(v)_i = v_i/δ = dequant(v)_i | same map | row added |
| Conventions Part V sentence; 4.13 Classification | Part V filed text and triage | four layers §§1–4, 5–9, 10–23, 24; filed "Addition to RandomMatrices §2.5 (finite replacement for martingale differences)" | true as rewritten | rewritten |
| unit §1.6, needs 1.2 | PolyaUrnsAndExchangeableSequences on main | §1.2 states `IsPolyaUrn.exchangeable`; the fourth Check uses the urn with weights 1 and 2 | true; 1.2 < 1.6 | needs item added |

## Checks run

- Elaboration: `lake env lean packages/ExtractionOfGaussianFlagsPartVI/Suggested.lean`, run from the content checkout, gives one line: `Suggested.lean:66:8: warning: declaration uses `sorry`` (exit 0).
- Signatures: a scratch copy with `#check @TauCetiRoadmap.ExtractionOfGaussianFlagsPartVI.ramp` and `#check @….mean_sq_floor_sub_ramp_le` appended, elaborated once.
  - `ramp : ℕ → ℝ → ℝ`.
  - The theorem: `∀ (S : ℕ), 1 ≤ S → ∀ (c : ℝ → ℝ), Monotone c → (∀ x y, x ≤ y → c y - c x ≤ y - x) → ∀ (a : ℝ), (↑S)⁻¹ * ∑ k ∈ Finset.range S, (c ↑⌊a + ↑k / ↑S⌋ - c (ramp S (a + ↑k / ↑S))) ^ 2 ≤ (c (↑⌊a⌋ + 1) - c ↑⌊a⌋) / ↑S`.
  - Both match README 2.5. No section binder is involved; the only change from the earlier type is the removed conjunct.
- Dependency check (command of the brief):

```text
depcheck: 160 roadmaps, 841 edges, 0 problem(s)
```

- Section check (command of the brief):

```text
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Notes for the maintainer

- Sequencing: as both passes say for the humans, this roadmap cites ExtractionOfGaussianFlagsPartV, which has no design and no line in the merge order. Neither check flags it, because neither knows the name. Whether this package waits for Part V is the intake's decision. A re-raise of `~1b/F01` should go to a human.
- Lean names other roadmaps might cite: none renamed. `mean_sq_floor_sub_ramp_le` keeps its name and now states the first bound alone.
- Ownership against open pull requests: no new object was introduced, so the earlier searches stand; nothing new was searched.
- Sources: none fetched, none added. The OAI26lib files read (Play/Move.lean, Play/Connect.lean, Play/Round.lean, Launch/Stock.lean) were already in the sources cache.
- No suspicious passages in the reviews.

## Beyond the filed text

- The negative control in the 1.3 Check (sets of dots give no rectangle).
- The precision named in Mirror and Shadow (filed §§10–11 leave the second ≈ unnamed), taken from the formal development.
- `HyperfiniteLengthCategoriesPartII 5.14` on six needs lines.
- The dequant/point table row.
- The corrected consumer lines.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §4 | 2.4 | same; needs line extended by HyperfiniteLengthCategoriesPartII §5.14 (H.II §14), which its route uses |
| §5 | 2.5 | same; 2.5(f), which is not a filed clause, keeps its statement, and only its Lean name moves to the first bound |
| §7 | 2.7 | same; needs line extended as for §4 |
| §10 | 3.10 | reworded: Mirror states both precisions (peak of each room's scale); needs line extended as for §4 |
| §11 | 3.11 | reworded: Shadow states both precisions |
| §13 | 4.13 | reworded: the Classification says Part V plans the addition to RandomMatrices beside its §2.5 (filed: "Part V §24's addition to RandomMatrices §2.5"); the citation is carried; needs line extended as for §4 |
| §14 | 4.14 | same; needs line extended as for §4 |
| §16 | 5.16 | same; needs line extended as for §4 |
| Why it matters (end goal) | Summary | reworded: the refinement step is named as the vertical flux reduction of VerticalFluxReductionPartIII |
| §12, addition to PolyaUrnsAndExchangeableSequences | unit §1.6 | same statement; needs line adds 1.2 for its Check |
