# Review of ExplicitMultiplicativeFunctions (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 109 changed lines since `7d85c93`. The folder is unchanged since the head the previous review read; the change replaces five supplier gaps on ExplicitPrimeCounting by citations of that roadmap's §§1.8, 3.9, 3.10, 4.8 and 4.9, which this pull request adds. Each of the five new contract bullets was read against the section it cites at this head, and the bounds were recomputed where computation reaches (every step of `ψ` and of `Σ 1/p` up to `10⁷`, the constants of §§3.9 and 3.10, Vanlalngaia's threshold). No finding; one small correction and two format notes, two of the three about untouched text; nothing is left for a human to decide.

## C01 — Untouched text: `Suggested.lean`, docstring of `abs_moebiusSum_le_ramare` (line 161): five prime estimates listed, four supplier sections cited

The docstring cites ExplicitPrimeCounting §§3.2, 3.3, 6.1 and 4.2 for five estimates. The second, `|ψ(x) − x| ≤ 0.8 √x` on `[1500, 10¹⁰]`, is the proposition *RamarePsiRange* of ExplicitPrimeCounting §1.8, which README 1.5 now names for it; a reader matching the hypothesis to a section finds none in the docstring. Adding §1.8 to the parenthesis (for example "§§3.2, 1.8, 3.3, 6.1, 4.2", in the order of the estimates) would fix it, in a separate pull request. It does not block.

## N01 — The §1.8 bullet of the ExplicitPrimeCounting contract cites `` `ramare2013aa` lines 205–207 `` (README line 4303)

Line numbers of a text extraction are not a locator a reader of the article can resolve. The equation numbers `(4.1)–(4.2)` beside them are the source's own and suffice: drop "lines 205–207".

## N02 — Untouched text: Conventions (README lines 139–140) admit "a line of the cited text" as a locator

About 120 locators of that kind remain (for example 1.5, line 1035, "`ramare2013aa` lines 50–51"); they are worth replacing by theorem, equation or printed-page locators in a separate pull request.

## What was checked

- Automatic checks on this head: all passed. The dependency check prints `depcheck: 48 roadmaps, 182 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. `Suggested.lean` (unchanged by the pull request) elaborates with 16 `declaration uses sorry` warnings and nothing else.
- Earlier findings: the previous review, of an earlier head of this pull request, had no finding; its small correction and two format notes are repeated above, the text being unchanged (the head moved only in AnalyticNumberTheoryPartI).
- The README at the merge base against the head: no layer, item or heading removed, renumbered or retitled. The five removed paragraphs are the gap contracts; their statements stand in the contract bullets for §§1.8, 3.9, 3.10, 4.8 and 4.9. The one remaining gap, on ExplicitZetaBounds for the bounds on `1/ζ` of Layer 1.9, is untouched and declared.
- The pull request's title and description agree with the change to this folder: a revision, gap declarations replaced by citations, ExplicitPrimeCounting §§1.8, 3.9, 3.10, 4.8–4.10 listed as new, no Lean change here.
- No roadmap at this head still names the five removed gap slugs. `main`'s ExplicitPrimeCounting has no §1.8, §3.9, §3.10, §4.8 or §4.9, and no other open pull request changes this roadmap or drops an id it cites.
- Not verifiable: the uncertified sources behind three of the moved statements (below). Of the seeded sample only 1.5 and 1.8 fall in the change.

## Verified sound

### Adversarial table

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| Contract §1.8, *RamarePsiRange*: `|ψ(x) − x| ≤ 0.8√x` on `[1500, 10¹⁰]` | every step of `ψ` on `[1500, 10⁷]`; `x → 1423⁻` | sup `0.71511` (at `19 373`); at `1423⁻`: `ψ = 1392.6998`, ratio `0.80323 > 0.8`, so a start below `1423` fails | sound; same statement in ExplicitPrimeCounting §1.8 | — |
| Contract §1.8, `|ψ(x) − x| ≤ √x` on `[8, 10¹⁰]` | every step on `[8, 10⁷]` | sup `0.95518` as `x → 11⁻` (`ψ = log 2520 = 7.832`); supplier proves it under `ButheVerified` to `10¹⁹` | sound | — |
| Contract §3.9, three relative bounds | `x = 10⁸`; `b = 21`; `x = 10¹⁹` | `0.8√x = 8·10⁻⁵ x` exactly at `10⁸`; `0.94 e^{−10.5} = 2.588426·10⁻⁵ ≤ 2.58843·10⁻⁵`; route total `8.8195·10⁻⁷ < 9·10⁻⁷` | sound; supplier has `<` in the third, the contract `≤` (weaker) | — |
| Contract §3.10, `B_β x/log^β x` from `e²⁰` | `L = 21`, row `ε(20) = 4.26760·10⁻⁵` | `β = 1, 2, 3`: `8.96212·10⁻⁴`, `0.0188205`, `0.395229`, below `8.96237·10⁻⁴`, `0.0188209`, `0.395239` | sound; same constants in §3.10 | — |
| Contract §4.8, `|r(x) − (ψ(x) − x)/x| ≤ 0.05/√x + 1.75·10⁻¹²`, `x ≥ 394 385` | Vanlalngaia Thm 9, second part; steps on `[394 385, 10⁷]` | `0.047/√x + 1.884/x ≤ 0.05/√x` iff `x ≥ (1.884/0.003)² = 394 384`; sup of `|r − (ψ−x)/x|·√x` is `0.01915` | sound | — |
| Contract §4.9, Axler's two-sided bound | `E + η_A` at every left limit on `(2, 10⁷]`; `x = 46 909 074` | min `E + η_A = 2.35·10⁻⁵ > 0`; `η_A log³x = 0.060615` at `46 909 074`; `0.15/3 = 1/20`, `0.15·5/4 = 3/16` | sound to `10⁷`; upper half from `46 909 074` rests on the supplier's range proposition | — |
| 1.5 (sample), the instance: `ε₅ = 0.000213` from `10⁸` via §1.8; `ρ₄` | `t = 10⁸`; `y = 3 430 190`; `D = 2.3104·10¹²` | `0.8√t ≤ 8·10⁻⁵ t` iff `t ≥ 10⁸`, and `8·10⁻⁵ ≤ 2.13·10⁻⁴`; `0.8√y = 1481.6618 ≤ 0.0065 y/log y = 1481.6619`; `ρ₄ = 0.0049231` | sound | — |
| 1.8 (sample), inputs §§1.3, 3.9 | `x = 10¹⁹` | `0.94√x/x = 2.97·10⁻¹⁰` at `10¹⁹`; §3.9's `9·10⁻⁷/log x = 2.06·10⁻⁸` beyond; both sections exist with these statements | sound | — |
| 1.4, Theorem A.1 under §3.10 | `x = 10⁶`; El Marraki ratio | `2.9189·10⁶/log² 10⁶ = 15 292.7 < 10⁶`; `362.7/2.9189 = 124.26` | sound | — |
| 8.1, Axler's refinement under §4.9 | `x = 46 909 074` | `(η_A + 1/(x−1)) log³x = 0.060732`, the README's `0.0607` | sound | — |

- Source locators checked against the text: 2 (`ramare2013aa` (4.1)–(4.2), lines 205–207; `vanlalngaia2017` Theorem 9, lines 190–195, read through the letter encoding of digits in the extraction).
- Supplier sections opened at this head: ExplicitPrimeCounting §§1.8, 3.9, 3.10, 4.8, 4.9, with the headings of §§1.3, 3.1, 4.2, 4.3 and 6.1.
- Cross-roadmap citations resolved: the 10 changed citation sites of ExplicitPrimeCounting, all at this head; no leftover gap slug.
- Lean: `Suggested.lean` unchanged; 16 `sorry` warnings (lines 166, 198, 205, 210, 220, 235, 256, 274, 291, 314, 332, 358, 369, 385, 400, 411), nothing else. No signature was changed, so the elaborated signatures were not compared again.
- Downstream use: `abs_moebiusSum_le_ramare`, 5 prime clauses: `ψ ≤ 1.04x` → ExplicitPrimeCounting §3.2; `0.8√x` on `[1500, 10¹⁰]` → §1.8 *RamarePsiRange*; `0.0065 x/log x` → §3.3; `0.000213 x` → §6.1; `0.0067/log x` → §4.2.
- Downstream use: `mertens_product_dusart`, 2 clauses: lower inequality `E ≥ −η_A` → ExplicitPrimeCounting §4.9; the row `(0.19992, 2 278 383)` → §4.3.
- Overlap check: read ExplicitPrimeCounting (main and this head), ExplicitNumberFields, ExplicitZetaBounds; the five prime estimates are shared with ExplicitPrimeCounting, which owns them (§§1.8, 3.9, 3.10, 4.8, 4.9); nothing else shared.
- Source independence: changed passages only; 7 passages compared with 2 sources (`ramare2013aa`, `vanlalngaia2017`), none shared beyond forced formulas; the three other sources of the changed passages are uncertified and unread; largest share `ramare2015mc`, 34 of 417 source citations (count of the previous round, text unchanged); arrangement not compared (no layer added, removed or reordered).
- Research link: Layers 1.5 and 1.10 are Ramaré's transfer from explicit prime estimates to `M(x)` (Ramaré 2013, Theorem 1.1) and its sharpening by Ramaré–Zuniga Alterman (2025); the changed inputs are Ramaré 2013 (4.1)–(4.2), Vanlalngaia 2017 Theorem 9 and Axler 2018 Proposition 5.1. Rests on the README and `ramare2013aa` §4.

## Not verifiable

- `axler2018` Proposition 5.1: uncertified, not read; the statement of §4.9 was checked numerically (lower half to `10⁷`) instead.
- `johnstonLeongTudzi2024` Lemma A.5, Theorem A.1 and Table 1: uncertified, not read.
- `ramareZunigaAlterman2025` (12)–(16): uncertified, not read.
- Seeded sample 0.3, 2.5, 3.1, 3.2, 5.3, 6.2, 6.3, 7.1a, 7.6, 7.8, 8.1a, 8.2, 9.1: outside the change, not re-checked in this review of the change.
- `vanlalngaia2017`: the cached extraction encodes digits as letters; Theorem 9 was read through that mapping.

## Source issues

- none

## For the human reviewers

- none
