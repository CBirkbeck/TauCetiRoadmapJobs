# Review of ConstructiveFieldTheoryPhi4 (pull request #9555 at 8ad0c28)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the previous review of this same head, so this round read the pull request's title and description against the head and ran the checks again. The description's sentence on rescaled measures `c • ρ`, which the previous review found too broad, is now correct, and every other sentence of the title and description agrees with the 5-line change against `main`. Accepted: no findings, no small corrections, one format note on untouched text, not blocking. One point for the human reviewers: ConstructiveFieldTheoryPhi4PartII, named as owner of 8.1 and 8.2, does not exist.

## N01 — Untouched text: README line 11 says the last part "follows" a source

"The last part follows Aizenman and Duminil-Copin" reads as a statement about the plan's arrangement, while what is meant is that the notion of a reachable field is theirs. A separate pull request could write "The notion of a reachable random field is Aizenman and Duminil-Copin's".

## Previous findings

- none: the previous report, of this same head, had no finding (no R01). Its small correction C01, on the description's sentence about `c • ρ`, is repaired: the description now reads "where `ρ` is a probability measure from which a scheme can be built". Its format note N01 is on untouched text and is written again above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 7.2 `ReachabilityScheme` with the field `isProbabilityMeasure_ρ` (the description's example) | ρ_n = 2·δ₀, 𝒞 = {2·δ₀}, box of N sites | Product measure 2^N·δ₀; weight exp(−H(0)) = 1, its integral 2^N; density 1/2^N; tilt δ₀ of mass 1; φ_x² ≡ 0 integrable. New field: (2·δ₀)(ℝ) = 2 ≠ 1 | old fields hold, new field fails: excluded, as the description says |
| The description's sentence on `c • ρ` (repaired C01) | ρ = ρ_I, 0 < c < ∞, c ≠ 1; ρ = standard Cauchy at J = 0 | c·ρ_I: product c^N·ρ_I^{⊗N}, weight integral c^N·Z, density scaled by c^{−N}, tilt equal to that of ρ_I; mass of c·ρ_I is c ≠ 1. Cauchy: E[φ²] = ∞, no scheme, and the sentence no longer covers it | true as now written |
| New README sentence of 7.2 ("never occurs in a scheme") | member 2·δ₀ of 𝒞 = {δ₀, 2·δ₀} | ρ_n = 2·δ₀ has mass 2, violates the field; ρ_n = δ₀ has mass 1, allowed | true |
| Fingerprint of 7.2, recorded `strengthened` | old and new structure | new structure has one more Prop field; the 2·δ₀ scheme is a member of the old one only | not a rewording; kind is right |

The rows of the previous review for untouched statements (7.1, 7.3, 7.4, 8.1, 8.2, non-vacuity) stand as in the previous review, of `8ad0c28`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.2 | none | — | — | its *Needs:* line cites no other roadmap |

- Changed since the head the previous review read: 0 lines in the folder, nothing outside it. The seeded sample falls in no changed passage.
- Pull-request text against the head, sentence by sentence: the title (7.2, probability measures); "a roadmap already on main" (a revision, 4 insertions and 1 deletion); the field's name, its place after `mem` and its docstring (`Suggested.lean`, the structure `ReachabilityScheme`); the four declarations said to keep their statements (the diff touches none); one README sentence added in 7.2, no heading, layer or declaration removed or renumbered; "the README was consistent with its Conventions" (Conventions: single-site measures are Borel probability measures); one section recorded as strengthened. All agree. No supplier is added or dropped.
- Library declarations opened at the pin: Mathlib `MeasureTheory.Measure.tilted` (Mathlib/MeasureTheory/Measure/Tilted.lean), whose density is `exp(f x) / ∫ exp(f) dμ`, as the description says; this roadmap's `gibbsMeasure` is `(Measure.pi fun _ ↦ ρ).tilted`. The pinned Tau Ceti has no `ReachabilityScheme`.
- Automatic checks: all passed. Dependency check: `depcheck: 168 roadmaps, 1021 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against dfa6cec7f469 (CYCLE, UNRESOLVED and HELD block)`. Nothing changes outside the folder except the pull request's own fingerprint record.
- Elaboration: `lake env lean` on `Suggested.lean` gives 29 `sorry` warnings and nothing else; no `set_option`, no sorry'd data.
- Fingerprints: one unit changes, 7.2, recorded and read as `strengthened`; no unit is recorded `editorial`.
- `metadata.toml`: topic `math.MP`, no `core` key, as mathematical physics has it.
- Filed text: none found.

Overlap check: read ConstructiveQuantumFieldTheory (open), GibbsMeasuresAndTheIsingModel and GibbsSpecificationsGeneralSpinAndPseudolikelihood (main); nothing shared. No open pull request changes this roadmap, and this one drops no id.

Source independence: changed passages only. No passage changed since the previous review; the 2 passages of the pull request (the new sentence of 7.2, the docstring of the new field) were compared then with 1 source, aizenman-duminilcopin-2021 at Definition 1.1 and (1.11)–(1.12), none shared beyond the term "probability measure". Largest share of locators: aizenman-duminilcopin-2021. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–7 are the lattice inputs of the marginal-triviality theorem of Aizenman and Duminil-Copin (2021) and of the d ≥ 5 results of Aizenman (1982) and Fröhlich (1982); reachability (7.2) is their Definition 1.1. Rests on the README's goals 8.1–8.2 and on aizenman-duminilcopin-2021, Sections 1 and 7.

Scope: mainstream mathematics — the headline targets are lattice inputs of Aizenman–Duminil-Copin, Annals of Mathematics 194 (2021), with the journal reference verified on its arXiv page, and of Sokal, Ann. Inst. H. Poincaré A 37 (1982), verified on Numdam. The change adds no target or source, and no source author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's statements that the correction was merged in the library at a later Tau Ceti commit and that the library's structure has the same field under the same name: that commit is not the pinned one, and the pinned Tau Ceti has no `ReachabilityScheme`.

## Source issues

- none

## For the human reviewers

- The README's "Downstream consumers" and 8.1–8.2 (untouched) hand the two triviality goals to ConstructiveFieldTheoryPhi4PartII. No roadmap of that name is on main, among the open pull requests or in the merge order.
