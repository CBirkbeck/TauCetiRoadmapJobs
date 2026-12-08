<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27355#issuecomment-7504377765 -->
Red team round 1 pass b (claude) of b767668

Verdict: needs_changes

**Source independence:** 46 passages compared with 14 sources, none shared beyond hypothesis lists the mathematics forces (longest common run about nine words, the hypotheses of T24 Lemma 2.2.6 in §7.2); largest share KK05, 13 of 100 locators; contents compared with KK05 (its §§1–5): independent, its §4 and §5 feed parts of Layers 4 and 5 only, and Layers 0–3, 6, 7 have no counterpart there.

**Research link:** Layers 5 and 7 state the theorems of Knaf–Kuhlmann 2005, Cutkosky 2022, Novacoski–Spivakovsky 2014 and Temkin 2024 on local uniformization of Abhyankar valuations and reduction to height one; Layer 1 is the monomial valuation of Jonsson–Mustaţă 2012 and Mustaţă–Nicaise 2015. Rests on the README's sources, read at their locators.

1. **F01** (P2) The separatedness hypothesis of §6.4 and of `hasLocalUniformization_of_dim_le_three` is not needed: the statement is local at the centre point and holds on every integral Noetherian quasi-excellent scheme of dimension at most three

   A reader of §6.4 (README line 1049) and of the Lean headline (Suggested.lean line 251, hypothesis
   `hsep`) is told that local uniformization in dimension three is known only on separated schemes, and
   the second Check of §6.4 (line 1063) reinforces it: the affine plane over `ℤ` with doubled zero
   section "is outside the statement". The conclusion nevertheless holds there, so the headline is
   stated below what the roadmap's own suppliers give, and a consumer working on a non-separated
   threefold is turned away for no reason.

   How I know. Let `X` be integral, Noetherian, quasi-excellent, of dimension at most three, and
   `c : Spec V → X` a centre with centre point `x`. Take an affine open `U ∋ x`. The preimage `c⁻¹(U)`
   is an open of `Spec V` containing the closed point, hence all of `Spec V`, so `c` factors through
   `U`. Now `U` is integral, Noetherian, quasi-excellent (the definition of
   `IsQuasiExcellentScheme` is on affine opens), separated, of dimension at most `dim X ≤ 3`, with the
   same function field and `O_{U,x} = O_{X,x}`. AdicCoefficientsAndComparisonsPartII §§PA.0.10–PA.0.12
   apply to `U` (§PA.0.12 asks for separatedness, which `U` has), so (d) of §3.2 holds for `U`, and (a)
   of §3.2 for `O_{U,x} = O_{X,x}` follows. (a) is a statement about the stalk and `V` only, so it is
   (a) for `X`; and since §3.2 proves (a) ⇔ (c) ⇔ (d) for every integral Noetherian scheme, the four
   forms hold on `X` as well. On the instance of the Check (the doubled plane over `ℤ`, any centre):
   `U` is one of the two copies of `Spec ℤ[x, y]`, regular, and `HasLocalUniformization` holds with
   `s = ∅`.

   Smallest repair. In §6.4 delete "separated if of dimension three"; add to the route one sentence
   ("replace `X` by an affine open neighbourhood of the centre point, through which `c` factors; it is
   separated, and (a) of §3.2 only sees the stalk"), keep "proper in dimension three" for that affine
   open; reword the second Check so that it says the doubled plane is covered through an affine
   neighbourhood although §PA.0.12 does not apply to it globally. In `Suggested.lean` drop the
   hypothesis `hsep` and the words "separated if its dimension is three" from the docstring of
   `hasLocalUniformization_of_dim_le_three`. The module docstring's line for Layer 6 needs no change.

One finding (P2), two small corrections and one format note. The whole of
`packages/LocalUniformization/README.md` (1437 lines) and of
`packages/LocalUniformization/Suggested.lean` (298 lines) was read.

## C01 — The second Check of §5.2 names a valuation by `v(x) = 1/2` alone, which does not determine it

In §5.2 (README line 869) "`F = ℚ(x)` with `v(x) = 1/2` over the `p`-adic `ℚ`" is used as an
instance with `Γ_V/Γ_ℚ ≅ ℤ/2` that only the torsion-free hypothesis excludes. Since `2v(x) = v(p)`,
the value of `x` does not fix the valuation: `x²/p` is a unit whose residue may be transcendental or
algebraic over `𝔽_p`. With transcendental residue (the valuation giving a polynomial the least value
of its terms) one gets `rr(Γ_V/Γ_ℚ) = 0`, `trdeg(κ_V/𝔽_p) = 1`, no transcendence defect and quotient
`ℤ/2`, as the Check intends; with algebraic residue the valuation has transcendence defect and is
excluded for another reason. Say which one is meant: "the valuation of `ℚ(x)` giving `Σ aᵢxⁱ` the
value `min(v_p(aᵢ) + i/2)`".

## C02 — §7.2 quotes Temkin's key lemma with "some blow-up" on a scheme that need not be integral, while §3.3 defines "blow-up" only for integral schemes and nonzero ideals

In §7.2 (README line 1110) `X` is any Noetherian scheme, and the blow-up constructed is along
`V(t₁, …, t_n, a)`; §3.3 (line 592) restricts the word, "in this section", to integral `X` and
nonzero ideal sheaves of finite type, and §7.3 then needs the centre of §7.2 to be of that kind when
`X` is integral. It is: in the use made by §7.3 the coarsening is nontrivial, so `n = dim O_{X,η} ≥ 1`
and `t₁ ≠ 0`. One sentence in §7.2 or in the route of §7.3 saying so ("for integral `X` and `n ≥ 1`
the centre `V(t, a)` is not all of `X`, so this is a blow-up in the sense of §3.3") closes the step;
nothing stated is affected.

## N01 — In §7.2 the letter `Z` is the centre of the blow-up in the statement and `W = Spec C` plays the role the source gives to its `Z`

One line in the route saying that `Z = V(t₁, …, t_n, a)` (respectively `V(t₁, …, t_n, a²)`) would
let a reader match the statement's `Bl_Z(X)` with the route (README lines 1113, 1122).

## The adversarial pass: values computed

Lean declarations (10 theorems, 7 definitions); the elaborated type of each of the 17 was compared
with its README statement, and no binder or instance is lost.

| Declaration (context) | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| `rationalRank_add_trdeg_le_ringKrullDim` (`R` Noetherian local domain, `K` fraction field, local hom `R → V` over `K`) | `R = K` (dim 0); `k[x,y]_{(x,y)}` with order valuation; weights `(1, √2)`; arc `y = s(x)`; composite of order valuation with `(y/x)`-adic; non-Noetherian `R = V`, weights `(1, √2)` | `0+0 ≤ 0`; `1+1 = 2`; `2+0 = 2`; `1+0 < 2`; `2+0 = 2`; `2 > 1` (excluded by Noetherian) | true as typed; agrees with README §0.3 and HS06 Theorem 6.6.7 |
| `free_and_fg_of_rationalRank_add_trdeg_eq` | weights `(1, √2)`: `Γ = ℤ + ℤ√2`; order valuation: `Γ = ℤ`, `κ_V = k(y/x)`; `R = K`: `Γ = 0` | free of rank 2, `κ_V = k`; free of rank 1, residue field generated by `y/x`; zero module free and finite, `⊤` generated by `∅` | true; first equality clause only, as README says |
| `existsUnique_monomialValuation` (`d = dim R`, `y` generating `m`, `α ≥ 0`) | `d = 0`; `α = (1, √2)`, `y² − x³`; `α = (1,1)`; `α = (1,0)`, `x + y` and `y − y²`; `α = (0,0)`; `ℤ_{(p)}[y]_{(p,y)}`, `α = (1,1/2)`, `p − y²`; same ring, `α = (0,1)`, `c₀ + c₁p + c₂p²` with unit `cᵢ` | trivial valuation, unique; `min(2√2, 3) = 2√2`; `2`; `min(1,0) = 0` and `0`; all `0`; `min(1,1) = 1`; `p`-adic value of the sum is `0 < ∞`, so the sum is nonzero mod `y` and the value is `0 = min` | true; minimality checked for `α = (1,0,0)` against `w` = monomial in `(x, y+z, z)` with weights `(1,5,0)`: `v(y+z) = 0 ≤ 5` |
| `Dominates` | `V = K` on non-field `R`; `R = V` | centre `0 ≠ m`: false; centre `m_V`: true | determines the object; coincides with `≤` of `LocalSubring` on subrings |
| `IsLocalBlowup`, `HasLocalUniformization` | `s = ∅`, `V` dominating regular `R`; cusp `k[t²,t³]_{(t²,t³)}`, `s = {t}`; `k[x,y]_{(x,y)}`, order valuation, `s = {y²/x²}` | `S = R`, regular; `S = k[t]_{(t)}`, regular; `S` one-dimensional with residue field `k(w) ≠ k(y/x)`, not a DVR | as README §§2.1, 2.2, 3.1 |
| `IsCentre` | doubled origin, `V = k[t]_{(t)}`; trivial `V = K` | two centres; the generic point | as Conventions |
| `hasLocalUniformization_tfae` | trivial `V`; `I = ⊤`; `I = ⊥` excluded; `Y` not assumed integral in (d) | stalk `K`, regular, all three hold; blow-up is `X`; empty blow-up carries no lift; a regular stalk of `Y` is a domain through the unique point over the generic point of `X`, fraction field `K` | true as typed |
| `IsUniformizable` | trivial `V`; `A¹_ℚ`, `V = ℚ[t]_{(t)}`; `A²`, order valuation, `I = (x², y²)` | `J = I`, stalk a field; every nonzero ideal invertible, blow-up an isomorphism; `Bl_I` not regular at the centre, must be dominated | matches T24 Definition 2.1.9 (1) with the centre `X` excluded |
| `exists_smooth_model_of_abhyankar` | trivial `V = F`; `k(x,y)`, weights `(1, √2)`; `k = 𝔽_p(t)`, `V` at `x^p − t` | `S = F`, `n = 0`; `S = k[x,y]_{(x,y)}`, `n = 2`; residue field not separably generated: excluded | true; KK05 Theorem 1.1 |
| `exists_smooth_model_of_charZero` | cusp branch over `ℚ`, `Z = {y/x}` | `S = ℚ[y/x]_{(y/x)}` | true; K00 Theorem 15.1 |
| `IsQuasiExcellentRing`, `IsQuasiExcellentScheme` | zero ring (empty affine open); field | G-ring and J-2 by the supplier's tests | same bodies as SchemeAndStackFoundations §0.21 |
| `isUniformizable_of_charZero` | `A¹_ℚ`; trivial valuation | uniformizable in both | true via ResolutionOfSingularitiesCharacteristicZero §7.5 and Tag 080B |
| `hasLocalUniformization_of_dim_le_three` | doubled plane over `ℤ` | conclusion holds through an affine open; `hsep` fails | R01 |
| `hasLocalUniformization_of_height_one` | height 0 (fields: regular); `p = m` in the composite (quotient is `κ_R`); `s = ∅` in `hloc` | base case trivial; `R/p` a field, regular; `Localization.AtPrime` of a copy of `A`, then `hequiv` | true; NS14 Theorem 1.1 (NS14 lines 61, 697–800) |
| `isUniformizable_of_height_one` | height 0 on a closed integral `Y`; `n = dim O_{X,η}` | every blow-up is a desingularization; `n ≥ 1` since the coarsening is nontrivial | true; T24 Theorem 2.3.1 (T24 line 392) |

README targets (34 read). Rows not repeated from the table above:

| Target | Instances tried | Values | Result |
| --- | --- | --- | --- |
| 0.1 | lexicographic `v(x) = (1,0)`, `v(y) = (0,1)` | `p = (x)`, `V̄ ∩ k(y)` is `y`-adic | holds |
| 0.2 | `ℤ + ℤ√2`; `ℤ²` lex | height 1, rr 2; height 2, rr 2 | holds |
| 0.3 route | `p = m` case; `0 ≠ p ⊊ m` case; real case | bounds add to `ht p + dim R/p ≤ dim R`; count of values `≥ cγ^r` against `λ ≤ Cn^d` | sound; third clause follows since `h ≤ rr` and the equality case give successive quotients `≅ ℤ` |
| 0.4 | `k[x,y]_{(x)}`; `k[x,y]_{(x,y)}` | `1+1 = 2`; `2+0 = 2` | holds |
| 1.1 | `x² = x·x` | not admissible; lowest-degree part of an admissible expansion has degree `e` | holds |
| 1.3 | `k[x,y]_{(x,y)} ⊊ k[x,y/x]_{(x,y/x)}`; `k[x,y]_{(x)}` | `ℓ(mS) = 1 < 2`; dimension 1, no domination | holds |
| 2.1 | order valuation, `u₀ = x` and `u₀ = y`; prime `(x, y/x − 1)` | both give `k[x,y/x]_{(x)}`; contains a unit of `V` | holds |
| 2.2 | weights `(1, √2)`; order valuation; centre `(x², y²)` | dimension 2, `v(y/x) = √2 − 1`; dimension 1; residue fields `k(w) ⊊ k(y/x)`, not regular | holds |
| 2.3 | cone `z² = xy`, `p = (x,z)` | `R_p` a DVR, `R/p = k[y]_{(y)}`, `R` not regular | holds |
| 2.4 | `T = k[x, y/x²]_{(x, y/x²)}` | chain of length 2 | holds |
| 2.5, 5.4 | order valuation; `(1, √2)`; arc | `1+1`; `2+0`; `1+0 < 2` | holds |
| 3.2 route | (b) ⇒ (c) with Tag 080M, `U = D(c)`, `V = Spec A` | centre off `D(c)` | sound |
| 3.3 | composite centre `Z₁ ∪ f₁(Z₂)`; `f₁⁻¹f₁(Z₂) ⊆ Z₂ ∪ f₁⁻¹(Z₁)` | preimages agree | sound |
| 3.4, 3.5 | `𝔽_p(t)`, `x^p − t`; `R = V_E` non-Noetherian; `ℚ(t)(√(1+t))`; `ℚ(t)(√t)` | smooth with inseparable residue field; `O_{X,x} = V_E`; étale; `e = 2` | holds |
| 4.1 | `M₁ = z₂`, `M₂ = z₁²`, values `(1, √2)` | `z₁′z₂′²` divides `z₁′²z₂′²` | holds; dMN20 Theorem 2.1 |
| 4.2 | `√2 − 1` in `(1, √2 − 1)`; `(1,−5)` in `((1,−5),(0,1))` | `(0,1)`; `(1,0)` | holds |
| 4.3, 4.4 | `k(x)`, `v(x) = 1`; trivial valuation; discrete `V ∩ K` reached by an infinite quadratic sequence (arc) | dimension `1 = ρ`; `0 = ρ`; `r = u·xᵉ` with `u` a unit of some `R_n` | holds; the restriction of case (2) to dimension two is as the README says (KK05 line 517) |
| 5.1–5.3 | Gauss valuation over `ℤ_{(p)}`; Corollary 5.2 at `x^p − t` | centre of dimension `0 + 1`; residue field `L` | holds; C01 for the second Check of 5.2 |
| 5.5 | basic open set, `aᵢ` unit, `aᵢ ∉ V₀`, `bⱼ` | Rees valuation of `m_q` lies in the set; `1 + (n−1) = n` | sound |
| 5.6 | `𝔽_p(t)(x)` at `x^p − t` | smoothly uniformizable, residue field inseparable | holds; the source's residue assertion fails |
| 6.1–6.3 | cusp; `V(xy(x−y))`; `J` the unit ideal with `W = V(y² − x³)` | smooth model; `E` alone at the centre; centre off `V(J)` breaks the log form | holds; gap as declared |
| 6.4 | doubled plane | R01 | R01 |
| 7.1 | `R_p` for the lexicographic valuation | does not dominate `R` | holds |
| 7.2 | cone, `Y = V(x,z)`, `t = z`, `a = y`; centre `(x,z)`; centre `V(z)` | chart `k[y, z′]`, strict transform `V(z′) ≅ Y`; strict transform empty; identity | holds |
| 7.3 | class of Noetherian quasi-excellent `ℚ`-schemes | hypothesis and conclusion hold | holds |

Dependency check:

    depcheck: 45 roadmaps, 197 edges, 0 problem(s)

No UPWARD or CYCLE line. The declared gap `gap:principalization-by-blowups` has the same slug in
`design/plan.json` and under the supplier's subsection of the README; it is precise and asks for
what ResolutionOfSingularitiesCharacteristicZero §7.7 does not state (§7.7 asserts a projective
birational modification and says nothing of its centres).

Headline theorems (README Summary 1–4) and their Lean statements: 1 ↔
`rationalRank_add_trdeg_le_ringKrullDim`, `free_and_fg_of_rationalRank_add_trdeg_eq`; 2 ↔
`existsUnique_monomialValuation`; 3 ↔ `exists_smooth_model_of_abhyankar`,
`exists_smooth_model_of_charZero`; 4 ↔ `hasLocalUniformization_of_height_one`,
`isUniformizable_of_height_one`. The logarithmic forms are named in the module docstring as not
statable, and the pins confirm it (no strict normal crossings divisor on schemes in either library).
No declaration follows from the definitions or from one library lemma; the seven definitions are
each used by a headline. No padding found.

Ownership against open work: searched, by object, the roadmaps on main and the heads of the open
roadmap pull requests for the Abhyankar inequality for local rings, monomial and quasi-monomial
valuations, Perron transforms, local blow-ups, Sally's theorem, quadratic transforms and the five
definitions of `Suggested.lean`. The field form of the inequality is LocalFieldsRamificationPartII
§5.3 (cited); `v_w` on polynomial rings is IntegralClosureOfIdealsAndReductionsPartII §12.9 and
`v_{c,w}` is LogCalabiYauPairs §3.2 (both named as special cases in the scope section);
IntegralClosureOfIdealsAndReductionsPartII lists quasi-monomial valuations of regular local rings
as outside its scope. No second owner, and no fully qualified name of `Suggested.lean` is declared
elsewhere (`IsQuasiExcellentRing` of SchemeAndStackFoundations lives in its own namespace).

Source independence: 46 passages compared with 14 sources, none shared beyond hypothesis lists the mathematics forces (longest common run about nine words, the hypotheses of T24 Lemma 2.2.6 in §7.2); largest share KK05, 13 of 100 locators; contents compared with KK05 (its §§1–5): independent, its §4 and §5 feed parts of Layers 4 and 5 only, and Layers 0–3, 6, 7 have no counterpart there.

Research link: Layers 5 and 7 state the theorems of Knaf–Kuhlmann 2005, Cutkosky 2022, Novacoski–Spivakovsky 2014 and Temkin 2024 on local uniformization of Abhyankar valuations and reduction to height one; Layer 1 is the monomial valuation of Jonsson–Mustaţă 2012 and Mustaţă–Nicaise 2015. Rests on the README's sources, read at their locators.

## Verified sound

- Declarations read: 17 of 17 (10 theorems, 7 definitions), each against its README statement and
  its elaborated type. Imports: `Mathlib` and five `TauCeti.*` modules, all present at the pin and
  all used. No `set_option`, no `lemma`, no sorry'd data.
- Targets read: 34 of 34, with every Check (81 bullets) evaluated; none false, none vacuous.
- Pinned declarations: the 34 Mathlib and 21 Tau Ceti names of the supplier contracts all exist at
  the pins; those the Lean file uses appear in its elaborated types, and the others were opened in
  the library with the stated content (among them `LocalSubring.ofPrime`,
  `LocalSubring.exists_le_valuationSubring`, `ValuationSubring.isMax_toLocalSubring`,
  `Algebra.IsSeparablyGenerated`, `Algebra.IsSmoothAt`,
  `Algebra.IsSmoothAt.exists_isStandardEtale_mvPolynomial`, `IsRegularLocalRing`,
  `Valuation.centerIdeal`, `Valuation.isPrime_centerIdeal`,
  `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase`,
  `TauCeti.AlgebraicGeometry.IsModification` and `.birational`, `TauCeti.Excellence.IsGRing` (which
  includes Noetherian), `TauCeti.Excellence.regularLocus`,
  `TauCeti.IsRegularLocalRing.of_quotient_nonZeroDivisor`). Neither library has the Abhyankar
  inequality for local rings, monomial valuations or local blow-ups.
- Sibling citations checked: 31 section citations in 9 roadmaps, each at its current text:
  LocalFieldsRamificationPartII Conventions, §§2.1, 2.3, 5.1–5.3 (main); DefectOfValuedFields
  Conventions, §§2.1, 2.3, 8.1, 8.4 (open head); IntegralClosureOfIdealsAndReductionsPartII
  Conventions, §§8.1 (a)–(c), 9.6, 12.2, 12.5 (c), 12.7 (c), 12.9 (open head);
  ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; AdicCoefficientsAndComparisonsPartII
  §§PA.0.8, PA.0.10–PA.0.12, PA.1.3 and Layers PA.1, PA.4, PA.6; SchemeAndStackFoundations §§0.21,
  4.11, 4.13, 4.16–4.20; ArcTopologyAndDescent §0.7; EllipticKTheory §6.4;
  LogicAndDefinabilityInNumberTheoryPartII §1.3b; ClassicalAdicEtaleCohomology §2.4;
  EtaleDualityAndPerverseSheavesPartII Layer 2. All exist and say what they are cited for.
- Locators verified in the texts: 46, in KK05 (Theorems 1.1, 1.2, 4.1, 5.3, Corollaries 1.3, 5.2,
  Lemmas 4.2, 5.1, §4 cases (1)–(3)), KK09 (§1 definitions, Theorem 1.6, Lemma 3.7), K00 (Theorems
  6.2, 15.1, 20.3), T24 (§2.1.4, Lemma 2.1.3, Definitions 2.1.6, 2.1.9, Remark 2.1.11, Lemmas 2.2.2,
  2.2.4, 2.2.6, Theorem 2.3.1), T13 (Remark 1.3.4), T08 (Theorem 1.1, Definitions 2.2.6, 2.2.10),
  NS14 (Theorems 1.1–1.3, Definitions 2.8, 2.21, 2.22, Lemmas 2.18, 2.19, §3.1), NS16 (Theorem
  3.1), C22 (Theorems 1.1–1.3), dMN20 (Theorem 2.1), JM12 (Propositions 3.1, 3.7), MN15 (Lemma 2.4.3,
  Proposition 2.4.4), Te14 (Definition 7.23), HS06 (Corollary 5.5.9, Propositions 6.6.4, 6.6.6,
  Theorem 6.6.7 on printed pp. 132–133, Lemma 6.6.8, Theorems 6.7.9, 8.8.1, Lemma 8.8.2, Definition
  14.5.1, Theorem 14.5.2, Theorem B.3.2), stacks (Tags 02ND, 080B, 080M).
- Policy: the pull request changes only the package folder; no pull-request numbers or process
  narrative in the README or docstrings; no machine path and no extraction line number in the
  README, the Lean file or `sources.toml`.

## Not verifiable

- A65 §4 Theorem 2, A56v Lemma 12 and Theorems 1 and 3, Z40 Theorem 2, Z44r Theorem U1, E79: cited
  by locator only (recorded as uncertified); the texts were not read.
- KK05 §4 case (2) in dimension above two rests on a theorem the source cites without statement; the
  README does not use it (it restricts to dimension two), so nothing depends on it.
- NS14 Lemmas 2.5, 2.9, 2.10, 2.12, 2.15, Corollaries 2.13, 2.14, 2.17, C22 Proposition 4.3, Lemma
  4.4, Theorems 4.9, 4.10, 4.14, NS16 §2, ELS03 Proposition 2.8, CP19 Proposition 4.6: found at the
  cited numbers, statements read only as far as their first lines; proofs not checked.
- No Lean was run in this pass; truth of the statements rests on the computations above.

## Source issues

- **Error** in KK09 at Theorem 1.6 (arXiv v1 numbering): the source says smooth uniformizability over the valuation ring of the base makes the residue field extension separable; it should be claimed only for the function field extension; affects a stated result.
- **Gap** in T24 at Definition 2.1.9 with the conventions of §1.3: the source says desingularizations are cofinal among all blow-ups, the empty blow-up along the whole scheme included; it should exclude the centre equal to the scheme; affects nothing.
- **Misprint** in KK05 at Theorem 1.1, printed p. 835: the source says every element of the finite set is a monomial; it should say every nonzero element, zero not being a unit times a product; affects nothing.
- **Misprint** in HS06 at the proof of Theorem 6.6.7, printed p. 133: the source says the first reduction is made when the residual transcendence degree exceeds one; it should say when it is positive; affects the proof.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b7676689139fcf0bb4d437ecc15c2325bb9d4c80", "job": "RT-LocalUniformization~1b", "model": "fable", "worker": "chris-x26"} -->
