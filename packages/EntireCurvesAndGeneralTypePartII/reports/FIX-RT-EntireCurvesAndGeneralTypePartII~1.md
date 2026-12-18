# FIX-RT-EntireCurvesAndGeneralTypePartII~1

Repairs for red-team round 1, passes a and b, both of head adc0730. Both passes accepted the roadmap and raised no finding (no F or R item). They raised four small corrections and seven format notes. Each item has its own section below. Ten are applied; one (pass b, N04, offered as an option) is not taken up, and the reason is given.

Only `packages/EntireCurvesAndGeneralTypePartII/README.md` changed: 22 lines. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and `additions/similar-nearby-idempotents.md` are unchanged. No statement changed its hypotheses or its conclusion. No Lean name was added, removed or renamed. Both reviews' sections for the human reviewers (the licence of AAC26, and the base being a board design) ask for no change, and none was made for them.

## RT-EntireCurvesAndGeneralTypePartII~1a/C01, RT-EntireCurvesAndGeneralTypePartII~1b/C01 (small correction) — applied

**What changed.** 7.5, the locators of (40) and (41): "step 40; proof in …" → "step 40, which states existence; the uniqueness is this roadmap's addition; proof of existence in …", and the same change for step 41.

**Verification.** AAC26, AH/HyperbolicCones/Regular.lean: step 40 (AAC26 line 82–83) is the statement ∀ f analytic near the sphere, ∃ a b holomorphic near the closed ball with f = a + star b on the sphere. Step 41 (AAC26 lines 85–88) gives the existence of U with det ≠ 0 and Uᴴ·U = H. Neither step has a uniqueness clause. The two uniqueness routes in 7.5 were recomputed (table below).

**Pattern.** Other statements that go beyond their step already say so: (33), (35), (36), (42), (43), (e) and (52). The Lean docstrings of `exists_add_conj_eq_on_sphere` and `exists_conjTranspose_mul_self_eq_on_sphere` give no AAC26 locator, so they need no change.

## RT-EntireCurvesAndGeneralTypePartII~1a/N01 (format note) — applied

**What changed.** 7.1, last API bullet: "Restriction to 𝔻̄ embeds 𝒟(ℂ) as a subalgebra of Tau Ceti's disc algebra" → "Restriction to 𝔻̄ maps 𝒟(ℂ) onto a subalgebra of Tau Ceti's disc algebra".

**Verification.** 𝒟(ℂ) is a set of maps ℂ → ℂ. f(z) = z and f̃ = z on 𝔻̄, z + (|z| − 1) off 𝔻̄, both lie in 𝒟(ℂ) (Dirichlet integral π). They are different maps with the same restriction, so the restriction is not injective. The image is a subalgebra because 𝒟 contains the constants and is closed under sums and products (first bullet of 7.1).

**Pattern.** The other uses in 7.1, Checks ("𝒟(ℂ) is smaller than the disc algebra") and in the route of (35)(ii) ("the f_i lie in the disc algebra") only use the image, so they stay.

## RT-EntireCurvesAndGeneralTypePartII~1a/N02 (format note) — applied

**What changed.** `*Needs:*` lines:
- (52): 8.2(a) added.
- (53): 8.2(a), 8.4(c) and 8.4(d) added.
- (43): 8.1, 8.2(a) and 8.2(b) added.
- (44): 8.1 added.
- Layer 11 Dependencies: "Layer 8 ((46))" → "Layer 8 (8.2(a), 8.4, (46))".

**Verification.**
- (52) and (53) are stated for supersolutions (8.2(a)), and (53) for points with the derivative bound and the envelope condition (8.4(c), (d)).
- The route of (43)(i) concludes that φ_min,δ < +∞ (8.2(b)) and uses det_FS (8.1). (43)(ii) is stated for supersolutions.
- The route of (44) works with metrics on 𝒯_y and with det_FS (8.1).

**Pattern.** (46) is also stated for "φ a supersolution at level δ", and its route works in the frame of 𝒯_X. Its needs line now begins "8.1, 8.2(a)". No other statement of Layers 8–11 is stated for supersolutions without 8.2(a) or (a) on its needs line: (e) and (44) have it.

The content repository's reader (`gen_umbrella` `Tree.refs`, run on a scratch tree) reads the new ids as these edges:
- 8.3 → 8.1, 8.2;
- 8.6 → 8.1;
- 8.7 → 8.1, 8.2;
- 11.1 → 8.2;
- 11.2 → 8.2, 8.4.

Every edge points to an earlier section, and there is no forward or self edge.

## RT-EntireCurvesAndGeneralTypePartII~1a/N03 (format note) — applied

**What changed.**
- Scope, *Toeplitz operators*: "owned by ToeplitzOperators (its §2.3)" → "owned by ToeplitzOperators §2.3".
- 8.1(f): "beside its §4.3" → "beside EntireCurvesAndGeneralType §4.3".

**Verification.** ToeplitzOperators (main, under OperatorTheory) has `### 2.3 Finite block symbols` (block Hardy space and matrix symbols). §4.3 of the base design is "The geometry of a cone".

**Pattern.** No other "its §" or "there" shorthand stands for another roadmap. "(written E there)" in the route of (48) names a symbol of EntireCurvesAndGeneralType §4.6(e), not a section.

## RT-EntireCurvesAndGeneralTypePartII~1b/C02 (small correction) — applied

**What changed.** Scope, *Idempotents in Banach algebras*: one sentence added. NoncommutativeGeometry N2, proving homotopy invariance of its pairings, conjugates a smooth path of idempotents to its start via a linear differential equation, solvable in every Banach algebra. That argument needs smoothness, gives no norm criterion and is no separate result. The dilation path of (36)(ii) is only continuous.

**Verification.** NoncommutativeGeometry README on main (content 50e96f1), N2, the paragraph on Fréchet algebras: e′ = [x, e] with x = [e′, e], conjugation u_t·e₀·u_t⁻¹ by the solution of u′ = xu, "as it is in every Banach algebra". This is inside the proof of homotopy invariance; N2 has no unit stating it.

On "only continuous": take P = [[1, g], [0, 0]] with g(z) = (1 − z)·log(1 − z).
- P is idempotent.
- g is continuous on 𝔻̄, and g′ = −log(1 − z) − 1 is square-integrable on 𝔻, so P ∈ 𝒟(M₂(ℂ)).
- d/dt P(tz) = z·P′(tz) is unbounded on 𝔻̄ at t = 1, so t ↦ P_t is not C¹ in the supremum norm.

**Pattern.** The supplier contract of BanachAlgebras §2.3 and the 7.4 text do not compare with other roadmaps, so they stay.

## RT-EntireCurvesAndGeneralTypePartII~1b/C03 (small correction) — applied

**What changed.** Summary, first sentence: "…whose goal is one theorem: … has function field of general type." → "…has function field of general type; and the variant in which the punctured cone is hyperbolic modulo the zero set of a homogeneous form not vanishing on the variety."

**Verification.** This follows the base's Summary (repaired design of EntireCurvesAndGeneralType, first sentence) word for word in substance. It also matches the base's Downstream entry for EntireCurvesAndGeneralTypePartIV: "if S(V) has no entire curve, or is hyperbolic modulo the zero set of a homogeneous G ∉ I, then k(V)/k is of general type".

**Pattern.** "The family's two theorems" in Downstream consumers (two bullets) and in Scope (*The later parts*) now refer to the two statements of the Summary, so they stay.

## RT-EntireCurvesAndGeneralTypePartII~1b/N01 (format note) — applied

**What changed.** (41), route step 4: "(uniqueness in `IsCompact.exists_eqOn_add_tendsto_cocompact`)" → that theorem splits κGV − 1 into parts holomorphic inside and outside (Y, Y(∞) = 0), and `IsCompact.eqOn_zero_of_eqOn_of_tendsto_cocompact`, the uniqueness, identifies the first part with the nonnegative Laurent part, 0. That declaration was also added to the needs line and the Tau Ceti contract.

**Verification.** Both declarations are at the Tau Ceti pin, in `TauCeti/Analysis/Complex/SeparationOfSingularities.lean`. The uniqueness theorem has these hypotheses:
- K is compact, V is open and K ⊆ V;
- g is holomorphic on V, h is holomorphic on Kᶜ, and h → 0 at infinity;
- g = h on V ∖ K.

Its conclusion is that g = 0 on V and h = 0 on Kᶜ. In step 4, K is the closed disc of radius r′ ∈ (r, 1) and V = B(0, ρ) with ρ > 1, so K ⊆ V holds. The Laurent parts (Σ_(k≥0), Σ_(k<0)) are a splitting of this kind.

**Pattern.** The route of (40) uses only the existence of the splitting, and its uniqueness clause comes from maximum modulus, so it needs no change. In the contract, `IsCompact.exists_eqOn_add_tendsto_cocompact` is still "used in (40) and (41)", and the uniqueness theorem is "used in (41)".

## RT-EntireCurvesAndGeneralTypePartII~1b/N02 (format note) — applied

**What changed.** Route of (52):
- Step 2: "FS(X̂; b_j) ≤ A₄₆" → "Σ_j FS(X̂; b_j) ≤ A₄₆", as (46) states it.
- Step 3: "FS(X̂; b_j) ≤ max(A₄₆, 0)" now gives its reason: "≤ Σ_i FS(X̂; b_i) ≤ max(A₄₆, 0) … (the terms are ≥ 0)".
- Step 5: "2n·A₄₆·E" → "2n·max(A₄₆, 0)·E", with E = E(X̂).

**Pattern.** The Check "The sum in step 5" had the same slip. It now reads ε·(A₄₆·(1 + E) + 2n·max(A₄₆, 0)·E) ≤ (2n + 1)·max(A₄₆, 0)·ε·(1 + E), since A₄₆ ≤ max(A₄₆, 0) and 0 ≤ E ≤ 1 + E. It no longer needs the proviso "for A₄₆ ≥ 0". The constant A = (2n + 1)·max(A₄₆, 0) of (52) is unchanged.

## RT-EntireCurvesAndGeneralTypePartII~1b/N03 (format note) — applied

**What changed.**
- Needs line of (38): "EntireCurvesAndGeneralType §§3.2(c)(iii), 4.5(d)(ii) and 4.5(d)(iv)" → "§§3.2(c)(iii), 4.5(d)(i), 4.5(d)(ii) and 4.5(d)(iv)".
- Layer 9 Dependencies: §4.5(d)(i) added in the same way.

**Verification.** Step 3 of (38) lets ω_(δ,φ)(X_k; X_k′) → ω_(δ,φ)(Y; Y′) pointwise. This needs y ↦ H(y) continuous on pts, which is clause (d)(i) of the base design's §4.5: "a map H, continuous on pts with Hermitian values, with ω_(δ,φ)(y; V) = H(y)(V)".

**Pattern.** The needs lines of (34), (43) and (49) already list §4.5(d)(i), and so do the Dependencies of Layers 7, 8 and 10.

## RT-EntireCurvesAndGeneralTypePartII~1b/N04 (format note) — disputed

**What changed.** Nothing. The BanachAlgebras §2.3 unit stays README-only, and there is no `additions/similar-nearby-idempotents.lean`.

**Evidence.**
1. The note offers this as "an option, not a request". It agrees that the invertibility clause is "a few lines from `Units.oneSub`". By the acceptance-test rule, a theorem that close to the library is a README target, not a sorried declaration.
2. BanachAlgebras' `Suggested.lean` on main states that roadmap's headline theorems. Layer 2 has `normal_of_isometric_calculus`, `finite_spectrum_calculus_iff` and `ritt_power_bound`, but nothing at the level of a lemma like this one.
3. The worker elaborates the supplier's `Suggested.lean` with any `.lean` addition appended, and it lists every non-sorry warning. Main's lines 153 and 162 of that file use `continuous_subtype_val`. At the Mathlib pin this name is deprecated (`Mathlib/Topology/Constructions.lean`, line 388, since 2026-11-10). An appended declaration cannot silence those warnings. The package's earlier run with such a Lean unit was refused for exactly this reason.

## Checks

- **Elaboration.** `lake env lean packages/EntireCurvesAndGeneralTypePartII/Suggested.lean` (from the content checkout) took 1.1 s. The only output is six warnings "declaration uses `sorry`", at lines 151, 163, 171, 183, 269 and 283, and there are no errors. The file is unchanged in this round.
- **`#check @name`.** I ran it on all 27 declarations in one scratch copy, with 0 errors. The elaborated types are those of the round's signatures. No binder is lost, and each type agrees with its README statement: (33), (35)(i), (40), (41), 7.6(c), 8.2(a), 8.4(c), 8.4(d), 9.1, (38) and (53), plus the restated carriers. Nothing changed.
- **Dependency check.** `gate --depcheck …/README.md --name EntireCurvesAndGeneralTypePartII --order …/ORDER.txt --movable --content …` printed:

      depcheck: 43 roadmaps, 144 edges, 0 problem(s)

  There is no UPWARD, CYCLE or moved line.
- **Full gate on a scratch copy** (README, Suggested.lean and metadata.toml): every check is 0 except `git=1`. That one is "not a git repository", which comes from the scratch copy.
- **Supplier additions.** `additions.package_problems` reports 0 problems.
- **Citations.** `roadmaps resolve` gives one lead, "EntireCurvesAndGeneralType §§4.1: no roadmap … on main or in an open pull request". This is expected, because the base is a board design. No Lean name is unresolved.

### Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary, the family's second theorem | base design Summary; base Downstream entry for PartIV | both state: no entire curve, or hyperbolic modulo the zero set of a homogeneous G ∉ I, implies general type | agrees with "two theorems" in Downstream and Scope | sentence added |
| 7.1, restriction to 𝔻̄ | f = z, f̃ = z on 𝔻̄ and z + (abs(z) − 1) off it | both in 𝒟(ℂ), Dirichlet integral π each; equal restrictions, f ≠ f̃ | not injective; the image is closed under +, ·, constants | "maps onto" |
| (40) uniqueness | f = Re z: (z/2, z/2) and (z/2 + 1, z/2 − 1) | κ = 1: a′ = a + 1, b′ = b − conj(1); on 𝕋, z/2 + 1 + conj(z/2 − 1) = Re z | as stated; step 40 has existence only | locator |
| (41) uniqueness | H = abs(1 + z/2)², U = 1 + z/2, U′ = e^(iθ)(1 + z/2) | U′ = QU with Q = e^(iθ), unitary and constant; det U′ ≠ 0 on 𝔻̄ (zero at −2) | as stated; step 41 has existence only | locator |
| (41) step 4 | f = 1/z and f = z + 1/z on r < abs(z) < ρ, K = closed disc of radius r′, V = B(0, ρ) | splittings (0, 1/z) and (z, 1/z); two splittings differ by g₁ − g₂ = h₂ − h₁ on V ∖ K, hence 0 by the uniqueness theorem; nonnegative Laurent part 0 iff g = 0 | as stated; hypotheses K ⊆ V met since r′ < 1 < ρ | wording, citation |
| (52) step 2/3 | n = 2, FS values 0.3, 0.5 on 𝕋, A₄₆ = 1 | each ≤ 0.8 ≤ 1 = max(A₄₆, 0) | true | sum written |
| (52) step 5 and Check | (n, A₄₆, E, ε) = (1, 2, 3, 0.1); (1, −1, 3, 0.1) | 0.1·(2·4 + 2·2·3) = 2.0 ≤ 3·2·0.1·4 = 2.4; 0.1·(−4 + 0) = −0.4 ≤ 3·0·0.1·4 = 0 | true for all A₄₆, so the proviso goes | max written |
| (38) step 3, §4.5(d)(i) | ℂ², K = 0, δ = φ = 0 | ω_(0,0)(y; V) = −2·FS(y; V), H(y) = −2(abs(y)²·1 − y·y*)/abs(y)⁴, continuous on ℂ² ∖ {0} | pointwise convergence needs it | needs line |
| Needs lines of (43), (44), (46), (52), (53) | own edges read by `Tree.refs` | 8.3 → 8.1, 8.2; 8.6 → 8.1; 8.7 → 8.1, 8.2; 11.1 → 8.2; 11.2 → 8.2, 8.4 | all to earlier sections, no cycle | ids added |
| Scope, NoncommutativeGeometry N2 | P = [[1, g], [0, 0]], g = (1 − z)·log(1 − z) | P² = P; ∫ abs(g′)² < ∞ (g′ = −log(1 − z) − 1); sup over 𝔻̄ of abs(z·g′(tz)) = ∞ at t = 1 | the dilation path is continuous, not C¹ | sentence |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.2 (38) | EntireCurvesAndGeneralType §4.5(d)(i) | base design (board) | yes | H continuous on pts with Hermitian values |
| 8.1(f) | EntireCurvesAndGeneralType §4.3 | base design (board) | yes | "The geometry of a cone"; named as where the clause belongs, nothing consumed beyond the existing §§4.3(b)(ii), (iv) |
| 7.5 (41) | Tau Ceti `IsCompact.eqOn_zero_of_eqOn_of_tendsto_cocompact` | yes, at the pin | yes | uniqueness of the splitting, K ⊆ V compact in open |
| Scope, Toeplitz operators | ToeplitzOperators §2.3 | yes, main (under OperatorTheory) | yes | finite block symbols; boundary only, nothing consumed |
| Scope, idempotents | NoncommutativeGeometry N2 | yes, main | n/a | boundary only, nothing consumed |
| Summary | EntireCurvesAndGeneralType (Summary) | base design (board) | yes | the second theorem of the family |

## Notes for the maintainer

- No name that other roadmaps cite changed. No section, layer or label moved. No new target was added and none was removed.
- Ownership is unchanged. The added sentence on NoncommutativeGeometry N2 records a neighbour, which this roadmap does not consume. The search for owners of nearby idempotents covered main, the board packages and the open roadmap heads listed for this job. It found BanachAlgebras §2.3 (this package's addition), StableHomotopyKTheory §4.29 and NoncommutativeGeometry N2.
- The new needs-line ids all point inside this roadmap. The only cross-roadmap id added to a needs line is EntireCurvesAndGeneralType §4.5(d)(i), which is already cited elsewhere.
- BanachAlgebras' `Suggested.lean` on main uses the deprecated `continuous_subtype_val` (lines 153 and 162). Any `.lean` supplier addition to that roadmap will meet these warnings in the worker's check until BanachAlgebras is revised.
