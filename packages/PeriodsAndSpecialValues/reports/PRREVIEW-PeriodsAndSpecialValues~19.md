# Review of PeriodsAndSpecialValues (pull request #6510 at 39a3c85)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `d31cf75`. The fifteen changed lines replace citations of MotivesAndAlgebraicCycles Layer 2 (MC.2) by §§2.1–2.8, which is exactly what that layer held at the merge base; every cited section resolves and still states what each citing section uses, and no statement, Check or Lean declaration of this roadmap changes. Accepted with no finding. There are two small corrections (the supplier contract still names the whole of Layer 2, now with the crystalline realization; two open revisions of this README conflict with the change and no order is stated) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The supplier contract for MotivesAndAlgebraicCycles still names all of Layer 2, which this pull request extends by the crystalline realization of §2.9, while every changed *Needs:* line names §§2.1–2.8

The contract is where a reader looks up what this roadmap takes from a supplier. After the merge, the heading "MotivesAndAlgebraicCycles Layer 1, MC.2 and Layers 3–6" (line 2466), the sentence under it beginning "MC.2 supplies" (line 2468) and the prerequisites summary "MC.2 realizations" (line 2416) list the crystalline realization among the inputs, but no section uses it. At this head, MotivesAndAlgebraicCycles Layer 2 (MC.2) holds §§2.1–2.9, and the fifteen changed lines cite §§2.1–2.8.

Replacing "MC.2" by "§§2.1–2.8" in those three places would make the contract agree with the *Needs:* lines. No roadmap on `main` or in an open pull request links to the heading's anchor. The other mentions of MC.2, inside statements and routes (for example in PS.0.1, PS.1.5, PS.3.2, PS.3.3a and PS.8.12, lines 54, 338, 641, 690 and 1576), remain true because §§2.1–2.8 lie in MC.2, so they can stay.

## C02 — Two open revisions of this README conflict with this change on the lines it edits, and the description does not say which is rebased on which

The pull request that divides the remaining large layers into sections (#4629) rewrites the Layer PS.1 Dependencies paragraph (line 465) and the prerequisites sentence (line 2416). The one that closes the declared supplier gaps of the automorphic roadmaps (#4856) rewrites the Layer PS.8 Dependencies paragraph (line 1825). This pull request changes lines 465 and 1825, so whichever merges second must be rebased. The first of the two also adds a section, PS.1.9 on Hecke motives of algebraic Hecke characters, whose *Needs:* line cites "MotivesAndAlgebraicCycles … MC.2 (realizations)". Once both merge, that section would wait for §2.9 after all.

One sentence in the description would settle the order. For example: this pull request is rebased on whichever of the two merges first, and then applies the same substitution to the MC.2 citations that revision adds.

## N01 — The *Needs:* line of PS.3.3a (line 714), which this change edits, still omits BorelRegulators §1.1

The section uses that section's Tate-divided coordinate structure (line 692). Adding "§1.1 (the embedding space and its integral coordinates)" to the BorelRegulators item would complete the line. The omission predates this change and was noted in earlier reviews.

## Previous findings

The previous review read the supplier-gap revision of this roadmap (#4856), not this pull request, and had no finding. Its C01 and N03 concern the uniqueness statement of PS.8.4, and its N01 concerns PS.9.24. That text exists only at that revision's head, not here. Its N02, on BorelRegulators §1.1, is not repaired; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| The substitution MC.2 → §§2.1–2.8 (all 15 lines) | Layer 2 of MotivesAndAlgebraicCycles at `d31cf75` and at this head | base: §§2.1–2.8 only; head: §§2.1–2.9; between them §§2.1–2.8 differ only in §2.7 (operations paragraph and *Needs:*) | the narrowed citation covers exactly what was cited before | none |
| PS.0.1 Check, H¹(𝔾_m), against MotivesAndAlgebraicCycles §2.6 | β(dz/z) on the positive loop | §2.6 Check: period 2πi, so β = [2πi]; PS.0.1: I = β⁻¹ = [(2πi)⁻¹] | agree | none |
| PS.0.1 rank-one coordinate Check | I(b) = αd; b ↦ 2b; d ↦ 2d | I(2b) = 2α·d gives 2α; I(b) = (α/2)·(2d) gives α/2 | as stated | none |
| PS.0.2 Checks (F∞, d^±) | ℚ(0); H¹ of an elliptic curve over ℚ (p = 1, q = 0) | ℚ(0): F∞ = 1, d⁺ = 1, d⁻ = 0; H^{1,0} ⊕ H^{0,1} swapped: eigenvalues +1, −1, d⁺ = d⁻ = 1 | agree | none |
| PS.3.3a Euler factors from §2.7's permutation realization | F = ℚ(i), j = 2: p = 2 ramified, 3 inert, 5 split | 2: invariants 1-dim, (1 − 2^(−2−s))⁻¹; 3: f = 2, 1 − 9^(−2)T², (1 − 9^(−2−s))⁻¹; 5: (1 − 5^(−2−s))⁻² | matches ζ_F(s + 2) | none |
| PS.8.12 statement and Checks (cites only §§2.1–2.8) | (1,…,1); λ = ±1/5; group order; b₃ | φ = 5λ + 1 and ∂_iφ = 5λ + 1; 1 + 5⁵(−1/5)⁵ = 0, at 1/5 it is 2; 5⁴/5 = 125; 2(1 + 101) = 204 | as stated | none |
| Seeded sample: fixed-fibre projective map, ρ_S | Park Def. 3.1 with \|v\| = s, \|β\| = 1, S = tφ, γ = π | (−1)^s s!·x^u t^s/(π^s t^s φ^s)·1/(ℏ⁵·ℏπtφ) = (−1)^s s! x^u/(ℏ⁶π^(s+1)tφ^(s+1)) | matches README display | none |
| Seeded sample: residue coordinates, R | δr_s = −(s+1)r_s + (s+1)r_(s+1); u_s ↦ (−1)^s s! r_s | δr₀ = (−1,1,0,0); δ²r₀ = (1,−3,2,0); δ³r₀ = (−1,7,−12,6); det R = 1·1·2·6 = 12; D = diag(1,−1,½,−⅙)R has det 1 | as stated | none |
| Seeded sample: R modulo 3 and 7 | diagonal (1,1,2,6) | mod 3: diagonal (1,1,2,0), rank 3; 12 ≡ 5 mod 7, rank 4 | as stated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| PS.0.1 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: §2.3 realization of motives, §2.5 normalized comparisons, §2.6 Betti and de Rham realizations | changed |
| PS.0.1 | ComplexComparisonPartII C5 | yes, Layer C5 (C5.1, C5.4) | heading matches the use | unchanged words |
| PS.0.1 | PadicMeasuresIwasawaAlgebras §5.1 | yes, "Determinant lines of perfect complexes" | yes | unchanged words |
| PS.0.2 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: §2.2 Weil axioms, §2.6 Betti realization along σ | changed |
| PS.0.2 | ComplexComparisonPartII C5 | yes | yes | unchanged words |
| PS.1.5 | DirichletPadicLFunctions Layer 0 | yes | yes | unchanged words |
| PS.1.5 | MotivesAndAlgebraicCycles Layer 1, §6.10 | yes, §6.10 "Artin and pure Tate acceptance cases" | yes | unchanged words |
| PS.1.5 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: §2.6 H⁰_dR of a finite étale algebra, §2.7 Galois action | changed |
| PS.1.5 | AutomorphicLFunctionsAndLocalFactors AL.1, AL.5 | yes, AL.1.3 epsilon factors, AL.5.1 Euler corrections | yes | unchanged words |
| PS.1.6 | EllipticIntegrals Milestones 1 and 3 | yes | yes | unchanged words |
| PS.1.6 | ModularSymbolsPadicLFunctions §§1.1–1.2 | yes | yes | unchanged words |
| PS.1.6 | AutomorphicLFunctionsAndLocalFactors AL.5 | yes | yes | unchanged words |
| PS.1.6 | MotivesAndAlgebraicCycles Layer 1 and §§2.1–2.8 | yes | yes: projectors; §2.3 realization of projector images | changed (was Layers 1–2) |
| PS.1.6 | ModularCurvesPartII §§14.1–14.4a, 16.1–16.4 | yes | yes | unchanged words |
| PS.1.6 | AlgebraicModularFormsAndSerreWeights §6.1 | yes | yes | unchanged words |
| PS.1.6 | WeightsInEtaleCohomology §§5.2, 5.5 | yes | yes | unchanged words |
| PS.1.6 | ModularForms Layer 8 | yes; its earlier-label table sends modular symbols to Tau Ceti's period map and §8.0 | yes | unchanged words |
| PS.1.8 | NeronModelsAndSemistableAbelianVarieties §6.10 | yes | yes | unchanged words |
| PS.1.8 | WeilConjectures WC.1 | yes | yes | unchanged words |
| PS.1.8 | EtaleDualityAndPerverseSheaves Layer 0, §§0.5–0.6 | yes; this pull request adds §1.4 there and leaves Layer 0 as it was | yes | unchanged words |
| PS.1.8 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: §2.2 Poincaré pairings, §§2.5, 2.7 comparisons preserving cup and trace | changed |
| PS.3.2a | ArithmeticKTheory §§3.3–3.4 | yes | yes: §3.3 rational localization O_F → F for n ≥ 2; §3.4 ρ(2j−1) = d_j (r₁ + r₂ for odd j, r₂ for even), K_(2j)(F) torsion | unchanged words |
| PS.3.2a | BorelRegulators §§2.1–2.3, 6.0a–6.3 | yes | yes: §§2.2–2.3 r_Bo and its real isomorphism; §6.1 V_j(F) ≅ H¹_D by P_(j−1); §6.2 det ratio (−2)^(d_j); §6.3 ψ^a = a^j | unchanged words; BorelRegulators names PS.3.2a as consumer |
| PS.3.2a | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: §2.6 Betti ℚ^(Hom(F,ℂ)) and H⁰_dR = F for finite étale schemes; Tate lines T_B = (2πi)ℚ, t_dR ↦ (2πi)⁻¹t_B | changed; §2.6 not altered by this pull request |
| PS.3.2a | NumberFieldArithmetic (completed) | yes | yes | unchanged words |
| PS.3.3a | BorelRegulators §§5.3–5.4, 6.1–6.2 | yes | yes; §1.1 is used but not listed (N01) | unchanged words |
| PS.3.3a | ArithmeticKTheory §3.4 | yes | yes | unchanged words |
| PS.3.3a | MotivesAndAlgebraicCycles §§2.1–2.8 and §6.10 | yes | yes: §2.7 permutation representation of a finite étale scheme | changed |
| PS.3.3a | NumberFieldArithmetic (completed) | yes | yes | unchanged words |
| PS.6.1 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: realizations of an actual motive, §§2.6–2.7 | changed |
| PS.6.1 | SelmerIwasawaCohomology §2.9, §§4.7, 4.9 | yes | yes | unchanged words |
| PS.6.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P3, R07.P5 | yes | yes | unchanged words |
| PS.8.1 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes, fibrewise realizations | changed |
| PS.8.1 | SchemeAndStackFoundations §§1.17, 1.23, 4.11 | yes | yes | unchanged words |
| PS.8.1 | StableReduction Layer 4 | yes | yes | unchanged words |
| PS.8.12 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: §2.2 cup and Poincaré pairing, §2.6 de Rham realization in characteristic zero | changed |
| Dependencies of Layers PS.0, PS.1, PS.3, PS.6, PS.8 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes | changed item; the other items of these paragraphs are unchanged |

- Source locators checked against the text: 10 in Park, for the seeded sample, which lies in untouched text (lines 1755 and 1768). They are Definition 3.1 p. 433; (1.1) p. 423; Lemmas 2.2–2.3 and Proposition 2.4 pp. 430–431; Definition 4.8 and Remark 4.9 p. 442; Theorem 4.11 p. 443; Corollary 4.12 p. 445 (hypotheses: val ℏ > 0, smooth complete intersection); Proposition 5.2 p. 449. Printed page = marker + 419. The README flags no locator as unverified, and the diff adds none.
- Cross-roadmap citations resolved: 37 rows (the table), on `main` at 4d6027c. There MotivesAndAlgebraicCycles, PeriodsAndSpecialValues, EtaleCohomologyFoundations and BorelRegulators equal the merge base. MotivesAndAlgebraicCycles was also read at this head.
- Record: the merge base has 10 layers, and the head keeps all of them with their titles; no heading or Lean declaration is removed. `Suggested.lean` is unchanged.
- Automatic checks at this head: every check passed (only the note on the bare `import Mathlib`). No file outside the six named roadmap folders is changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PeriodsAndSpecialValues/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else. The file is unchanged since the merge base, and the elaborated signatures show no lost binder.
- Dependency check, in full: `depcheck: 33 roadmaps, 161 edges, 0 problem(s)`.
- Pull-request text against this head: the item "Fifteen citations of the realization layer … No statement changes" holds (15 lines changed, each a substitution in a citation). The order sentence and the dependency-check sentence hold for this roadmap. The conflicts with two open revisions are not mentioned (C02).
- Headline theorems: unchanged by this change; the module docstring of `Suggested.lean` is unchanged and still accurate for the suppliers it names.

Overlap check: read BorelRegulators, KatoEulerSystems and NoncommutativeAndEquivariantIwasawa; the list by results and headings is empty. Nothing is shared. The sections this pull request adds elsewhere are owned by their roadmaps and none restates an object of this roadmap: MotivesAndAlgebraicCycles §2.9, CrystallineCohomology §CR.3.6, EtaleDualityAndPerverseSheaves §1.4, CrystallineCohomologyPartII §4.7 and CohomologyComparisons §6.16a. The log-crystalline Frobenius of PS.8.17 comes from CrystallineCohomology CR.6.3 and CR.7, not from §2.9. The change adds no object to this roadmap.

Source independence: changed passages only. 0 passages compared: the 15 changed lines are lists of citations and carry no prose taken from a source. Largest shares are BF and Deligne, about 28 and 27 of roughly 245 locators by a pattern count. The diff adds, removes or reorders no layer, so the contents were not compared.

Research link: Layers PS.0–PS.6 state Deligne's conjecture (Deligne, 1979), Beilinson's conjecture and the Bloch–Kato (1990) and Burns–Flach (2001) Tamagawa number conjectures, and prove Borel's theorem in the fundamental line. PS.9 is Brown's theorem on motivic multiple zeta values (B, 2011). This line rests on the README's Summary and its sources.

## Not verifiable

- BG, BK and Deligne (uncertified) and Tate-legal (waived) are cited only in untouched text; none was read.
- The mathematics of the untouched targets was not audited again.

## Source issues

- none

## For the human reviewers

- none
