# Report: TARGET-PlacedFormatsAndFrequencyMeasuresPartIII

## Verdict

`part-ii`. Name PlacedFormatsAndFrequencyMeasuresPartIII; base PlacedFormatsAndFrequencyMeasures, the base convention the board uses for later parts of a family, as for Part II.

Why:
- The target is the third part of a three-part family. It continues Parts I and II in the same direction:
  - it studies Part II's measures π_V, ν_t and Λ_V (Part II 2.3);
  - it builds label factors of Part I (3.7–3.8) from polynomial taps on Part I's Cartesian decompositions and scored layouts;
  - it multiplies mask factors by Part I's cash (3.8(c)) and tests them by Part I's recoverability (3.9(b)).
- It is not a duplicate. The core is owned nowhere: shells, the series and moment calculus of ν_t, Riemann sums and the convergence ν_t → Λ_V, static replication, graphs of positive linear functionals, polynomial taps and systems, masks and available functions.
- Several filed clauses are already stated by open roadmap pull requests (below). target.md requires citing them.
- It is not a merge. No open board target or design plans any of its objects. The Part II triage explicitly puts this part's contents out of Part II's scope.

## What I searched, and what I found

### The family on the board

- Part I design: the board PR #50443, head efffc2f, packages/PlacedFormatsAndFrequencyMeasures/design/README.md.
  - Ids are k.n = filed §n, plus Layer 0.
  - I verified every Part I id that Part III cites: 1.1(a) (F1)–(F3), 1.3(a), 2.5, 2.6(a), 3.7(d), 3.8(a), 3.8(c) cash, 3.9(b) recoverability, 4.12.
- Part II: packages/PlacedFormatsAndFrequencyMeasuresPartII/target.md (verdict `part-ii`).
  - Ids are k.n = filed §n.
  - Part III's citations §§2(b), 2(c), 3(a)–(c) and 18 become 1.2(b)–(c), 2.3(a)–(c) and the closing comparison.
  - Its design job (#50463) is claimed and has no README yet.
- TARGET-SpectralGatesAndWittVectorTests (#50385): I read its issue body (gh issue view). It defines "P2 = PlacedFormatsAndFrequencyMeasuresPartII" and cites no section of Part III.

### Consolidation with the other open targets and designs

I compared by object (measures, hinges, positive functionals, polynomial taps, masks, prices). I grepped every board target.md and filed.md for "max-affine", "min–max function", "ν_t", "frequency measure", "Lévy measure", "logistic law", "positive linear functional", "static replication" and "stop-loss". The hits:
- The ArithmeticTensorProductFormula family targets: these are open roadmap PRs, treated below.
- SlopeLawsAndMaximisers (#47119, blocked): stop-loss transforms of finite measures with finite first moment. It shares no object, since N_s is infinite and §2(f) is one computation.
- HeightBoundedTensorPrices (#47898): means as positive functionals on bounded functions. This is a different object.
- TensorCompatibleDegreeExtensions: it cites SlopeLawsAndMaximisers.

None of them plans the objects of this target. No merge.

### Ownership: roadmaps on main and open roadmap pull requests

Read with `roadmaps show`, and searched with `roadmaps grep` and local grep on main.

- **ArithmeticTensorProductFormulaPartII (PR #7877), Layer 1.** This owns most of filed §§1–3:
  - 1.1: ν_t and Λ, identical to Part II's measures.
  - 1.3(b): Λ = ν_t + ∂_t, with ∂_t of mass at most 1/t, so ν_t ≤ Λ. The filed §3(c) has C ≤ 4√2; this gives C = 1.
  - 1.4(c): dilations (filed §1(c)(2) and §2(b)).
  - 1.4(d): tails, σ-finiteness and absolute continuity (filed §1(c)(3)–(4)).
  - 1.4(g): the density of Λ, which is the filed κ_V.
  - 1.5(f): the hinge formula, the filed §2(e) word for word.
  - The remark after 1.5: the line density of ν_t (filed §2(f)).
  - Layer 6 (taps, books, devices, masks in one row variable), 7.1 (gain) and 7.4 (the one-row formula, by Riesz extension and RMK): comparisons for §§5 and 8–10.
  - §3.3(c) law (5′) of crude prices: the filed ADDITION to ArithmeticTensorPrices §8.3 (A5).
- **ArithmeticTensorProductFormula (PR #7719).**
  - §11.5(7) determines a measure by its hinge integrals on a separable Hilbert space. Filed §4(a) is a Deduction from it: restrict to V ∖ {0}, then use Tonelli for integrability in b, with ∫(⟨x,a⟩⁺)²/2 dμ ≤ ‖a‖²∫‖x‖²dμ/2.
  - Its route steps 3–5 are the filed §4(c) route with χ = id and L = Q = 0.
  - §11.2 masks, with N(m) = ∫ (main − profile) dB_0, is base_1 of a mask with singleton lists on Site (a Check).
- **PressureLawsAndTaggedPackets (PR #7656) §1.2.** Λ with invariance, scaling, unit half-spaces and moment(slab) = log(b/a). The last is a one-sided case of filed §1(d).
- **StandardDistributions (main; PR #7877 adds §§3.11, 11.6).**
  - §10.1 is the logistic law, with Tau Ceti `TauCeti.Probability.charFun_logisticMeasure`. This is the char-function clause of the filed §2 general result. The filed home "Layer 3" has no logistic law.
  - §15.2: scalar stable Lévy measures.
  - §11.6 (at #7877): Gaussian scale mixtures M_E(ρ).
  - There is no isotropic stable measure.
- **InfinitelyDivisibleLawsAndTriangularArrays (main).**
  - §3.2: uniqueness on ℝ.
  - §8.1: self-decomposable laws and the criterion k(x)/|x|.
  - There is nothing on Hilbert spaces, and no logistic triplet.
- **LevyProcesses (main).** Real-valued only (Conventions: "values are real"). Layer 3 has subordinators. There is no subordination of Brownian motion.
- **ArithmeticTensorPrices (main).**
  - §8.3: flexible prices.
  - §8.4: local prices.
  - §9.1: scalars.
  - §9.2(a): the sum bound, which at m = 2 is the filed Deduction.
- **SpectralPointsOfPlacedTensors (main) §4.1.** Sum constants, one constant for all formats.
- **MultivariateMomentProblemsAndPositivstellensatze (main) §2.1.** Representation on adapted spaces, Schmüdgen Theorem 1.8. It uses the same Riesz extension and RMK steps as filed §5(c), but hinges are not adapted at infinity. So it is a comparison, not the owner.

`roadmaps grep` searches, over main and all open PR heads:
- "selfdecompos|self-decompos": only InfinitelyDivisibleLawsAndTriangularArrays §8.1 on main;
- "background driving": none;
- "isotropic stable|rotationally invariant stable|rotation-invariant stable|spherically symmetric stable|symmetric stable Lévy measure|multivariate stable": one false positive (EndoscopicTransferAndUnitaryTraceComparison, "stable perverse cohomologies");
- "subordinated Brownian|subordinat(ed|ion) of Brownian|Brownian motion subordinated": none;
- "Lévy–Khintchine.*Hilbert|Hilbert.*Lévy–Khintchine": none.

Local greps on main:
- "static replication|Carr.Madan|Breeden": none;
- "Riemann sums? … antitone|monotone|improper" and "antitone majorant": none;
- "polar (integration|coordinates) … homogen": none;
- the density exponent "−d−α" and "fractional Laplacian": only Riesz-gas and PDE roadmaps, no Lévy measure;
- "riesz_extension": MultivariateMomentProblemsAndPositivstellensatze only.

`roadmaps resolve` on target.md: every cross-roadmap citation and Lean name resolves.

### Libraries

**Tau Ceti.** I found every pinned name of the filing, with its namespace:
- `TauCeti.LevyTriplet` (Probability/InfinitelyDivisible/LevyTriplet.lean:66);
- `TauCeti.LevyTriplet.exponent` (Exponent.lean:303);
- `TauCeti.LevyTriplet.exponent_injective` (Uniqueness.lean:181);
- `TauCeti.Probability.stableLevyMeasure` (Stable/LevyMeasure/Basic.lean:68), with `_of_ne_zero`, `_Ioi` and `_Iio` at :81, :202 and :227;
- `TauCeti.Probability.stdGaussian_eq_withDensity_norm` (Gaussian/Density.lean:409);
- `Submodule.map_orthogonalProjectionOnto_stdGaussian` (Gaussian/Projection.lean:99);
- `TauCeti.Probability.stdGaussian_map_norm` (Chi/Gaussian.lean:80);
- `integral_id_chiMeasure` and `integral_sq_chiMeasure` (Chi/Moments.lean:115, :124);
- `charFun_laplaceMeasure` and `cdf_laplaceMeasure_eq` (Laplace/Basic.lean:733, :422), in TauCeti.Probability;
- `TauCeti.Probability.charFun_logisticMeasure` (Logistic/Transforms.lean:259).

Searched and absent:
- self-decomposability ("SelfDecomp", "selfdecomp", "isSelfDecomposable");
- any Lévy content in the Logistic folder;
- any multivariate stable law.

**Mathlib.** Every filed name exists. `Continuous.finset_inf'` and `Finset.le_inf'_iff` are generated by `@[to_dual]`, from Topology/Order/Lattice.lean:220 and Data/Finset/Lattice/Fold.lean:541.
- `RealRMK.rieszMeasure`, `integral_rieszMeasure` and `regular_rieszMeasure` are in MeasureTheory/Integral/RieszMarkovKakutani/Real.lean.
- `riesz_extension` is in Analysis/Convex/Cone/Extension.lean, and takes a `PointedCone`.
- `Submodule.existsUnique_from_graph` is in LinearAlgebra/LinearPMap.lean:978.

### Additions

- **A1 (isotropic stable Lévy measures).** Only special cases are stated:
  - d = 1 is Tau Ceti `stableLevyMeasure`;
  - α = 1 with m = √(2π) is ArithmeticTensorProductFormulaPartII 1.4(g).

  So the whole statement is the addition, to StandardDistributions Layer 15 (next free id). I checked the constants by the gamma integral: c = mα2^(α/2−1)π^(−d/2)Γ((d+α)/2) gives 1.4(g) at α = 1, m = √(2π). The d = 1 normalisation matches the Tau Ceti density Γ(1+α)sin(πα/2)/π·|x|^(−1−α).
- **A2 (logistic law).**
  - The characteristic function is cited, not added (SD §10.1, Tau Ceti).
  - The Lévy triplet, self-decomposability and the background driving Lévy density are stated nowhere. They are the addition, homed in InfinitelyDivisibleLawsAndTriangularArrays Layer 8 after §8.1, not in the filed SD Layer 3.
  - I checked that −k′ for k(x) = 1/(e^(x/s) − 1) is (4s·sinh²(x/(2s)))^(−1).
- **A3 (subordination).** Stated nowhere; LevyProcesses is scalar.
  - The measure piece is a change of variables in SD §11.6, and it is all 1.3(b) needs.
  - The process piece for V = ℝ could go to LevyProcesses Layer 3. For general V it is beyond the library.
- **A4 (LK uniqueness on Hilbert spaces).** Stated nowhere as a statement; ATPF §11.5(7)'s route proves the χ = id, L = Q = 0 case. Home caveat: IDLTA is scalar, and ATPF §11.5 argues against that home. It is not needed, since §4(a) is a Deduction.
- **A5 (uniform sum bound).** Already stated, as crude-price law (5′) of ATPF II §3.3(c). Recorded as a citation, not an addition.

### The filed formulas, checked

- §1(b): κ_V = √(2π)(2π)^(−d/2)·2^((d−1)/2)Γ((d+1)/2) = Γ((d+1)/2)/π^((d−1)/2), which is 1/2 at d = 2.
- §2(e) = ATPF II 1.5(f) with a′ = −a.
- §2(f): the antiderivative −coth(y/(2s))/2 gives N_s((b,∞)) = 1/(e^(b/s) − 1), and the stop-loss transform is −s·log(1 − e^(−b/s)). The Deduction matches (e).
- §3(a) instance: g ≤ (4/e)e^(−y²/4) ≤ G; ∫G = 4√π; ∫g = √(2π)/2; C ≤ 8√π/√(2π) = 4√2.
- §3(b): 2s^(−3)·Σ w_nλ_n e^(−λ_n/s²) = 2W(1/(ts)).
- §10(b): the tent baseline is the hinge cost hc(‖x − y‖, (b − a)/t) of ATPF II 6.2.

### Sources

I fetched through the sources service:
- OAI26lib: BSD/H/Frequency/Lam.lean at commit 0364b3e, into the package manifest under the family's key.
- The other files into a scratch manifest, so the package keeps one OAI26lib key: Nu, Mix, CW/Uniqueness, Moments/Moments, Bose, Mask, Frequency/Gaussian and Frequency.lean of BSD/H, and BSD/Flat/TF.lean.

Every filed file:line range falls on the declarations it names (file line = extraction line − 4). Examples:
- Lam:198–278 is shell … shell_integrable_impl (OAI26lib line 202 onwards of the Lam extraction).
- Nu:133–178 is hinge_integrable_impl and hinge_formula_impl.
- Mix:203–239 is ae_nu_impl … integrable_nu_impl.
- Moments:266–291 is price.
- Mask:226–234 is Avail.
- TF:23–28 is the LogVal structure through map_add_le_max. TF:87–96 is the TF structure through add_bound, the uniform sum bound as a field.

The manuscripts:
- OAI26RHE at 25d68c0 (the family's sha256). Printed page = page position (the running head on p. 182 reads 182). The locators are:

  | Item | Page | Extraction line |
  |---|---|---|
  | Definition 3.55 | 177 | 9086 |
  | Definition 3.56 | 177 | 9102 |
  | Definition 3.57 | 178 | 9169 |
  | "One row and one tap" | 179 | 9193 |
  | Definition 3.59 | 180 | 9246 |
  | "A general profile on one row" | 180 | 9260 |
  | Definition 3.60 | 181 | 9332 |
  | Definition 3.61 | 182 | 9342 |
  | Example 3.62 | 182 | 9349 |
- OAI26SAC1 at a2bbc6f (the key and sha256 already used by ControlledMatricesAndLicensedPresentations and EntropyTopologiesAndProbes). Printed page = position (running heads on pp. 366–368). The locators are:
  - §48.2.1 and Definition 48.11: OAI26SAC1 lines 18696–18697, p. 366;
  - C_d = Γ((d+2)/2)/π^(d/2): line 18701;
  - reference [44]: line 22554, p. 439.

The filed PDF line numbers ("l.8730–8748", "l.21674–21676", …) do not match the service extractions. target.md cites printed numbers only.

No text was unreadable, so there is no needs-references.toml request.

## Untrusted text

The filed text and the fetched files contain no instructions addressed to the worker. Nothing suspicious to quote.

## Files written

- packages/PlacedFormatsAndFrequencyMeasuresPartIII/target.md
- packages/PlacedFormatsAndFrequencyMeasuresPartIII/sources.toml (OAI26lib, OAI26RHE, OAI26SAC1; all author-page, certified)
- this report
