# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `7d85c93`. Checked: the three new sections (2.10 integral spinor norms over a local ring, 2.11 short independent vectors of hermitian lattices over CM orders, 6.12 signatures on Witt groups of S-integers) with their routes and every Check recomputed, the new reference entry, the two source locators read at their place (CDH III Corollary 2.3.16; Pila–Tsimerman Lemma 3.7), every supplier section and library declaration the new text cites, and the pull request's description. The three statements and all ten Checks are correct as written and no finding remains; the folder is unchanged since the previous review, which had no findings either. Four small corrections and one format note stand, none blocking, and nothing is left for a human to decide.

## C01 — Route step (i) of 6.12 proves the integral Witt injection, which two roadmaps that consume this one also state

Step (i) of the route of 6.12 (line 2950) proves that `W^s(O_(F,S)) → W^s(F)` is injective by intersecting a field Lagrangian with `P`. GeometryOfNumbersAndQuadraticArithmeticPartII §0.2 ("Integral Witt injection") states the same theorem as its own target for every Dedekind domain, with the same argument, and ArithmeticKTheory §3.5 runs the argument again inside its quadratic-to-symmetric injectivity and says in its contracts that "§3.5 owns the Dedekind Witt injection". Both consume this roadmap, so 6.12 cannot cite either, and the library would build the step three times.

The smallest repair would make step (i) a numbered item of 6.12, at the generality the argument proves (a Dedekind domain; the route uses only that torsion-free finitely generated modules are projective and that a vanishing class over the field has a Lagrangian), so that the two consumers can cite it. Keeping it as a route step and accepting the duplicate is the alternative; the choice is the author's.

## C02 — Inputs of the new sections are missing from their `*Needs:*` lines, the two Dependencies paragraphs and the supplier contracts

An implementer reading the bookkeeping would not see everything the new sections use.

- The `*Needs:*` line of 2.10 (line 641) omits 2.4, whose spinor norm (2.4.2–2.4.5) the statement uses. That of 2.11 (line 653) omits 2.7.1, whose sesquilinear convention the statement adopts. That of 6.12 (line 2952) omits weak approximation at the real places (Mathlib `NumberField.InfinitePlace.denseRange_algebraMap_pi`), used in step (iii); the fact that the Witt group of a finite field is killed by 4, used in step (iii) and named by no layer or supplier; and 6.11.1 with 6.4.5, used by the first Check.
- The Dependencies of Layer 2 (line 666) name neither ReductiveGroups §§9B.6–9B.7, nor SchemeAndStackFoundations §2.11, nor Layer 1 and SuccessiveMinima 0.1 (used by 2.11). The Dependencies of Layer 6 (line 2966) name neither GlobalQuadraticForms §8.3 nor QuadraticFormInvariants Layer 6.
- Under *Exact supplier contracts*, SchemeAndStackFoundations, a new supplier, has no subsection; the ReductiveGroups subsection speaks of Layer 9 only, and the GlobalQuadraticForms subsection of Layers 5 and 6 only.

Adding these items is the whole repair.

## C03 — The description says each supplier gains a line naming its new consumer; this README gains none

The description says "The only other added lines are reference-list entries for sources the new units cite and one line per supplier naming the new consumer". Here the only added line outside the three sections is the Pila–Tsimerman reference entry; *Downstream consumers* (line 2968) is unchanged, although 2.10, 2.11 and 6.12 are now cited by LevelOneAutomorphicFormsForClassicalGroups, ComplexMultiplicationAndExplicitReciprocityPartII and ArithmeticKTheory. Either add that line here, or let the description say "and, for some suppliers, one line naming the new consumer".

## C04 — The description does not order this change against #3027, the other open revision of this README, and the two conflict there

The description names #3027 only for AnalyticNumberTheoryPartI and says the conflicts are with pull requests that divide layers into sections. #3027 retitles §2.9, rewrites the Layer 2 Dependencies and adds a Layer 2a directly after them, where this change inserts 2.10–2.11; a test merge of the two heads reports a content conflict in this README. The ids the new sections cite all survive in #3027's text, so the rebase only moves text. Say in the description that the two conflict in this README and that whichever merges second is rebased on the other.

## N01 — The Pila–Tsimerman reference entry records the state of checking rather than an edition

In the References entry (line 3251), "edition identified but not collated" is process narrative. "Locators refer to the arXiv v1 pagination; published in Compositio Math. 149 (2013), 204–216" says the same timelessly.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 2.10.1 and Check 1 | `q = xy` over `ℤ₂`, `u = 3` | Gram `[[0,1],[1,0]]`, det −1; `τ_(1,u)(x,y) = (−y/u, −ux)`, `τ_(1,1)(x,y) = (−y,−x)`; product `diag(u, 1/u)`; θ = `1·u = 3`, not ≡ 1 mod 8 | holds; image is unit classes, not trivial |
| 2.10 Check 1, second clause | `τ_(1,1)τ_(1,2)` | `diag(2, 1/2)`, θ = 2; entry `1/2 ∉ ℤ₂` | true, not integral |
| 2.10 Check 2 | `x² + y²` over `ℤ₂` | Gram `diag(2,2)`, det 4; `τ_(1,0)(a,b) = (−a,b)`, `τ_(1,1)(x,y) = (−y,−x)`; product `(a,b) ↦ (−b,a)`; θ = `2·1`, valuation 1 | hypothesis load-bearing |
| 2.10 Check 3 and odd rank | `n = 1`, `q = ux²` | Gram `(2u)`, half-discriminant `u`; `g = ±1`, `det = 1` leaves `g = 1`; matches ReductiveGroups witness `disc'(x²) = 1` | true |
| 2.10 route, even `n` | `g` with `det g = 1` | `det = (−1)^(D_q)`; `D_q(g) ∈ ℤ/2` constant on connected `Spec A`; `−1 ≠ 1` forces `D_q = 0` | `SO(q)(A)` is the scheme points |
| 2.10 route, norm | `h = v₁⋯v_k`, `k` even | `τ(h)h = ∏q(v_i)`; `v x v⁻¹ = −τ_v(x)`, sign `(−1)^k = 1`; `∏2q(v_i) = 2^k∏q(v_i)`, `2^k` a square | Clifford norm is θ; normalisations agree |
| 2.11.1 vector bound | rank `m = 2nr` | `∏λ_i ≤ 2^m·covol/(2/√m)^m = m^(m/2)·covol`; squared `≤ m^m·det Gram`; each `λ^sq ≥ 1` | `q(v_i,v_i) ≤ m^m·D`; Cauchy–Schwarz gives same bound |
| 2.11.1 index bound | general; `n = r = 1` | `q(ωv,ωv) ≤ (2n)^(2n)·D·m^m·D`; Hadamard `covol M′ ≤ (…)^(m/2)`; `covol L ≥ 1`; `n=r=1`: `C = 16`, `a = 2` | `[L:M′] ≤ C·D^(2nr)` |
| 2.11 trace form on `R` | `R = ℤ[2i]` | `det(Tr(ω̄_iω_j)) = |det(σ_k(ω_j))|² = |−4i|² = 16 = |disc R|` | holds |
| 2.11 Check 1 | `ℤ[i]`, `h = k·x̄y` | `q = 2k·Re(x̄y)`: Gram `diag(2k,2k)`; `D = max(2,4,1,4k²) = 4k²`; `min h = k` | true |
| 2.11 Check 2 | `R = ℤ[2i]`, `L = ℤ[i]` | disc −16; det Gram 4; `D = 16`; `[L:Rv] = |v|²·[ℤ[i]:ℤ[2i]] = 2|v|²` | true |
| 2.11 Check 3 | `v = 2` | `[ℤ[i] : 2ℤ[i]] = 4` | true |
| 6.12.1 step (i) | `P` rank `n`, Lagrangian `Λ` | `rk(Λ∩P) = n/2`; orthogonal saturated of rank `n − n/2`; contains `Λ∩P`, so equal | metabolic |
| 6.12.1 step (ii) | residue fields `q ≡ 1, 3 (4)` | `W(𝔽_q)`: four classes, (parity, signed disc) = (0,1),(1,1),(1,ε),(0,ε) resp. (0,1),(1,1),(0,−1),(1,−1): all distinct | local class fixed by the two data; kernel finite |
| 6.12.1 step (iii) | `⟨1,a⟩` | signature 2 at `ρ_i`, 0 elsewhere; cokernel `GW₀` = cokernel `W`, embeds in `⊕W(k_p)`, exponent ≤ 4; image ⊇ `8ℤ^(r₁)` | rank `r₁` |
| 6.12 Check 1 | `F = ℚ`, `S = ∅` | `[H] = ⟨1⟩ + ⟨−1⟩` since `H ⊕ ⟨1⟩ ≅ ⟨1,1,−1⟩`; quotient `ℤ`, `sig⟨1⟩ = 1` | isomorphism |
| 6.12 Check 2 | `S = {2}`, `⟨2⟩ − ⟨1⟩` | signature 0; `x² − 2y²` anisotropic; `(1,1),(1,−1)` give Gram `diag(2,2)`, base-change det −2 a unit of `ℤ[1/2]` | kernel ≠ 0, 2-torsion |
| 6.12 Check 3 | `W(ℚ)`, `⟨p,−1⟩` | signature 0; signed discriminant `(−1)¹·(−p) = p`, distinct square classes | infinite kernel |
| 6.12 Check 4 | `ℚ(i)` | `r₁ = 0`, target `ℤ⁰`, kernel is everything | finite, consistent |
| Locator CDH III Cor. 2.3.16 | CDHIII2026v4 lines 2217–2239 | statement at foot of p. 47, proof p. 48; says `W^s(O)` is finite-by-free of rank the number of real embeddings | supports 6.12 |
| Locator Pila–Tsimerman Lemma 3.7 | arXiv:1106.4023v1 extraction lines 352–380 | printed p. 9; trace form of the polarisation, bounded basis, `K`-independent subset, bounded conjugates | supports the vectors; index bound is the README's own |
| Headline theorems | `Suggested.lean` | not in the diff; elaborates with 21 `sorry` warnings and nothing else | unchanged |

- Source locators checked against the text: 2 (both new); 2.10 has no external source and was checked against ReductiveGroups §§9B.6–9B.7 on main.
- Library declarations opened at the pins: Tau Ceti `spinorNorm` (`LinearAlgebra/CliffordAlgebra/Spin/SpinorNorm/Basic.lean`), `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume` (`NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`), `covolume_sq_eq_det_gram`; Mathlib `ZLattice.covolume_div_covolume_eq_relIndex'` (`Algebra/Module/ZLattice/Covolume.lean`), `NumberField.InfinitePlace.denseRange_algebraMap_pi`.
- Cross-roadmap citations resolved on main: ReductiveGroups conventions for §§9B.5–9B.8, §9B.6 (Dickson invariant, `det = (−1)^(D_q)`), §9B.7 (exact sequence, field-points clause); SchemeAndStackFoundations §2.11 (`hilbert90`, fppf `H¹ = Pic` for every scheme); GlobalQuadraticForms §8.3; QuadraticFormInvariants Layers 1, 3, 4, 6; SuccessiveMinima 0.1. All five suppliers are on main.
- Internal ids resolved: 1.1.5, 1.2.13a, 1.2.14, 2.4.2–2.4.5, 2.6.11, 2.7.1, 6.4.2, 6.4.2a, 6.4.5, 6.8a `weightHeartGWComparison`, 6.9.3 (its second Check allows `S` all primes, as step (iii) needs), 6.11.1. No layer or item of the README at the merge base is removed or retitled; the diff is insertions only.
- Downstream use: 2.11 for ComplexMultiplicationAndExplicitReciprocityPartII (7 clauses: `E`, `R`, `L`, `h`, `N`, `D`, conclusion → 2.11.1); 2.10 for LevelOneAutomorphicFormsForClassicalGroups at `p = 2` (nondegeneracy, `SO(q)(ℤ₂)`, unit spinor norm → 2.10.1); 6.12 for ArithmeticKTheory §3.5 (finite kernel, image of rank `r₁` → 6.12.1).
- Dependency check: `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form and gets no remark. Elaboration: exit 0, 21 `sorry` warnings, no other message, no `set_option`. No change outside the pull request's own folders.
- Previous review: no findings to repair; its four small corrections and one format note were re-verified at this head and stand as C01–C04 and N01.

Overlap check: read HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory, SuccessiveMinima; nothing shared with 2.10, 2.11 or 6.12 (SuccessiveMinima 0.1 is cited, and SuccessiveMinima owns it). The Dedekind Witt injection used in 6.12 step (i) is stated by GeometryOfNumbersAndQuadraticArithmeticPartII §0.2 and ArithmeticKTheory §3.5 (C01). #2772 merges cleanly with this head; #3027 conflicts in this README (C04).

Source independence: changed passages only; 6 passages compared with 2 sources (statement, route and Checks of 2.11 against Pila–Tsimerman Lemma 3.7 and proof; statement and route steps of 6.12 against CDHIII2026v4 Corollary 2.3.16 and proof), none shared beyond formulas; largest share Schlichting2010, 66 of 287 source lines; contents not compared, since the diff adds, removes and reorders no layer.

Research link: 2.11 is the lattice step of Pila–Tsimerman's André–Oort theorem for abelian surfaces (Pila–Tsimerman 2013, Lemma 3.7); 6.12 is the signature input to finite generation of Witt and L-groups of number rings (Calmès et al. 2020, Corollary 2.3.16). Rests on the README's sources, both read.

## Not verifiable

- The published Compositio version of Pila–Tsimerman (2013) was not opened; the README cites the arXiv v1 pagination, which was read.
- Milnor–Husemoller, Chapter IV, Theorem 4.1, which CDH III cites in its proof of Corollary 2.3.16, was not opened; the README does not cite it.

## Source issues

- **Misprint** in Pila–Tsimerman 2011 (arXiv:1106.4023v1) at Lemma 3.7 and the paragraph before it, printed pp. 8–9: the source puts the polarisation matrix and the matrix of the lemma in size `g × g` over `K₁`; it should be `n₁ × n₁`, as its rows are `n₁` vectors of `K₁^(n₁)`; affects nothing.

## For the human reviewers

- none
