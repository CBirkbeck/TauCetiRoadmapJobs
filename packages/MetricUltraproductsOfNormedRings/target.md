Verdict: design
Name: MetricUltraproductsOfNormedRings
Base: none
Owner: none

## Scope

A new roadmap. It is the general home of the reduced product of seminormed groups along a proper
filter, and of the metric ultraproduct, which is its case along an ultrafilter. Nothing on main, in
the open roadmap pull requests, on the board or in the pinned libraries owns this object in this
generality (see the report). The roadmap owns:

- the construction along a proper filter `F` on any index set `I`: bounded families modulo the
  families whose norms tend to 0 along `F`, with the seminorm `limsup_F ‖x_i‖`, the quotient-norm
  formula and completeness; the ring, module and algebra structures and the maps induced by
  uniformly bounded families of maps (Layer 1, §§1–2);
- the ultraproduct along an ultrafilter `U`: computing with representatives, diagonals, principal
  and countably complete ultrafilters, and the comparison with the algebraic ultraproduct (§3);
- the norm properties that pass along every filter or along ultrafilters only, units, fields and
  inner products (§4); compactness of sets of norm profiles of normed algebras with operators (§5)
  (Layer 2);
- what countable incompleteness adds: a diagonal choice along a filter, countable saturation for
  norm conditions, completeness, spherical completeness and dense subgroups (Layer 3, §§6–8);
- ultraproducts of normed fields: algebraic closedness, value groups, spherically complete
  algebraically closed valued fields with value group `ℝ_{>0}` containing a given valued field,
  polynomial norms at finite tuples, and finite p-bases with a distortion bound (Layer 4, §§9–10).

The four layers are the filer's and are named by their mathematics. The order is forced:
Layer 3 uses representatives (§3), and Layer 4 uses Layers 2–3.

**Not owned here**, imported by name and section or left out:

- Ultralimits of pointed pseudometric spaces: LengthSpacesAndPointedLimitsDictionary §1.7 (open pull
  request #6314, merge order 504). §1(e) states the isometry between `∏_U E_i` and the ultralimit of
  the pointed spaces `(E_i, 0)`. Through that isometry the metric facts are cited, not restated:
  existence of `lim_U` for bounded real families, completeness (for complete factors, and along
  countably incomplete `U` whatever the factors), constant families of proper spaces, principal
  ultrafilters, and the characterisations of countable incompleteness.
- First-order ultraproducts with Łoś's theorem (Mathlib `FirstOrder.Language.Ultraproduct`) and
  Keisler's ℵ₁-saturation (SaturationAndQuantifierElimination §0.4). Łoś's theorem and saturation
  for formulas of continuous logic are also left out; only their quantifier-free norm forms (§4(b),
  §7) are owned.
- The C*-specific theory of sequence algebras and ultrapowers: CStarAlgebras §5.4 and
  CStarClassification §5.1 (projection and unitary lifting, relative commutants, pure
  infiniteness). Tracial ultrapowers: VonNeumannAlgebras Layer 12 and FactorRigidity. Ocneanu
  ultrapowers: CategoricalOperatorAlgebras.
- Algebraic ultraproducts of valuation domains and arc-descent detection: ArcTopologyAndDescent
  §3.6. Ultraproducts of continuous rank lattices and of measured systems:
  ContinuousRankLatticesAndFiltrations §§11.4–11.5. Rescaled ultralimits of Hadamard spaces:
  ContinuousRankLatticesAndFiltrationsPartII §6.2. Set-theoretic ultrapowers and complete
  ultrafilters: MeasurableCardinalsAndUltrapowers.
- The notion of a spherically complete space: the library's `TauCeti.SphericallyCompleteSpace`
  (TauCeti/Topology/MetricSpace/SphericallyComplete.lean), with the theorems it proves. This roadmap
  adds the comparison conditions of §8(d) and the ultraproduct theorems.
- Finite representability and the local theory of Banach spaces, and ultraproducts of Banach
  lattices and of `C(K)` and `L_p` spaces (Heinrich, §6, Proposition 3.2, Theorem 3.3). Residue
  fields of metric ultraproducts of valued fields (Hils–Ludwig, Proposition 3.10). The collection's
  potent arcs, diagonal data and diagonal-stable subfields: those are ResolutionInPositiveCharacteristicPartIV
  §4, a target on the board that cites this roadmap.

**Changes from the filed wording.** The design should make these changes. The filed text is
otherwise at the right generality: arbitrary index sets and filters, seminormed groups, and rings
that need be neither commutative nor normed.

- (G1) Spherical completeness (§8). Use the library class `TauCeti.SphericallyCompleteSpace`, which
  is condition (iv) of §8(d) (every decreasing sequence of closed balls has a common point), as the
  only class. The conditions (i) and (i′) of the filing are predicates of §8(d). Add to §8(d) the
  implication (i) ⇒ (iv) in every pseudometric space: if `B(c_m, r_m) ⊆ B(c_n, r_n)` for `n ≤ m`,
  then `d(c_n, c_m) ≤ r_n`. §8(b) concludes (i), and so the library class. §8(c) assumes (i) for
  `U`-most factors, which is the library class for ultrametric factors by (d). The filed wording
  "spherically complete" does not say which condition it means for factors that are not
  ultrametric, and its route uses (i). The collection's Lean takes (i′) as its class, and
  ResolutionInPositiveCharacteristicPartIV §3(c) follows it; both are covered by §8(d).
- (G2) Cite LengthSpacesAndPointedLimitsDictionary §1.7 through the isometry of §1(e) for §8(a), for
  the last sentence of §3(c) and for §6(a), with no second route. The filing repeats the route of
  §6(a); that repetition is dropped.
- (G3) §9(c) and the first sentence of §9(d) are stated for families, not for one field.
  - If `|K_i^×| = ρ^ℤ` for `U`-most `i`, then `|(∏_U K_i)^×| = ρ^ℤ`, for every `U`.
  - If the `K_i` are nontrivially valued and algebraically closed for `U`-most `i`, and `U` is
    countably incomplete, then `∏_U K_i` is a spherically complete, algebraically closed valued
    field with value group `ℝ_{>0}`.

  The ultrapower statements become their constant cases. The extension of a given valued field
  `L` still goes through the ultrapower of an algebraic closure of its completion.
- (G4) The p-basis transfer in §10(c) is stated for families. Let `K_i` be normed fields of
  characteristic `p` for `U`-most `i`, with p-bases `x_i = (x_{i,1}, …, x_{i,r})` of one length
  `r`, distortion at most `a`, and `C^{-1} ≤ ‖x_{i,j}‖ ≤ C` for `U`-most `i`. Then the classes
  `[x_j]` form a p-basis of `∏_U K_i` with distortion at most `a`; with `a = 1` they form a
  valuation p-basis. The ultrapower `K → K^U` of a complete `K` is the constant case. The two norm
  bounds are needed:
  - in `𝔽_p((t))` with `|t| = 1/2`, the p-bases `(t^(1+ip))` have distortion 1, but their class
    in the ultraproduct is 0;
  - without the upper bound the family is not bounded.
- (G5) Distortion has one owner. The finite-distortion lemma says that a complete normed field of
  characteristic `p` with a finite p-basis satisfies `‖c_e^p x^e‖ ≤ a‖Σ_e′ c_e′^p x^e′‖` for some
  `a`. It is the first clause of §10(c). ResolutionInPositiveCharacteristicPartIV (#40713, a board
  target) also proposes it, as an addition to PadicDifferentialEquationsAndRigidCohomology
  §RD.0.48, while citing this roadmap's §10. The design should state "distortion" and this lemma
  once. They belong in §10 here, since that part cites §10, unless the board settles on the
  §RD.0.48 addition first, in which case §10(c) cites it.

## Final targets

The status of every target is T1: the route is complete from Mathlib, the cited roadmaps and earlier
targets. Each route is written in the filing (issue #40681), and the design writes it in its own
words. `F` is a proper filter, `U` an ultrafilter, and `[x]` the class of a family. "OAI" means the
OAI26lib key, cited by file and line below `lean/OAI`; there it marks a formal form of the
statement, for the form named.

1. **Reduced products of seminormed groups** (§1). The bounded families of seminormed groups
   `(E_i)_{i∈I}` form a group `ℓ∞(E)`. On it, `p_F(x) = limsup_F ‖x_i‖` is a seminorm with
   `p_F ≤ ‖·‖_∞`, and its zero set `N_F` is a subgroup closed for `‖·‖_∞`. Define
   `∏_F E_i = ℓ∞(E)/N_F`, normed by `p_F`.
   - (b) `p_F` is the quotient seminorm of `‖·‖_∞` modulo `N_F`.
   - (c) Families that agree for `F`-most `i` have one class, and families bounded only for
     `F`-most `i` have one class however they are completed.
   - (d) `∏_F E_i` is complete when `E_i` is complete for `F`-most `i`.
   - (e) The cases: `F = {I}` gives `ℓ∞(E)` modulo its null families; the cofinite filter on `ℕ`
     gives `ℓ∞/c₀`; a principal filter gives the metric quotient of one factor; an ultrafilter
     gives the metric ultraproduct, normed by `lim_U ‖x_i‖`, which is isometric to the ultralimit
     of the `(E_i, 0)` (LengthSpacesAndPointedLimitsDictionary §1.7).

   Sources: Heinrich, Definition 2.1 (p. 74) and the norm formula (p. 75); Daws, §1.1; García-Lirola
   and Grelier, §2.1; Mihara, Proposition 2.7. OAI: Ultraproduct/Basic.lean:41–178 has (c) for
   ultrafilters and seminormed commutative rings with `‖1‖ ≤ 1`; RankCircuits/Virtual/Profiles.lean:32
   has the limsup seminorm.
2. **Rings, modules, algebras, bounded maps** (§2).
   - (a) If `sup_i ‖1_{R_i}‖ < ∞`, then `∏_F R_i` is a normed ring with
     `‖1‖ = limsup_F ‖1_{R_i}‖`, commutative when every `R_i` is. If the norms satisfy
     `‖xy‖ ≤ C‖x‖‖y‖` instead, the reduced norm is scaled by `C`.
   - (b) Modules over reduced products of rings, with `‖a·m‖ ≤ ‖a‖‖m‖`. Seminormed `k`-algebras
     give normed `k`-algebras, and `‖c x‖ = ‖c‖‖x‖` passes. Reduced products of Banach algebras are
     Banach algebras.
   - (c) Additive maps `T_i` with `‖T_i x‖ ≤ C_i‖x‖` and `sup C_i < ∞` induce `T` with
     `‖T‖ ≤ limsup_F C_i`. Linearity passes, and so do contractivity, norm preservation and
     multiplicativity for `F`-most `i`. The construction is functorial and independent of the
     family off a set of `F`. Biadditive maps with one constant behave the same way.
   - (d) Over a nontrivially normed field `k`, along `U`, the operator norm of `(T_i)_U` is
     `lim_U ‖T_i‖`.

   Sources: Heinrich, Proposition 3.1 (p. 76) and Definition 2.2 (p. 75); Daws, §1.1; Mihara,
   Proposition 2.7; CStarClassification §5.1 (comparison). OAI: Ultraproduct/Basic.lean:100–178,
   Ultraproduct/Map.lean:50–141.
3. **Ultraproducts: representatives, diagonals, special ultrafilters** (§3).
   - (a) Norms and distances are limits along `U` of those of representatives. `‖[x]‖ < r` gives
     `‖x_i‖ < r` for `U`-most `i`, and `[x] ≠ 0` gives `x_i ≠ 0` for `U`-most `i`. Terms built
     from ring operations and maps as in 2(c) are computed coordinatewise.
   - (b) Contractive homomorphisms `f_i : A → R_i` induce a contractive homomorphism into `∏_U R_i`.
     The diagonal preserves norms along every proper filter, and `y` represents `Δ(x)` if and only
     if `y_i → x` along `U`.
   - (c) For a principal `U`, the product is the metric quotient of one factor. For a countably
     complete `U` and normed factors it is the algebraic ultraproduct, and the norm is attained for
     `U`-most `i`. For proper `E`, the diagonal is onto (cited).
   - (d) For seminormed rings with `sup ‖1‖ < ∞` and the algebraic ultraproduct `R*`, the classes of
     families bounded for `U`-most `i` form a subring `R*_fin`, the null ones form an ideal
     `R*_inf`, and `R*_fin/R*_inf ≅ ∏_U R_i` as rings. For normed fields, `R*_fin` is a valuation
     ring of the field `R*` with maximal ideal `R*_inf` and residue field `∏_U K_i`.

   Sources: Heinrich, Proposition 1.5 (p. 74) and p. 75; García-Lirola and Grelier, Fact 2.1(d),
   (e); Mihara, Corollary 2.8; Hils and Ludwig, Theorem 3.6 and Lemma 3.7(1). OAI:
   Ultraproduct/Basic.lean:192–352, Map.lean:50–88.
4. **Properties that pass** (§4).
   - (a) Along every proper `F`, these pass: `‖1‖ ≤ 1` and `‖1‖ = 1`; identities between terms;
     the ultrametric inequality; power-multiplicativity; the C*-identity for coordinatewise
     isometric involutions; `‖cx‖ = ‖c‖‖x‖`.
   - (b) Along `U`, every closed norm condition `φ(‖t_1(a)‖, …, ‖t_m(a)‖) ≥ 0` passes, with `φ`
     continuous and the `t_j` terms. Hence multiplicativity passes, and the parallelogram law, so
     ultraproducts of real or complex inner product spaces are inner product spaces with
     `⟨[x], [y]⟩ = lim_U ⟨x_i, y_i⟩`, and Hilbert spaces when the factors are complete.
   - (c) Units: if the `x_i` are units for `U`-most `i` with inverses bounded there, then `[x]` is
     a unit. Conversely, for complete normed rings with `‖1‖ ≤ 1`, `U`-most `x_i` are units with
     `‖x_i^{-1}‖ ≤ 2‖b_i‖`.
   - (d) Ultraproducts of normed fields are normed fields, valued fields stay valued fields, and
     the characteristic passes. Limits of norms are norms.

   Sources: Heinrich, Proposition 3.1; Daws, §1.1; Hils and Ludwig, Theorem 3.6; Farah, Hart and
   Sherman, Proposition 4.3 (p. 9; Łoś's theorem for continuous logic, of which (b) is the
   quantifier-free case). (a) for the ultrametric inequality and power-multiplicativity, and (c),
   are proved here. OAI: Ultraproduct/Basic.lean:361–426, RankCircuits/Virtual/Profiles.lean:32–47,
   Ultraproduct/Map.lean:147–176.
5. **Compactness of norm profiles** (§5). Consider structures `(A, φ, a)`: a seminormed `k`-algebra
   with `‖1‖ ≤ 1`, contractive `k`-linear operators `φ_s` (`s ∈ S`) and elements `‖a_j‖ ≤ 1`
   (`j ∈ J`). The profile `(‖w(a)‖)_{w∈W}` over words lies in the compact product
   `P = ∏_w [0, b(w)]`.
   - (a) The profile of an ultraproduct is the `U`-limit of the profiles of its factors.
   - (b) If a class is closed under ultraproducts up to profile, its set of profiles is closed in
     `P`, hence compact.
   - (c) Such classes include: commutative, ultrametric, power-multiplicative or multiplicative
     algebras and conjunctions of these; classes given by identities; classes given by closed
     profile conditions; and their complete members. A class closed under reduced products contains
     the limsup profile along any `F`.

   Proved here; no source read states (b) for profiles. OAI: RankCircuits/Virtual/Profiles.lean:197 (`compact`),
   RankCircuits/Spectrum/Model.lean:105, EllipticRank/Apex/Hoist/Bool.lean:61.
6. **Countably incomplete ultrafilters and a diagonal choice** (§6).
   - (a) Principal ultrafilters are countably complete, and nonprincipal ultrafilters on countable
     sets are countably incomplete. This is cited from LengthSpacesAndPointedLimitsDictionary §1.7
     and MeasurableCardinalsAndUltrapowers §1.1.
   - (b) For any filter `l` and any `n : I → ℕ` tending to infinity along `l`, take decreasing
     families of subsets `P_m(i) ⊆ X_i` that are nonempty for `l`-most `i`, for each `m`. Then one
     family `(x_i)` lies in `P_m(i)` for `l`-most `i`, for every `m`.

   Sources: Heinrich, p. 73; García-Lirola and Grelier, §2.1. OAI: Ultraproduct/Completeness.lean:28–68.
7. **Countable saturation for norm conditions** (§7). Let `U` be countably incomplete and the
   `R_i` seminormed rings with `sup ‖1‖ < ∞` (or groups, modules, algebras). Take countably many
   conditions `Φ_m(x) ≤ 0` in finitely many variables with parameters, where each `Φ_m` is a
   continuous function of norms of terms. If every finite part is approximately solvable within the
   norm bound `C + ε`, then the whole set is solvable exactly within `C`. Applications: relative
   commutants in the ultrapowers of CStarClassification §5.1. Comparison: SaturationAndQuantifierElimination §0.4.

   Sources: Farah, Hart and Sherman, §4.4 and Proposition 4.11 (p. 12; ultrafilters on `ℕ`);
   the general form is proved here. OAI: Saturation/Diagonal.lean:33–46 (a packaged diagonal along
   `Filter.hyperfilter ℕ`).
8. **Completeness and spherical completeness** (§8, with G1).
   - (a) Completeness: cited from LengthSpacesAndPointedLimitsDictionary §1.7 through 1(e), with
     §1(d).
   - (b) For countably incomplete `U`, `∏_U E_i` satisfies (i), hence the library class, whatever
     the seminormed groups `E_i` are.
   - (c) For every `U`, (i) passes from `U`-most factors to `∏_U E_i`.
   - (d) In every pseudometric space, (i) ⇒ (iv), (iv) ⇒ completeness, and proper spaces satisfy
     (i). For ultrametric spaces, (i) ⇔ (i′) ⇔ (ii) ⇔ (iii) ⇔ (iv); the library proves
     (iii) ⇔ (iv) and (iv) ⇒ (ii).
   - (e) For countably incomplete `U`, dense subgroups give the same ultraproduct.

   Sources: Heinrich, p. 75; García-Lirola and Grelier, Fact 2.1(a), (b). (b), (c) and (i), (i′) are
   proved here. OAI: Ultraproduct/Completeness.lean:122–130, SphericalCompleteness.lean:26–71.
9. **Algebraic closedness and value groups** (§9, with G3).
   - (a) For every `U`, ultraproducts of normed fields that are algebraically closed for `U`-most
     `i` are algebraically closed; archimedean factors are allowed.
   - (b) Value groups: if a real `r > 0` lies in `|(∏_U K_i)^×|`, then for every `ε > 0`,
     `|K_i^×|` meets `(r − ε, r + ε)` for `U`-most `i`. For countably incomplete `U` the converse
     holds. So `U`-most dense value groups give `ℝ_{>0}`.
   - (c) Discrete value groups `ρ^ℤ` pass, for families (G3).
   - (d) A spherically complete algebraically closed valued field with value group `ℝ_{>0}` that
     contains a given nontrivially valued field isometrically.

   Sources: Hils and Ludwig, Lemma 3.7(2) (pp. 12–13). (a) is proved here. OAI:
   Ultraproduct/AlgebraicClosure.lean:35–105, FieldExtensions.lean:74–97, Saturation/Ultrapower.lean:126–151.
10. **Polynomial norms at finite tuples and finite p-bases** (§10, with G4–G5).
    - (a) At a tuple of `K^U`, polynomial norms are `U`-limits of polynomial norms at
      representatives. Hence `K → K^U`, and every intermediate field containing `Δ(K)`,
      specialises polynomial norms.
    - (b) Closed conditions on finitely many polynomial norms pass from `K` to `K^U`.
    - (c) A complete field of characteristic `p` with a finite p-basis has finite distortion
      (G5). p-bases with a uniform distortion bound and two-sided norm bounds pass to
      ultraproducts (G4), and valuation p-bases pass.

    Proved here; no source states (a)–(c). OAI: PotentArc.lean:26–29, Saturation/Ultrapower.lean:156–176,
    Saturation/PBasis.lean:33–87, RingTheory/Frobenius/Completion.lean:156.

## Suppliers

All are on main except LengthSpacesAndPointedLimitsDictionary, which is an open roadmap pull
request at merge order 504. This roadmap goes after it.

- LengthSpacesAndPointedLimitsDictionary §1.7 (#6314): ultralimits of pointed pseudometric spaces,
  representatives, completeness, constant families of proper spaces, principal ultrafilters and
  countable incompleteness (targets 1(e), 3(c), 6(a), 8(a), and Checks).
- MeasurableCardinalsAndUltrapowers §1.1: complete ultrafilters; a nonprincipal countably complete
  ultrafilter gives a measurable cardinal (3(c), 6(a)).
- SaturationAndQuantifierElimination §0.4: Keisler's theorem (comparison for 7).
- CStarAlgebras §5.4 and CStarClassification §5.1: the C*-cases of 1–2, and the relative commutant
  example of 7 (comparison only, no re-planning).
- VonNeumannAlgebras V13b (§13.2) and SchattenClassesAndSchurMultipliers §6.4: the Hilbert-space
  ultraproduct built inside a route, which 4(b) states in general (comparison).
- ArcTopologyAndDescent §3.6: algebraic ultraproducts of valuation domains and the growth of rank
  (the Check of 3(d)).
- DerivedDeRhamCohomology §0.23 (p-bases) and PadicDifferentialEquationsAndRigidCohomology
  §RD.0.48 (valuation p-bases) for 10(c).
- DefectOfValuedFields §9.2 (ℂ_p is algebraically closed) and LocallyAnalyticDistributions §0.3
  (ℂ_p is not spherically complete), for Checks of 8–9.
- Tau Ceti library: `TauCeti.SphericallyCompleteSpace` with `SphericallyCompleteSpace.of_properSpace`,
  `.completeSpace`, `sphericallyCompleteSpace_iff_nonempty_sInter_isChain_closedBall` and
  `.nonempty_iInter_closedBall_of_dist_le_max` (8(d)). `TauCeti/Order/Filter/Germ/RingTheory.lean`:
  pre-valuation rings along an ultrafilter (comparison for 3(d)).
- Mathlib: the list under "Owned elsewhere" in the filing; every name there was found at the pin.
  `lp` asks for normed factors, `Filter.Product` carries no ring structure for dependent families
  (`Filter.Germ` does, for constant ones), the real `limsup_add_le` and `limsup_mul_le` need
  boundedness, and `QuotientGroup.completeSpace_left` needs a first-countable group.

## Consumers

- ResolutionInPositiveCharacteristicPartIV (#40713, board target): its "Owned elsewhere" names this
  roadmap's §§3, 6–10. Its §3(c) refers to 8(d); its §4 (metric ultrapowers, diagonal data, the
  embedding into `F̄^U`) needs §§3, 6, 7, 8, 9 and 10.
- ResolutionInPositiveCharacteristicPartVI (#40830): §§3, 4, 8 (an ultraproduct of obstructions
  along the hyperfilter).
- ResolutionInPositiveCharacteristicPartVII (#40831): §§3, 4, 8, 10 (completions inside metric
  ultrapowers, specialisation).
- PressureLawsAndTaggedPacketsPartV (#40909) names this roadmap for comparison only. Its germ
  stage is an algebraic ultrapower and does not use it.
- Natural later users are roadmaps needing a spherically complete algebraically closed field with
  value group `ℝ_{>0}` containing a given field (9(d)), or metric countable saturation (7).
  Examples: EnhancedDerivedSheaves' finite freeness of saturated lattices assumes such a field, and
  PadicDifferentialEquationsAndRigidCohomology embeds `K` into a spherically complete `K′`. Both are
  on main and earlier in the merge order, so they are not consumers.

## Sources

The keys are recorded in `packages/MetricUltraproductsOfNormedRings/sources.toml`, and every locator
was checked against the text.

- HEI80. S. Heinrich, Ultraproducts in Banach space theory, J. reine angew. Math. 313 (1980),
  72–104. GDZ open repository, a scan read by OCR. Cited: p. 73; Proposition 1.5 and
  Definition 2.1 (p. 74); the norm formula and Definition 2.2 (p. 75); Proposition 3.1 (p. 76).
  Named as not treated: Proposition 3.2 and Theorem 3.3 (p. 76), and §6 (from p. 83).
- DAW07. M. Daws, Ultrapowers of Banach algebras and modules, arXiv:0708.4029v1, §1.1
  (pp. 2–3).
- GLG22. L. C. García-Lirola and G. Grelier, Lipschitz-free spaces, ultraproducts, and finite
  representability of metric spaces, arXiv:2207.06108v2, §2.1 and Fact 2.1(a), (b), (d), (e)
  (pp. 2–3).
- MIH26. T. Mihara, Almost free non-Archimedean Banach spaces and relation to large cardinals,
  arXiv:2604.10526v2, Proposition 2.7 (p. 10) and Corollary 2.8 (pp. 10–11). Partly OCR text.
- HL22. M. Hils and S. M. Ludwig, An approximate AKE principle for metric valued fields,
  arXiv:2208.10186v2. The JSL 2026 version was not read. Cited: Theorem 3.6 and Lemma 3.7
  (pp. 12–13); Proposition 3.10 (p. 13) is named as not treated.
- FHS10. I. Farah, B. Hart and D. Sherman, Model theory of operator algebras II: model theory,
  arXiv:1004.0741v5, Proposition 4.3 (p. 9), §4.4 and Proposition 4.11 (p. 12).
- OAI26lib. The openai/math repository, folder `lean/OAI` at commit 25d68c0 (Apache-2.0), read as
  text; the files are listed in the manifest.
- Not recorded: Ben Yaacov, Berenstein, Henson and Usvyatsov, *Model theory for metric
  structures* (LMS Lecture Note Ser. 350, 2008, doi:10.1017/CBO9780511735219.011). The filing cites
  it for comparisons only: p. 24, Proposition 5.3, Theorem 5.4, Theorem 5.8, Definition 7.5 and
  Proposition 7.6. It could not be read this run, for three reasons:
  - the copy on C. W. Henson's page timed out three times;
  - the copy on the first author's page was refused by the sources service, because its URL names
    no author;
  - the Cambridge landing page is in no licence class.

  Every route of the filing is self-contained. Its comparison roles are covered by FHS10
  Propositions 4.3 and 4.11, GLG22, HEI80 p. 73, and SaturationAndQuantifierElimination §0.4. The
  design may add it if Henson's page answers, or request it then.

## Risks

- LengthSpacesAndPointedLimitsDictionary is still an open pull request. Until it merges:
  - the package stage's section check reports every citation of its §1.7 as "no roadmap has that
    name", and no README edit clears this;
  - its planned Lean names (`BoundedFamily` and others) are not in the pinned library, so the
    isometry of 1(e) has to be stated against this roadmap's own carrier.

  If §1.7 is renumbered, the citations in 1(e), 3(c), 6(a) and 8(a) move with it.
- Carriers.
  - Mathlib's `lp` asks for normed factors, so the bounded families of seminormed groups need their
    own carrier: a subgroup of the product with the sup seminorm, then `SeparationQuotient` for the
    seminorm `p_F`.
  - The ring, module and algebra instances on that quotient have to be built by hand.
  - The algebraic ultraproduct of a dependent family is an `Ideal.Quotient` of the product ring:
    Mathlib's `Filter.Product` has no ring structure for dependent families.
- Universes in target 5(b): the ultrafilter is on pairs (finite set of words, integer). The class
  must be closed under ultraproducts indexed in the universe of the word set.
- Spherical completeness (G1). Introducing a second class beside `TauCeti.SphericallyCompleteSpace`
  would split the library. It is not known here whether the library class (iv) alone passes to
  ultraproducts of factors that are not ultrametric (8(c)), so the hypothesis stays (i).
- Double ownership of the distortion lemma (G5) with the addition that
  ResolutionInPositiveCharacteristicPartIV proposes to PadicDifferentialEquationsAndRigidCohomology
  §RD.0.48.
- Source quality.
  - Heinrich and parts of Mihara are OCR text, so formulas should be checked against the PDFs.
  - Hils–Ludwig is cited in arXiv v2 numbering; the journal numbering was not checked.
  - The OAI library is machine-written and unrefereed. It is cited only as a locator of formal
    forms, and none of its Lean is copied.
- No foundations far above the library are needed: every route uses Mathlib's filters, limsup,
  `lp`, quotients, spectral norms and the Cauchy bound, plus the cited sections.
