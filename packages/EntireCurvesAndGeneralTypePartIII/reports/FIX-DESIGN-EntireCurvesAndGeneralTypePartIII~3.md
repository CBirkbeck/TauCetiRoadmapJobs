# FIX-DESIGN-EntireCurvesAndGeneralTypePartIII~3

This report covers the repair of the design of `EntireCurvesAndGeneralTypePartIII` against the review REV-DESIGN-EntireCurvesAndGeneralTypePartIII~2 of head 1ccf065. The review has one finding (F01, P2), one small correction (C01) and one format note (N01). I checked each against the cached source (the AAC26 proof file AH/PlurisubharmonicWeights/HlengthBall.lean), the roadmap's own statements and the pinned Mathlib. All three are right, and all three are applied. Step 4 of the same route had two slips of the same scaling pattern; they are repaired under F01.

Files changed: `packages/EntireCurvesAndGeneralTypePartIII/design/README.md` and `packages/EntireCurvesAndGeneralTypePartIII/design/plan.json`. `sources.toml` is unchanged, because the route already cites HlengthBall.lean, which the manifest's locator covers. There is no `Suggested.lean` at the design stage, so there is no elaboration and no `#check` pass.

## F01 (P2) — applied

**Old → new.** Step 3 of (21): "scale s comparable to R·(σ²m)^(−1/2) … z = y_i + x/(σ√m)" → "s = σ/√m, so m·s² = σ²; (20) at scale R·s, ε = 1/(2R) … polydiscs B(y_i, R·s) … z = y_i + s·x", σ defined there; count c_0·m^n/(σR)^(2n). Step 4: factor m, normalisation at a ∈ G.

**Evidence.** The finding is right.
- By the chain rule, the Levi form in x of x ↦ m·w_s(y_i + a·x) is m·a²·Lev(w_s). For a = 1/(σ√m) this is Lev(w_s)/σ², which lies between l/σ² and Λ/σ², not between σ²·l and σ²·Λ.
- Witness: n = 1, w = |z|², l = Λ = 1, σ = 1/2. The old rescaling gives 1/σ² = 4. The new one gives m·s² = σ² = 1/4, which lies in [σ²l, σ²Λ] = {1/4}.
- With s comparable to R/(σ√m), step 4's bound m·Λ·s² is of size ΛR²/σ². That size grows as σ → 0, while the normalisation needs it at most κ. With s = σ/√m it equals Λσ².
- The source has the scaling of the repair (AAC26, HlengthBall.lean; worker extraction of that file):
  - line 254: σ = min(1, κ/(Λ(1 + 64n)));
  - line 265: (19) is applied for the pair (σ²l, σ²Λ);
  - lines 276–291: s = σ/√m and m·s² = σ²;
  - lines 285 and 301: (20) is applied at the scale R·s with ε = 1/(2R), so that G is s/2-dense.

**The same pattern in step 4.** The scale forces two further repairs in step 4, which I verified as well.
- **The missing factor m.** Step 4 claimed ∫|∂̄g_i|²e^(−mw) ≤ C′·e^(−σ²lR²/C′)·∫|g_i|²e^(−mw) with C′ independent of m. This is false. The operator ∂̄ in z is s^(−1) times ∂̄ in x, so the ratio of the two integrals carries the factor 1/s² = m/σ².
  - Witness: n = 1, w = |z|², h = 1 and g(z) = θ(|z − y|/(R·s)). The ratio equals (m/σ²)·B(R)/(R²·A(R)), where A(R) and B(R) are the x-integrals of θ(x/R)² and of |∂̄θ(x/R)|² against e^(−σ²|x|²). For fixed R this is unbounded in m.
  - The bound now reads "≤ m·C′·e^(−σ²lR²/C′)·∫|g_i|²e^(−mw)". Step 5 needs exactly this form. It also matches the Example of Layer 15, where the ratio is "of order m·e^(−1/(4A))".
- **Normalising at the centre.** The old normalisation used only the centre, "w_s(y_i) ≤ w(y_i) + Λs² (y_i ∈ G)". The supports now have radius R·s/2, much larger than s, so one centre does not control them.
  - The source (lines 313–344 and 397–412) covers B(y_i, R·s) by N polydiscs of radius s/2. Each lies inside B(a, 2s) for some a ∈ G, and the normalisation is made at a.
  - The README now writes the explicit function k(z) = m·w − m·w_s + mΛ·|z − a|² − 64n·Λσ² on B(a, 8s). It is at most 0 there, since mΛ·|z − a|² ≤ 64n·mΛs² = 64n·Λσ². Its value k(a) ≥ −(1 + 64n)·Λσ² ≥ −κ accounts for the "64n" in σ.
  - Its plurisubharmonicity uses 13.1(a) (sums) and 13.1(e) (C² with Lev ≥ 0). Both are added to the needs line of (21), to the prerequisites of 15.21 in plan.json, and to the Dependencies of Layer 15. That last paragraph also gains 13.1(b), which the needs line of (21) already had.
- **The cut-off.** "A cut-off at radius R" is made precise: θ(x/R), with θ equal to 1 on B(0, 1/4) and supported in B(0, 1/2).
  - The ∂̄ of the cut-off then lies in B(0, R − 1), where the decay of (19) holds (R ≥ 4).
  - The supports lie in B(y_i, R·s/2).
  - The Gaussian factor there is at most e^(−σ²lR²/128).
- **A new Check under (21)** pins the scale on w = |z|²: Levi form σ² against 1/σ² = 4, and m·(w_s(y) − w(y)) = σ²·m_2 ≤ Λσ². plan.json has a matching test, `rescaling_scale`.

**Other places.** I searched the README for σ, √m and m^(−1/2). Only the route of (21) and the first Example of Layer 15 rescale by a power of m.
- The Example is consistent: the ratio is of order m·e^(−1/(4A)), the count of order A·m, and τ ≤ A gives τm·|z − y|² ≤ τ/A ≤ 1.
- The scaling of 16.1(b) (M′ = √m·M) is a different object and is correct, as the review recomputed.
- Step 4 of (9) uses Lev(v_k; ·; sζ) = s²·Lev(v_k; ·; ζ), the right direction.

## C01 (small correction) — applied

**Old → new.** Step 5 of (21): "choose R so large that … < τ, and τ ≤ 1 so small that …" → "put τ(R) = min(1, (σR)^(−2), c_0/((C + 1)·(σR)^(2n))) and choose R ≥ 4 with C·C′·e^(−σ²lR²/C′) < τ(R); put τ = τ(R)", with support, count and ratio derived for it.

**Evidence.** The correction is right: the conditions on τ involve R.
- The joint choice exists because C′ does not depend on R (step 4), and the left side decays exponentially in R² while τ(R) decays polynomially.
- Instance: n = 1, l = 1, σ = 1/2, C = 1, C′ = 128, c_0 = 0.01.
  - τ(R) = min(1, 4/R², 0.02/R²) = 0.02/R².
  - At R = 100 the left side is 128·e^(−19.53) ≈ 4.2·10^(−7), below τ(100) = 2·10^(−6).
- C = 0: the left side is 0, so R = 4 works.

## N01 (format note) — applied

**Old → new.** Step 3 of the route of (9): "has measure at most 3^(2n)·C_2·b/Λ" → "has measure at most t^(2n)·C_2·b/Λ for every factor t > 3 by which the lemma enlarges the disjoint subfamily, hence, letting t decrease to 3, at most 3^(2n)·C_2·b/Λ".

**Evidence.** The pinned `Vitali.exists_disjoint_subfamily_covering_enlargement_ball` (`Mathlib/MeasureTheory/Covering/Vitali.lean`, line 198) has the hypothesis `3 < τ`.

## Checks

**Dependency check** (the brief's command, on the edited README):

    candidate: EntireCurvesAndGeneralTypePartIII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartII (the intake inserts it when its design is accepted)
    depcheck: 43 roadmaps, 145 edges, 0 problem(s)

There is no UPWARD or CYCLE line. No cross-roadmap citation was added, so the edge count is unchanged.

**Other checks.**
- **Full gate.** I ran it on a scratch git copy of the edited README, with a placeholder `Suggested.lean` and `metadata.toml`:

      gate EntireCurvesAndGeneralTypePartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 FAIL
        depcheck: NOT IN ORDER: EntireCurvesAndGeneralTypePartIII (insert it after its last supplier)

  The only failure is `NOT IN ORDER`, which is expected at the design stage.
- **`validate_plan`.** No problems. The summary reads "design of EntireCurvesAndGeneralTypePartIII: 5 layers, 27 targets, 51 tests, 0 gaps"; the one new test is under 15.21. plan.json still round-trips in its own format (indent 1).
- **`roadmaps resolve`.** It gives the same two leads as before: EntireCurvesAndGeneralType §3.1 and EntireCurvesAndGeneralTypePartII §8.2. Both are board packages, not on main or in a pull request. No Lean name is unresolved.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| (21) step 3, rescaling | n = 1, w = \|z\|², c = 1, Λ_0 = 1 (so Λ = l = 1), σ = 1/2 | old z = y_i + x/(σ√m): Levi m·(σ²m)^(−1) = 4 ∉ {1/4}; new z = y_i + s·x: m·s² = σ² = 1/4 | old false, new holds | F01 |
| (21) step 3, Levi bounds on B(y_i, R·s) | z ∈ B(y_i, R·s) with a ∈ G, ‖z − a‖_∞ < s/2 | s/2 < 10s, so step 2 applies at z; x ∈ B(0, R) ↔ z ∈ B(y_i, R·s) | (19)'s hypotheses hold on B(0, R) | F01 |
| (21) step 3, cut-off | R = 4; general R ≥ 4 | ∂̄θ(x/R) lives on R/4 ≤ ‖x‖_∞ < R/2, i.e. [1, 2) ⊆ B(0, 3) = B(0, R − 1); θ(x/R) = 1 on B(0, 1); decay (σ²l/8)·(R/4)² = σ²lR²/128 | inside the region of (19) | F01 |
| (21) step 4, k at a ∈ G | n = 1, w = \|z\|², Λ = 1 | k = −σ²m_2 + m\|z − a\|² − 64σ²; on B(a, 8s): m\|z − a\|² < 64·m·s² = 64σ², so k < 0; k(a) = −σ²(m_2 + 64) ≥ −65σ² ≥ −κ for σ ≤ κ/65; Lev k = m − m + m = m ≥ 0 | holds | F01 |
| (21) step 4, factor m | n = 1, w = \|z\|², h = 1, g = θ(\|z − y\|/(R·s)) | ratio = (m/σ²)·B(R)/(R²A(R)), linear in m at fixed R | without m false; with m holds | F01 |
| (21) step 4, covering | n = 1, R = 4 | discs of radius s/2 centred on (s/√2)·ℤ² cover ℂ; those meeting B(y_i, 4s) number at most (2√2·4 + 2)² ≈ 605; a small disc meeting z within s/2 of a lies in B(a, 3s/2) ⊆ B(a, 2s) | N polynomial in R | F01 |
| (21) step 5, joint choice | n = 1, l = 1, σ = 1/2, C = 1, C′ = 128, c_0 = 0.01; C = 0 | τ(R) = 0.02/R²; R = 100: 128·e^(−19.53) ≈ 4.2·10^(−7) < 2·10^(−6); C = 0: 0 < τ(4) | exists | C01 |
| (21) step 5, count and support | same, R = 100, τ = 2·10^(−6) | count ≥ c_0·m/(σR)² = 4·10^(−6)·m = (C + 1)·τ·m; support τ·m·(R·s/2)² = τ(σR)²/4 = 1.25·10^(−3) ≤ 1 | holds | C01 |
| new Check of (21) | n = 1, c = 1, w = \|z\|², y ∈ G | Levi σ²; m·(w_s(y) − w(y)) = m·s²·m_2 = σ²·m_2 ≤ σ² = Λσ²; old rescaling 1/σ² = 4 at σ = 1/2 | true, separates the two scalings | Check, plan test |
| (9) step 3, Vitali factor | n = 1, t = 3.01, t → 3⁺ | λ(S_k) ≤ t²·C_2·b/Λ = 9.0601·C_2·b/Λ; infimum over t > 3 gives 9 = 3^(2n) | bound as written holds | N01 |
| (21) statement | unchanged | the bump property for (B(y_0, r), w, 0); τ ∈ (0, 1] since τ(R) ≤ 1 and > 0; supports in B̄(y_i, R·s/2) ⊆ B(y_0, r) once r/2 + R·s/2 < r | consistent with 15.4(a) | none |

## Supplier citations of the changed sections

The changed sections are the route and needs line of (21), step 3 of the route of (9) and the Dependencies of Layer 15. The needs line of (21) and step 3 of (9) cite only this roadmap's own ids and Mathlib. The Dependencies paragraph of Layer 15 keeps its cross-roadmap citations unchanged.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 15 Dependencies | SingularHermitianMetricsAndL2Methods §§3.7 and 3.8 | yes (main) | yes | sub-mean-value inequality with a weight; Hörmander's estimate with the curvature norm |
| Layer 15 Dependencies | EntireCurvesAndGeneralType §§3.2(c) and 3.3(d) | not in this checkout | yes, per the review's table at 1ccf065 | unchanged citation; the base design is a board package not present in this worker's checkout |

## For the maintainer

- The statement of (21) is unchanged. No label, section number or name that another roadmap cites has changed.
- plan.json changes only in target 15.21: it gains the prerequisites `target:13.a` and `target:13.e` and the test `rescaling_scale`.
- No new object is introduced, so ownership is as the design recorded it, and no open pull request needed a new check.
- The review contains no instruction addressed to the worker, and nothing in it was treated as one.
