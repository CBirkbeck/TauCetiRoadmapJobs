# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `7d85c93`. Checked: the three new sections (2.10 integral spinor norms over a local ring, 2.11 short independent vectors of hermitian lattices over CM orders, 6.12 signatures on Witt groups of S-integers), their routes and Checks, the new reference entry, the two new source locators (CDH III Corollary 2.3.16 and Pila–Tsimerman Lemma 3.7, read at their locators), every cross-roadmap section the new text cites, and the three consumers that cite the new sections. All three statements and all their Checks are correct as written, and no finding remains. There are four small corrections: route step (i) of 6.12 proves an injectivity statement that two consumer roadmaps also own; inputs are missing from the `*Needs:*` lines and dependency lists; and two points in the pull-request description. There is one format note and nothing for a human to decide.

## C01 — Route step (i) of 6.12 proves the integral Witt injection, which two roadmaps that consume this one already state, so the library would build it three times

Step (i) of the 6.12 route proves that extension of scalars `W^s(O_(F,S)) → W^s(F)` is injective by intersecting a field Lagrangian with `P` (line 2950). GeometryOfNumbersAndQuadraticArithmeticPartII §0.2 states the same theorem as its own target, for every Dedekind domain. ArithmeticKTheory §3.5 proves it too, with the same strict-Lagrangian argument, and its contracts say that "§3.5 owns the Dedekind Witt injection". Both roadmaps consume this one, so 6.12 cannot cite either of them. The statement therefore moves down to this roadmap.

The smallest repair would state step (i) as a numbered item of 6.12. The argument as written proves it for every Dedekind domain whose fraction field has characteristic different from 2, so that is the natural generality. The two consumers could then cite the item instead of re-proving it. Alternatively, keep it as a route step and accept the duplicate. Which to do is the author's choice.

## C02 — Several inputs of the new sections are missing from their `*Needs:*` lines and from the Layer 2 and Layer 6 bookkeeping

An implementer reading the `*Needs:*` lines would not see all the inputs the new sections use:

- **`*Needs:*` lines.** The `*Needs:*` line of 2.10 (line 641) omits 2.4. Yet its statement uses the spinor norm of 2.4.2–2.4.5, and its first Check uses the Check of 2.4.5. The line for 2.11 (line 653) omits 2.7.1, whose sesquilinear convention the statement adopts. The line for 6.12 (line 2952) omits three inputs:
  - weak approximation at the real places (Mathlib `NumberField.InfinitePlace.denseRange_algebraMap_pi`), used by step (iii);
  - the fact that the Witt group of a finite field is killed by 4, which step (iii) uses and which no layer or supplier names;
  - 6.11.1 and 6.4.5, which its first Check uses.
- **Layer dependency lists.** The Dependencies of Layer 2 (line 666) do not mention ReductiveGroups §§9B.6–9B.7, SchemeAndStackFoundations §2.11, or Layer 1 and SuccessiveMinima 0.1 (used by 2.11). The Dependencies of Layer 6 (line 2966) do not mention GlobalQuadraticForms §8.3 or QuadraticFormInvariants Layer 6.
- **Supplier contracts.** Under *Exact supplier contracts*, SchemeAndStackFoundations is a new supplier and has no subsection. The ReductiveGroups, QuadraticFormInvariants and GlobalQuadraticForms subsections do not name the sections that 2.10 and 6.12 consume.

Adding these items is the whole repair.

## C03 — The description says each supplier gains a line naming its new consumer, but this README gains none

The description says that "the only other added lines are reference-list entries for sources the new units cite and one line per supplier naming the new consumer". This README gains the Pila–Tsimerman reference entry. Its *Downstream consumers* section (line 2968) is unchanged, although it now has three new consumers:

- ComplexMultiplicationAndExplicitReciprocityPartII, for 2.11;
- LevelOneAutomorphicFormsForClassicalGroups, for 2.10;
- ArithmeticKTheory, for 6.12.

Either add that line here, or have the description say "and, for some suppliers, one line naming the new consumer".

## C04 — The description does not order this revision against #3027, the other open revision of this roadmap, and the two heads conflict in this README

The description mentions #3027 only for AnalyticNumberTheoryPartI. Its closing note says: "The additions sit at the ends of layers, away from existing text." However, #3027 retitles §2.9, rewrites the Layer 2 Dependencies and adds a Layer 2a immediately after them, while this pull request inserts 2.10–2.11 just before the Layer 2 Examples. A test merge of the two heads reports a content conflict in this README.

Every id that the new sections cite still exists at #3027's head: 1.1.5, 1.2.13a, 1.2.14, 2.4.2, 2.4.5, 2.6.11, 2.7.1, 6.4.2a, 6.4.5, 6.8a, 6.9.3 and 6.11.1. So the rebase only moves text. Say in the description which of the two merges first and that the other is rebased on it.

## N01 — The Pila–Tsimerman reference entry records the state of checking rather than an edition

In the new References entry (line 3251), "edition identified but not collated" is process narrative. "Locators refer to the arXiv v1 pagination; published in Compositio Math. 149 (2013), 204–216" would tell a reader the same thing timelessly.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 2.10.1, `q = xy` over `ℤ₂` | `n = 2`, `diag(3, 1/3)` | `det b_q = −1`, a unit; `τ_(1,1)τ_(1,3) = diag(3,1/3)`; θ = `1·3`, a nonsquare unit class | holds; image not trivial |
| 2.10.1, nondegeneracy needed | `x² + y²` over `ℤ₂` | Gram `diag(2,2)`, det 4; `τ_(1,1)τ_(1,0)(a,b) = (−b,a)`; θ = `2·1 = 2`, odd valuation | the hypothesis is load-bearing |
| 2.10.1, odd rank | `n = 1`, `ux²`; `n = 3`, `q₃` | `disc'(ux²) = u`, SO trivial; `q₃` has Gram det −2, `disc' = −1`, so `det(c+cᵀ) ∈ 2ℤ₂^×` | matches ReductiveGroups 9B conventions |
| 2.10, `SO(q)(A)` is the scheme points | `n` even, `g` with `det g = 1` | `det = (−1)^(D_q)`, `D_q` constant on Spec A, `−1 ≠ 1` in A, so `D_q(g) = 0` | holds |
| 2.10, normalisation | `k` reflections, `k` even | `∏2q(v_i) = 2^k∏q(v_i)`; `v x v⁻¹ = −τ_v(x)`; `ν(v₁⋯v_k) = ∏q(v_i)` | same class; the lift acts as `∏τ_(v_i)` |
| 2.11.1, minima bound | rank `m` | `∏λ_i ≤ 2^m covol/(2/√m)^m = m^(m/2) covol`; squared gives `∏λ^sq ≤ m^m det Gram`; each `λ_j^sq ≥ 1` | `q(v_i,v_i) ≤ m^m D` |
| 2.11.1, index | `n = r = 1` | `q(ωv,ωv) ≤ (2n)^(2n)|disc R|·m^m D`; `covol M′ ≤ (…)^(nr)`; `C = 16`, `a = 2` | `[L:M′] ≤ covol M′` since `covol L ≥ 1` |
| 2.11, trace-form Gram | `R = ℤ[2i]` | `det[[1,2i],[1,−2i]] = −4i`, `|·|² = 16 = |disc R|` | holds |
| 2.11 Check 1 | `L = ℤ[i]`, `h = k x̄y` | Gram `diag(2k,2k)`, `D = 4k²`; min `h = k`; bound `256k⁴` | true |
| 2.11 Check 2 | `R = ℤ[2i]`, `L = ℤ[i]` | `D = max(2,16,1,4) = 16`; `[L:Rv] = 2|v|² ≥ 2` | true |
| 2.11 Check 3 | `v = 2` in `ℤ[i]` | `[ℤ[i] : 2ℤ[i]] = 4` | true |
| 6.12.1, `F = ℚ`, `S = ∅` | `W^s(ℤ)` | `ℤ⟨1⟩ ⊕ ℤ⟨−1⟩` modulo `(1,1)`; `⟨1,−1⟩` has Lagrangian `(1,1)`, so `sig` is an isomorphism | true |
| 6.12.1, `S = {2}` | `x = ⟨2⟩ − ⟨1⟩` | maps to `⟨1,−2⟩` under `B/2`, which is anisotropic; `2x = 0` since `2 = 1²+1²` gives `⟨2,2⟩ ≅ ⟨1,1⟩` | kernel ≠ 0, finite |
| 6.12, `S` infinite | `W(ℚ)`, `⟨p,−1⟩` | signed discriminant `−(−p) = p`, distinct for distinct primes | infinite kernel; finiteness of S is needed |
| 6.12, image | `⟨1,a⟩` | signature `2` at `ρ_i`, `0` elsewhere; cokernel killed by `|W(𝔽_q)| ∈ {2,4}`; `F = ℚ` gives image `ℤ ⊇ 8ℤ` | rank `r₁` |
| 6.12, step (i) | `P` of rank `n` | `rk(Λ∩P) = n/2 = rk (Λ∩P)^⊥`; both saturated, so equal | metabolic; the same argument as CDHIII2026v4 line 2230 |
| 6.12, step (ii) | nondyadic `p ∉ S` | unimodular gives `⟨u_i⟩`, whose class in `W(k(p))` is fixed by rank parity and discriminant; discriminant group `O_S^×/2` by `Cl[2]` is finite | finite kernel |
| Locator: CDH III Cor 2.3.16 | CDHIII2026v4 lines 2217–2239 | statement on p. 47, proof on p. 48; `W^s(O)` is finite by free of rank `r₁` | supports 6.12 |
| Locator: PT Lemma 3.7 | PT lines 362–380 | printed p. 9; case `I ⊂ O_K^(n1)` with the form `ζE`; reduced basis, independent subset, bounded entries | README generalises it with its own route |
| Headline theorems | Suggested.lean | unchanged by the diff; 21 sorry warnings and nothing else | no change |

- Source locators checked: 2 new (CDH III Cor 2.3.16, pp. 47–48; Pila–Tsimerman Lemma 3.7, p. 9). The source-free route of 2.10 was checked against ReductiveGroups §§9B.6–9B.7 on main.
- Library declarations opened at the pins:
  - Tau Ceti `ZLattice.covolume_sq_eq_det_gram` (Algebra/Module/ZLattice/Covolume.lean:253);
  - Tau Ceti `CliffordAlgebra.spinorNorm` (LinearAlgebra/CliffordAlgebra/Spin/SpinorNorm/Basic.lean:155);
  - Tau Ceti `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume` (NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean:610);
  - Mathlib `ZLattice.covolume_div_covolume_eq_relIndex'` (Algebra/Module/ZLattice/Covolume.lean:171);
  - Mathlib `NumberField.InfinitePlace.denseRange_algebraMap_pi` (NumberTheory/NumberField/InfinitePlace/Basic.lean:623).
- Cross-roadmap citations resolved on main:
  - ReductiveGroups: Conventions for §§9B.5–9B.8, §9B.6, §9B.7 (field-points clause and exact sequences);
  - SchemeAndStackFoundations §2.11 (`H¹_fppf(X, 𝔾_m) = Pic(X)` for every scheme);
  - GlobalQuadraticForms §8.3;
  - QuadraticFormInvariants Layers 1, 3, 4 and 6 (6D: `u(K) = 4` and the classification);
  - SuccessiveMinima 0.1.
- Internal ids resolved: 1.1.5, 1.2.13a, 1.2.14, 2.4.2–2.4.5, 2.6.11, 2.7.1, 6.4.2, 6.4.2a, 6.4.5, 6.8a `weightHeartGWComparison`, 6.9.3 and 6.11.1. The new ids 2.10, 2.11 and 6.12 are unused at the merge base.
- Downstream use:
  - 2.11 for ComplexMultiplicationAndExplicitReciprocityPartII (its README, line 1054): 7 clauses (E, R, L, h, N, D, conclusion). Each matches 2.11.1 word for word.
  - 2.10 for LevelOneAutomorphicFormsForClassicalGroups `spinor_charpoly_obstruction` at p = 2: its regularity condition is `det(c+cᵀ) = ±1` or `±2`, which is 2.10's nondegeneracy over `ℤ₂`. Its `specialOrthogonalPoints` is 2.10's `SO(q)(A)`.
  - 6.12 for ArithmeticKTheory §3.5 finite generation: finite kernel, image of rank `r₁`, additivity, metabolic vanishing, compatibility with enlarging S and transport, and unit line ↦ `(1,…,1)`. Each is stated in 6.12.1.
- Dependency check: `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`. None of the new suppliers (ReductiveGroups, SchemeAndStackFoundations, GlobalQuadraticForms, QuadraticFormInvariants) cites this roadmap.
- Automatic checks: all passed (the only note is the bare `import Mathlib`, a form note with no remark). Elaboration with `lake env lean`: exit 0, 21 `sorry` warnings, nothing else, no `set_option`; Suggested.lean is unchanged by the diff. No change outside the pull request's own folders, and no machine paths.
- Overlap check: read HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory and SuccessiveMinima.
  - Nothing is shared with 2.10, 2.11 or 6.12; SuccessiveMinima 0.1 is cited and SuccessiveMinima owns it.
  - The Dedekind Witt injection of 6.12 step (i) is owned by GeometryOfNumbersAndQuadraticArithmeticPartII §0.2 and claimed by ArithmeticKTheory §3.5 (C01).
  - No other owner of the 2.10 or 2.11 objects was found on main or at any open head.
  - #2772 merges cleanly; #3027 conflicts (C04).
- Source independence: changed passages only. 7 passages were compared with 2 sources (the statements, routes and Checks of 2.10, 2.11 and 6.12, against CDHIII2026v4 Corollary 2.3.16 and proof, and Pila–Tsimerman Lemma 3.7 and proof); none share wording beyond formulas. The largest share is Schlichting2010, about 71 of 287 source lines. Contents were not compared, since no layer was added, removed or reordered.
- Research link: 2.11 is the lattice step of Pila–Tsimerman's André–Oort theorem for `A₂` (Pila–Tsimerman 2013, Lemma 3.7), consumed by ComplexMultiplicationAndExplicitReciprocityPartII. 6.12 feeds the finite generation of L- and Grothendieck–Witt groups of number rings (Calmès et al. 2020, Corollaries 2.3.16 and 2.3.18). This rests on the README and the sources read.

## Not verifiable

- The published Compositio version of Pila–Tsimerman (2013) was not opened. The locators were checked against arXiv v1, which is the version the README cites.
- Milnor–Husemoller, Chapter IV, Theorem 4.1, which CDH III cites inside its proof of Corollary 2.3.16, was not opened; the README does not cite it.

Automatic checks set aside as false positives: the elaborated-signature scan reports the hypothesis that `Γ` is `SL_n(ℤ)` as dropped from `dani_margulis_nondivergence` and `siegel_mean_value`. In both elaborated types it is present as an unnamed premise. The scan reads a hypothesis whose name vanishes on elaboration as lost.

## Source issues

- **Misprint** in Pila–Tsimerman 2011 (arXiv:1106.4023v1) at Lemma 3.7 and the paragraph before it, printed pp. 8–9: the source puts the polarization matrix and the matrix `g` in `M_(g×g)(K₁)`; acting on `K₁^(n₁)` they should be `n₁ × n₁` (the two agree only when `A₁` is an elliptic curve); affects nothing.

## For the human reviewers

- none
