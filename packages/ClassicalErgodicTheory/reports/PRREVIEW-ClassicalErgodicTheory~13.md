# Review of ClassicalErgodicTheory (pull request #6303 at 642a7b0)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 36 lines changed since `98088af`, together with the pull request's title and description read against this head. The previous review's one small correction is repaired: §§2.5a and 2.5b now give locators into Beiglböck–Bergelson–Fish and Bergelson's ICM survey, all of which match the texts, and §§8.7–8.9 say which conventions are the roadmap's own; the new sentence of §8.7 identifying the integral with `∫ φ⁺ dν - ∫ φ⁻ dν` was recomputed and holds. There is no finding, no small correction and no format note; two bullets at the end are for the human reviewers.

## Previous findings

- The previous report (of `98088af`) had no finding (no R01).
- C01 (no sources in §§2.5a, 2.5b, 8.7–8.9) — repaired: "BeiglbockBergelsonFish2010, equations (2) and (3), pp. 2–3 of arXiv version 1; the form for semigroups with left cancellation is this roadmap's own", and "a convention of this roadmap's own" in §§8.7–8.9.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §2.5a attribution of Følner sequences and densities | countable group `G`; source equations (2), (3) | source: `#(g F_n ∆ F_n)/#F_n → 0` for every `g`; upper density `limsup #(A ∩ F_n)/#F_n`; density when the limsup is a limit; README has the same three | agrees (BeiglbockBergelsonFish2010 lines 77–102) |
| §2.5b upper Banach density, attribution | source equation (4) | source: supremum of upper densities over Følner sequences, amenable `G`; README: same supremum, `0` when there is none (outside the source's scope, stated so) | agrees |
| §2.5b interval form | `A = 2ℤ`; `A = ⋃ {k³..k³+k}` | equation (1): `limsup_{b−a→∞} #(A ∩ [a,b])/(b−a+1)`; README: `lim_N max_m #(A ∩ (m, m+N])/N`; both give `1/2` and `1`; Remark 1.1 identifies (1) with (4) | agrees |
| §2.5b multiplicatively large sets | odd numbers in `(ℕ, ·)` | Definition 5.4: positive upper density along some Følner sequence of `(ℕ, ·)`; README: `d* > 0`, i.e. `sup > 0`, i.e. some sequence positive; odd numbers `O`: `O, 2O, 4O, …` disjoint with equal densities, so 0 on both sides | agrees |
| §8.7 integral as `∫ φ⁺ − ∫ φ⁻` for `φ ≤ M` | `M ≥ 0`; `M < 0`; `φ ≡ -∞` | `M ≥ 0`: `∫⁻(M − φ) = M − ∫φ⁺ + ∫φ⁻`, so value `∫φ⁺ − ∫φ⁻`, `∫φ⁺ ≤ M`; `M < 0`: `φ⁺ = 0`, value `−∫φ⁻`; `φ ≡ -∞`: `M − ∞ = -∞ = 0 − ∞` | holds |
| §8.7 arbitrary `φ`, both parts infinite | `φ = 1/x` on `(0,1/2)`, `−1/(1−x)` on `(1/2,1)`; `φ ≡ ⊤` | `∫ min φ M = (finite) − ∞ = -∞` for every `M`, supremum `-∞`; `φ ≡ ⊤`: `(M − ⊤).toENNReal = 0`, `∫ min φ M = M`, supremum `⊤` | holds; `∞ − ∞` read as `-∞`, as stated |
| §8.8 `⊤ + ⊥` | `h_ν = ⊤`, `∫ φ dν = ⊥` | Mathlib `EReal.add_bot : x + ⊥ = ⊥`; term `⊥` does not raise a supremum | holds |
| §8.9 definedness condition | `{a, b}`, `φ b = -∞`, identity map | `δ_b`: `0 + ⊥ = ⊥ ≠ P = 0`; `δ_a`: `0 + 0 = P`; sum defined for both since `h = 0 < ⊤` | consistent with §8.8 |

The rows for the untouched statements stand as in the previous review, of `98088af`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.5a | ArithmeticStatisticsPartI §0.1 | yes (main, "0.1 Counting families and relative density") | yes | comparison; the needs line names the pinned `ArithmeticFamily` declarations |
| §8.8 | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes (main) | yes: `measureEntropy μ T` with values in `[0, ∞]` | coerced to `EReal` |
| §8.8 | ArithmeticDynamics §2.7 | yes (this head, "2.7 Measure entropy and maximizing measures") | yes | |
| §8.9 | ArithmeticDynamics §2.7 | yes (this head) | yes | |

- **Source locators checked against the text: 6.** BeiglbockBergelsonFish2010 (arXiv v1): equation (1), first page (lines 26–30); equation (2), printed p. 2 (lines 77–82); equations (3) and (4), printed p. 3 (lines 95–104); Remark 1.1, printed p. 3 (lines 105–107). Bergelson2006: Definition 5.4, printed p. 1675 (lines 877, 884–885; the running head gives the page). The article's range 1655–1678 agrees with the 24 pages of the file.
- **Library declarations opened at the pins: 3.** Mathlib `EReal.add_bot` (`Mathlib/Data/EReal/Operations.lean`), `Subadditive.tendsto_lim` (`Mathlib/Analysis/Subadditive.lean`); Tau Ceti `amenable_iff_exists_seq` (`TauCeti/GroupTheory/Amenable/DiscreteFoelner.lean`).
- **Cross-roadmap citations resolved: 4** (the table above).
- **Elaboration.** `lake env lean` on `Suggested.lean`: 39 `sorry` warnings, no other warning, no error. The change since `98088af` touches the README only; no Lean statement changed.
- **Automatic checks.** All of the worker's checks pass at this head. Dependency check: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`, no UPWARD or CYCLE line. A run by hand reports the pull request's eleven other roadmap folders and the SymplecticGeometry index as changes outside this folder; they are the pull request's own, each with a review of its own, and no file outside them changes.
- **Record.** No layer or item of the README at the merge base is removed or retitled; ten headings added, none removed; no Lean declaration added, removed or restated.
- **Pull request text.** Title: 6 + 10 + 14 + 10 + 2 + 7 + 1 + 11 = 61 sections in eight roadmaps, as the table lists; the ten of this folder are the ten headings the change adds. For this folder the description states the §8.4 item and its need of §5.7, the Convention on potentials, the pointer sentences of §§0.1 and 8.1, the three new references and what §§2.5a and 2.5b cite them for, the `Suggested.lean` proof change, the target of §0.10 and the departure of §0.11 from Spatzier–Vinhage's Definition 1.3. Every existing line of the folder that the change alters (the build table, the Dependencies and supplier tables, §§0.1, 8.1, 8.4, the Convention) falls under one of these or under the bookkeeping sentence. Nothing in it is contradicted by the head. The description is cut in the merge-order block; what follows the cut was not read.
- **Seeded sample.** Of the sample, §2.5a lies in the change and is in the table; §§0.4, 0.6, 0.8, 1.0, 1.2, 1.3, 2.1, 3.1, 4.8, 5.2, 5.4, 6.4, 8.2 and 8.5 are untouched and nothing changed cites into them differently.
- Overlap check: read HyperbolicDynamicsAndThermodynamicFormalism, MathematicalBilliards, DimerModelsAndLozengeTilings; nothing shared (as in the previous review; the change adds no object). The one other open pull request that changes this folder merges cleanly with this one.
- Source independence: changed passages only: 5 passages compared with 2 sources (the attribution sentence of §2.5a and the definition of §2.5b with BeiglbockBergelsonFish2010 lines 77–107 and 26–30; the last sentence of §2.5b with Bergelson2006 lines 884–885; the two References entries), none shared beyond the standard terms "Følner sequence", "upper Banach density", "multiplicatively large"; largest share Sarig2023, as before; the diff adds, removes and reorders no layer, so the contents were not compared again.
- Research link: §0.11 states the rank-one and Kronecker factors in which Spatzier–Vinhage (2019) phrase their classification of totally Cartan actions (Theorem 1.9); §0.9 is the setting of FactorRigidity's measured actions; Layers 7–8 carry the variational principle and uniqueness of equilibrium states. Rests on the README and on SpatzierVinhage2019.

## Not verifiable

- The journal numbering of Beiglböck–Bergelson–Fish (Adv. Math. 223) was not compared with arXiv version 1; the README cites the arXiv version by its own numbering and says so.
- The published (journal) numbering of Spatzier–Vinhage was not compared with arXiv version 5; the README cites the arXiv version by its own numbering.

## Source issues

- none

## For the human reviewers

- **Scope.** Sarig2023, Hochman2012 and Creutz, the lecture notes with the largest share of the README's locators, are unpublished notes on their authors' pages; §§3.4a and 5.7 cite no source, and §§8.7–8.9 state their conventions as the roadmap's own.
- **Licence.** SpatzierVinhage2019 (version 5) and BeiglbockBergelsonFish2010 (version 1) were read from arXiv and are cited by those versions, not the journal ones; Bergelson2006 was read from its author's page.
