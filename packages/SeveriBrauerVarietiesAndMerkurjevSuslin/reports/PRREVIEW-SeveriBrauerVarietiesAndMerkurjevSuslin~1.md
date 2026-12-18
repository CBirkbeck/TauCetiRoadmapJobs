# Review of SeveriBrauerVarietiesAndMerkurjevSuslin (pull request #7211 at 30b2650)
**Verdict:** needs changes

**Summary.** Changes are needed. The reduced norm criterion of §3.4 takes its key exact sequence from NormResidueIsomorphism, which is itself built on this roadmap, so the two roadmaps supply each other. Merkurjev–Suslin's own Theorem 15.6 gives that sequence from §§3.1 and 3.2, so the cycle can be removed inside this roadmap. Three other findings block. §1.3's residue isomorphism relies on the Hochschild–Serre spectral sequence and the structure of inertia, and no cited supplier provides them. §1.5 and `Suggested.lean` restate the symbol algebra and the Brauer symbol, which the pinned Tau Ceti already proves. Two Checks are false for purely inseparable extensions. There are also five small corrections and one format note. For a human there is only the note that Gille–Szamuely, the main source, could not be read.

## R01 (P1) — §3.4 rests on NormResidueIsomorphism, which is built on this roadmap, so the two roadmaps supply each other

As planned, §3.4 cannot be built in any merge order. Its step 2 waits on NormResidueIsomorphism §§1.6 and 2.2. Those sections need that roadmap's motivic Layers 0–1, and NormResidueIsomorphism cites §§1.1–1.4 and 3.2 here.

Step 2 of §3.4 (lines 1316–1324) takes the exactness of `H²(K, ℤ/ℓ) → H²(k, ℤ/ℓ) → H³(k, ℤ/ℓ)` "of NormResidueIsomorphism §2.2 in degree two … whose hypothesis is §3.2 by NormResidueIsomorphism §1.6". Its *Needs:* line (1363–1365) and the contract "From NormResidueIsomorphism" (1514–1520) say the same. NormResidueIsomorphism §2.2 is Haesemeyer–Weibel Theorem 3.6, which assumes BL(n) (Hae19 line 1996, printed p. 47). NormResidueIsomorphism §1.6 obtains BL(2) from §3.2 through Haesemeyer–Weibel Theorem 2.37 and its Layers 0–1. Its *Needs:* lines in turn cite §§1.2, 1.3 and 1.4 here, and its contract "From SeveriBrauerVarietiesAndMerkurjevSuslin" lists §§0.4, 1.1–1.4 and 3.2. The dependency check reports no problem only because NormResidueIsomorphism is neither on main nor in the merge order.

The smallest repair stays inside this roadmap. Merkurjev–Suslin prove the degree-two sequence directly, as their Theorem 15.6 (Mer82 line 1259, printed p. 1040). For a cyclic extension of prime degree p prime to the characteristic, its middle part is `H²(E, μ_p^{⊗2}) → H²(F, μ_p^{⊗2}) → H³(F, μ_p^{⊗2})`, by corestriction and cup product with the class of E. Their §15 derives it from Hilbert 90 for K₂ and the main theorem. To make the change:

- State Theorem 15.6 as a new section of Layer 3 with *Needs:* §§3.1, 3.2 and ProfiniteCohomology §§10.3–10.5 and Layer 12.
- Cite that section in step 2 of §3.4 in place of NormResidueIsomorphism §§1.6 and 2.2.
- Delete the "From NormResidueIsomorphism" contract and the clause on NormResidueIsomorphism §2.2 in Downstream consumers.

The alternative is to move §3.4 to NormResidueIsomorphism, or to a Part II after it.

## R02 (P2) — The Galois residue of §1.3 relies on the Hochschild–Serre spectral sequence and the structure of inertia, and no cited supplier provides them

Several later sections rest on an input nobody owns:

- the decomposition `H^n(K̂, ℤ/m(j)) ≅ H^n(κ, ℤ/m(j)) ⊕ H^{n-1}(κ, ℤ/m(j-1))`, for every n;
- the Galois residue and specialization defined from it;
- statement 8 of §1.4;
- the specialization step 4 of §3.2.

The proof sketch (lines 573–575) names three inputs: the tame quotient of inertia, the vanishing of the cohomology of wild inertia in orders prime to p, and the Hochschild–Serre sequence. The *Needs:* line (614–616) cites only K2SymbolsBrauer, ProfiniteCohomology §§9.6 and 10.3–10.5 with Layer 12, and Mathlib's inertia groups. ProfiniteCohomology lists the Hochschild–Serre spectral sequence as out of scope ("Layer 5 builds the five-term exact sequence directly from cochains and stops there"). The five-term sequence does not give the decomposition in degree n ≥ 2. Neither pinned library has the spectral sequence: Mathlib's `RepresentationTheory/Homological/GroupCohomology/Basic.lean` lists it as future work.

Cite ArithmeticGaloisDuality §R02.2.1 (the Hochschild–Serre spectral sequence for a closed normal subgroup of a profinite group, on main). Also cite EtaleCohomologyFoundations §F.3a (Henselian traits, inertia and the tame character) for the inertia inputs, or state the inertia computation here as a target. Then add both to the *Needs:* line and to the supplier contracts.

## R03 (P2) — §1.5 plans results the pinned Tau Ceti already proves, and `Suggested.lean` declares a second copy of Tau Ceti's symbol algebra

As written, an implementer would rebuild things the library has: the cyclic symbol algebra, the Brauer symbol `β_ζ`, and the identity `[A_ζ(a,b)] = β_ζ{a,b}` with its root-change formula. The headline would also be stated on a private carrier. At the Tau Ceti pin:

- `TauCeti.SymbolAlgebra n ζ a b` (`Algebra/SymbolAlgebra/Basic.lean`) is the `RingQuot` of `FreeAlgebra R (Fin 2)` by `x^n = a`, `y^n = b` and `y * x = ζ • (x * y)`. This is the presentation that `SymbolRel` and `SymbolAlgebra` restate in `Suggested.lean`, whose docstring says it was restated "so that this file stands alone".
- `TauCeti.ClassFieldTheory.brauerGroupEquivBr_brauerClass` (`NumberTheory/ClassFieldTheory/Brauer/Kummer/SymbolAlgebra.lean`) proves the first bullet of §1.5 in the same order of the cup, by the carry-cocycle computation that §1.5 sketches.
- `brauerSymbol`, `brauerSymbolMod` (`K₂(K)/n → Br K`), `isSteinbergPairing_kummerBrauerClass` and `brauerSymbol_pow_eq_nsmul` (`…/Brauer/Kummer/Symbol.lean`) give `β_ζ`, its bimultiplicativity and Steinberg relation, and the root-change bullet.
- `TauCeti.MilnorK.degreeTwoEquiv` identifies `MilnorK.degree K 2` with the symbol group on which those maps live.

The "From Tau Ceti" contract names none of these. K2SymbolsBrauerPartII §§1.4, 1.5 and 2.4, on main, state the same three results; the scope section here acknowledges this (lines 1419–1423).

The same holds, in smaller measure, for three items:

- the degree-two Steinberg relation that §1.2 asks to prove, which is `TauCeti.explicitCup11_kummerMap_eq_zero_of_add_eq_one`, in the file the *Needs:* line of §1.2 already names;
- the reduced trace and "algebra trace = n·Trd" of §0.7, which are `TauCeti.Algebra.reducedTrace` and `trace_mulLeft_eq_deg_mul_reducedTrace`;
- `K₁(M_r(A)) ≅ K₁(A)` and `K₁(D) ≅ D^×/[D^×, D^×]` of §0.7, which AlgebraicKTheory §2.3 states.

The repair:

- Cite these in §§0.7, 1.2 and 1.5 and in the supplier contracts. In §1.5, keep only what the library lacks, namely the norm criterion for splitting and the comparison of `β_ζ` with `h²` through `c_ζ`.
- In `Suggested.lean`, drop `SymbolRel` and `SymbolAlgebra` and import `TauCeti.NumberTheory.ClassFieldTheory.Brauer.Kummer.Symbol`. State the theorem as below; this statement elaborates at the pins.
- For the closure statement, use `TauCeti.SymbolAlgebra.brauerClass`.

```lean
example {K : Type u} [Field K] {n : ℕ} [NeZero n] (hn : 2 ≤ n) (ζ : K)
    (hζ : IsPrimitiveRoot ζ n) :
    Function.Injective (TauCeti.ClassFieldTheory.brauerSymbolMod ζ hζ) ∧
      ∀ β : TauCeti.Br K, n • β = 0 ↔ β ∈ (TauCeti.ClassFieldTheory.brauerSymbolMod ζ hζ).range := by
  sorry
```

## R04 (P2) — Two Checks claim the field norm of a nontrivial finite extension is never injective; for a purely inseparable extension it is

A reader is told that injectivity of the norm map on `Spec K` forces `K = k`. That is false in characteristic p, a case that §2.5 explicitly admits ("no hypothesis on the characteristic"). The Check of §2.3 (lines 972–973) says the norm is "injective only for `K = k`". The Check of §2.5 (lines 1102–1103) says that for K of degree p the norm "is not injective".

Counterexample: for `K = 𝔽_p(t^{1/p})` over `k = 𝔽_p(t)`, the norm is `x ↦ x^p`, which is injective because Frobenius is. So `N : A₀(Spec K, K₁) = K^× → k^×` is injective with `K ≠ k`. Restrict both Checks to K separable over k. For a separable `K ≠ k` the norm-one group is nontrivial: it contains `σ(y)/y` in the cyclic case and rational points of the norm-one torus otherwise.

## C01 — The sign comparison at the end of the residue paragraph of §1.3 writes the wrong formula

Lines 595–597 speak of "a residue normalized by `Inf(x) ∪ κ_m(π) ↦ x` with the uniformizer in the first factor". The displayed formula has the uniformizer last: it is the normalization just defined, so as printed the sentence says a residue differs from itself by `(-1)^{n-1}`. Write `κ_m(π) ∪ Inf(x) ↦ x`. Since `κ_m(π) ∪ Inf(x) = (-1)^{n-1} Inf(x) ∪ κ_m(π)`, the stated sign is then right.

## C02 — The quadratic form in the Check of §0.1 is not the Albert form of the algebra named

Lines 140–143 justify the claim with `⟨1, 1, 1, -s, -t, st⟩`, a form of determinant 1, so it is the Albert form of no biquaternion algebra. The Albert form of `(-1,-1) ⊗ (s,t)` is `⟨-1, -1, -1, -s, -t, st⟩`, similar to `⟨1, 1, 1, s, t, -st⟩`, of determinant −1. That form is also anisotropic over `ℝ((s))((t))`: by Springer's theorem its residue forms `⟨1, 1, 1, s⟩` and `⟨1, -s⟩` over `ℝ((s))` are anisotropic. The conclusion stands; replace the form.

## C03 — The locator for the birationality of X and the norm hypersurface in §0.6 points at a lemma that states something else

Line 334 cites Haesemeyer–Weibel Lemma 1.15 for "X is birational to Z". That lemma states that the Severi–Brauer variety of a symbol splits the symbol, which is the third bullet of §0.6. The birationality is asserted in its proof (Hae19 lines 628–633, printed p. 14). Write "proof of Lemma 1.15", or move the locator to the third bullet.

## C04 — The third Check of §2.5 needs "nonarchimedean"

Line 1099 says the reduced norm of a division algebra of degree p over "a local field" is surjective. For ℍ over ℝ its image is `ℝ_{>0}`, as the first Check of the same section uses. Write "nonarchimedean local field", as §3.4 does.

## C05 — Downstream consumers omits two roadmaps that this pull request makes cite this one

The paragraph at lines 1384–1392 does not list two consumers:

- K2SymbolsBrauerPartII, whose §§5.0b, 5.0c, 5.1 and 5.2 use §3.2 and whose §5.2 also uses §1.6. The scope section says so at lines 1408–1410.
- LogicAndDefinabilityInNumberTheoryPartII, which uses §§1.5 and 3.4 (its README, line 549).

Add both.

## N01 — A few sentences say that the plan follows a source

The summary ("The main source is Gille–Szamuely, Chapters 2 and 4 to 8"), §1.6 ("The proof follows Gille–Szamuely, §7.6") and §3.2 ("The proof follows Gille–Szamuely, §§8.5 and 8.6") say that the plan follows a source. Each step already carries its locator, so these sentences can go, or name the route by its locator alone.

## Questions for the author

- Step 4 of §1.6 attributes to Gille–Szamuely, Facts 7.6.10, the following fact: a global character χ with `χ ∪ κ(a_i) = α_i` for all i exists whenever such characters exist locally at every place. Is it stated there in this form? Which supplier section, or which argument in §1.6, provides it? ArithmeticGaloisDuality §§R02.4.3, R02.4.5b and R02.4.6 give Poitou–Tate duality and Grunwald–Wang but not this statement. I could not read Gille–Szamuely legally.

## Verified sound

| statement | instances tried | values computed (README / check) | result | change |
|---|---|---|---|---|
| 0.1 `δ_n = -ι([A])` | crossed product, `b_σ(u_τ) = u_τ u_σ⁻¹` | `b_σ σ(b_τ) b_{στ}⁻¹` = right multiplication by `f(σ,τ)⁻¹`; README same | holds | none |
| 0.1 Check over `ℝ((s))((t))` | Albert form of `(-1,-1)⊗(s,t)` | Albert `⟨1,1,1,s,t,-st⟩`, det −1; README form det +1; both anisotropic by Springer | conclusion true, form wrong | C02 |
| 0.2 `SB_d(A)` has a point iff `ind ∣ d` | `A = M_2(D)`, D quaternion | ideal "second row zero": dim 8 = 4·2, point of `SB_2`; `SB(A)` needs dim 4, none | holds | none |
| 0.3 Châtelet; ind = gcd of point degrees | conic `x²+y²+z²=0`/ℝ; invariant 1/n over `ℚ_p` | degrees all 2, `ind ℍ = 2`; minimal degree n on unramified extension | holds | none |
| 0.4 `Pic X = eℤ`, `N+1 = C(n+e-1, n-1)` | conic (n=e=2); degree 4, period 2 | `C(3,1) = 3`; Pic `2ℤ`, point degrees in `4ℤ` | holds | none |
| 0.6 `(K,σ,b)` = `A_ζ(a,b)` | `σα = ζα`; `𝔽₇((t))`, a = 3 | `yα = ζαy` matches `YX = ζXY`; cubes of `𝔽₇^×` are {1,6}, so 3 is a non-cube; t not a norm | holds | none |
| 0.6 X birational to Z | Hae19 Lemma 1.15 | lemma states splitting; birationality in proof (Hae19 l.632) | locator misplaced | C03 |
| 0.7 Wang, prime degree | separable L, Sylow fixed field E; purely inseparable L | `[E:k]` prime to p, LE/E cyclic; `a^{[E:k]}`, `a^p` trivial; `a^p = 1 ⇒ a = 1` | holds | none |
| 0.7 Checks | ℍ; `(a,b)`; `ℚ_p` | `Nrd = t²-ax²-by²+abz²`; `N_{A|k} = Nrd^n`, image n-th powers | holds | R03 |
| 1.1 injection `ℤ/m(j) → ℤ/m'(j)` | j = 2, `m ∣ m'` | `ι∘π = m'/m` well defined since `(m'/m)·ker π = 0`; sequence exact | holds | none |
| 1.1 Check over `𝔽_q` | `H¹(𝔽_q, ℤ/m(j))`, j ≥ 0 | coinvariants of `q^j`: order `gcd(m, q^j-1)` | holds | none |
| 1.2 Steinberg route | `x^m - a = ∏ f_i` | `1-a = ∏ f_i(1) = ∏ N(1-α_i)`; `Res κ(a) = mκ(α_i) = 0` | holds | R03 |
| 1.2 naturality in m | n = 1, `m ∣ m'` | `(gα'/α')^{m'/m} = κ_m(a)`; `κ_{m'}(a^{m'/m})` = included `κ_m(a)` | holds | none |
| 1.2 Check ℚ, a = 2 | `N(1+√2)` | `1-2 = -1`, so `(2,-1)` split | holds | none |
| 1.3 `∂`, `s_π` | `s_π(Inf y)`; `ℚ_5`, π = 5, 10 | `κ(-π) = κ(-1)+κ(π)` gives y; `λ_{10}{5} = {1/2} = {3}`, non-square | holds | none |
| 1.3 first-factor sign sentence | `κ(π)∪Inf(x)` vs `Inf(x)∪κ(π)` | differ by `(-1)^{n-1}`; printed formula is the uniformizer-last one | slip | C01 |
| 1.3 residue decomposition | its inputs | Hochschild–Serre, tame/wild inertia; ProfiniteCohomology excludes HS; no supplier | unowned | R02 |
| 1.3 Check `𝔽₂(s)/𝔽₂(t)`, m = 3 | `N(s) = s² = t` | `Res κ₃(t) = 2κ₃(s)`; q = 2 formula | holds | none |
| 1.4 statement 2, injectivity | `m = p^r`, `μ_p ⊂ k` | `x = px'`; `δ(h(w)∪ω) = ±h{w̃,ω}`; `p{w̃,ω} = {w̃,ω^p} = 0` | holds | none |
| 1.4 Check, local field | `K^M_2(K)/m`, `H²(K, μ_m^{⊗2})` | `κ^×/m` and `H¹(𝔽_q, μ_m)`: both order `gcd(m, q-1)` | holds | none |
| 1.5 `β_ζ{a,b} = [A_ζ(a,b)]` | cochain `f(g) = γ^{i(g)}` | `df = d·ζ^{j(g)i(h)}`; `(κ(b)∪κ(a))(g,h) = ζ^{j(g)i(h)}`; `[d] = c_ζ(κ(a)∪κ(b))` | true; proved at the pin | R03 |
| 1.5 Check, `p ≡ 2 mod 3` | `H²(ℚ_p, μ_3^{⊗2})` | `≅ H¹(𝔽_p, μ_3)`, order `gcd(3, p-1) = 1`; `Br[3] = ℤ/3` | holds | none |
| 1.6 Checks over ℚ | Hilbert symbols | `(-1,-2)_2 = (-1,-2)_∞ = -1`; `(2,3)_2 = (2,3)_3 = -1`; `-3 ≡ 5 mod 8` | holds | none |
| 2.1 `A_i(X, K^M_{-i}) = CH_i` | degrees of terms | `K^M_1` at `X_(i+1)`, ℤ at `X_(i)`, 0 at `X_(i-1)` | holds | none |
| 2.2 projective space | `A_{d-1}(ℙ^d, K^M_{2-d})` | `≅ K^M_1(k)`; c on a hypersurface of degree e gives `c^e` | holds | none |
| 2.3 Check `X = Spec K` | `𝔽_p(t^{1/p})/𝔽_p(t)` | `N(x) = x^p`, injective; README: "injective only for K = k" | false | R04 |
| 2.4 `K_1(X)`, prime degree | j = 0, …, p−1 | `k^× ⊕ Nrd(A^×)^{p-1}`; `Nrd(D_j) = Nrd(A)` (same degree-p splitting fields) | holds | none |
| 2.5 image ⊂ `Nrd(A^×)` | coefficient of `h^i`, i ≥ 1 | only `x_j` with j ≥ i ≥ 1 occur; `x_0` absent | holds | none |
| 2.5 Check `Spec K`, degree p | char p, K purely inseparable | `N(x) = x^p` injective; README: "not injective" | false | R04 |
| 2.5 Check, local field | ℍ over ℝ | `Nrd` image `ℝ_{>0} ≠ ℝ^×` | true only nonarchimedean | C04 |
| 3.1 special case | inverse `{a,b} ↦ {c,b}`, `Nc = a` | `N{c,b} = {a,b}`; choice of c changes it by `(σ-1){y,b}` | holds | none |
| 3.1 Check ℂ/ℝ | `K_2(ℝ) = ℤ/2 ⊕ D` | `N∘i = 2` on uniquely divisible D, image D; `{-1,-1}` not a norm | holds | none |
| 3.2 MS (headline) | ℝ, m = 2; ℚ, m = 2; local field | ℤ/2 both; `ℤ/2 ⊕ ⊕_{p odd} ℤ/2` both; `gcd(m, q-1)` both | holds | none |
| 3.2 step 5 induction | `a_r` a p-th power or not | K = k: r−1 symbols mod p; else step 4 gives `{a_r, b}` | holds | none |
| Lean `merkurjevSuslin_symbolAlgebra` | `A_ζ` vs `A_{ζ⁻¹}`; uniqueness | ∃h true for either sign (both Steinberg); h unique by symbol generation | holds | R03 |
| Lean `brauer_torsion_mem_closure_symbolAlgebra` | from the previous | image of h generated by values on symbols | holds, not one tactic | none |
| Lean `milnorK_two_torsion_eq_symbol` | ℝ, m = 2 | `₂K₂(ℝ) = {0, {-1,-1}}`; `{-1,b}` gives these for b < 0, b > 0 | holds | none |
| Lean `milnorK_two_no_char_torsion` | `𝔽_p(t)` | `K₂ = ⊕ κ(P)^×`, orders `p^r - 1` prime to p | holds | none |
| 3.4 criterion | ℍ, c = −1; `(a,b)` | −1 not a sum of four squares, `h³{-1,-1,-1} ≠ 0`; `c ∈ D⟨⟨a,b⟩⟩` iff `⟨⟨a,b,c⟩⟩` hyperbolic | holds | R01 (route) |
| 3.4 step 3 | `div y = (σ-1)E`, `ℓ ∣ deg E` | `Ĥ⁻¹` of permutation module 0; `yg/σ(g) = w`, `b = N(w)`, contradiction | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SemisimpleAlgebras §§5.1, 6.1, 6.2, 6.3 | yes | yes | Skolem–Noether, Brauer group, splitting, index |
| 0.1 | ProfiniteCohomology §§9.5, 10.1 | yes | yes | Hilbert 90, colimit |
| 0.1 | SchemeAndStackFoundations §§0.3, 0.11, 1.1, 1.24, 2.3 | yes | yes | Proj, descent, Galois descent, torsors |
| 0.2 | SemisimpleAlgebras §§4.1, 4.2, 6.2, 6.3 | yes | yes | |
| 0.2 | SchemeAndStackFoundations §§0.3, 4.14 | yes | yes | §4.14 builds Grassmannians |
| 0.3 | SemisimpleAlgebras §§4.2, 6.2, 6.3 | yes | yes | |
| 0.4 | SchemeAndStackFoundations §§1.1, 3.4 | yes | yes | Picard groups |
| 0.4 | ProfiniteCohomology §§9.5, 10.3 | yes | yes | long exact sequence suffices for the transgression |
| 0.5 | SemisimpleAlgebras §§4.2, 6.1, 6.3 | yes | yes | |
| 0.5 | SchemeAndStackFoundations §4.14 | yes | yes | |
| 0.6 | SemisimpleAlgebras §§4.2, 6.2 | yes | yes | |
| 0.6 | K2SymbolsBrauerPartII §§2.1, 2.2 | yes | yes | also `TauCeti.SymbolAlgebra` (R03) |
| 0.6 | ProfiniteCohomology §9.5; SchemeAndStackFoundations §0.11 | yes | yes | |
| 0.7 | SemisimpleAlgebras §§4.1, 4.2, 5.1, 6.2 | yes | yes | |
| 0.7 | GeneralAlgebraicKTheory §3.2 | yes | yes | K₁ Morita and Dieudonné are AlgebraicKTheory §2.3 (R03) |
| 0.7 | ProfiniteCohomology §9.5 | yes | yes | |
| 1.1 | ProfiniteCohomology §§9.3, 9.7, 10.1–10.5, Layer 12 | yes | yes | |
| 1.1 | K2SymbolsBrauerPartII §§1.2, 1.3 | yes | yes | `c_ζ(ζ^i⊗ζ^j) = ζ^{ij}` matches |
| 1.1 | EtaleCohomologyFoundations §F.0.3 | yes | yes | |
| 1.2 | K2SymbolsBrauer §§5.4, 5.6, 5.8, 5.10 | yes | yes | |
| 1.2 | ProfiniteCohomology §§9.5, 9.6, 9.7, 10.5, Layer 12 | yes | yes | |
| 1.3 | K2SymbolsBrauer §§9.11, 9.15, 9.16, 10.5, 10.10, 10.24 | yes | yes | uniformizer last; `λ_t` formula identical |
| 1.3 | ProfiniteCohomology §§9.6, 10.3, 10.4, 10.5, Layer 12 | yes | no | Hochschild–Serre out of its scope (R02) |
| 1.4 | K2SymbolsBrauer §§9.11, 9.17, 10.5, 10.24 | yes | yes | §9.17 rigidity mod q prime to char k |
| 1.4 | ProfiniteCohomology §§10.2, 10.3, 10.5 | yes | yes | |
| 1.5 | K2SymbolsBrauerPartII §§1.2, 1.3, 2.1, 2.2, 2.3 | yes | yes | its §§1.4, 2.4 restate §1.5 (R03) |
| 1.5 | SemisimpleAlgebras §§6.1, 6.2; ProfiniteCohomology §§9.5, 9.6 | yes | yes | |
| 1.6 | ClassFieldTheory §10.1 | yes | yes | invariants, injectivity, sum formula |
| 1.6 | ArithmeticGaloisDuality §§R02.4.3, R02.4.5b, R02.4.6 | yes | partly | global-character fact: question |
| 1.6 | K2SymbolsBrauer §§5.4, 10.24 | yes | yes | |
| 2.1 | K2SymbolsBrauer §§5.4, 7.2, 9.11, 9.13, 9.18, 10.10, 10.24, 10.27, 10.29, 11.6, 11.7 | yes | yes | §10.27 needs finite normalization, available |
| 2.1 | SchemeKTheoryOperations §§4.5, 4.6 | yes | yes | coniveau, Gersten exactness |
| 2.1 | SchemeAndStackFoundations §5.1 | yes | yes | |
| 2.2 | K2SymbolsBrauer §§9.18, 10.5, 10.24, 10.25, 10.27, 10.29 | yes | yes | |
| 2.2 | SchemeAndStackFoundations §§0.3, 5.1 | yes | yes | |
| 2.3 | K2SymbolsBrauer §§9.5, 10.24, 10.29; SchemeAndStackFoundations §5.1 | yes | yes | |
| 2.4 | SchemeKTheoryOperations §§2.1, 5.5 | yes | yes | |
| 2.4 | GeneralAlgebraicKTheory §§2.5, 3.2, 7.7 | yes | yes | |
| 2.4 | SemisimpleAlgebras §§4.1, 6.1 | yes | yes | |
| 2.5 | SchemeKTheoryOperations §§4.5, 4.6, 5.5 | yes | yes | |
| 2.5 | GeneralAlgebraicKTheory §7.7 | yes | yes | |
| 2.5 | K2SymbolsBrauer §§7.2, 11.6, 11.7 | yes | yes | |
| 3.1 | K2SymbolsBrauer §§5.2, 5.4, 9.11, 10.5, 10.24, 10.27; ProfiniteCohomology §9.5 | yes | yes | |
| 3.2 | K2SymbolsBrauer §§5.2, 5.4, 9.11, 9.17, 10.5, 10.24; ProfiniteCohomology §§10.3, 10.5 | yes | yes | |
| 3.3 | K2SymbolsBrauer §§5.4, 9.11, 10.24; K2SymbolsBrauerPartII §§2.1, 2.2; SemisimpleAlgebras §6.1 | yes | yes | |
| 3.4 | NormResidueIsomorphism §§1.6, 2.2 | yes | yes, under BL(2) | consumer of this roadmap (R01) |
| 3.4 | K2SymbolsBrauer §§5.4, 9.11, 10.24, 10.25; ProfiniteCohomology §§10.3–10.5, Layer 12 | yes | yes | |

- Downstream use: Merkurjev–Suslin for every field (Summary, §3.2; consumed by KTheoryFiniteLocalFields, K2SymbolsBrauerPartII Layer 5, NormResidueIsomorphism §1.6), 6 clauses: field k with m invertible → Mathlib; `K^M_2(k)` → Tau Ceti `MilnorK.degree`, K2SymbolsBrauer §5.4; `μ_m^{⊗2}` → §1.1; `H²(k, −)` → ProfiniteCohomology §10.1; `h²` → §1.2; bijectivity → §3.2 via §§1.4, 1.6, 3.1, with §1.3's inertia input unowned (R02). Root-of-unity form written against `brauerSymbolMod` and elaborated (R03).
- Downstream use: reduced norm criterion (§3.4; consumed by LogicAndDefinabilityInNumberTheoryPartII), 5 clauses: `Nrd` → §0.7; `[A] ∈ H²(k, μ_ℓ)` → §1.5 and Tau Ceti `BrauerTorsion.lean`; `κ_ℓ(c)` → `TauCeti.kummerMapCanonical`; cup into `H³(k, μ_ℓ^{⊗2})` → ProfiniteCohomology Layer 12 and §1.1; degree-two cyclic sequence → NormResidueIsomorphism §2.2, a consumer (R01). Not statable at the pins (no reduced norm; Tau Ceti has `reducedTrace` only), as the docstring says.
- Downstream use: injective norm map for the Severi–Brauer variety of a symbol (§2.5; consumed by NormVarietiesAndRostVarieties), 5 clauses: `SB(A)` → §0.2 with SchemeAndStackFoundations §4.14; `A₀(X, K₁)` and `N_{X|k}` → §2.3; injectivity of pull-back → §2.5 via §2.4, SchemeKTheoryOperations §§4.5, 4.6, 5.5; Wang → §0.7; splitting of `{a,b}` → §0.6. Not statable (no Severi–Brauer varieties), as the docstring says.
- Source locators checked against the text: 8 (Hae19 Lemma 1.3, Definition 1.9, Lemma 1.15, Propositions 1.19 and 1.25, Theorem 3.6; Mer82 Theorems 12.2 and 15.6). All hold, except the misplaced locator of C03.
- Library declarations opened at the pins: 13. Tau Ceti: `SymbolAlgebra`, `SymbolAlgebra.brauerClass`, `ClassFieldTheory.brauerGroupEquivBr_brauerClass`, `brauerSymbol`, `brauerSymbolMod`, `brauerSymbol_pow_eq_nsmul`, `MilnorK.degreeTwoEquiv`, `explicitCup11_kummerMap_eq_zero_of_add_eq_one`, `Algebra.reducedTrace`, `kummerMapCanonical`, `KummerCoeff`, `BrauerGroup.instCommGroup`. Mathlib: Hochschild–Serre listed as future work in `GroupCohomology/Basic.lean`.
- Cross-roadmap citations resolved: 47 rows, about 120 section ids, every one found, on main or at this head.
- Dependency check output: `depcheck: 43 roadmaps, 151 edges, 0 problem(s)`. It does not place NormResidueIsomorphism, which is neither on main nor in the merge order (R01).
- Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else. `#check @` of all six declarations: every binder is present and matches the README. One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`, `aesop`): none of the four theorems closes.
- Overlap check: read K2SymbolsBrauerPartII, K2SymbolsBrauer, KTheoryFiniteLocalFields, LocalExplicitReciprocity and HigherLocalClassFieldTheoryKato, plus NormResidueIsomorphism and NormVarietiesAndRostVarieties of this pull request. What they share with this roadmap:
  - The cyclic symbol algebra and `[A_ζ(a,b)] = β_ζ{a,b}` are owned by K2SymbolsBrauerPartII §§1.4, 2.1–2.4 and proved in Tau Ceti (R03).
  - The degree-two Galois symbol and its bijectivity were owned on main by KTheoryFiniteLocalFields §3.0a; this pull request hands them to §§1.2 and 3.2 here.
  - Milnor residues and norms are owned by K2SymbolsBrauer and cited.
  - LocalExplicitReciprocity and HigherLocalClassFieldTheoryKato share nothing.
  - Searching the open heads and main for Severi–Brauer varieties, SK₁/Wang, reduced norm and Gersten complex found no other owner.

Source independence: 11 passages compared with 2 sources (Hae19, Mer82); none shared beyond forced wording (the presentation of §2.3 shares about 12 words with Hae19 Proposition 1.19). Largest share: Gille–Szamuely, about 100 of 110 locators. Contents compared with Gille–Szamuely at chapter level only (the publisher lists no sections): independent. Layer 0 merges parts of its Chapters 2, 4 and 5; Layer 1 draws on Chapters 4, 6 and 7 and on Hae19 Chapter 1; Layers 2–3 split Chapter 8 and add Hae19 §1.3 and Mer82 §§12, 15 material. Their order is forced by the *Needs:* lines of §§2.2, 2.5, 3.1 and 3.2.

Research link: §§0.6, 2.3 and 2.5 make the Severi–Brauer variety of a symbol the degree-two Rost variety, the base case of the Voevodsky–Rost proof of the norm residue theorem (Haesemeyer–Weibel 2019, Proposition 1.25). §3.2 is Merkurjev–Suslin 1982, Theorem 11.5. This rests on the README and on Hae19 and Mer82, which I read.

Scope: mainstream mathematics — Gille–Szamuely, Cambridge University Press 2006 (Cambridge Studies in Advanced Mathematics 101), seen on the publisher's page; Merkurjev–Suslin, Izv. Akad. Nauk SSSR Ser. Mat. 46:5 (1982), 1011–1046, seen on Math-Net.ru; Haesemeyer–Weibel, Princeton University Press 2019, DOI registered to the publisher.

## Not verifiable

- Gille–Szamuely, *Central Simple Algebras and Galois Cohomology*, first and second editions: no legal copy; the sources service reached only the Cambridge landing page. Every Gille–Szamuely locator of the sample (§§0.2, 0.3, 0.4, 0.6, 0.7, 1.1, 1.2, 1.6, 2.1, 2.2, 2.4, 2.5, 3.1, 3.2) is unchecked.
- Quillen, Higher algebraic K-theory I, §8 (Springer, Lecture Notes in Mathematics 341): behind the publisher's paywall; not read.
- Kato 1986, Rost 1996, Tate 1976, Amitsur 1955, Châtelet 1944 and Wang 1950 are cited in the layers without theorem locators, so there was nothing to check.

Automatic checks set aside as false positives: the TeX-syntax scan flagged `N_{X|k}` at lines 949 and 1073, which stand inside fenced code blocks nested in list items. The declaration listing reported a declaration named `over`, read from the phrase "theorem over a field" in the module docstring of `Suggested.lean`.

## Source issues

- **Error** in Hae19 at Proposition 1.25, proof, printed p. 18: the source says the motivic homology group `H_{-1,-1}(X)` of the Severi–Brauer variety of a symbol equals `H¹(X, 𝒦₂)`; it should be the group of zero-cycles with `K₁` coefficients, `H^{ℓ-1}(X, 𝒦_ℓ)`, which equals `H¹(X, 𝒦₂)` only for ℓ = 2; affects the proof.

## For the human reviewers

- Not tested: Gille–Szamuely, the source of about 100 of the 110 locators, could not be read legally. The wording was not compared with it, and the arrangement was compared at chapter level only.
