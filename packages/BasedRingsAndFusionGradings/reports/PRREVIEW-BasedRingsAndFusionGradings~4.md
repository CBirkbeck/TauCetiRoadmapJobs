# Review of BasedRingsAndFusionGradings (pull request #6418 at 8990049)

**Verdict:** needs changes

**Summary.** Changes are needed, on three points. The rewritten morphism statement of 1.2 is false: its hypothesis "sends a regular element to a nonzero element" always holds, and the inclusion `ℤ → ℤ[C₂]` sends the regular element `1` to a non-regular one. Two headline results (the universal grading of 3.2 and the cyclotomic character theorem of 4.2) can be stated against the pinned libraries and are absent from `Suggested.lean`; and the two Lean statements for 2.2 and 4.1 are about fusion rings only, while the README states them for based rings including multifusion ones. The three findings of the previous review are repaired. There are two small corrections and one format note, none blocking, and two points for the human reviewers.

## R01 (P2) — In 1.2, "if f sends a regular element to a nonzero element, prove that image is regular" is false

FusionArithmeticAndLifting cites §1.2, and an implementer would be asked to prove a false statement. In 1.2 (line 50) `f` is a nonnegative unital homomorphism of finite-rank transitive unital ℤ₊-rings. The hypothesis is empty: by the sentence before it `χ_B∘f = χ_A`, so `χ_B(f(R)) = χ_A(R) > 0` and `f(R) ≠ 0` always. The conclusion then fails: for the inclusion `f : ℤ → ℤ[C₂]`, `R = 1` is regular in `ℤ`, `f(R) = 1`, and `g·1 = g ≠ χ(g)·1`; the regular elements of `ℤ[C₂]` are the multiples of `1 + g`.

The hypothesis of EGNO Proposition 3.3.13(2) is on `f`, not on `f(R)`: every basis element of `B` occurs with nonzero coefficient in `f(b)` for some basis element `b` of `A`. Replace the sentence by: "If moreover every basis element of B occurs in the image of some basis element of A, prove that f sends regular elements to regular elements"; the inclusion `ℤ → ℤ[C₂]` is then a negative-control Check.

## R02 (P2) — The universal grading (3.2) and the cyclotomic character theorem (4.2) are statable at the pins and are not in `Suggested.lean`

These are the two results the consuming roadmap names (FusionArithmeticAndLifting: "supplies the dimension arithmetic and universal grading", and its citations of §4.2), so the acceptance test omits what the roadmap is read for. The module docstring does not mention the universal grading at all, and says of the cyclotomic theorem that it needs "comparison interfaces" that are not supplied; those are inputs of its proof, not of its statement.

Both elaborate against the pinned Mathlib and Tau Ceti with `sorry` as the only warning. The first uses only the file's own `FusionRingData` and `FaithfulGrading`:

```lean
theorem exists_universal_grading :
    ∃ (U : Type v) (_ : Group U) (u : FaithfulGrading R U),
      ∀ (G : Type v) [Group G] (d : FaithfulGrading R G),
        ∃! π : U →* G, ∀ i, d.degree i = π (u.degree i) := by sorry
```

The second is on `TauCeti.SplitK0 C` with the instance block of `TauCeti.SplitK0.frobeniusPerronChar` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`) plus `[CharZero k]`: for a finite-dimensional `k`-space `E`, a ring homomorphism `ρ : SplitK0 C →+* Module.End k E` with no proper nonzero invariant subspace, there are `ξ : k` and `n > 0` with `ξ ^ n = 1` and `LinearMap.trace k E (ρ (SplitK0.simpleBasis C S)) ∈ Algebra.adjoin ℤ {ξ}` for every simple class `S`. It needs `Mathlib.LinearAlgebra.Trace` and `Mathlib.RingTheory.Adjoin.Basic`. State both, and shorten the docstring's paragraph accordingly.

## R03 (P2) — The Lean statements for 2.2 and 4.1 are for fusion rings only, while the README states them for based rings

`positive_module_bound` and `complexification_isSemisimpleRing` take a `FusionRingData`, whose unit is one basis element. The README's 2.2 is "for a fixed finite based ring … no scalar character on a general multifusion ring is used", 4.1 says "Include multifusion rings", the Conventions say Layer 4 treats general finite based rings, and the docstring of the second theorem reads "complexification of a finite based ring". The matrix-unit ring `M₂(ℤ)`, the README's own example in 3.3, is not an instance of the carrier, so the statement the README makes about it is not in the file. The module docstring's reason (multifusion units "need the finite fusion realization") does not apply: a multifusion based ring is ring-level data.

A carrier with a finite set `units` of basis indices, `1 = ∑ i ∈ units, basis i`, and the trace law `∑ u ∈ units, basis.repr (basis i * basis j) u = if j = dual i then 1 else 0` (other fields as in `FusionRingData`, without `right_transitive`) elaborates, and `IsSemisimpleRing (ℂ ⊗[ℤ] A)` is statable on it. Either state the two theorems on such a carrier, or keep them as they are and say in their docstrings and the module docstring that they are the fusion case of 2.2 and 4.1.

## C01 — The source line of 1.2 omits the locator of the below-two theorem, and the Lean docstring gives the wrong one

"χ(b_i) < 2 ⇒ χ(b_i) = 2cos(π/n), n ≥ 3" is EGNO Corollary 3.3.16, by Kronecker's theorem in the form of Proposition 3.3.15 with Lemma 3.3.14. Corollary 3.3.10, which the docstring of `dimension_lt_two` cites (`Suggested.lean` line 52), is the statement "FPdim(X) = 1 implies XX* = X*X = 1", that is, the forward direction of `dimension_one_iff_basis_inverse`. In the source line of 1.2 (line 52) add Lemma 3.3.14, Proposition 3.3.15 and Corollary 3.3.16, and Propositions 3.3.4 and 3.3.9 for algebraic integrality and dual invariance; move "Corollary 3.3.10" to the docstring of `dimension_one_iff_basis_inverse`.

## C02 — Proposition 7.7.2, cited for 0.2, states a result that 0.2 does not

EGNO Proposition 7.7.2 says that `Gr(M)` is an irreducible ℤ₊-module over `Gr(C)` for an indecomposable exact module category `M`. In 0.2 (line 30) the module sentence asks only to "identify ℤ₊-modules from semisimple module categories and prove their dual-adjointness identity"; that identity comes from the adjunction (7.5) of §7.1, and irreducibility is not stated. Either add the irreducibility statement with its hypotheses (indecomposable, exact), which 2.1–2.2 are then applied to, or cite (7.5) for what is stated.

## N01 — None of the twelve Lean names appears in the README, and the module docstring is titled "representative signatures"

A reader cannot match 1.2, 2.2, 3.1, 3.3 and 4.1 to `dimension_lt_two`, `positive_module_bound`, `graded_dimension`, `square_class_grading`, `complexification_isSemisimpleRing`; naming each at its target would do. The docstring should say which headlines are stated and which are not.

## Previous findings

- R01 (no `Suggested.lean`) — repaired: the file is present, 122 lines, 7 theorems and 5 definitions, and elaborates with `sorry` as the only warning. What it still omits is R02 above.
- R02 ("dimension-one basis elements are exactly the invertibles") — repaired: 1.2 now reads "χ(b_i)=1 iff b_i b_(i*)=b_(i*) b_i=1: the inverse is a basis element", with the Fibonacci generator as the negative control.
- R03 (eight targets naming a result without stating it) — repaired in seven: 0.2, 1.1, the regular identities of 1.2, 2.2, 3.1, 3.2 and 4.1 now state hypotheses and conclusion. The eighth, the morphism statement of 1.2, was rewritten with a wrong hypothesis: R01 above.
- C01–C05 and N01–N03 — applied (the fusion-rule carrier is Tau Ceti's; the Tau Ceti declarations are in the *Needs:* line of 0.2; Ostrik's lemmas are cited at 4.2; the transpose law is no hypothesis of 2.1–2.2; no commit or line number in 1.1; no pull-request numbers in the References).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 Checks | `ℤ[G]`; matrix units | `τ(g·h) = δ_(h,g⁻¹)`; `ΣE_ii = 1` | true | none |
| 0.2 transitivity, trace law | EGNO 4.5.4; Rem. 4.9.2 (`S₃`, char 2) | `[X⊗X*:𝟙] = 2 > 1` for the 2-dim simple | as source | C02 for the module line |
| 1.1 character, spectral radius | hypothesis of the pinned lemma | `∀ j l, 0 < ∑ i, b.repr (b j * b i) l`; conclusion `ENNReal.ofReal (χ x)` | matches README | none |
| 1.2 regular element | Fibonacci `x² = 1 + x` | `x·(1+φx) = φ + (1+φ)x = φ(1+φx)`; `FPdim = 1+φ² = (5+√5)/2` | true | none |
| 1.2 dimension one iff basis inverse | Fibonacci `x`; `g ∈ ℤ[C₂]` | `x(x−1) = 1` but `x·x = 1 + x ≠ 1`, `χ = 1.618`; `g·g = 1`, `χ = 1` | true both directions | C01 (locator) |
| 1.2 morphisms, part 1 | `ℤ → ℤ[C₂]` | `χ_B∘f = χ_A = id` | true | none |
| 1.2 morphisms, part 2 | `ℤ → ℤ[C₂]`, `R = 1` | `f(R) = 1 ≠ 0`; `g·1 = g ≠ 1`; regular is `1 + g` | false | R01 |
| 1.2 below two (`dimension_lt_two`) | Fibonacci, Ising, group element | `1.618 = 2cos(π/5)`, `√2 = 2cos(π/4)`, `1 = 2cos(π/3)` | true, `n ≥ 3` | C01 |
| 2.1 regular ray without transpose law | action of `R = Σχ(b_i)b_i` | `M_j M_R = χ(b_j) M_R`, `M_R > 0` entrywise, so columns are common positive eigenvectors | true | none |
| 2.2 bounds (`positive_module_bound`) | column sums `d_l` of `P`, minimum `d` | `d·d_l ≤ Σ_c d_c P_cl ≤ N d_l` so `rank ≤ d ≤ N`; `P_ab ≤ (P²)_(a l₀) ≤ N·P_(a l₀) ≤ N²` | true; Lean is fusion only | R03 |
| 3.1 (`graded_dimension`) | `ℤ[S₃]` by sign; Ising by `C₂` | `6 = 2·3`; `4 = 2·(1+1)` | true | none |
| 3.1 index two | `ℤ[C₃] ⊂ ℤ[S₃]`; `ℤ[C₂] ⊂ ℤ[S₃]` | `6 = 2·3`: grading; `6 ≠ 2·2`: hypothesis fails | as EGNO 3.5.3 | none |
| 3.2 universal grading | `ℤ[G]`; Ising | `A_ad = ℤ`, `U = G`; `A_ad = ⟨1, ψ⟩`, `U = C₂` | true; absent from Lean | R02 |
| 3.3 (`square_class_grading`) | Ising; Fibonacci; `n = 0` | classes `{1, 2}`, dims `1,1,√2`; `(5+√5)/2 ∉ ℤ`; `n = 0` forces all dims in ℕ, so not vacuous | true | none |
| 3.3 odd ⇒ integral | `|E| = 2^r` divides odd `N` | `r = 0`, all dims in `ℤ√1` | true | none |
| 3.3 Check `M₂(ℤ)` | a character `χ` | `χ(E₁₂) = χ(E₁₁E₁₂) = χ(E₁₂E₁₁) = 0`, `χ(E₁₁) = χ(E₁₂E₂₁) = 0`, so `χ(1) = 0` | true | none |
| 4.1 nilpotence criterion | `τ = Σ c_E Tr_E`, `c_E > 0` | `Σ_k w_k λ_kⁿ = 0` for all `n ≥ 1`, `w_k > 0`, forces all `λ_k = 0` | true | none |
| 4.1 (`complexification_isSemisimpleRing`) | `ℤ[G]`; Fibonacci | `ℂ[G]`; `ℂ[x]/(x²−x−1) ≅ ℂ²` | true; Lean is fusion only | R03 |
| 4.2 Casimir scalar | `ℤ[G]`, `E` irreducible | `f_E = |G|/dim E`; `Σ g g⁻¹ = |G| = dim(E)·f_E` | true (Ostrik 2.6) | none |
| 4.2 cyclotomic theorem | statement probed on `SplitK0` | elaborates, `sorry` only | statable, absent | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes | simple-class basis and ring product on `AbelianK0`, positive character |
| 0.2 | FiniteTensorAndExactModuleCategories §§1.1–1.2 | yes | yes | module actions and algebra-object modules |
| 4.2 | PivotalSpherical §6.8 | yes | yes | the pivotalization, EGNO 7.21.9–7.21.10 |
| 4.2 | PivotalSpherical §§11.1–11.5 | yes | yes | induction, averaging, finiteness, dimension, ribbon centre |
| 4.2 | BraidedFusionAndModularData §§1.1–1.2, 2.1–2.3 | yes | yes | S-characters `h_j(i) = S_ij/d_j`, Verlinde, modular centre (over ℂ) |
| 4.2 | BraidedFusionAndModularData §§3.1–3.2, 4.1–4.2 | yes | yes | Gauss sums, modular action, Vafa, character estimates |

- Downstream use: square-class grading (three *Needs:* lines of FusionArithmeticAndLifting cite 3.3), 5 clauses: fusion ring → 0.1 `FusionRingData`; character → Tau Ceti `Module.Basis.existsUnique_ringHom_nonneg`; `FPdim(A) ∈ ℤ` → 1.2 `fpDimension`; faithful grading → 3.1; square classes → 3.3 statement.
- Downstream use: universal grading (FusionArithmeticAndLifting Summary), 4 clauses: fusion ring → 0.1; adjoint subring → 3.2; faithful gradings → 3.1 `FaithfulGrading`; universal property → 3.2 prose, no Lean statement (R02).
- Downstream use: cyclotomic characters (FusionArithmeticAndLifting cites 4.2), 5 clauses: fusion category over `k` → Tau Ceti instance block of `frobeniusPerronChar`; `Gr(C)` → `TauCeti.SplitK0`; irreducible representation → Mathlib `Module.End`; root of unity in `k` → Conventions; `ℤ[ξ]` → `Algebra.adjoin`; no Lean statement (R02).
- Source locators checked against the text: 24 in EGNO (§3.1; 3.3.4, 3.3.6, 3.3.9–3.3.13, 3.3.15–3.3.16; 3.4.1–3.4.4, 3.4.6; 3.5.1–3.5.3, 3.5.6–3.5.8; 3.6.1–3.6.9; 3.7.3–3.7.7; 4.5.4; 4.9.2; 7.7.2; 9.3.11; §4.14) and 2 in Ostrik (Lemmas 2.3, 2.6, arXiv:0810.3242v2); 2 mislocated (C01, C02).
- Library declarations opened at the pin: `Module.Basis.existsUnique_ringHom_nonneg`, `ringHom_apply_pos_of_nonneg`, `spectralRadius_leftMulMatrix` (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean`); `TauCeti.FusionRules` (`.../Monoidal/FSymbols/Pre.lean`); `SplitK0`, `simpleBasis`, `fusionCoeff`, `fusionMatrix_dual`, `SplitK0.ringHom_apply_dual`, `AbelianK0`, `SplitK0.frobeniusPerronChar`; `Monoidal/Grading/{Adjoint,Universal,Classification}.lean`. The pin has no ring-level statement of any of the seven theorems.
- Elaboration: `Suggested.lean` at this head, `sorry` the only warning (7). `#check @name` types compared with the README for all 12 declarations: no lost binder; generality differs for two (R03). One-tactic probe (`simp`, `rfl`, `infer_instance`, `decide`) closes none of the seven.
- Dependency check: `depcheck: 35 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line. No other roadmap of the pull request that this one cites cites it back (only FusionArithmeticAndLifting and ModularDataClassificationCertificates name it).
- Automatic checks: all passed; none set aside. No change outside the pull request's own folders.
- Pull request text: title and description read against this head; what they say of this folder (new roadmap, `FusionRingData` with real fields, basis inverses versus units) holds.
- Overlap check: read PivotalSpherical, BraidedFusionAndModularData, ConcreteFusionCategories, TensorMoritaAndCentres; categorical Grothendieck ring, Frobenius–Perron character and categorical universal grading → Tau Ceti / PivotalSpherical (cited, not restated); fusion-rule carrier → Tau Ceti `FusionRules`; numerical codegree adapters → ModularDataClassificationCertificates §3.3; ring-level theory → this roadmap; nothing owned twice.
- Source independence: 12 passages compared with 2 sources (EGNO, Ostrik), none shared beyond formulas and standard names; largest share EGNO, 10 of 11 target source lines; contents compared with EGNO Chapter 3: Layers 1–4 run in the order of §§3.2–3.7 with merges (3.2–3.3, 3.5–3.6) and Layer 0 and 4.2 drawn from Chapters 4, 7, 9 and Ostrik; the *Needs:* lines force 0 → 1 → 2 → 3; independent.
- Research link: the ring-level theory behind Etingof–Nikshych–Ostrik 2005 (cyclotomic characters, EGNO Theorem 9.3.11), Gelaki–Nikshych 2008 (square-class grading, universal grading and nilpotence; EGNO §3.9 attributes Proposition 3.5.7 to it) and Ostrik 2009 (formal codegrees, Lemmas 2.3 and 2.6 read); rests on the README's references and those texts.

## Not verifiable

- Gelaki–Nikshych 2008 and Etingof–Nikshych–Ostrik 2005 are listed in the References and cited at no target; not opened (the statements were read in EGNO).
- Positivity of formal codegrees (4.2) is not in Ostrik's Lemmas 2.3 or 2.6; it follows from 4.1 and was checked by that argument, not at a locator.

## Source issues

- **Misprint** in EGNO at §3.5, the paragraph before Theorem 3.5.2, printed page 58: the source says the regular element is that of "Definition 3.3.11"; it should be Proposition 3.3.11 (or Definition 3.3.12); affects nothing.
- **Misprint** in EGNO at the proof of Proposition 3.4.6, printed page 57: the source takes the minimising index in the basis index set of the ring; it should be in the index set of the module's basis; affects nothing.

## For the human reviewers

- Scope/licence: ten of the eleven target source lines are to one textbook (EGNO, read from an author's page carrying the AMS notice); the two research papers besides Ostrik's in the References are cited at no target.
- Arrangement: Layers 1–4 follow the order of EGNO §§3.2–3.7 with two merges; judged independent because the *Needs:* lines force Layers 0–3; the place of Layer 4 is not forced.
