# Review of LocalUniformization (pull request #4741 at 30f8cdc)

**Verdict:** accepted

**Summary.** Accepted: the change since the previous review replaces the declared supplier gap for the logarithmic form of §6.2 by a citation of ResolutionOfSingularitiesCharacteristicZero §7.15, which this pull request adds, and the route of §6.2 is correct against that section as it is stated at this head. There are no findings; three small corrections (the description does not say that the pull request now also changes the supplier's folder; one sentence of the supplier contract is out of date; the contract's summary of §7.15 drops a hypothesis) and one format note, none blocking. For the human reviewers: this folder now relies on a section that the same pull request adds to a roadmap on main, which has its own review.

## C01 — The description no longer describes the change: the pull request now also revises ResolutionOfSingularitiesCharacteristicZero.

A reader of the description would not learn that a roadmap on main is edited. The description says that the pull request changes no path outside this roadmap's folder, and lists its contents as "Roadmap folder `TauCetiRoadmap/LocalUniformization` (README, `Suggested.lean`, `metadata.toml`)"; at this head the pull request also adds 17 lines to `TauCetiRoadmap/ResolutionOfSingularitiesCharacteristicZero/README.md` (a new §7.15 and one line under its downstream consumers), and §6.2 here depends on that section.

Text that would be right, after the paragraph on the roadmap folder: "The pull request also adds §7.15 (principalization of a regular Noetherian quasi-excellent ℚ-scheme by blow-ups centred over the ideal) to ResolutionOfSingularitiesCharacteristicZero, a roadmap on main, and a line naming LocalUniformization §6.2 as its consumer; the logarithmic form of §6.2 uses it." The validation sentence would then say that the only path outside the folder is that README.

## C02 — The supplier contract still attributes to §7.7 what §6.2 now takes from §7.15.

Under "From TauCetiRoadmap.ResolutionOfSingularitiesCharacteristicZero" (line 1477) the sentence "The log form of §6.2 uses the principalization of §7.7 on a regular scheme realised by blow-ups centred over `V(J)`, as Temkin 2008 (T08) constructs it" describes the text before the change: the route of §6.2 (line 1069) now applies §7.15, and §7.7 states only a projective birational modification. A reader is told two different sections supply the same statement. Either delete the sentence, or attach its Temkin locators to the §7.15 entry ("§7.15 (… ; Temkin 2008 (T08), Theorem 1.1 (iii) with Definitions 2.2.6 and 2.2.10 (iii))"). For the same reason §7.7 could leave the `*Needs:*` line of §6.2 (line 1076), since the route there no longer uses it directly; it stays in the Layer 6 dependencies for §6.3.

## C03 — The contract's summary of §7.15 omits that `J` is nonzero at every generic point.

The entry (line 1482) reads "principalization of a coherent ideal `J` on a regular Noetherian quasi-excellent `ℚ`-scheme `X`", while §7.15 assumes `J` "nonzero at the generic point of every component"; for `J = 0` no blow-up along a nowhere dense centre makes `J·O` invertible. The use in §6.2 is unaffected, since it says `J` is nonzero there. Adding "nonzero at every generic point" to the entry makes it agree with the supplier.

## N01 — §1.2 could record that `α ↦ val_{y,α}(f)` is continuous on `ℝ_{≥0}^d`.

Carried from the previous review, unchanged and optional: Jonsson–Mustaţă, Proposition 3.1 states this continuity, the consumers named for §1.2 use it, and it follows from the stated formula (a minimum of finitely many linear functions of `α`).

## Previous findings

- none: the previous review, of cc422b5, had no finding (R01, C01 and C02 of the review before it were already repaired there, and the changed lines do not touch them).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 6.2 logarithmic form, route through §7.15 | `A²_ℚ`, `D = V(xy(x−y))`, order valuation | `X₂ = X`, `J = (xy(x−y))`; only the origin is off the strictly monomial locus; chart `y = xt`: `J·O = (x³t(1−t))`, `E`, `t=0`, `t=1` meet transversally at distinct points | holds; centre image `{0} ⊂ V(J)` | none |
| 6.2 logarithmic form | cusp `y² = x³` over `ℚ`, `D = ∅` | `X₂ = A¹` (parameter `t = y/x`), `Y₂` = origin, `J = (t², t³) = (t²)` invertible and monomial; all centres empty, `X₃ = X₂`; reduced `f⁻¹(Y) = V(t)` | holds | none |
| 6.2, hypothesis of §7.15 (`J` nonzero) | `D ∪ Y₂` nowhere dense, `X₂` integral; `D = ∅`, `X` regular | generic point of `X₂` maps to that of `X`, so the preimage is a proper closed subset, `J ≠ 0`; `J` unit, `V(J) = ∅`, `π = id` | hypothesis met | none |
| 6.2, `D ∪ Y = D ∪ Y₂` and exceptional locus | centres with image in `V(J)` | stacks 080B (1): `Y = Y₂ ∪` images, images in the image of `V(J)`, which is in `D ∪ Y₂`; non-isomorphism points lie in `π⁻¹(V(J)) = Supp(J·O_{X₃})` | holds | none |
| 6.2 uniformizable form (`isUniformizable_of_charZero`), sampled | T24 Remark 2.1.11 (iii)–(iv) read | (iii) attributes cofinal form in characteristic zero to Zariski, Theorem U1; (iv) log form for quasi-excellent schemes of characteristic zero from global resolution | source supports the statement | none |

The rows for the statements the change does not touch stand as in the previous review, of cc422b5.

- Source locators read at the text: 7. T24 Definition 2.1.9 and Remark 2.1.11 (iii)–(iv) (T24 lines 196–222); T08 Theorem 1.1 (iii) (line 88), Definition 2.2.6 (line 513), Definition 2.2.10 (iii) (line 554), Lemma 2.3.7 (line 709), Lemma 4.2.4 (line 1262); stacks Tag 080B (line 3847).
- Cross-roadmap citations resolved: ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7 on main and at this head; §7.15 at this head only (`TauCetiRoadmap/ResolutionOfSingularitiesCharacteristicZero/README.md`, line 1141), absent on main, added by this pull request. Its statement gives every clause §6.2 uses: finite composite of blow-ups, every stage regular, centre images in `V(J)`, `J·O` invertible, reduced support strict normal crossings and containing the points where `π` is not a local isomorphism.
- Declared gap `principalization-by-blowups`: the README no longer states it; §7.15 states what it asked for, so nothing is left conditional once that section is accepted.
- Other open pull requests changing ResolutionOfSingularitiesCharacteristicZero: nine tree-wide ones, all merging cleanly with this pull request; none defines a §7.15.
- Changes outside the two folders: none (`git diff --stat origin/main...HEAD` shows the LocalUniformization folder and 17 added lines in the supplier's README).
- Dependency check: `depcheck: 32 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head.
- Elaboration: `Suggested.lean` (unchanged since cc422b5) gives 11 warnings, all `sorry`, no error, at the pins after the merge of main.
- Overlap check: read DefectOfValuedFields, AdicCoefficientsAndComparisonsPartII, NashBlowups (as in the previous review; the change adds no object); principalization by blow-ups over the ideal is owned by ResolutionOfSingularitiesCharacteristicZero §7.15 and cited here, not restated.

Source independence: changed passages only: 3 passages (the route sentence of §6.2, its `*Needs:*` line, the §7.15 contract entry) compared with 3 sources (T08, T24, stacks), none shared; largest share KK05, 17 of 122 locator mentions, as in the previous review; contents not compared again (no layer added, removed or reordered).

Research link: Layers 5 and 7 state Knaf–Kuhlmann (2005), Cutkosky (2022) and the height-one reductions of Novacoski–Spivakovsky (2014) and Temkin (2024), current approaches to local uniformization in positive characteristic; §1.2 is the monomial valuation of Jonsson–Mustaţă (2012) and Mustaţă–Nicaise (2015). Rests on the README and the sources read.

## Not verifiable

- Z44r Theorem U1 (cited in §6.2): recorded as uncertified, cited by locator only; not opened.
- Journal numbering of T08 and T24: locators were checked against the arXiv versions in hand.

## Source issues

- none

## For the human reviewers

- **Scope of the pull request.** §6.2 now rests on ResolutionOfSingularitiesCharacteristicZero §7.15, which this pull request adds to a roadmap on main (`TauCetiRoadmap/ResolutionOfSingularitiesCharacteristicZero/README.md`, line 1141); that folder has its own review, and this acceptance presupposes it.
