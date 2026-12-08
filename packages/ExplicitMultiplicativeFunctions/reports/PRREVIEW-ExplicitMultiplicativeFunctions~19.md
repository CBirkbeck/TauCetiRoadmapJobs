# Review of ExplicitMultiplicativeFunctions (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 109 changed lines since `7d85c93`. The change replaces the five supplier gaps on ExplicitPrimeCounting with citations of that roadmap's new §§1.8, 3.9, 3.10, 4.8 and 4.9, which this same pull request adds. Each of the five contract bullets agrees with the section it now cites. The bounds were recomputed where computation reaches: RamarePsiRange and the `√x` bound up to `10⁸`, Axler's two-sided bound with its sharp threshold `46 909 074`, and the bound of §4.8 against Vanlalngaia's Theorem 9 and up to `10⁸`. No finding; one small correction and two format notes, two of the three about untouched text; nothing is left for a human to decide.

## C01 — Untouched text: `Suggested.lean`, docstring of `abs_moebiusSum_le_ramare`, line 161: five prime-estimate hypotheses, four sections cited

The docstring lists five prime estimates and cites ExplicitPrimeCounting §§3.2, 3.3, 6.1 and 4.2 for them. The second, `|ψ(x) − x| ≤ 0.8 √x` on `[1500, 10¹⁰]` (the hypothesis `hψ₂`), now has its own supplier, *RamarePsiRange* of ExplicitPrimeCounting §1.8, which README 1.5 names for it after this change. A reader matching `hψ₂` to a section finds none. Adding §1.8 to the parenthesis would fix it (for example "§§3.2, 1.8, 3.3, 6.1, 4.2", in the order of the estimates). This is a separate pull request's matter; it does not block.

## N01 — The new §1.8 bullet of the ExplicitPrimeCounting contract cites `` `ramare2013aa` lines 205–207 `` (README line 4303)

Those are line numbers of a text extraction, which a reader holding the article cannot resolve. The equation numbers `(4.1)–(4.2)` beside them are the source's own locator and suffice: drop "lines 205–207".

## N02 — Untouched text: Conventions, README lines 139–140, admit "a line of the cited text" as a locator

The README uses about 120 such locators (for example 1.5, line 1035, "`ramare2013aa` lines 50–51"). They are worth replacing by theorem, equation or printed-page locators in a separate pull request.

## What was checked

- Automatic checks on this head: all passed. The dependency check reports `depcheck: 48 roadmaps, 182 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. `Suggested.lean` (unchanged by the pull request) elaborates with exactly 16 `declaration uses sorry` warnings and nothing else.
- Earlier findings: the previous review (of the pull request that added this roadmap) left no finding open.
- The README at the merge base against the head: no layer, item or heading removed, renumbered or retitled. The five removed paragraphs are the gap contracts, now restated word for word as the contract bullets for §§1.8, 3.9, 3.10, 4.8 and 4.9.
- No other roadmap, on `main` or in this head, still names the five gap slugs. None of the four other open revisions of ExplicitPrimeCounting adds a §1.8, §3.9, §3.10, §4.8 or §4.9, so the new ids do not collide.
- Not verifiable: the uncertified sources behind three of the moved statements (Axler 2018, Proposition 5.1; Johnston–Leong–Tudzi, Lemma A.5; Ramaré–Zuniga Alterman, (12)–(16)). The seeded sample outside 1.4 and 8.1 falls outside the change.

## Verified sound

### Adversarial table

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| Contract §1.8, *RamarePsiRange*: `|ψ(x) − x| ≤ 0.8√x` on `[1500, 10¹⁰]` | every step of `ψ` on `[1500, 10⁸]`; `x → 1423⁻` | sup `0.75090` (at `36 917 099`); at `1423⁻`: `ψ = 1392.6998`, ratio `0.80324 > 0.8`, so the start `1500` is needed | sound; agrees with ExplicitPrimeCounting §1.8 | — |
| Contract §1.8, `|ψ(x) − x| ≤ √x` on `[8, 10¹⁰]` | every step on `[8, 10⁸]` | sup `0.95518` at `x → 11⁻` (`ψ = log 2520`); ExplicitPrimeCounting §1.8 gives it under `ButheVerified` to `10¹⁹` | sound | — |
| Contract §3.9, three relative bounds | `x = 10⁸`; `b = 21`; `x = 10¹⁹` | `|ψ − x|/x = 1.757·10⁻⁵ ≤ 8·10⁻⁵` at `10⁸`; `0.94 e^{−10.5} = 2.588426·10⁻⁵`; route total `8.8195·10⁻⁷ < 9·10⁻⁷` at `10¹⁹` | sound; agrees with §3.9 (`<` there, `≤` here) | — |
| Contract §3.10, `B_β x/log^β x` from `e²⁰` | `L = 21`, row `ε(20) = 4.26760·10⁻⁵` | `β = 1, 2, 3`: `8.96212·10⁻⁴`, `0.0188205`, `0.395229`, each below `B_β` | sound; same constants in §3.10 | — |
| Contract §4.8, `|r(x) − (ψ(x) − x)/x| ≤ 0.05/√x + 1.75·10⁻¹²`, `x ≥ 394 385` | Vanlalngaia Thm 9, second part; every step on `[394 385, 10⁸]` | `0.047/√x + 1.884/x ≤ 0.05/√x` iff `x ≥ 394 384`; sup of `|r − (ψ−x)/x|·√x` is `0.02501` | sound | — |
| Contract §4.9, Axler's two-sided bound | `E + η_A` on `[2, 10⁸]`; `E − η_A` on `[46 909 074, 10⁸]`; primes below | min `E + η_A = 1.22·10⁻⁵ > 0`; max `E − η_A ≤ −8.9·10⁻¹⁰`; `E(p) > η_A(p)` at `p = 46 909 073`: threshold sharp | sound | — |
| 1.5, `ε₅ = 0.000213` from `10⁸` via §1.8 | `t = 10⁸` | `0.8√t ≤ 8·10⁻⁵ t` iff `t ≥ 10⁸`; `8·10⁻⁵ ≤ 2.13·10⁻⁴`; `0.8√y = 1481.662` against `0.0065 y/log y = 1481.662` at `3 430 190` | sound | — |
| 1.10, Check of the `R₂*` ratio at `X = 2.1·10¹⁰` | `y = 144 913.8` | `2.732·10⁻⁴`, `4.416·10⁻⁶`, `1.542·10⁻⁴`; with §4.2's input `2.627·10⁻³` | sound | — |
| 1.4 (sample), Theorem A.1 under §3.10 | `x = 10⁶`; El Marraki ratio | `2.9189·10⁶/log²10⁶ = 15 292.7`; `362.7/2.9189 = 124.26` | sound | — |
| 8.1 (sample), Axler's refinement under §4.9 | `x = 46 909 074` | `η_A log³x = 0.060615`; `(η_A + 1/(x−1)) log³x = 0.060732`, the README's `0.0607` | sound | — |

- Source locators checked against the text: 2 (`ramare2013aa` (4.1)–(4.2), line 205–207; `vanlalngaia2017` Theorem 9, line 190–195, read through the digit encoding of the extraction).
- Supplier sections opened at this head: ExplicitPrimeCounting §§1.8, 3.9, 3.10, 4.2, 4.8, 4.9 and the *BKLNWPsiTable* row `ε(40) = 1.93378·10⁻⁸` of §3.1. §§1.3, 1.6, 3.2, 3.3, 4.3, 5.3, 6.1, 6.3 and 7.4 change only in gap tokens and line wrapping.
- Cross-roadmap citations resolved: 10 changed citations of ExplicitPrimeCounting, all at this head. No leftover gap slug in any roadmap.
- Lean: `Suggested.lean` unchanged; elaboration gives 16 `sorry` warnings (lines 166, 198, 205, 210, 220, 235, 256, 274, 291, 314, 332, 358, 369, 385, 400, 411) and nothing else.
- Downstream use: `abs_moebiusSum_le_ramare`, 5 prime clauses: `hψ₁` → ExplicitPrimeCounting §3.2; `hψ₂` → §1.8 *RamarePsiRange*; `hψ₃` → §3.3; `hψ₄` → §6.1; `hψ₅` → §4.2.
- Downstream use: `mertens_product_axler` / `mertens_product_dusart`, 2 clauses: `hB`/`hA` (lower half) → ExplicitPrimeCounting §4.9; `hD` → §4.3, row `(0.19992, 2 278 383)`.
- Overlap check: read ExplicitPrimeCounting (main, this head, open revisions #4172, #4186, #4189, #4349), ExplicitNumberFields, ExplicitZetaBounds. The five estimates are shared, and their owner is ExplicitPrimeCounting (new §§1.8, 3.9, 3.10, 4.8, 4.9); nothing else is shared.
- Source independence: changed passages only; 7 passages compared with 2 sources (`ramare2013aa`, `vanlalngaia2017`), sharing nothing but forced formulas; the other three sources of the changed passages are uncertified. Largest share `ramare2015mc`, 34 of 417 source citations. Arrangement not compared (no layer added, removed or reordered).
- Research link: Layers 1.5 and 1.10 are Ramaré's transfer (Ramaré 2013, Theorem 1.1) and its sharpening (Ramaré–Zuniga Alterman 2025), explicit bounds for `M(x)` used toward class-number bounds (README summary). The changed inputs are Ramaré 2013 (4.1)–(4.2), Vanlalngaia 2017 Theorem 9 and Axler 2018 Proposition 5.1. This rests on the README and `ramare2013aa` §4.

## Not verifiable

- `axler2018` Propositions 5.1, 6.1 (arXiv) and 7, 9 (print): uncertified, not read; §4.9's statement was checked numerically on `[2, 10⁸]` instead.
- `johnstonLeongTudzi2024` Lemma A.5, Theorem A.1 and Table 1: uncertified, not read.
- `ramareZunigaAlterman2025` (12)–(16): uncertified, not read.
- Seeded sample 0.2, 2.1, 2.2, 2.4, 3.1, 5.3, 6.3, 7.4, 7.5, 7.6, 7.8, 7.9, 9.3a: outside the change, not re-checked. In 1.4 and 8.1 the changed sentences cite only the uncertified sources above.
- `vanlalngaia2017`: the cached extraction encodes digits as letters (`a`–`i` for 1–9, `]` for 0). Theorem 9 was read through that mapping; it agrees with Corollary 1 (`1/log³x` from `24 284`), decoded the same way.

## Source issues

- none

## For the human reviewers

- none
