# Review of PeriodsAndSpecialValues (pull request #6510 at 2461105)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `d31cf75`. The fifteen changed lines replace citations of MotivesAndAlgebraicCycles Layer 2 (MC.2) by §§2.1–2.8, which is that layer as it stood before this pull request added §2.9; each of the fifteen was checked against §§2.1–2.8 at this head, which still state what the citing sections use, and no statement, Check or Lean declaration of this roadmap changes. Accepted with no finding. There is one small correction (the supplier contract and the prerequisites summary still name all of MC.2) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The supplier contract for MotivesAndAlgebraicCycles still names all of Layer 2, which now contains the crystalline realization of §2.9, while every changed *Needs:* line names §§2.1–2.8

A reader who looks up what this roadmap takes from MotivesAndAlgebraicCycles finds two answers. The fifteen changed lines say §§2.1–2.8. The contract heading "MotivesAndAlgebraicCycles Layer 1, MC.2 and Layers 3–6" (line 2466), the sentence under it beginning "MC.2 supplies" (line 2468) and the prerequisites summary "MC.2 realizations" (line 2416) say the whole layer, and at this head that layer runs to §2.9; no section of this roadmap uses §2.9.

Writing "§§2.1–2.8" for "MC.2" in those three places would make the contract agree with the *Needs:* lines. The mentions of MC.2 inside statements and routes (for example in PS.0.1, PS.3.2a and PS.8.12, lines 56, 641 and 1576) stay true, since §§2.1–2.8 lie in MC.2, and can remain.

## N01 — The *Needs:* line of PS.3.3a (line 714), which this change edits, omits BorelRegulators §1.1

The section's route uses that section (line 692, the two rational structures). Adding "§1.1 (the embedding space and its integral coordinates)" to the BorelRegulators item would complete the line. The omission is older than this change.

## Previous findings

The previous review read this pull request at `39a3c85` and had no finding. This folder is unchanged since that head; between the two heads MotivesAndAlgebraicCycles changed only in §2.9 and in its scope, contract and reference lines for §2.9, and CrystallineCohomologyPartII changed, so nothing this roadmap cites moved.

- Its C01 (the contract still names all of MC.2): not repaired; "### MotivesAndAlgebraicCycles Layer 1, MC.2 and Layers 3–6" stands at line 2466. It is C01 above.
- Its C02 (two open revisions conflict and no order is stated): repaired in the description, whose shared-folders paragraph now lists this folder as also changed by three open pull requests and says that whichever of two merges second is rebased onto the first.
- Its N01 (BorelRegulators §1.1 missing from the *Needs:* line of PS.3.3a): not repaired; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| The substitution MC.2 → §§2.1–2.8 (15 lines) | Layer 2 of MotivesAndAlgebraicCycles at `d31cf75`, `39a3c85` and this head | base: §§2.1–2.8; head: §§2.1–2.9; hunks since `39a3c85` start at line 520, inside §2.9 | the narrowed citation covers what was cited before | none |
| PS.0.1 Check, H¹(𝔾_m), against §2.6 | dlog z on the positive loop | §2.6 Check: period 2πi, so integration matrix [2πi]; PS.0.1: I = [(2πi)⁻¹] | agree | none |
| PS.0.2 Checks (F∞, d^±) | ℚ(0); H^{1,0} ⊕ H^{0,1} | ℚ(0): F∞ = 1, d⁺ = 1, d⁻ = 0; swapped pair: eigenvalues +1, −1, one dimension each | as stated | none |
| PS.3.2a, dim B⁺ = N − d_j | ℚ with j = 2, 3; ℚ(i) with j = 2 | ℚ, j=2: F∞ = +1, B⁺ = 1 = 1 − 0; j=3: F∞ = −1, 0 = 1 − 1; ℚ(i): swap, 1 = 2 − 1 | agree | none |
| PS.3.3a Euler factors from §2.7's permutation representation | ℚ(i), j = 2, primes 2, 3, 5 | 2: one invariant line, (1 − 2^(−2−s))⁻¹; 3: (1 − 9^(−2−s))⁻¹; 5: (1 − 5^(−2−s))⁻² | ζ_F(s + 2) | none |
| PS.8.12 smoothness and Checks | singular-point equations; (1,…,1); group order | 5λx_i⁵ = −P for all i gives (−5λ)⁵ = 1, i.e. 1 + 5⁵λ⁵ = 0; φ(1,…,1) = 5λ + 1; 5⁴/5 = 125 | as stated | none |
| Seeded sample: fixed-fibre projective map, ρ_S | Park Def. 3.1 with \|v\| = s, \|β\| = 1, \|α\| = 5, S = tφ, γ = π | (−1)^s s!·x^u t^s/(π^s t^s φ^s)·ℏ⁻⁵·(ℏπtφ)⁻¹ = (−1)^s s! x^u/(ℏ⁶π^(s+1) t φ^(s+1)) | equals the README display | none |
| Seeded sample: hypotheses of the comparison | Park Thm 4.11, Cor. 4.12 | source: val γ ≤ 1/(p−1), val ℏ > 0, smooth complete intersection; README: γ = π, ℏ of positive valuation, smooth quintic | covered | none |
| Seeded sample: residue coordinates, R | δr_s = (s+1)(r_(s+1) − r_s) | δr₀ = (−1,1,0,0); δ²r₀ = (1,−3,2,0); δ³r₀ = (−1,7,−12,6); det R = 1·1·2·6 = 12; det D = 1 | as stated | none |
| Seeded sample: the small prime | v_p(12) | v₃ = 1; v_p = 0 for p ≥ 7 | as stated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| PS.0.1 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: §2.3 realization of motives, §2.5 normalized comparisons, §2.6 Betti and de Rham | changed |
| PS.0.1 | ComplexComparisonPartII C5 | yes, Layer C5 with C5.1 | yes | unchanged words |
| PS.0.1 | PadicMeasuresIwasawaAlgebras §5.1 | yes, determinant lines of perfect complexes | yes | unchanged words |
| PS.0.2 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: §2.2 Weil axioms, §2.6 Betti realization along σ | changed |
| PS.0.2 | ComplexComparisonPartII C5 | yes | yes | unchanged words |
| PS.1.5 | DirichletPadicLFunctions Layer 0 | yes | yes, complex special values | unchanged words |
| PS.1.5 | MotivesAndAlgebraicCycles Layer 1, §6.10 | yes | yes, projectors; Artin acceptance cases | unchanged words |
| PS.1.5 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: §2.6 H⁰_dR of a finite étale algebra, §2.7 permutation Galois representation | changed |
| PS.1.5 | AutomorphicLFunctionsAndLocalFactors AL.1, AL.5 | yes | heading matches the use | unchanged words |
| PS.1.6 | EllipticIntegrals Milestones 1 and 3 | yes | yes, Legendre integrals and relation | unchanged words |
| PS.1.6 | ModularSymbolsPadicLFunctions §§1.1–1.2 | yes | yes, period lines; algebraicity of critical values | unchanged words |
| PS.1.6 | AutomorphicLFunctionsAndLocalFactors AL.5 | yes | heading matches the use | unchanged words |
| PS.1.6 | MotivesAndAlgebraicCycles Layer 1 and §§2.1–2.8 | yes | yes: §1.1 projectors, §2.3 realization of projector images | changed (was Layers 1–2) |
| PS.1.6 | ModularCurvesPartII §§14.1–14.4a, 16.1–16.4 | yes | headings match the use | unchanged words |
| PS.1.6 | AlgebraicModularFormsAndSerreWeights §6.1 | yes | yes, rank-two cohomological summand | unchanged words |
| PS.1.6 | WeightsInEtaleCohomology §§5.2, 5.5 | yes | yes, Kuga–Sato projector; classical compactification | unchanged words |
| PS.1.6 | ModularForms Layer 8 | yes | heading read only | unchanged words |
| PS.1.8 | NeronModelsAndSemistableAbelianVarieties §6.10 | yes | yes, compatible system of an abelian variety | unchanged words |
| PS.1.8 | WeilConjectures WC.1 | yes, §1.4 cohomological determinant comparison | yes | unchanged words |
| PS.1.8 | EtaleDualityAndPerverseSheaves Layer 0, §§0.5–0.6 | yes; this pull request leaves Layer 0 as it was | yes, duality | unchanged words |
| PS.1.8 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: §2.2 Poincaré pairings, §§2.5, 2.7 comparisons preserving cup and trace | changed |
| PS.3.2a | ArithmeticKTheory §§3.3–3.4 | yes | headings match the use (rational equivalence; ranks) | unchanged words |
| PS.3.2a | BorelRegulators §§2.1–2.3, 6.0a–6.3 | yes | yes; BorelRegulators names PS.3.2a as consumer of these | unchanged words |
| PS.3.2a | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: §2.6 Check on finite étale K/k, Tate line t_dR ↦ (2πi)⁻¹t_B | changed |
| PS.3.2a | NumberFieldArithmetic (completed) | yes | yes | unchanged words |
| PS.3.3a | BorelRegulators §§5.3–5.4, 6.1–6.2 | yes | yes; §1.1 is used and not listed (N01) | unchanged words |
| PS.3.3a | ArithmeticKTheory §3.4 | yes | yes | unchanged words |
| PS.3.3a | MotivesAndAlgebraicCycles §§2.1–2.8 and §6.10 | yes | yes: §2.7 permutation representation | changed |
| PS.3.3a | NumberFieldArithmetic (completed) | yes | yes | unchanged words |
| PS.6.1 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: §§2.6–2.7 realizations in characteristic zero; §2.9 concerns characteristic p only | changed |
| PS.6.1 | SelmerIwasawaCohomology §2.9, §§4.7, 4.9 | yes | headings match the use | unchanged words |
| PS.6.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P3, R07.P5 | yes | heading of R07.P3 read | unchanged words |
| PS.8.1 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes, fibrewise realizations | changed |
| PS.8.1 | SchemeAndStackFoundations §§1.17, 1.23, 4.11 | yes | yes: quotients, coarse spaces, modifications | unchanged words |
| PS.8.1 | StableReduction Layer 4 | yes | yes, blowups | unchanged words |
| PS.8.12 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: §2.2 cup and Poincaré pairing, §2.6 de Rham realization | changed |
| Dependencies of Layers PS.0, PS.1, PS.3, PS.6, PS.8 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes | changed item only |

- Source locators checked against the text: 6 read in Park for the seeded sample, which lies in untouched text (lines 1755–1773): (1.1) p. 423, Definition 3.1 p. 433, Definition 4.8 and Remark 4.9 p. 442, Theorem 4.11 p. 443, Corollary 4.12 p. 445, Proposition 5.2 p. 449 (Park lines 198, 667, 1173, 1233, 1345, 1568; printed page = marker + 419, read from the running head at Park line 177). Lemmas 2.2–2.3 and Proposition 2.4 were located on pp. 430–431. The README flags no locator as unverified and the diff adds none.
- Library declarations opened: none; the change touches no declaration and `Suggested.lean` is identical to the merge base.
- Cross-roadmap citations resolved: the 37 rows above, on `main` at 77b4687; MotivesAndAlgebraicCycles §§2.1–2.8 read in full at this head, the other suppliers by their section headings.
- Record: the merge base has 10 layers and the head keeps all with their titles; no heading and no Lean declaration is removed.
- Automatic checks at this head: all passed (one note on the bare `import Mathlib`). No file outside the six named roadmap folders is changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PeriodsAndSpecialValues/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else.
- Dependency check, in full: `depcheck: 33 roadmaps, 161 edges, 0 problem(s)`.
- Pull-request text against this head: "Fifteen citations of the realization layer … name its sections 2.1 to 2.8 … No statement changes" holds (15 lines, one substitution each); the order-of-supply and shared-folder paragraphs hold for this roadmap. Headline theorems and the module docstring are unchanged.

Overlap check: read BorelRegulators, KatoEulerSystems, NoncommutativeAndEquivariantIwasawa; nothing shared. BorelRegulators names PS.3.2a and PS.3.3a as consumers of the sections they cite; the other two do not mention this roadmap; the list by results and headings is empty. The change adds no object here, and MotivesAndAlgebraicCycles names this roadmap only as a consumer.

Source independence: changed passages only; 0 passages compared, since the 15 changed lines are lists of citations with no prose from a source. Largest share BF, about 26 of roughly 100 locators counted by pattern (Deligne about 24). The diff adds, removes or reorders no layer, so contents were not compared.

Research link: Layers PS.0–PS.6 state Deligne's conjecture on critical values (Deligne), Beilinson's conjecture and the Tamagawa number conjectures of Bloch–Kato (1990) and Burns–Flach (2001), and prove Borel's theorem in the fundamental line; PS.9 is Brown's theorem on motivic multiple zeta values (B, 2011). Rests on the README's Summary and source list.

## Not verifiable

- BG, BK and Deligne (cited by locator without a readable text) and Tate-legal (waived) occur only in untouched text; none was read.
- The statements of Park Lemmas 2.2–2.3 and Proposition 2.4 were located but not compared with the README's use of them; the untouched targets outside the seeded sample were not audited again.

## Source issues

- **Misprint** in Park at Corollary 4.12, p. 445 (also §4.2, p. 442): the source says the corollary holds under the assumptions of "Proposition 4.11"; it should be Theorem 4.11, the label that statement carries on p. 443; affects nothing.

## For the human reviewers

- none
