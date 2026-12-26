# Review of DistinctDistances (pull request #7280 at e177323)
**Verdict:** accepted

**Summary.** An incremental re-review of 61 changed lines since `10d2611`, with the title and description read against this head: accepted, with no findings, no small corrections and no format notes. Of the 61 lines, 16 are the pull request's own, in the scope paragraph and the supplier contracts of the README; they repair the three small corrections of the previous review, and each repair was checked against the pinned Tau Ceti, the supplier's sections and §§3.1 and 3.4. The other 45 lines are two generated files (`STATUS.md`, `PROGRESS.md`) that a merge of `main` brought in. Nothing is left for a human to decide.

## Previous findings

The review of `10d2611` had no finding (no R item). Its other remarks:

- C01 (title and description) — repaired: the description now reads "A sixteenth folder, `DistinctDistances`, cites two of the fifteen, PolynomialPartitioningAndIncidences and LinesOnSurfacesInThreeSpace"; the title counts the fifteen folders of the table, which that sentence makes right.
- C02 — repaired: "3.1 … and 3.3, vanishing along a line, which Tau Ceti has as `Finset.exists_ne_zero_totalDegree_le_eval_eq_zero` and `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`"; both are also listed under "From Tau Ceti" with their files.
- C03 — repaired: "the bound of §3.4 above, for lines in `ℝ³` with at most `B` in any plane, in the form of a bound for the number of incidences rather than of rich points"; it no longer contradicts §3.1 or the ownership paragraph.

No repair introduced a new problem: the list "Already in the libraries and therefore not targets" (unchanged) still names two declarations that exist at the pin and is consistent with the longer contract.

## Verified sound

| statement | instances tried | values computed (roadmap / check) | result | change |
|---|---|---|---|---|
| Contract: PolynomialMethodInCombinatorics 3.1 is `Finset.exists_ne_zero_totalDegree_le_eval_eq_zero` | `b = 1`, `n = 3`, `K = ℝ`; 3 points, then 4 non-coplanar points | `(1+3 choose 3) = 4`; 3 < 4: a plane through 3 points exists; 4 points: hypothesis `#S < 4` fails, and no plane exists | pinned statement (`#S < (b + card σ).choose (card σ)`, `P ≠ 0`, `totalDegree ≤ b`, vanishing on `S`) equals supplier 3.1 | name corrected from the dimension count |
| Contract: PolynomialMethodInCombinatorics 3.3 is `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` | `P = x₁x₂` (degree 2), line `(t, 1−t)`; `T` of 2 and of 3 parameters | zeros at `t = 0, 1` only: `#T = 2`, hypothesis `2 < 2` fails and `P(½,½) = ¼ ≠ 0`; `#T = 3` cannot vanish | pinned hypothesis `totalDegree < #T` is "more than `b` scalars"; over a domain, which covers `ℝ` | name corrected from the one-variable restriction |
| Use in §3.2: degree `D = ⌈√(6L)⌉` and 3.1 with `n = 3` | `L = 6` | `D = 6`; `(D+3 choose 3) = 84 > L (D+1) = 42` points, so 3.1 applies; 3.3 then needs `D + 1 = 7 > D` points per line | consistent with the two named declarations | none |
| Scope sentence on §3.4 against §3.1 and §3.4 | `{1..m}³` with the `3m²` axis lines, `k = 3`, `B = 2m` | §3.4 bounds `#P₃ = m³` by `C(3^(3/2) m³/9 + 6m³/27 + m²)`: a rich-point bound; §3.1 states `incidences S 𝔏 ≤ C(#S^(2/3) L^(2/3) + #S + L)` with no plane hypothesis | sentence excludes only the incidence form under the plane hypothesis, which no section states; §3.1 is owned, as line 554 says | sentence narrowed |

The rows for untouched statements stand as in the previous review, of `10d2611`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From PolynomialMethodInCombinatorics | PolynomialMethodInCombinatorics 3.1 | yes, on `main` and at this head | yes: nonzero polynomial of total degree at most `b` vanishing on fewer than `(b + n choose n)` points, over any field | the supplier names the same declaration |
| Exact supplier contracts, From PolynomialMethodInCombinatorics | PolynomialMethodInCombinatorics 3.3 | yes | yes: vanishing at more than `b` points of a line forces vanishing along it | the supplier names the same declaration |

No `*Needs:*` line changed; the citations of the layer sections stand as tabulated in the previous review, and the three supplier READMEs are unchanged since `10d2611`.

- Source locators checked in this round: 0 new; the change alters no locator and no layer statement. The scope sentence was read against the README's own locator for §3.4 ("in the form of an incidence bound", of Guth's lecture), with which it agrees.
- Library declarations opened at the pin: 2. `Finset.exists_ne_zero_totalDegree_le_eval_eq_zero` in `TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.lean` and `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line` in `TauCeti/RingTheory/MvPolynomial/LineRestriction.lean`; both exist with the namespaces the README writes. The pinned Tau Ceti has no declaration on distinct distances, so no layer item needs an `*In Tau Ceti:*` line at this pin.
- Cross-roadmap citations resolved at this head: 2 (the rows above).
- Fingerprints: the change since `10d2611` alters no unit; the five units the record calls editorial (1.1, 2.2, 2.3, 3.1, 4.2) are as the previous review read them, labels dropped or reworded with hypotheses and conclusions unchanged. Editorial is right.
- Record: no heading, layer id or Lean declaration is removed, renamed or added against the merge base; `metadata.toml` reads `math.CO` with `core = true`. No file outside the pull request's own folders and its fingerprint record changes. `STATUS.md` and `PROGRESS.md` are generated files that `main` has, not the pull request's text.
- Dependency check: `depcheck: 142 roadmaps, 698 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean`, unchanged, elaborates with 15 `sorry` warnings and nothing else. Every automatic check passed.
- Title and description: the paragraph on `DistinctDistances` agrees with the diff against the merge base (three contract entries given by their statements; the two Tau Ceti theorems named in both contracts; the scope sentence on §3.4; six names in §§1.1, 2.2, 2.3, 3.1; the route of §4.2). No section, headline theorem, declaration or supplier of this folder is removed or added.
- Filed text: none found.

Overlap check: read LinesOnSurfacesInThreeSpace, PolynomialPartitioningAndIncidences and PolynomialMethodInCombinatorics. Lines in one zero set belong to LinesOnSurfacesInThreeSpace; partitioning, sign classes and planar incidences to PolynomialPartitioningAndIncidences; polynomials vanishing on finite sets and along lines to PolynomialMethodInCombinatorics. Incidences in ℝ³, degree reduction for families of lines and the Elekes–Sharir framework belong to DistinctDistances. One other open pull request touches this folder and merges cleanly with this one.

Source independence: changed passages only. 3 passages compared with 1 source (Guth–Katz, arXiv v3) and with the docstrings of the two pinned declarations; a scope sentence and two contract entries in the roadmap's own words, none shared. Largest share Guth–Katz, 18 of 26 locators, as counted by an earlier review. Contents not compared, because the change adds, removes and reorders no layer.

Research link: Layers 2–4 are the Elekes–Sharir reduction (Elekes–Sharir 2011) and the incidence theorems for lines in ℝ³ (Guth–Katz 2015, Theorems 2.10 and 4.5), by which Guth and Katz prove the N/log N bound for Erdős's distinct distances problem; this rests on the README summary and Guth–Katz §§2–4.

Scope: mainstream mathematics — the headline targets are stated in Guth–Katz, Ann. of Math. 181 (2015) 155–190, and Elekes–Sharir, Combin. Probab. Comput. 20 (2011) 571–608, both confirmed from their Crossref DOI records; the change adds no target or source, and no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in Guth–Katz (arXiv:1011.4105v3) at the proof of Lemma 2.9, p. 9: the source says `V · ∇f` has degree 2 because `f` has degree 2; it should be degree at most 3, since `V` has quadratic entries and `∇f` linear ones, so five lines do not give the conclusion directly; affects the proof.

## For the human reviewers

- none
