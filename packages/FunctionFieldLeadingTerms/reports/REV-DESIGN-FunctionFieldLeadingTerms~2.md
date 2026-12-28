<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48217#issuecomment-8141172469 -->
Review (claude) of bfb00ce

Verdict: accepted

**Source independence:** 23 passages compared with 2 sources, none shared; largest share OAI26lib, 21 of 23 locators; contents compared with OAI26lib (its folder structure; a formal library has no table of contents): independent

**Research link:** Supplies the incomplete L-function and the twisted length test for the function-field Birch–Swinnerton-Dyer route of OpenAI (2026): OAI26TCD Theorem 1.2 and Lemma 13.12, and the assembly file of OAI26lib, both read at their locators; 4.23 applies the cohomological Euler product to `V_ℓA`. Rests on the README's Summary and Provenance and on these sources.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers OAI26lib's cells, frames and twisted-length statements and their unrefereed venue. The field is arithmetic algebraic geometry. The general scheme/curve additions use Deligne, Publications mathématiques de l'IHÉS 43 (1974), §§1.12–1.15, verified in the Numdam text. Native algebra, schemes and Tate modules supply the lower rungs.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: the five findings of round 1 that the repair applied (the abstract-site domain, the chart condition of the bridge, the simultaneous cells, the positive-dimension hypothesis, the length convention) are repaired, the new section 2.25 survives the computations below, and I found no false statement, missing hypothesis or departure from the filed text. The first finding of round 1 (suppliers that exist only on the board) was answered "not actionable in this package"; that reason holds, six of the seven suppliers now have accepted designs that I read clause by clause, and the seventh, TransferToTheTorus, still has no design (see `## Not verifiable` and the human reviewers' section). There are two small corrections and two format notes, none blocking.

## C01 — The route for the instance of the class of cells uses the comparison of AbelianDualityOnTori §1.13 over `k_p` and compatibly with Frobenius, which that section does not state.

An implementer who wants the instance of 2.7(e), and not only the class, is sent to a section that covers less than the route uses. In the route of 2.7 (the sentence on (present), and again for (f)(iii)–(v)), the compact cohomology of a pulling pocket over the geometric torus is compared with `H^j_c(𝕋_k̄, ·)` by "AbelianDualityOnTori §1.13, stated there over `𝔽_p`; its route applies over `k_p`". I opened §1.13 in the accepted design of AbelianDualityOnTori: it is stated for pockets over `U_p → Spec 𝔽_p` with end field `L_p = 𝔽_p((T))`, and its isomorphisms are "natural in maps of such pockets". Clause (present) of 2.7(d) needs two things beyond that: the constant field `k_p` with the end fields `L_p^g`, and compatibility with the map `F` of a compact model, which lies over `Spec φ` and is not a map of pockets over a fixed base (over `𝔽_p` the Frobenius `φ` is the identity, so §1.13 never meets this case). The mathematics is sound: `L_p^g` is a union of the complete fields `𝔽_(p^n)((T))`, hence henselian, and it contains the henselisation of `k_p(T)` at each end as a dense subfield, so DefectOfValuedFields §4.1 gives the same Galois groups; and every step of §1.13 is natural for automorphisms of the constant field. No stated result depends on it (2.7(e) is a class, 4.15(a) and 5.20 assume it, 4.23 and 5.24 avoid it), which is why this is a correction and not a finding.

The smallest change: say in the route, in one sentence, that the comparison is needed over `k_p` and naturally for arrows over `Spec φ`, and that neither is stated in §1.13; or state that form as a clause of 2.25 (it is the comparison of `H^j_c` of a compact model with the `H^j_c(𝕋_k̄, A)` of 2.25(b)), with AbelianDualityOnTori §1.13 and DefectOfValuedFields §4.1 on its `*Needs:*` line.

## C02 — The determinant formula of 4.23(b) and the descent of 4.23(c) are the coefficient form of DeligneWeightsAndPurity §1.10 for `V_ℓA`, which the route of 4.23 proves again instead of citing.

A reader of 4.23 cannot tell that the cohomological Euler product already has an owner. DeligneWeightsAndPurity §1.10 on main states, for a constructible finite-model coefficient sheaf on a separated scheme of finite type over a finite field, the determinant formula `∏_i det(1 − tF | H^i_c)^((−1)^(i+1))` and descent to `ℚ` when the Euler-series coefficients are rational; 4.15(b)(ii) of this design says exactly that and calls 4.23(b), (c) "the classical form". The route of 4.23(b) nevertheless rederives the formula from InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 and the uniqueness of a series with given ghost components, and its `*Needs:*` line lists §0.10 of that roadmap but not §1.10. What 4.23 adds is its own: that `(A[ℓ^n])_n` is a normalised lisse system with stalk `T_ℓA_x̄` (so §1.10 applies), the rational and `ℓ`-independent fibre traces of (a), independence of `ℓ` in (c), and (d).

The smallest change: in the route of 4.23(b) and (c), cite DeligneWeightsAndPurity §1.10 for the determinant formula and the descent, keep the verification that `V_ℓA` is a sheaf it applies to, and add §1.10 to the `*Needs:*` line and to the Dependencies paragraph of Layer 4. The statements of 4.23 stay as they are.

## N01 — Section 2.25 points at 2.7(c) inside its definition of the operators, while its `*Needs:*` line (rightly) does not list 2.7.

"The operators `φ_A` are induced, as `F` is on a compact model (2.7(c)), by `Spec φ`" reads as a use of 2.7, and 2.7 needs 2.25. It is a comparison only; would say "induced by pull-back along `Spec φ`" and drop the pointer, or mark it as a comparison.

## N02 — Sections 3.22, 4.23 and 5.24 carry no source line in the README, although the plan and the manifest record one for each.

`design/plan.json` gives 3.22 the locator OAI26lib IntegralCellularCohomology/Twist.lean (estimate, cost, ratio_value), 4.23(a) the locator OAI26TCD Lemma 13.12 (p. 70) and 5.24(b) the locator OAI26lib LeadingCoefficient/TwistTheory.lean, and `sources.toml` lists 3.22 and 4.23 under `cited_for`. A parenthesis at the end of each route ("general form beside …") would let a reader of the README find them.

## Verified sound

### The findings of round 1, one by one

| Round 1 | State | Repaired passage (design/README.md) |
| --- | --- | --- |
| F01 (P1), seven suppliers with no readable sections | settled as "not actionable in this package"; the reason holds | No change was owed. On the board's main branch six of the seven now have accepted designs (AbelianDualityAndLifting, NeronModelsAndHeights, NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnTori, each with `design/review.json` "accepted" and a line in the board's merge order, lines 552–561). I read every cited clause there (table below). TransferToTheTorus has a triage and a filed text only. Not re-raised. |
| F02 (P2), abstract site narrowed | repaired | 2.6(b): "Let `S` be a site with a conservative set of points: a category with a Grothendieck topology … whose fibre functors jointly reflect isomorphisms"; 3.9(b): "on a site `S` with a conservative set of points (2.6(b))". The small étale site is stated as the application. |
| F03 (P2), chart condition of the bridge | repaired | 2.7(g)(3): "a disk `d_v : Spec k⟦X⟧ → P` with centre `x_v` that is standard in a chart (*the chart condition*: for some scheme `Y`, morphism `h : P → Y` and open immersion `c : 𝔸¹_k → Y`, `h∘d_v` is `c` composed with the formal disk …) and a morphism `t_v : Spec k((X)) → U` with `j_U∘t_v` equal to `d_v` composed with the puncture". It agrees field by field with OAI26lib CompactSupportCohomology/Coast.lean, structure Coast (`sq`, `chart`, `ends`, `cmp`; lines 63–81 of its extraction). The ramified-disk computation is a Check. |
| F04 (P2), simultaneous cells | repaired | New section 2.25 "Cells of a cut of the torus", and the route of 2.7(e) now reads "which are the cells of a cut of the torus (2.25 …)". EtaleCohomologyFoundations §F.10.4 is no longer cited. What remains of the route is C01. |
| F05 (P2), `H⁰_c` contract without `d ≥ 1` | repaired | Contract "From TauCetiRoadmap.EtaleDualityAndPerverseSheaves": "smooth, separated, connected and affine `X` of dimension `d ≥ 1` … The bound `d ≥ 1` excludes `X = Spec k`". Matches §0.6 of that roadmap on main (its paragraph on degrees `0` and `2d`, clause (b)). |
| F06 (P2), `len_ℓ` only for abelian groups | repaired | Conventions: "For a group `H`, commutative or not, `len_ℓ(H) = v_ℓ(#H)` if `H` is finite and `0` otherwise", with the cokernel law kept for finite abelian groups. |
| C01, wrong Check pointer in 5.20 | applied | "the value of the frame of the second Check of 5.16". |

The repaired patterns were looked for in the rest of the text: every other clause of the bridge and of the bounds class agrees with the filed §7 and with Bridge.lean and Bounds.lean; the other supplier summaries I compared with their sections on main (AbelianSchemesAndArithmeticModuli §A6.11, WeightsInEtaleCohomology §2.1, DeligneWeightsAndPurity §§0.10 and 1.10, EtaleCohomologyFoundations §§0.7, F.3 and F.6, DefectOfValuedFields §4.1) drop no hypothesis; no other statement narrows a filed domain.

### Adversarial computations

Lengths are `len_ℓ`; "order 1" is the zero group. The rows cover the passages the repair changed or added, the fifteen sampled targets and the headline theorems. For the sections no repair touched and that are not in the sample (1.1, 1.3, 2.8, 4.12, 5.16–5.18) I rely on the rows of round 1, which carry computed values.

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Conventions, `len_ℓ` on groups | `A₃ → S₃ → C₂`; `ℤ`; trivial group | `v₂`: 0 + 1 = 1 = `v₂(6)`; `v₃`: 1 + 0 = 1 = `v₃(6)`; `len_ℓ(ℤ) = 0` by stipulation; trivial: 0 | holds; cokernel law rightly kept abelian (a quotient of `S₃` by `⟨(12)⟩` is no group) |
| 2.6(b), conservative points | étale site of `Spec k_p` with no point and with its point; `A ↦ A[ℓ]` | no point: `ℤ/ℓ²` would have "exponent `ℓ`", global sections give order `ℓ²`, not killed by `ℓ`; with the point the stalk has order `ℓ²`. `A[ℓ]` on `0 → ℤ/ℓ → ℤ/ℓ² → ℤ/ℓ → 0` gives `ℤ/ℓ ≅ ℤ/ℓ → ℤ/ℓ` with second map 0 | both Checks true; conservativity is needed for "`D(F_n)` is killed by `ℓ^n`" in 3.9(b) |
| 2.7(d), sign of (trace) | constant `ℤ/ℓ^k` on `𝕋_p`, `r ≥ 1` | fibre sum `p^r − 1`; `−tr(φ^r | H¹_c) + tr(φ^r | H²_c) = −1 + p^r`; opposite sign `1 − p^r` | correct. Pull-back along `Spec φ` sends a root of unity `ζ` to `φ(ζ) = ζ^(1/p)`, so it acts on `ℤ/ℓ(−1)` by `p`: the geometric convention |
| 2.7(g)(3), chart condition | char 3, `ℙ¹`, `𝔾_m`, `R = ℤ/2`, disks `T ↦ X²` and `T ↦ X` | ramified: the Kummer class of `T` restricts to the class of `X² = 0`, so `H¹_c` of the pocket has order 2·2 = 4, the fibre over the full disks has `H¹ = coker(ℤ/2 → (ℤ/2)²)` of order 2. Standard: restriction injective, orders 2 and 2. `g(X²) = X` has no solution (`g(X²)` is even) | the Check is true and the restored hypothesis excludes it |
| 2.25(b), concentration and the sequence | `A` lisse of exponent `ℓ^k`, `ℓ ≠ p`, `Z ≠ ∅` | `H⁰(X_Z, j_Z!A) = 0` (open-closed support on the connected `U_Z,k̄`, zero near the ends); `Hⁱ(X_Z) = 0` for `i ≥ 2` (affine curve); `Hⁱ_Z = ⊕_z Hⁱ_z`, which is `A_z(−1)` for `i = 2` and 0 otherwise; the localisation sequence then reads `0 → H¹_c → C₁ → C₂ → H²_c → 0` and forces `H⁰_c = 0` | correct; both functors exact on such sheaves |
| 2.25, cut `{1}`, `A = Λ = ℤ/ℓ^k` | any `p` | `X_Z ≅ 𝔸¹`; `H⁰(𝔸¹, Λ) = Λ → Λ² → C₁ → H¹(𝔸¹, Λ) = 0`, so `C₁ ≅ Λ` with operator 1; `C₂ = Λ(−1)` with operator `p`; `H¹_c → C₁` injective of equal order, so `d = 0`; trace `−1 + p^r` | agrees with the Check of 2.7 |
| 2.25, `p = 2`, `Z = {T = 1, T² + T + 1 = 0}` | `r = 1, 2` | ranks: `C₂` 3, `C₁` = 1 + 3 − 1 = 3; `tr(φ | C₂) = 2 + 0 = 2`, `tr(φ² | C₂) = 4·3 = 12`; `tr(φ^r | C₁) = 1 + tr(C₂) − 2^r = 1, 9`; alternating trace 1 and 3 = `#𝕋₂(𝔽₂)`, `#𝕋₂(𝔽₄)` | the trace does not depend on the cut |
| 2.25(c), freeness | `M = ℤ/ℓ² ⊕ ℤ/ℓ`, `k = 2`; free `M`; `k = 0` | `M[ℓ]` has order `ℓ²`, `ℓM` order `ℓ`: unequal, not free; for `(ℤ/ℓ^k)^r` both have order `ℓ^r`; `k = 0`: `A = 0` | the criterion `M[ℓ] = ℓ^(k−1)M` is exact; the two exactness steps of the route give it |
| 2.25, negative controls | `Z = ∅`; `ℓ = p` | `Z = ∅`: `C₂ = 0` but `H²_c(𝕋_k̄, Λ) = Λ(−1) ≠ 0`; `ℓ = p`: `C₁` maps onto `H¹(𝔸¹_k̄, ℤ/p)`, infinite | both hypotheses needed and present |
| 1.2, determinant fraction | `[[1,1],[0,1]]` over `ℤ`; `(1)` over `𝔽₂`; empty matrix | `P = (1 − X)²`, `X·P′/P = −2X/(1 − X)`, `gh_n = −2 = −tr(A^n)`; over `𝔽₂`: `P = 1 + X`, `gh_n = 1 = −1 = −tr`; empty: `P = 1`, traces 0 | correct in characteristic 2 as well |
| 1.4, descent | `α, β` roots of `X² − X − 1` in `ℚ₁₁` (`4² = 16 ≡ 5`); `𝔽_p ⊂ 𝔽_p(t)` | `gh_n(L) = −2α^n − β^n + α^n = −(α^n + β^n) = −1, −3, −4`; `M = (1 − X − X², 1)`, cross products both `(1 − αX)²(1 − βX)`. Char `p`: ghosts of `(1 − tX^p, 1)` all 0, coefficient `−t ∉ 𝔽_p` | both Checks true; characteristic zero needed in (b) only |
| 1.5, the two classes | `E : y² + xy = x³ + x² + 1` over `𝔽₂` | points: `(0,1)` and `∞`, so `#E = 2`, `a = 1`; `gh₁(L) = −1/2 + 1 = 1/2 = (p − 1)a/p`; `num(1) = 1 = #E/p`, `den(1) = 2`, lead `(0, 1/2)` | (a) and (b) agree on the example |
| 3.9, towers | `ℤ/ℓ^n`; constant `ℤ/ℓ`; `diag(1, 1)` and `diag(1, 1 + ℓ^r)` | limit `ℤ_ℓ` of rank 1; constant tower: kernel of `H_(n+1) → H₁` has order 1, `H_n` order `ℓ`; traces 2 and `2 + ℓ^r` agree mod `ℓ^r` | criterion separates the wrong tower |
| 3.10(b), length of a square | `ℓ = 3`, `n = 4`, `A = (9)`, `B = (3)`, `(u, v) = (3, 1)` and `(0, 0)`; `A = (27)` | `(3, 1)`: `ker A ∩ ker u = 27ℤ/81`, length 1, quotient 0: 1 − 0 = 2 − 1. `(0, 0)`: 2 − 1 = 2 − 1. `A = (27)` has no cost 2 | holds; cost hypothesis used |
| 3.11, two cells | `ℓ = 2`, `n = 4`, `d = 0`, `F = (1)`, `G = (5)`, `z = 3` | `1 − zF = −2`, `1 − zG = −14`, both of valuation 1 ≤ 2; kernels on `ℤ/16` of orders 2 and 2: 1 − 1 = 1 − 1 | holds |
| 3.22, headline | `ℓ = 3`, `d = (0, 3) : ℤ₃² → ℤ₃`, `F₁ = 1`, `F₂ = 1`, `m = 4`, `n = 16`, `z = 82` | `H¹_n = ℤ/3¹⁶ ⊕ ℤ/3`, `ker(−81)` of length 4 + 1 = 5; `H²_n = ℤ/3`, length 1; difference 4. `v₃(81²) − v₃(−81) = 8 − 4 = 4` | holds with torsion in both groups; `m₀` depends on `F_i` only |
| 4.13, fibre traces | `E/𝔽₂` above, `ℓ = 3` | `t = a/p = 1/2`: 2 mod 3, 5 mod 9; the arithmetic convention would give 1 | geometric convention fixed by the Check |
| 4.14, moment identity | same `E`, `r = 1, 2` | `α² + β² = 1 − 4 = −3`; trace sums `1/2` and `3·(−3)/4 = −9/4`; ghosts of the fraction: `1/2` and `−3 + 3/4 = −9/4` | agree |
| 4.15 and 4.23, rationality (headline) | constant `E` over `𝕋₂`; zero scheme | numerator `1 − X/2 + X²/2 = det(1 − Xσ | V_ℓE)`, denominator `1 − X + 2X² = det(1 − X·2σ)`; exponents `(−1)^(i+1)` put `H¹_c` on top; zero scheme: `L = 1` | 4.15(a) and 4.23(d) give the same fraction |
| 5.19, Kummer comparison | `Y = ℚ_ℓ/ℤ_ℓ`; `Y = ℤ/ℓ^(2n)` | fibre of `ℓ^n`: `H⁰ = ℤ/ℓ^n`, `H¹ = 0`; second: `H¹ = ℤ/ℓ^n ≠ 0` | surjectivity needed and present (tameness) |
| 5.20, the class and its instance | zero abelian scheme; quantifiers | both kernels of order 1, value `0 = padicValRat(1)`; statement reads "for all large `m` and every such `D`", as `∀ᶠ m, ∀ D` in TwistTheory.lean | uniform in `D` |
| 5.24, étale test (headline) | `E : y² = x³ − x` over `𝔽₃`, `U = 𝔾_m`, `ℓ = 2`, `m ≥ 2`; `U = ℙ¹` | `x³ − x = 0` on `𝔽₃`, so `#E = 4`, `a = 0`; `3 + z² = 4(1 + 2^(m−1) + 2^(2m−2))`, `1 + 3z² = 4(1 + 3·2^(m−1) + 3·2^(2m−2))`, both brackets odd: valuations 2 and 2, value 0; lead `(0, 1/3)`, `v₂(1/3) + 0·m = 0`. `ℙ¹`: `H⁰_c = E[ℓ^n] ≠ 0` | (b), (c) agree; affineness needed |
| EtaleDualityAndPerverseSheaves contract | `Spec k`, `𝔾_m` | `H⁰_c(Spec k, ℤ/ℓ)` of order `ℓ`; `𝔾_m`: order 1 | `d ≥ 1` now stated |

In the Summary, "order of vanishing at `z = 1` (`s = 1`)" is right for the variable `z = q^(1−s)`: the geometric Frobenius on `V_ℓ` has eigenvalues `π̄/q`, so `det(1 − zσ | V_ℓ)` is the usual factor at `z/q = q^(−s)`.

### Sources: the seeded sample

No locator is flagged as unverified. OAI26lib is a formal library: its locators are files and declarations, read in the extractions of the files at commit 25d68c0; there are no printed pages. Sections 3.22 and 5.24 and the general forms have no declaration of their own and were checked through their routes.

| Target | Opened | Outcome |
| --- | --- | --- |
| 1.2 | LFunctions/Det.lean: det, eval_det, ghost_det; LinearAlgebra/DeterminantDerivative.lean: derivative_charpolyRev, newton | finite index type, `gh_n = −tr(A^n)` for `n > 0`, evaluation: as stated |
| 1.4 | LFunctions/Descend.lean: descend_series, descend | fields `K → E`; (b) with `CharZero E` and ghosts in the range for `n > 0`: as stated |
| 1.5 | LFunctions/Special.lean: GmRational, GmSign; Assembly/BirchSwinnertonDyer.lean: GmSign.functionBSD (five class arguments, Resolution.Available among them), GmRational.functionBSD (tame, cells, Frobenius polynomials) | both classes and both statuses as stated |
| 2.7 | CompactSupportCohomology/CellTrace.lean: Fix, FiberModel, CompactModel, Cells, CellTheory; Bounds.lean; Bridge.lean (Bridges: shapiro, shapiro_naturality, bridge, bridge_post, bridge_sail); Coast.lean; Assembly: CellTheory.functionBSD, SkeletonTrace.functionBSD | every clause of (a)–(g) matches, (present), (vanish), (finite), (fixed) with `0 < r`, (trace) with its sign |
| 2.25 | CompactSupportCohomology/BuildSkeleton.lean (header and `build`: the first cell is `H¹` of the compact complex of the cut curve, the second `H²` of the fibre of restriction to it); Skeleton.lean; CellTheory.lean | 2.25 is the same construction on the étale cohomology of the tree: the compact complex of the cut curve with the two original ends is `RΓ(X_Z, j_Z!A)`, and the fibre of restriction is cohomology with supports in `Z` |
| 3.9 | IntegralCellularCohomology/Lattice.lean: IsLattice, of_ses, coord, coord_hom, ztr_eq; ShLattice.lean: ShLattice, lattice, localFree (for the library's abstract `Site`); Moment.lean: Coordinates, coordinates, trace | as stated |
| 3.10 | LeadingCoefficient/DetSquare.lean: redMat, InvCost, invCost_of_det, InvCost.of_le, len_red_ker, len_square | cost `n/2`, additive `u`, `v`, no lift: as stated; (c) is the README's general form |
| 3.11 | IntegralCellularCohomology/Square.lean: fixator, fixator_len, len_cells | as stated |
| 3.22 | route: 1.2, 1.3(c), 3.10(a), 3.11; compare IntegralCellularCohomology/Twist.lean: estimate (`m ≥ 2K`), cost, ratio_value | the estimate `C·m ≤ ⌊m²/2⌋` for `m ≥ 2C` is the library's |
| 4.13 | IntegralCellularCohomology/Fiber.lean: Ready.trace_fiber | `A` good and ready, `K` finite of order `p^r`, `ℓ ≠ 0` in `K`, the hypothesis FFPoly.Available: as stated |
| 4.14 | IntegralCellularCohomology/Moment.lean: ratio, moment | `ℓ ≠ p`, `A` good, `r > 0`, trace sum over the Galois field: as stated |
| 4.15 | IntegralCellularCohomology/Rational.lean: rational (a prime `ℓ > p`), instance GmRational | three class arguments: as stated |
| 5.19 | IntegralCellularCohomology/Compact.lean: Ready.compare | every `n`, every `i`, `ℓ` bijective on `D.geo v`, Frobenius compatibility: as stated |
| 5.20 | LeadingCoefficient/TwistTheory.lean: TwistTheory (tame, length); Twist.lean: instTwistTheory; Assembly: TwistTheory.functionBSD | as stated |
| 5.24 | its route, against EtaleCohomologyFoundations §§F.3, F.3.0, F.2.5, F.4.4, F.4.5, F.10.2b, F.10.3 and EtaleDualityAndPerverseSheaves §0.6 as they are on main | the sections exist under those ids; the torsion-freeness step (`H¹(T)[ℓ] = 0`) is what makes the two-term model free |

Provenance paragraph, OAI26TCD: Theorem 1.2 stands on the printed page 2, Definition 13.5 on page 64 and Lemma 13.12 on page 70 (running heads read in the text); the statements quoted of them are there.

### Library declarations opened at the pins

Mathlib 9a422c5 and Tau Ceti f98bd9c, the pins of the content repository's manifest. New in this round: Mathlib `CategoryTheory.GrothendieckTopology.Point` (CategoryTheory/Sites/Point/Basic.lean, a structure), `Point.sheafFiber` (same file; it preserves finite limits there and finite colimits in Sites/Point/Skyscraper.lean), `CategoryTheory.ObjectProperty.IsConservativeFamilyOfPoints` (Sites/Point/Conservative.lean; the fibre functors on sheaves of types jointly reflect isomorphisms; no nonemptiness is included), `AlgebraicGeometry.Scheme.pointSmallEtale` and `isConservativeFamilyOfPoints_pointSmallEtale'` (AlgebraicGeometry/Sites/EtalePoint.lean; the family indexed by the points of the scheme with separable closures of the residue fields); Tau Ceti `CategoryTheory.Sheaf.IsLocallyConstantIn` and `IsLocallyConstantIn.exists_sheafFiber_iso` (CategoryTheory/Sites/LocallyConstant/Basic.lean). Reopened: `Matrix.charpolyRev`, `Matrix.eval_charpolyRev`, `Matrix.charpoly_inv` (Mathlib LinearAlgebra/Matrix/Charpoly/Coeff.lean); Tau Ceti `Matrix.mul_coeff_charpolyRev_eq_neg_sum` (Charpoly/Newton.lean), `Matrix.mk_trace_pow_succ_mul_charpolyRev` (Charpoly/Zeta.lean), `PowerSeries.xLogDeriv`, `signedLogDerivCoeff_mul/_one/_inv/_prod`, `PowerSeries.eq_of_X_mul_derivative_eq_mul` (RingTheory/PowerSeries/Derivative.lean, the last with `[HasUniqueDiv R]`), `Matrix.length_quotient_span_range_eq_addVal_det` (RingTheory/DiscreteValuationRing/Length.lean), `TauCeti.TateModule` with `proj_surjective`, `nonempty_linearEquiv_of_natCard`, `proj_eq_zero_iff` (Algebra/Module/Torsion/TateModule.lean), `RingHom.fromSpecEquivOfRangeEq`, `AlgEquiv.fromSpecFixedFieldEquiv` (AlgebraicGeometry/RationalPoint/FixedField.lean), `TauCeti.natCard_fixedField_zpowers_frobeniusAlgEquivOfAlgebraic_pow` (FieldTheory/Finite/SepClosedSubfield.lean, with `r ≠ 0`), `TauCeti.AlgebraicGeometry.AbelianScheme` (AlgebraicGeometry/AbelianScheme/Basic.lean). Every name the README cites exists where it says; none of this roadmap's own statements is already a declaration of either library (the three it reads on fractions are listed in its Scope as already in the library).

### Suppliers resolved

On the content repository's main: EtaleCohomologyFoundations §§0.7, F.2.5, F.3.0, F.3, F.4.1, F.4.2, F.4.4, F.4.5, F.6, F.10.1, F.10.2, F.10.2b, F.10.3; EtaleDualityAndPerverseSheaves §0.6; DefectOfValuedFields §4.1; InverseGaloisAndArithmeticFundamentalGroups §§IG.0.3, IG.0.T2, IG.0.T3; DeligneWeightsAndPurity §§0.8, 0.10, 1.10; AbelianSchemesAndArithmeticModuli §§A0.1, A3.2, A4.1, A6.11; WeightsInEtaleCohomology §2.1; FunctionFieldArithmetic §§5.1, 5.7; SchemeAndStackFoundations §§2.1, 2.11; PadicDifferentialEquationsAndRigidCohomology §RD.6.24; RepresentationTheory/SchurWeyl §7.8: each heading exists under the cited id, and the sections the repair newly cites (§F.6, §4.1, §0.6) state what is used. DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 is at the head of its open pull request ("The étale sheaf of a commutative group scheme …").

In the accepted designs on the board's main branch:

| Cited | Found | States what is used? |
| --- | --- | --- |
| AbelianDualityOnTori §1.2 (a) | yes | yes: lisse = underlying sheaf of sets finite locally constant |
| AbelianDualityOnTori §1.3 (a)–(d) | yes | yes: pulling, tame for `n` in three clauses, the tame class, its proof |
| AbelianDualityOnTori §1.13 | yes | over `𝔽_p` and for maps of pockets only (C01) |
| AbelianDualityOnTori §2.7 (b) | yes | yes: Kummer sequences of a tame group, pulling of torsion pockets, arithmetic and geometric |
| CrystalsAndSyntomicWindowsPartVI §1.1 (a)–(i) | yes | yes: the nine clauses carry the subjects the contract lists |
| CrystalsAndSyntomicWindows §1.1 (a) | yes | yes: `k`, `a`, `φ = a⁻¹`, the returning field, end maps |
| NeronModelsAndHeights §1.1 (a), (b) | yes | yes |
| NeronModelsAndHeightsPartII §1.1 (a)–(d), §1.6 | yes | yes: the fitted polynomial has roots `α` with `∏(1 − α^n) = #G(k′)/(#k′)^d`, so its trace is that of the geometric Frobenius (`a/q` for an elliptic curve), as the Conventions say; §1.6 proves the hypothesis for good groups |
| AbelianDualityAndLifting Conventions, §1.1 (a3), §2.3 (étale multiplication) | yes | yes |
| TransferToTheTorus §§1.1–1.3 | no design | read in its filed text only (its §1(a)–(c)): fractions, series, ghost components, leads with existence and uniqueness, trace sums and the L-fraction predicate, as 1.1(a), 1.3(a) and 1.5 recall them; its triage gives the filed clauses the ids 1.1–1.6 |

### Duplication and ownership

Searched by object, on main and at the open heads: "inversion cost", the L-fraction predicate and "incomplete L-function" occur in no other roadmap; "ghost component" occurs for Witt vectors only (another object); "twisted length" occurs once, in a roadmap on scattering diagrams, for another object; cohomology with supports in a closed set is EtaleCohomologyFoundations §0.7, which 2.25 cites. The cohomological Euler product is DeligneWeightsAndPurity §1.10 (C02). No fully qualified name is at stake at the design stage. Ownership against the open pull requests was checked through the search of their heads and through the scopes read below.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartV (open), EtaleCohomologyFoundations and ClassicalAdicEtaleCohomology (main); the sheaf of points of a group scheme → PartIII §1.2; the L-function with all Euler factors and the Birch–Swinnerton-Dyer predicate → DivisorClassesOnSurfacesOverFiniteFields Layer 4 (this roadmap owns the incomplete one); supports, compact supports, finiteness, Frobenius → EtaleCohomologyFoundations; nothing shared with the other three. The list of roadmaps closest in results and headings is empty. No open pull request changes this roadmap, drops an id it cites, or is a second copy of it.

### Order and sections

Dependency check, whole output:

```text
candidate: FunctionFieldLeadingTerms is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1077 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The section check reports 44 lines, all of one form, `UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:<line>: <Supplier> §<id>: no roadmap has that name`, for the seven suppliers that exist on the board only, and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. By citation:

| Citation | Lines |
| --- | --- |
| CrystalsAndSyntomicWindowsPartVI §1.1 | 7 |
| NeronModelsAndHeightsPartII §1.1; §1.6 | 4; 4 |
| TransferToTheTorus §1.1; §1.2; §1.3 | 2; 2; 4 |
| AbelianDualityOnTori §1.1; §1.2; §1.3; §1.13; §2.7 | 2; 3; 4; 2; 3 |
| NeronModelsAndHeights §1.1 | 2 |
| CrystalsAndSyntomicWindows §1.1 | 2 |
| AbelianDualityAndLifting §1.1; §2.3 | 2; 1 |

Its last two lines:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 44 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every `*Needs:*` line names its suppliers with the roadmap's full name and a sign; no list has a bare id after a singular opener, no shorthand stands for another roadmap, no route is left open between two sections. `design/plan.json` declares no gap and no target names one; the README has no "must provide" line. 2.7 needs 2.25 and 2.25 needs 2.6 only: no cycle (N01 is about wording).

### Completeness, headline theorems, downstream use

Elaboration: not available (this lane does not elaborate; say so in the report). A design has no `Suggested.lean`, so there is no one-tactic probe and no `#check` comparison. Every section has its hypotheses in the statement, a `*Needs:*` line and a status; the layers are those of the filed text and the order 1 → (2, 3) → 4 → 5 is forced by 3.9 → 2.6, 4.14 → 2.7, 3.9, 4.15 → 1.4, 4.14 and 5.20 → 4.14, 5.19. The README has no machine path, no pull-request number, no date and no round label. The four headline theorems of the Summary are 4.23, 3.22, 5.24 and the pair 4.15(a), 5.20(b), each stated in a layer with the same hypotheses; the Conventions say which the Lean file can carry (3.22 among them) and why Layers 2, 4 and 5 cannot be stated at the pins. The Summary opens with the end goal and the chain to it, as the filed "Why it matters" gives them.

Downstream use: the class of the twisted length test (5.20(a); the filed headline, used by Parts III and IV), 6 clauses: abelian scheme over `𝕋_p` → AbelianDualityAndLifting Conventions and §1.1 (a3); condition `D` and `D_v^g` → CrystalsAndSyntomicWindowsPartVI §1.1 (g); `D`'s frame → the same §1.1 (h); tame at `ℓ`, the test and its value → 5.16; L-fraction → TransferToTheTorus §1.3 (filed text only); `padicValRat` and evaluation → Mathlib `padicValRat` and TransferToTheTorus §1.2.

Downstream use: rationality on every base (4.23; Summary), 6 clauses: separated of finite type over a finite field → Mathlib; abelian scheme → `TauCeti.AlgebraicGeometry.AbelianScheme`; `V_ℓA_x̄` and `σ_x` → AbelianSchemesAndArithmeticModuli §A4.1, EtaleCohomologyFoundations §F.10.1; the Euler product as a power series → 4.23 itself; `H^i_c(X_k̄, V_ℓA)` with `F` → EtaleCohomologyFoundations §§F.4.5, F.10.2b; fraction over `ℚ` up to cross-equality → 1.1, 1.4.

Downstream use: the étale test on an open curve (5.24; Summary), 5 clauses: smooth affine curve and abelian scheme → Mathlib, Tau Ceti; `H^i_c(U_k̄, A[ℓ^n])` with `F` → EtaleCohomologyFoundations §§F.2.5, F.10.2; lengths of twisted kernels → Conventions; `L(U, A)` → 4.23(c); lead → 1.3.

### Filed text

Compared: the Scope paragraph, the statuses, "Owned elsewhere", the Notation and §§1–21 of the filed text (board issue 45410), with the repair's rows. §7: the route of (e) now goes through 2.25 where the filed route cited EtaleCohomologyFoundations §F.10.4 for cells functorial in every sheaf; that is the correction of round 1's fourth finding (the row `corrected: F04` of the repair's report), checked against that finding and against the section on main, and no departure. §6(b) and §9(b): the filed "site of the library" is carried as a site with a conservative set of points, which is what the library's `Site` (sheaves determined by their stalks: ShLattice.lean derives `ℓ^n·id = 0` from the stalks) is on Mathlib's carriers; stated precisely, not narrowed. Notation: `len_ℓ` on groups as filed; the filed law `len(ker f) = len(coker f)` "of a finite group" is stated for finite abelian groups, where a cokernel exists. Citations follow the filed texts to the names they have now: the comparison "DAS I §1" is AbelianDualityOnTori §1.13, "Addition 6" is the étale-multiplication clause of AbelianDualityAndLifting §2.3, the group conventions stand in AbelianDualityAndLifting's Conventions and the sheaf of points in DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2. Statuses are as filed: T1 where filed T1, the classes as classes, "proved in the collection's Lean development" where the assembly file has the closed term (verified for GmRational, GmSign, CellTheory, TwistTheory). §21 is the Provenance section, with printed pages in place of the filed line numbers. The general forms (1.1(d), 3.10(c), 3.22, 4.12(e), 4.13(b), 4.14(b), 4.23, 5.20(c), 5.24, 2.25) stand beside the filed statements, which remain targets.

Filed text: 21 sections compared; departures: none

### Source independence and scope

Compared with the sources: the fifteen sampled sections with the files listed above, the three passages of the Provenance paragraph with OAI26TCD, and five further passages of prose (the definitions of 2.6(b) with Obs.lean, the bridge clauses with Bridge.lean's header, the locator sentence of 2.25 with BuildSkeleton.lean's header, the classes of 1.5 with the docstrings of Special.lean, the Status paragraph of 2.7 with CellTheory.lean's header). The library is Lean code with comments of a line or two; nothing of it is reproduced, and no sentence of a comment recurs in the README. The library's folders are LFunctions, CompactSupportCohomology, IntegralCellularCohomology, LeadingCoefficient, SelmerComplexes: Layers 3, 4 and 5 each draw on two or three of them and IntegralCellularCohomology is spread over Layers 2 to 5, so the layers are not the folders; the manuscript treats the subject in its §13 alone.

Source independence: 23 passages compared with 2 sources, none shared; largest share OAI26lib, 21 of 23 locators; contents compared with OAI26lib (its folder structure; a formal library has no table of contents): independent

Research link: Supplies the incomplete L-function and the twisted length test for the function-field Birch–Swinnerton-Dyer route of OpenAI (2026): OAI26TCD Theorem 1.2 and Lemma 13.12, and the assembly file of OAI26lib, both read at their locators; 4.23 applies the cohomological Euler product to `V_ℓA`. Rests on the README's Summary and Provenance and on these sources.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers OAI26lib's cells, frames and twisted-length statements and their unrefereed venue. The field is arithmetic algebraic geometry. The general scheme/curve additions use Deligne, Publications mathématiques de l'IHÉS 43 (1974), §§1.12–1.15, verified in the Numdam text. Native algebra, schemes and Tate modules supply the lower rungs.

## Not verifiable

- TransferToTheTorus §§1.1–1.3. That roadmap has no design on the board: its sections cannot be opened. I compared what 1.1(a), 1.3(a), 1.5 and the Conventions recall of it with its filed text, and they agree; the ids are those its triage assigns.
- The formal library was read, not built; the closed terms of its assembly file were read as text and their axioms not audited.
- Deligne's article named in the `Scope:` line was verified by the reviewer of round 1; the line is carried as it stands and I did not reopen the text.
- Automatic checks set aside as false positives: the 44 `UNRESOLVED` lines of the section check. It reads the content repository's main and the open roadmap pull requests, where the seven family suppliers are not yet; six were resolved by hand in their accepted designs on the board, the seventh as said above.

## Source issues

- none

## For the human reviewers

- **Not tested.** TransferToTheTorus has a triage and a filed text on the board, no design; this roadmap cites its §§1.1–1.3 in eight `*Needs:*` items. Its place in the merge order before this roadmap is the intake's to settle.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bfb00cee6a80d89fc094553e6c1c09d9b6b5b448", "job": "REV-DESIGN-FunctionFieldLeadingTerms~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
