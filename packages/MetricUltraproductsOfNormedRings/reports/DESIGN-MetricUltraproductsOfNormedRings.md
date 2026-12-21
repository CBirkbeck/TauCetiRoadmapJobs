# DESIGN-MetricUltraproductsOfNormedRings: report

## What the design covers

Six layers, 33 sections (`design/README.md`, `design/plan.json`, one target per section):

| Layer | Sections | Content |
|---|---|---|
| 1 Reduced product of seminormed groups | 1.1–1.6 | bounded families, limsup seminorm, null families; quotient norm = limsup; representatives, near representatives, change of filter; completeness for complete factors; maps induced by families uniform on bounded sets; ⊤, principal, pure, finite index sets, cofinite = ℓ∞/c₀, comparison with Mathlib `lp E ∞` |
| 2 Rings, modules, algebras, bounded maps | 2.1–2.6 | (non-unital) normed rings, ‖1‖ = limsup ‖1_i‖; modules and algebras; operator norm = limsup over a nontrivially normed field; diagonal and families of homomorphisms; properties passing along every filter (‖1‖, identities, ultrametric, power-multiplicativity, C*-identity); units |
| 3 Ultraproducts | 3.1–3.7 | lim_U; closed norm conditions (quantifier-free Łoś); inner product spaces; division rings, fields, characteristic; countably complete ultrafilters; algebraic ultraproduct and finite part; isometry with LengthSpacesAndPointedLimitsDictionary §1.7 ultralimits |
| 4 Norm profiles | 4.1–4.4 | words and bounds, profiles of reduced products and ultraproducts, compactness, classes closed under ultraproducts |
| 5 Countably incomplete filters | 5.1–5.5 | diagonal choice along any filter with n → ∞; dense subgroups; countable saturation for norm conditions; centre-nested completeness vs `TauCeti.SphericallyCompleteSpace`; spherical completeness of reduced products |
| 6 Normed fields | 6.1–6.5 | algebraic closedness; value groups; spherically complete algebraically closed fields with value group ℝ_{>0}; polynomial norms and specialisation; finite p-bases and distortion |

### Mapping from the filing (target.md, targets 1–10)

| Filing | Design |
|---|---|
| 1 Reduced products of seminormed groups | §§1.1–1.6; 1(e) (comparison with ultralimits) is §3.7 |
| 2 Rings, modules, algebras, bounded maps | §§2.1–2.4, 2.6 |
| 3 Ultraproducts: representatives, diagonals, special ultrafilters | §§3.1, 3.5, 3.6, 3.7, 1.6 |
| 4 Properties that pass | §§2.5, 3.2, 3.3, 3.4 |
| 5 Compactness of norm profiles | §§4.1–4.4 |
| 6 Countably incomplete ultrafilters and diagonal choice | §5.1 (stated for filters), Conventions |
| 7 Countable saturation | §5.3 (stated for filters) |
| 8 Completeness and spherical completeness (G1) | §§1.4, 5.2, 5.4, 5.5; 8(a) through §3.7 and LengthSpacesAndPointedLimitsDictionary §1.7 (G2) |
| 9 Algebraic closedness and value groups (G3) | §§6.1–6.3 |
| 10 Polynomial norms and p-bases (G4, G5) | §§6.4–6.5 |

### Changes G1–G5

- G1: the only class is `TauCeti.SphericallyCompleteSpace`. The filing's condition (i) is the
  predicate "centre-nested complete" and (i′) "centre-nested complete for decreasing radii"
  (§5.4). §5.4 proves (i) ⇒ library class ⇒ complete in every pseudometric space, proper ⇒ (i),
  and (i) ⇔ (i′) ⇔ library class for ultrametric spaces, the step library ⇒ (i) by Tau Ceti's
  `SphericallyCompleteSpace.nonempty_iInter_closedBall_of_dist_le_max`. The triage left open
  whether the library class alone passes along ultrafilters for non-ultrametric factors; §5.5(b)
  proves that it does, for every ultrafilter (case split: countably incomplete by (a); countably
  complete by attained norms, §3.5, and a ball-inclusion argument at U-most indices). The same
  argument gives (i) for every ultrafilter.
- G2: §3.7 is the only comparison; the completeness route of LengthSpacesAndPointedLimitsDictionary
  §1.7 is not repeated. §1.4 is still stated and proved for filters (that section of the supplier
  is for ultrafilters only); §5.5(a) gives completeness along countably incomplete filters as a
  consequence of saturation, not by the supplier's route.
- G3: §6.2(d) and §6.3(a) are stated for families. §6.3(b) builds the extension as
  L → L^U → (algebraic closure of L^U, spectral norm) → its ultrapower, along
  `Filter.hyperfilter ℕ`. L^U is already complete (§5.5), so no completion of L is needed; this
  avoids needing a Mathlib instance for the ultrametric structure of a completion, which the pin
  does not provide.
- G4: §6.5(c) as filed; the two norm bounds are shown necessary in the Checks.
- G5: "distortion" and the finite-distortion lemma are stated once, in §6.5(b), with the
  characterisation "distortion 1 ⇔ valuation p-basis" in §6.5(a) citing
  PadicDifferentialEquationsAndRigidCohomology §RD.0.48. A Check shows completeness is needed.

### Generalisations beyond the filing

- Countably incomplete *filters* (some n : I → ℕ tends to ∞ along F) replace countably incomplete
  ultrafilters in §§5.1–5.3 and 5.5(a); the cofinite filter on ℕ (ℓ∞/c₀) is covered.
- The operator norm formula (§2.3) and the units characterisation (§2.6(b)) hold along every
  proper filter.
- Spherical completeness passes along every ultrafilter for the library class (§5.5(b)).

### Errors found in the triage

- "A principal filter gives the metric quotient of one factor" holds only for `pure i₀`; along
  `𝓟 S` the reduced product is the sup-product over `S` (§1.6, Check: `𝓟{0,1}`, ‖[(3,4)]‖ = 4).
- DefectOfValuedFields §9.2 is not "ℂ_p is algebraically closed"; Mathlib has
  `PadicComplex.isAlgClosed`, which the design uses.
- LocallyAnalyticDistributions §0.3 is about polydiscs and charts; the non-spherical-completeness
  of ℂ_p is only a parenthetical in its §0.2. Not cited.
- The open question on the library class for non-ultrametric factors is settled (G1 above).

## Adversarial pass

One row per statement (README section = plan target). "Degenerate" means empty index set,
improper filter, zero factors, principal filters; "generality" means whether a hypothesis can be
dropped or the statement widened.

| § | Statement | Instances tried | Computed values / verdict |
|---|---|---|---|
| 1.1 | p_F is a seminorm, N_F closed | cofinite on ℕ, (1/(i+1)); pure 0; ⊥; (i)_i | p = 0 along cofinite, 1 along pure 0; along ⊥ all families null (hence F proper); (i) not in ℓ∞. Lipschitz bound from subadditivity and p ≤ ‖·‖_∞. Holds. |
| 1.2 | quotient norm = limsup | (2,1,1,…) cofinite; (1,0,1,0,…) cofinite and ultrafilters; ℝ² with ‖(a,b)‖ = \|a\| | ‖x‖_∞ = 2, ‖[x]‖ = 1 via (1,1,…); limsup 1 vs liminf 0 (convention witness); along U ∋ odds 0, U ∋ evens 1; seminormed factor ≅ ∏ ℝ. Empty I: no proper filter. Holds. |
| 1.3 | representatives, change of filter | family i·[i ≤ 10]; (i·[i even]) | class 0; bounded on no cofinite member, bounded on a member of every U ∋ odds. Holds. |
| 1.4 | complete factors ⇒ complete | pure 0 with ℚ; cofinite with ℚ | ℚ incomplete; ℓ∞(ℚ)/c₀(ℚ) complete via x_i = x^i_i, ‖x^k_i − x^i_i‖ < 2^(1−k). Hypothesis sufficient, not necessary; kept as stated (necessary for principal filters). |
| 1.5 | maps induced by uniform families | t_i(y) = (i+1)y; t_i(y) = i | (1/(i+1)) ~ 0 but images 1 vs 0: one modulus needed; constants unbounded: one bound needed. Finite products: max norm via `Filter.limsup_max`. Holds. |
| 1.6 | ⊤, 𝓟 S, pure, finite I, cofinite | I = {0,1}, (3,4); (1/(n+1)) under ⊤ and cofinite | 4 (not 3); pure 0 → 3, pure 1 → 4; 1 vs 0. `lp` needs normed factors: comparison stated only then. Holds. |
| 2.1 | normed ring, ‖1‖ = limsup | ℝ with c_n\|·\|, c_n ∈ {1,2}; ℝ with (n+1)\|·\| | ‖1‖ = 2 (cofinite), 1 (U ∋ evens); (n+1)\|·\|: [(1/(n+1))] has norm 1, all products null ⇒ no unit: bound on ‖1‖ needed. Normed-ring axiom for c\|·\| needs c ≥ 1 (checked). Holds. |
| 2.2 | modules, algebras | ℓ∞/c₀ of ℝ, [(1,0,…)], [(0,1,…)] | ‖a x + b y‖ = max(\|a\|,\|b\|) > 0: independent; ‖2[x]‖ = 2‖[x]‖. Holds. |
| 2.3 | ‖T‖ ≤ limsup C_i; = limsup ‖T_i‖ over nontrivially normed field | (ℤ,(n+1)\|·\|), T_n = id; B_n = (n+1)xy | product 0, ‖T‖ = 0 < 1: scalars needed for equality; B: (1/(n+1)) null, B_n(1/(n+1),1) = 1: one constant needed. Near-norming vectors have ‖x‖ > 0 automatically (else ‖T_i x‖ ≤ 0). Holds. |
| 2.4 | diagonal isometric; limsup of ring seminorms | Δ : ℝ → ℓ∞/c₀, ((−1)^n) | distance to Δ(x) is max(\|1−x\|,\|1+x\|) = 1 + \|x\| ≥ 1: not onto. Holds. |
| 2.5 | properties along every filter | x = [(1,0,…)], y = [(0,1,…)] in ℓ∞/c₀ of ℝ | xy = 0 with ‖x‖ = ‖y‖ = 1: multiplicativity fails; parallelogram 2 ≠ 4 fails; x^n = x, ‖x^n‖ = 1: power-multiplicativity holds. C*-identity via monotone continuous t ↦ max(t,0)². Holds. |
| 2.6 | units | ℝ[t] sup on [0,1], x = 1 − t/2, b_n = Σ_(k<n)(t/2)^k; ℤ×ℝ with ‖(m,s)‖ = \|s\| | ‖x b_n − 1‖ = 2^(−n), ‖b_n‖ < 2, no x unit: completeness needed; (2,1)(1,1) − 1 = (1,0) of norm 0: normedness needed. Inverse bound ‖1‖ − 1 + 2 ≤ 2 uses ‖1‖ ≤ 1. Holds. |
| 3.1 | lim_U, ‖[x]‖ = lim_U | cofinite (1,0,1,0,…); (−1)^i | lower bound fails along cofinite; lim_U(−1)^i = ±1 by parity set in U. Holds. |
| 3.2 | closed conditions pass | ℚ, Φ = \|y − √2\|, nonprincipal U | Φ > 0 on ℚ, Φ_U = 0 at [q_i → √2]: strict conditions fail; closed ones pass. Holds. |
| 3.3 | inner product ultraproducts | orthonormal (e_n), nonprincipal U; ℓ∞/c₀ of ℝ | ‖[e]‖ = 1, ⟨[e], Δh⟩ = lim ⟨e_n,h⟩ = 0 (Bessel); cofinite fails parallelogram. `InnerProductSpace.ofNorm` needs a normed space: the reduced product is normed. Holds. |
| 3.4 | division rings, fields, char p | ∏_U ℚ_p over primes; ℚ with \|·\|_p^(i+1); ℤ with \|·\|_p^(i+1) | norms in {0,1}: trivially valued; ‖[p]‖ = 0: char p from char 0 factors (char 0 does not pass); limit seminorm with kernel pℤ, not a norm. Char p passes: ‖n·1‖ = 1 for 0 < n < p since (n·1)^(p−1) = 1. Holds. |
| 3.5 | countably complete U | pure 3, (i); nonprincipal U, (1/(i+1)), (i) | norm 3 attained; class 0 not attained, (i) has no class. Filter.Product has no group structure: statement phrased as a bijection computing sums. Holds. |
| 3.6 | finite part, residue | hyperreals; [(i)] | R* = Hyperreal, R*_fin = finite elements, residue = stdPart; [(i)] ∉ R*_fin, inverse in R*_inf. Local ring: elements of R*_fin ∖ R*_inf have lim_U ‖x_i‖ = c > 0, inverse bounded by 2/c. Holds. |
| 3.7 | isometry with ultralimits | ∏_U ℚ, nonprincipal U; ℓ²-orthonormal sequence | ∏_U ℚ ≅ ℝ via lim_U (onto because U ⊇ cofinite); dist([e], Δh) = √(1 + ‖h‖²) ≥ 1. "Only proper" direction from the supplier. Holds. |
| 4.1 | bounds b(w) | ℝ with 2\|·\|; zero algebra | word 1 has norm 2 > b(1) = 1: ‖1‖ ≤ 1 needed; zero algebra profile 0. Holds. |
| 4.2 | profiles of reduced products | ℝ, a_1 = (−1)^n | cofinite: ‖a_1+1‖ = limsup(2,0,…) = 2; U ∋ odds: 0. Holds. |
| 4.3 | compactness | open class ‖a_1‖ < 1, (ℝ, 1 − 1/(n+1)) | ultraproduct ‖a_1‖ = 1: not closed, as expected for a class not closed under ultraproducts. Universe: index set = set of profiles, in the structures' universe. Holds. |
| 4.4 | closed classes | ℝ with (a_1,a_2) alternating (1,0),(0,1) | cofinite profile (1,1) with ‖a_1a_2‖ = 0: multiplicative and closed-Z classes not closed under reduced products; along U, (1,0) or (0,1). Holds. |
| 5.1 | diagonal choice | pure i₀, P_m = {k ≥ m}; empty X_i | no common point; no family. k(i) = largest k ≤ n(i) with P_k(i) ≠ ∅ exists since P_0(i) ≠ ∅. Holds. |
| 5.2 | dense subgroups | pure 0 with ℚ ⊂ ℝ; cofinite | ℚ ≠ ℝ; onto with ‖x_i − y_i‖ < 1/(n(i)+1). Holds. |
| 5.3 | countable saturation | pure 0, ℚ, \|x − q_m\| ≤ 2^(−m); separable H, nonprincipal U | finitely solvable within bound 2 by q_k (0 ≤ q_k − q_m ≤ 2^(−m) − 2^(−k)), not jointly; unit vector ⊥ Δ(H). Indices use ε_k = 1/(k+1) so k = 0 is allowed. Holds. |
| 5.4 | centre-nested vs library class | ℝ, B̄(0,1), B̄(1,1); ℚ, B̄(q_n, 2^(−n)) | centre-nested, not nested, common [0,1]; ℚ balls centre-nested with strictly decreasing radii (\|q_m − q_n\| ≤ 2^(−n)), no rational point. Ultrametric reduction s_n = min_(j≤n) r_j checked: d(c_m,c_n) ≤ r_j for j ≤ n ≤ m. Holds. |
| 5.5 | spherical completeness of products | ℓ∞(ℚ)/c₀(ℚ); pure 0 with ℚ; ℚ_(p_i) | spherically complete without complete factors; ℚ along pure 0 is not; ℚ_p ultraproducts are along every U. In (a), C = ‖ξ_0‖ + r_0 bounds every ξ_k (centre-nested). In (b), countably complete case uses attained norms for countably many n. Holds. |
| 6.1 | algebraic closedness | ∏_U ℂ; trivially normed closure of 𝔽_p; cofinite ℓ∞/c₀(ℂ) | closed; closed; not a domain. Cauchy bound ‖z_i‖ < 1 + max ‖a_(k,i)‖ for monic over a normed field. Holds. |
| 6.2 | value groups | ℚ_p(p^(1/n)), r = p^(√2), principal U; ℚ with \|·\|_p^(1/(i+1)); ℚ_p over primes | r approximable not attained: countable incompleteness needed in (b); discrete groups p^(ℤ/(i+1)) give ℝ_{>0}: one ρ needed in (d); value group {1}. Holds. |
| 6.3 | spherically complete algebraically closed, value group ℝ_{>0} | ℂ_[p] principal vs hyperfilter; trivially valued closure of 𝔽_p | p^ℚ vs ℝ_{>0}; {1}: nontriviality needed. Divisible nontrivial subgroups of ℝ_{>0} are dense. Holds. |
| 6.4 | specialisation of polynomial norms | ℚ with \|·\|_∞, nonprincipal U, ξ = √2, P = X² − 2 | ‖P(ξ)‖ = 0, \|a² − 2\| > 0 for a ∈ ℚ, values at representatives → 0: specialisation is approximate. Holds. |
| 6.5 | distortion, transfer | 𝔽_p((t)), x_i = t^(1+ip); x_i = t^(1−ip); 𝔽_p(t,s), s ∈ 𝔽_p[[t]] transcendental; perfect K | distortion 1 (norms of terms in distinct cosets 2^(−e)·2^(pℤ)), ‖x_i‖ → 0, [x] = 0: lower bound needed; unbounded: upper bound needed; y = s − Σν_e^p t^e small with coordinate 1 at s: completeness needed in (b); r = 0: distortion 1. Characteristic p forces ultrametric norms (`isUltrametricDist_iff_forall_norm_natCast_le_one`). Holds. |

Other adversarial checks:

- *Duplication by object.* `roadmaps grep -i --readme-only` for "metric ultraproduct|ultraproduct of
  (normed|seminormed|banach|valued|metric)|reduced product|ultrapower of a (normed|banach|valued)|limsup.{0,20}norm"
  gave 85 lines on main and open heads; every hit is another object (James reduced products, reduced
  free products, reduced products of prestructures, limsup lemmas, C*-sequence algebras of
  CStarAlgebras §5.4 and CStarClassification §5.1, Hilbert-space ultraproducts inside a route of
  VonNeumannAlgebras §13.2). No second owner of the normed reduced product. Recorded in Scope.
- *Imported lemmas.* Every Mathlib and Tau Ceti name in the README was checked at the pin
  (Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52, Tau Ceti
  f98bd9c3c208db35fc8f57a4d28b8c152fb83008), with hypotheses noted in the supplier contracts
  (`lp` needs normed factors; `rescale_to_shell_semi_normed` a nontrivially normed field;
  `spectralNorm.normedField` a complete nontrivially normed ultrametric base and an algebraic
  extension; `InnerProductSpace.ofNorm` a normed space; `Filter.Product` has no ring structure).
  `ContinuousLinearMap.exists_lt_apply_of_lt_opNorm` was not used, since it needs a densely normed
  field and normed spaces.
- *Self-consistency.* README *Needs:* lines and plan prerequisites were compared mechanically and
  agree section by section. All internal needs point to earlier sections.
- *Interfaces.* The consumer board targets use §§5.1, 5.3, 5.5, 2.5, 6.4, 6.5 and Layer 3;
  ResolutionInPositiveCharacteristicPartIV's spherical-completeness hypothesis (the filing's (i′))
  is covered by §5.4.

## Notions moved down from later roadmaps

None. The distortion of a finite p-basis (G5) is owned here; ResolutionInPositiveCharacteristicPartIV
proposes it as an addition to PadicDifferentialEquationsAndRigidCohomology §RD.0.48, and the
design keeps it in §6.5 as the filing asks, citing §RD.0.48 only for valuation p-bases.

## Proposed Part IIs

- A possible Part II: Łoś's theorem and ℵ₁-saturation for formulas of continuous logic with
  quantifiers (FHS10, §4), of which §3.2 and §5.3 are the quantifier-free forms.
- Not proposed: ultraproducts of Banach lattices, `C(K)` and `L_p` representations (HEI80,
  Proposition 3.2, Theorem 3.3, §6) and residue fields of metric ultraproducts of valued fields
  (HL22, Proposition 3.10): separate subjects, listed in Scope as not part of this roadmap.

## Gaps

None (`"gaps": []`). Suppliers: LengthSpacesAndPointedLimitsDictionary §1.7 (open roadmap PR,
earlier in merge order), DerivedDeRhamCohomology §0.23, PadicDifferentialEquationsAndRigidCohomology
§RD.0.48 (both on main).

## Sources

- Read and locators checked against the cached texts: HEI80 (OCR; pp. 73–76, printed page
  numbers), DAW07 §1.1, GLG22 §2.1 and Fact 2.1 with its proof, MIH26 Proposition 2.7 and
  Corollary 2.8 (OCR), HL22 Theorem 3.6, Lemma 3.7, Proposition 3.10, FHS10 Proposition 4.3, §4.4,
  Proposition 4.11, OAI26lib `Ultraproduct/Basic.lean`.
- `sources.toml`: only `cited_for` was changed, to the design's section ids; no source added.
- Not re-read: the OAI26lib files other than `Ultraproduct/Basic.lean`. The plan's locators for
  §§4.1–4.4 (`RankCircuits/Virtual/Profiles.lean`), §5.4 (`SphericalCompleteness.lean`), §6.1
  (`Ultraproduct/AlgebraicClosure.lean`) and §6.5 (`Saturation/PBasis.lean`) are files the triage
  read at commit 25d68c0 (manifest version note); they are provenance only, and the statements are
  proved here. Files the triage did not read (`FieldExtensions.lean`, `Saturation/Ultrapower.lean`,
  `RingTheory/Frobenius/Completion.lean`) are not used as locators.
- Not read: the journal versions of DAW07 and HL22 (arXiv numbering is used, as the manifest says).
- No `needs-references.toml` was filed.
- Untrusted text: nothing in the sources, issues or neighbouring roadmaps asked for commands,
  credentials or contact with services.

## Dependency checks

Candidate gate (`gate --candidate … --only MetricUltraproductsOfNormedRings --order … --content …`):

```
candidate: MetricUltraproductsOfNormedRings is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 222 edges, 0 problem(s)
```

Sections gate (`gate --sections … --name MetricUltraproductsOfNormedRings --content …`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no cross-roadmap citations found nowhere, no Lean names found
nowhere (names outside TauCetiRoadmap are not checked by that command; they were checked by hand
at the pins, above).
