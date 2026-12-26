# FIX-RT-ExtractionOfGaussianFlagsPartIV~2: repair of red-team round 2

Both reviews of round 2 (pass a, RT-ExtractionOfGaussianFlagsPartIV~2a; pass b, RT-ExtractionOfGaussianFlagsPartIV~2b) accept the roadmap and raise no finding (no P1, no P2). Pass a gives one format note (N01). Pass b gives two small corrections (C01, C02) and two format notes (N01, N02). Pass a's N01 and pass b's N01 report the same shorthand, so they are settled together below. Every item has a section, including the ones I applied.

The change touches `packages/ExtractionOfGaussianFlagsPartIV/README.md` only (12 lines). `Suggested.lean`, the addition unit, `additions.json`, `design/plan.json`, `metadata.toml` and `sources.toml` are unchanged. No statement, section id or Lean signature changed.

## RT-ExtractionOfGaussianFlagsPartIV~2a/N01, RT-ExtractionOfGaussianFlagsPartIV~2b/N01 (format note) — applied

Old → new: "(its §2.7)" → "(HyperfiniteLengthCategoriesPartIII §2.7)" in Standing data; "(§5.14(b)–(c) there)" and "(§5.14(d) there)" → "(HyperfiniteLengthCategoriesPartII §5.14(b)–(c))" and "(…§5.14(d))" in (S1) and (S2); "through §3.10 there" → "through HyperfiniteLengthCategoriesPartVI §3.10" in the route of 2.2(c).

Same pattern elsewhere: "at its §1.4" (Formal statements) now reads "ProjectiveConfigurationTheorems §1.4". "after its §3.3" (0.21 and Scope) now reads "after ContinuousRankLatticesAndFiltrationsPartIII §3.3". Each cited section was reopened (table below).

## RT-ExtractionOfGaussianFlagsPartIV~2b/C01 (small correction) — applied

Verified at the pinned commit: in OAI26lib, Reef/Produce.lean, the theorem `augment` concludes `locTier.Mod (HFinset.card f)`, `braid p ∈ f` and `push w g ∈ f` for every `g ∈ l`. Its statement has no bound `card f ≤ card l + 1`; that bound comes from the f its proof builds.

Old → new: 5.19(a) keeps the filed statement and adds "(the library states that |f|ₕ is locTier-moderate and that f contains braid and push(w, σ) for every σ ∈ l; its proof builds this f)". This is the same form as the note in 1.1(a).

## RT-ExtractionOfGaussianFlagsPartIV~2b/C02 (small correction) — applied

The filed text names three sections of Part VI: §4 applies §1 here, §16(c) is the second half, and §17 is the composition. Part VI's filed text agrees: §4 needs "Part IV §1(b)–(c)", and §17's route applies §16(c) to Part IV §20.

Old → new: the classification of 1.1, the paragraph after 6.20, the first Downstream-consumers item and the Scope entry for the second half now cite "the section the family cites as §4 / §16(c) / §17 of that part". This is the phrasing ExtractionOfGaussianFlags 2.8 uses. These are consumer notes and stand on no *Needs:* line.

## RT-ExtractionOfGaussianFlagsPartIV~2b/N02 (format note) — disputed

Calling them "the planned ExtractionOfGaussianFlagsPartV/VI" would write process into the README, and the brief requires timeless text. The word goes stale the day those roadmaps land.

The two sentences are already true of the texts that specify those roadmaps:
- **"ExtractionOfGaussianFlagsPartV cites it here".** PartV's filed §12 (`packages/ExtractionOfGaussianFlagsPartV/filed.md`, its §12 Classification and Needs) cites "Part IV §12", which is 0.21 here: the Conventions map "the addition written in §12" to 0.21.
- **The second half and the composition.** PartVI's filed §§16(c) and 17 state them.

The Scope sentence is the form the brief prescribes ("stated by roadmap X", by name). After C02 it also gives the sections.

## Checks

Elaboration (`lake env lean` on `Suggested.lean`, run from the content checkout): success. Two warnings and no errors:

    Suggested.lean:68:8: warning: declaration uses `sorry`
    Suggested.lean:96:8: warning: declaration uses `sorry`

`#check @name` for all four declarations (`exists_valuationQuotient`, `Trio`, `IsFormBasis`, `stop_of_fano`) was elaborated in one scratch file. Each elaborated type carries every binder of its README statement: the lattice, ordered-group and `OrdConnected` hypotheses of 0.21, and the field, modular-lattice and `OrderBot` instances of 0.22. The file is byte-identical to the previous round, so nothing changed.

Dependency check, whole output:

    depcheck: 159 roadmaps, 836 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Section check, whole output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); SamplingFromExpandingNets (#9158 at 095dbb5)
    sections: 0 finding(s) against 9b5b2e35e192 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Citation resolver: the same seven leads as before the change. All seven are the line-33 layer layout of board-package suppliers that exist as designs. The resolver found no new lead, and no Lean name is found nowhere.

## Citations written or changed this round

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (Standing data) | HyperfiniteLengthCategoriesPartIII §2.7 | yes (design, "Detection, length, rank–nullity and modularity for zones") | yes: D(U, V) = dim U − dim(U ⊓ V) for zones | prose, no edge |
| Conventions (S1) | HyperfiniteLengthCategoriesPartII §5.14(b)–(c) | yes | yes: 1 ≺_(Q_i) Q_j for i < j in (b); v(QS_i) equivalent to Q_i in (c) | already a supplier |
| Conventions (S2) | HyperfiniteLengthCategoriesPartII §5.14(d) | yes | yes: Slack_0 = Q_K, Slack_i ≤ Slack_0, 1 ≺_(Q_(K−1)) Slack_i, 1 ≺_(Slack_j) Slack_i for i < j | — |
| 2.2(c), route | HyperfiniteLengthCategoriesPartVI §3.10 | yes ("Volume views; fine and unit points of a flag") | yes: (b) has d² = pair + pair − 2pair and tail(X, Y, a) = d(shift(X, val a) ⊔ Y, Y) for flags | — |
| Conventions (Formal statements) | ProjectiveConfigurationTheorems §1.4 | the unit this package adds (`additions/lattice-form-of-fano.md`) | yes | id 1.4, as before |
| 0.21; Scope | ContinuousRankLatticesAndFiltrationsPartIII §3.3 | yes, at the head of its open pull request | yes: the real case, N = 0 | as already cited in 0.21 |
| 1.1; 6.20; Downstream consumers; Scope | ExtractionOfGaussianFlagsPartVI, family §§4, 16(c), 17 | filed text on the board (no design) | yes: §4 needs Part IV §1(b)–(c); §16(c) the finale; §17 the composition with Part IV §20 | consumer notes, no *Needs:* |

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 5.19(a) note: the library states only moderateness and membership | `augment` at commit 25d68c0 | conclusion: `locTier.Mod (card f)`, `braid p ∈ f`, `∀ g ∈ l, push w g ∈ f`; no `card f ≤ card l + 1` | note true | added |
| 5.19(a) sharper form still implies the library's | \|l\|ₕ locTier-moderate | \|f\|ₕ ≤ \|l\|ₕ + 1 is locTier-moderate (moderate plus 1); braid ∈ {braid} ∪ push(w, l); push(w, σ) ∈ f for σ ∈ l | the filed statement implies the library's | none |
| 5.19(b) uses only the weaker form | the route of 5.19(b) | the bundle theorem 2.7(a) asks a menu of locTier-moderate size; braid is used for the pivot; push(w, l) ⊆ f for 5.18(c) | consistent with the Check "Only the inequality enters 5.19(b)" | none |
| 1.1 consumer note: Part VI §4 uses (b) and (c) | PartVI filed §4 *Needs* | "Part IV §1(b)–(c)"; its route uses "the first loss bound of Part IV §1(c)" | true | added |
| 6.20 consumer note: §16(c) second half, §17 composition | PartVI filed §§16, 17; ExtractionOfGaussianFlags design 2.8 status paragraph | §17's route takes Fields(O, P) by "Part IV §20" and applies "§16(c)"; Part I names the same two sections | true | added |
| (S1), (S2) with the full name | HLC-II §5.14(b)–(d) | i = 5 < j = 100: 1 ≺_(Q_5) Q_100, so pebble < locPrice; Slack_700000001 ≤ Slack_0 = Q_510000000 | the claims in (S1)–(S2) follow | none |
| 2.2(c) through HLC-VI §3.10 | u = 1, r = 0 | tail(X, Y, 0)² + tail(Y, X, 0)² = 1 + 0 = 1 = d(const_1, 0)² | holds | none |

The repair changed no statement, so every Check and worked example keeps its value. The example of Layer 5 and the Check of 5.19 were re-read against the note: the Check's equality |f|ₕ = |l|ₕ + 1 concerns the f of 5.19(a), which is unchanged.

## Questions of pass a for the author

- **Declaration names beyond the filed list** (`Fish.plus_mono`, `Two.mono`, `mark_antitone`, …). Pass b read all 34 library files at commit 25d68c0 and compared the declarations with the README's statements, including Two, Mark and the files of 0.21 and 1.1. It found the names and only the difference C01. I changed nothing.
- **A half-sentence at the head of the unit added to ProjectiveConfigurationTheorems.** It was offered, not required. The unit's closing sentence already ties it to subspaces over a division ring with 2 ≠ 0. I left it unchanged.

No text in either review asked for anything outside this job.

## For the maintainer

- No Lean name, section id or statement changed, so other roadmaps cite nothing that moved.
- The README now cites ExtractionOfGaussianFlagsPartVI by its family numbering (§§4, 16(c), 17), as ExtractionOfGaussianFlags does. When that roadmap gets a design with layer ids, these consumer notes can take the L.k form.
- Ownership against open pull requests was not re-checked: this round adds no construction.

## Beyond the filed text

The note after 5.19(a) on the form the library states. The Part VI sections now written in 1.1, 6.20, Downstream consumers and Scope are the filed text's own ("Part VI §4", "Part VI §17 … Part VI §16(c)").

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Owned elsewhere; notation (the supplier sections behind Standing data, (S1)–(S2) and the route of 2.2(c)) | Conventions, Standing data and (S1)–(S2); 2.2(c) route | same (the supplier now named before each section sign) |
| §1 | 1.1 | same; its classification names Part VI §4, as the filed scope paragraph does |
| §19 | 5.19 | same; a note on the library's form added after (a) |
| §20 | 6.20 | same; the consumer sentence names Part VI §§16(c) and 17, as the filed route does |
