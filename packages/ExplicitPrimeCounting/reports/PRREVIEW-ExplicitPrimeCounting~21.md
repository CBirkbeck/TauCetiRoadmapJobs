# Review of ExplicitPrimeCounting (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of the 63 lines changed since `efa4dca`. The four small corrections of the previous review are repaired, and each repair was checked: the new locator for *RamarePsiRange* against Ramaré–Rumely's Table 2, the derivation of the threshold `394 385` in §4.8, the record now named in §§6.1 and 6.5 against ExplicitZetaBounds §5.3, and the three values of `ζ′/ζ` in §6.8 against ExplicitZetaBounds §0.4b. Accepted with no finding; one small correction (the repair of §6.1 leaves the instances of §6.4 without the record they now need) and three format notes carried over, none blocking. Two points stay with the human reviewers.

## C01 — The instances of §6.4 use the rows of *RamareRumelyTable1* as bounds on `ψ`, which now needs *BennettMartinOBryantRechnitzerRecord*, and do not name it

The first shape of §6.1 now assumes *BennettMartinOBryantRechnitzerRecord* (line 3669), and the theta clause derived from it says so (line 3731). The instances of §6.4 (lines 3888–3895) take the rows of *RamareRumelyTable1* "for every divisor of `q`, as `η_d` with `L₀ = 10¹⁰`", that is as the bounds `|ψ(x; d, a) − x/φ(d)| ≤ η_d x/φ(d)`. The table proposition only says that the error function of the shape is at most the entry, so the bound on `ψ` comes from the first shape, and with it the record; the hypotheses listed are `GRH*(q, 2500)`, the table and the tabulations. By the Conventions ("Records behind a supplier region", line 151) an instance composed with a supplier's count carries the record by name. Add "and *BennettMartinOBryantRechnitzerRecord*" to the hypotheses of the instances of §6.4; its *Needs:* line already lists ExplicitZetaBounds §0.4b.

## N01 — The Dependencies of Layers 4 and 6 still omit sections the new sections need

§4.8 needs ZerosOfLFunctions §8.2 and ExplicitZetaBounds §5.2; the Dependencies of Layer 4 (line 3443) list neither. §6.8 needs ZerosOfLFunctions §§5.6 and 8.2; the Dependencies of Layer 6 (line 4141) list only §8.6 of that roadmap (they do now name *ZetaLogDerivRecord*).

## N02 — Bach's lemma in §6.8 is still located only by a line range

Line 4093 cites "`mcgowntrevinotrudgian2016` lines 70–76"; the source's own number is Lemma 1 (Bach), displays (3)–(4). The locator of *RamarePsiRange* (line 1228) now gives (4.1)–(4.2) and the printed page of the tabulation, and could drop "lines 205–207".

## N03 — The three new reference keys follow another naming style

`ramare2013aa`, `johnstonLeongTudzi2024` and `mcgowntrevinotrudgian2016` break the README's `author-year` style, and `ramare2013aa` stands beside `ramare-2013`, another paper of that year.

## Previous findings

The previous report had no finding (R01, …); its small corrections and format notes are accounted for here.

- C01 — repaired: "quoted there from the tabulation of `ψ` up to `10¹⁰` of `ramare-rumely-1996` §5.2, the note to Table 2, p. 423" (§1.8, line 1229); the note is on the page printed 423.
- C02 — repaired: "It is implied by `vanlalngaia-2017` Theorem 9, second part, which bounds … by `0.047/√x + 1.884/x + 1.75·10⁻¹²` for every `x ≥ 2`" (§4.8); the Check no longer says "the source's start".
- C03 — repaired: both shapes of §6.1, the theta clause of *ModEightFiniteInput* and Bach–Sorenson's bound in §6.5 "assume *BennettMartinOBryantRechnitzerRecord* (ExplicitZetaBounds §0.4b)". The repair leaves §6.4 behind: C01 above.
- C04 — repaired: both clauses of §6.8 are "under *ZetaLogDerivRecord* (ExplicitZetaBounds §0.4b)", the *Needs:* line names it with the three values, and the supplier contract lists it.
- N01 — not repaired: N01 above.
- N02 — not repaired: N02 above.
- N03 — not repaired: N03 above.

## Verified sound

| Statement | Instances tried | Values (each side) | Result | Change |
|---|---|---|---|---|
| §1.8 *RamarePsiRange*, new locator | `ramare-rumely-1996` note to Table 2, row `k = 1` | max of `|ψ − x|/√x` on `[1500, 10¹⁰]`: `0.790594 ≤ 0.8`; bound `1.0` from `X₀ = 8`; printed page 423 | locator and both clauses match | none |
| §4.8, derivation from Theorem 9 | `x = 394 384`; heights | `628² = 394 384`; `1.884/x = 4.77707·10⁻⁶ = 0.003/√x`; `0.047 + 0.003 = 0.05`; `2.44·10¹² < 3.0002·10¹²` | implied as stated from `394 385` | none |
| §4.8 second Check | route's threshold | `0.05 − 0.04620 = 0.0038`; `(1.84/0.0038)² = 2.3446·10⁵ < 394 385` | true | none |
| §6.8 clause for `χ`, with *ZetaLogDerivRecord* | record values with `10⁻⁶` error | `−(ζ′/ζ)(3/2) ≤ 1.505236 < 1.51`; `|(ζ′/ζ)(2)| ≤ 0.569962 < 0.57` | record gives both route inequalities | none |
| §6.8 clause for `ζ`, with *ZetaLogDerivRecord* | `x = 1`; `x → ∞`; value at `−1` recomputed | `−log 2π + 1.985054 − log 2 = −0.54597`; limit `−1.83788`; `ζ′(−1)/ζ(−1) = 12·0.16542114 = 1.985054` | below `3`; value matches the record | none |
| §§6.1, 6.5 with the record | hypotheses of ExplicitZetaBounds §5.3 on `main` against the four statements | §5.3: "Given `BennettMartinOBryantRechnitzerRecord`", `ℓ ≤ 6` is the record; statements now name it | agree | none |
| §6.4 instances | hypotheses listed against the first shape of §6.1 | listed: `GRH*(q, 2500)`, table, tabulations; first shape: also the record | record unnamed | C01 |
| Supplier contract, §0.4b item | ExplicitZetaBounds §0.4b on `main` | `−0.569961`, `−1.505235`, `1.985054`, each `O*(10⁻⁶)`, on both sides | match | none |

The rows for the untouched statements stand as in the previous review, of `efa4dca`.

- Source locators read against the text: `ramare-rumely-1996` lines 1490–1511 (§5.2), 1572 (printed page 423) and 1613–1624 (the note to Table 2); `vanlalngaia-2017` lines 190–195 and 234–236. Two sources, four locators.
- Cross-roadmap citations resolved on `main` (this pull request does not change ExplicitZetaBounds): §0.4b (*BennettMartinOBryantRechnitzerRecord*, *ZetaLogDerivRecord*) and §5.3. Three, all present with the cited content.
- The README as a record: the change adds no layer or section and removes none; no heading or id changes.
- Dependency check: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ExplicitPrimeCounting/Suggested.lean` gives 16 "declaration uses `sorry`" warnings and nothing else. The only change to the file since `efa4dca` is the import `TauCeti.Analysis.SpecialFunctions.LogIntegral.Basic`, which comes from `main` (the file is identical to `main`'s) and exists at the pin; no statement changed, so no signature was compared again.
- Automatic checks: the worker's all passed; the same checks run again reported only the other roadmap folders of this pull request, which are its own.
- The pull request's text: its note that both shapes of §6.1, the theta clause, Bach–Sorenson's bound and §6.8 name their records, its list of new sections, and "No other Lean changes" agree with this head.
- The seeded sample falls in no changed passage except §6.1, whose changed sentences are covered by the rows above.

Overlap check: read ExplicitZetaBounds (§§0.4b, 5.3) this round; the reading of ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (open), GeneralizedRiemannHypothesisFromWindowBounds, ExplicitMultiplicativeFunctions and ExplicitNumberFields stands from the previous review. Shared by the change: the two records, owner ExplicitZetaBounds §0.4b, cited here and not restated beyond the contract. No id cited here is dropped by an open pull request, and no other open pull request conflicts in this folder.

Source independence: changed passages only; 3 passages compared with 2 sources (`ramare-rumely-1996`, `vanlalngaia-2017`), none shared beyond forced formulas; largest share `schoenfeld-1976` and `broadbent-kadiri-lumley-ng-wilk-2021`, 17 of 393 locators each; no layer is added, removed or reordered, so the arrangement was not compared. `axler-2018` could not be read.

Research link: the new sections state explicit inputs of current explicit analytic number theory: Ramaré (2013), Schoenfeld (1976), Vanlalngaia (2017), Axler (2018), Broadbent–Kadiri–Lumley–Ng–Wilk (2021), Johnston–Leong–Tudzi (2024, preprint), and Bach's lemma as McGown–Treviño–Trudgian (2016) use it for least primitive roots under GRH; from the README's References and the sources read.

## Not verifiable

- `vanlalngaia-2017` Theorem 9: the extraction of the display is garbled; its constants were read by decoding the digits, as in the previous review, and agree with the README.
- `axler-2018` (§§1.8, 4.9) is uncertified and was not read; the change does not touch those items.
- The seeded targets in untouched text were not read again.

## Source issues

- none

## For the human reviewers

- **Scope.** §3.10 rests only on Lemma A.5 of an unrefereed preprint (arXiv 2408.04143v3) and is marked *(preprint)* in its heading. The previous review read the lemma there and recomputed its four constants from the refereed table it uses.
- **Licence.** The three new keys (`ramare2013aa`, `johnstonLeongTudzi2024`, `mcgowntrevinotrudgian2016`) are in the README's References but not in this roadmap's `sources.toml`; the texts read were an author's page (Ramaré) and arXiv (the other two).
