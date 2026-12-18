# FIX-PKG-GaussianModelsFromPlanarPricesPartII~4

This round repairs the package after the review REV-PKG-GaussianModelsFromPlanarPricesPartII~3 of 0528dc2. The review raised one finding (F01, P2), one small correction (C01) and no format notes. Both are right and both are applied.

The repair changes only these lines of `packages/GaussianModelsFromPlanarPricesPartII/README.md`:
- 24 needs lines;
- 9 Dependencies paragraphs;
- the locator of 9.2;
- one clause of the Conventions.

That is 38 lines in all. No statement, hypothesis, Check or route changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## F01 (P2) — applied

Old → new. Each needs line and Dependencies paragraph now cites a supplier by its full name and a sign. For example, 7.3 "base 7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1, 9.2" → "GaussianModelsFromPlanarPrices §§7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1 and 9.2". Likewise 1.1 "ContinuousRankLatticesAndFiltrations 1.3, 10.1, 10.3, 12.3" → "ContinuousRankLatticesAndFiltrations §§1.3, 10.1, 10.3 and 12.3". Every cited id is unchanged.

Evidence. The finding is right. I ran the content repository's reader of dependency lines (`.github/scripts/gen_umbrella.py`, its `Tree.refs`) on a scratch tree. The tree held this README, the base's accepted design README and the five supplier READMEs at their open heads.

Before the repair:
- The reader took the line of 7.3 as needing this roadmap's 7.1, 7.2, 8.1, 9.1 and 9.2. It found no unit for 7.4, 8.3 and 8.6.
- 8.1's own line lists 7.3, so 7.3 and 8.1 formed a cycle inside the roadmap.
- Over all the needs lines it read 131 own ids:
  - 31 named no section of this roadmap;
  - 30 were forward or self edges (6.3 → 8.6, 9.2, 9.5; 7.3 → 7.4–9.2; 8.1 → 9.1, 9.2; and others).
- On 1.1's line, `drop_ambiguous` dropped ContinuousRankLatticesAndFiltrations 10.1 and 10.3.

After the repair:
- 62 own ids are read. On all 24 needs lines they are exactly the ids written before the first semicolon, checked by script.
- There is no forward or self edge and no unresolved id.
- Every supplier id is read as a citation of its roadmap and resolves there, lettered items included: `8.6(a)` → 8.6, `4.2(f)` → 4.2, `7.4(a)` → 7.4, and `7.2 (pull-backs)` is read as 7.2.

Pattern. "Base k.l" stays in the prose of statements, routes and Checks, as the review allows. The Conventions bullet on the base now says that the needs lines and Dependencies paragraphs write the roadmap's full name. No needs line or Dependencies paragraph still has "base" or a roadmap name followed by a bare id. The other bare-id citations (Conventions, Scope, contracts, routes) are prose, which the reader does not take as dependencies.

## C01 (small correction) — applied

Old → new (9.2 locator). "(finiteness, the bounds, and the shift, restriction and product laws under the hypothesis)" → "(finiteness, the bounds, the shift law at c = ℓ, and the restriction and product laws under the hypothesis). The scalar law (c) for every rational c ≠ 0 is this roadmap's, by the route below."

Evidence. The source's shift law is for multiplication by ℓ alone (AAC26 PV/VleftIdentityLeRfl2.lean, `subIdentity_60`, extraction line 162). The restriction and product laws are at extraction lines 171 and 175. The added clause follows the form of the 10.1 locator.

Pattern. The other locators of Layer 9 claim only definitions (9.1) or the leg-valuation laws (9.3), which the source has. No other sentence says the source has the scalar law at every c.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.2(c), now this roadmap's for c ≠ ℓ | T = (12) on one leg, one-letter alphabet, ℓ = 2; c = 2, 3, 1/2, −4 | smoothed((24)) = −3 = −2 − 1; smoothed((36)) = −2 = −2 − 0; smoothed((6)) = −1 = −2 + 1; smoothed((−48)) = −4 = −2 − 2 | holds. The route uses (c·T) ⊗ Z = c·(T ⊗ Z) and 9.1(a) for reg_ℓ, whose route uses (c·T)^⊗n = c^n·T^⊗n | locator clause (C01) |
| 9.2(c) against the source | the source's shift law at c = ℓ | v_2(2) = 1 gives −3 = −2 − 1, the source's case | the source covers c = ℓ only | C01 |
| 7.3 needs line, as the reader takes it | before / after | own ids {4.3, 7.1, 7.2, 8.1, 9.1, 9.2} plus 3 unresolved / own {4.3}, base §§7.1, 7.2, 7.4, 8.1, 8.3, 8.6, 9.1, 9.2 | the 7.3 ↔ 8.1 cycle is gone | F01 |
| 1.1 needs line, as the reader takes it | before / after | ContinuousRankLatticesAndFiltrations {1.3, 12.3} / {1.3, 10.1, 10.3, 12.3} | edges to measured systems and distinguished lattices kept | F01 |
| all 24 needs lines with own ids | own ids read vs written | 131 read, 30 forward or self, 31 unresolved / 62 read = 62 written, 0, 0 | the internal graph is acyclic and in build order | F01 |
| Conventions clause "the needs lines and the Dependencies paragraphs write the roadmap's full name" | grep of every needs line and every Dependencies paragraph | 0 occurrences of "base" followed by an id; 0 of a capitalised compound name followed by a bare id | true | added |

## Supplier citations in the changed text

The cited ids are those of round 3. Only their form changed. The reader resolved each one in the supplier text named here, and I opened the headings of the sections that become edges for the first time.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.3, 5.1 | ContinuousRankLatticesAndFiltrations §§1.3, 10.1, 10.3, 12.3 (and 3.1, 4.1, 4.2) | yes (head of its open pull request) | yes | 10.1 measured systems, 10.3 distinguished lattices; read for the first time as edges |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII §§4.2(f) and 7.2 | yes | yes | 4.2 the box sum with its criterion (f), 7.2 the cone theorem |
| Layers 4, 6–11 | GaussianModelsFromPlanarPrices §§1.1–9.5 as listed on each line | yes (accepted design on the board) | yes | lettered items 2.3(f), 7.4(a), 8.4(b), 8.5(b), 8.6(a), 8.6(b) exist as items of those sections |
| Layers 1, 4–8 | RealisationOfMatrixRankFunctionals §§1.3, 2.3, 3.1, 4.1, 4.2, 7.1, 7.2, 7.4, 7.6, 8.2, 8.3 | yes | yes | unchanged ids |
| Layers 1, 4–8, 11 | EntropyProfilesAndGaussianModels §§1.3, 2.1, 4.1, 4.3, 4.4, 5.3–5.6, 8.1–8.4, 9.1, 9.2, 9.6, 10.1–10.3 | yes | yes | unchanged ids |

## Checks run

- **Elaboration.** `lake env lean packages/GaussianModelsFromPlanarPricesPartII/Suggested.lean` from the content checkout gives four warnings, each "declaration uses `sorry`" (lines 618, 637, 671 and 738). There is no error, and it ran in 2.3 s. The file is byte-identical to round 3.
- **Signatures.** I put `#check @` for all 60 declarations in one scratch copy and elaborated it once. The output is identical to round 3's, and nothing changed.
- **Dependency check.** `gate --depcheck … --name GaussianModelsFromPlanarPricesPartII --order … --movable --content …` prints:

      depcheck: 43 roadmaps, 150 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. The README before this round gives the same line today, so the rise from round 3's 42/142 comes from other changes in the repository, not from this edit.
- **Full gate.** Run on a scratch copy of the three package files: every check is 0 except `git=1`. That is "not a git repository", an artefact of the scratch copy.

## Ownership against open pull requests

No statement, definition or target was added or widened, so no new ownership question arises. The overlap report lists no open pull request that changes this roadmap, and no id this README cites that an open pull request drops.

## For the maintainer

- No Lean name and no section id changed, so nothing that other roadmaps cite is affected.
- The content repository's dependency graph now gets this roadmap's supplier edges, and no false internal edges. This includes the edges to GaussianModelsFromPlanarPrices, which the "base" shorthand used to hide.
- `roadmaps resolve` on the edited README now lists one lead: "GaussianModelsFromPlanarPrices §§3.4: no roadmap GaussianModelsFromPlanarPrices on main or in an open pull request". This is not a defect. The base is an accepted design on the board, just before this roadmap in the merge order, and every id cited from it exists there. The shorthand hid the same fact before. The citations resolve once the base reaches the repository, and this roadmap merges after it.
- The review's points for the human reviewers stand unchanged:
  - the binary models are also stated in EntropyProfilesAndGaussianModelsPartII 3.1;
  - the base exists only as an accepted design;
  - AAC26 is under the Apache-2.0 licence;
  - the generality extensions are this roadmap's own.
