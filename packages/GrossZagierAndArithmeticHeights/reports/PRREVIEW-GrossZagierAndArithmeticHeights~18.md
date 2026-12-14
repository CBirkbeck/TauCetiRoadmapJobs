# Review of GrossZagierAndArithmeticHeights (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 45 lines changed since `1fc077c`: all of them are in the generated `STATUS.md` and `PROGRESS.md`, which arrived with the merge of `main`; the README and `Suggested.lean` are unchanged, and against `main` the folder's change is still the two lines of §9.7 that cite EllipticCurves §3.4 for the Hasse bound. I checked those two citations again at this head, the elaboration and the dependency check. There are no findings; there is one small correction (the one statement of `Suggested.lean` is proved at the Tau Ceti pin) and one format note, both on untouched text. Nothing is left for a human to decide.

## C01 — Untouched text: the pinned Tau Ceti proves the only statement of `Suggested.lean`, so the file's `sorry` asks an implementer for nothing

`canonicalHeightRat_exists_unique` (`Suggested.lean` line 43, the headline of §0.2, README line 261) is stated with `sorry`, but Tau Ceti at the pin `f98bd9c` has `WeierstrassCurve.Affine.canonicalHeightRat_exists_unique` in `TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Rational.lean`, with the same hypotheses (a field with admissible absolute values and decidable equality, an elliptic affine Weierstrass curve) and the same conclusion, word for word: a unique `q : QuadraticMap ℚ (ℚ ⊗[ℤ] W.Point) ℝ` with `q (1 ⊗ₜ P) = P.canonicalHeight`. The folder's own `STATUS.md`, as merged from `main`, links that declaration under "Uniqueness of the rational canonical height". The module's object file is not built on the review host, so I compared the two statements by reading them, not by elaboration.

The smallest change: keep §0.2 as it stands and add after its statement a line `` *In Tau Ceti:* `WeierstrassCurve.Affine.canonicalHeightRat`, `WeierstrassCurve.Affine.canonicalHeightRat_exists_unique`. ``; drop the `sorry`'d restatement from `Suggested.lean` and let its module docstring say that the one headline statable at the pins is proved there. The text is the same on `main` and the change of this pull request does not touch it, so a separate pull request would do as well.

## N01 — Untouched text: §7 (line 2845, the *Needs:* line 2868 and the contract row at line 5431) writes `SerreTate.homCriterion` in code font, but nothing at the pins declares it

It is a name AbelianSchemesAndArithmeticModuli A4.10 proposes in prose, so a reader who searches the pinned libraries for it finds nothing. "The Hom criterion of AbelianSchemesAndArithmeticModuli A4.10" without code font would make clear that it is not a declaration. Carried from the previous review; the change does not affect it.

## Previous findings

- The previous report (of `1fc077c`) had no finding R01, R02, …: nothing to repair. Its one format note is N01 above, on text this head leaves as it was.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| `canonicalHeightRat_exists_unique` (cited by the changed `STATUS.md`; C01) | the pinned declaration; rank zero | pin: binders F, Field, AdmissibleAbsValues, DecidableEq, W, IsElliptic; same `∃!` body. Rank 0: `ℚ ⊗ E(K) = 0`, unique q = 0 | identical statement, proved at the pin: C01 |
| §9.7, line 5044: Hasse and Ramanujan–Petersson give `|a_p| < p + 1` (the folder's change against `main`) | p = 2, 3, 5, 7 | 2√p = 2.83, 3.46, 4.47, 5.29 against p + 1 = 3, 4, 6, 8; `(√p − 1)² > 0` for p > 1 | strict for every prime |
| EllipticCurves §3.4 at this head against the use | Ẽ/𝔽_p at good p | §3.4 (README line 949): `a_q² ≤ 4q`, `a_q = q + 1 − #E(𝔽_q)`; real form follows | covers the use |
| AutomorphicGaloisRepresentations §4.2 at this head | F = ℚ, w = 0 | `|t_v| ≤ 2 q_v^((w+1)/2)` gives `|a_p| ≤ 2√p` | covers the use |

The rows of the previous review for untouched statements stand as in the previous review, of `1fc077c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.7 (line 5044) | EllipticCurves §3.4 | yes, at this head (heading "3.4 The Hasse bound") | yes: `a_q² ≤ 4q` for elliptic E/𝔽_q | the README of EllipticCurves is unchanged since `1fc077c` |
| §9.7 *Needs:* (line 5052) | EllipticCurves §3.4 | yes | yes | §3.4's *Needs:* §§1.3, 1.8, 1.12, 3.1, 3.2, Layers 0, 0.5 |
| §9.7 (lines 5044, 5052) | AutomorphicGaloisRepresentations §4.2 | yes, heading "4.2 Hilbert Ramanujan–Petersson" | yes, at F = ℚ, weight two | its README changed in five other places since `1fc077c`, none in §4.2 |

- Change since `1fc077c`: `PROGRESS.md` (+7) and `STATUS.md` (38 lines), both generated and equal to `main`'s; README and `Suggested.lean` byte-identical. Against `main`: 4 lines of the README (§9.7), 0 headings and 0 Lean declarations removed or added; no layer, item or id removed.
- Library declarations opened at the pin: 4 in Tau Ceti `CanonicalHeight/Rational.lean` (`canonicalHeightRat`, `canonicalHeightRat_one_tmul`, `eq_canonicalHeightRat_iff`, `canonicalHeightRat_exists_unique`), 1 in `HasseBound.lean` (`WeierstrassCurve.hasse_bound`).
- Cross-roadmap citations resolved: 2 (EllipticCurves §3.4, AutomorphicGaloisRepresentations §4.2), both at this head.
- Source locators checked against the text: 0. No target of the seeded sample (1.4, 2.9, 3.8, 6.47, 6.77, 7.35, 7.74, 7.95, 7.106, 7.109, 8.8, 8.12, 8.14, 9.4, 9.14) lies in a changed passage, and the changed files carry no source locator.
- Overlap check: read GrossZagierAndArithmeticHeightsPartII, MetaplecticAutomorphicForms, RankOneConverse, HeegnerPointEulerSystems; nothing shared in the changed text. The other open pull request that changes this folder merges cleanly with this one; no cited id is dropped or defined only by an open revision.
- Automatic checks at this head all pass. Dependency check: `depcheck: 24 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. `Suggested.lean` elaborates with `sorry` (line 43) as the only warning.
- Changes outside the folder against `main`: 92 files, 87 READMEs and 5 `Suggested.lean` files, each in a folder the pull request carries as its own.
- Pull request text: "Citations elsewhere that name a single section's title or object now name that section" describes this folder's change. No section, headline or declaration of this folder is removed and no supplier is added or dropped. "against `main` it changes 87 READMEs" holds for the READMEs; the five Lean files (docstring citations, described per folder) belong to the other folders' reviews. The pull request's head has moved past `279a23c` since; the later commits change no file of this folder, of EllipticCurves or of AutomorphicGaloisRepresentations.

Source independence: changed passages only; the 45 changed lines are generated status text with no source locator, so 0 passages were compared with 0 sources, none shared. Largest share gz86, 158 of 467 linked locators. Contents not compared, because no layer is added, removed or reordered.

Research link: the roadmap builds the Gross–Zagier formula on modular curves (Gross–Zagier 1986) and on quaternionic Shimura curves (Yuan–Zhang–Zhang 2013), the explicit forms of Cai–Shu–Tian 2014, and the weight-two anticyclotomic p-adic formulas of Bertolini–Darmon–Prasanna 2013 and Brooks 2015 used by Jetchev–Skinner–Wan 2015; this rests on the README's summary and references.

## Not verifiable

- C01 was not confirmed by elaboration: the object file of the Tau Ceti module `CanonicalHeight/Rational` is not built on the review host; the two statements were compared as text.

## Source issues

- none

## For the human reviewers

- none
