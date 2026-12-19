# Review of NormVarietiesAndRostVarieties (pull request #7211 at fd86bec)
**Verdict:** needs changes

**Summary.** Three findings block, each repaired by a clause or a sign. The statement on the field of constants in §0.4 is false for a non-normal variety. In §1.4 the reduction of `μ` differs by the sign `(−1)^n` from the class NormResidueIsomorphism §3.2 defines. In §4.3 the flatness of the addition map is argued from a Cohen–Macaulay property that needs `Y` smooth. The previous round's second finding and all its small corrections and format notes are repaired; its first finding is deferred. There are two small corrections and no format notes, and nothing is left for the human reviewers.

## R01 (P2) — For a non-normal `ℓ`-generic splitting variety the degree `[k_c : k]` of the field of constants need not be prime to `ℓ`.

In "Field of constants" of §0.4 (line 235) the text reads: "let `X` be an `ℓ`-generic splitting variety for `a` … Then `[k_c : k]` is prime to `ℓ`. If `X` is normal, then `k_c ⊂ Γ(X, O_X)`". Normality is imposed only on the second sentence, and the first is false without it, so an implementer is asked to prove a false statement.

Take `ℓ = 2`, `k = ℚ`, `a = {−1, −1}`, `K = ℚ(√2)`. Let `R` be the coordinate ring of an affine open `Z^o` of the conic `x² + y² + z² = 0`, and `B = R + t·(R ⊗ K)[t]`, the polynomials `f` over `R ⊗ K` with `f(0) ∈ R`. Then `(R ⊗ K)[t] = B + √2·B` is finite over `B`, so `B` is a finitely generated `ℚ`-algebra and `X = Spec B` is a variety. Its function field `K(Z)(t)` contains `√2 = (√2·t)/t` and `ℚ(Z)`, so it splits `a` and `k_c = K` has degree `2`. Evaluation at `t = 0` makes `Z^o` a closed subscheme of `X`, so `X(E) ⊇ Z^o(E) ≠ ∅` whenever the conic has an `E`-point: `X` is a `2`-generic splitting variety with `[k_c : k] = 2`. The step of the route that fails is that an `F`-point of `X` gives an embedding of `k_c` in `F`; it does so only when `k_c ⊂ Γ(X, O_X)`.

The smallest repair is to move the hypothesis to the front: "let `X` be a normal `ℓ`-generic splitting variety for `a`". Every use (norm varieties, which are smooth) is covered.

## R02 (P2) — The reduction of `μ` is `(−1)^n Q_{n−2} ⋯ Q_0(δ)`, not `Q_{n−2} ⋯ Q_0(δ)`.

Step 1 of the proof in §1.4 (line 465) takes "the class `μ ∈ H^{2b+1, b}(𝔛, ℤ)` with reduction `μ̄ = Q_{n−2} ⋯ Q_0(δ)`" from NormResidueIsomorphism §§3.2 and 3.3. That section defines `μ = β̃ Q_{n−2} ⋯ Q_1(δ)` and states that its reduction is `Q_0 Q_{n−2} ⋯ Q_1(δ) = (−1)^n Q_{n−2} ⋯ Q_1 Q_0(δ)`; NormResidueIsomorphism §6.4 repeats the sign. For `n` and `ℓ` odd the two differ, since `μ̄ ≠ 0`: for `ℓ = 3`, `n = 3` the supplier's `μ̄` is `−Q_1Q_0(δ)`. Nothing downstream changes, because step 4 already works up to sign. Write `μ̄ = (−1)^n Q_{n−2} ⋯ Q_0(δ)`.

## R03 (P2) — The flatness of the addition map in §4.3 is argued from a Cohen–Macaulay property that holds only when `Y` is Cohen–Macaulay.

"Symmetric powers" in §4.3 (lines 1186–1198) is stated "for a projective variety `Y`", and says: "Over the smooth locus `U ⊂ S^mY`, `p` is flat: its source is Cohen–Macaulay, because the ring of invariants of a finite group acting on a Cohen–Macaulay `ℚ`-algebra is a direct summand". The source is `Y × S^{m−1}Y = Y^m/Σ_{m−1}`, and the argument applies to it only when `Y^m`, that is `Y`, is Cohen–Macaulay. For a projective surface with a point that is not Cohen–Macaulay the sentence about the source is false, and the flatness is then unsupported.

The construction uses only `Y` a norm variety. State the flatness, and the algebra `𝒜`, for `Y` smooth: "If `Y` is smooth, then over the smooth locus `U` …".

## Deferred findings

- D01 — stands

## C01 — `metadata.toml` has no `core = true` line.

The file holds only `topic = "math.KT"`. The roadmap is algebraic geometry and algebraic K-theory, which are core areas; K2SymbolsBrauer and MotivesAndAlgebraicCycles on main carry the key. Without it, workers that choose a roadmap for themselves pass this one over. Add `core = true` after the topic.

## C02 — "Degrees on open sets" in §2.2 calls `U′` smooth, which is not assumed.

The item says "`f_U^*` is the pull-back to the smooth `U′`" (line 594). Only `U` is assumed smooth, and that is what defines the pull-back of zero-cycles along `f_U : U′ → U` (HW, Lemma 8.21, asks for `U` smooth). Write "the pull-back along `f_U`, defined because `U` is smooth".

## Questions for the author

- "Field of constants" in §0.4 also says that a normal `X`, as a variety over `k_c`, is an `ℓ`-generic splitting variety for `a_{k_c}`. Given a splitting field `F` over `k_c`, genericity over `k` gives a `k`-morphism `Spec E → X`, and with it an embedding of `k_c` in `E` that may differ from the given one when `k_c ⊗_k E` has several factors `E` (for example `k_c/k` Galois). How is the given `k_c`-structure recovered? HW call the step elementary and give no argument; I found neither a proof nor a counterexample. The clause is not used for the corollary on `ℓ`-special fields.

## Earlier findings

- R01 — not repaired: deferred (D01)
- R02 — repaired: §2.2 now reads "For `X` projective, SchemeAndStackFoundations §1.17 constructs it", §4.3 takes `S^mY` as "the quotient of SchemeAndStackFoundations §1.17", and the ownership paragraph keeps only the function field, the Galois group, the étale locus, points as zero-cycles and flatness.
- C01 — repaired: the Summary states the norm principle "over an `ℓ`-special field of characteristic zero" and the conclusion under `BK(<n, ℓ)`.
- C02 — repaired: "For `i = 0` … we define `s_0(X) = [X : k]`".
- C03 — repaired: the three declarations are gone from `Suggested.lean`.
- C04 — repaired: the docstring reads "`Ψ_{r+1}`, `r = l.length`".
- C05 — repaired: the module docstring says norm varieties could be stated and names the missing carriers.
- C06 — repaired: "HW, §7.1, p. 94, for the pull-back and `f_* f^* = m`".
- C07 — repaired: "The closure in the definition of `Y` matters for every `ℓ`".
- C08 — repaired: §0.1 cites SeveriBrauerVarietiesAndMerkurjevSuslin §1.4 for the extension and keeps the consequence for symbols.
- N01, N02, N03 — repaired: the headings of Layer 4 and §§3.3, 4.1, 4.2 are the roadmap's own and keep indices in code spans; each of the twelve declarations is named in its section.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 norm variety (HW Def 1.13, 10.1, Ex 10.1.1) | n = 1; conic; ℓ = 2 quadric | dim 0 = ℓ⁰−1; dim 1; Pfister quadric dim 2^{n−1}−1, point when `a_F = 0` by Arason–Pfister | holds | none |
| 0.1 criterion; `isEllGeneric_of_ellSpecial` | F′ maximal prime-to-ℓ; E/F ℓ-special and prime to ℓ | point over F′ descends to finite E; power of ℓ prime to ℓ is 1 | holds | none |
| 0.1 Kummer algebras split; `symbol_norm_adjoinRoot` | a ∈ k^ℓ; a ∉ k^ℓ | `{a,c} = ℓ{a^{1/ℓ},c}`; `{a,Nb} = N(ℓ{t,b})` | holds | none |
| `splits_ofUnit_iff`, `Splits.of_coprime_finrank` | degree-one part; E = F | `a = c^ℓ` from degree 1 of `ℓ·y`; `N∘res = [E:F]` invertible mod ℓ | hold | none |
| 0.2 ν_i-varieties | ℙ^{ℓ−1}; degree-ℓ hypersurface; ℓ=2 conic; i = 0 | ℓ; `ℓ(ℓ^i+1−ℓ^d) ≡ ℓ` mod ℓ²; 2(3−2)=2; `s_0 = [L:k]` exact under maps | holds | none |
| 0.3 Rost conditions (HW Def 1.24, Prop 1.25) | HW (b) for i<n against README; k-point | i = n−1 is X itself; `[x,α] − [x_0,Nα]` from point `(x, x_0)` | equivalent to HW | none |
| 0.4 field of constants (HW 10.2) | X = Spec(R + t(R⊗K)[t]), ℓ = 2, a = {−1,−1} | `k_c = ℚ(√2)`, degree 2; `X(E) ⊇ Z^o(E)` | fails without normality | R01 |
| 0.4 change of base, birational invariance, length two (HW 10.3–10.5) | inseparable k′; factor of F⊗k′; cone over ℝ | not smooth over k; `Σ length·[κ_i:F] = [k′:k]` gives prime-to-ℓ factor; vertex real, conic none | holds; README adds separability | none |
| 1.1 reduced group (HW 7.2, §7.1) | Spec E cyclic; `f^*f_*` on Ā₀ | `Eˣ/(1−σ)`; `f^*[x,γ] = deg(f)[y_0,γ]` using a point with `k(y_0)=k(x)` | holds | none |
| 1.2 motivic description (HW 1.19, 7.6) | Spec k weight 1, 2; mod ℓ | `H^{1,1}=kˣ`, `H^{2,1}=0`; `H^{2d+2,d+1}(X)=0` since 2d+2 > 2d+1 | holds | none |
| 1.3 lifting (HW 7.3–7.5, 10.21) | t³, t² over ℝ; nodal cubic; X²+Y²=0 | lifts; −1 has none; node has conjugate preimages; one real point | holds | none |
| 1.4 exact sequence (HW 7.7) | bidegrees; ℓ=3, n=3 sign; ℝ | Σ(2ℓ^i−1, ℓ^i−1) = (2b−n+1, b−n+1); (2bℓ+3, bℓ+1); supplier `μ̄ = −Q_1Q_0δ`; β > 0 | holds up to the sign of `μ̄` | R02 |
| 2.1 DN theorem (HW 8.18) | r=1 conic; r=2, X₂=X₁ | `deg f ≡ 1`, as `2 ≡ 2 deg f` mod 4; `(p_1,p_1)` not dominant, (2) fails | holds | none |
| 2.2 η invariant (HW 8.19–8.24) | t ↦ t²; étale cover; S = Spec k; twist j | branch points rational; `ℓ·c_1 = 0` gives degree 0; η = 1; `j^{dim S}η` | holds; wording of pull-back | C02 |
| 2.3 degree formula (HW 8.25) | f = id; f not dominant | recovers 8.24.1; `Ũ` may be empty, η = 0 = 0·η | holds | none |
| 3.1 forms and Kummer algebras (HW 9.1–9.9) | `ψ = t^ℓ − as^ℓ`; φ = 0; forms vs maps | `N(t−su)`; `O[u]/(u^ℓ)` not étale; `Γ^ℓ(E^∨) → Sym^ℓ(E^∨)` iso iff ℓ! invertible | holds | none |
| 3.2 chain lemma n = 2 (HW 9.10–9.17) | Chow relation; r = 1; ℓ = 2 | disjoint zero loci give `z² = λz`; `yz_1^{ℓ−1} = −yζ_1`; `deg c_1(J)² = 1` | README signs correct | none |
| 3.3 `Phi`, `Psi`, `symbol_append_Phi_value`, `symbol_append_Psi_value` | r = 0; induction step; `Φ_r(x_i) = 0` | `b = c^ℓ`; `{a_{r+1}, 1−a_{r+1}Φ} = −{Φ, 1−a_{r+1}Φ}`; factor 1 | hold | none |
| 3.5 chain lemma (HW 9.1, 9.35–9.43) | exponents at step i; ℓ=3, n=3 | `ℓ^{i−2}(ℓ^{n−i+2}−ℓ) = ℓ^n−ℓ^{i−1}`; degrees −1 on S₂, +1 on S₁ | `(−1)^{n−i}` correct | none |
| 3.6 Theorem 9.52, Corollary 9.53 | degree-ℓ extension of ℓ-special k; induction on j | index-ℓ subgroup of pro-ℓ group is normal; `{a′_1..a′_i} = {a_1..a_{i−1}, γ_i(s)}` | holds | none |
| 4.1 `coeff_sum_pow_modByMonic` (HW 10.7) | (ℓ,m) = (2,1..3), (3,1..3), (5,1..2), (7,1..2) | coefficient ≡ ℓ mod ℓ² in all ten cases | holds | none |
| 4.2 norm varieties are ν_{n−1} (HW 10.14, 10.15) | index range; transfer | j = i−1 covers 1…n−2; `deg(g)s_d(X) ≡ deg(f)s_d(Q(a))` | holds | none |
| 4.3 construction (HW 10.16–10.22) | dimensions; point of degree ℓ; non-CM `Y` | `ℓ(ℓ^{n−2}−1)+ℓ−1 = ℓ^{n−1}−1`; separable point lies in U; source not CM | theorem holds; flatness needs `Y` smooth | R03 |
| 5.2 norm principle (HW 11.1, 11.10–11.28) | dim U; locus t = 0; fixed points | `ℓ^{n+1}−1`; `ℓ^{n+1}+ℓ−2`; `ℓ^ℓ(ℓ−1)!` by interpolation of degree ℓ−1 | holds | none |
| 5.3 Rost varieties (HW 11.2) | n = 2; ℝ | N injective, image Nrd; `0 → ℝ_{>0} → ℝˣ → ℤ/2` | holds | none |
| 5.4 existence, induction | n = 2; n = 3; hypotheses of §1.4 at length n−1 | BK(<2) is Kummer theory; BK(≤ n−1) = BK(<n) | well founded | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§0.1, 3.3 | K2SymbolsBrauer §§5.4, 5.8 | yes (main) | yes | Milnor K-theory, functoriality |
| §§0.1, 1.2, 3.1, 3.3 | K2SymbolsBrauer §9.11 | yes | yes | specialisation `λ_t` |
| §0.1 | K2SymbolsBrauer §10.6 | yes | yes | projection formula, `N∘res` |
| §§0.1, 1.1, 1.2 | K2SymbolsBrauer §10.24 | yes | yes | norms of finite extensions |
| §§0.4, 5.1 | SeveriBrauerVarietiesAndMerkurjevSuslin §§0.2, 0.3 | yes (this pull request) | yes | Severi–Brauer variety, Châtelet |
| §0.4 | SeveriBrauerVarietiesAndMerkurjevSuslin §0.6 | yes | yes | norm hypersurface |
| §1.4 | SeveriBrauerVarietiesAndMerkurjevSuslin §1.2 | yes | yes | Galois symbol |
| §§0.1, 1.4 | SeveriBrauerVarietiesAndMerkurjevSuslin §1.3 | yes | yes | norms, specialization |
| §§0.1, 1.4, 4.3, 5.4 | SeveriBrauerVarietiesAndMerkurjevSuslin §1.4 | yes | yes | BK(n, ℓ), statement 5 on ℓ-special fields |
| §§0.4, 5.1 | SeveriBrauerVarietiesAndMerkurjevSuslin §1.5 | yes | yes | degree two and cyclic algebras |
| §§1.1, 1.2 | SeveriBrauerVarietiesAndMerkurjevSuslin §§2.1, 2.2 | yes | yes | Gersten complex, push-forward, pull-back |
| §§0.3, 1.1, 1.2 | SeveriBrauerVarietiesAndMerkurjevSuslin §2.3 | yes | yes | `A₀(X, K₁)`, norm map, finite type over k |
| §5.1 | SeveriBrauerVarietiesAndMerkurjevSuslin §2.5 | yes | yes | N injective, image Nrd |
| §2.1 | AlgebraicCobordismAndDegreeFormulas §3.1 | yes (this pull request) | yes | generalized degree formula |
| §§0.2, 2.1, 4.1 | AlgebraicCobordismAndDegreeFormulas §3.2 | yes | yes | `s_d` for d ≥ 1, divisibility, Rost's formula |
| §§0.2, 2.1 | AlgebraicCobordismAndDegreeFormulas §3.3 | yes | yes | `t_{d,r}`, higher degree formula |
| §§0.2, 2.1, 4.1, 5.2 | AlgebraicCobordismAndDegreeFormulas §4.3 | yes | yes | fixed point equivalence, characteristic zero |
| §1.2 | MotivesAndAlgebraicCycles §§4.4, 4.5 | yes (main) | yes | `Z(1) ≃ 𝔾_m[−1]`, homotopy invariant sheaves |
| §1.2 | MotivesAndAlgebraicCycles §§4.17, 4.18, 4.19 | yes | yes | `M^c`, Borel–Moore homology, duality; under resolution |
| §1.4 | MotivicSteenrodOperations §3.3 | yes (this pull request) | yes | linearity over `⊕H^{n,n}` up to sign |
| §1.4 | MotivicSteenrodOperations §4.3 | yes | yes | `H^{1,1}(Č(X), ℤ) = kˣ`, `H^{2,1} = 0` |
| §1.2 | NormResidueIsomorphism §0.5 | yes (this pull request) | yes | `K^M_n ≅ H^{n,n}` with norms and residues |
| §1.4 | NormResidueIsomorphism §1.1 | yes | yes | injectivity at p = n+1 under BL(n) |
| §1.4 | NormResidueIsomorphism §1.6 | yes | yes | BK ⇔ BL |
| §1.4 | NormResidueIsomorphism §§3.2, 3.3 | yes | yes, with the sign of R02 | needs μ_ℓ ⊂ k and a point of degree ℓ, both supplied |
| §1.4 | NormResidueIsomorphism §5.2 | yes | yes | `φ_V = βP^b`, the sign `(−1)^{n−1}` |
| §1.4 | NormResidueIsomorphism §§6.2, 6.4 | yes | yes | isomorphism for p > q + d; `λ∘τ = c·S^{ℓ−1}x` |
| §§0.4, 1.3, 2.1, 2.3, 3.6, 4.1, 4.3, 5.2 | ResolutionOfSingularitiesCharacteristicZero §5.2 | yes (main) | yes | embedded resolution |
| §§0.4, 4.3, 5.2 | ResolutionOfSingularitiesCharacteristicZero §6.2 | yes | yes | compactification |
| §§0.4, 1.3, 2.1, 2.3, 3.6 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | non-embedded resolution |
| §§4.1, 5.2 | ResolutionOfSingularitiesCharacteristicZero §§7.1, 7.6 | yes | yes | functoriality for regular morphisms |
| §§2.2, 4.3 | SchemeAndStackFoundations §1.17 | yes (main) | yes | quotient of a projective scheme by a finite group |
| §§2.2, 4.3 | SchemeAndStackFoundations §1.26 | yes | yes | affine invariants |
| §1.3 | SchemeAndStackFoundations §§4.12, 4.13 | yes | yes | flattening, Bertini |
| §§0.2, 2.2, 3.2, 3.4, 3.5, 4.1 | SchemeAndStackFoundations §§5.1, 5.3, 5.4 | yes | yes | Chow groups, `c_1`, `ℙ(E) = Proj Sym E^∨` |
| §3.1 | SchemeAndStackFoundations §5.4 | yes (main) | yes | `ℙ(E) = Proj Sym E^∨` with `O(1)` and the tautological quotient `p^*E^∨ → O(1)`, whose dual is the `O(−1) ⊂ π^*E` carrying the canonical form |
| §§3.2, 3.4, 3.5 | SchemeAndStackFoundations §5.6 | yes | yes | intersection products |
| §5.2 | AbelianSchemesAndArithmeticModuli §§A6.30, A6.31 | yes (main) | yes | Weil restriction and its splitting |

- Downstream use: §5.4 Corollary (the form NormResidueIsomorphism §7.1 consumes), 8 clauses: ℓ-special k → SeveriBrauerVarietiesAndMerkurjevSuslin §1.4; characteristic zero → hypothesis; `BK(<n, ℓ)` → SeveriBrauerVarietiesAndMerkurjevSuslin §1.4; nonzero symbol → K2SymbolsBrauer §5.4, `TauCeti.MilnorK.symbol`; smooth projective geometrically irreducible X of dimension `ℓ^{n−1}−1` → Mathlib `AlgebraicGeometry.SmoothOfRelativeDimension`, `TauCeti.AlgebraicGeometry.IsProjective`, §0.4; `k(X)` splits → §0.1; `ν_{n−1}` and maps from `ν_i` → §§0.2, 4.2 with AlgebraicCobordismAndDegreeFormulas §3.2; exactness → §§5.2, 5.3 with SeveriBrauerVarietiesAndMerkurjevSuslin §2.3.
- Downstream use: §0.3 Rost conditions (consumed by NormResidueIsomorphism §§3.2, 3.3, 6.2, 6.4), 4 clauses: smooth projective X → as above; (R-a) → §0.1; (R-b) → §0.2; (R-c) → §1.1 with SeveriBrauerVarietiesAndMerkurjevSuslin §2.3. Neither can be written in Lean at the pins: the Galois symbol in degree n, `s_d` and `A₀(X, K₁)` are absent, as the module docstring says.
- Source locators checked against the text of HW (authors' version of 27 June 2018): 105 locators in the README, of which about 60 were opened this round, covering every sampled section: Def 1.13, 1.17, 1.24, Prop 1.19, 1.25, Ex 1.23, §7.1 p. 94, Lemma 7.1, 7.2, Prop 7.7, Thm 8.18, 8.19–8.25, Thm 9.1, 9.2–9.18, 9.37–9.43, 9.52–9.56, 10.1–10.5, 10.13–10.22, 11.1–11.4, Ex 13.21.
- Library declarations opened at the pins: Mathlib `AlgebraicGeometry.SmoothOfRelativeDimension` (`Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean`); Tau Ceti `TauCeti.AlgebraicGeometry.IsProjective` (`TauCeti/AlgebraicGeometry/Morphisms/Projective.lean`), `TauCeti.MilnorK`, `ofUnit`, `symbol`, `symbol_append`, `map`, `map_map`, `degree` (`TauCeti/RingTheory/MilnorK/Basic.lean`), the Chow degree (`TauCeti/AlgebraicGeometry/Chow/Degree.lean`). No Chern class of a vector bundle, no Galois symbol in degree n and no Milnor norm at either pin.
- Cross-roadmap citations resolved: 52 supplier sections in 9 roadmaps (5 on main at dc0e3e4, 4 at this head); all found.
- Dependency check: `depcheck: 50 roadmaps, 175 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: `sorry` warnings on 7 theorems and nothing else. The twelve elaborated types match the README statements and no binder is lost. One-tactic probe on a copy (`simp` with the definitions unfolded, `rfl`, `exact?`): none of the seven closes.
- Overlap check: read LogicAndDefinabilityInNumberTheoryPartII, QuadraticFormInvariantsPartII, MotivesAndAlgebraicCycles, KTheoryFiniteLocalFields, MotivicHomotopyAndCobordismDictionary; nothing shared (MotivesAndAlgebraicCycles is a cited supplier; the similarity norm principle of QuadraticFormInvariantsPartII §2.6 is another statement). The quotient of a projective scheme by a finite group is owned by SchemeAndStackFoundations §1.17 and cited. Open pull requests were searched at their heads for norm varieties, pseudo-Galois covers and the Lang–Nishimura lemma: no other owner.

Source independence: 45 passages compared with 1 source (HW), none shared beyond definitions and formulas the mathematics forces; largest share HW, 105 of 106 locators (Mazza–Voevodsky–Weibel 1); contents compared with HW: Layers 1 to 5 draw on Chapter 7, §§8.4–8.5 and Chapters 9 to 11 in an order the needs lines force (§1.3 → §3.6, §§2.2–2.3 → §3.6, §§3.5–3.6 → §4.1, §1.4 → §4.3, §4.1 → §5.1), and Layers 0 and 2 have scopes of their own: independent.

Research link: The headline targets (Rost's chain lemma, the norm principle, existence of norm varieties and that they are Rost varieties) are steps of the Rost–Voevodsky proof of the Bloch–Kato conjecture: Voevodsky (2011), Suslin–Joukhovitski (2006), Haesemeyer–Weibel (2019), Chapters 9–11. This rests on the README's references and on HW Chapters 1 and 7–11, which I read.

Scope: mainstream mathematics — Haesemeyer–Weibel, The Norm Residue Theorem in Motivic Cohomology, Annals of Mathematics Studies, Princeton University Press 2019 (publisher's page); Suslin–Joukhovitski, J. Pure Appl. Algebra 206 (2006), and Voevodsky, Ann. of Math. 174 (2011), as HW's bibliography gives them. No cited author matches kim-em.

## Not verifiable

- Mazza–Voevodsky–Weibel, Theorem 24.11 (§1.2): no text at hand; not opened.
- Suslin–Joukhovitski (2006), Rost's preprints and ICM paper, Merkurjev–Suslin (1982), Voevodsky (2011): listed in the References without locators; not opened.
- HW Chapter 11 beyond Theorems 11.1–11.4 (the sample of §5.2): the README's dimension counts and fixed-point count were recomputed, the labels 11.5–11.28 exist, the text of each was not reread this round.

## Source issues

- **Error** in HW at Proposition 10.2, p. 139: the source says the field of constants of every `ℓ`-generic splitting variety has degree prime to `ℓ`; it should assume `X` normal (a pinched variety is a counterexample); affects a stated result.
- **Error** in HW at Proposition 9.15, p. 120: the source says `y·λ_r^{r(ℓ−1)} ≡ y·ζ_1⋯ζ_r` and the degree in the k-tower is `≡ 1`; it should be `(−1)^r y·ζ_1⋯ζ_r` and `≡ −1`; affects nothing.
- **Error** in HW at Theorem 9.42, p. 131, and Theorem 9.43, p. 132: the source says each step of the tower preserves the degree modulo `ℓ`; each step multiplies it by `(−1)^ℓ`, giving `(−1)^{n−i}`; affects nothing.
- **Misprint** in HW at §9.2, p. 119: the source gives the relation `z² + λz = 0` for `z = c_1(O(−1))` on the bundle of lines of `O ⊕ L`; it should be `z² = λz`; affects nothing.
- **Misprint** in HW at §9.2 before Definition 9.16, p. 120: the source sets `φ_{−1}(t) = a_2t^ℓ` and `φ_0(t) = a_1t^ℓ`; Proposition 9.17(2) at `r = 0` needs them interchanged; affects a stated result.
- **Error** in HW at Lemma 10.3(i), p. 140: the source says `X_{k′}` is also a norm variety over `k` when `[k′ : k]` is prime to `ℓ`; this needs `k′/k` separable; affects a stated result.
- **Error** in HW at Theorem 11.3, proof, p. 152: the source says the subfield `k(λ)` of `D` has degree `ℓ`; this fails for `λ ∈ k`, and a maximal subfield containing `λ` should be taken; affects the proof.
- **Gap** in HW at Proposition 7.7, p. 98: the source states it for any norm variety, while the proof uses Corollary 3.16, which needs `ν_i`-varieties mapping to `X`; it should assume condition (b) of Definition 1.24; affects the proof.
- **Gap** in HW at Proposition 7.7, proof, p. 98: the source takes injectivity of `H^{n+1,n}(𝔛, ℤ/ℓ) → H^{n+1}_ét` from BL(n−1) and Lemma 3.13, which is about bidegree `(n, n−1)`; it needs an argument in bidegree `(n+1, n)`; affects the proof.

## For the human reviewers

- none
