# Review of SchemeAndStackFoundations (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 83 lines changed since `fba72bb`: accepted, with no finding, no small correction and no format note. The change is a merge of `main` that brings the generated `PROGRESS.md` and `STATUS.md` of the folder to `main`'s text; `README.md` and `Suggested.lean` are byte for byte as the previous review read them, and against `main` the folder still differs only by the 104 added lines of §§0.32–0.34, the Downstream-consumers sentence and the AGLR reference line. The question to the author on §0.34 (v) stays open; nothing is left for a human to decide.

## Questions for the author

- §0.34 (v) states ascent of weak normality along every regular map of Noetherian rings, citing AGLR's proof of Proposition 2.15. That proof takes the step from Manaresi (1980), Proposition III.3, and applies it to excellent rings only (`aglr` lines 714–723). Does Manaresi's statement carry a further hypothesis (for instance finite normalization) that (v) should repeat? I could not read Manaresi's paper: no legal copy was found.

## Previous findings

- none: the previous report (of `fba72bb`) raised no finding, small correction or format note; its one question is written again above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §3.6 `picardComponent_torsor`, `picardComponent_point_iff` (cited by the new `PROGRESS.md` entry: `Pic^d` is the trivial `Pic⁰`-torsor exactly when the period divides `d`) | pointless conic over `ℝ`; genus-one curve of period `n`; elliptic curve | Conic: `Pic⁰` trivial, `Pic^d(ℝ)` one point for every `d`, period 1, index 2; `1 ∣ d`. Genus one: `[Pic^d] = d·[Pic^1]`, zero iff `n ∣ d`. Elliptic: period 1, `Pic^d ≅ E` | README statement, its Checks and the cited library fact agree | none |
| Downstream-consumers sentence (README lines 9953–9955), recomputed at this head | DiamondsAndVStacksPartII D10.11, D10.13, D11.20 | D10.11 cites §0.32 (its line 1172); D10.13 §0.34 (1194, 1202); D11.20 §0.34 and §0.33 (1714) | true | none |

The rows for the untouched statements stand as in the previous review, of `fba72bb`: this change touches no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.32 | §0.12, §0.21, §0.31 | yes | yes | unchanged since `fba72bb` |
| §0.33 | §0.23 | yes | yes | unchanged since `fba72bb` |
| §0.34 | §0.20, §0.21, §0.23, §0.26; DiamondsAndVStacks D6.9 (relation only) | yes | yes | D6.9 at README line 8761 of DiamondsAndVStacks at this head; that README is unchanged since `fba72bb` |

- The change: `git diff fba72bb 70f8b4d` on the folder touches `PROGRESS.md` (9 lines added) and `STATUS.md` (74 lines) only; both are equal to `main`'s files, so the folder's difference from `main` is `README.md`, 104 insertions, 0 deletions, as before. Record: no layer or item removed or retitled; 3 headings added.
- Pins: `lake-manifest.json` unchanged since `fba72bb` (Tau Ceti `f98bd9c`). The declarations the new `PROGRESS.md` entry links are of later Tau Ceti commits and are not at the pin, so no item owes an *In Tau Ceti:* line for them.
- Source locators checked against the text: 1 (Poonen–Stoll 1999, §2, the degree components as principal homogeneous spaces and the `k`-rational divisor classes, `poonen-stoll-1999` lines 186–198, printed pp. 1113–1114). The seeded sample: none of its fifteen targets lies in changed text.
- Cross-roadmap citations resolved at this head: DiamondsAndVStacksPartII D10.11, D10.13, D11.20; DiamondsAndVStacks D6.9.
- Files outside the folder: the 105 paths the pull request changes against `main` all lie in this folder or in the other roadmap folders the pull request carries; 0 elsewhere.
- Automatic checks: every check on this folder passes (text scanners, ids, imports, gaps all 0). Dependency check: `depcheck: 37 roadmaps, 154 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` succeeds with 66 warnings, all `declaration uses sorry`. The file is unchanged, so no signature comparison or padding probe applies.
- Pull request text: its paragraph on this roadmap (§0.32; §0.33 for morphisms locally of finite type; §0.34 weakly and absolutely weakly normal rings, no seminormality predicate of its own, agreement with §0.26) agrees with this head; the merge of `main` changes nothing it describes for this folder.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII, EtaleCohomologyFoundations; nothing shared. Seminormal rings stay with DiamondsAndVStacks D6.9, which §0.34 names. The other open pull requests that change this folder merge cleanly with this one in it.

Source independence: changed passages only; the change adds no prose of the roadmap (two generated files, equal to `main`'s), so 0 passages compared with 0 sources; largest share of the locators the pull request adds: AGLR, 6 of 7, as in the previous review; contents not compared, since the change adds, removes or reorders no layer.

Research link: §§0.32–0.34 are the commutative-algebra inputs of Anschütz–Gleason–Lourenço–Richarz (2022) §2.2, used for full faithfulness of `X ↦ X^♢` on absolutely weakly normal formal schemes and the uniqueness of local models; rests on README §0.34, AGLR v2 §2.2 and DiamondsAndVStacksPartII D10.11–D11.20.

## Not verifiable

- Manaresi (1980), *Some properties of weakly normal varieties*, Proposition III.3, the step behind §0.34 (v): no legal open copy found (publisher's landing page only).
- The pull request's head has moved past `70f8b4d` (to `6088f14`) since this review's head was fixed; the later commits were not read.

## Source issues

- **Misprint** in AGLR at §2.2, paragraph after Definition 2.12, p. 12 (arXiv v2): the source says the weak normalization is the initial homeomorphism through which the normalization factors; it should be the initial universal homeomorphism (Stacks Lemma 29.56.5 (0H3N)); affects nothing.
- **Misprint** in AGLR at §2.2, pp. 12–13 (arXiv v2): the source refers to Theorem 2.12, Theorem 2.14 and Theorem 2.17; it should be Definition 2.12, Definition 2.14 and Lemma 2.17, as in arXiv v1; affects nothing.

## For the human reviewers

- none
