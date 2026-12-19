# Review of HostKraSeminormsAndCubeMeasures (pull request #7210 at a14c66a)
**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings and all five small corrections of the previous review, and a fresh pass over every statement found nothing false, unsupported or unowned. The mathematics was recomputed section by section (cube measures, Gowers–Cauchy–Schwarz, dual functions, the factors `Z_k`, the constant `max ℓ (√k)` of §3.2, the rotation formula of §4.1), and every source locator of the layers was read at its place. There is one small correction and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The locator of §0.1 does not cover the side transformations

The parenthesis closing the list of §0.1 (line 111) cites Host–Kra §2.1 and Definition 2.1 for the whole list. Those give the cube spaces, the halves, the faces and the symmetries (digit permutations and reflections). The side transformations of the third item are not there: they are Definition 3.2, in §3.3 of the same paper. A reader who looks for them at the cited place finds nothing. Add "and Definition 3.2" to that parenthesis.

## N01 — One clause of the first headline has no formal statement

The first headline bullet ends with `|||f|||_{k+1} ≤ ‖f‖_{L^{2^{k+1}}}` (overview line 16; §1.1, line 299). `Suggested.lean` states the Gowers–Cauchy–Schwarz inequality, the triangle inequality and monotonicity, and not this bound. It is Hölder's inequality with the coordinate marginals rather than a consequence of the inequality above it, so it would be a one-line addition if you want the headline covered clause by clause.

## Verified sound

Previous findings, at this head:

- R01 (headlines absent from `Suggested.lean`): repaired. `hostKraFactor_zero`, `condExp_comp_hostKraFactor`, `isOfOrder_iff_comap_le_hostKraFactor` and `cubeMeasure_rotation` are stated, and the module docstring names the three headlines that cannot be stated (`Z_1` as the Kronecker factor, inverse limits, the equalities with Gowers norms). Permanence under factors follows from the stated equivalence: if `X` is of order `k`, every `π⁻¹(Y)`-set is almost everywhere a `Z_k(X)`-set.
- R02 (false Check in §0.1): repaired. "For a noncommutative group `Γ` acting on itself by left multiplication, `sideSMul 0 g` commutes with the diagonal action of `h` only when `g` and `h` commute", with the sign action of `Equiv.Perm (Fin 3)` on `Bool` as the non-free control.
- C01: repaired (`hostKraFactor_le` is gone). C02: repaired (the face marginals are an item of §0.3; its Needs line cites ExtensionsAndCocyclesOfMeasurePreservingSystems §§1.3, 1.4). C03: repaired (§1.4 cites Bergelson–Tao–Ziegler Definition A.24, Remarks A.25 and A.28; §4.1 cites Host–Kra formula (9) and Example A.17 and says the general case is by its route). C04: repaired (both paths open at the pin). C05: repaired (`N ≥ 2` in both Checks).
- N01–N03: repaired (the undeclared names are gone or declared; the consumer section is gone; the two Tau Ceti names carry their namespace). The question on the ergodicity route of §0.3 is answered: the route now goes through the item on functions of the vertex `0`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 halves, side maps, symmetries | `X^[1]`, `X^[2]`; `S₃` on itself; `S₃` on `Bool` by sign | `sideSMul 0 g (x,y) = (x, gy)`; composite at `(true,true)` is `g²`; `(hx, ghy)` vs `(hx, hgy)`; equal under sign | sound | C01 (locator) |
| 0.2 cube measures | trivial action; `ZMod N` rotation, `N ≥ 2`; `N = 1` | `κ_x = δ_x`, diagonal measure; `N³` atoms `(x, x+a, x+b, x+a+b)` vs `N⁴`; excluded by `N ≥ 2` | sound | none |
| 0.2 third Check | invariant `A` with `∫κ_x×κ_x = μ×μ` | `∫ κ_x(A)² dμ = μ(A)` and `= μ(A)²`, so `μ(A) ∈ {0,1}` | true | none |
| 0.2 iteration | `ℓ = 1`; step `ℓ → ℓ+1` | `(μ^[k])^[1]` is the relative square over `𝓘^[k]`, new coordinate first; same step for `ℓ+1` | sound | none |
| 0.3 transposition route | ergodic `ν`, `ν^[2]` | `∫∫ f̃00(z) f̃01(sz) dz · f̃10(w) f̃11(sw) dw`, `w = tz`: integrand symmetric under `s ↔ t` | sound | none |
| 0.3 functions of a half and of vertex `0` | `F ≈ ∑ F_i(x') G_i(x'')`; `k = 0` | averages of `G_i(g x'')` tend to `E(G_i|𝓘^[k])(x'')`, equal to its value at `x'` a.e.; `k = 0` identity | sound | none |
| 0.4 functoriality | `Y` a point; `Y × W`, `W` weakly mixing | `π^[k]` constant; `μ^[k] = ν^[k] ⊗ m_W^{⊗ 2^k}` | sound | none |
| 1.1 Gowers–Cauchy–Schwarz, seminorm | `k = 1`; trivial action; weakly mixing; `k = 0`, `f = −1` | `|∫E(f₀|𝓘) conj E(f₁|𝓘)| ≤ ‖·‖‖·‖`; `‖f‖_{2^k}`; `|∫f|`; `k = 0` gives `Re∫f = −1`, excluded by `1 ≤ k` | sound | N01 |
| 1.1 monotonicity | `f` on `Fin.cons false ω`, `1` elsewhere | `|||f|||_k^{2^k} ≤ |||f|||_{k+1}^{2^k} · 1` | sound | none |
| 1.1 Check without conjugation | ergodic, `k = 1`, `f = I` | `(∫f)² = −1` | true | none |
| 1.2 `k = 1, 2` | eigenfunction; irrational rotation, `e(x)` | `∑|c_λ|⁴ = 1`; `|||e|||_1 = 0`, `|||e|||_2 = 1` | sound | none |
| 1.3 inductive formula | `F = ⨂ conjPow ω ∘ f` | `∫F conj(g·F) dμ^[k] = hostKraInner_k(f conj(g·f))`; limit `‖E(F|𝓘^[k])‖²` | sound | none |
| 1.4 dual functions | trivial action; `k = 1`; recursion on trivial action; scaling | `conj(f)^{2^{k−1}−1} f^{2^{k−1}} = |f|^{2^k−2} f`; `E(f|𝓘)`; `f·|f|^{2^{k+1}−2}` both sides; `c^{2^k−1}` | sound | none |
| 2.1 `Z_k`, steps 2–5 | `G₀ = φ(x 0)`; `h = 1_B − E(1_B|Z')`; `ψ` annihilating duals | both sides `∫ f φ dμ`; `∫_B h = ‖h‖² = 0`; `|||ψ|||_{k+1} = 0` so `ψ = 0` | sound | none |
| 2.1 Checks | weakly mixing; Anzai, `e(y)` | `Z_k` trivial; `|||·|||_2 = 0`, `|||·|||_3 = 1` | true | none |
| 2.2 functoriality, `L¹` form | `f` with `E(f|Z_k(Y)) = 0`; `f` `Z_k(Y)`-measurable | `|||f∘π|||_{k+1} = 0` so left side `0`; `f∘π` is `Z_k(X)`-measurable so left side `f∘π` | sound | none |
| 2.3 order `k`; ergodic components | trivial action on two points; `⇐` and `⇒` | order 0, not ergodic; `⇐` by `∫|||f|||_{μ_x}^{2^{k+1}}dμ`; `⇒` by `L¹`-density of dual functions on components | sound | none |
| 3.1 finite form | `L = 0`; `N = 0`; `L > N` | `0 ≤ (N−1)·0`; `0 ≤ (L−1)·0`; inner sums empty for `h ≥ N` | sound | none |
| 3.1 limit form | constant `v`; `e(na)`; `e(n²a)` | both sides `‖v‖²`; `γ = 1`, no information; `γ_m = 0` for `m ≥ 1` | sound | none |
| 3.2 constant `max ℓ (√k)` | `ℓ = 1`; `ℓ ≥ 2`, three regimes; `k = 1` | `c·ℓ = k ≤ k+1`; `(ℓ−1)ℓ ≤ ℓ²`, `√k·ℓ ≤ k`, `√k·ℓ < ℓ²`; `|∫f₁| = |||f₁|||_1` | sound | none |
| 3.2 Anzai Check | `f³, conj f³, f` | exponent of `y`: `3−3+1 = 1`; of `nx`: `3−6+3 = 0`; of `a`: `(3−12+9)n²/2 + (−3+6−3)n/2 = 0` | true | none |
| 3.2 `k = 2`, `ℓ = 1`, constant `1` | limit on the Kronecker factor | `‖lim‖² = ∑_χ |f̂₁(χ⁻²)|² |f̂₂(χ)|² ≤ sup|f̂₁|² ≤ |||f₁|||_2²` | true | none |
| 4.1 rotations | `k = 0`; `k = 1`; trivial `c` | constant family both sides; `(x, x+h)` is Haar on `K²`; `‖f‖₂` vs `|∫f|` | sound | none |
| Lean `hostKraFactor_zero` | generating family against `aeSMulInvariants` | measurable `A` with `1_A ⊥ ker E(·|𝓘)` iff `A` a.e. invariant; the pinned definition is exactly "measurable and a.e. invariant" | literal equality holds | none |
| Lean `isOfOrder_iff_comap_le_hostKraFactor` | both directions | `⇒`: `π⁻¹(Z_k(Y)) ≤ Z_k(X)`; `⇐`: `π⁻¹(Z_k(Y)) = π⁻¹(Y) mod μ`, push forward by `π` | sound | none |
| Lean `hostKraSeminorm_one` | ergodic `μ` | `μ^[1] = μ×μ`, `(∫f · conj ∫f)^{1/2} = |∫f|`; `ErgodicSMul` carries invariance | sound | none |
| Lean `tendsto_average_sub_condExp_hostKraFactor` | `k = 0`; `k = 1` | both products `1`, difference `0`; `E(f|𝓘) − E(f|𝓘)` | sound | none |
| Lean `cubeMeasure_rotation` | `k = 0` | `Measure.pi` over `Fin 0` is a point mass, `shift` is `0`, image is `m.map const` | sound | none |

- Source locators read at their place: 32 of Host–Kra (§2.1, Definition 2.1, §§3.1–3.2, formulas (3), (5), (7), (9)–(11), (13), (14), Lemmas 3.3, 3.9, 4.2, 4.3, 4.5, Propositions 3.4, 3.7, 4.6, 4.7, 4.11, Corollaries 3.5, 3.8, 4.4, 4.12, Definitions 4.1, 4.10, Theorem 12.1 with §12.2, Lemmas D.1, D.2) and 5 of Bergelson–Tao–Ziegler (Appendix A opening, Example A.17, Definition A.24, Remark A.25 with (A.6)–(A.8), Remark A.28); all as claimed, with the indexing shift `Z_{k−1} ↔ |||·|||_k` carried correctly.
- Library declarations opened at the pins: Tau Ceti `aeSMulInvariants`, `actionComponentKernel`, `condExp_aeSMulInvariants_ae_eq_integral_actionComponentKernel`, `IsFactorMapSMul`, `DiscreteCube.conjPow`, `shift`, `prod_cons`, `conjPow_cons`, `integrable_prod_conjPow_comp`, `Amenable.of_commGroup`, `amenable_iff_exists_seq`, `sq_mul_norm_sum_Ioc_sq_le`; Mathlib `SMulInvariantMeasure`, `ErgodicSMul`, `condExpKernel`, `Measure.bind`, `Measure.pi`, `MeasurableEquiv.piFinSuccAbove`, `MemLp`, `condExp`, `Fin.cons`, `Fin.consEquiv`, `Filter.limsup`; each in the file the supplier contracts name.
- No Host–Kra seminorm, cube measure, Gowers norm, Kronecker factor of an action or Hilbert-space van der Corput inequality exists in the pinned libraries; the scalar inequality `TauCeti.sq_mul_norm_sum_Ioc_sq_le` has the shape `b (n + h) * conj (b n)`, which is `⟪b n, b (n + h)⟫`, as §3.1 says.
- Cross-roadmap citations resolved: 16 sections, all found and stating what is used (table below).
- Dependency check output: `depcheck: 49 roadmaps, 171 edges, 0 problem(s)`. No change outside the pull request's own six folders.
- Elaboration: `Suggested.lean` gives 20 `sorry` warnings and nothing else. The elaborated types of all 30 declarations were compared with the README; the 15 leads suggesting a lost section binder are false, since `[IsProbabilityMeasure μ]` and `[SMulInvariantMeasure Γ X μ]` (or `[ErgodicSMul …]`) appear in each.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded, `exact?`) on a copy of the file: none of the 20 theorems closes.
- The pull request's title and its paragraph on this roadmap agree with the head: a new roadmap, resting on ExtensionsAndCocyclesOfMeasurePreservingSystems for factor σ-algebras, inverse limits and the Kronecker factor.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ExtensionsAndCocyclesOfMeasurePreservingSystems Conventions, §0.1 | yes | yes | factor σ-algebras, `≤ mod μ`, `E(f | 𝓐)` |
| Conventions | ClassicalErgodicTheory §2.5 | yes | yes | left Følner families of a countable amenable group |
| 0.2 | ExtensionsAndCocyclesOfMeasurePreservingSystems §§0.1, 1.4 | yes | yes | `μ.prod μ = ∫ μ_s dm_Z(s)`, `μ_s` ergodic |
| 0.2 | ClassicalErgodicTheory §§0.8, 2.4 | yes | yes | relatively independent products; weak mixing and ergodic products |
| 0.2 | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes | yes | `ActionErgodicKernel` for countable groups |
| 0.3 | ExtensionsAndCocyclesOfMeasurePreservingSystems §§1.3, 1.4 | yes | yes | `(Z, c)`, `π_Z`, the formula for `μ_s` |
| 0.3 | ClassicalErgodicTheory §2.5 | yes | yes | mean ergodic theorem, limit the conditional expectation |
| 0.4 | ClassicalErgodicTheory §§0.1, 2.5 | yes | yes | factor maps, isomorphism modulo null sets |
| 1.2 | ExtensionsAndCocyclesOfMeasurePreservingSystems §§1.1, 1.3, 1.4 | yes | yes | `eigenvalueGroup`, eigenfunctions of constant modulus |
| 1.2 | ClassicalErgodicTheory §2.5 | yes | yes | |
| 1.2, 1.3 (Checks) | GowersUniformityNorms §§4.2, 3.2 | yes | yes | `U²` Fourier identity; inductive formula |
| 1.3, 1.4 | ClassicalErgodicTheory §2.5 | yes | yes | |
| 1.4 | GowersUniformityNorms §3.3 | yes | yes | same pairing `∫ f * conj (dual)` |
| 2.1 | ClassicalErgodicTheory §2.5 | yes | yes | applied to `Fin (k+1) → Γ` |
| 2.1 | ExtensionsAndCocyclesOfMeasurePreservingSystems §§0.1, 1.1 | yes | yes | `kroneckerFactor` |
| 2.2 | ExtensionsAndCocyclesOfMeasurePreservingSystems §0.1 | yes | yes | meet modulo `μ` |
| 2.3 | ExtensionsAndCocyclesOfMeasurePreservingSystems §§0.2, 1.1, 1.3 | yes | yes | inverse limits; compact systems of a commutative group as rotations |
| 3.2 | ClassicalErgodicTheory §§0.1, 2.5 | yes | yes | powers of `T`, positive intervals |
| 4.1 | ExtensionsAndCocyclesOfMeasurePreservingSystems §1.2 | yes | yes | ergodic iff dense range for `L = ⊥` |
| 4.1 | GowersUniformityNorms §§0.1, 0.2, 3.2, 3.3 | yes | yes | `gowersInner`, `gowersNorm`, `gowersDual` |

Downstream use: the characteristic-factor theorem of §3.2 (the overview's fourth headline), 7 clauses: ergodic invertible `T` → Mathlib `ErgodicSMul` for `Multiplicative ℤ`; measurable `f_j` bounded by 1 → Mathlib; `L²` norm of the averages → Mathlib `eLpNorm`; `|||f_ℓ|||_k` → §1.1 on §0.2 (Tau Ceti `TauCeti.actionComponentKernel`); `E(f_j | Z_{k−1})` → §2.1 with Mathlib `condExp`; van der Corput → §3.1; inductive formula → §1.3 with ClassicalErgodicTheory §2.5. Both Lean statements elaborate with these carriers and need no hypothesis the README omits.

Downstream use: the characterisation of `Z_k` (§2.1; the overview's second headline), 5 clauses: bounded measurable `f` → Mathlib; `Z_k` → `hostKraFactor`; `|||·|||_{k+1}` → §1.1; conditional expectation → Mathlib `condExp`, defined because `hostKraFactor` is generated by measurable sets; route → §0.3 (functions of the vertex `0`) and ClassicalErgodicTheory §2.5.

Downstream use: the comparison of §4.1 (named as used by GowersUniformityNorms' overview), 6 clauses: compact metrizable `K` with Haar probability → Mathlib (`PolishSpace K` in Lean); `c` of dense range → Mathlib `DenseRange`; ergodicity → ExtensionsAndCocyclesOfMeasurePreservingSystems §1.2; `μ^[k]` → §0.2; `ω·h` → Tau Ceti `TauCeti.DiscreteCube.shift`; Gowers inner product, norm and dual → GowersUniformityNorms §§3.2, 3.3, not in the pinned libraries, as the module docstring says.

Overlap check: read GowersUniformityNorms (main and this head), ClassicalErgodicTheory (main and this head), GowersInverseTheorem and PolynomialOrbitsAndCubeGroups (open); Gowers norms of compact abelian groups are owned by GowersUniformityNorms and cited here; Host–Kra cube groups and cube measures of nilmanifolds are owned by PolynomialOrbitsAndCubeGroups and NilmanifoldsAndNilsequences and excluded here; the Host–Kra cube measures, seminorms and factors of general systems are owned here alone.

Source independence: 37 passages compared with 2 sources (the 37 locators above, among them the routes of §1.1 against the proof of Lemma 3.9, §2.1 step 2 against the proof of Lemma 4.2, §3.2 against the proof of Theorem 12.1, §1.4 against Remark A.25, §0.1 against §2.1, and §2.3 against Proposition 4.11), none shared beyond statements the mathematics forces; largest share HK05, 16 of 22 source citations in the layers; contents compared with HK05: independent (the layer order is forced by the Needs lines; §§1.2–1.4 and Layer 4 have no counterpart section there, the new coordinate is first where the source puts it last, and HK05 §§5–11 are not followed).

Research link: Layers 2–3 are the factors `Z_k` and the bound of Theorem 12.1 with which Host and Kra (2005) prove `L²` convergence along arithmetic progressions; Bergelson, Tao and Ziegler (2010, Appendix A) use the same theory for countable abelian groups in their inverse theorem. Rests on the README and on HK05 §12 and BTZ10 Appendix A.

Scope: mainstream mathematics — headlines stated in Host–Kra, Ann. of Math. 161 (2005), 397–488 (venue read on the journal's page) and Bergelson–Tao–Ziegler, Geom. Funct. Anal. 19 (2010), 1539–1596, Appendix A (venue read from the arXiv record's journal reference); ergodic theory; no cited source is the pull request author's; lowest rung rests on Tau Ceti's component kernel.

## Not verifiable

- Host–Kra as printed in the Annals: read in the authors' version, whose numbering the README says it follows; the printed pagination was not compared, and the README cites no page.
- Host–Kra, *Nilpotent Structures in Ergodic Theory* (AMS 2018): not read, no legal open copy. It appears only in the References; no locator of the layers rests on it.
- The Springer page of Bergelson–Tao–Ziegler was not readable (it redirects to a sign-in); the venue was taken from the arXiv record.

## Source issues

- **Gap** in HK05 at Theorem 12.1 and its proof (pp. 57–58 of the authors' version): the source states the constant `ℓ` for every `ℓ`, proves the inductive step for `ℓ ≥ 2` only and calls `ℓ = 1` similar, while the step for `ℓ = 2` uses `ℓ = 1` one dimension lower; it should give the argument for `ℓ = 1`, which as carried out in the roadmap yields `max(ℓ, √k)`; affects a stated result.

## For the human reviewers

- none
