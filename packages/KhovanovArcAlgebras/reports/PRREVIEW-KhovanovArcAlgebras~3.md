# Review of KhovanovArcAlgebras (pull request #3776 at db49ab9)

**Verdict:** needs changes

**Summary.** Changes are needed, because several stated targets are false as written: the involution of §1.3 preserves the Bruhat order rather than reversing it, the Gram-matrix formula of §3.3 gives an all-ones matrix where the true one is the matrix unit at `(λ, λ)`, the filtration shift of §3.4 is undefined, and §3.1 gives two definitions of `H_Λ` that disagree when `m ≠ p`. Three further statements lack a hypothesis or claim too much: indecomposability of `F(t)` (§5.1) fails over rings with nontrivial idempotents, "every component is a cycle" (§1.1) fails for the simple graph the README defines, and the graded-base clause of §2.4 fails for bases with elements of positive degree. There are also five small corrections and five format notes, none blocking. Nothing is left for a human to decide.

## R01 (P1) — Reversing a weight and exchanging its symbols preserves the Bruhat order; it does not reverse it

§1.3 (lines 166–168) asks to prove that "reversing and exchanging the symbols (Brundan–Stroppel's `λ ↦ λ*` composed with rotation) is an order-reversing involution of `Λ(m,p)` onto `Λ(p,m)`". An implementer would be asked to prove something false. Each of the two operations reverses the order (reversing sends a move of `∨` to the right into a move to the left; exchanging turns `∨∧ → ∧∨` into `∧∨ → ∨∧`), so their composite preserves it. On `Λ(1,1)` the composite fixes both `∨∧` and `∧∨`, while `∨∧ < ∧∨`. On `Λ(2,1) → Λ(1,2)` it sends the chain `∨∨∧ < ∨∧∨ < ∧∨∨` to the chain `∨∧∧ < ∧∨∧ < ∧∧∨`. I checked every pair in `Λ(1,1)`, `Λ(2,1)`, `Λ(2,2)` and `Λ(3,2)`: the composite preserves the order in every case. The parenthetical gloss does not help either. In Brundan–Stroppel I, §2, `λ*` only exchanges the symbols, and `λ↶` is rotation through 180°.

The smallest repair is either of two statements. Exchanging the symbols alone (Brundan–Stroppel's `λ ↦ λ*`) is an order-reversing bijection `Λ(m,p) → Λ(p,m)`. Reversing and exchanging is an order-preserving bijection `Λ(m,p) → Λ(p,m)`.

## R02 (P1) — The Gram matrix of the cell `λ` of `K_Λ` is the matrix unit at `(λ, λ)`, not the matrix with entries `s_{αλλ̄}(λ)`

§3.3 (lines 490–493) states that the Gram matrix of the cell `λ` "has entry `s_{αλλ̄}(λ)` at `(α, β)` read as in §3.2". By §3.2's own rule (`s = 1` when `b = λ̄`, Brundan–Stroppel I, Theorem 4.4(iii)), every such entry is `1`, so the formula describes the all-ones matrix. The next clause, nonzero only at `(λ, λ)`, contradicts it. In Tau Ceti's convention (`TauCeti.CellularBasis.gramMatrix`, `Algebra/Cellular/Basic.lean`), `φ_λ(t,u)` is read off from `C^λ_{s,t} C^λ_{u,v}`. That product vanishes unless `t = u` (§3.2: `b = c*`). Its coefficient of `C^λ_{s,v}` has degree `−cw(t̲λ) − cw(λt̄)`, which is zero only for `t = λ`, because §3.1 says the degree-zero part is spanned by the `e_λ`. So `φ_λ = E_{λλ}` over every `R`. Example: in `K_{Λ(1,1)}`, the cell `λ = ∧∨` has `M(λ) = {∨∧, ∧∨}`. The product `(∧∨ ∧∨ ∨∧)(∨∧ ∧∨ ∧∨)` is `0`, because `e_{∧∨} K e_{∧∨}` has no degree `−2` part, and `e_{∧∨}² = e_{∧∨}`. So the Gram matrix is `diag(0, 1)`, where the README's formula gives `[[1,1],[1,1]]`.

Repair: state that the Gram matrix of the cell `λ` is the matrix unit at `(λ, λ)`, over every commutative ring.

## R03 (P2) — In the standard filtration of `P(λ)`, the shift is `{−cw(λ̲μ)}`; the README's `{−cw(μ̲λ)}` is undefined for `μ ≠ λ`

§3.4 (lines 514–515) gives the sections of `P(λ)` as "`V(μ){−cw(μ̲λ)}` over the `μ ⊃ λ`". Here `cw(μ̲λ)` would be the clockwise count of the cup diagram of `μ` oriented by `λ`, which requires `μ ⊂ λ`. Together with `μ ⊃ λ`, antisymmetry of `⊂` forces `μ = λ`, so for every other section the stated shift is undefined. Brundan–Stroppel I, Theorem 5.1, has the shift `⟨deg(μ λ̄)⟩`, the degree of the cap diagram `λ̄` oriented by `μ`. Under the README's dictionary this is `{−cw(λ̲μ)}`. Check on `Λ(1,1)` with `λ = ∨∧` and `μ = ∧∨`. The vectors `(∨∧ ∧∨ ∨∧)` and `(∧∨ ∧∨ ∨∧)` of `P(∨∧)`, of degrees `−2` and `−1`, are `V(∧∨)` shifted by `−1 = −cw(λ̲μ)`. By contrast, `μ̲λ` is two rays labelled `∨∧`, which is not oriented. The Check of §3.5 already uses the correct shift.

Repair: write `V(μ){−cw(λ̲μ)}`.

## R04 (P2) — §3.1 defines `H_Λ` twice, and for `m ≠ p` the two definitions give different algebras

Lines 427–428 define `H_Λ` as "the span of the closed ones, those whose cup and cap diagrams have no rays", citing Brundan–Stroppel I, §6. Lines 446–447 instead set `H_Λ = e K_Λ e` with `e` the sum of the `e_λ` of maximal defect. For `Λ = Λ(m,p)` every cup diagram has `|m − p|` rays, so for `m ≠ p` the first definition gives `H_Λ = 0` while the second gives the generalised Khovanov algebra. For `Λ(1,0)`, the first gives `0` and the second gives `R`. Brundan–Stroppel I, (6.7)–(6.8), uses maximal defect, and so do §3.3 (`M(λ) = {α ∈ Λ° | α ⊂ λ}`) and §4.2 of the README. In addition, `Λ°` is defined in §1.3 (line 170) only for `Λ(n,n)`, by the prefix condition.

Repair: define `H_Λ` in the first paragraph as the span of the `(αλβ)` with `α, β` of maximal defect (`Λ° = {λ | def(λ) = def(Λ)}`), noting that for `Λ(n,n)` these are the closed weights of §1.3. The overview's "truncation of `K_Λ` at the closed weights" (line 22) needs the same wording.

## R05 (P2) — `F(t)` is indecomposable only when `R` has no nontrivial idempotents

§5.1 (line 641) states, over an arbitrary commutative `R` (the Conventions fix no field for Layer 5), that for `t` without closed circles and with `m + n > 0`, `F(t)` is indecomposable. A consumer working over a product ring would rely on a false statement. Take `R = ℤ × ℤ` and `t = id₂`, so `m = n = 1`. Then `F(t) ≅ H¹_R = R[ε] = ℤ[ε] × ℤ[ε]`, and the central idempotent `(1,0)` of `R` splits it into two nonzero sub-bimodules. Khovanov's Proposition 8 is over `ℤ`, and his proof of Proposition 22 applies it after tensoring with a field.

Repair: add the hypothesis that `R` has no idempotents other than `0` and `1` (for example `ℤ` or a field).

## R06 (P2) — Components of `circleGraph a b` through a common arc are single edges, not cycles

§1.1 (lines 103–104) asks to prove that "every component is a cycle alternating between arcs of `a` and arcs of `b`", for the simple graph `SimpleGraph.fromRel (a i = j ∨ b i = j)`. When `a` and `b` share an arc `{i, a i}`, that component is the single edge `{i, a i}`, which is not a cycle in a simple graph. For `a = b` this happens to every component, and that is exactly the case `c(a,a) = n` of the next bullet. The Conventions row describes a multigraph with two edges per point, and in that multigraph the statement holds. In the graph the README formalises, it does not.

Repair: "every component is either a common arc of `a` and `b` (two points) or a cycle of length at least four alternating between arcs of `a` and arcs of `b`; in both cases it has an even number of points". For the second case, Mathlib's `SimpleGraph.Subgraph.IsPerfectMatching.symmDiff_isCycles` applies to the symmetric difference.

## R07 (P2) — "The same statements hold over a graded base" fails for graded bases with elements of positive degree

§2.4 (lines 335–337) extends every statement of the section, including "nonpositively graded, with degree-zero part spanned by the `1_a`, free of rank `catalan n`", to the graded rank-two extensions over a graded base. EquivariantKhovanovHomology's Conventions 5 admit any graded ring with `h` in degree `−2` and `t` in degree `−4`. That roadmap itself inverts `α − β`, which has degree `−2`, so its inverse lies in degree `+2`. Take `R = ℤ[h, h⁻¹]` with `deg h = −2` and `t = 0`. Then `h⁻¹·1_a` has degree `+2`, and `h⁻¹X_i ∈ 1_a Hⁿ 1_a` has degree `0`. So the algebra is not nonpositively graded, and its degree-zero part is not spanned by the `1_a`. If `R` has elements of odd degree, the parity clause fails too.

Repair: state the extension for graded bases concentrated in even nonpositive degrees, with the degree-zero part free of rank `catalan n` over `R₀`. Over a general graded base, keep only the clause that multiplication preserves degree.

## C01 — Three declarations of `Suggested.lean` ask an implementer for nothing

`circleCount_comm` (line 51) closes with the single tactic `simp only [circleCount, circleGraph, or_comm]`; I elaborated this on a copy of the file. `card_planarMatching` (line 99) restates `TauCeti.PlanarMatching.card_planarMatching` and is proved by it. `arcAlgebraRank_values` (line 92) computes the small values of the §2.3 Check; I confirmed them by computation: 1, 2, 12, 104, 1092 (and 12908 for `n = 5`). `arcAlgebraRank` (line 88) exists only for that Check. The README already holds the first and third as Checks and cites the Tau Ceti theorem. These would be better deleted from the Lean file, or marked as sanity checks if the author wants to keep them.

## C02 — `TauCeti.GradedBimoduleCat` holds bimodules over a single graded algebra, so it cannot carry `(H^m, Hⁿ)`- or `(K_Λ, K_Γ)`-bimodules

§4.1 (line 573) and the *Needs:* line of §5.1 (line 643) place these bimodules in `TauCeti.GradedBimoduleCat`. At the pin, that abbrev is `GradedModuleCat (Ξ.tensorProduct Ξ.opposite).piece` for one algebra `A` with grading `Ξ` (`Algebra/Category/GradedModuleCat/BimoduleTensor/Basic.lean`). The heterogeneous carrier is `GradedModuleCat (Γ.tensorProduct Δ.opposite).piece`, which `TauCeti.GradedModuleCat.bimoduleTensor` already accepts. Name that carrier for `m ≠ n` and `Λ ≠ Γ`.

## C03 — EquivariantKhovanovHomology §3.1 states closed evaluation for Frobenius algebras satisfying its §1.7 conditions, not for an arbitrary one

Lines 270 and 943–944 and the supplier table (line 1017) say that §3.1 of that roadmap does closed evaluation "by an arbitrary Frobenius algebra". At its head, §3.1 assumes `ε(1) = 0`, `ε(θ) = 2` and the `4Tu` identity of its §1.7. Only the genus formula and the spanning-tree normal form are stated there as independent of the algebra. Saying so would match the citation to what that section states.

## C04 — The module docstring does not say that the bigraded dual-number computation is not statable

The docstring (lines 28–32) presents the two field-rank theorems as the §6.3 statement. The headline of §6.3, however, is the bigraded computation over an arbitrary commutative ring, and Tau Ceti's `normalizedHochschildChains` carries no internal grading at the pin. The docstring would be accurate if it named the bigraded form as not statable for that reason. Optionally, the ungraded integral form (`k ⊕ k/2k` in odd degrees, `k[2] ⊕ k` in even degrees `≥ 2`) is statable at the pin, given the scalar-tower instances for a commutative ring.

## C05 — Khovanov's Proposition 9 is a 2-functor on the Euler–Temperley–Lieb 2-category

§5.3 (lines 668–669) calls it "the 2-functor of Khovanov's Proposition 9 on the Temperley–Lieb 2-category". The proposition is stated for `ETL`, the extension of the Temperley–Lieb 2-category that records the grading shifts. Write "Euler–Temperley–Lieb".

## N01 — `Suggested.lean` opens with `module` and seven `public import Mathlib.<submodule>` lines

The rule is the single line `import Mathlib`, followed by the `TauCeti.*` modules used. With `import Mathlib`, `import TauCeti.Combinatorics.PlanarMatching.DyckWord` and `import TauCeti.RingTheory.CyclicCohomology.Normalized.Chains`, and without `module`, `@[expose] public section` or the closing `end`, the file elaborates unchanged.

## N02 — Lean docstrings

The module docstring is titled "suggested statements" rather than "target signatures", and `circleCount_comm` and `circleCount_eq_iff` have no docstrings.

## N03 — Pull-request numbers in the README

"(open PR 3774)", "(open PR 3393)", "(open PR 3771)" and "(open PR 3778)" appear about twenty times (for example lines 49, 227, 546, 815, 941–966). Cite these roadmaps by name and section only.

## N04 — `fiberwiseComul` is in code font but declared nowhere

`fiberwiseComul` (lines 225, 230, 259) is not in `Suggested.lean`, in Tau Ceti or in EquivariantKhovanovHomology, which describes the map only in prose. The Conventions row "Names" therefore misleads. Write it as a proposed name in prose, or declare it.

## N05 — Gerstenhaber–Schack has no locator

§6.2 (line 749) cites Gerstenhaber–Schack without a section or theorem number.

## Questions for the author

- §4.1's composition clause cites Brundan–Stroppel II, Theorem 3.5 and §4, for a decomposition into `2^r` shifted copies with multiplicity `(q + q⁻¹)^r`. Theorem 3.5(iii) gives `K^t ⊗ K^u ≅ K^{tu}` for the concatenated block sequence. Which statement performs the reduction to `K^{ut}_{ΩΓ}` with the factor `(q + q⁻¹)^r`? The corollary labels of BS II did not survive the text extraction I read, so I could not locate it.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §1.1 `c(a,b)`, Check | n=2, a={01,23}, b={03,12} | one cycle 0-1-2-3, so c(a,b)=1; c(a,a)=2 | ✓; "cycle" bullet fails for a=b (R06) |
| §1.2 triangle, parity | all triples, n≤5 (42 matchings) | no violation; flip-graph distance = n−c for n≤5; Check n=3 gives c=2 | ✓ |
| §1.3 Bruhat, closed weights | Λ(2,2) | 6 weights, ∧∨∨∧ ∥ ∨∧∧∨; 2 closed = catalan 2 | ✓ |
| §1.3 involution | Λ(1,1), Λ(2,1), Λ(2,2), Λ(3,2) | reverse+exchange preserves ≤ on every pair; identity on Λ(1,1) | ✗ R01 |
| §1.4 Lemmas 2.1–2.4 | Λ(1,1), (2,2), (3,2), (3,3) | ⊂⇒≤; closure of ⊂ = Bruhat; #{μ⊃λ}=2^def; degree 0 iff α=λ | ✓ |
| §2.1 `A_{h,t}` | basis 1, X | dual basis X−h, 1; Δ(1)=1⊗X+X⊗1−h; Δ(X)=X⊗X+t; det −1; handle 2X−h | ✓ |
| §2.2 genus | split then merge | χ=−s gives g=(2+s−p−q)/2=1; 1↦2X, X↦0 | ✓ |
| §2.3 rank, twist, change of variable | n=0..5; Y=X−a | ranks 1,2,12,104,1092,12908; v-exponents agree; (h−2a, t+ha−a²) | ✓ |
| §2.4 degrees | H², base ℤ[h^{±1}] | −2s+c(a,c)−n=c(a,b)+c(b,c)−2n; rank 2+2q⁻¹+4q⁻²+2q⁻³+2q⁻⁴; h⁻¹1_a in degree +2 | ✓; base clause ✗ R07 |
| §2.5 τ | n=2, a≠b | τ(1·X)=1, τ(1·1)=τ(X·X)=0; matches Khovanov Prop. 32, BS I Thm 6.3 | ✓ |
| §2.6 centre | n=1, n=2 | basis 1, X₁; ζ(X₀)=−X; 2 admissible sets; ζ(e₁)=0 by parity | ✓ |
| §3.1 rank, `H_Λ` | Λ(1,1); Λ(1,0) | rank 1+4=5; "no rays" gives 0, max defect (6.8) gives R | ✓; ✗ R04 |
| §3.2 Check | K_{Λ(1,1)} degree −1 vectors | xy=(∨∧ ∧∨ ∨∧), yx=0 | ✓ |
| §3.3 cell counts, Gram | n=2; λ=∧∨ | 1+4+1+1+4+1=12; Gram diag(0,1) vs README all-ones | ✗ R02 |
| §3.4 D, C, filtration | Λ(1,1) | D=[[1,q⁻¹],[0,1]], C=DDᵀ; section shift −1=−cw(λ̲μ) | ✓; shift formula ✗ R03 |
| §3.5 gl.dim | K_{Λ(1,1)} | resolutions of lengths 1 and 2; 2=2·2−2 | ✓ |
| §4.3 KL matrix | Λ(1,1) | P(−q)=[[1,−q],[0,1]]=(D^rev)⁻¹; C^rev(−q)⁻¹=PᵀP | ✓ |
| §5.1 F(a), indecomposability | a∈Bⁿ; R=ℤ×ℤ | F(a)=P_a{n}; F(id₂)=ℤ[ε]×ℤ[ε] splits | ✓; ✗ R05 |
| §5.2, §5.3 Checks | W(b)a; saddle in B² | 1_bH1_a{n}=V^{⊗c}; degree 1−2−0=−1 | ✓ |
| §6.3 dual numbers | over ℤ, char 2 | HH₁=ℤ⊕ℤ/2 (q=−2,−4), HH₂=ℤ (q=−6); δf₁=(1+(−1)^{n+1})f_X | ✓ |
| §6.4 degree −2 complex | n=2 (f=1); f=6, 28 for n=3, 4 | ranks 2,6,4; HH₀=R³, HH₁=R³, HH₂=0 (unimodular minors) | ✓ |
| §7.2 Checks, shifts | m=1, 2 | inverse pairing [[−σ⁻¹e₁,σ⁻¹],[σ⁻¹,0]]; Δ(1)=σ⁻¹(x₁+x₂−e₁); δ=m; BN δ=−n | ✓ |
| §7.3 specialization | e₁↦0, e₂↦−T | x²=T; degree-zero part R·id iff a=b | ✓ |
| Lean dual-number ranks | char≠2, char 2 | ranks 2,1,1,…; 2,2,2,… | ✓ |

- Downstream use: Khovanov's centre theorem (§2.6, the overview), 7 clauses: `Hⁿ` over ℤ → §2.3 with EquivariantKhovanovHomology §2.1 and Tau Ceti `PiTensorProduct.fiberwiseMul`, `TauCeti.Khovanov.coalgebra`; centre → Mathlib `Subalgebra.center`; polynomial ring → `MvPolynomial`; `e_k` → `MvPolynomial.esymm`; ideal → `Ideal.span`; ζ and `x_{a,i}` → §2.6 with the components of §1.1 and the labelling basis of §2.3; rank → `Module.Free`, `Module.finrank`. Not statable at the pins (no arc-algebra carrier); the docstring says so.
- Downstream use: AnnularKhovanovHomology §7.3, `HH(Hⁿ, 𝒦(T))`, 6 clauses: `Hⁿ` → §2.3; grading → §2.4 with `TauCeti.InternalGrading`; `𝒦(T)` → §5.4 with KhovanovHomology §3.6; bimodule carrier for an `(n,n)`-tangle → `TauCeti.GradedBimoduleCat` (heterogeneous case: C02); bigraded HH with graded coefficients → §6.1; HH of complexes → AnnularKhovanovHomology §5.4.
- Source locators checked against the text: Brundan–Stroppel I, 24 (Lemmas 2.1–2.4, §2 λ*, (3.1)–(3.5), Thm 3.1, Cors 3.2–3.3, Rems 3.4–3.5, (4.1), Lemma 4.1, Thm 4.4, Cors 4.5–4.6, (4.14), (5.9)–(5.17), Thms 5.1–5.3, Cor 5.4, Thm 6.1, (6.1)–(6.2), (6.7)–(6.12), Thms 6.2–6.3, Table 1); Khovanov 2002, 15 (§§2.4, 2.7, Lemmas 1–2, Props 2–5, 8, 9, 20, 22, 24, 32, 33, Thm 1); Khovanov 2004, 6 (Thms 1, 3, 4, Cor 1, Lemma 9, §3 arrows and distance); Brundan–Stroppel II, 6 (Thms 3.5, 4.2, 5.3, 5.6, 6.2, Cor 5.4); Ehrig–Stroppel–Tubbenhauer, 3 (Thms 3.1, 3.7, Prop 3.15).
- Library declarations opened at the pins: Tau Ceti `PlanarMatching` (Combinatorics/PlanarMatching/Basic.lean), `card_planarMatching`, `dyckWordEquiv` (DyckWord.lean), `CellularBasis`, `lowerSpan`, `gramMatrix` (Algebra/Cellular/Basic.lean), `normalizedHochschildChains`, `chainComplex` (RingTheory/CyclicCohomology/Normalized/Chains.lean), `globalDimension : WithBot ℕ∞` (RingTheory/GlobalDimension.lean), `GradedBimoduleCat`, `bimoduleTensor` (Algebra/Category/GradedModuleCat/BimoduleTensor/Basic.lean), `fiberwiseSplit_comp`, `instGradedAlgebraShiftOne`; Mathlib `Coalgebra.IsFrobenius`, `Coalgebra.IsCocomm`, `SimpleGraph.fromRel`, `MvPolynomial.esymm`, `IsSemisimpleRing`. No circle count, arc algebra or dual-number Hochschild homology exists in either library.
- Cross-roadmap citations resolved: KhovanovHomology §§1.8, 2.2, 2.5–2.8, 3.6–3.7, 4.1, 4.4; Foams §§0.8, 0.10, 1.1–1.4, 2.9–2.12, 4.1–4.2, 7.2; TemperleyLieb Layers 1 and 3, §§2.1, 5.1; HochschildHomologyAndHKR §§1.1–1.2, 2.1–2.2, Layer 5; GrothendieckEulerForms §§2.6, 3.7, 4.5; EquivariantKhovanovHomology Conventions 2–5, §§1.1–1.5, 1.7, 2.1, 3.1; StratifiedAlgebras Layer 2 (`IsQuasihereditary`, `globalDimension_le_of_isQuasihereditary`, BGG reciprocity); AnnularKhovanovHomology §5.4, Layer 7.
- Dependency check: `depcheck: 51 roadmaps, 231 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder; no machine paths.
- Automatic checks: the pull-request-number scan (N03) and the import-form scans (N01) are real form failures; the targeted build passes.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the ten `sorry` warnings. `#check @` of all 14 declarations matches the README statements, and no binder is lost. The file elaborates with plain `import Mathlib`. The two scalar-tower instances are needed: without them `IsScalarTower K (DualNumber K) (DualNumber K)` is not synthesized.
- Overlap check: read Gl2LinkHomologyFunctoriality, AnnularKhovanovHomology, EquivariantKhovanovHomology, SkeinLasagnaModules, TemperleyLieb (main and its open revision), Foams and KhovanovHomology. Shared objects and their owners: rank-two extensions and circle tensors over any Frobenius algebra (EquivariantKhovanovHomology, cited); the Frobenius normal form on formal surfaces (KhovanovHomology §3.7, cited; this roadmap proves the saddle-sequence form on circle tensors); planar matchings and the Catalan count (TemperleyLieb and Tau Ceti, cited). Arc algebras and tangle bimodules are owned here; Gl2LinkHomologyFunctoriality cedes them explicitly and AnnularKhovanovHomology consumes them. Nothing is owned twice.

Source independence: 12 passages compared with 4 sources (Brundan–Stroppel I, Khovanov 2002, Khovanov 2004, Ehrig–Stroppel–Tubbenhauer). Nothing is shared beyond forced formulas and the standard phrase "∨∧ in that order from left to right" (six words). Largest share: Brundan–Stroppel I, about 24 of 49 source citations. Contents compared with Brundan–Stroppel I §§2–6: independent. Layer 3 merges §§3–6 and moves the generalised surgery of §6 ahead of cellularity; Layers 1, 2 and 5–7 rest on other sources; the order weights → algebras → cells → modules → Koszulity is forced by the *Needs:* lines.

Research link: Layers 2–4 are Khovanov's arc algebras and their centre (Khovanov 2002, 2004) and the Brundan–Stroppel quasi-hereditary covers with their Koszulity (Brundan–Stroppel 2010, 2011). Layer 5 is Khovanov's tangle invariant, and Layer 6 the Hochschild input to the `S² × S¹` link homology of Rozansky (2010) and Willis (2021) that AnnularKhovanovHomology consumes. This rests on the README's sources and the texts read.

## Not verifiable

- J.-L. Loday, *Cyclic homology*, §1.2 (§6.2): a Springer book with no legal open copy; not read.
- Gerstenhaber–Schack 1986 (§6.2): cited without a locator; not fetched.
- Ágoston–Dlab–Lukács 2003, Theorem 1 (§4.3): Springer; not fetched.
- Brundan–Stroppel II, Corollaries 4.3, 4.4, 4.8, 4.9, 5.5, 5.7, 5.9, 6.3 and 6.4: the corollary labels are missing from the text extraction; the theorems around them were read.

## Source issues

- **Misprint** in bs1 at §2, "Circle diagrams", printed page 9: the source says a small circle consists of one cap and one cap; it should be one cup and one cap; affects nothing.
- **Gap** in khovanov-springer at Lemma 9, printed page 14: the source gives only a one-line induction sketch for the linear independence of the admissible monomials; it should give the induction step; affects the proof.
- **Gap** in khovanov-tangles at Proposition 8, printed page 689: the source leaves the indecomposability of `F(a)` to the reader; it should prove that degree-zero bimodule endomorphisms are scalars; affects the proof.

## For the human reviewers

- none
