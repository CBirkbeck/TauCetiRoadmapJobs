# Review of AnticyclotomicLocalUnits (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `7d85c93`. Two declared supplier gaps become citations: the class-number upper bound of §4.1 now cites ImaginaryQuadraticClassNumber §2.3, and the trace-class contract of §§5.1 and 5.4 now cites AbelianVarietiesOverFiniteFields §4.6 and the two new EllipticCurves units in Layers 3 and 5. Each cited section states what is used: §2.3's bound with 1 + log|d| implies the bound with 2 + log|d| that the text uses, Waterhouse's list admits trace 0 over every prime field, and the twist counts agree at p = 5, 7, 11, 13 and 47. Accepted, with one small correction (two other open pull requests rewrite four of the changed lines, and no merge order is stated) and two format notes, one of them on untouched text. Nothing is left for a human to decide.

## C01 — Two other open pull requests rewrite four of the changed lines differently, and no order is stated

Whichever pull request merges second will hit a textual conflict on the lines that carry the re-pointed citations. Resolving it by hand can bring back the dropped gap tokens. "Roadmaps: cite sections by the ids their headings carry, tree-wide" (#4628) and "Divide the remaining large layers into sections" (#4629) both rewrite:

- the §4.1 *Needs:* line (line 547), to “ImaginaryQuadraticClassNumber §1.3, §§2.1–2.3 (gap:quadratic-class-number-upper-bound)”;
- the Layer 4 Dependencies line (line 623);
- the §5.1 *Needs:* line (line 641), which keeps “EllipticCurves Layer 3 (gap:supersingular-trace-classes)” and turns `LT.4` into `Layer 4`;
- the Layer 5 Dependencies line (line 783).

The description says that “the additions sit at the ends of layers, away from existing text”. That holds for the new supplier units, but in this folder every edit is made in place. The fix is one sentence in the description saying which pull request is rebased on which: for example, that #4628 and #4629 are rebased on this one and leave out the two closed gap tokens.

## N01 — §4.1 calls one supplier section by two labels

In §4.1 the route (line 538) cites ImaginaryQuadraticClassNumber “§2.3”, while the *Needs:* line (line 547) and the Layer 4 Dependencies line (line 623) say “H2.1–H2.3”. Both labels resolve through that roadmap's “Former numbering” note. Using its current numbers (§1.3, §§2.1–2.3) everywhere would make them consistent.

## N02 — Untouched text: README, throughout: locators into a text extraction

There are 89 locators of the form “BKO21 line 339” (for example §4.1 line 536, §5.4 line 675), and the References note at line 1178 explains them. A reader holding the published article cannot resolve them. The theorem and printed-page locators next to them are enough, so the `line N` parts could be dropped in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.1 route: h(d)<p for p≥53 from ImaginaryQuadraticClassNumber §2.3 (line 538) | p=53; p=3; the classes of −3 and −4 modulo 8 | p=53: a=2, k=1, a+kp=55, d=−55≡1 (8), (−55/53)=(−2/53)=−1, h(−55)=4; bound √55(1+log55)/π≈11.8 | true | none |
| Bound at the threshold \|d\|<8p, p=53 (Check, line 545) | \|d\|<424 with 1+log, and with 2+log | (1+log424)√424/π≈46.21; (2+log424)√424/π≈52.761<53; (2+log x)/√x decreasing for x>1 | true | none |
| ImaginaryQuadraticClassNumber §2.3 contract (line 1174) | log bound; w; D=−7, −23 | L(1,χ)≤∫₁ⁿdt/t+∫ₙ^∞n/t²=1+log n; h=w√\|D\|L(1,χ)/2π; −3≡5 and −4≡4 (8), so w=2; h(−7)=1≤2.48, h(−23)=3≤6.31 | the 1+log bound implies the 2+log bound | none |
| `exists_auxiliaryQuadraticField` (headline; the route proves it) | `#check` against README §4.1; p=2; p=53 | Binders p, hp, hp2 kept, clauses match; p=2: (2)=PQ contradicts (2) prime; p=53: ℚ(√−55), 2 splits, 53 inert, 4 is prime to 53 | true | none |
| §5.1 route: trace-zero curve over 𝔽_p from AbelianVarietiesOverFiniteFields §4.6 | q=p (a₀=1); q=p², p≡1 (4); y²+y=x³ at p=5, 2 | a₀ odd admits a=0; q=p², p≡1 (4) excludes 0 (route uses 𝔽_p); #E(𝔽₅)=6, a₅=0; #E(𝔽₂)=3, a₂=0; Δ=−27 is a unit at 5 | true | none |
| §5.4 and contract line 1150: EllipticCurves Layer 5 twist counts | p=5, 7, 11, 13, 47; derivation from the mass formula | N(2p)=m+d+e=(p−1+8d+6e)/12=(p+6−4(−3/p)−3(−1/p))/12; p=5: 1,2,0; p=7: 1,0,2; p=11: 2,2,2; p=13: 1,0,0; p=47: 5,2,2 | agrees with the 5.4 Checks and the supplier | none |
| EllipticCurves Layer 3 unit, cited for rationality and scalar Frobenius | π_F of a supersingular W/𝔽_(p²); y²=x³−x at 7; j=0 at 5 | [p]=u′∘π_F, so π_F=[p]∘u and trace=p·tr(u); over 𝔽₄₉, t₂=0−14=−14, Frobenius [−7]; trace ±5 gives u of order 6 or 3, not scalar | true | none |
| §5.3 (sample target next to the change): BKO21 Lemma 5.1 sign | a_q=±2p at p=5 | (φ∓p)²=0 gives φ=±p, so the parameter is ±p (the source prints ∓p); #A(𝔽₂₅)=16 at t=10 and 36 at t=−10 | the README's correction is right | none (source issue) |
| Scope bullet (line 1078) | owners named in it against the suppliers | EC Layer 3 unit: (i) j^(p²)=j, (ii) scalar Frobenius; EC Layer 5 unit: N(t) for p≥5; AVOFF §4.6: a=0; ModularCurvesPartII §12.1: mass | each owner states what it is credited with | none |

- Previous findings: R01 of the previous review (`letI` in the headline's signature) is repaired. `Suggested.lean` line 63 reads “∃ (K : Type) (_ : Field K) (_ : NumberField K),”, and no `letI` remains.
- Source locators checked against BKO21: 5 (Lemma 3.1 and its proof, p.950; §5.0.1, p.955; Lemma 5.1(i)–(ii), p.956; proof of Lemma 5.2(ii)–(iii), p.957, including the N(t) formulas). The printed pages are read from the running heads. The seeded sample has no target in a changed passage, so of the sample only §5.3 was checked.
- Cross-roadmap citations resolved: 5. ImaginaryQuadraticClassNumber §2.3 (the log bound) and its Former numbering note on main. AbelianVarietiesOverFiniteFields §4.6 on main, unchanged at the heads of #4172, #4628 and #4629. The EllipticCurves Layer 3 and Layer 5 units at this head. ModularCurvesPartII §12.1 is unchanged by the diff.
- Ownership against the open heads: ImaginaryQuadraticClassNumber is unchanged by #4628 and #4629, and no open pull request drops an id this README cites. The renamed contract heading “From TauCetiRoadmap.EllipticCurves” is linked from nowhere on main or at any open head.
- Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts (main and its open heads) and ModularIwasawaMainConjecturesPartII. None of them states trace-zero existence, the supersingular twist counts or a class-number upper bound. LubinTateFormalModulesAndQuasiCanonicalLifts §4.4 (scalar Frobenius at trace ±2p) is the supplier of §5.3. The new EllipticCurves Layer 3 unit also states its finite-field half; that is for the EllipticCurves review. Nothing is shared with the changed passages.
- Dependency check, run as prescribed: `depcheck: 48 roadmaps, 188 edges, 0 problem(s)`, with no UPWARD or CYCLE line. AbelianVarietiesOverFiniteFields comes after this roadmap in the merge order (435 against 382), but both are on main, so the new edge is allowed for a revision.
- Automatic checks at this head: all passed. The only note is about form (the bare `import Mathlib`), which is never a remark. Elaboration of `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, with `sorry` the only warning. A scratch copy with `#check @exists_auxiliaryQuadraticField` gives the elaborated type that is compared in the table.
- Board bookkeeping (no change asked of the pull request): the roadmap's design plan still records `supersingular-trace-classes` and `quadratic-class-number-upper-bound` as gaps, which the README no longer declares.

Source independence: changed passages only; 9 changed passages compared with 1 source (BKO21: proof of Lemma 3.1, §5.0.1, Lemma 5.1, proof of Lemma 5.2). Nothing is shared beyond the forced N(t) formulas. Largest share BKO21, 107 of 181 source mentions. Contents not compared: the diff adds, removes or reorders no layer.

Research link: the headline is Rubin's integral signed decomposition of anticyclotomic local units at an inert supersingular prime, conjectured by Rubin (1987) and proved by Burungale, Kobayashi and Ota (2021). InertAnticyclotomicCMMainConjecture uses both main theorems. This rests on the README's Summary and BKO21 §§3 and 5.

## Not verifiable

- Wiles78 and Kato93: settled as uncertified. The change does not touch them and they were not requested again.
- The seven gaps that stay declared are contracts, not library results, and this round certifies nothing about them.

## Source issues

- **Error** in BKO21 at Lemma 5.1(ii), p.956: the source says a lift of a curve with trace ±2p over 𝔽_(p²) has Honda type ±x²+p and Lubin–Tate parameter ∓p; it should be type p∓x² and parameter ±p, since its own proof gives Frobenius ±p; affects a stated result.

## For the human reviewers

- none
