# Review of GrossZagierAndArithmeticHeights (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. The change repoints the Hasse-bound citation of §9.7 (in its text and in its *Needs:* line) from EllipticCurves Layer 3 to EllipticCurves §3.4. That section is the Hasse bound in the sectioning of EllipticCurves that this same pull request makes, and it states what §9.7 uses. The AutomorphicGaloisRepresentations §4.2 citation on the same lines still resolves to the Hilbert Ramanujan–Petersson bound. No layer, item or id is removed, the folder's `Suggested.lean` is unchanged and elaborates, and the dependency check is clean. There are no findings, no small corrections and one format note on untouched text. Nothing is left for a human to decide.

## N01 — Untouched text: §7 (line 2845) writes `SerreTate.homCriterion` in code font, but it is a name AbelianSchemesAndArithmeticModuli A4.10 proposes in prose; nothing at the pins declares it

A reader who searches the pinned libraries for it finds nothing. Writing "the Hom criterion of AbelianSchemesAndArithmeticModuli A4.10" without code font would make clear that it is not a declaration. This is untouched text that the change does not affect, so it is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §9.7, changed line 5044: Hasse and Ramanujan–Petersson give `|a_p| < p + 1` | p = 2, 3, 5, 7; p = 1 (excluded) | 2√p = 2.83, 3.46, 4.47, 5.29 against p + 1 = 3, 4, 6, 8; at p = 1 equality 2 = 2 | strict for every prime; README already notes p = 1 |
| EllipticCurves §3.4 (cited) against the use | Ẽ/𝔽_p at good p; 𝔽₂ edge curve y² + y = x³ + x + 1 | §3.4: `a_q² ≤ 4q` for elliptic E/𝔽_q; edge curve: 1 point, a = 2, a² = 4 ≤ 8 | covers the use on the reduction |
| Tau Ceti `WeierstrassCurve.hasse_bound` (named on line 5044) | statement at the pin | `(#E(𝔽_q) − (q + 1))² ≤ 4q`, elliptic W over a finite field; same as `|a_q| ≤ 2√q` | exists, matches |
| §9.7, changed line 5052: *Needs:* EllipticCurves §3.4 | build order | §3.4's own *Needs:* §§1.3, 1.8, 3.1, 3.2 bring the finiteness and the trace that the Outline uses for `1 + p − a_p = #Ẽ(𝔽_p)` | build order holds |
| AutomorphicGaloisRepresentations §4.2 (same lines, wording unchanged) | F = ℚ, weight two | §4.2: `|t_v| ≤ 2 q_v^((w+1)/2)` at unramified v; Hecke normalisation w = 0 gives `|a_p| ≤ 2√p` | covers the use; heading the same at head and main |
| §9.7 Outline, p ≥ 7 bound (context) | p = 5, 7 | `p + 1 + 2√p < 2p` iff `(√p − 1)² > 2` iff p > 5.83; p = 7: 13.29 < 14; p = 5: 10.47, so #Ẽ ∈ {5, 10} | agrees with text |
| §9.7 Consequences, p = 5 example (context) | y² = x³ + 3x over 𝔽₅ | counts 1, 2, 2, 2, 2 plus ∞ = 10; `4a³ = 108 ≡ 3 ≠ 0`; a₅ = −4, E₅ = 2, v₅ = 0 | agrees |
| §9.7 Consequences, 11a1 (context) | p = 5, 23 | a₅ = 1, E₅ = 1; a₂₃ = −1, E = 25/23, v = −1; −19 ≡ 1 mod 5, −19 ≡ 4 = 2² mod 23 | agrees |
| §9.7 locators (context) | jsw §5.1.5 Prop 5.1.6; brooks §8.6 Prop 8.12 | jsw lines 1357–1372, printed p. 34: Brooks's formula with the factor `((1 + p − a_p)/p)²`; brooks lines 2097–2108, printed p. 4239: weight 2, infinity type (1, 1), factor as in Outline | both locators correct |
| `canonicalHeightRat_exists_unique` (unchanged headline) | elaborated signature; rank-zero E(K) | binders K, Field, AdmissibleAbsValues, DecidableEq, W, IsElliptic; rank 0: `ℚ ⊗ E(K) = 0`, ĥ = 0 on torsion, unique q = 0 | consistent with §0.2 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.7 (line 5044) | EllipticCurves §3.4 | yes, at this head (heading "3.4 The Hasse bound"; added by this pull request's sectioning of EllipticCurves Layer 3) | yes: `a_q² ≤ 4q` for elliptic E/𝔽_q, the real form stated as following | on main Layer 3 has no numbered sections; the two changes merge together |
| §9.7 (line 5044) | Tau Ceti `WeierstrassCurve.hasse_bound` | yes, `HasseBound.lean` | yes | point-count form |
| §9.7 *Needs:* (line 5052) | EllipticCurves §3.4 | yes | yes | §3.4's *Needs:* reaches §§3.1–3.2 |
| §9.7 *Needs:* (line 5052) | AutomorphicGaloisRepresentations §4.2 | yes, at head and on main | yes, at F = ℚ, weight two | the citation's wording is unchanged |

- Merge-base comparison: 0 headings removed or added, 0 Lean declarations changed; the two changed lines alter only a supplier locator. No layer, item or id removed. The citation tool reports 0 overlap ids dropped, and the other open pull request touching this folder merges cleanly with this one.
- Overlap check: read GrossZagierAndArithmeticHeightsPartII, MetaplecticAutomorphicForms, RankOneConverse and HeegnerPointEulerSystems (scope sections). None owns anything in the changed text. The Hasse bound is owned by EllipticCurves, and RankOneConverse cites it there as well.
- Library declarations opened at the pin: Tau Ceti `HasseBound.lean` (`frobeniusTrace_sq_le_four_mul_card`, `abs_frobeniusTrace_le_two_mul_sqrt_card`, `hasse_bound`).
- Cross-roadmap citations resolved: EllipticCurves §3.4 (head and main), AutomorphicGaloisRepresentations §4.2 (head and main), and AbelianSchemesAndArithmeticModuli A4.10 (main, for N01).
- Source locators checked against the text: 2 (jsw Prop 5.1.6, brooks Prop 8.12). No target of the seeded sample falls in the changed or affected text: §9.7 is not among them.
- Automatic checks at this head all pass. Dependency check: `depcheck: 35 roadmaps, 182 edges, 0 problem(s)`. `Suggested.lean` elaborates with `sorry` as the only warning.
- Changes outside the folder: 87 files changed against `main`, exactly the README of each folder the pull request carries as its own; nothing else.
- Pull request text: the description's sentence "Citations elsewhere that name a single section's title or object now name that section" describes this folder's change. Its "against `main` it changes 87 READMEs" matches the head.

Source independence: changed passages only; 2 changed lines compared with 2 sources (jsw, brooks, the locators of their section). They carry supplier locators and no source wording. The largest share is gz86, 156 of 467 linked locators. Contents were not compared, because no layer is added, removed or reordered.

Research link: the roadmap builds the Gross–Zagier formula on modular curves (Gross–Zagier 1986) and on quaternionic Shimura curves (Yuan–Zhang–Zhang 2013), the explicit forms of Cai–Shu–Tian 2014, and the weight-two anticyclotomic p-adic formulas of Bertolini–Darmon–Prasanna 2013 and Brooks 2015 used by Jetchev–Skinner–Wan 2015. This rests on the README's summary and its references.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes no file outside the roadmap folder under review, which keeps one roadmap's change from editing another roadmap unreviewed, reports the pull request's 86 other changed READMEs when it is run on this folder alone. Each lies in a folder that this pull request carries as its own, with a review of its own, and the changed files match those folders exactly.

## Source issues

- **Misprint** in jsw at §5.1.5, after Proposition 5.1.6, p. 34: in the relation between the projected Heegner point and Brooks's point, the source gives the Heegner point the level superscript N⁻,N⁻; it should be N⁺,N⁻, as on the following line; affects nothing.

## For the human reviewers

- none
