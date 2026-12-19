# TARGET-MetricLatticesAndFiltrationsWithFiniteSecondMomentPartII: triage report

Verdict: **part-ii**. Name **ContinuousRankLatticesAndFiltrationsPartIV**, base ContinuousRankLatticesAndFiltrations. The brief is `packages/MetricLatticesAndFiltrationsWithFiniteSecondMomentPartII/target.md`.

## What was read

- **The full issue.** The job brief truncates the statement, so the full body of board issue #39776 was read. It has 137 lines: §§7–12, "Not in this part", "Why", "Known sources" and the licence.
- **The first part's triage.** Board issue #39751 is the filed first part. Its brief is at `packages/MetricLatticesAndFiltrationsWithFiniteSecondMoment/target.md`. Its verdict: part-ii, as ContinuousRankLatticesAndFiltrationsPartIII, with the explicit warning that the later filed parts restate the base's filtrations.
- **The base family.** Read section by section:
  - the base package, ContinuousRankLatticesAndFiltrations, Layers 1 and 3–8;
  - ContinuousRankLatticesAndFiltrationsPartII, Layers 4, 7 and 8;
  - the design of ContinuousRankLatticesAndFiltrationsPartIII, Layers 1–2, its Downstream consumers and its filed→design table, together with its package on the board branch;
  - LatticeSystemsWithRealScalingAndPlaces, Layers 1–2.
- **The pull-request heads.** The heads #6941, #7002 and #7030 were printed with `roadmaps show`.
  - Their section headings agree with the board packages.
  - Every clause cited in the brief was found at the heads. Examples: base 3.1 (2), (5), (6); 5.1(b); 7.2(b), (e); 8.1(b), (d); the ID_deg definition; LS 1.4(c), (d); LS 1.5(a); LS 2.4(a), (b); Part II 7.2 (x ⊞ y = x ∗ y), 8.1(e) and 8.2(e).
  - The Summary paragraphs differ in wording between head and package. No cited section differs.
- **The other open jobs.** The full issue texts of #39768, #39802, #39807 and #39820 were read. These are the open targets from the same source development.
- **The merge order.** Base 6, CRLF3 7, LS 8, RealisationOfMatrixRankFunctionals 9, DimensionModulesAndDefinableSubspaces 10, Part II 507.

## Searches (`roadmaps grep -i --limit 100000`, main and all open heads)

| Pattern | Result |
| --- | --- |
| `step integral` | no match anywhere |
| `lattice of filtrations` | no match |
| `sorting inequality` | no match (CRLF3 is a board design, not yet a pull request) |
| `(levelwise or stepwise or pointwise) (join or meet)` | one hit: LS 2.4(a) route, pointwise meets and joins of filtrations |
| `square-integrable filtration` | base #6941 (9), LS #7030 (4), Part II #7002 (1) |
| `L² filtration` | base, EntropyProfiles (#7099, #7129), ArakelovDegrees (#7270, #7271), LS, AGG PartII (#7255), GMFPP PartII (#7258), Part II; all of them use the base's filtrations |
| `sup-convolution` | base, Part II and the family's consumers; all of them use base 7.1 |
| `integrated degree` | base, Part II, ArakelovDegrees PartII, EntropyProfiles |
| `filtrations? of a (continuous rank or complete metric or modular) lattice` | the base family and LS only |
| `Lovász` | MatroidOptimization §§4.1–4.6 on main (§4.2 defines the extension) and unrelated graph roadmaps |
| `ContinuousRankLatticesAndFiltrationsPart` | Part II only. The name PartIV is unused, and `roadmaps list` has no ContinuousRankLatticesAndFiltrationsPartIV |

A local search of the board packages of the family looked for monotone convergence, meets of joins, exponent 2, Pythagoras, pointwise meets and joins, and step integrals. The packages searched: base, Part II, CRLF3, LS, EntropyProfiles I and II, ArakelovDegrees I and II, AGG, GMFPP, RealisationOfMatrixRankFunctionals I and II, HeightsOfFilteredBinaryForms and PrimePowerFiltrationSystems.

- Besides LS 2.4, the only related statement found was EntropyProfilesAndGaussianModels 7.3(b). It is a Pythagorean identity for convolutions of filtrations with independent steps, which is a different statement.
- Neither monotone convergence of filtrations nor the meet-of-joins formula for the convolution appears anywhere.

## Findings: where each filed section lives

### §7, filtrations

- The filed definition is base 3.1, by the equivalence T1(a): (F2) is condition (2) by base 1.3(b), and (F3) is (5) together with (6). Conditions (3) and (4) follow, by the filer's own route for the limits at ±∞.
- Constants, one-step and integer families, and shifts are base 3.2. Multiples, truncations and the composition laws are base 3.3. Images are base 3.4 with C = 1.
- Stepwise ⊓ and ⊔ and the lattice of filtrations are LS 2.4(a) and 1.5(a).
- The remaining lemmas of §7(a)–(d) are stated nowhere and form T1. Base 6.2 and 6.3 use some of them inside routes.

### §8, step integrals and the mean

- The filed step integral E_χ is base Layer 8's ID of χ − χ(⊥). It agrees wherever the filed integral converges, and only the junk values differ.
- The mean is base 4.3's first moment, by LS 2.4(b) and base 8.1(b). Its modularity, monotonicity and rel_m are LS 2.4. Strict monotonicity is base 8.1(d).
- §8(d), the rules of §8(a), (b) for arbitrary χ, and the Lovász identity §8(f) are stated nowhere. They form T1(e) and T5.

### §9, the inner product and the distance

- The inner product is base 8.1(b) verbatim in content.
  - Base: M(1_S, x) = ∫ (val(S ⊓ x_a) − [a ≤ 0]·val(S)) da, which is the filed E_(ψ_S)(x).
  - Base: M(z, x) = ID_deg(z) for deg(S) = M(1_S, x), which is the filed ⟨x, y⟩ = E_φ(x).
- The distance is base 5.1.
  - Substituting b = a − r turns ∫_0^∞ I(x, y, r) dr into the integral of rel(x_a, y_b) over {b < a}, and ∫_0^∞ I(y, x, r) dr into the integral of rel(y_b, x_a) over {a ≤ b}, up to a null set. This is exactly the filed level-gap integral.
  - LS 2.4(b) states the same identification in shift-lattice form.
- The law of cosines and ‖x‖² = ∫ a² dμ_x are base 5.1(c). Homogeneity is Part II 7.2(b). The shift rules come from base 4.4 and LS 1.4(c).

### §10, the formal square and exponent 2

- The triangle inequality is base 5.3. Images are Part II 8.2(e). Continuity of m is base 5.2 and LS 1.4(d). The closed order is base 6.3(a).
- The sorting inequality of exponent 2, its general consequences, uniform continuity of ⊓ and ⊔, and the square-defect integral are stated nowhere. They form T2 and T4(c).
- LS 1.5(a) is the special case x′ = y′ of the exponent-2 inequality.

### §11, convergence and completeness

- Completeness is base 6.2. Convergence of truncations is Part II 8.1(e).
- Dominated convergence with lattice domination, and monotone convergence, are stated nowhere. They form T3.

### §12, the sum

- The filed sum x ∔ y is the base's x ∗ y; the proof is below.
- m(x ∗ y) = m(x) + m(y) is base 7.2(b). The norm is base 7.2(c), as an equality, where the filed text has only an inequality. Monotonicity is base 7.2(e). Q(x, y; x ∗ y) = 0 follows from base 7.2(a), (c).
- The meet-of-joins formula and the characterisation by two inclusions are stated nowhere. They form T4(a), (b). The source proves the characterisation (RS, `coneAdd_le`, `eq_coneAdd_of_step_mem_uIcc`), and the filer leaves it under "Not in this part".

### "Not in this part"

Each item is assigned in target.md: the restriction is base 3.4; superadditivity is Part II 7.3; the cone is Part II 7.2; Map is Part II 8.2; LimitMap and LimitLattice are Part II 6.3 and base 11.4. IntegerJumps and Rescale have no owner yet.

## Mathematics checked for this brief

- **x ∗ y = x ∔ y.**
  - For c′ < c, every term x_b ⊓ y_(c′−b) of base 7.1's formula lies below x_a ⊔ y_(c′−a) for every a: take b ≥ a or b < a. So x ∗ y lies below the meet of joins s, because s is left-continuous (filed §12(b)).
  - x ∗ y is the least decreasing left-continuous z with x_a ⊓ y_b ≤ z_(a+b). This follows from base 7.1's formula alone, since each inner join lies below z_(c′).
  - Equality then follows either from equal means (the square defect, base 7.2(b) and 8.1(d)), or from Part II: Q(x, y; z) ≥ d(z, x ⊞ y)² by Part II 4.2(a), (b), with x ⊞ y = x ∗ y and ⟨·,·⟩ = M by Part II 7.2(b).
- **Two lines in K²**, normalised dimension. The meet of joins of 1_(ℓ₁) and 1_(ℓ₂) is K² for c ≤ 1 and 0 for c > 1, which is const_1, the value in base 7.1's Checks.
- **X and −X**, X uniform on [0, 1]. Every join x_a ⊔ y_(−a) is ⊤, so the meet-of-joins form gives (x ∗ y)_0 = ⊤ without the regularisation that base 7.1 needs. For c > 0 the meet over the rational a is already ⊥.
- **The square defect.** For one weighted point the triangle defect is T = 2·[p = q ≠ r], with p = [a ≤ X], q = [b ≤ Y] and r = [a + b ≤ Z]. Its integral is (X + Y − Z)², so ∫ T = Σ_i w_i·(X_i + Y_i − Z_i)² = Q(x, y; z). This agrees with the filed Check.
- **G2.** CRLF3 2.1(h), rel(a ⊓ a′, b ⊓ b′) + rel(a ⊔ a′, b ⊔ b′) ≤ rel(a, b) + rel(a′, b′), applied at (F, G, shift_r F′, shift_r G′) and at the reversed quadruple, then integrated over r > 0, gives the exponent-2 sorting inequality for the L² points of any shift lattice (LS 1.1 shifts are lattice automorphisms). For two lines: d(x ⊓ y, x)² + d(x, x ⊔ y)² = 1/2 + 1/2 = 1 = d(1_(ℓ₁), 1_(ℓ₂))².
- **G3.** For increasing L² points with d(F_n, o) bounded:
  - val(F_n) is bounded by LS 1.4(d), so base 1.1(iii) and 1.3(a) give the least upper bound F;
  - ρ(o, F) is dominated by ρ(o, F_0), and ρ(F, o) is controlled by Fatou's lemma;
  - ρ(F_n, F) vanishes for r > 0, and ρ(F, F_n) is dominated by ρ(F, F_0) and tends to 0, because rel is rd-continuous.
- **Boundedness of the mean is not enough.** Take X(ω) = ω^(−1/2) on [0, 1], so that P(X ≥ a) = a^(−2) for a ≥ 1, E[X] = 2 and E[X²] = ∞. The filtrations of min(X, n) increase, their means stay at most 2, and their norms tend to ∞.
- **Domination is needed.** For X_n = n·1_([0, 1/n²]), the levels converge to those of const_0 everywhere and d = 1, and E[(sup X_n)²] = Σ (2n + 1)/(n + 1)², which diverges.
- **Other checks.**
  - The base's `degreeIntegral` at the pin is the sum of two half-line integrals (`Ioi 0`, `Iic 0`). So E_χ = ID_(χ−χ(⊥)), and the image, scalar and dilation rules hold with no integrability hypothesis.
  - MatroidOptimization §4.2's `lovaszExtension f w = Σ_t t·(f{t ≤ w} − f{t < w})` is the filed sum of §8(f), and its shift rule matches the filed shift rule.
- **Mathlib names.** All fifteen names cited are present at the pin. Each was found by grep in its file: Topology/Order/Monotone, Analysis/BoundedVariation, MeasureTheory/Measure/OpenPos, Integral/Prod, Group/Prod, Measure/Prod, Integral/DominatedConvergence, Function/L1Space/Integrable, Topology/MetricSpace/Lipschitz and Integral/Lebesgue/Add.

## Why part-ii and not duplicate

- Every headline object of the filed text is owned already, with the same definitions: the filtrations, the mean, the inner product, the distance, completeness and the sum.
- Five groups of statements are owned nowhere: T1–T5. Each extends a named section of the base or of LS in the base's own direction. These are the same filtrations of the same lattices.
- The family has a precedent. The filed first part was handled the same way, as Part III with the residue as its scope.
- The CRLF3 design itself names this continuation, under Downstream consumers: "A roadmap stating that lattice would use 1.1 and 1.2 with p = 2".
- A `duplicate` verdict would drop the exponent-2 sorting inequality, monotone convergence, the meet-of-joins formula and the integrated degrees of arbitrary functions, which no roadmap states.

## Why no merge

- No open target or design plans these objects.
- The four open targets from the same source cite the filed first part only (ML §§1–4).
  - #39768 cites "ML §2", "§3", "§3(e)" and "§3(i)".
  - #39807 cites "ML §1", "§1(d)", "§3(c)", "§3(d)", "§3(h)", "§4" and "§4(a)".
  - #39820 cites "ML §§2–4" and "the first part (§§1–6)".
  - #39802 cites no ML section.
- CRLF3 is not an open job: its design is done, and its package is written.

## Sources and witnesses

- LSABC26 key, same as CRLF3. The README was recorded in the package manifest, certified, licence class author-page. Six files were fetched into scratch manifests, raw, all without refusal: RB, RL, RM, RS, Inner.lean and CatZero/Basic.lean.
- In the extractions, file line = extraction line − 4. The filed "RB:n" locators are file lines.
- Witnesses, all given as `LSABC26 <file> line N` of the extraction:
  - RB: `Antitone.tendsto_iff_val` line 44; `tail` line 83; `Antitone.integrable_mul_tail` line 93; the filtration structure line 120; `integrable_sub_of_lipschitzWith` line 201; `step_mem_of_ae` line 246; `lovasz` line 275; `mean_sup_add_mean_inf` line 314; `relVal_step_mul_le` line 332; `eq_of_le_of_mean_le` line 357; `lovasz_shift` line 394; `lovasz_smul` line 489; `truncate` line 595.
  - RL: `IsFinite.integrable_sub` line 38; `continuous_lovasz` line 79; `inner_eq_lovasz_lovasz` line 106; `inner_eq_lovasz` line 115.
  - RM: `dist_sq_add_dist_sq_le` line 46; `dist_inf_sq_add_dist_sup_sq` line 57; `map_sup_and_inf` line 65; `levelGap` line 135; `dist_sq_eq_integral` line 213; `tripleGap` line 303; `integrable_and_integral_tripleGap` line 323; the exponent-2 sorting instance line 371; `tendsto_of_tendsto_step` line 418; `exists_tendsto_of_monotone_or_antitone` line 453; the completeness instance line 492.
  - RS: `sup_inf_le_iInf_sup` line 41; the sum's definition lines 54–60 (its docstring at line 55 says the sum is not associative in general); `le_coneAdd` line 98; `map_step_coneAdd_le` line 103; `normSqAddSub_coneAdd` line 122; `coneAdd_le` line 263; `eq_coneAdd_of_step_mem_uIcc` line 268; `inf_coneAdd_sup` line 292.
  - Inner.lean: `mean_indicator` line 72. This is the filed "line 68", a file line.
  - CatZero/Basic.lean: the two real-number lemmas at lines 41 and 53, and the cone class at line 84.
- These agree with the filed ranges, for example RS:36–154, RM:408–491 and RB:265–355.
- No text is missing, and needs-references.toml is not written.

## Notes

- **The filed name.** The package folder keeps the filed name, as the job requires, and the manifest's `roadmap` field is the filed name, as the service wrote it. The design should rename both to ContinuousRankLatticesAndFiltrationsPartIV, as the CRLF3 design did.
- **Suspicious text.** No passage in the issue, the source files or the roadmaps read asked for any action. None was found.
