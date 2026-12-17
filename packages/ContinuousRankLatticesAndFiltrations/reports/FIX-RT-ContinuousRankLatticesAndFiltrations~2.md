# FIX-RT-ContinuousRankLatticesAndFiltrations~2

Red-team round 2, passes a and b, on head a0a5aef. Both passes accept and raise no finding (F). Between them they list two small corrections and four format notes. Pass a's N01 and pass b's C01 are the same remark (13.3's source sentence), so they are settled together. Every item was checked and applied; none is disputed. Each still gets its own section below. `Suggested.lean` is unchanged.

## RT-ContinuousRankLatticesAndFiltrations~2a/C01 (small correction) — applied

True: in the one-point lattice ⊥ = ⊤, so convergence holds at every level. 6.1's Check now reads "So for val(⊤) > 0, where rd(⊥, ⊤) = val(⊤), levelwise convergence fails…". 6.3's Check now reads "For val(⊤) > 0, at a = 0 the values ⊥ … do not converge". Also repaired in 3.1, 3.3, 3.4.

## RT-ContinuousRankLatticesAndFiltrations~2a/N01, RT-ContinuousRankLatticesAndFiltrations~2b/C01 (format note; small correction) — applied

Verified: Indep.lean declares independence over `[Field K]`, for `FiniteMassSubmoduleSystem.{0} K` (AAC26 line 19 of that file). 13.3's sentence "The source states independence without the mass hypothesis" becomes "…for a finite-mass system over a field and without the mass hypothesis; the statement over a commutative ring is this roadmap's." 13.3(a) and (b) need no field.

## RT-ContinuousRankLatticesAndFiltrations~2a/N02 (format note) — applied

`sources.toml`: Li21 `year = 2019` → `year = 2021`. This matches the key, the README reference and the `venue` (J. Lond. Math. Soc. 103 (2021)). The `arxiv` (1901.07158v2) and `version_note` fields still record the preprint whose numbering is used. The sha256 and all other fields are unchanged.

## RT-ContinuousRankLatticesAndFiltrations~2b/N01 (format note) — applied

The 3.4 Check "Bounded increments are needed" now reads "x_a = 1 for a ≤ 1, x_a = a^(−3) for a > 1". It adds that the image has f(x_a) = a^(−3/2) for a > 1, "so the image fails (5)". Recomputed: (5) for x is 1/2 + 1 < ∞. For the image, ∫_1^∞ a^(−1/2) da = ∞.

## RT-ContinuousRankLatticesAndFiltrations~2b/N02 (format note) — applied

True: 5.3's separation step uses rel(x_a, y_a) = ν{s ≥ a > t}, which is 4.3(c) at b = a, and its diagonal Check cites 4.3(b). The *Needs* line of 5.3 goes from "1.2, 5.1" to "1.2, 4.3, 5.1". Layer 5's Dependencies now say "5.3 uses 1.2, 4.3 and 5.1". No cycle results.

## Repairing the pattern

- *Checks that assume ⊥ ≠ ⊤.* Every negative Check in the README was scanned for this (grep for "fails", "violates", "≠", "do not converge", "diverge"). Three more Checks fail in the degenerate case and were repaired:
  - 3.1, "Left-continuity is needed": for the zero measure, the measure algebra is one point and (2) holds. It now says "For X = 0 and a nonzero measure".
  - 3.3, "Monotonicity of φ is needed": now "(4) fails when val(⊤) > 0".
  - 3.4, "f(⊥) = ⊥ is needed": now "For f constantly ⊤ and val′(⊤) > 0".
- The other hits were checked and are already safe:
  - 3.1's Cauchy Check and 3.3's s³ Check use probability laws.
  - 3.4's √ Check works on the chain [0, 1].
  - 7.1's X, −X Check is in Lebesgue measure on [0, 1].
  - 8.2's "deg ≡ 1" diverges in every lattice.
  - 12.4 works in K².
  - 6.2 and 7.2(d) already split by val(⊤).
- *Source generality.* Every sentence comparing this roadmap's generality with the source's was checked (1.1 conventions, 2.1, 4.1, 9.4, 11.2, 13.3). Only 13.3 left out the field.
- *Needs omissions.* The routes were scanned for uses of the joint-measure facts (ν{…}, marginals, slice measures) that their *Needs* lines do not list. 4.4, 5.1, 7.1, 7.2 and 8.1 already list 4.3. 5.3 was the only omission.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.1 Check | val(⊤) = 1; one-point lattice | at a = 0: rd(⊥, ⊤) = 1 for every n, no convergence. a < 0: ⊤ once −1/n ≥ a. a > 0: ⊥ = ⊥. One point: d = 0, all values equal | true for val(⊤) > 0 | hypothesis added |
| 6.3 Check | val(⊤) = 1; one point | x_n ≤ const_0 at every level (⊤ on a ≤ −1/n, ⊥ on (−1/n, 0]). At a = 0, rd(⊥, ⊤) = 1 ↛ 0. One point: x_n = const_0 | true for val(⊤) > 0 | hypothesis added |
| 3.1 Check, left-continuity | μ = δ_p; μ = 0 | [X > a] = ⊤ for a < 0, ⊥ for a ≥ 0. The meet before 0 is ⊤, which has val 1 ≠ 0. For μ = 0, ⊤ = ⊥ and (2) holds | true for μ ≠ 0 | hypothesis added |
| 3.3 Check, φ = −s | val(⊤) = 1; one point | U_a = (−∞, −a] ≠ ∅, so the join is ⊤ at every level and ⨅ = ⊤, val 1 ≠ 0. One point: ⊤ = ⊥ | true for val(⊤) > 0 | hypothesis added |
| 3.4 Check, f ≡ ⊤ | val′(⊤) = 1; one-point L′ | increments 0 ≤ C·(…). The image ⨅ = ⊤ ≠ ⊥, and (5) also diverges as ∫ a da. One point: f(⊥) = ⊥ anyway | true for val′(⊤) > 0 | hypothesis added |
| 3.4 Check, √ | x_a = 1 (a ≤ 1), a^(−3) (a > 1) | x is continuous at 1, decreasing, ⨆ = 1, ⨅ = 0. (6): integrand 0. (5): ∫_0^1 a da + ∫_1^∞ a^(−2) da = 3/2. Image a^(−3/2): ∫_1^∞ a^(−1/2) da = ∞. √ has unbounded increments at 0 | true | x defined for every a |
| 5.3 separation | x = y; x = 1_(ℓ₁), y = 1_(ℓ₂) | ν_(x,x) is on the diagonal, so ν{s ≥ a > t} = 0. Two lines: d² = 1 ≠ 0 and ν{s ≥ 1 > t} = 1/2 = rel(ℓ₁, ℓ₂) (4.3(c)) | true; uses 4.3 | *Needs* + Dependencies |
| 13.3 source sentence | AAC26 Indep.lean header | `[Field K]` and `FiniteMassSubmoduleSystem.{0} K`, no mass hypothesis. 13.3(a) over ℤ/4 with the zero system: mass 0, W = 0 by strictness | sentence now exact | reworded |
| Li21 year | journal venue; arXiv | 103 (2021), 222–249; arXiv first posted 2019, v2 2020 | 2021 matches the key and the README | manifest year |

## Supplier citations of the changed sections

None of the changed sections (3.1, 3.3, 3.4, 5.3, 6.1, 6.3, 13.3) gains or changes a citation of another roadmap. The one roadmap named in a changed line is a consumer, not a supplier:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 (Check, unchanged sentence on the changed line) | ContinuousRankLatticesAndFiltrationsPartII | yes, board package at the target stage | not a supplier citation | names the consumer that takes opposite filtrations; no *Needs* edge |

## Checks

- **Elaboration.** `lake env lean packages/ContinuousRankLatticesAndFiltrations/Suggested.lean` was run from the content checkout. Exit 0, no errors, 16 warnings "declaration uses `sorry`". The file imports no Tau Ceti module, so nothing had to be built.
- **Signatures.** One scratch copy of the file, with `#check @name` for all 33 named declarations, was elaborated once. Exit 0. Every elaborated type is identical to the supplied signatures (a mechanical diff of the two lists is empty) and matches its README section. The file has no `variable` or `include` line, and nothing in it changed.
- **Dependency check** (command of the brief): `depcheck: 38 roadmaps, 143 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- **Scratch package gate** on README.md, Suggested.lean and metadata.toml, run after the last README edit: `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`.
- **`roadmaps resolve`** on the README: "Cross-roadmap citations found nowhere: None. Lean names found nowhere: None." The four Lean leads in the supplied citations list are this roadmap's own declarations (`IsRealValuedLattice.exists_metricSpace`, the two `IsContinuousRankLattice` image lemmas, `IsFiniteMassSystem.isContinuousRankLattice`), all declared in `Suggested.lean`. They are not library names.
- **Unchanged files.** `additions.json` stays `{"additions": []}`. `plan.json`, `metadata.toml` and `Suggested.lean` are unchanged. `sources.toml` changes only Li21's `year`, and no new source is cited.

## For the maintainer

- No Lean name changed and no section id changed. Other roadmaps and packages cite this roadmap by section, so nothing they cite moved.
- Ownership: no new construction or target was added, so no new ownership question arises. The reviews' search by object, on main and in the open pull requests, stands.
- The questions the reviews leave to human reviewers are untouched, as the brief says. These are AAC26 as the main source, the licence of the restated structures, and the `author-page` class of the AAC26 host.
