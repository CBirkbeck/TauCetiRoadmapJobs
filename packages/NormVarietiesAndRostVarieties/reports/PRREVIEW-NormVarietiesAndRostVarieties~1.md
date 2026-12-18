# Review of NormVarietiesAndRostVarieties (pull request #7211 at 30b2650)
**Verdict:** needs changes

**Summary.** The mathematics holds up. The sampled statements check against Haesemeyer–Weibel at their locators (one locator is incomplete, C06), and the README already corrects several slips in that book (signs in the chain lemma, the definition of the second pencil, the length-two norm principle). Two findings block. First, this roadmap and NormResidueIsomorphism supply each other, with a cycle between this roadmap's Layer 1 and their Layer 6, and this roadmap and MotivicSteenrodOperations also cite each other. Second, finite-group quotients and symmetric powers of varieties are claimed here while MotivicSteenrodOperations §5.1 and SchemeAndStackFoundations §1.17 already state them. There are eight small corrections and three format notes, none blocking. Nothing is left for the human reviewers.

## R01 (P2) — This roadmap and NormResidueIsomorphism supply each other, with a cycle between their layers; this roadmap and MotivicSteenrodOperations also cite each other.

Neither roadmap can be placed before the other in the merge order. Someone implementing Layer 1 here waits on NormResidueIsomorphism Layer 6, which in turn waits on this Layer 1. The needs line of §1.4 (line 477) cites NormResidueIsomorphism §§1.1, 1.6, 3.2, 3.3, 5.2, 6.2, 6.4 and MotivicSteenrodOperations §§3.3, 4.3, and §1.2 (line 367) cites NormResidueIsomorphism §0.5. In the other direction:

- NormResidueIsomorphism §6.2 needs §§0.3, 1.1, 1.2 here (its README, line 874).
- NormResidueIsomorphism §6.4 needs §§0.2, 0.3 (line 949).
- NormResidueIsomorphism §7.1 needs §5.4 (line 988).
- MotivicSteenrodOperations §4.4 needs §0.2 (its README, line 927).

So this Layer 1 needs their Layer 6 (through §1.4), and their Layer 6 needs this Layer 1 (§§1.1, 1.2). The sections form no cycle, but the layers and the roadmaps do.

Only one result here needs the Rost-motive machinery: §1.4, which is HW Proposition 7.7. The smallest repair is to move §1.4 into NormResidueIsomorphism, after its §6.4. Then state §4.3's theorem with the consequence of §1.4 that it uses as a hypothesis on `Y_F`: for every `ℓ`-special `F` that splits `a` but not `{a_1, …, a_{n−1}}`, `a_n` lies in the image of `N : A₀(Y_F, K₁) → Fˣ`. §4.3 already treats (R-b) and the norm principle for `Y_F` this way.

The parts that need §1.4 in lower degrees go with it: the induction of §5.4's first theorem, and the exact-sequence corollaries of §§5.3 and 5.4. Sections 4.2, 5.2 and the (R-a)/(R-c) part of 5.3 stay here. In §1.2, cite KTheoryFiniteLocalFields §3.0a (on main; it identifies `Hⁿ(F, ℤ(n))` with `Kₙᴹ(F)` compatibly with norms), with MotivesAndAlgebraicCycles §4.17 for the comparison of complexes, instead of NormResidueIsomorphism §0.5. Alternatively, state the weight-two case there with its MVW locator. Keep the remark in the Conventions (line 38) without a section citation.

After this, no section here cites NormResidueIsomorphism or MotivicSteenrodOperations, so both cycles are gone. Moving NormResidueIsomorphism Layers 3, 5 and 6 here instead would also break the cycle, but it is a much larger move.

## R02 (P2) — Quotients by finite groups and symmetric powers of varieties have three claimants: this roadmap, MotivicSteenrodOperations §5.1 in this pull request, and SchemeAndStackFoundations §1.17 on main.

With two owners, the construction is built twice, and the two versions do not have the same hypotheses: a quasi-projective variety here, a normal quasi-projective scheme there. The ownership paragraph claims "quotients of quasi-projective varieties by finite groups and symmetric powers of varieties, at the level used here" (lines 1477–1478).

- **Here.** §2.2 asks for the construction of `X/Γ`, glued from the `Spec A^Γ` of invariant affine opens, and for proofs that it is quasi-projective, projective if `X` is, and normal if `X` is (lines 550–558). §4.3 builds `S^mY = Y^m/Σ_m` on that, with the Check `S^m𝔸¹ = 𝔸^m` (lines 1167–1171, 1223).
- **MotivicSteenrodOperations §5.1** (its README, lines 1009–1012 and 1043). It proves that `S^G X = X^m/G` exists and is normal and quasi-projective, locally `Spec(B^G)`. It defines the quotient functor on normal quasi-projective `G`-schemes and has the same Check, `S^m(𝔸¹) ≅ 𝔸^m`.
- **SchemeAndStackFoundations §1.17 on main** (`finiteGroupQuotient_projective`, its README, line 3620). It constructs `Y/Γ` for `Y` projective over a Noetherian base by the same gluing, as a finite geometric and categorical quotient, projective over the base.

The repair:

- In §2.2, cite SchemeAndStackFoundations §1.17 for the construction and for projectivity.
- Choose one owner for the normal quasi-projective case and for symmetric powers. Once R01 is repaired this roadmap precedes MotivicSteenrodOperations, so §5.1 there could cite §§2.2 and 4.3 here. The other option is a supplier addition to SchemeAndStackFoundations that both cite.
- Keep here only what neither supplier states:
  - `k(X/Γ) = k(X)^Γ` with Galois group `Γ` for a faithful action;
  - étaleness over the free locus;
  - `S^mY(F)` as the effective cycles of degree `m` in characteristic zero;
  - flatness of the addition map over the smooth locus.
- Adjust the ownership paragraph to match.

## C01 — The Summary states the norm principle and the conclusion without characteristic zero, and existence without BK(<n, ℓ).

"the norm principle, which says that over an `ℓ`-special field every class in the reduced group of a norm variety is carried by a point of degree `ℓ`" (lines 14–16). Layer 5 proves this only for `ℓ`-special fields of characteristic zero (line 1228), and the scope section excludes positive characteristic (line 1491). Likewise, "norm varieties exist and are Rost varieties" holds by §5.4 only in characteristic zero and under `BK(<n, ℓ)`. Add both hypotheses to the Summary.

## C02 — The value of s₀(X) is a convention, but §0.2 presents it as following from the definition.

§0.2 defines `s_d(X)` as the degree of the power sum of the Chern roots of `T_X`. For `d = 0` the tangent bundle has rank 0, so this gives 0, and no `ν_0`-variety would exist. Yet the next sentence says that `s_0(X)` is the degree of `X`. AlgebraicCobordismAndDegreeFormulas §3.2, cited in the Conventions, defines `s_d` only for `d ≥ 1`, and HW also takes `d > 0` (p. 15, before Definition 1.17).

Consumers rely on the convention: MotivicSteenrodOperations §4.4 for `i = 0`, and NormResidueIsomorphism §3.3, which uses a closed point of degree `ℓ` as a `ν_0`-variety. State it as the definition for `d = 0`: `s_0(X) = [X : k]`.

## C03 — Three declarations of `Suggested.lean` ask an implementer for nothing beyond a rewrite.

- `Phi_succ` is proved by `rfl` and has no docstring.
- `Splits.of_algebraMap` closes in two lines from `MilnorK.map_map`, `IsScalarTower.algebraMap_eq` and `map_nsmul`.
- `symbol_append_norm_adjoinRoot` closes in two lines from `symbol_norm_adjoinRoot`, `MilnorK.symbol_append` and `mul_smul_comm`.

Both two-line proofs elaborate at the pins. If `Phi_succ` is kept as a sanity check that `Psi` is the second factor in the recursion for `Phi`, a docstring saying so would do. The other two could be marked as sanity checks, or left to the README, where §0.1 already states them.

## C04 — The docstring of `symbol_append_Psi_value` gives the wrong index.

It says "`Ψ_r`, `r = l.length ≥ 1`". But `Psi ℓ _ l.length` is `Ψ_{l.length+1}`, as the docstring of `Psi` says, formed from the entries of `l ++ [a]`. Write "`Ψ_{r+1}`, `r = l.length`".

## C05 — The module docstring says smooth projective schemes are not available at the pins.

"Norm varieties need smooth projective schemes with their dimension; … None of these is a declaration of the pinned libraries." In fact the pins have them:

- Mathlib has `AlgebraicGeometry.Smooth` and `AlgebraicGeometry.SmoothOfRelativeDimension` (`Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean`) and `AlgebraicGeometry.Scheme.functionField`.
- Tau Ceti has `TauCeti.AlgebraicGeometry.IsProjective` (`TauCeti/AlgebraicGeometry/Morphisms/Projective.lean`).

So a norm variety can be stated. The headline theorems still cannot, for other reasons, and those are the carriers to name:

- `BK(<n, ℓ)` needs the Galois symbol in degree `n`;
- `ν_i`-varieties need `s_d`, which needs Chow groups and Chern classes;
- the Rost conditions and the norm principle need `A₀(X, K₁)`.

None of these is at the pins.

## C06 — §1.1 attributes the finite flat pull-back to HW Example 1.21.

That example only computes `A₀(Spec E, K₁)` and the norm. The pull-back with `f_* f^* = deg f` is in HW §7.1 (p. 94). Add that locator to the "Points" item.

## C07 — The §5.2 Check on the closure in the definition of `Y` is limited to `ℓ ≥ 3`, but the closure matters for `ℓ = 2` too.

For `ℓ = 2` the locus `t = 0`, `N_A(b_0) = 0` has dimension `2^{n+1} + 2 − 2 = 2^{n+1} = dim Y`. So the equation alone cuts out a scheme with a second irreducible component of full dimension. Say that for `ℓ = 2` the closure is needed for irreducibility, and for `ℓ ≥ 3` also for the dimension (line 1382).

## C08 — §0.1 asks for a proof of a statement that a cited supplier already makes.

Among the items to prove, §0.1 lists the existence of an algebraic extension that is `ℓ`-special and a union of prime-to-`ℓ` extensions (line 75). SeveriBrauerVarietiesAndMerkurjevSuslin §1.4 states this as item 5; §0.1's needs line already cites §1.4, and the supplier contracts assign `ℓ`-special fields to it (line 1512). Cite it, and keep only the consequence for symbols here.

## N01 — The headings of §§4.1 and 4.2 write `ν_{n−1}` with TeX braces outside a code span (lines 1078, 1134).

## N02 — Four headings reproduce Haesemeyer–Weibel's titles word for word: Layer 4 (HW Chapter 10), §4.1 (HW §10.2), §4.2 (HW §10.3) and §3.3 (HW §9.3).

The house rule asks that no layer be named after a source's chapter. Titles of the roadmap's own would avoid this.

## N03 — The README names none of the fifteen declarations of `Suggested.lean`.

A reader can match a prose target to its formal statement only through the docstrings' section pointers. Naming each declaration in its section would fix this.

## Questions for the author

- §1.4 assumes `BK(m, ℓ)` for every `m ≤ n`, whereas HW Proposition 7.7 assumes only BL(n−1). The README says the degree-`n` hypothesis is used for the injectivity in step 4, and HW justifies that step by Lemma 3.13, which concerns bidegree `(n, n − 1)`. Is the stronger hypothesis meant as the repair? If so, NormResidueIsomorphism §7.1's sentence that every statement here about symbols of length `n` assumes only `BK(<n, ℓ)` or BL(n−1) does not hold for §1.4 or for the exact-sequence corollaries of §§5.3–5.4. I could not settle whether the injectivity holds under BL(n−1) alone.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 norm variety (HW Def 1.13, 10.1) | n = 1; ℓ = 2, n = 2 conic; zero symbol | `Spec k(a^{1/ℓ})`: dim 0 = ℓ⁰−1; conic dim 1 = 2¹−1; zero symbol excluded by definition | holds | none |
| 0.1 Kummer algebras split (HW 9.18); Lean `symbol_norm_adjoinRoot` | a ∈ k^ℓ; a ∉ k^ℓ; ℓ = 2 in char 2 (inseparable) | `{a,·} = ℓ{a^{1/ℓ},·}`; `{a,Nb} = N{t^ℓ,b} = ℓN{t,b}`; projection formula holds for inseparable extensions too | holds in every characteristic, as Lean states | none |
| 0.1 criterion; Lean `isEllGeneric_of_ellSpecial` | maximal prime-to-ℓ F′ of F; X locally of finite type | F′-point factors through finite E ⊂ F′; [E:F] divides a prime-to-ℓ degree | holds (only the substantive direction is stated) | none |
| Lean `splits_ofUnit_iff` | ℓ = 2, char 2; degree-1 component | `ofUnit a = ℓ•ofUnit c` gives `a = c^ℓ` by `ofUnit_injective`; converse trivial | holds | none |
| Lean `Splits.of_coprime_finrank` | E = F; gcd([E:F], ℓ) = 1 | `N∘res = [E:F]`, Bézout gives `x ∈ ℓK^M` | holds | none |
| 0.2 ν_i examples | ℙ^{ℓ−1}; degree-ℓ hypersurface; ℓ=2 curves; abelian variety; i = 0 | s=ℓ≢0 (mod ℓ²); ℓ(ℓ^i+1−ℓ^{ℓ^i−1})≡ℓ·1; conic 2; 2−2g ≢ 0 (mod 4) ⇔ g even; 0; power sum gives s₀=0 | holds; i = 0 is a convention | C02 |
| 0.3 Rost conditions (HW Def 1.24, Prop 1.25) | HW (b) for i<n against README ν_{n−1} and 1≤i≤n−2; SB of A_ζ(a₁,a₂) | i=n−1 is X itself; N injective on A₀ (SBMS §2.5) so differences are 0 | equivalent to HW | none |
| 0.4 change of base, birational invariance (HW 10.1.2, 10.3, 10.4) | inseparable k′; Lang–Nishimura cone over ℝ; ℚ, {−1,−1} conic | `Spec k′` not smooth over k; vertex real, conic no real point; (1:i:0) on X²+Y²+T² | holds; README fixes HW 10.3(i) | none |
| 1.1 reduced group (HW 1.22, 7.2) | Spec E cyclic; ℙ¹; conic | `Eˣ/(1−σ)Eˣ ↪ kˣ ↠ Br(E/k)`; Ā₀ ≅ kˣ; coker `kˣ/Nrd` killed by 2 | holds | C06 (locator) |
| 1.2 motivic description (HW 1.19, 7.6) | ℙ^d; Spec k weight 1 vs 2; ℤ/ℓ | only i=d gives H^{1,1}=kˣ (p>q vanish); H^{2,1}(k)=Pic=0; H^{2d+2,d+1}=0 so mod-ℓ = A₀/ℓ | holds | cite outside NRI (R01) |
| 1.3 lifting (HW 7.3–7.5, 10.21) | t↦t³, t↦t² over ℝ; ℚ(√2), ℓ=3; X²+Y²=0; nodal cubic | lifts; −1 has no lift; no ℚ-point; one real point; node has conjugate preimages | holds | none |
| 1.4 exact sequence (HW 7.7) | bidegrees; ℝ, {−1,−1}; n=1 analogue | Q_{n−2}…Q₀: (n,n−1)→(2b+1,b); NRI §6.2 at p=2bℓ+2 gives (2bℓ+3,bℓ+1); image ℝ_{>0}; {−1,−1,β}=0 ⇔ β>0 | holds; stronger hypotheses than HW (gaps there) | R01, question |
| 2.1 DN theorem (HW 8.18) | r=1, ℓ=2 conic; r=2 with X₂=X₁ | deg f ≡ 1 (mod 2) = Rost 2≡2deg f (mod 4); (p₁,p₁) not dominant, hypothesis (2) fails | holds; negative control correct | none |
| 2.2 η invariant (HW 8.19–8.24) | t↦t², ℓ=2; étale cover, dim S ≥ 1; S = Spec k; twist j | branch points rational, no admissible U; c₁(L)^{dim} torsion, η=0; η=1; η ↦ j^{dim S}η | holds | none |
| 2.3 degree formula (HW 8.25) | f = id; rational f | recovers Cor 8.24.1; README route via torsor isomorphism over Ũ supplies the morphism HW omits | holds | none |
| 3.1 forms, Kummer algebras (HW 9.1–9.9) | ψ = t^ℓ − as^ℓ, ℓ = 2; point (0:u); Chow ring of ℙ(O⊕L) | `N(t−su)=t^ℓ−as^ℓ`; ε=−φ(u)≠0; disjoint zero loci give z(z−λ)=0 (HW prints z²+λz) | holds | none |
| 3.2 chain lemma n=2 (HW 9.10–9.17) | k-tower ℓ=2, 3 under both Chow signs; sign at r=0, r=ℓ | deg λ_ℓ^{ℓ²−ℓ}: ℓ=2 gives ±1, ℓ=3 gives 4736 ≡ −1 (mod 3); {γ₁,γ₁′}=(−1)^{ℓ+1}{a₁,a₂} | README −1 correct, HW 9.15 wrong | none |
| 3.3 symbol chain; Lean `Phi`, `Psi`, `symbol_append_Phi_value`, `symbol_append_Psi_value` | r = 0, 1; zero families; ℓ = 2; variable counts | b=c^ℓ; Steinberg {a x^ℓ, 1−a x^ℓ}=0; Φ_r(1,0,…)=1; Pfister ⟨⟨a₁,a₂⟩⟩; ℓ^n−ℓ variables | holds at k-points in every characteristic | C04 (docstring) |
| 3.4 towers P_r, Q_r (HW 9.27–9.34) | recursion e_j; ℓ=2, r=2; r=1 zeros | e_{j+1}=ℓe_j+ℓ−1 gives ℓ^j−1; Q₂ = ℙ¹×F₁, dim 3; ε(1:y)=0 ⇔ a₁y^ℓ=1 | holds | none |
| 3.5 chain lemma (HW 9.1, 9.35–9.43) | dim sum; ℓ=2,n=3; degree sign n=3, ℓ=3; n=1 | Σ(ℓ^{i+1}−ℓ^i)=ℓ^n−ℓ, 6 and 4; S₂ ≡ −1, S₁ ≡ +1 (HW 9.43 says −1); S = Spec k | README (−1)^{n−i} correct | none |
| 3.6 Theorem 9.52, Cor 9.53 | n=1 Kummer; ℓ=2, n=2 quaternion; degree-ℓ extension of ℓ-special field | k(a₁^{1/ℓ}); (a₁,a₂)≅(e,b); index-ℓ subgroup of an ℓ-group is normal, so cyclic | holds; norm-variety hypothesis replaces BL | none |
| 4.1 P(A) is ν_{n−1} (HW 10.6, 10.7); Lean `coeff_sum_pow_modByMonic` | ℓ ∈ {2,3,5,7}, m ≤ 3 (7: m ≤ 2); ℓ=2,m=2; ℓ=3,m=1 | coefficient ≡ ℓ (mod ℓ²) in every case; 2x²y−x³; 3y²−6xy+5x² | holds | none |
| 4.2 norm varieties are ν_{n−1} (HW 10.14, 10.15) | n=2, ℓ=2; index range | conic genus 0 (even), s₁=2; j=i−1 ranges over 1…n−2 as (R-b) needs | holds | none |
| 4.3 construction (HW 10.16–10.22) | dimensions; ℓ=2, n=3; n=2; S^m𝔸¹ | ℓ(ℓ^{n−2}−1)+ℓ−1=ℓ^{n−1}−1; S²(conic)=ℙ², 3-fold; S^ℓ(Spec E) disconnected; 𝔸^m | holds | R02 (ownership) |
| 5.1 multiplication principle (HW 11.3–11.9) | λ ∈ F in Thm 11.3; n=1; n=2, ℓ=2 | any maximal subfield gives N_{L/F}λ=λ^ℓ=Nrd λ (HW's k(λ) fails); Eˣ/(1−σ); reduced norm group | holds; README fixes HW | none |
| 5.2 norm principle (HW 11.1, 11.10–11.28) | dim U; locus t=0; ℓ=2; fixed-point count | ℓ(ℓ^n−ℓ)+(ℓ−1)+ℓ(ℓ−1)=ℓ^{n+1}−1; ℓ^{n+1}+ℓ−2 (HW Def 11.16 too big); ℓ=2 equal dimension; ℓ^ℓ(ℓ−1)! | holds with closure | C07 |
| 5.3/5.4 headlines: norm varieties exist, are Rost | ℝ, {−1,−1}; n=2; n=3 | Ā₀ ≅ ℝ_{>0}, 0→ℝ_{>0}→ℝˣ→ℤ/2; BK(<2) = Kummer; §1.4 at length 2 needs BK(≤2) ⊂ BK(<3) | holds; induction well founded | R01 (placement) |
| R01 supply cycle | needs lines both ways | NVRV L1 §1.4 → NRI §§6.2, 6.4; NRI §6.2 → NVRV §§1.1, 1.2; NRI §7.1 → §5.4; MSO §4.4 → §0.2 | cycle at layer and roadmap level | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | K2SymbolsBrauer §5.4 | yes (main) | yes | Milnor K-theory of a field |
| §§0.1, 3.3 | K2SymbolsBrauer §5.8 | yes | yes | functorial maps |
| §§0.1, 1.2, 3.1, 3.3 | K2SymbolsBrauer §9.11 | yes | yes | λ_t{u_i} = {ū_i} on units |
| §0.1 | K2SymbolsBrauer §10.6 | yes | yes | projection formula, N∘res |
| §§0.1, 1.1, 1.2 | K2SymbolsBrauer §10.24 | yes | yes | Kato norm for finite extensions |
| §§0.4, 5.1 | SeveriBrauerVarietiesAndMerkurjevSuslin §0.2 | yes (this PR) | yes | SB variety |
| §§0.4, 5.1 | SeveriBrauerVarietiesAndMerkurjevSuslin §0.3 | yes | yes | splitting fields, points |
| §0.4 | SeveriBrauerVarietiesAndMerkurjevSuslin §0.6 | yes | yes | norm hypersurface birational to SB |
| §1.4 | SeveriBrauerVarietiesAndMerkurjevSuslin §1.2 | yes | yes | Galois symbol |
| §§0.1, 1.4 | SeveriBrauerVarietiesAndMerkurjevSuslin §1.3 | yes | yes | norms, specialization |
| §§0.1, 1.4, 4.3, 5.4 | SeveriBrauerVarietiesAndMerkurjevSuslin §1.4 | yes | yes | BK(n,ℓ), ℓ-special (equivalent definition) |
| §§0.4, 5.1 | SeveriBrauerVarietiesAndMerkurjevSuslin §1.5 | yes | yes | {a,b}=0 ⇔ A_ζ(a,b) split |
| §§1.1, 1.2 | SeveriBrauerVarietiesAndMerkurjevSuslin §2.1 | yes | yes | Gersten complex |
| §1.1 | SeveriBrauerVarietiesAndMerkurjevSuslin §2.2 | yes | yes | push-forward, pull-back |
| §§0.3, 1.1, 1.2 | SeveriBrauerVarietiesAndMerkurjevSuslin §2.3 | yes | yes | A₀(X,K₁), norm map, finite type |
| §5.1 (and Check of §0.3) | SeveriBrauerVarietiesAndMerkurjevSuslin §2.5 | yes | yes | N injective, image Nrd |
| §2.1 | AlgebraicCobordismAndDegreeFormulas §3.1 | yes (this PR) | yes | generalized degree formula |
| §§0.2, 2.1, 4.1 | AlgebraicCobordismAndDegreeFormulas §3.2 | yes | yes for d ≥ 1 | s₀ not defined there (C02) |
| §§0.2, 2.1 | AlgebraicCobordismAndDegreeFormulas §3.3 | yes | yes | t_{d,r}, higher degree formula |
| §§0.2, 2.1, 4.1, 5.2 | AlgebraicCobordismAndDegreeFormulas §4.3 | yes | yes | every field of char 0 |
| §1.2 | MotivesAndAlgebraicCycles §4.4 | yes (main) | yes | Z(1) ≃ 𝔾_m[−1] |
| §1.2 | MotivesAndAlgebraicCycles §4.5 | yes | yes | Gersten resolution of HI sheaves |
| §1.2 | MotivesAndAlgebraicCycles §4.17 | yes | yes | M^c, functoriality |
| §1.2 | MotivesAndAlgebraicCycles §4.18 | yes | yes | Borel–Moore homology, localization |
| §1.2 | MotivesAndAlgebraicCycles §4.19 | yes | yes | duality, weight-one kˣ |
| §1.4 | MotivicSteenrodOperations §3.3 | yes (this PR) | yes | linearity over ⊕H^{n,n} up to sign |
| §1.4 | MotivicSteenrodOperations §4.3 | yes | yes | H^{1,1}(Č(X),ℤ) = kˣ |
| §1.2 | NormResidueIsomorphism §0.5 | yes (this PR) | yes | edge closes R01's cycle |
| §1.4 | NormResidueIsomorphism §1.1 | yes | yes | injectivity at p = n+1 under BL(n) |
| §1.4, Conventions | NormResidueIsomorphism §1.6 | yes | yes | BK ⇔ BL |
| §1.4 | NormResidueIsomorphism §3.2 | yes | yes | needs μ_ℓ ⊂ k and point of degree ℓ, both supplied |
| §1.4 | NormResidueIsomorphism §3.3 | yes | yes | — |
| §1.4 | NormResidueIsomorphism §5.2 | yes | yes | φ_V = βP^b, Lemma 5.14 sign |
| §1.4 | NormResidueIsomorphism §6.2 | yes | yes | Lemma 4.16 part, no (R-c) |
| §1.4 | NormResidueIsomorphism §6.4 | yes | yes | λ∘τ = c·S^{ℓ−1}x |
| §§0.4, 1.3, 2.1, 2.3, 3.6, 4.1, 4.3, 5.2 | ResolutionOfSingularitiesCharacteristicZero §5.2 | yes (main) | yes | embedded resolution |
| §§0.4, 4.3, 5.2 | ResolutionOfSingularitiesCharacteristicZero §6.2 | yes | yes | SNC compactification |
| §§4.1, 5.2 | ResolutionOfSingularitiesCharacteristicZero §7.1 | yes | yes | regular-morphism input |
| §§0.4, 1.3, 2.1, 2.3, 3.6 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | non-embedded resolution |
| §§4.1, 5.2 | ResolutionOfSingularitiesCharacteristicZero §7.6 | yes | yes | functoriality, equivariance |
| §2.2 | SchemeAndStackFoundations §1.17 | yes (main) | yes | owns the projective case (R02) |
| §§2.2, 4.3 | SchemeAndStackFoundations §1.26 | yes | yes | affine finite quotients |
| §1.3 | SchemeAndStackFoundations §4.12 | yes | yes | flattening |
| §1.3 | SchemeAndStackFoundations §4.13 | yes | yes | Bertini |
| §§0.2, 2.2, 3.2, 3.4, 3.5 | SchemeAndStackFoundations §5.1 | yes | yes | Chow groups |
| §§0.2, 2.2, 3.2, 3.4, 3.5, 4.1 | SchemeAndStackFoundations §5.3 | yes | yes | c₁ |
| Conventions, §§0.2, 3.1, 3.2, 3.4, 3.5, 4.1 | SchemeAndStackFoundations §5.4 | yes | yes | ℙ(E) of lines, Proj Sym E^∨ |
| §§3.2, 3.4, 3.5 | SchemeAndStackFoundations §5.6 | yes | yes | intersection products |
| §5.2 | AbelianSchemesAndArithmeticModuli §A6.30 | yes (main) | yes | Weil restriction |
| §5.2 | AbelianSchemesAndArithmeticModuli §A6.31 | yes | yes | splitting over Galois extension |

- Downstream use: §5.4 Corollary, the form NormResidueIsomorphism §7.1 consumes; 8 clauses: ℓ-special k → SeveriBrauerVarietiesAndMerkurjevSuslin §1.4; characteristic zero → hypothesis; `BK(<n, ℓ)` → SeveriBrauerVarietiesAndMerkurjevSuslin §1.4; nonzero symbol → K2SymbolsBrauer §5.4 and `TauCeti.MilnorK.symbol`; smooth projective geometrically irreducible X of dimension ℓ^{n−1}−1 → SchemeAndStackFoundations §§5.1–5.4, `AlgebraicGeometry.SmoothOfRelativeDimension`, `TauCeti.AlgebraicGeometry.IsProjective`; k(X) splits → §0.1; ν_{n−1} and maps from ν_i → §§0.2, 4.2 with AlgebraicCobordismAndDegreeFormulas §3.2; exactness → §5.3 with SeveriBrauerVarietiesAndMerkurjevSuslin §2.3. All provided, but through §1.4 (R01).
- Downstream use: §0.3 Rost conditions, consumed by NormResidueIsomorphism §§3.2, 3.3, 6.2, 6.4; 4 clauses: smooth projective X → SchemeAndStackFoundations, Mathlib, Tau Ceti as above; (R-a) → §0.1; (R-b) → §0.2 with AlgebraicCobordismAndDegreeFormulas §3.2 (ν₀ convention, C02); (R-c) → §1.1 with SeveriBrauerVarietiesAndMerkurjevSuslin §2.3. In Lean neither statement can be written at the pins (Galois symbol, s_d and A₀(X, K₁) absent), as the docstring says, apart from C05.
- Source locators checked against the HW text (authors' version of 27 June 2018): about 110, covering every sampled section, among them Def 1.13–1.24, Prop 1.19, 1.25, Lemma 3.13, Prop 3.15, Cor 3.16, Lemmas 7.1–7.6, Prop 7.7, 8.16–8.25, 9.1–9.56, 10.1–10.22, 11.1–11.19, (11.25), 11.26.
- Library declarations opened at the pins: Mathlib `AlgebraicGeometry.Smooth`, `SmoothOfRelativeDimension`, `IsProper`; Tau Ceti `TauCeti.AlgebraicGeometry.IsProjective`, `TauCeti.MilnorK`, `ofUnit`, `ofUnit_injective`, `symbol`, `symbol_append`, `map`, `map_map`, `degree`. Tau Ceti has no Milnor norm and no Galois symbol in degree n.
- Cross-roadmap citations resolved: 50 distinct supplier sections in 9 roadmaps (5 on main at 50e96f1, 4 at this head); all found, and each states what is used.
- Dependency check output: `depcheck: 43 roadmaps, 148 edges, 0 problem(s)`. It does not show the roadmap-level and layer-level cycle of R01.
- Elaboration of `Suggested.lean` (`lake env lean`): only `sorry` warnings, on 9 declarations. The elaborated `#check @name` types match the README statements; no binder lost; nothing changed. One-tactic probe on a copy of the file: two declarations close in two lines (C03); `Phi_succ` is `rfl`.
- Computations: HW Lemma 10.7's coefficient for ℓ ∈ {2, 3, 5, 7}, m ≤ 3; the k-tower degree for ℓ = 2, 3 under both Chow-ring sign conventions.
- Overlap check: read LogicAndDefinabilityInNumberTheoryPartII, QuadraticFormInvariantsPartII, MotivesAndAlgebraicCycles and LogCalabiYauPairs; nothing shared with them (MotivesAndAlgebraicCycles is a cited supplier). Finite quotients and symmetric powers are shared with MotivicSteenrodOperations §5.1 and SchemeAndStackFoundations §1.17, with the owner to be settled (R02). Norm varieties, Rost varieties, Rost's chain lemma and the norm principle are owned only here. Ownership was checked against the open pull requests through the index of 2026-12-18.

Source independence: 26 passages compared with 2 sources (the HW book and HW's 2009 chain-lemma notes); none shared beyond definitions the mathematics forces. Largest share: HW, 100 of 101 locators (MVW 1). Contents compared with HW: Layers 2–5 run through HW §8.4 to Chapter 11, in an order the needs lines force (2.2–2.3→3.6, 3.5–3.6→4.1, 4.1→5.1, 1.4→4.3). Scopes are the units the targets need; the exceptions are §1.4's placement (R01) and four headings (N02).

Research link: The headline targets (Rost's chain lemma, the norm principle, existence of norm varieties and that they are Rost varieties) are the steps of Rost and Voevodsky's proof of the Bloch–Kato conjecture: Voevodsky (2011), Suslin–Joukhovitski (2006), Haesemeyer–Weibel (2019) Chapters 9–11. This rests on the README's references and on HW Chapters 1 and 9–11, which I read.

Scope: mainstream mathematics — headlines stated in Haesemeyer–Weibel, The Norm Residue Theorem in Motivic Cohomology, Annals of Mathematics Studies, Princeton University Press 2019 (verified on the publisher's page); Suslin–Joukhovitski, J. Pure Appl. Algebra 206 (2006), and Voevodsky, Ann. of Math. 174 (2011), as the README cites them. No cited author matches kim-em.

## Not verifiable

- Mazza–Voevodsky–Weibel, Theorem 24.11 (§1.2): the sources service found no legal copy; not opened.
- Suslin–Joukhovitski (2006), Rost's 1998 preprints and ICM 2002 paper, Voevodsky (2011): listed in the References without locators; not opened.

Automatic checks set aside as false positives: the TeX-syntax scan flagged lines 517–519, 921–922, 1040, 1292 and 1300–1301, which lie inside code spans that run across a line break. CommonMark allows this, so they render as code. Only the two headings at lines 1078 and 1134 are real (N01).

## Source issues

- **Error** in HW at Proposition 9.15, p. 120: the source says y·λ_r^{r(ℓ−1)} ≡ y·ζ₁⋯ζ_r and that the k-tower degree of λ_ℓ^{ℓ²−ℓ} is ≡ 1; it should be (−1)^r·y·ζ₁⋯ζ_r and ≡ −1 (its own proof ends with the sign; ℓ = 3 gives 4736); affects nothing.
- **Error** in HW at Theorem 9.42, p. 131, and Theorem 9.43, p. 132: the source says each step of the tower preserves deg c₁(J_i)^{dim S_i} mod ℓ, so it is −1 for all i < n; each step multiplies it by (−1)^ℓ ≡ −1 (Lemma 9.33(c) on ℓ factors), so it is (−1)^{n−i}; affects nothing.
- **Misprint** in HW at §9.2, p. 119: the source says the Chow ring of ℙ(O ⊕ L) has relation z² + λz = 0 for z = c₁(O(−1)) on the bundle of lines; it should be z² = λz; affects nothing.
- **Misprint** in HW at §9.2 before Definition 9.16, p. 120: the source sets φ₋₁(t) = a₂t^ℓ and φ₀(t) = a₁t^ℓ; Proposition 9.17(2) at r = 0 needs φ₋₁ = a₁t^ℓ and φ₀ = a₂t^ℓ; affects a stated result (its sign for odd ℓ).
- **Gap** in HW at Proposition 7.7, p. 98: the source states it for any norm variety, but the proof invokes Corollary 3.16, which assumes ν_i-varieties mapping to X; it should assume (R-b); affects the proof.
- **Gap** in HW at Proposition 7.7, proof, p. 98: the source credits injectivity of H^{n+1,n}(𝔛, ℤ/ℓ) → H^{n+1}_ét to BL(n−1) and Lemma 3.13, which concerns bidegree (n, n−1); it needs a justification in bidegree (n+1, n); affects the proof.
- **Error** in HW at Lemma 10.3(i), p. 140: the source says X_{k′} is also a norm variety over k when [k′ : k] is prime to ℓ; this needs k′/k separable (Example 10.1.2); affects a stated result.
- **Error** in HW at Theorem 11.3, proof, p. 152: the source says the subfield k(λ) of D has degree ℓ; this fails for λ ∈ k, and any maximal subfield containing λ should be taken; affects the proof.
- **Error** in HW at Definition 11.16, p. 157: the source cuts Y out by N(α) = t^ℓw, which contains the locus t = 0, N_A(b₀) = 0 of dimension ℓ^{n+1}+ℓ−2, so dim Y = ℓ^{n+1} fails for ℓ ≥ 3; Y should be the closure of the locus t ≠ 0; affects the proof.

## For the human reviewers

- none
