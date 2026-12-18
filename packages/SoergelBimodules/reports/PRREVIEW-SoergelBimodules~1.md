# Review of SoergelBimodules (pull request #7172 at e2a5444)
**Verdict:** needs changes

**Summary.** Changes are needed, for three false or unowned targets and three lesser defects.
- **False targets.** With the roadmap's own sign convention `[2]_s = a_st`, the definition of "balanced" and the odd-dihedral braid relation for Demazure operators have the wrong sign. The `gl_3` realization refutes both.
- **False claim.** §0.3 asserts Demazure surjectivity for every realization from a generalized Cartan matrix over every `k`, which fails for the `SL₂` lattice over `𝔽₂`.
- **Unowned input.** §3.4 states Rouquier's formula in the one setting that needs Libedinsky's extension, which Scope puts outside the roadmap. The source proves it for any reflection faithful realization.
- **Lesser defects.** §1.4 claims a positivity that Soergel says he cannot prove. The finite-Weyl Kazhdan–Lusztig basis is also owned by SpringerResolutionAndCharacteristicCycles §11.3 on main. Three side sentences are false as written.

There are six small corrections and two format notes. Nothing is left for a human to decide beyond the routine checks.

## R01 (P1) — Under the convention `[2]_s = a_st`, "balanced" and the odd-dihedral Demazure braid relation carry the wrong sign

An implementer who proves the braid-relation target of §0.4 (lines 286–294) as stated would be proving something false. §0.3 (lines 239–242) also defines odd-balance so that the familiar Weyl-group Cartan realizations fail it.

**Where the sign comes from.** Conventions 3 sets `[2]_s = a_st = α_s^∨(α_t)`, which is Hazi's convention. §0.3 then takes Elias–Williamson's "balanced", `[m_st − 1]_s = [m_st − 1]_t = 1`. Elias's appendix states balance and the braid relation with `−x = a_st` (Elias line 2573; Definition A.4, Claim A.7). Its scalar is `λ⁻¹ = [m − 1]_x`. Changing the sign of `[2]` multiplies `[n]` by `(−1)^{n−1}`, so for odd `m` the scalar becomes `−[m − 1]_s` in the README's convention.

**The witness.** I computed `∂_s∂_t∂_s` and `∂_t∂_s∂_t` on `Sym(kα_s ⊕ kα_t)` for four rank-two realizations with `m = 3`, evaluating both on `u³, u²w, uw², w³`:

| `(a_st, a_ts)` | values of the two operators | ratio | `−[2]_s` |
|---|---|---|---|
| `(−1, −1)` (the `gl_3` / `A₂` realization) | `−6, 3, 3, −6` on both sides | `1` | `1` |
| `(1, 1)` | | `−1` | `−1` |
| `(2, 1/2)` | | `−2` | `−2` |
| `(−2, −1/2)` | | `2` | `2` |

For `gl_3` the README's own definitions give `[2]_s = [2]_t = −1`. So §0.3 calls it not odd-balanced, and §0.4 predicts the two operators differ by the unit `−1`. In fact they are equal, as KLRAlgebras §0.1 also states for `∂_r∂_{r+1}∂_r`.

**The fix.** In the README's convention:
- odd-balance means `[m_st − 1]_s = [m_st − 1]_t = −1` (the even case is unchanged);
- the odd relation reads `∂_s∂_t⋯ = −[m − 1]_s ∂_t∂_s⋯` with `m` factors.

Add the `gl_3` case as a Check. Alternatively, define the quantum numbers with `[2]_s = −a_st` as Elias's appendix does. The Abe condition and Hazi's theorems are unaffected, since vanishing and invertibility of the binomials do not depend on the sign.

## R02 (P1) — Demazure surjectivity does not hold "for realizations from generalized Cartan matrices over every `k`"

The first bullet of §0.3 (lines 223–227) asks for a proof of something false. Its justification, "where `α_s` is part of a basis, or `α_s^∨(x) = 1` for some `x`", covers only one of the two maps that must be surjective.

**Counterexample.** Take type `A₁` with the simply connected lattice of KacMoody §0.3 (its Check `P = ℤω`, `ω(h) = 1`).
- Here `X = ℤω`, `α = 2ω` and `X* = ℤh`.
- So `α^∨ = h` is surjective, but every `f ∈ X*` has `f(α) ∈ 2ℤ`.
- Demazure surjectivity therefore fails over `ℤ` and over `𝔽₂`.

The adjoint lattice `P = ℤα` fails the other map, since `h(α) = 2`. Over `𝔽₂` these are exactly the degenerate cases of the README's own §0.4 Check.

**Related citation gap.** §0.2 (lines 193–197) takes "a realization of `A` in the sense of KacMoody §0.2 over `ℤ`". KacMoody §0.2 defines only rational realizations (`H_Q = ℚ^m`). The integral lattices `P`, `Y` are KacMoody §0.3.

**The fix.** Cite KacMoody §0.3 for the integral form. Then either:
- state Demazure surjectivity for these realizations only when `2` is a unit; or
- state it only for lattices with some `y ∈ Y`, `α_s(y) = 1`, and some `λ ∈ P`, `λ(h_s) = 1` (the `GL_n` type).

Add the `SL₂` lattice over `𝔽₂` as a negative Check.

## R03 (P1) — Rouquier's formula (§3.4) is stated in a setting whose proof needs an input nobody owns, while the source supports a setting the roadmap covers

§3.4 (lines 817–821) states Libedinsky–Williamson's Theorem 1.1 "for the geometric realization over `ℂ`". It says the proof rests on Libedinsky's extension of Soergel's theory. Scope (lines 1282–1284) places that extension outside the roadmap with no owner. As planned, the target cannot be completed for infinite `W`.

Libedinsky–Williamson work throughout with "a fixed reflection faithful representation over a field of characteristic `≠ 2`" (LW line 237). Their Remark 3 (LW lines 248–257) then transfers the theorem to the geometric representation using Libedinsky's results.

**The fix.** State Rouquier's formula for a reflection faithful realization over an infinite field of characteristic `≠ 2`, the setting of §1.4, on which it then rests alone. For finite `W` this includes the geometric realization. Keep the geometric case of an infinite `W` under Scope, with Libedinsky's extension.

## R04 (P2) — The categorification bullet of §1.4 claims a positivity that the cited sources do not prove

Line 497 says "Hence `ch(B_w) ∈ b_w + Σ_{y < w} ℤ_{≥0}[v^{±1}] b_y`". This is presented as a consequence of `ch ∘ ε = id`, under the hypotheses of §1.4 (any reflection faithful realization over an infinite field of characteristic `≠ 2`).

That does not follow, and the source says the opposite. Soergel, Bemerkung 6.16 (Soe lines 972–983) obtains only `ch(B_x) = C′_x + Σ_{y<x} h_y C′_y` with self-dual `h_y`. He then adds that he cannot even show the `h_y` have nonnegative coefficients. Elias–Williamson, Soergel calculus, §3.5 (EW-SC lines 1131–1132) also says `ch(B_w)` is not known in general.

Positivity of this kind is known where a characteristic-zero lift satisfies Soergel's conjecture: Jensen–Williamson Proposition 4.2(3), and the roadmap's own §4.5.

**The fix.** Replace the coefficient ring by "self-dual elements of `𝒜`" (Soergel, Bemerkung 6.16). Move positivity to §§4.5 and 5.1, where it is proved.

## R05 (P2) — The finite-Weyl Kazhdan–Lusztig basis and its positivity have a second owner on main

SpringerResolutionAndCharacteristicCycles §11.3 (`TauCetiRoadmap/SpringerResolutionAndCharacteristicCycles/README.md`, lines 1162 and 1456 on main) already owns, for every finite Weyl group:
- the equal-parameter Hecke algebra;
- its bar involution and Kazhdan–Lusztig basis;
- the nonnegativity of the Weyl Kazhdan–Lusztig coefficients (its API, line 1170).

KazhdanLusztigCombinatorics §1.3 on main names SpringerResolutionAndCharacteristicCycles §11.3 as that owner. This roadmap's §1.1 and Scope (lines 1239–1240) own "the Hecke algebra in Soergel's normalization with its bar involution, standard form and Kazhdan–Lusztig basis" for every Coxeter system, and §4.3 owns positivity. Neither mentions SpringerResolutionAndCharacteristicCycles. For a finite Weyl group these are one object with two owners.

**The fix.** Keep the general-Coxeter construction here. Name SpringerResolutionAndCharacteristicCycles §11.3 in Scope and in the supplier contracts as owner of the finite-Weyl case. Add to §1.1, beside the KazhdanLusztigCombinatorics comparison, a target identifying §1.1's `b_x` with §11.3's basis under `v ↦ v⁻¹` (its generators satisfy `(T_s − v)(T_s + v⁻¹) = 0`).

The Scope line "Category `O` and the Kazhdan–Lusztig conjecture (BGGCategoryO)" (line 1298) should also cite §11.3. That section owns the principal-block multiplicity theorem on main.

## R06 (P2) — Three sentences outside the stated results are false as written

Each misleads a reader checking the text, and each has a one-line fix.

1. **§0.2, lines 200–202.** "It is not faithful on the span of the roots when `n ≥ 2` and `k = 𝔽₂`" holds only for `n = 2`, where `s(α₁) = −α₁ = α₁`.
   - For `n = 3` over `𝔽₂`, `s₁(α₂) = α₁ + α₂`.
   - `S₃` acts on the two-dimensional sum-zero subspace as `GL₂(𝔽₂)`, faithfully. For `n ≥ 3` a permutation fixing every `e_i + e_j` is the identity.

   Fix: say "when `n = 2`".
2. **§0.4, line 282.** "`δ_s(α_s − δ_s) = δ_s · s(δ_s)`" has the wrong sign. Since `s(δ_s) = δ_s − α_s`, we get `δ_s(α_s − δ_s) = −δ_s · s(δ_s)`. The conclusion, `s`-invariance, is unaffected.
3. **§4.2, lines 870–873.** "Soergel's conjecture for `B_x` follows from the Hodge–Riemann relations for `B_y B_s` with `xs > x`, `y < x` … (Hodge theory §3.5)" misquotes the induction step.
   - Elias–Williamson prove `S(xs)` from `HR(x, s)`, the relations for `B_x B_s` with `xs > x`, together with `S(y)` for all `y < xs`. The route is the local intersection forms of §1.2.2 and Corollary 4.3 (EW-Hodge lines 292–299 and 1023).
   - §3.5 there is the section on Soergel bimodules.
   - "The induction of §3.6" should be §1.2.5.

## C01 — Several `Suggested.lean` declarations ask an implementer for nothing, and one definition is used by no statement

Each of these closes in one tactic on a copy of the file at the pins:
- `mem_invariants_iff_demazure_eq_zero` (line 132), by `simp [Realization.invariants, Realization.demazure, AlgHom.mem_equalizer]`;
- `twoColoredQuantumNumber_three` (line 180), by `simp [twoColoredQuantumNumber]`;
- `reflection_involutive` (line 91), by one `simpa` from `P.isLiftable s s`.

Three more are computations or library restatements:
- `hecke_quadratic` (line 299) is Tau Ceti's `CoxeterMatrix.HeckeAlgebra.T_sub_algebraMap_mul_T_add_algebraMap_eq_zero` at the unit `v⁻¹`, as §1.1 itself says.
- `klBasis_simple_sq` (line 305) and the two `unknot_mul_markovParam` lemmas (lines 338, 343) compute small values that the README checks.

`bottSamelson` (line 148) appears in no statement. Would you mark the first group as sanity checks, or move them to README Checks? Either state a property of `bottSamelson` (its freeness of rank two over each factor, as the docstring at line 151 already claims) or drop it.

## C02 — Hazi's equation and proposition numbers are not those of the version the References cite

The References cite Hazi as arXiv:2302.14476 only. The README cites "(1.1)–(1.4)" (line 318), "(2.1)" (line 93), "(5.1)" and "Proposition 4.12" (lines 237–238). None of these exist in arXiv v1, v2 or v3. In v3 they are:
- relations (1)–(4) (Hazi lines 21–24);
- the recursion (5) (line 138);
- the `Ψ` criterion (15) (line 1224), which follows from Theorem 3.8 (line 423).

The paper appeared in Bull. Lond. Math. Soc. 56 (2024). If its section-numbered equations are meant, add that reference and say so. Otherwise use the arXiv numbers.

## C03 — Several locators point to the wrong section or number

- **Elias–Krasner §4.1 and §4.2.** These are cited for integrality and for the `ℤ`-linear calculus "without complete proofs" (lines 763–768, 1287–1289, 1412–1413). In arXiv v3, §4.1 is "Simplifications" and §4.2 is "Movie Moves". The statements are §5.1, "for any additive monoidal category … having objects `B_i`", with integral coefficients (EKr lines 814–828). The other is §5.2, "Working over Z": "we do not provide rigorous proofs" (EKr lines 877–888).
- **Elias–Khovanov, Proposition 2.9** (lines 516, 681, 1411). The freeness of Hom spaces with graded rank `ε(ω(b_i)b_j)` is Proposition 2.11 (EK line 451). Their 2.9 is a Claim about `Hom(R, B_i)` for increasing sequences.
- **Soergel calculus "§6.4"** for the diagrammatic character (line 637). This is §6.5 in arXiv v1 (EW-SC line 2587).

## C04 — The *Needs:* line of §5.1 omits §4.5

Jensen–Williamson's proof of Proposition 4.2(3) uses `ch(B_x ⊗_𝒪 K) = b_x` over the characteristic-zero fraction field `K` (JW lines 725–734). That is §4.5 here, not §4.3. Add §4.5 to line 1000.

## C05 — Soergel's Definition 1.7 is described as a condition "on the fixed vectors"

Lines 231–232 describe it this way. Definition 1.7 asks that reflections act by reflections and are told apart by their `(−1)`-eigenspaces, the reflection vectors (Soe lines 100–102). Would "the weaker condition on reflection vectors" read better?

## C06 — The pull request's description no longer matches the head in three places

- **Braid relations.** "Braid relations for Rouquier complexes are stated only in the sourced settings" leaves out the third setting of §3.3. That one is the `gl_n` realization over a field with `6` invertible, an adaptation of Rouquier's proof of Proposition 3.2. Name it.
- **Elias–Krasner.** "Elias–Krasner §4.2 sketch without complete proofs" should read §5.2 (C03).
- **Hopf link.** "checked against Hogancamp's values on … the Hopf link" is inaccurate. Hogancamp gives the unknot value (Corollary 3.13). The Hopf-link Check compares the roadmap's two computations and the skein relation. Say "checked on the Hopf link by the skein relation".

## N01 — Process words in the README

Remove the pull-request numbers in Scope and the supplier contracts (lines 1261, 1269, 1297, 1380). Remove "Not read" from the Abe entry (line 1407), and the LaTeX labels `thmActFaithful`, `corFaithfulness` from §5.2 (line 1009); the theorem numbers suffice.

## N02 — Names in the `Suggested.lean` docstring look like declarations

`klBasis`, `klPolynomial_coeff_nonneg`, `rouquierComplex`, `khovanovSeidelRelations_rouquier` and `eulerChar_eq_ocneanuTrace` (lines 37–47) are in code font but declared nowhere. Write them as proposed names in prose.

## Questions for the author

- **Hazi's published numbering.** Does the Bull. Lond. Math. Soc. version use the numbers (1.1)–(1.4), (2.1), (5.1) and Proposition 4.12? The publisher's PDF refused the fetch and the repository copy is on a host I may not use, so I could not compare (C02).
- **Statability of §3.3.** Is the regrading of Conventions 4 the only missing carrier? Tau Ceti at the pin has `TauCeti.InternalGrading.ofDecomposition` and `TauCeti.KhovanovSeidelRelations` over `TauCeti.GradedBimoduleCat`. If `B_s` can be built as a graded bimodule there, the type-`A` braid relations become statable as `Nonempty (TauCeti.KhovanovSeidelRelations …)`. I did not attempt the construction.
- **Fullness of `ℱ` (§§2.3, 2.5).** The route uses Libedinsky's light leaves basis for bimodule Hom spaces, which no section owns. Is the intended route Elias–Williamson's Remark 6.29: faithfulness by localization, plus equal graded dimensions?

## Verified sound

| target | instances tried | values on each side | result |
|---|---|---|---|
| 0.1 Realizations | `A₁` over `ℤ`, `α=2`, `α^∨=id`; rank 2, `a=−1` | `s=−1`, alternative `(1, 2·id)` same `s`; `st(α_s)=α_t` computed | sound |
| 0.2 Examples | `gl_n` roots/coroots; geometric `m=4`; `gl_n` over `𝔽₂` | `α_i^∨(α_i)=2`, `α_i^∨(α_{i+1})=−1`; `[3]=1`, `[4]=0`; `n=3` faithful on root span | R02 citation, R06.1 |
| 0.3 Conditions | `2` a unit; `SL₂`/`PGL₂` lattices over `𝔽₂`; `I₂(8)`, `a=−√2` | surjective; `f(α)∈2ℤ` / `h(α)=2` fail; `[8 choose 4]=2·unit≠0` | R02; Abe Check sound |
| 0.3/0.4 balance and braid | `m=3`, four Cartan pairs | ratios `1, −1, −2, 2` equal `−[2]_s`; README predicts `[2]_t^{±1}` | R01 |
| 0.4 Demazure, Frobenius | `gl_2`; pairing on `{1,δ}`, `{α−δ,1}`; `A₁/𝔽₂`, `α^∨=0` | `∂(x₁²)=x₁+x₂`; pairings `1,0,0,1`; `s=id`, `∂=0` | sound except R06.2 |
| 0.5 2TL, JW (Hazi A/B) | `n=0,1,2`; Theorem B at `n=2`; trivial ring | `JW=1+[2]⁻¹e₁`, `e₁JW=0`; `xy=1`; `Nontrivial` needed (RHS true, LHS false) | sound |
| 1.1 Hecke and KL basis | `b_s`; `S₃` `b_sb_tb_s`; `(b_s,b_s)`; `T²=cT+1`, `c=v⁻¹−v` | self-dual; `=b_sts+b_s` (EW-SC Ex. 2.12); `1+v²`; `(H_s−v⁻¹)(H_s+v)=0` | sound |
| 1.2 Bott–Samelson | `gl_2` over `ℤ` | `grk B_s=v+v⁻¹`; `B_sB_s`: `v²+2+v⁻²` both sides; `μ(z_s)=α_s` | sound |
| 1.3 character | `B_s` support | `δ⊗1−1⊗δ` twisted by `s` (expanded); `ch=H_s+v` | sound |
| 1.4 Soergel's theorems | Hom `B_s,B_s`; positivity line | `1+v⁻²`; Soergel Bem. 6.16 cannot show positivity | R04 |
| 2.1 relations | split∘merge, barbell | `f∂_s(1)⊗g=0`; barbell `↦α_s` | sound |
| 2.3 double leaves | `Hom(s,s)` | 2 leaves, `1+v⁻²` = §1.4 value | sound |
| 2.4 Karoubi, KS | `m=3` over `ℤ_p` | `JW₂=1+[2]⁻¹e₁`, `[2]=−1` a unit | sound; §6.4→§6.5 (C03) |
| 2.5 equivalence | `gl_2` over `ℚ` | `1+v⁻²` on both sides; EK Prop. 2.11 not 2.9 | sound (C03) |
| 3.2 Rouquier complexes | `F_s⊗F_s⁻¹` terms; characters | `B_s(−1)`, `B_sB_s⊕R`, `B_s(1)`; `ch=H_s`, `H_s⁻¹` | sound |
| 3.3 braid relations | `gl_n` complement of `V^{⟨s,t⟩}` | intersection zero iff `2` (distant) / `3` (adjacent) invertible | sound; EKr §5 (C03) |
| 3.4 Rouquier's formula | `x=s`, `y=e`; setting | `Hom(F_s,R)=0` via `h=r`; LW work with reflection faithful `V` | R03 |
| 4.1 forms, Lefschetz | `x=s` | `ρ:B̄⁻¹→B̄¹` is `ρ(α_s^∨)>0`; fails at `0` | sound |
| 4.2 HL/HR/Soergel (headline) | `x=s`; Soergel's conjecture for 𝔥_EW (headline) | HR sign `(−1)^0=+1`; induction step misquoted | R06.3 |
| 4.3 KL positivity (headline) | `S₃`; `b_s²` | `P_{y,w₀}=1`; coefficient `v+v⁻¹` | sound; R05 |
| 4.4 inverse KL | `x=s` | `g_{e,s}=−v=(−1)¹m_{e,1}v` | sound |
| 4.5 char-0 transfer | `B₂` rescaling; Abe via `a_st a_ts` | `a′=−√2` both; `a_st a_ts∈{0,1,2,3}=4cos²(π/m)` | sound |
| 5.1 `p`-canonical | `^p b_s` | `=b_s` (End⁰`=k`) | sound; C04 |
| 6.1 Hochschild | `n=1`; `HH(B_s)` duality | `U`; `q⁻⁵(a+q²)(a+q⁴)/(1−q²)²` both ways | sound |
| 6.3 invariance | `σ₁^{±1}` closures | `χ=U`, `−q⁻⁴aU`; Hog. (3.2c,d) `(−4,1)⟨1⟩` | sound |
| 6.4 Euler char (headline) | stabilization constants; Hopf | `Uz=−q⁻¹`, `Ub=q⁻³a`; 3 Hopf expressions equal at rational points | sound |
| 6.5 normalized invariant | unknot ×3, unlink, Hopf skein | `C=(𝔞⁻¹−𝔞)/(q⁻¹−q)`; `Clz=1=Cl⁻¹b`; skein holds | sound |
| Lean `AbeCondition` | Hazi Def. 5.1(iii), color swap | `t`-binomial at `(x,y)` = `s`-binomial at `(y,x)` | matches |
| Overlap (R05) | SpringerResolutionAndCharacteristicCycles §11.3 vs §§1.1, 4.3 | finite-Weyl KL basis and positivity owned twice | R05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | KacMoody §§0.1–0.2, 2.1 | yes | partly | §0.2 is rational; the `ℤ`-form is §0.3 (R02) |
| §0.4 | KLRAlgebras §0.1 | yes | yes | `gl_n` `∂_r` and braid relations |
| §0.5 | TemperleyLieb Layers 2, 6 | yes | yes | |
| §1.1 | KazhdanLusztigCombinatorics §§1.1–1.3 | yes | yes | bar involution at `c=v−v⁻¹` |
| §1.4 | TwoKacMoodyAlgebras §§0.4–0.5 | yes | yes | graded Krull–Schmidt over a field |
| §2.1 | TwoKacMoodyAlgebras §§0.2–0.4 | yes | yes | |
| §2.2 | TwoKacMoodyAlgebras §0.3 | yes | yes | |
| §2.3 | TemperleyLieb §5.1 | yes | yes | extended to categories here |
| §2.4 | TwoKacMoodyAlgebras §§0.4–0.5 | yes | yes | complete local case added here |
| §3.1, §4.4, §6.3 | EquivariantGlNLinkHomology §1.5 | yes | yes | Gaussian elimination in any additive category |
| §4.3 | KazhdanLusztigCombinatorics §1.3 | yes | yes | |
| §4.4 | KazhdanLusztigCombinatorics §1.4 | yes | yes | |
| §4.5 | KacMoody §0.1 | yes | yes | |
| §6.1 | HochschildHomologyAndHKR §§1.2, 4.4, 4.5, 8.2, 8.4 | yes | yes | ungraded |
| §6.1 | KhovanovArcAlgebras §6.1 (open, declared dependency) | yes at its head | yes | graded cochains `HH^{n,j}` |
| §6.3, §6.5 | GeometricTopology §§4.2, 4.6 | yes | yes | |
| §6.4 | TypeAHeckeAlgebras §2.1, Conventions 1–3 | yes | yes | |
| §6.5 | TypeAHeckeAlgebras §2.3 | yes | yes | `a=z`, `b=z−(q−q⁻¹)` |

- About 70 source locators checked against the arXiv texts of 14 works: EW-SC, EW-Hodge, Hazi v1–v3, Soe, EK, EKr, Hog, Jensen, JW, Kh, Kr, LW, Rou, Elias.
- Library declarations opened at the pin:
  - Tau Ceti `GroupTheory/Coxeter/Hecke/Basic.lean` (`T_mul_self` line 151; `T_sub_algebraMap_mul_T_add_algebraMap_eq_zero` line 226);
  - `LinearAlgebra/SymmetricAlgebra/DividedDifference.lean` (`dividedDifference` line 98; `dividedDifference_eq_zero_iff` line 134);
  - `Algebra/TypeAHeckeAlgebra/MarkovTrace.lean` (`IsMarkovTrace` line 72);
  - `KnotTheory/Hecke/Trace.lean` (`heckeTrace` line 95; `heckeTrace_skein` line 263; `heckeBraidInvariant` line 300);
  - `Algebra/Category/GradedModuleCat/BimoduleTensor/BraidRelations.lean` (`KhovanovSeidelRelations` line 107);
  - `Algebra/TemperleyLieb/Basic.lean` (`Rel` line 123) and `JonesWenzl.lean` (`existsUnique_jonesWenzl` line 391);
  - `GroupTheory/Coxeter/Artin.lean` (`exponentSum` line 255).
- Cross-roadmap citations: 18 rows above, resolved on main and at the KhovanovArcAlgebras head.
- Overlap check: read BGGCategoryO (#7170 head, which consumes §§1.2–1.4, 4.2, 4.5, all present), AnnularKhovanovHomology, TensorProductAlgebrasAndKnotHomology, KhovanovArcAlgebras, EquivariantGlNLinkHomology, TwoKacMoodyAlgebras, KLRAlgebras, KazhdanLusztigCombinatorics and SpringerResolutionAndCharacteristicCycles. The shared objects and their owners:
  - finite-Weyl Kazhdan–Lusztig basis and positivity: SpringerResolutionAndCharacteristicCycles §11.3 (R05);
  - Kazhdan–Lusztig polynomials: KazhdanLusztigCombinatorics (cited);
  - Gaussian elimination: EquivariantGlNLinkHomology §1.5 (cited);
  - `gl_n` Demazure operators: KLRAlgebras §0.1 (cited).
- Dependency check: `depcheck: 42 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: only `sorry` warnings, 14 declarations. Elaborated types of all 42 declarations compared with the README; no dropped binder. One-tactic probes on a copy of the file: three closed (C01).
- Computations: Demazure braid ratios for four `m = 3` Cartan pairs (R01). Layer 6 identities (`Uz`, `Ub`, `Clz`, `Cl⁻¹b`, unknot from `σ₁^{±1}`, unlink, three Hopf forms, skein) evaluated exactly at rational points.
- Downstream use, Soergel's conjecture for finite-Weyl Cartan realizations over a characteristic-0 field `K` (BGGCategoryO §5.2; README §4.5), 7 clauses: `W` → Mathlib `CoxeterSystem`, KacMoody §2.1; realization over `ℚ` → §0.2, KacMoody §§0.1–0.3; base change → §0.1; reflection faithful over `K` → §0.3 and the §4.5 argument; `SBim`, `B_x` → §§1.2, 1.4; `ch` → §1.3; `b_x` → §1.1, KazhdanLusztigCombinatorics §1.3. Not statable at the pins, as the docstring says.
- Downstream use, KL positivity for every Coxeter system, 4 clauses: `(W,S)` → Mathlib; `P_{y,x}` → KazhdanLusztigCombinatorics §1.3; `h_{y,x}` → Conventions 5; proof → §4.2 (finite `S`) and the §4.3 reduction. Not statable (no KL polynomials at the pin); the docstring says so.
- Downstream use, the Euler characteristic of `HHH(β)` equals `(−q)^w U^n` times the Ocneanu trace, 6 clauses: `β` → `TauCeti.BraidGroup`; `F^H(β)` → §3.3, Layer 6; `HH` → §6.1, HochschildHomologyAndHKR §8.2, KhovanovArcAlgebras §6.1; `w` → `TauCeti.ArtinGroup.exponentSum`; trace → `TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace`; `U`, `z` → declared in `Suggested.lean`.

Source independence: 22 passages compared with 9 sources. None is shared beyond statements the mathematics forces (Hazi Theorem A; Elias–Williamson's one-line definition of an invariant form). The largest share is EW-SC, with about 38 of roughly 200 source mentions. Its contents were compared with EW-SC: Layers 0–2 follow the dependency order realization → bimodules → diagrams → double leaves → equivalence, with no one-to-one run. Layer 0 spans EW-SC §§3.1–3.3 plus Hazi, Layer 1 merges §2 with §§3.4–3.5, §§4 and 7 have no counterpart, and Layers 3–6 come from other sources. Independent.

Research link: Layer 4 is Elias–Williamson's proof of Soergel's conjecture and Kazhdan–Lusztig positivity (2014). Layer 5 is the `p`-canonical basis of Jensen–Williamson (2017). Layer 6 is Khovanov's triply graded homology (2007) in Hogancamp's normalization (2018). BGGCategoryO consumes §4.5 for the Kazhdan–Lusztig conjecture. This rests on the README and the sources read.

Scope: mainstream mathematics — Elias–Williamson, Ann. of Math. 180 (2014) and Represent. Theory 20 (2016); Soergel, J. Inst. Math. Jussieu 6 (2007); Khovanov, Int. J. Math. 18 (2007); Hogancamp, Geom. Topol. 22 (2018); Hazi, Bull. Lond. Math. Soc. 56 (2024). Venues checked against Hazi's and Elias–Krasner's reference lists and a repository listing.

## Not verifiable

- Hazi, Bull. Lond. Math. Soc. 56 (2024): the publisher's PDF returned HTTP 403 to the sources service, and the White Rose repository host is not one the service knows. Only arXiv v1–v3 were compared.
- Abe, *A bimodule description of the Hecke category*: cited only through Hazi; not fetched.
- The published numbering of Elias–Krasner, Elias–Khovanov and Soergel calculus: only the arXiv versions were read.

## Source issues

- **Misprint** in EW-SC at §3.1, discussion after Definition 3.5 (arXiv v1, p. 21): the source says the two-colored quantum numbers use `x = a_st`, `y = a_ts`; it should be `x = −a_st`, `y = −a_ts`, as in Elias's appendix, since otherwise the `A₂` Cartan matrix, called balanced, has `[2] = −1`; affects a stated result.
- **Misprint** in Hog at Proposition 3.10, the sentence after (3.2d), p. 23: the source says `HHH(R_n; CF_n⁻¹) ≅ HHH(R_{n−1}; C)(4,1)⟨1⟩`; it should be `(−4,1)⟨1⟩`, matching (3.2d) and the Markov move (3.1d) `q⁻⁴at`; affects nothing.

## For the human reviewers

- none
