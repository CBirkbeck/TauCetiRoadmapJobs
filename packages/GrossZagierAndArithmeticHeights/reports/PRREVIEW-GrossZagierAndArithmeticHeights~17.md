# Review of GrossZagierAndArithmeticHeights (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. The change repoints the Hasse-bound citation of §9.7 (in its text and in its *Needs:* line) from EllipticCurves Layer 3 to EllipticCurves §3.4. I checked that §3.4 at this head (the Hasse bound, in the sectioning of EllipticCurves this pull request makes) states what §9.7 uses, that the AutomorphicGaloisRepresentations §4.2 citation on the same lines still resolves, that no layer, item or id is removed, that `Suggested.lean` is unchanged and elaborates, and that the dependency check is clean. There are no findings, no small corrections and one format note on untouched text. Nothing is left for a human to decide.

The previous review had no findings to repair; its one format note (below) concerns untouched text and stands as it was.

## N01 — Untouched text: §7 (line 2845, and the *Needs:* line 2868 and the contract row at line 5431) writes `SerreTate.homCriterion` in code font, but nothing at the pins declares it

It is a name AbelianSchemesAndArithmeticModuli A4.10 proposes in prose, so a reader who searches the pinned libraries for it finds nothing. Writing "the Hom criterion of AbelianSchemesAndArithmeticModuli A4.10" without code font would make clear that it is not a declaration. This is untouched text the change does not affect, so it is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §9.7, changed line 5044: Hasse and Ramanujan–Petersson give `|a_p| < p + 1` | p = 2, 3, 5, 7; p = 1 (excluded) | 2√p = 2.83, 3.46, 4.47, 5.29 against p + 1 = 3, 4, 6, 8; `(√p − 1)² > 0` for p > 1; p = 1 gives 2 = 2 | strict for every prime |
| EllipticCurves §3.4 at this head (cited) against the use | Ẽ/𝔽_p at good p | §3.4: integer inequality `a_q² ≤ 4q` with `a_q = q + 1 − #E(𝔽_q)`, real form `|a_q| ≤ 2√q` stated as following | covers the use on the reduction |
| Tau Ceti `WeierstrassCurve.hasse_bound` (named on line 5044) | statement at the pin | `(#W.Point − (q + 1))² ≤ 4q`, W elliptic over a finite field; with `abs_frobeniusTrace_le_two_mul_sqrt_card`: `|a_q| ≤ 2√q` | exists, matches |
| §9.7, changed line 5052: *Needs:* EllipticCurves §3.4 | build order | §3.4's *Needs:* at this head: §§1.3, 1.8, 1.12, 3.1, 3.2, Layers 0, 0.5; §3.1 finiteness and §3.2 trace give `1 + p − a_p = #Ẽ(𝔽_p)` | build order holds; all five sections exist |
| AutomorphicGaloisRepresentations §4.2 (same lines, wording unchanged) | F = ℚ, parallel weight two, w = 0 | §4.2: `|t_v| ≤ 2 q_v^((w+1)/2)`; w = 0, q_v = p gives `|a_p| ≤ 2√p` at every embedding | covers the use; same heading at head and on main |
| §9.7 Outline, p ≥ 7 dichotomy (context) | p = 5, 7 | `p + 1 + 2√p < 2p` iff `(√p − 1)² > 2`; p = 7: 13.29 < 14; p = 5: 10.47 ≥ 10, so #Ẽ ∈ {5, 10} | agrees with text |
| §9.7 Consequences, p = 5 example (context) | y² = x³ + 3x over 𝔽₅ | right sides 0, 4, 4, 1, 1 for x = 0..4: counts 1, 2, 2, 2, 2, plus ∞ = 10; a₅ = −4, E₅ = 10/5 = 2 | agrees |
| §9.7 Consequences, 11a1 (context) | p = 5, 23 | a₅ = 1: E₅ = 5/5 = 1; a₂₃ = −1: 25/23, valuation −1; −19 ≡ 4 = 2² mod 23 | agrees |
| §9.7 locators (context) | jsw §5.1.5, Prop. 5.1.6; brooks §8.6, Prop. 8.12 | jsw lines 1357–1372, printed p. 34: factor `((1 + p − a_p)/p)²`; brooks lines 2097–2108, printed p. 4239: weight 2, infinity type (1, 1), factor `(1 − χ⁻¹(p̄)a_p + χ⁻²(p̄)ε_f(p)p)²` | both locators correct |
| `canonicalHeightRat_exists_unique` (unchanged headline) | elaborated signature; rank zero | binders K, Field, AdmissibleAbsValues, DecidableEq, W, IsElliptic, none dropped; rank 0: `ℚ ⊗ E(K) = 0`, ĥ = 0 on torsion, unique q = 0 | consistent with the README |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.7 (line 5044) | EllipticCurves §3.4 | yes, at this head (heading "3.4 The Hasse bound", added by this pull request's sectioning of EllipticCurves Layer 3) | yes: `a_q² ≤ 4q` for elliptic E/𝔽_q, the real form stated as following | on main Layer 3 has no numbered sections; the two changes merge together |
| §9.7 (line 5044) | Tau Ceti `WeierstrassCurve.hasse_bound` | yes, `TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.lean` | yes | point-count form |
| §9.7 *Needs:* (line 5052) | EllipticCurves §3.4 | yes | yes | §3.4's own *Needs:* reaches §§3.1–3.2 |
| §9.7 *Needs:* (line 5052) | AutomorphicGaloisRepresentations §4.2 | yes, at head and on main | yes, at F = ℚ, weight two | the citation's wording is unchanged |

- Merge-base comparison: 0 headings removed or added, 0 Lean declarations changed; the two changed lines alter only a supplier locator. No layer, item or id is removed. Since the head the previous review read, this folder is unchanged; EllipticCurves §3.4 gained §1.12 in its *Needs:* line, which changes nothing §9.7 uses.
- Overlap check: read GrossZagierAndArithmeticHeightsPartII, MetaplecticAutomorphicForms, RankOneConverse, HeegnerPointEulerSystems (scope sections); nothing shared in the changed text. The Hasse bound is owned by EllipticCurves; RankOneConverse cites it there too. The other open pull request touching this folder merges cleanly with this one; no cited id is dropped by an open pull request.
- Library declarations opened at the pin: 3, in Tau Ceti `HasseBound.lean` (`frobeniusTrace_sq_le_four_mul_card`, `abs_frobeniusTrace_le_two_mul_sqrt_card`, `hasse_bound`).
- Cross-roadmap citations resolved: 3 (EllipticCurves §3.4 at head and main, AutomorphicGaloisRepresentations §4.2 at head and main, AbelianSchemesAndArithmeticModuli A4.10 for N01). The remaining EllipticCurves Layer 3 citations (Layer 9 Dependencies, the supplier contract) are layer citations and still resolve.
- Source locators checked against the text: 2 (jsw Prop. 5.1.6, brooks Prop. 8.12). No target of the seeded sample falls in the changed or affected text (§9.7 is not among them), and the README flags no locator as unverified in it.
- Automatic checks at this head all pass. Dependency check output: `depcheck: 29 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line. `Suggested.lean` elaborates with `sorry` (line 43) as the only warning.
- Changes outside the folder: 87 files changed against `main`, each the README of a folder the pull request carries as its own; nothing else.
- Pull request text: "Citations elsewhere that name a single section's title or object now name that section" describes this folder's change; "against `main` it changes 87 READMEs" matches the head (87 files, all READMEs). No section, headline or declaration of this folder is removed, and no supplier is added or dropped, so nothing is left unstated.

Source independence: changed passages only; 2 changed lines compared with 2 sources (jsw, brooks, at the locators of their section), none shared: the lines carry supplier locators and no source wording. Largest share gz86, 158 of 467 linked locators. Contents not compared, because no layer is added, removed or reordered.

Research link: the roadmap builds the Gross–Zagier formula on modular curves (Gross–Zagier 1986) and on quaternionic Shimura curves (Yuan–Zhang–Zhang 2013), the explicit forms of Cai–Shu–Tian 2014, and the weight-two anticyclotomic p-adic formulas of Bertolini–Darmon–Prasanna 2013 and Brooks 2015 used by Jetchev–Skinner–Wan 2015; this rests on the README's summary and references.

## Not verifiable

- none

## Source issues

- **Misprint** in jsw at §5.1.5, after Proposition 5.1.6, p. 34: in the relation between the projected Heegner point and Brooks's point, the source gives the Heegner point the level superscript N⁻,N⁻; it should be N⁺,N⁻, as on the following line; affects nothing.

## For the human reviewers

- none
