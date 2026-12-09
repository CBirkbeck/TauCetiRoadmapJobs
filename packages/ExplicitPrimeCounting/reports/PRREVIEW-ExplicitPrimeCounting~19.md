# Review of ExplicitPrimeCounting (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 527 changed lines since `7d85c93`. The seven new sections (§§1.8, 3.9, 3.10, 4.8–4.10, 6.8) were recomputed constant by constant and checked against their sources, and every one of their stated results holds. The six gaps the change closes now cite ExplicitZetaBounds §§0.2–0.4b, 5.3, 7.6, 7.9, 8.1 and 8.3 on `main`, which state what is cited, and no layer or item of the README on `main` is lost. Accepted with no finding; four small corrections and two format notes, none blocking. The points are a misdescribed provenance in §1.8, records and numerical inputs that two routes use but no statement or *Needs:* line names, and two incomplete layer dependency lists. One preprint-only section is noted for the human reviewers.

## C01 — §1.8 says *RamarePsiRange* rests on zeros verified to a height; it is a direct tabulation of ψ up to 10¹⁰

A reader of §1.8 (line 1229, "a verification resting on the zeros of `ζ` verified to a height") would expect this hypothesis to follow from some `RH(H)` and an explicit formula. It does not. Ramaré quotes (4.1)–(4.2) from Ramaré–Rumely (his reference [17], `ramare2013aa` lines 204–207). Ramaré–Rumely obtain their bounds on `[0, 10¹⁰]` by tabulating `ψ(x; k, l)` directly: `ramare-rumely-1996` line 75 calls it "a tabulation up to 10¹⁰" that supplements the analytic results, and §5.2 with Table 2 and Theorem 5.2.1 (lines 1490–1511) gives it. Replace the clause with something like "a tabulation of ψ up to 10¹⁰ (Ramaré–Rumely §5.2, which Ramaré quotes)".

## C02 — The routes of §6.1 and §6.5 now take the Dirichlet zero count "given *BennettMartinOBryantRechnitzerRecord*", but neither statement names that record

The README's Conventions require that a statement whose route takes a zero count from the supplier carry the supplier's records among its hypotheses, by name ("Records behind a supplier region", line 151; repeated under Owned here, line 4643). The rewritten routes say exactly that they use such a record: §6.1 at line 3706 ("ExplicitZetaBounds §5.3, given *BennettMartinOBryantRechnitzerRecord*, for the counts") and Bach–Sorenson's item of §6.5 at lines 3921–3922. Yet the first shape of §6.1 lists only `GRH*(q, H)` and *RamareRumelyRegion*, and Bach–Sorenson's bound lists only `DirichletGRH χ`. ExplicitZetaBounds §5.3 proves the count only given that record, which covers `ℓ ≤ 6`. The dependency already existed through the contract of the removed `gap:dirichlet-zero-count-error`; the new wording makes it visible. Either add the record by name to the hypotheses of these two statements, or take the Dirichlet zero count as a hypothesis, as §§6.3 and 6.6 do.

## C03 — §6.8's route uses three numerical values of `ζ′/ζ` that no hypothesis and no *Needs:* item provides

The route of §6.8 rests on `−(ζ′/ζ)(3/2) < 1.51` (line 4100), on `|(ζ′/ζ)(2)| < 0.57` (line 4102) and on the size of `(ζ′/ζ)(−1)` in the residues of the `ζ` clause (line 4108). The *Needs:* line names no source for any of them. They are decimal computations of the kind this roadmap makes named hypotheses, as the `ζ` clause does with *EulerGammaEnclosure*, and ExplicitZetaBounds §0.4b records all three, to `10⁻⁶`, as *ZetaLogDerivRecord*. The margin is real but small: for an odd `χ` the constant is `−(1/2) log π + (1/2) ψ(5/4) + 1.505235 = 0.8191`, against the `5/6 = 0.8333` the route needs. Name *ZetaLogDerivRecord* in the hypotheses of both clauses, in the *Needs:* line and in the supplier contract's list of records, or say that the three values are proved here from `∑ Λ(n) n^{−σ}`.

## C04 — The Dependencies of Layers 4 and 6 omit sections that the new sections need

§4.8 needs ZerosOfLFunctions §8.2 and ExplicitZetaBounds §5.2, for the contour shift and Rosser's count. The Dependencies of Layer 4 (line 3440) list neither. §6.8 needs ZerosOfLFunctions §§5.6 and 8.2, and the Dependencies of Layer 6 (line 4133) list only its §8.6. Add them, so that the layer summary agrees with the *Needs:* lines.

## N01 — Bach's lemma in §6.8 is located only by a line range of an extraction

Line 4084 cites "`mcgowntrevinotrudgian2016` lines 70–76", which a reader holding the paper cannot resolve. Add the source's own number: Lemma 1 (Bach), displays (3)–(4).

## N02 — The three new reference keys use another naming style, and one sits next to a near-homonym

`ramare2013aa`, `johnstonLeongTudzi2024` and `mcgowntrevinotrudgian2016` break the README's `author-year` style. `ramare2013aa` stands beside `ramare-2013`, which is a different Ramaré paper of 2013 (Acta Arith. 159 against 157), so the two are easy to confuse. Hyphenated keys such as `ramare-2013-moebius` would avoid that.

## Verified sound

| Statement | Instances tried | Values (each side) | Result | Change |
|---|---|---|---|---|
| §1.8 *RamarePsiRange* (`ramare2013aa` (4.2)) | sup of `(x − ψ)/√x` on `[1500, 2·10⁵]`; `x → 1423⁻` | `0.7151` at `19 373` against `0.8`; `1423⁻`: `0.80323 > 0.8` (Check) | holds on the range tried; Check true | C01 (provenance) |
| §1.8 *SchoenfeldMertensRange* | every prime interval of `[13.5, 2657]`; `x = 13` | least margin at `13.5`: `0.12598 < 0.12787`; `x = 13`: `0.14059 > 0.12906` | holds; negative control true | none |
| §1.8 *Axler2018MertensRange* | both sides, sieve to `2·10⁸` | no violation; max `E log³ x = 0.060597` at `46 909 129` against `η_A log³ x = 0.060615` | holds on `[2, 2·10⁸]` | none |
| §1.8 consequence `|ψ − x| ≤ √x` on `[8, 10¹⁹]` | `x = 9⁻, 11⁻, 11`; control `6.99` | `6 < 6.7334`; `7.6834 < 7.8320`; `7.6834 < 10.2299`; `6.99`: `2.8957 > 2.6439` | holds; control fails as stated | none |
| §3.9 first item, `8·10⁻⁵` from `10⁸` | `x = 10⁸`; Cor. 15.1 at `b = log 10¹⁰` | `0.8·10⁴ = 8·10⁻⁵·10⁸`; `9.4·10⁻⁶`; controls `8.1·10⁻⁵`, `9.4·10⁻⁵` | holds; controls true | none |
| §3.9 second item | Cor. 15.1 at `b = 21` | `0.94 e^{−10.5} = 2.5884262·10⁻⁵ ≤ 2.58843·10⁻⁵` | holds | none |
| §3.9 third item | `x = 10¹⁹` | `8.6811·10⁻⁷ + 1.3835·10⁻⁸ + 9.83·10⁻¹² = 8.8195·10⁻⁷ < 9·10⁻⁷`; Check `log x ≤ 46.541` | holds | none |
| §3.10 `B_β` and its table proposition | row 20 at `L = 21, 21.001`; row 2000 at `L = 2500`; FKS at `L = 3000` | `8.96212·10⁻⁴, 0.0188205, 0.395229` below `B₁–B₃`, above at `21.001`; `75.10898 < 75.1090`; FKS `0.8410 < 0.85` | holds; Check's conditions on the rows true | none |
| §4.8 Vanlalngaia's integral bound | `x = 394 385`, `H = 3 000 175 332 800` | `2 + γ − log 4π = 0.046191`; tail `1.4796·10⁻¹²`; `1.84/√x = 0.0029299`; total `0.04913/√x` | below `0.05/√x + 1.75·10⁻¹²`; source: `0.047/√x + 1.884/x + 1.75·10⁻¹²`, `x ≥ 2` | none |
| §4.9 Axler's two-sided bound | `η = 0.15`, `k = 3`; `x = 46 909 074` | `0.15/3 = 1/20`, `0.15·5/4 = 3/16`; `η_A log³ x = 0.060615`; below `0.060610` from `log x = 17.672` | holds | none |
| §4.10 Schoenfeld's Corollary 2 | `x = 2657`; the tail integral | `(3 log x + 4)/(8π√x) = 0.021347`; `∫ₓ^∞ t^{−3/2} log t dt = (2 log x + 4)/√x` | matches (6.21) from `13.5` | none |
| §6.8, the clause for `χ` | parity `a = 0, 1`, comparison at `s = 3/2` | `(4/3)/(1+γ²)` bound iff `22u + 7u² ≥ 0`; constants `0.3899`, `0.8191 ≤ 5/6`; `|ρ(2−ρ)| = |ρ(ρ+1)|` | holds | C03 |
| §6.8, the clause for `ζ` | `x = 1`; `x → ∞` | other residues `−0.546` at `1`, `→ −1.838`; at most `2.531 < 3`; zero sum `0.04619 < 1/20`; `x = 1`: `1/2 ≤ 3.05` | holds | C03 |
| §§6.1, 6.5 routes via ExplicitZetaBounds §5.3 | hypotheses of §5.3 against the statements | §5.3 given the record (`ℓ ≤ 6`); statements: `GRH*(q, H)`, *RamareRumelyRegion*; `DirichletGRH χ` | record unnamed | C02 |
| New contract items §5.3, §7.6, §§8.1–8.3 | against ExplicitZetaBounds on `main` | `(T/π) log(qT/2π) − T/π = (T/π) log(qT/2πe)`; `57.54` given `RH(3·10¹²)` and four records; §8.1/§8.3 texts agree | match | none |
| Sample §3.7, Corollary 11.1 pair | `broadbent-kadiri-lumley-ng-wilk-2021` lines 927–940 | `0.15` from `19 035 709 163`; `0.024334` for `x > 1`; Cor. 15.1 at lines 1340–1345 | match | none |
| Sample §7.3, Kadiri–Lumley–Ng's density at Platt–Trudgian's height | `cully-hugill-lee-2022` lines 157–166 | (4.72)–(4.73) re-evaluated at the RH height | match | none |
| Sample §3.4, Platt–Trudgian's density | `platt-trudgian-2021-error` lines 131–141 | Lemma 5, `σ ∈ [0.75, 1)`, Kadiri–Lumley–Ng Table 1 at `3.06·10¹⁰` | match | none |

- Source locators checked against the text: `ramare2013aa` lines 203–207; `ramare-rumely-1996` lines 75–92 and 1490–1511; `schoenfeld-1976` lines 98–150; `mcgowntrevinotrudgian2016` lines 68–76; `vanlalngaia-2017` lines 190–195, 236, 270–273 and 637–662 (digits rendered as letters, decoded: Theorem 9 for `x ≥ 2`, height `2.44·10¹²`); `broadbent-kadiri-lumley-ng-wilk-2021` lines 927–945 and 1326–1345; `cully-hugill-lee-2022` lines 148–166; `platt-trudgian-2021-error` lines 128–141. That is 8 sources.
- Cross-roadmap citations resolved on `main` (5973e91; ExplicitZetaBounds is unchanged since 7d85c93): ExplicitZetaBounds §§0.2, 0.3, 0.4, 0.4b, 5.2, 5.3, 7.6, 7.9, 8.1 and 8.3; ZerosOfLFunctions §§5.6, 8.2 and 8.6.
- Library declarations opened at the pins: `Chebyshev.psi` (Mathlib/NumberTheory/Chebyshev.lean), `RiemannHypothesis` (Mathlib/NumberTheory/LSeries/RiemannZeta.lean), `Real.eulerMascheroniConstant` (Mathlib/NumberTheory/Harmonic/EulerMascheroni.lean), the `vonMangoldt` definition (Mathlib/NumberTheory/ArithmeticFunction/VonMangoldt.lean) and `TauCeti.LFunctions.mertensConstant` (TauCeti/NumberTheory/LFunctions/Mertens.lean).
- The README as a record: a word-level comparison of the merge base with the head finds 86 changed runs. Every one is a citation rewrite or one of the six removed gap contracts. All 8 layers are kept, no item is removed, and the 7 new sections sit at the ends of Layers 1, 3, 4 and 6. No `gap:` token of the six closed gaps remains.
- The automatic checks, rerun: the only failures are the TeX scanner's five hits and the 44 other folders the pull request owns, and nothing changed outside them. Dependency check: `depcheck: 48 roadmaps, 181 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ExplicitPrimeCounting/Suggested.lean` gives 16 "declaration uses `sorry`" warnings and nothing else. The pull request does not change the file and removes no headline.
- Previous review (of another head, 62095a2): it had no findings, so nothing carries over.
- Downstream use (not required for a review of a change): the consumers' citations of §§1.8, 3.9, 3.10, 4.8 and 4.9 in ExplicitMultiplicativeFunctions use the forms stated here. ExplicitNumberFields keeps `gap:explicit-mertens-second` and `gap:bach-grh-smoothed-sum`, as the description says, because §§4.10 and 6.8 carry computational hypotheses.

Overlap check: read ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (open), GeneralizedRiemannHypothesisFromWindowBounds, ExplicitZetaBounds, ExplicitMultiplicativeFunctions and ExplicitNumberFields. Shared: Schoenfeld's estimate for `∑ 1/p` from `13.5`, which is §4.10 here and is restated with the Riemann hypothesis discharged in the open ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §4.6. Its owner is ExplicitPrimeCounting, which is on `main` and earlier. Bach's lemma (§6.8) and the bounds of §§1.8, 3.9, 3.10, 4.8 and 4.9 are owned here and cited by ExplicitMultiplicativeFunctions and ExplicitNumberFields. No id cited here is dropped by an open pull request.

Source independence: changed passages only. 9 passages were compared with 8 sources and none shares wording beyond forced formulas (Bach's `c(p, x)`). The largest share is held jointly by `schoenfeld-1976` and `broadbent-kadiri-lumley-ng-wilk-2021`, 17 of 394 locators each. No layer is added, removed or reordered, so the arrangement was not compared. `johnstonLeongTudzi2024` and `axler-2018` were not read.

Research link: the new sections state explicit inputs used in current explicit analytic number theory: Ramaré (2013), Vanlalngaia (2017), Axler (2018), Schoenfeld (1976), Broadbent–Kadiri–Lumley–Ng–Wilk (2021), Johnston–Leong–Tudzi (2024), and Bach's lemma as McGown–Treviño–Trudgian (2016) use it for least primitive roots under GRH. This rests on the README's Summary and References and on the sources read.

## Not verifiable

- `axler-2018` Proposition 5.1 of arXiv 1703.08032 (Proposition 7 in print), used for §§1.8 and 4.9: settled as uncertified and not read. *Axler2018MertensRange* was instead tested numerically to `2·10⁸`.
- `johnstonLeongTudzi2024` Lemma A.5, used for §3.10: not in this roadmap's manifest and not in the sources cache, so it was not read. Its constants were checked only against the route's own arithmetic.
- The seeded targets in untouched, unaffected text (§§0.3a, 0.6, 2.2, 2.4, 3.4a, 4.1 and 5.6) were not read again. §2.2's `π` bound was read at `schoenfeld-1976` lines 98–100, because §4.10 uses it.

Automatic checks set aside as false positives: the TeX-syntax scanner's five hits in §7.5 (README lines 4431, 4432 and 4459: `x^{154/155}`, `e^{3491.4}`, `e^{4850.9}`, `x^{139/140}`). Each sits inside an inline code span that opens at the end of the line before; the scanner reads one line at a time, but Markdown renders the whole span as code.

## Source issues

- none

## For the human reviewers

- **Scope.** §3.10 rests only on `johnstonLeongTudzi2024` Lemma A.5, an unrefereed arXiv preprint (2408.04143v3), and is marked *(preprint)* (README lines 2932–2954). This review did not read it.
- **Licence.** The three new keys (`ramare2013aa`, `johnstonLeongTudzi2024`, `mcgowntrevinotrudgian2016`) are recorded in the manifests of ExplicitMultiplicativeFunctions and ExplicitNumberFields, not in this roadmap's `sources.toml`; there `johnstonLeongTudzi2024` is `uncertified`.
