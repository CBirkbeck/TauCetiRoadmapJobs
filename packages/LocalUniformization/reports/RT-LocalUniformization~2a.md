<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27355#issuecomment-7505803653 -->
Red team round 2 pass a (claude) of 16b3f51

Verdict: needs_changes

**Source independence:** 20 passages compared with 6 sources (T24, NS14, KK05, KK09, HS06, stacks), none shared beyond statements and definitions the mathematics forces (longest common run about ten words, the definition of uniformizability over a base in §3.4 against KK09 §1); largest share KK05, 17 of 116 citations; contents compared with KK05 (its §§1–5 against Layers 0–7): independent, only §4.3 and §§5.1–5.2 draw on its §§4–5.

**Research link:** Layers 5 and 7 state the theorems of Knaf–Kuhlmann 2005, Cutkosky 2022, Novacoski–Spivakovsky 2014 and Temkin 2024 on local uniformization of Abhyankar valuations and reduction to height one, cases of a problem open in positive characteristic (T24 Conjecture 2.1.10); rests on the sources read at their locators.

1. **F01** (P2) The scope section says the cofinal form in dimension at most three would need the resolutions of the supplier to be blow-ups; it follows from §6.4 with §§3.2 and 3.3 as they stand.

   A reader of "Outside this roadmap" (second bullet, line 1310) is told that uniformizability, in
   Temkin's cofinal sense, of valuations on quasi-excellent schemes of dimension at most three is out of
   reach of the layers: "the four forms are §6.4; the cofinal forms would need the resolutions of
   AdicCoefficientsAndComparisonsPartII §§PA.0.11–PA.0.12 to be blow-ups, which they do not assert". For
   the cofinal form this is false, and a consumer who needs `IsUniformizable` on a threefold is turned
   away from a result the roadmap already proves.

   How I know. Let `𝒮` be the class of integral Noetherian quasi-excellent schemes of dimension at most
   three. It is closed under blow-ups along nonzero ideal sheaves: such a blow-up `X₁ → X` is integral
   (§3.2), of finite type, hence Noetherian and quasi-excellent (SchemeAndStackFoundations §0.21), and
   `dim O_{X₁,x₁} ≤ dim O_{X,x}` for `x₁` over `x` by the dimension inequality with `trdeg = 0`
   (IntegralClosureOfIdealsAndReductionsPartII §8.1 (a)), so `dim X₁ ≤ 3`. By §6.4 every valuation with
   a centre on a member of `𝒮` satisfies the four forms of §3.2 there, in particular (c): a blow-up
   along a nonzero ideal sheaf of finite type that is regular at the centre of the lift, which is a
   desingularization in the sense of §3.3. The second item of §3.3 (T24 Remark 2.1.11 (ii)) is stated
   for exactly such a class and gives that every such valuation is uniformizable. The conversion of a
   proper regular modification into a blow-up, which the scope sentence says is missing, is (d) ⇒ (a) ⇒
   (c) of §3.2. Instance: `X = A²`, `I = (x², y²)`, the order valuation at the origin. `X₁ = Bl_I(X)` is
   not regular at the centre (§3.3, first Check); it is in `𝒮`; §6.4 on `X₁` gives a blow-up `X₂ → X₁`
   regular at the centre, and the composite is one blow-up of `A²` (§3.2) factoring through `X₁`. Here
   the blow-up of the origin serves: in the chart `y = x·y₁` the ideal `(x², y²)` becomes
   `x²·(1, y₁²) = (x²)`, invertible, so `Bl₀(A²)` maps to `X₁` over `A²`, and it is regular.

   The sentence is right for the logarithmic form only: there the reduced preimage of `D` and of the
   centre must be a strict normal crossings divisor, which (c) of §3.2 does not give.

   Smallest repair. In the second bullet of "Outside this roadmap" keep the logarithmic form and drop the
   cofinal one: "The logarithmic form in dimension at most three (T24 Remark 2.1.11 (iv), after CP19):
   the four forms and the cofinal form are §6.4; the logarithmic form would need a strict normal
   crossings boundary on a blow-up, which AdicCoefficientsAndComparisonsPartII §§PA.0.11–PA.0.12 do not
   assert." In §6.4 add one sentence to the statement ("and every such valuation is uniformizable,
   §3.3") and one to the route ("the class of integral Noetherian quasi-excellent schemes of dimension
   at most three is closed under blow-ups by §3.2 and the dimension inequality, and (c) is a
   desingularization, so the second item of §3.3 applies"), with §3.3 and
   IntegralClosureOfIdealsAndReductionsPartII §8.1 on the *Needs:* line. The statement is statable at the
   pins with the carriers the file already has (the hypotheses of
   `hasLocalUniformization_of_dim_le_three`, the conclusion `IsUniformizable V c`); the author would
   decide whether it joins the Lean headlines. The first Check of §7.3 could then name this class as a
   second one for which hypothesis and conclusion hold.

One finding (S01, P2: a sentence of the scope section that the roadmap's own §§3.2, 3.3 and 6.4
refute), one small correction and one format note. Every repair of round 1 is in place and none
introduced an error. No Lean statement was found false as typed; all 17 were compared with their
README statements and their elaborated types.

## Round 1 repairs, finding by finding

- **Pass a, F01 (P1, the three facts on blow-ups had no owner): repaired.** §3.2 now has them after
  "Prove": "that `X′` is integral (stacks, Tag 02ND); that if `I` is of finite type, `b` is a
  modification, an isomorphism over the dense open `X ∖ V(I)`; and that if moreover `X` is Noetherian
  … the composite of `b` with the blow-up of `X′` along `I′` is isomorphic over `X` to the blow-up of
  `X` along a nonzero ideal sheaf of finite type whose zero locus is `V(I) ∪ b(V(I′))` as a set".
  §§3.3, 6.2 and 7.3 cite §3.2 at each use, and their *Needs:* lines list it. I read the three tags
  (stacks lines 3792–3793, 3847–3853, 4077–4079): the statements are as cited, and the route's
  description of the composite (`V(I·J)`, with `J` cutting out `V(I′)` off `V(I)`) agrees with the
  proof of Tag 080B (stacks lines 3862–3876) without sharing its wording. The new Check is right:
  `(x, y)·(x², y) = (x³, xy, x²y, y²) = (x³, xy, y²)`; in the chart `y = x·y₁` the ideal `(x², y)` is
  `x·(x, y₁)`, in the chart `x = y·x₁` it is `(y)`. The second new Check is right:
  `A[I/x]` for `A = k[x, y]/(xy)`, `I = (x)` is `A/(y) = k[x]`. No new error.
- **Pass b, F01 (P2, separatedness in §6.4): repaired.** §6.4 now reads "if `X` is an integral
  Noetherian quasi-excellent scheme of dimension at most three, every valuation with a centre on `X`
  satisfies the four forms of §3.2", the route passes to an affine open neighbourhood of the centre
  point, and `hasLocalUniformization_of_dim_le_three` has no separatedness hypothesis (elaborated type:
  `[IsIntegral X] [IsNoetherian X]`, `IsQuasiExcellentScheme X → topologicalKrullDim X ≤ 3 → …`). The
  supplier statement was read again on main (AdicCoefficientsAndComparisonsPartII §0.12 of Layer PA.0:
  "S separated, noetherian, quasi-excellent, dim S ≤ 3"), which the affine open satisfies. The new
  Check computes: in the chart `y = x·y′, z = x·z′, w = x·w′` of the vertex blow-up of `xy = zw` the
  equation becomes `x²(y′ − z′w′) = 0`, strict transform `y′ = z′w′`, a copy of `A³`. No new error.
- **Pass a, C01: applied** (the docstring of `isUniformizable_of_charZero` cites "Remark 2.1.11
  (iii)–(iv)"; T24 lines 213–225). **C02: applied** (`exists_blowup_extension` is named in the route
  and the *Needs:* line of §3.2 and in the Tau Ceti contracts; at the pin it is
  `AlgebraicGeometry.Scheme.IdealSheafData.exists_blowup_extension` in
  `AlgebraicGeometry/Blowup/Extension.lean`, for a locally Noetherian scheme, with the support
  disjoint from the chosen open and a cartesian square, as the route uses). **C03: applied** ("as
  stated in arXiv v1" in the statement and the Check of §5.6; KK09 lines 231–233).
- **Pass a, N01** (C22 Theorem 1.1 as a further Lean headline): settled as not actionable; not raised.
- **Pass b, C01: applied** (the Check of §5.2 names the valuation `min(v_p(aᵢ) + i/2)`; value group
  `½ℤ`, residue of `x²/p` transcendental, `0 + 1 = 1`, quotient `ℤ/2`). **C02: applied** ("`a ∉
  (t₁, …, t_n)`; so when `X` is integral the ideal of `Z` is nonzero"; right, since the image `c` of
  `a` in `C = A/(t)` lifts `bˡ ≠ 0`). **N01: applied** (`Z = V(t₁, …, t_n, a)` is named in the route).

## C01 — The Check of §2.3 credits its third assertion with making `R` regular, but that assertion as stated leaves the number of generators of the centre of `W` untouched.

The third item of §2.3 (line 450) says that the local blow-up along `(a, y₁, …, y_{r+s})` keeps
`R/p` and keeps the localization at the centre of `W` regular with parameters `yᵢ/a`; this is NS14
Lemma 2.19 (NS14 lines 580–593), and both properties already held before the blow-up. What makes `R`
regular in the route of §7.1 ("remove the generators of `p` beyond a regular system of parameters",
line 1141) is the choice of `a`, which is in the proof of NS14 Theorem 1.1 and not in the lemma (NS14
lines 758–789): from a relation `a·y_{r+1} = Σ bᵢyᵢ + h` with `a ∉ p` and `h ∈ (y₁, …, y_r)²`, the
blow-up along `(a, y₁, …, y_r)` gives `y_{r+1} = Σ bᵢ·(yᵢ/a) + a·h′` with `h′ ∈ (y₁/a, …, y_r/a)²`,
so the centre of `W` on the new ring is generated by the `yᵢ/a` and `y_{r+2}, …`: one generator fewer.
(I checked the step: an element of `R[y/a]` of positive `W`-value has constant term in `p`, and
`p ⊆ (y₁/a, …, y_r/a, y_{r+2}, …)`.) On the Check's cone the relation is `y·x = z²`, `a = y`, and
`x = (z/y)²·y`. An implementer of §7.1 looks in §2.3 for this and does not find it. Add the assertion
to the third item, or say in the Check and in the route of §7.1 that the choice of `a` from such a
relation is what removes a generator.

## N01 — Two Checks use a later section that the *Needs:* line does not mark.

The second Check of §0.3 uses the monomial valuation of §1.2 and the third Check of §3.4 uses §3.5;
Layer 7 marks such uses ("§§6.2, 6.4 (Checks)"). The same mark on these two lines would show that no
cycle is meant (§1.2 needs §0.3 for its equality clause).

## The pass: values computed

"L" marks a declaration of `Suggested.lean`; its context is its own signature (the only `variable`
line, `{K : Type*} [Field K]` in the section of the three local definitions, is mentioned by each of
them).

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| L `rationalRank_add_trdeg_le_ringKrullDim` (§0.3) | order valuation of `k[x,y]_(x,y)`; order ∘ `(y/x)`-adic; `R = K`; non-Noetherian `R = V`, values `(1,√2)` | `1+1 ≤ 2`; `v(x)=(1,0)`, `v(y)=(1,1)`, `2+0 ≤ 2`; `0+0 ≤ 0`; `2+0 > 1`, excluded by `IsNoetherianRing` | true; both sides in `WithBot ℕ∞`; HS06 line 5943 |
| L `free_and_fg_of_rationalRank_add_trdeg_eq` | `(1,√2)`; order valuation; arc valuation | `ℤ+ℤ√2` free of rank 2, `κ_V = k`; `ℤ`, `k(y/x)`; hypothesis `1 = 2` fails | true; HS06 line 5944 |
| §0.3 route, first reduction | `S = R[x]_V`, residue of `x` transcendental | `ht Q + 1 ≤ dim R + 0` | true |
| §0.3 route, real case | `r` independent values, `d = dim R` | `c·γʳ ≤ λ(R/P_γ) ≤ C·(γ/a)ᵈ` for all `γ` | `r ≤ d` |
| §0.4 | `k[x,y]_(x)`; `k[x,y]_(x,y)` | `1+1 = 2`; `2+0 = 2` | true |
| §1.1 lowest-degree part | expansion with least degree `e′` | class mod `m^{e′+1}` is `Σ c̄_β Y^β ≠ 0`, so `e = e′` | true |
| L `existsUnique_monomialValuation` (§1.2) | `d = 0`; `α = 0`; `α = (1,0)`, `f = 1 − y`, `x − xy`; `α = (1,0,0)`, `w` centred at `(x, y−z)`; infinite series in the zero-weight variable | trivial valuation, value `0 = inf′` of the empty sum; trivial; `0`, `1`; `v(y−z) = 0 ≤ w(y−z)`; `Σ c_j yʲ = y^{j₀}·unit ∉ (x)`, value `0` | true; minimality via expansions with coefficients in `(R ∖ p) ∪ {0}` and remainder in `pᴺ` |
| §1.2 mixed characteristic | `α = (1,1/2)` on `p − y²`; `α = (0,1)` | `min(1,1) = 1`; `R_(y) = ℚ[y]_(y)`, `1+0 = 1` | true |
| §1.3 domination | equal dimension `d` | `d = ht m_S ≤ ht(m_S ∩ R)` | `m_S ∩ R = m`; HS06 lines 7937–7939 |
| L `Dominates`, L `IsLocalBlowup`, L `HasLocalUniformization` | trivial `V` on a field; cusp, `s = {t}`; prime `(x, y/x − 1)` | `S = K` regular; `k[t]_(t)`; contains a unit of `V`, not the centre | definitions determine the object |
| §2.2 parameters | centre of `V` on `R[p/y₁]` | quotient by `(y₁, yᵢ/y₁, y_{s+1}, …)` is `κ_R`; `d` generators, dimension `d` | true |
| §2.2 Check, centre `(x², y²)` | order valuation | residue field `k((y/x)²) ≠ k(y/x)`, dimension one, not normal | not regular |
| §2.3 third item | cone `z² = xy`, `a = y` and `a = y²` | `k[y, z/y]`; `k[y, z/y²]`, `x/y² = (z/y²)²·y` | true; see C01 |
| §2.4, §4.3 (dimension two, discrete `V ∩ K`) | uniformizer `π` in the infinite quadratic sequence | `v(π) = 1` least on `m_i`, so `π ∉ m_i²`; `c = u·πⁿ` with `u` a unit of some `R_j` | one parameter occurs |
| L `IsCentre`, L `hasLocalUniformization_tfae` (§3.2) | zero ideal; unit ideal; modification with non-reduced source | no lift, excluded by `I ≠ ⊥`; gives regular `X`; a regular stalk is a domain with fraction field `K` | true; `IsModification` at the pin asks a dense open with dense preimage |
| §3.2 blow-up facts | origin then a point of `E`; `k[x,y]/(xy)`, `I = (x)` | `(x³, xy, y²)`, zero locus the origin; `Spec k[x]`, no dense open | true |
| L `IsUniformizable`, §3.3 | trivial `V`; `I = ⊤`; `(x², y²)` on `A²` | `J = I`, generic stalk a field; gives (c); dominated by `Bl₀`, `(x²,y²) ↦ (x²)` | true |
| §3.3 second item, with §6.4 | integral Noetherian quasi-excellent schemes of dimension `≤ 3` | closed under blow-ups; (c) holds | uniformizable: S01 |
| §3.4, §3.5 converse | `F/E` finite, model smooth at the centre | relative dimension `0`, étale; `O_{X,x}·V_E` localized is a valuation ring in `V_F` | equal to `V_F` |
| §4.1 | `(1,√2)`, `M₁ = z₂`, `M₂ = z₁²` | `z₁′z₂′²` divides `z₁′²z₂′²` | true |
| §4.2 | `√2 − 1`; `(1,−5)` lex | `(0,1)` in `(1, √2−1)`; `(1,0)` in `((1,−5),(0,1))`, determinant `1` | true |
| §4.4 | `trdeg(κ_V/κ_R) > 0`, `dim R = 2` | `rr ≤ 1`, `rr = 1`, equality, `Γ ≅ ℤ`; infinite sequence would make `κ_V` algebraic | finite, ends at `V` |
| L `exists_smooth_model_of_abhyankar` (§5.1) | `(1,√2)` on `k(x,y)`; trivial `V = F`; `𝔽_p(t)`, `xᵖ − t` | `n = 2`; `S = F`, `n = 0`, needs `F/k` separably generated, which is the instance; excluded | true; KK05 lines 105–109 |
| §5.2 | Gauss valuation over `ℤ_(p)` | `0 + 1 = 1`, local ring `ℤ_(p)[x]_(p)` | true; KK05 lines 118–128 |
| §5.3 | lexicographic valuation on `k[x,y]_(x,y)` | `x_{1,1} = y`, `x_{2,1} = x`; centres `m`, `(x)`; `κ((x)) = k(y)` | true |
| §5.4 converse | truncation, independent weights | monomials of distinct values, `v(f) = min` | true |
| §5.5 | `bⱼ`, unit `aᵢ`, `aᵢ ∉ V₀` | `bⱼ ∈ q`; `aᵢ^{±1} ∈ A`; `aᵢ⁻¹ ∈ q`; `1 + (d−1) + 0 = d` | true |
| §5.6 | `𝔽_p(t)(x)`, `xᵖ − t` | `T = {x}`, `κ_V = K(t^{1/p})` inseparable | conclusion as restricted true; source's residue clause false |
| L `exists_smooth_model_of_charZero` (§6.1) | generators in `V` | `g` or `g⁻¹ ∈ V` | centre exists on `Spec k[Z ∪ G]` |
| L `IsQuasiExcellentRing`, L `IsQuasiExcellentScheme` | `IsGRing`, `regularLocus` at the pin | Noetherian inside `IsGRing`; regular locus of each finite type algebra in the same universe | §0.21's notion |
| L `isUniformizable_of_charZero` (§6.2) | centres of the resolution of an integral scheme | disjoint from the preimage of the nonempty regular locus, so nonzero ideals | §3.2 applies |
| §6.2 log route | `Y = Y₂ ∪` images of centres over `V(J)` | images in `D ∪ Y₂`; `f⁻¹(D ∪ Y) = Supp(J·O_{X₃})` | true given the declared gap |
| L `hasLocalUniformization_of_dim_le_three` (§6.4) | doubled-vertex cone `xy = zw`; cone `z² = xy` in characteristic `2` | chart `y′ = z′w′`; chart `z′² = y′` regular | true |
| L `hasLocalUniformization_of_height_one` (§7.1) | height `0`; `s = ∅` in `hloc`; residual part | `A` a field, `S = K`; gives `A_q`; `A ⧸ p` with fraction field `κ(p)` | true; NS14 lines 61–63, 697–800 |
| §7.2 | cone, centres `V(z,y)`, `(x,z)`, `V(z)` | `k[y,z′]`, strict transform `V(z′)`; regular, strict transform empty; identity | true; T24 lines 294–304 |
| L `isUniformizable_of_height_one` (§7.3) | residual valuation trivial on `k(Y)` (order ∘ `(y/x)`-adic, `Y` a point) | height `0`, uniformizable with no hypothesis | induction covers it; T24 lines 392–411 |

Dependency check (run on the README at this head):

    depcheck: 45 roadmaps, 197 edges, 0 problem(s)

No UPWARD or CYCLE line. The declared gap `principalization-by-blowups` has the same slug and the same
sentence in the plan's `gaps` and in the README's contracts, names its supplier and section, and asks
for what §7.7 on main does not state (it gives a projective birational modification preserving
`Reg(X) ∖ V(J)`, not centres over `V(J)`); it is not raised.

## Verified sound

- Declarations read: 17 of 17 (10 theorems, 7 definitions), each against its README statement and
  its elaborated type; no binder lost, nothing changed since round 1 except the dropped separatedness
  hypothesis. Single `import Mathlib` and five `TauCeti.*` modules; no `set_option`, no `lemma`, no
  sorry'd data, no padding (every definition is used by a headline). The four headline groups of the
  Summary are all stated; the logarithmic forms are named in the module docstring as not statable.
- Targets read: 34 of 34, the whole README (1502 lines), with every Check evaluated; none false, none
  vacuous.
- Pinned declarations opened: 24, among them `Valuation.centerIdeal` and `Valuation.isPrime_centerIdeal`,
  `LocalSubring.ofPrime`, `LocalSubring.exists_le_valuationSubring`,
  `ValuationSubring.isMax_toLocalSubring`, `IsRegularLocalRing`, `Algebra.IsSmoothAt` (formal smoothness
  of the localization), `Algebra.IsSeparablyGenerated`, `Algebra.IsTranscendentalSeparable` (every
  finitely generated subextension separably generated), `Algebra.IsSmoothAt.exists_isStandardEtale_mvPolynomial`,
  `Algebra.IsEtaleAt.exists_isStandardEtale`, `Ideal.height_le_spanFinrank`,
  `AlgebraicGeometry.IsProper.eq_valuativeCriterion`, `TauCeti.AlgebraicGeometry.IsModification` and
  `.birational`, `exists_blowup_extension`, `isIso_blowupToBase_restrict_of_disjoint_support`,
  `isProper_blowupToBase`, `existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`,
  `TauCeti.Excellence.IsGRing`, `TauCeti.Excellence.regularLocus`,
  `TauCeti.Excellence.IsUniversallyCatenary`, `TauCeti.Ring.IsNagata`,
  `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`. Neither pin has quasi-excellence, integrality of a
  blow-up, a modification instance for a blow-up, the Abhyankar inequality for local rings, monomial
  valuations or local blow-ups.
- Sibling citations checked at their current text: 40 sections in 11 roadmaps
  (LocalFieldsRamificationPartII Conventions, §§2.1, 2.3, 5.1, 5.2, 5.3 on main;
  DefectOfValuedFields Conventions, §§2.1, 2.3, 8.1, 8.4 and
  IntegralClosureOfIdealsAndReductionsPartII Conventions, §§8.1 (a)–(c), 9.6, 12.2, 12.5 (c), 12.7 (c),
  12.9 at their open heads; ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7;
  AdicCoefficientsAndComparisonsPartII Layer PA.0 §§0.8, 0.10, 0.11, 0.12, Layer PA.1 §1.3 and
  Layers PA.1, PA.4, PA.6;
  SchemeAndStackFoundations §§0.21, 4.11, 4.13, 4.16, 4.17, 4.20 on main and at its open revision, same
  numbers; ArcTopologyAndDescent §0.7; EllipticKTheory §6.4; LogicAndDefinabilityInNumberTheoryPartII
  §1.3b; ClassicalAdicEtaleCohomology §2.4; LogCalabiYauPairs §3.2 at its open head). All exist and say
  what they are cited for. LogCalabiYauPairs is named in the scope section only, not as a supplier.
- Ownership: searched every roadmap on main and at the open heads for the order valuation of a
  regular local ring, Sally's theorem, quadratic transforms, quasi-monomial and monomial valuations,
  the Abhyankar inequality for local rings, local uniformization, Perron transforms and Tags 02ND and
  080B. No second owner: IntegralClosureOfIdealsAndReductionsPartII lists quasi-monomial valuations
  beyond its §12.9 as outside it; the two special cases of §1.2 are the ones the scope section names.
  No `Suggested.lean` name of this package is declared by a roadmap I could read.
- Locators verified in the texts this round: 22 (T24 §2.1.1, Lemma 2.1.3, §2.1.4, Definitions 2.1.6,
  2.1.9, Remark 2.1.11, Lemmas 2.2.2, 2.2.4, 2.2.6, Theorem 2.3.1; NS14 Theorem 1.1, Lemmas 2.18,
  2.19, §3.1; KK05 §1, Theorems 1.1, 1.2; KK09 §1, Theorem 1.6; HS06 Theorems 6.6.7 on printed
  pp. 132–133, 6.7.9, 8.8.1 with Lemma 8.8.2, 14.5.2; stacks Tags 02ND, 080B, 080M).
- Checks tested: all 83 bullets; computations for the changed and the new ones are in the table.
- Policy: the pull request changes only the package folder; no pull-request numbers, process words,
  machine paths or extraction line numbers in the README, the Lean file or the manifest.

## Not verifiable

- A65 §4 Theorem 2, A56v Lemma 12 and Theorems 1 and 3, Z40 Theorem 2, Z44r Theorem U1, E79: cited by
  locator only (uncertified); not read.
- C22 Theorems 1.1–1.3 and the lemmas of its §4, dMN20 Theorem 2.1, JM12 Propositions 3.1 and 3.7, MN15
  Lemma 2.4.3 and Proposition 2.4.4, K00 Theorems 6.2, 15.1, 20.3, KK05 Theorems 4.1 and 5.3: not
  reopened this round; the README statements were tested on instances only, and the earlier passes
  record them as read.
- No Lean was run; the truth of the Lean statements rests on the computations above and on the
  elaborated types supplied with the job.

## Source issues

- **Error** in KK09 at Theorem 1.6 (arXiv v1 numbering): the source says smooth uniformizability over the valuation ring of the base field makes the residue field extension separable; it should claim separability for the function field extension only; affects a stated result.
- **Misprint** in HS06 at the proof of Theorem 6.6.7, printed p. 133: the source says the reduction by a transcendental residue is made when the residual transcendence degree exceeds one; it should say when it is positive; affects the proof.
- **Misprint** in NS14 at the proof of Theorem 1.1, §3.1, equation (20): the source says a transformed generator with index r+1, which the blow-up along the first r parameters does not define; it should be the untransformed generator; affects the proof.
- **Gap** in T24 at Definition 2.1.9 with the conventions of §1.3: the source says desingularizations are cofinal among all blow-ups, the empty one along the whole scheme included; it should exclude that centre; affects nothing.

Source independence: 20 passages compared with 6 sources (T24, NS14, KK05, KK09, HS06, stacks), none shared beyond statements and definitions the mathematics forces (longest common run about ten words, the definition of uniformizability over a base in §3.4 against KK09 §1); largest share KK05, 17 of 116 citations; contents compared with KK05 (its §§1–5 against Layers 0–7): independent, only §4.3 and §§5.1–5.2 draw on its §§4–5.

Research link: Layers 5 and 7 state the theorems of Knaf–Kuhlmann 2005, Cutkosky 2022, Novacoski–Spivakovsky 2014 and Temkin 2024 on local uniformization of Abhyankar valuations and reduction to height one, cases of a problem open in positive characteristic (T24 Conjecture 2.1.10); rests on the sources read at their locators.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "16b3f5195e46ac3d33e387b972abb41789666ecc", "job": "RT-LocalUniformization~2a", "model": "fable", "worker": "chris-x26"} -->
