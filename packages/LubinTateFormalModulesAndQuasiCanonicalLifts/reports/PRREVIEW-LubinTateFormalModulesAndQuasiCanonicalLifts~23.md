# Review of LubinTateFormalModulesAndQuasiCanonicalLifts (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 51 lines changed since `382c87f`. The pull request's only change to the README is the page range for BKO21 in §4.4, now "pp.955–958", which repairs the small correction of the previous review and is right against the source; the other 50 lines are the generated `STATUS.md` and `PROGRESS.md`, identical to `main`'s. There is no finding, no small correction and no format note. The status of the link to Katz's paper (K81) is still left to the human reviewers.

## Previous findings

- (The previous report raised no finding R01, R02, ….) C01 of that report — repaired: §4.4 now reads "BKO21, Lemma 5.1 and its application, pp.955–958" (line 1551); the application of part (ii) is on p.958.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §4.4, supersingular elliptic comparison (its BKO21 locator changed) | `p = 2`, `y² + y = x³`; `a_p = 0` over `ℤ_p`; `s = ±1` | `#E(𝔽₂) = 3`, `a₂ = 0`; `#E(𝔽₄) = 1 + 2 + 3·2 = 9`, `a₄ = −4 = 0² − 2·2`; `T² + 2pT + p² = (T + p)²`, `s = −1`; `s = 1`: `#E = (p − 1)²` | holds; parameter `−p` as stated | none |
| §4.4, locator "BKO21, Lemma 5.1 and its application, pp.955–958" | each page of the range | p.955: the lemmas are announced for trace `±2p`; p.956: Lemma 5.1; p.957: use of (i); p.958: "Lubin–Tate by Lemma 5.1(ii)" for the lift | range now covers the use §4.4 means | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `382c87f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.4 | ModularCurves §§7.1–7.3 | yes: "7.1 The `p`-divisible group, the connected–étale sequence, and Frobenius", "7.2 Formal completion at the zero section", "7.3 Supersingular curves" | yes, as in the previous review | the *Needs:* line is unchanged; the headings stand at this head and on `main` |
| §4.4 | EllipticCurves Layers 1 and 3 | yes: Layer 1 (isogenies, invariant differential, formal groups), Layer 3 (finite fields, the Hasse bound) | yes: Layer 3 gives the characteristic polynomial of Frobenius the proof route uses | unchanged |

- Changed passages: 1 README line (the page range in §4.4); `STATUS.md` (44 lines) and `PROGRESS.md` (5 lines) are generated and equal `main`'s. Against `main` the folder differs only in `README.md`, by 234 lines (221 insertions, 13 deletions): the 232 of the previous review and this line.
- Source locators checked against the text: 1, in the changed passage. BKO21 line 573 (Lemma 5.1, under the running head of p.956), lines 565–567 (p.955), line 709 (p.958). None of the seeded sample's targets lies in a changed passage.
- Cross-roadmap citations resolved: 2 (the table above), in ModularCurves and EllipticCurves at this head.
- Record: against the merge base, 0 layers or items removed, 0 ids retitled, 3 sections added (4.2a, 4.2b, 4.3a), as before; no layer added, removed or reordered since `382c87f`.
- Dependency check: `depcheck: 29 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/LubinTateFormalModulesAndQuasiCanonicalLifts/Suggested.lean`: 8 warnings, all `declaration uses sorry`; the file did not change since `382c87f`, so the one-tactic probe and the signature comparison had nothing new to test.
- The pull request's text: its sentences on §4.3a (i) and on §§4.2a, 4.2b agree with the head; the corrected page range needs no mention. No file outside `TauCetiRoadmap/` differs from the merge base with `main`, and every other changed folder is one the pull request lists as its own.

Overlap check: read AnticyclotomicLocalUnits, FiniteFlatGroupsAndIntegralPadicHodgeTheory, BordismFormalGroups; nothing shared beyond what the previous review records (AnticyclotomicLocalUnits consumes this roadmap by citation; the Cartier dual and the Dieudonné equivalence are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory and cited). The change touches no owned object. No id this README cites is dropped by an open pull request, and this pull request drops none; the one other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; the one changed passage is a page range, with no prose set beside a source, so 0 passages compared with 0 sources (the locator itself was read in BKO21); largest share Y95, 24 of 114 locators, as in the previous review; contents not compared, since the change adds, removes or reorders no layer.

Research link: §§4.2a–4.2b are Hazewinkel's functional-equation lemma (1978, 1979) and the Dieudonné–Dwork criterion as Krattenthaler and Rivoal (2011) use it; §4.3a (ii) is Hopkins and Gross (1994), Proposition 13.8, used by Boyarchenko and Weinstein (2016); Layers 6–8 serve Gross (1986), Yu (1995), Burungale–Kobayashi–Ota (2021). Rests on the README's references and on Haz79, KR11, BW16 as read in an earlier review.

## Not verifiable

- K81, §5.1 p.193, Theorem 5.2.1, (5.3.1)–(5.3.2), Theorem 5.3.3 (untouched; as in the previous review): no legal copy could be read.
- HG94, Proposition 13.8; Haz78, I.2, II.10 and §2; Lan80, chapter 14, p.76 (untouched; as in the previous review): not read, checked through BW16, Haz79 and KR11 respectively.

## Source issues

- **Misprint** in BKO21 at Lemma 5.1 (ii), p.956: the source says that for trace `±2p` the Honda type is `±x² + p` and the Lubin–Tate parameter `∓p`; it should be type `∓x² + p` and parameter `±p`, since its own proof gives Frobenius `= ±p`; affects nothing.

## For the human reviewers

- Licence: the README links K81 to a file under web.math.princeton.edu/~nmk/ (in its References), apparently Katz's own page; the sources service could not confirm it as an author page, and the text was not read.
- Not tested: K81 shares the largest count of locators in the passages this pull request adds (4, with BW16); its text was not read, so the wording of §4.3a against it and the locators of §4.3a (i) were not checked.
- The two recorded decisions of the human reviewers concern the roadmaps under RiemannHypothesisForDirichletLFunctions; nothing in this folder's change since `382c87f` called on them.
