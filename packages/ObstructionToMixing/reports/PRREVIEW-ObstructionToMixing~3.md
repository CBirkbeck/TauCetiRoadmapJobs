# Review of ObstructionToMixing (pull request #9253 at b5de37a)
**Verdict:** accepted

**Summary.** Accepted: no findings remain in this incremental re-review. The corrected correspondence with the Lean price theorem and the sampling-source wording are accurate; the title and description match the new roadmap and now identify the length-category prerequisites. There are no small corrections and one unchanged, nonblocking format note; the earlier licence question remains for human reviewers.

## N01 — Length-category supplier citations still omit the section sign

In `TauCetiRoadmap/ObstructionToMixing/README.md`, line 39 explicitly adopts forms such as `HyperfiniteLengthCategoriesPartIII 3.12` on *Needs:* lines. The earlier format note remains: these references would use the house-style form `HyperfiniteLengthCategoriesPartIII §3.12` when the supplier roadmaps are available in the repository.

## Previous findings

The previous report had no R findings. Its other remarks are accounted for here:

- C01 — repaired: the description explicitly names HyperfiniteLengthCategories and Parts II–III as prerequisites of 0.29, 2.9–2.12 and 2.30, preceding this roadmap but absent from main and open pull requests.
- C02 — repaired: README lines 50 and 232 attribute the factorisation, toll and tax bounds, and price monotonicity to `CountShape.IsMove.price_ratio_eq`, without claiming it states all of 1.5(a).
- C03 — repaired: README line 721 identifies the source's two-sided empirical lemma and its different hypotheses; it no longer identifies it with the supplier's sampling theorem.
- N01 — not repaired: README line 39 and the length-category *Needs:* references retain the explicitly explained bare-id convention; carried above as a format note only.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.5(a), cited by the corrected Lean correspondence | Any valid stage and shape; identity move k = 0 | q = 1; x = toll = tax = 0; price ratio = 1 = (1−0)^d(1−0)^8; price difference = 0 | All four Lean conjuncts agree | Wording corrected; statement unchanged |
| 4.20(a), paired-function use of ApproximateNashEquilibria §3.1 | f = (0,1), 1−f = (1,0); uniform law; ε = 1/4; k = 16, eight copies each | log 2 ≈ 0.693147 < 2kε² = 2; means = 1/2; lower bounds = 1/4; errors = 0 ≤ 1/4 | Two one-sided inequalities give the required two-sided bound | Source comparison corrected |
| XTR/Empirical.lean empirical, cited in changed line 721 | Same indicators and law; b = 10; n = 10⁸; equal multiplicities | log 2 ≤ 10; max abs(f) = 1 ≤ 10; b⁸ = n; mean = 1/2; error = 0 ≤ 1/10 | Source has the stated different hypotheses and two-sided conclusion | No target change |

The rows for untouched statements stand as in the previous review of `f5caab5`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.20 | ApproximateNashEquilibria §3.1 | yes, main, README line 317 | yes: finite [0,1]-valued functions, ε > 0, log card J < 2kε², support-preserving k-uniform approximation | Apply to each indicator and its complement; no supplier change |

- Source locators: three OAI26lib files read at 25d68c0: Geo/Price.lean, Move.ratio_toll, toll_01, tax_01 and price_le; Geo/Sample.lean, Rise.regular; XTR/Empirical.lean, FProb.empirical and its exponential-potential proof. No seeded-sample target statement changed; 1.5 is the sampled section containing corrected wording.
- Lean correspondence: `Suggested.lean` lines 209–214 and its elaborated type have exactly the four advertised conjuncts and the move hypothesis. No Lean declaration changed; the existing 80-signature check reports no lost binder. Mathlib `one_add_mul_le_pow` opened at `Mathlib/Algebra/Order/Ring/Pow.lean`, line 99.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Independent elaboration of `Suggested.lean` passed with seven `sorry` warnings only. No checks were set aside.
- Dependency output: `depcheck: 153 roadmaps, 790 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against 8b572d873895 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; suppliers read at ContinuousRankLatticesAndFiltrationsPartIII #7443, 941929c, and ActivationOfProjectedProductsPartII #8982, 63c359e.
- Filed text: 2 sections compared, §§5 and 20 of board issue 41706, against README 1.5 and 4.20; departures: none. The changes clarify commentary, preserving statements, statuses and citations; nothing new beyond the filed text.
- Pull-request text: title, prose and `roadmap-summary` checked against the head and base diff; new folder, six layers, no removed headings or declarations, no outside-folder changes. The prerequisite correction is accurate; `metadata.toml` retains `core = true`; no fingerprint classification is required.

Overlap check: the unchanged audit of `f5caab5` stands: it read SamplingFromExpandingNetsPartII, GlobalAndLocalRegisters, ActivationOfProjectedProductsPartIV, RestrictionSpacesOfStations and SamplingFromExpandingNets; nothing shared. This diff introduces no object, target, supplier or ownership change; ApproximateNashEquilibria §3.1 remains the owner of the sampling theorem used by 4.20.

Source independence: changed passages only — three passages compared with one source, OAI26lib, using Geo/Price.lean, Geo/Sample.lean and XTR/Empirical.lean; no copied expression found. OAI26lib has the largest share, appearing on all 30 Locators lines (30 of 39 source mentions on those lines). No layer was added, removed or reordered; the previous arrangement comparison stands.

Research link: the headlines are steps of the OpenAI Math Release collection (OAI26TSF, 2026, §12.4.2 and Lemma 12.12, whose place the cube obstruction takes; OAI26lib EllipticRank), whose assemblies toward finiteness of Tate–Shafarevich groups take the veto of ObstructionToMixingPartIII as a hypothesis. Rests on the README's Summary and on OAI26TSF §12; no refereed source states these results.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines and notions are in openai/math, lean/OAI/NumberTheory/EllipticRank (Cube.absurd, Move.reciprocity, assign_inj, card_lane), read at commit 25d68c0; 0.29, 2.12(d), 5.26(e) are general forms of its proofs. Field: mathematics. The cited author and owner is OpenAI, not the pull request's author.

## Not verifiable

- HyperfiniteLengthCategories and Parts II–III remain board designs, absent from main and the supplied open-pull-request index; their eventual repository section numbers remain unverified, as in the previous review.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` restates definitions of OAI26lib field for field under new names (Geo/Shape, Chip, Pitch, Price, Tuning, Rise, Laser, Funnels, Engine, Assign, Medium; FW/Board). openai/math is Apache-2.0 with the copyright placeholder unfilled.
