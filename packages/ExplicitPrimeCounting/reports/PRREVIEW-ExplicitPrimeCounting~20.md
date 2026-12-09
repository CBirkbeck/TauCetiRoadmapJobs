# Review of ExplicitPrimeCounting (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 527 changed lines since `7d85c93`. The seven new sections (§§1.8, 3.9, 3.10, 4.8–4.10, 6.8) were recomputed constant by constant, tested numerically where a sieve reaches, and read against their sources, including the preprint behind §3.10; every stated result holds. The citations that replace the six closed gaps resolve to ExplicitZetaBounds §§0.2–0.4b, 5.3, 7.6, 7.9, 8.1 and 8.3 on `main`, which state what is cited, and no layer or item of the README on `main` is lost. Accepted with no finding; four small corrections and three format notes, none blocking. Two points are noted for the human reviewers.

## C01 — §1.8 says *RamarePsiRange* rests on zeros verified to a height; its source is a direct tabulation of ψ up to 10¹⁰

A reader of the first item of §1.8 (line 1229, "a verification resting on the zeros of `ζ` verified to a height") would expect this hypothesis to follow from some `RH(H)` through an explicit formula, and would look for the height. There is none. Ramaré quotes (4.1)–(4.2) from Ramaré–Rumely (`ramare2013aa` lines 204–207, "we quote from [17]"), and Ramaré–Rumely obtain their bounds on `[0, 10¹⁰]` by tabulating `ψ(x; k, l)`: they call it a tabulation that supplements the analytic results (`ramare-rumely-1996` line 75), and §5.2 with Theorem 5.2.1 gives it (lines 1490–1508). Replace the clause by, for instance, "a tabulation of `ψ` up to `10¹⁰` (Ramaré–Rumely §5.2, which Ramaré quotes)".

## C02 — §4.8 gives the threshold 394 385 and the constant 0.05 as Vanlalngaia's; his Theorem 9 is stated from x = 2 in another shape

§4.8 cites "`vanlalngaia-2017` Theorem 9, second part" for `0.05/√x + 1.75·10⁻¹²` from `x = 394 385`, and its second Check (line 3381) calls `394 385` "the source's start". A reader who opens the theorem finds neither number. Its second part is `0.047/√x + 1.884/x + 1.75·10⁻¹²` for every `x ≥ 2`, proved with the zeros verified to height `2.44·10¹²` (`vanlalngaia-2017` lines 193–195, 236 and 271, digits decoded from the extraction). The form stated here is a consequence: `1.884/x ≤ 0.003/√x` exactly when `√x ≥ 628`, that is from `x = 394 384`, and `RH(3 000 175 332 800)` implies the source's height. So the statement is true and the route's own count (`0.04913/√x + 1.48·10⁻¹²`) is correct; only the attribution misleads. Say that the bound is implied by Theorem 9, second part (giving its form from `x = 2`), and in the Check replace "the source's start" by where the threshold comes from: the point from which `1.884/x ≤ 0.003/√x`.

## C03 — The routes of §6.1 and §6.5 take the Dirichlet zero count "given *BennettMartinOBryantRechnitzerRecord*", but neither statement names that record

The Conventions require that a statement whose route obtains a zero count from the supplier carry the supplier's records among its hypotheses, by name ("Records behind a supplier region", line 151). The rewritten routes say that they use such a record: §6.1 at line 3706 ("ExplicitZetaBounds §5.3, given *BennettMartinOBryantRechnitzerRecord*, for the counts") and Bach–Sorenson's item of §6.5 at lines 3921–3922. The first shape of §6.1 lists only `GRH*(q, H)` and *RamareRumelyRegion*, and Bach–Sorenson's bound only `DirichletGRH χ`; ExplicitZetaBounds §5.3 on `main` proves the count only given the record (it is the statement for `ℓ ≤ 6`). An implementer following the route therefore proves something with one more hypothesis than the statement shows. Either add the record by name to these two statements, or take the Dirichlet zero count as a hypothesis, as §§6.3 and 6.6 do.

## C04 — The route of §6.8 uses three numerical values of `ζ′/ζ` that no hypothesis and no *Needs:* item provides

The route rests on `−(ζ′/ζ)(3/2) < 1.51` (line 4100), on `|(L′/L)(2, χ)| < 0.57` through `(ζ′/ζ)(2)` (line 4102) and on `(ζ′/ζ)(−1)` in the residues of the `ζ` clause (line 4108). The *Needs:* line names a source for none of them, while the same section makes the enclosure of `γ` a named hypothesis. The margin in the first is small: for odd `χ`, `−(1/2) log π + (1/2)(Γ′/Γ)(5/4) + 1.51 = 0.8239` against the `5/6 = 0.8333` needed (`0.8191` with the true value `1.505235`). ExplicitZetaBounds §0.4b records `(ζ′/ζ)(2)` and `(ζ′/ζ)(3/2)` to `10⁻⁶` as *ZetaLogDerivRecord*. Name that record in the hypotheses and the *Needs:* line, or say that the values are proved here from the series `∑ Λ(n) n^{−σ}` (and the functional equation for the value at `−1`).

## N01 — The Dependencies of Layers 4 and 6 omit sections the new sections need

§4.8 needs ZerosOfLFunctions §8.2 and ExplicitZetaBounds §5.2; the Dependencies of Layer 4 (line 3440) list neither. §6.8 needs ZerosOfLFunctions §§5.6 and 8.2; the Dependencies of Layer 6 (line 4133) list only §8.6.

## N02 — Bach's lemma in §6.8 is located only by a line range

Line 4084 cites "`mcgowntrevinotrudgian2016` lines 70–76", which a reader holding the paper cannot resolve. The source's own number is Lemma 1 (Bach), displays (3)–(4). The new locators in §1.8 and §4.10 already carry theirs ((4.1)–(4.2); Corollary 2, (6.21)) and could drop the line ranges.

## N03 — The three new reference keys follow another naming style, and one has a near-homonym

`ramare2013aa`, `johnstonLeongTudzi2024` and `mcgowntrevinotrudgian2016` break the README's `author-year` style, and `ramare2013aa` (Acta Arith. 157) stands beside `ramare-2013` (another paper of that year). A key such as `ramare-2013-moebius` would avoid the confusion.

## Verified sound

| Statement | Instances tried | Values (each side) | Result | Change |
|---|---|---|---|---|
| §1.8 *RamarePsiRange* (`ramare2013aa` (4.2)) | every prime power in `[1500, 2·10⁸]`, both sides of each jump; `x → 1423⁻` | max `(x − ψ)/√x = 0.75090` at `36 917 099`, no value above `0.8`; `1423⁻`: `0.80323` | holds on the range sieved; Check true | C01 |
| §1.8 *Axler2018MertensRange* | every prime to `2·10⁸`, `x = p` and `x → p⁻` | lower side: `E log³ x ≥ 0.0091 > 0`; upper: max `E log³ x = 0.0605967` at `46 909 129` against `η_A log³ x = 0.0606150` | holds to `2·10⁸` | none |
| §1.8 *SchoenfeldMertensRange* | primes of `[13.5, 2657]`; `x = 13`, `13.5` | `13`: `0.14059 > 0.12906`; `13.5`: `0.12598 < 0.12787`; no failure on the range | holds; negative control true | none |
| §1.8 consequence `|ψ − x| ≤ √x` on `[8, 10¹⁹]` | `9⁻`, `11⁻`, `11`; control `6.99` | `6 < 6.7334`; `7.6834 < 7.8320`; `7.6834 < 10.2299`; `2.8957 > 2.6439` | holds; control fails as stated | none |
| §3.9 first item (sample) | `x = 10⁸`; Cor. 15.1 at `b = log 10¹⁰`, `log 10⁸` | `0.8·10⁴ = 8·10⁻⁵·10⁸`; `9.4·10⁻⁶`; control `9.4·10⁻⁵` | holds; `b` within `(log 11, 19 log 10]` | none |
| §3.9 second item | Cor. 15.1 at `b = 21`, `20` | `0.94 e^{−10.5} = 2.5884262·10⁻⁵ ≤ 2.58843·10⁻⁵`; `0.94 e^{−10} = 4.267593·10⁻⁵` | holds; equals row `ε(21)` of Table 8 | none |
| §3.9 third item | `x = 10¹⁹` | `8.68109·10⁻⁷ + 1.38347·10⁻⁸ + 9.83·10⁻¹² = 8.81953·10⁻⁷ < 9·10⁻⁷`; `9·10⁻⁷/1.93378·10⁻⁸ = 46.541` | holds; Check true | none |
| §3.10 `B_β`, *JohnstonLeongTudziTable* (sample) | all 24 strips of Table 8 from `b = 20` to `3000`, `β = 1…4`; `L = 3000` for FKS | sups `8.96212·10⁻⁴`, `0.0188205`, `0.395229` (strip 20), `75.10898` (strip 2000), each below `B_β`; FKS `3.11·10⁻¹¹`, `9.34·10⁻⁸`, `2.80·10⁻⁴`, `0.8410` | holds on every strip; source Lemma A.5 has the same four constants from `e²⁰` | none |
| §3.10 monotonicity from `L = 169` | log-derivative of `L^{β+3/2} e^{−0.8476836√L}` at `β = 4` | negative iff `√L > 5.5/0.42384 = 12.977`, `L > 168.4` | true | none |
| §4.8 Vanlalngaia's integral bound | `x = 394 385`, `H = 3 000 175 332 800`; residues at `1`, `0`, `−2r` recomputed | `2 + γ − log 4π = 0.0461914`; tail `1.4796·10⁻¹²`; `1.84/√x = 0.0029299`; total `0.04913/√x` | holds; source: `0.047/√x + 1.884/x + 1.75·10⁻¹²`, `x ≥ 2` | C02 |
| §4.9 Axler's two-sided bound | `η = 0.15`, `k = 3`; `x = 46 909 074` | `0.15/3 = 1/20`, `0.15·5/4 = 3/16`; `log x = 17.66372`, `η_A log³ x = 0.060615`; `0.060610` reached at `log x = 17.672` | holds | none |
| §4.10 Schoenfeld's Corollary 2 | `x = 2657`; tail integral | `(3 log x + 4)/(8π√x) = 0.021347`; `E(2657) = 0.00119`; `∫ₓ^∞ t^{−3/2} log t dt = (2 log x + 4)/√x` | matches (6.21), `13.5 ≤ x` | none |
| §6.8 clause for `χ` | all nonprincipal `χ` mod `3, 5, 7, 11, 13, 17, 101`, `x ≤ 2·10⁵`; parity constants | max of left side over `c(p, x) √x log p`: `0.054, 0.132, 0.115, 0.166, 0.246, 0.374, 0.402`; `(4/3)/(1 + γ²)` bound iff `22u + 7u² ≥ 0`; constants `0.3947`, `0.8239 ≤ 5/6` | holds | C04 |
| §6.8 clause for `ζ` | `1 ≤ x ≤ 3·10⁶`; `x = 1` | max of `|F(x) − x/2| − √x/20` is `1.592` at `x = 17`, against `3`; `x = 1`: `1/2 ≤ 3.05`; other residues `−0.546` at `1`, `→ −1.838` | holds | C04 |
| Routes of §§6.1, 6.5 via ExplicitZetaBounds §5.3 | hypotheses of §5.3 on `main` against the two statements | §5.3: given the record (`ℓ ≤ 6`); statements: `GRH*(q, H)` and *RamareRumelyRegion*; `DirichletGRH χ` | record unnamed | C03 |
| New contract items §5.3, §7.6, §§8.1, 8.3 | each against ExplicitZetaBounds on `main` | `(T/π) log(qT/2π) − T/π = (T/π) log(qT/2πe)`; `57.54` given `RH(3·10¹²)` and four records; §8.1 `0.5561 T + 0.7586 log T − 268 658`; §8.3 `11.499`, `3.186` | match | none |
| §6.6 Kadiri's existence clause (sample; citation changed) | `kadiri-2008` lines 128–131 | Theorem 1.1: non-exceptional `q ≥ 3`, every `ε > 0`, some `α`, `x ≥ α log² q`, `[eˣ, e^{x+ε}]` | matches | none |
| §§3.8, 6.7, 7.2 (sample; only their *Needs:* changed) | cited sections on `main` | ExplicitZetaBounds §§0.2, 0.4 (`RH(H)`, the three heights, `ZetaZeroFreeUpTo 14`); §7.9 (*HasLandauSiegelGap*) | resolve | none |

- Source locators read against the text: `ramare2013aa` lines 203–207; `ramare-rumely-1996` lines 75–78 and 1490–1511; `schoenfeld-1976` lines 120–137; `mcgowntrevinotrudgian2016` lines 68–76; `vanlalngaia-2017` lines 190–195, 236, 270–273 and 637–662; `broadbent-kadiri-lumley-ng-wilk-2021` lines 1340–1345 and 1378–1413; `johnstonLeongTudzi2024` (arXiv 2408.04143v3) lines 1296–1347; `kadiri-2008` lines 128–131. Eight sources, eleven locators.
- Cross-roadmap citations resolved on `main` (the pull request changes neither supplier): ExplicitZetaBounds §§0.2, 0.3, 0.4, 0.4b, 5.2, 5.3, 7.6, 7.9, 8.1, 8.3; ZerosOfLFunctions §§5.6, 8.2, 8.6. Thirteen, all present with the cited content.
- The README as a record: every word run the head removes relative to the merge base is a `gap:` token of the six closed gaps, its parenthesis, or one of the six removed contract paragraphs, whose content reappears as contract items for §§0.2–0.4b, 5.3, 7.6, 7.9, 8.1 and 8.3. All 8 layers are kept, no item is removed, and the 7 new sections stand at the ends of Layers 1, 3, 4 and 6.
- Dependency check: `depcheck: 48 roadmaps, 181 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ExplicitPrimeCounting/Suggested.lean` gives 16 "declaration uses `sorry`" warnings and nothing else. The pull request does not change the file, so no signature was re-compared and no headline is removed.
- The pull request's text: the row for this roadmap in its table of new sections (§1.8, §3.9, §3.10, §§4.8–4.10, §6.8), the statement that §§4.10 and 6.8 hold under named computational hypotheses, and "every cited roadmap is on `main`" agree with the head. Nothing outside roadmap folders is changed.
- Previous review of this folder: accepted with no finding, on a head with the same text of this folder; nothing to repair. Its small corrections are still open and are restated above where this review verified them.
- Consumers in the same pull request: ExplicitMultiplicativeFunctions cites §§1.8, 3.9, 3.10, 4.8 and 4.9 for the forms stated here (its `(0.052, 144 913, 394 385)` range and `0.05/√y + 1.75·10⁻¹²` from `394 385`).

Overlap check: read ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (open), GeneralizedRiemannHypothesisFromWindowBounds, ExplicitZetaBounds, ExplicitMultiplicativeFunctions and ExplicitNumberFields. Shared: Schoenfeld's bound for `∑ 1/p` from `13.5`, §4.10 here and stated with its hypotheses discharged in the open ConsequencesOfTheRiemannHypothesisForDirichletLFunctions; owner ExplicitPrimeCounting, on `main` and earlier. Bach's lemma (§6.8) and Lemma A.5's constants (§3.10) appear in ExplicitNumberFields and ExplicitMultiplicativeFunctions only as the contracts they address to this roadmap; owner ExplicitPrimeCounting. No id cited here is dropped by an open pull request, and no other open pull request conflicts in this folder.

Source independence: changed passages only; 9 passages compared with 8 sources, none shared beyond forced formulas (Bach's `c(p, x)`, the four constants `B_β`); largest share `schoenfeld-1976` and `broadbent-kadiri-lumley-ng-wilk-2021`, 17 of 393 locators each; no layer is added, removed or reordered, so the arrangement was not compared. `axler-2018` could not be read.

Research link: the new sections state explicit inputs of current explicit analytic number theory: Ramaré (2013), Schoenfeld (1976), Vanlalngaia (2017), Axler (2018), Broadbent–Kadiri–Lumley–Ng–Wilk (2021), Johnston–Leong–Tudzi (2024, preprint), and Bach's lemma as McGown–Treviño–Trudgian (2016) use it for least primitive roots under GRH; from the README's References and the sources read.

## Not verifiable

- `axler-2018` Proposition 5.1 of arXiv 1703.08032 (Proposition 7 in print), for §§1.8 and 4.9: recorded as uncertified and not read; *Axler2018MertensRange* was tested numerically to `2·10⁸` only, of its range to `19 035 709 163`.
- *RamarePsiRange* above `2·10⁸` and the Riemann-hypothesis clauses of §6.8 beyond the ranges sieved rest on their sources.
- The seeded targets in untouched text that the change does not affect (§§0.3a, 1.3, 1.6, 2.5, 3.4a, 3.5, 5.1, 5.5, 6.2) were not read again; `chirre-helfgott-2025` (§3.8), `lu-zaman-zhao-2026` and `banks-2026` (§6.7) and `ramare-saouter-2003` (§7.2) are uncertified, and the change touches only the *Needs:* lines of those sections.

Automatic checks set aside as false positives: the five reported uses of TeX-only braces in §7.5 (`x^{154/155}`, `e^{3491.4}`, `e^{4850.9}`, `x^{139/140}` at README lines 4431, 4432 and 4459). Each lies inside an inline code span that opens on the line before; the scanner reads one line at a time, while Markdown renders the whole span as code.

## Source issues

- none

## For the human reviewers

- **Scope.** §3.10 rests only on Lemma A.5 of an unrefereed preprint (arXiv 2408.04143v3) and is marked *(preprint)* in its heading. This review read the lemma there and recomputed its four constants from the refereed table it uses.
- **Licence.** The three new keys (`ramare2013aa`, `johnstonLeongTudzi2024`, `mcgowntrevinotrudgian2016`) are in the README's References but not in this roadmap's `sources.toml`; the texts read were an author's page (Ramaré) and arXiv (the other two).
