# Review of KPZUniversalityClassDictionary (pull request #6444 at f287879)

**Verdict:** accepted

**Summary.** Accepted: no finding. The fifteen lines changed since the previous review repair its three locator corrections (the last passage definition, the semidiscrete metric of DV21, the chaos description of the polymer in QRV), each checked again against the source, and they change no statement; the Lean file still elaborates with `sorry` as its only warning. The title and description agree with this head except for one clause of the validation paragraph (one small correction); one format note is carried over. Two bibliographic points are left to the human reviewers, as before.

## C01 — The description's validation line says the diff outside the folder has no path, while the pull request adds §8.4 to StochasticCalculus

The validation paragraph of the description ends by saying that the diff outside the roadmap folder has 0 paths. A reader relies on that line to know which folders the pull request changes, and here it is false. Two paragraphs above, the same description says, correctly, that the pull request adds §8.4 to `TauCetiRoadmap/StochasticCalculus`; at this head the change outside the roadmap's folder is `TauCetiRoadmap/StochasticCalculus/README.md` (44 lines added) and `TauCetiRoadmap/StochasticCalculus/Suggested.lean` (12 lines added). A reader who stops at the validation line is told the pull request touches one folder.

Write in its place: "outside the roadmap folder the diff changes only `TauCetiRoadmap/StochasticCalculus/README.md` and `TauCetiRoadmap/StochasticCalculus/Suggested.lean`, where it adds §8.4". The rest of the title and description agrees with this head: a new roadmap, the six suppliers on main, the twelve theorems the description lists, the sentence added to the Layer 8 Dependencies of StochasticCalculus.

## N01 — 2.1 could name the source statement for the full support of the bridge law

Carried from the previous review, unchanged at this head. The positivity of the acceptance probability in 2.1 (line 279) rests on StochasticCalculus §8.4, which derives full support by its own route and names no source. The statement used is CH14 Corollary 2.10 (p. 8); that locator beside the citation of §8.4 would let a reader find it in the source the section already uses.

## Deferred findings

- D01 — resolved: the merge-order block of the description now reads that no open pull request must merge before this one; #6410 is listed only as also changing StochasticCalculus.

## Previous findings

The previous report had no finding (no R-numbered remark). Its other remarks at this head:

- C01 of the previous report — repaired: 9.1 and Scope and ownership now read "(QRV Theorem 4 and (15))".
- C02 of the previous report — repaired: 3.2 and the Layer 3 Examples read "the semidiscrete metric of DV21 Example 1.5, with (1.2) the length of a path".
- C03 of the previous report — repaired: 3.2 reads "(Dau23 (13); DOV (1) is the same value for x < y, written with prescribed endpoint values)".
- C04 of the previous report — deferred (D01), and resolved in the description as above.
- N01 of the previous report — not applied: N01 above.

## Verified sound

**Adversarial table** (the diff changes no statement; the rows are the statements the changed text cites).

| statement | instances tried | values on the README side | values computed independently | result | change |
|---|---|---|---|---|---|
| 3.2 last passage, Dau23 (13) against DOV (1), x < y | f₂ = 2t, f₁ = t, from (0, 2) to (1, 1) | sup over t₁ ∈ [0, 1] of 2t₁ + (1 − t₁) = 2, at t₁ = 1 | DOV form, π(0) = 2, π(1) = 1, jump at s: ∫f′_π = 2s + (1 − s), sup 2 | same value | none |
| 3.2 last passage, x = y | f arbitrary, from (0, 3) to (0, 2) | t₃ = t₂ = t₁ = 0: sum of zero increments, value 0 | DOV form: no π with π(0) = 3 and π(0) = 2, empty supremum −∞ | differ only at x = y, as the new sentence says | none |
| 3.2 jump times against Dau23 (13) | k = 2, ℓ = 1, π ≡ 1 | t₂ = x, t₁ = inf{π < 2} = x, t₀ = y; value f₁(y) − f₁(x) | Dau23: π₃ = x, π₂ = x, π₁ = y (empty set); f₂(x) − f₂(x) + f₁(y) − f₁(x) | match | none |
| 3.2 semidiscrete metric, DV21 locator | Example 1.5 against (1.2) | metric: Example 1.5; path length: (1.2) | DV21 line 226 defines the metric; line 250, numbered (1.2), is the length of a path | match | none |
| 9.1 and Scope, QRV locator | Theorem 3 against Theorem 4 | Theorem 4 and (15) | Theorem 3 (QRV line 241) is planar, in the notation of Theorem 2; Theorem 4 (line 290) is the one-dimensional bridge, the AKQ polymer and shift formula (15) (line 311) | match | none |

The rows for untouched statements stand as in the previous review, of `2f4ea7a`.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | StochasticCalculus §1.4 | yes, on main and at this head | yes | the Brownian bridge law, for the β = 0 Check |
| 2.1 (cites the supplier section this head rewords) | StochasticCalculus §8.4 | yes, added by this pull request | yes | §8.4 still states full support of Wiener measure and of the standard bridge law; its reworded route names `TauCeti.standardBrownianBridgePath` and `TauCeti.standardBrownianBridgeMeasure`, both in `TauCeti/Probability/BrownianMotion/Bridge/Standard.lean` at the pin |

3.2 cites no other roadmap (its needs are 3.1 and Mathlib).

- Source locators checked against the text: 4 (Dau23 (13), DOV (1), DV21 Example 1.5 with (1.2), QRV Theorem 4 with (15)); all agree. Of the seeded sample, 3.2 and 9.1 fall in the changed passages and were checked there.
- Library declarations opened at the pin: 2 of Tau Ceti (`TauCeti.standardBrownianBridgePath`, `TauCeti.standardBrownianBridgeMeasure`).
- Cross-roadmap citations resolved: 2 (above); the six supplier roadmaps are on main.
- Automatic checks, run again at this head: every count 0. Dependency check: `depcheck: 32 roadmaps, 127 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/KPZUniversalityClassDictionary/Suggested.lean`: 12 `sorry` warnings, no error; the file is unchanged since `2f4ea7a`, so the comparison of elaborated types and the one-tactic probe of the previous review stand.
- Changes outside the two folders of this pull request: none.
- Remarks: 0 findings, 1 small correction, 1 format note.

Overlap check: read WienerChaosAndMalliavinCalculus, DysonBrownianMotion, MalliavinSteinAndFourthMoment, StochasticCalculus (main and its two open revisions); nothing shared. The change adds no object; no open pull request changes this roadmap, and none drops an id it cites.

Source independence: changed passages only; 4 passages compared with 4 sources (Dau23, DOV, DV21, QRV), none shared (each is a locator with a clause in the roadmap's own words); largest share QRV, 26 of 182 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again (independent, as in the previous review).

Research link: Layers 1–4 are the vocabulary of Dauvergne 2025 (geodesic networks), Das–Dauvergne–Virág 2026 and Aggarwal–Huang 2026; Layers 5–9 that of Quastel–Ramírez–Virág 2025, Barraquand–Corwin–Yang 2024, Alberts–Khanin–Quastel 2014 and Amir–Corwin–Quastel 2011. It rests on the README's Downstream consumers and on the sources read.

## Not verifiable

- The journal volumes and years the References give for AH21, AH23, DDV, QRV and Dau23: only the arXiv versions were read.
- The description's account of how the package was prepared (the number of review and red-team rounds): not checked.

## Source issues

- none (no new one in the passages read this round; the five misprints of the previous review stand in its report)

## For the human reviewers

- Licence: DV21 (Dauvergne–Virág, arXiv:2104.08210v4) is cited as a preprint only, for six locators in 3.1, 3.2 and 4.1; the other thirteen sources are given with journals.
- Not tested: AH21 and AH23 were read as OCR text, which drops the signs in the extended Airy kernel; the sign was confirmed from PS02 (4.8) instead of from those two papers.
