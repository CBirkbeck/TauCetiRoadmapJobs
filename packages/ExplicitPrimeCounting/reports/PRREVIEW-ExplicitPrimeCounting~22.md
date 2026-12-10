# Review of ExplicitPrimeCounting (pull request #4811 at 340fcd3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 50 lines changed since `a1addea`: three lines of the README (the instances of §6.4) and two generated files that arrived with the merge of `main`. The one small correction of the previous review is repaired: the instances of Ramaré's Mertens theorem in progressions now name *BennettMartinOBryantRechnitzerRecord* among their hypotheses, and the repair was checked against the first shape of §6.1, ExplicitZetaBounds §§0.4b and 5.3 and Ramaré's Corollaires 4 and 5. Accepted with no finding and no small correction; four format notes, three carried over, none blocking. Two points stay with the human reviewers.

## N01 — The Dependencies of Layers 4 and 6 still omit sections the new sections need

§4.8 needs ZerosOfLFunctions §8.2 and ExplicitZetaBounds §5.2; the Dependencies of Layer 4 (line 3445) list neither. §6.8 needs ZerosOfLFunctions §§5.6 and 8.2; the Dependencies of Layer 6 (line 4144) list only §8.6 of that roadmap.

## N02 — Bach's lemma in §6.8 is still located only by a line range

Line 4094 cites "`mcgowntrevinotrudgian2016` lines 70–76"; the source's own number is Lemma 1 (Bach), displays (3)–(4). The locator of *RamarePsiRange* (line 1228) gives (4.1)–(4.2) and the printed page, and could drop "lines 205–207".

## N03 — The three new reference keys follow another naming style

`ramare2013aa`, `johnstonLeongTudzi2024` and `mcgowntrevinotrudgian2016` (References, lines 5197–5201) break the README's `author-year` style, and `ramare2013aa` stands beside `ramare-2013`, another paper of that year.

## N04 — Three supplier gaps that the README already had on `main` stay declared

`gap:classical-zero-free-constants`, `gap:dirichlet-zero-free-constants` and `gap:explicit-zero-count-error` keep their tokens in the layers and their "What ExplicitZetaBounds must provide" contracts (lines 5051–5055). They are not this change's, and do not block. The repair on offer is the one the pull request applies to the other nine: state each in ExplicitZetaBounds as a new section at the end of its layer (Layer 7 for the two regions, Layer 5 for the count) and cite it, or state it here if it is special to this roadmap.

## Previous findings

The previous report had no finding (R01, …); its small correction and format notes are accounted for here.

- C01 — repaired: "*Ramare2002Tables* below and *BennettMartinOBryantRechnitzerRecord* (ExplicitZetaBounds §0.4b, which the first shape of §6.1 assumes): for every `q` in Rumely's list and every unit `a` modulo `q`" (§6.4, lines 3890–3892). The repair introduces no new problem.
- N01 — not repaired: N01 above.
- N02 — not repaired: N02 above.
- N03 — not repaired: N03 above.

## Verified sound

| Statement | Instances tried | Values (each side) | Result | Change |
|---|---|---|---|---|
| §6.4 instances, hypotheses after the repair | hypotheses listed against the first shape of §6.1 (line 3669) and the theta clause (line 3731) | listed: `GRH*(q, 2500)`, table, two tabulations, tables, the record; first shape: `GRH*`, region, the record | agree; the record is now named | none |
| §6.4 instances, record against the supplier | ExplicitZetaBounds §0.4b (the record: conductors `1 < q < 935`, `ℓ ≤ 6`) and §5.3 ("Given" the record) | Rumely's list has largest modulus `486 < 935`; §5.3 covers `ℓ > 6` by proof, `ℓ ≤ 6` by the record | the record named is the one the route needs | none |
| §6.4 instances, conclusions (seeded target) | `ramare-2002` Corollaires 4 and 5; `q = 6, a = 1, L = 1` | Cor. 4: `L ≥ 182`, `≤ ε♯(q) ≤ 2/9`; Cor. 5: maximum `0.978… ≤ 1` at `(6, 1, 1)`; Théorème 2: `v♯(q) ≤ 1` on `[1, 10⁵]` | README's `2/9` from `182` and `1` from `1` match | none |
| §6.4 route | `ramare-2002` §10; threshold `261` | source: `v♯(q)·261^(−1/2) ≤ ε♯(q)`; with `v♯ ≤ 1`, `1/√261 = 0.0619 < 2/9 = 0.2222` (consistent) | split at `10⁵`, `261`, `182` as in the source | none |

The rows for the untouched statements stand as in the previous review, of `a1addea`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.4 | ExplicitZetaBounds §0.4b | yes, on `main` | yes: defines *BennettMartinOBryantRechnitzerRecord* | the citation the change adds |
| §6.4 | ExplicitZetaBounds §0.2 | yes | yes: bounded-height hypotheses, for `GRH*(q, 2500)` | unchanged |
| §6.4 | ExplicitZetaBounds §0.3 | yes | yes: Platt's finite-conductor theorem in bounded-height form | unchanged |
| §6.4 | AnalyticNumberTheoryPartI §0.2 | yes, on `main` and at this head | yes: the Chebyshev sum in a residue class | unchanged |

- Source locators read against the text: `ramare-2002` lines 152–187 (Rumely's list, Théorème 2, Corollaires 4 and 5) and 1228–1235 (§10). One source, three locators.
- Cross-roadmap citations resolved: four (the table above); this pull request does not change ExplicitZetaBounds.
- The README as a record: the change adds, removes and renames no layer, section or heading; against the merge base no layer id is lacking or retitled and seven sections are added, as before.
- Dependency check: `depcheck: 33 roadmaps, 154 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ExplicitPrimeCounting/Suggested.lean` gives 16 "declaration uses `sorry`" warnings and nothing else. The file is unchanged since `a1addea`, so no signature was compared again and no one-tactic probe was repeated.
- Automatic checks: all passed on this head.
- The pull request's text: its note for review now lists "the instances of Ramaré's Mertens theorem in progressions in §6.4, which take the rows of *RamareRumelyTable1* through the first shape" among the statements that name the record, which agrees with this head; its table of new sections (§1.8, §3.9, §3.10, §§4.8–4.10, §6.8) agrees with the seven headings added. `PROGRESS.md` and `STATUS.md` differ from `a1addea` only by the merge of `main`: against `main` the folder's change is the README alone.
- Changes outside the folder: all lie in the roadmap folders that this pull request names as its own, each with a review of its own.

Overlap check: read ExplicitZetaBounds (§§0.2, 0.3, 0.4b, 5.3) this round; the reading of ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (open), GeneralizedRiemannHypothesisFromWindowBounds, ExplicitMultiplicativeFunctions and ExplicitNumberFields stands from the earlier reviews. Shared by the change: the record *BennettMartinOBryantRechnitzerRecord*, owner ExplicitZetaBounds §0.4b, cited here and not restated. No id cited here is dropped by an open pull request, none is defined only by an open revision, and no other open pull request conflicts in this folder (the conflicts of eight open pull requests with this one lie in other folders).

Source independence: changed passages only; 1 passage compared with 1 source (`ramare-2002`), none shared (the change adds a hypothesis by name, no source wording); largest share `schoenfeld-1976` and `broadbent-kadiri-lumley-ng-wilk-2021`, 17 of 393 locators each; no layer is added, removed or reordered, so the arrangement was not compared. `axler-2018` could not be read.

Research link: the new sections state explicit inputs of current explicit analytic number theory: Ramaré (2013), Schoenfeld (1976), Vanlalngaia (2017), Axler (2018), Broadbent–Kadiri–Lumley–Ng–Wilk (2021), Johnston–Leong–Tudzi (2024, preprint), and Bach's lemma as McGown–Treviño–Trudgian (2016) use it for least primitive roots under GRH; from the README's References and the sources read.

## Not verifiable

- The final tables of `ramare-2002` (the values `ε♯(q)`, `v♯(q)` per modulus) were not read again; the change does not touch them.
- `axler-2018` (§§1.8, 4.9) is uncertified and was not read; the change does not touch those items.
- The seeded targets other than §6.4 lie in untouched text and were not read again.

## Source issues

- none

## For the human reviewers

- **Scope.** §3.10 rests only on Lemma A.5 of an unrefereed preprint (arXiv 2408.04143v3) and is marked *(preprint)* in its heading. An earlier review read the lemma there and recomputed its four constants from the refereed table it uses.
- **Licence.** The three new keys (`ramare2013aa`, `johnstonLeongTudzi2024`, `mcgowntrevinotrudgian2016`) are in the README's References but not in this roadmap's `sources.toml`; the texts read were an author's page (Ramaré) and arXiv (the other two).
