# FIX-DESIGN-PositiveHermiteInterpolationPartII~2

Repair of the design after the review REV-DESIGN-PositiveHermiteInterpolationPartII (three findings,
all P2; three small corrections; three format notes). Files changed: `design/README.md` and
`design/plan.json`. `sources.toml` is unchanged (see C03).

## F01 (P2) — applied

Old (Summary): "gives a function q = E φ_b(· − X) with q ≥ e^{−b|x|}". New: "gives a function
q = e^{b(1+σ)}·E φ_b(· − X), where φ_b(x) = e^{−b√(1 + x²)} and σ² = E X², with q ≥ e^{−b|x|}".
This is the function of the route of 2.5(d) (q = e^{b(1+σ)}A, σ = (Σ d_i²)^{1/2} = (E X²)^{1/2} by
2.5(a)).

Evidence: φ_b ≤ e^{−b} everywhere, so the old q has q(0) ≤ e^{−b} < 1. The new q at m = 0 is e^b φ_b,
q(0) = 1 (equality, the third Check of 2.5); for nodes ±1 and b = 1, q(0) = e^{2.5708 − 1.8621} ≈
2.0313 ≥ 1. Pattern: the Example "Two nodes" of Layer 2 and 2.5(b), (d) already carry the factor;
plan.json states A = Eφ_b(· − X) only as A, not as q. No other occurrence.

## F02 (P2) — applied

The planned addition to ProbabilisticAndMetricNumberTheoryPartII Layer 2 (plan `gaps` entry
`addition-1-inverse-bilateral-transform-on-a-strip` and its README entry under From
TauCetiRoadmap.ProbabilisticAndMetricNumberTheoryPartII) is narrowed to what no roadmap states:
regularity (C^k), the derivative formula (f^{(l)} is the inverse transform of s^l F(s)) and the
weighted bounds. Old conclusions "g(x) = mellinInv σ F (e^x) for every σ" and
"∫ e^{zx}g(x) dx = F(z)" → removed from the entry; the route of 1.4(b) now takes the transform
identity from MellinTransformOnWeightedSpaces §3.2 read through the Mellin bullet of
ProbabilisticAndMetricNumberTheoryPartII §2.5 (G_j^∨(x) = `mellinInv 0 G_j (e^x)`).

Evidence: MellinTransformOnWeightedSpaces §3.2 on main (hypotheses: F holomorphic on a < Re s < b,
uniform decay on closed substrips, integrable on vertical lines; conclusions: independence of the
line, absolute convergence of the Mellin transform of `mellinInv c F` to F). The Gaussian bound of
1.4(a) gives these hypotheses on |Re w| < b. Home: the filed home (Layer 2 of
ProbabilisticAndMetricNumberTheoryPartII) is kept, as the filed text names it. The addition cannot
cite MellinTransformOnWeightedSpaces, which itself consumes ProbabilisticAndMetricNumberTheoryPartII
§2.5, so the line shift stays a step of its route through the pinned
`TauCeti.mellinInv_eq_mellinInv_add_sum_residue_of_norm_le`, and its entry says that the line
independence and the transform identity are not among its conclusions.

Other places changed with it: 1.4 route and `*Needs:*` (see C01), Layer 1 `### Dependencies` (what
each supplier gives), the two Scope bullets, the MellinTransformOnWeightedSpaces contract bullet, the
Summary's sentence on suppliers (MellinTransformOnWeightedSpaces now named there), plan.json `gaps`
(needs, detail), the PAMNT-II and MTWS `suppliers` entries, and the plan summary. The two former
Checks of the entry (e^{z²} and e^{z²+z}) are served by MellinTransformOnWeightedSpaces §3.2 for the
identity and stay as the Checks of 1.4; the entry has new Checks (F03).

## F03 (P2) — applied

The planned section is restated in the supplier's generality. Old: scalar F on |Re z| < b, base line
Re z = 0, kernel e^{+zx}, weight e^{b|x|}. New: F : ℂ → V with V a complex Banach space, holomorphic
on a < Re s < b, base line c ∈ (a, b), f(t) = (2π)⁻¹∫ e^{(c+iy)t}F(c + iy) dy (the inverse of the
kernel e^{−st} of §2.5), bound e^{−σt}‖f^{(l)}(t)‖ ≤ (2π)⁻¹∫ max(1, |σ + iy|)^k‖F(σ + iy)‖ dy for
every σ ∈ (a, b), hence ‖f^{(l)}(t)‖ ≤ (A_k/2π)e^{at} for t ≥ 0 and (A_k/2π)e^{bt} for t ≤ 0.

Evidence and route: f(t) = `mellinInv (−c) F̌ (e^t)` with F̌(w) = F(−w). The scalar line-shift lemma
is applied to ℓ ∘ F̌ for every continuous linear functional ℓ and brought back to V by Tau Ceti's
`ContinuousLinearMap.map_mellinInv` (pinned, `TauCeti/Analysis/MellinInversion.lean`, complete
E, F) and Mathlib's `SeparatingDual.eq_iff_forall_dual_eq` (instance for RCLike normed spaces in
`Mathlib/Analysis/LocallyConvex/SeparatingDual.lean`). `Real.contDiff_fourier`,
`Real.iteratedDeriv_fourier` (E a complex normed space) and `TauCeti.norm_mellinInv_le` (E a normed
space) are vector-valued at the pin. 1.4(b) is the case (a, b) = (−b, b), c = 0, F(w) = G_j(−w),
written out in its route; the bound A_k ≤ 2e^{kb+(k+1)²/2}W(t)^k N is unchanged. The reviewer's
instance e^{s²}/s on 0 < Re s < 1 is covered on every substrip (α, β) ⊂ (0, 1) (on the whole strip
A_0 is infinite, as the line integrals blow up at Re s = 0); on (1/4, 3/4) with c = 1/2,
f(t) = Φ(t/√2) and at t = 0 the bound 0.5113 ≥ f(0) = 0.5.

## C01 (small correction) — applied

1.4's `*Needs:*` line now lists one route: PositiveHermiteInterpolation §1.1,
ProbabilisticAndMetricNumberTheoryPartII §2.5, the planned section of its Layer 2,
MellinTransformOnWeightedSpaces §3.2. The Mathlib and Tau Ceti items of the direct argument and of
the addition's route left it; the direct argument is a paragraph after the line ("Another route, whose
inputs are not prerequisites of this section"). plan.json 1.4 prerequisites changed the same way.

## C02 (small correction) — applied

1.2 and 2.5(d): the manuscript locator now follows the existence statement, and the explicit
constants cite the formal library proof (`choose_boxes` in P1/Interpolation/Contours.lean;
`exists_majorant` in P1/Interpolation/Majorant.lean), which I read: `max (C*2) (wallCost a b *
(kernelC * D) * 2)`, `H = b*c + 9*x*T`, `C k = 1 + decayNorm b k (base b) * 2 * exp B`. Pattern:
2.6(a)'s first bullet had the explicit constant 2^l(4/a)3^l before "(OAI26AHPI, (6.6))", which only
gives ≪_{a,l} (OAI26AHPI line 1360); now "an explicit form of (6.6)", constant from `edgeCost`
(`2^l * (2/(a - a/2) * 3^l)`) and `peak_rapid` in P1/Interpolation/Packets.lean.

## C03 (small correction) — applied

The second option: 1.3 names only the manuscript ("OAI26AHPI, proof of Lemma 6.10, p. 25, which
gives the classical reference"). I fetched Hermite, *Sur la formule d'interpolation de Lagrange*,
J. Reine Angew. Math. 84 (1878), 70–79, through the sources service without `--missing-out`: the DOI
10.1515/crll.1878.84.70 gave HTTP 404; the DOI the service found, 10.1515/crelle-1878-18788405, has a
landing page on a host in no licence class. No legal copy, no entry recorded, `sources.toml`
unchanged. Fact and work named for the maintainer below.

## N01 (format note) — applied

Title: "positive hermite interpolation, part ii: the blaschke product …" → "positive Hermite
interpolation, part II: the Blaschke product …".

## N02 (format note) — applied

Conventions: the Numbering bullet now says the sections are numbered continuously (1.1–1.4,
2.5–2.8) and that 1.3(e) and 2.8(d) generalise the clauses before them; the Status bullet says each
section ends with a status line. Pattern: "at the generality their uses and the family call for" in
Scope and ownership → "at the generality their uses call for". "Family" in the sense of a family of
functions is kept.

## N03 (format note) — applied

`Polynomial.ordinaryHermiteJet_bijective` moved from 1.3's `*Needs:*` line to the Comparisons
paragraph after it; its From Tau Ceti bullet says "comparison"; removed from plan.json 1.3
prerequisites.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary q (F01) | m = 0, x = 0; b = 1, x = 3; nodes ±1, b = 1, x = 0 | q(0) = e^b e^{−b} = 1; q(3) = e^{1−√10} = 0.11506 ≥ e^{−3} = 0.04979; q(0) = 2.0313 ≥ 1 | holds | factor e^{b(1+σ)} added |
| old Summary q | any X, x = 0 | E φ_b(−X) ≤ e^{−b} = 0.3679 at b = 1, below 1 | false | replaced |
| addition, derivative formula | F = e^{s²+s}, c = 0, l = 1, t = 0 | f′(0) = −e^{−1/4}/(4√π) = −0.109848; numerical (2π)⁻¹∫(iy)e^{−y²+iy}dy = −0.109848 | holds | new Check |
| addition, kernel sign | same F | f(t) = e^{−(t+1)²/4}/(2√π), peak at −1; kernel e^{−(c+iy)t} gives peak at +1; §2.5 translation: transform e^{s}e^{s²} | holds | new Check |
| addition, weighted bound l = 0 | same F, σ real | sup_t e^{−σt}f(t) = e^{σ²+σ}/(2√π), attained at t = −2σ − 1, equal to the right side | holds, sharp | new Check |
| addition, weight sign | same F, σ = −1, weight e^{σt} | sup_t e^{−t}f(t) = e²/(2√π) = 2.0844 against 1/(2√π) = 0.2821 | wrong variant fails | new Check |
| addition, non-symmetric strip | F = e^{s²}/s on (1/4, 3/4), c = 1/2, t = 0, σ = 1/2 | f = Φ(t/√2), f(0) = 0.5; (2π)⁻¹∫e^{1/4−y²}/abs(1/2 + iy) dy = 0.5113 | holds | none |
| addition, degenerate | F = 0; k = 0 | f = 0, A_k = 0, bounds 0; k = 0: f continuous, max(1, ·)^0 = 1 | holds | none |
| addition, one-sided weights | (a, b) = (−b, b), c = 0, F(w) = G(−w) | e^{at} = e^{−bt} for t ≥ 0, e^{bt} for t ≤ 0: e^{−b abs(t)}; f = G^∨ by y ↦ −y | 1.4(b) recovered | route of 1.4 |
| 1.4(b) via MTWS §3.2 | G = e^{z²}, t = 0, N = e^{b²} | mellinInv 0 G (e^x) = e^{−x²/4}/(2√π); ∫e^{zx}e^{−x²/4}/(2√π)dx = e^{z²} | holds | route of 1.4 |
| 1.4(b) bound | G = e^{z²}, k = 0 | A_0 = e^{b²}√π, A_0/(2π) = e^{b²}/(2√π) = sup e^{b abs(x)}G^∨; route's A_0 ≤ 2e^{1/2}e^{b²} = 3.297e^{b²} ≥ 1.772e^{b²} | holds | none |
| 1.4(b) majorant of the integrand | b = 1, t = 0, k = 2, s = 3 | max(1, abs(z)) ≤ 2e^{4} = 109.2 for abs(z) ≤ 1 + 3; (k+1)s − s²/2 = 4.5 = (k+1)²/2 | holds (equality at s = k + 1) | none |
| 1.2 constants (C02) | a = b = D = 1 | 2c_w κ D ≈ 174 265; library choose_boxes uses max(2·heightCost, 2·wallCost·kernelC·D), wallCost = poleCost·(1 + 4/a)² | same values | locator moved |
| 2.5(d) constants (C02) | b = D = 1 | H = c + 9(π/2)Θ ≈ 287.3; library H = b·c + 9·x·T with x = bπ/2, T = total D | same values | locator moved |
| 2.6(a) peak constant (C02 pattern) | l = 0, 1; a = 1 | edgeCost = 2^l(2/(a − a/2))3^l = 4, 24 = 2^l(4/a)3^l | same values | locator reworded |
| Conventions numbering (N02) | clause (c) of 2.7 | 2.7(c); filed §7(c) is the same clause | holds | reworded |

## Citation table of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | PositiveHermiteInterpolation §1.2 | yes, in the base's board design (head b36709f), not on main | yes: logarithmic sparsity and the kernel bound with κ | only the locator of 1.2 changed; UNRESOLVED in the section check until the base is on main |
| 1.4 | PositiveHermiteInterpolation §1.1 | yes, board design (head b36709f) | yes: 𝓔_b, bounded families, the seminorm sup over j, x and l ≤ k of e^{b abs(x)} times the norm of the l-th derivative | board-only supplier |
| 1.4 | ProbabilisticAndMetricNumberTheoryPartII §2.5 | yes, main | yes: Mellin bullet, HasLaplace f s z holds exactly when g(u) = f(log u) is Mellin convergent at −s with value z | |
| 1.4 | ProbabilisticAndMetricNumberTheoryPartII Layer 2 (its section on the inverse bilateral transform on a strip with weighted derivative bounds, which this roadmap adds) | Layer 2 on main (last section 2.5); the section is the planned `gaps` entry | planned: its bound is what 1.4(b) uses | design stage: planned addition |
| 1.4 | MellinTransformOnWeightedSpaces §3.2 | yes, main | yes: for F holomorphic on a strip, uniformly decaying and integrable on lines, the Mellin transform of `mellinInv c F` converges absolutely to F | |
| 2.5 | PositiveHermiteInterpolation §§1.1, 1.2 and 1.4 | yes, board design | yes: p_{w,k}, the kernel bound and countability, linearity of transform derivatives | only the locator of 2.5(d) changed |
| 2.5 | SeriesOfIndependentRandomVariables §3.4 | yes, main | yes: almost sure convergence of the random sign series over ℕ | unchanged citation |
| 2.6 | PositiveHermiteInterpolation §§1.1, 1.2 and 1.4 | yes, board design | yes: transform bound on abs(Re z) ≤ b < a, translation rule, sums over clusters (§1.4(d)) | only the locator of 2.6(a) changed |

## Checks

Dependency check (after the edits):

```
candidate: PositiveHermiteInterpolationPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1122 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (after the edits): 17 lines, all of one form, as in the review:

```
UNRESOLVED: TauCetiRoadmap/PositiveHermiteInterpolationPartII/README.md:<165, 234, 381, 530, 616, 674, 749>: PositiveHermiteInterpolation §1.<1–4>: no roadmap has that name
sections: 17 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Each line cites the base PositiveHermiteInterpolation, whose design is a board submission (head
b36709f) and not on main; the sections cited exist there with the content used (table above). The
planned section of ProbabilisticAndMetricNumberTheoryPartII is cited in the title form and gives no
line. A first run gave an 18th line (README line 389): the remark after 1.4's `*Needs:*` line
contained the words "*Needs:* line" and was read as a needs line; reworded, and the count is back to
17. No `Suggested.lean` exists at the design stage, so nothing was elaborated.

The worker's own checks, run locally on the edited files: plan validation returns no problems
("design of PositiveHermiteInterpolationPartII: 2 layers, 8 targets, 28 tests, 1 gap (1 for
suppliers)"); report coverage, citation table and file checks return none; the README scans for
process residue, LaTeX delimiters, private paths, pull-request numbers, long fences, layer ids and
target ids return none. The TeX-residue scan reports the README's notation e^{…}, x_{…} (308 hits
before this repair, 321 after): the added text follows the notation the whole README uses, which the
review did not raise.

## For the maintainer

- The planned addition keeps the slug `addition-1-inverse-bilateral-transform-on-a-strip`, its home
  (ProbabilisticAndMetricNumberTheoryPartII, "Layer 2: Transfer operators and convergent
  transforms") and its title; its statement is now general (vector values, any strip, base line
  c) and narrower in conclusions. The next free id there is §2.6 (the README mentions "2.6" only
  as Morris–Noussair's Theorem 2.6). The addition cites nothing outside its own roadmap, Mathlib and
  Tau Ceti, so it adds no roadmap edge.
- 1.4 keeps MellinTransformOnWeightedSpaces §3.2 on its `*Needs:*` line; it is now used by the route.
- Classical reference not cited: Hermite's 1878 paper (J. Reine Angew. Math. 84, 70–79, pp. 70–71,
  cited by OAI26AHPI as its [17]) for the error formula of 1.3(d); the sources service found no
  legal copy. If the operator can name one, it can be added to 1.3 and References.
- Past the pin: Tau Ceti main (16d634309d) has `TauCeti/Analysis/MellinInversion.lean` with the
  same inversion lemmas as the pin (checked for a derivative theorem of `mellinInv`: none found
  there or in `TauCeti/Analysis/MellinTransform/Deriv.lean`); nothing found that would replace the
  planned addition.
- Ownership against open pull requests was checked through the overlap report and `roadmaps`
  tools only for the objects of the changed sections: no open pull request drops an id cited here.

## Beyond the filed text

- The planned addition is stated for values in a complex Banach space, on any strip a < Re s < b,
  with any base line, in the kernel convention of ProbabilisticAndMetricNumberTheoryPartII §2.5, with
  new Checks (F03); its route uses Tau Ceti `ContinuousLinearMap.map_mellinInv` and Mathlib
  `SeparatingDual.eq_iff_forall_dual_eq` in addition to the filed inputs.
- The Summary defines φ_b and σ (F01).

## Doubts about the filed text

None new. The filed addition's conclusion ∫ e^{zx}g(x) dx = F(z) is true; it is carried as the
citation of MellinTransformOnWeightedSpaces §3.2 (F02), which the filed text itself names as the
instance it is.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Statement or topic, opening paragraphs | Summary | reworded (F01: the majorant's normalising factor; the filed text gives no formula for it) |
| Notation and conventions (layers, numbering, statuses) | Conventions | reworded (N02) |
| §2 (Lemma 6.8, boxes) | 1.2 | same statement; locator placement moved (C02) |
| §3 (cluster transforms, Hermite) | 1.3 | same statements; Needs line and the attribution of the error formula reworded (N03, C03) |
| §4 (strip inversion), statement (b) | 1.4(b) | same statement; route and Needs reworded to one route (C01, F02) |
| §4, the filed ADDITION to ProbabilisticAndMetricNumberTheoryPartII | planned section of ProbabilisticAndMetricNumberTheoryPartII Layer 2 | transform identity and line independence cited: MellinTransformOnWeightedSpaces §3.2 through ProbabilisticAndMetricNumberTheoryPartII §2.5 (the filed text calls it an instance of §3.2; the cited statement is on a general strip a < Re s < b); regularity and bounds reworded to the supplier's generality (F03), the filed symmetric form being the case (a, b) = (−b, b), c = 0, written out in the route of 1.4 |
| §5 (majorant) | 2.5(d) | same statement; locator placement moved (C02) |
| §6 (lifts and packets) | 2.6(a) | same statement; locator reworded (C02 pattern) |
