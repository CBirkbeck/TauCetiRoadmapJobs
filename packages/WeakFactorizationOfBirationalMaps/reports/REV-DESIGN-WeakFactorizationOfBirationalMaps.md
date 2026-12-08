<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27830#issuecomment-7520260291 -->
Review (claude) of 3dc54a7

Verdict: needs_changes

**Source independence:** 27 passages compared with 4 sources, none shared beyond formulas and lists of hypotheses; largest share abramovich-temkin2019, 35 of about 110 locators; contents compared with abramovich-temkin2019: independent.

**Research link:** 8.4 and 8.5 are Theorems 1.2.1 and 1.3.3 (1) of Abramovich–Temkin 2019, generalizing Theorem 0.1.1 of Abramovich–Karu–Matsuki–Włodarczyk 2002 and Włodarczyk 2003; Layers 1–4 are Abramovich–Temkin 2017 and 2018; Bittner 2004, Theorem 3.1, uses 8.5. Rests on the README's references and the four texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "Deformation to the normal cone" of 4.3 is false for the scheme it names, and the Check of 4.4 and the Layer 4 example repeat it

   A reader who uses this Check as the test of the definitions of 4.1–4.3 would test them against a false value, and an implementer who tried to prove it would be stuck at its first clause.

   The Check (4.3, lines 708–710) takes `B = Bl_{Z×0}(X × 𝔸¹)` with 𝔾_m acting through `𝔸¹` and asserts that the action is relatively affine, that `B⫽𝔾_m = Bl_Z X`, that `σ_B = {1}` and that the torific ideal is the ideal of the exceptional divisor. Take `X = 𝔸¹_k = Spec k[x]`, `Z` the origin, `s` the coordinate of the second factor, of weight 1. Then `B` is the blow-up of the origin of `𝔸²`, and its exceptional curve `E ≅ ℙ¹` has coordinates `[x : s]` with `t·[x : s] = [x : ts]`. An invariant morphism from `B` to a scheme with trivial action is constant on the dense orbit of `E`, hence on `E`, so `E` would lie in a fibre of an affine morphism: the action is not relatively affine, by the same argument as the README's own Check on `ℙ¹_k` in 1.1. In the chart `Spec k[s, w]`, `w = x/s`, the weights are `(1, −1)`, so the signature at its origin is `{1, −1}`, not `{1}`. On the other chart `Spec k[x, v]`, `v = s/x`, the weights are `(0, 1)`, the weight-one part generates `(v)`, the ideal of the strict transform of `X × {0}`; the exceptional divisor there is `V(x)`, cut out by an invariant. So three of the four clauses fail on this instance. The source has the same slip (abramovich-temkin2017 lines 1846–1866: its proof lists only the charts in which a generator of the ideal of `Z` generates, and writes their last coordinate as the coordinate of `𝔸¹` rather than its quotient by that generator); see Source issues.

   The smallest change: replace `B` by `B° = B ∖ (strict transform of Z × 𝔸¹)`, the union of the charts in which a generator `t_i` of the ideal of `Z` generates the blown-up ideal. On `B°` the action is relatively affine, `B°` is the total space of a line bundle over `Bl_Z X` with 𝔾_m acting on the fibres with weight one, `B°⫽𝔾_m = Bl_Z X`, `σ = {1}`, and the torific ideal is the ideal of the zero section (the strict transform of `X × {0}`), a Cartier divisor, so the torification is an isomorphism. On the instance above `B° = Spec k[x, v]` and every clause holds. This agrees with the README's own 6.3, third item (the semistable locus at weight 0 is the total space of an invertible sheaf over `X₁`). The Check of 4.4 (lines 751–752, "the blow-up of the Cartier exceptional divisor") and the Layer 4 example (line 756) need the same two words changed.

2. **F02** (P2) The last clause of 4.4, `Ỹ_± = Bl_{Ĩ_±}(Ỹ)`, is false; the blow-up is of the quotient of `X_±`

   The clause is stated as a consequence ("in particular", lines 744–745) and is the one 8.1 relies on to identify `W^tor_{i±}`, so an implementer would be asked to prove a false identity; it also uses `Ỹ`, `Ĩ_±` without defining them.

   Take 𝔾_m on `(𝔸³, V(xyz))` with weights `(1, 1, −1)`, the toroidal action of the Check of 3.5. Then `σ⁰ = ∅`, the ideals are the unit ideals, `Y = X` and `Ỹ = X⫽𝔾_m = 𝔸²`, so the right-hand side is `𝔸²`; the left-hand side is `X_+⫽𝔾_m`, the blow-up of the origin of `𝔸²` (1.4, Checks). The sentence before it in the README ("the quotients of `Y_±` are the blow-ups of the quotients of `X_±` along the pulled-back normalized ideals") is the correct statement, and is Proposition 5.5.6 (iii) of the source; Lemma 5.5.5 there prints the base as `Ỹ` (abramovich-temkin2017 lines 2174–2177), which is a misprint (Source issues).

   The smallest change: write the clause as `Ỹ_± = Bl_{Ĩ_±}(X̃_±)` with `X̃_± = X_±⫽𝔾_m`, `Ỹ_± = Y_±⫽𝔾_m` and `Ĩ_± = Ĩ·O_{X̃_±}`, defining these three symbols in the sentence. On the instance both sides are then the blow-up of the origin.

3. **F03** (P2) The second headline of the Summary drops two hypotheses of 8.4: that the blow-up is birational and that the inverse image of `D₂` in `X₁` is a normal crossings divisor

   The Summary is what a mathematician reads cold, and as written (lines 20–25) the statement fails; 0.4 and 8.4 state it correctly, for objects of `Bl_rs`.

   Take `X₂ = 𝔸³_ℚ`, `D₂ = V(xz)` (strict normal crossings) and `I = (x − y², z)`, the ideal of a smooth curve, so `X₁ = Bl_I X₂` is regular. With `u = x − y²`, in the chart `z = us` with coordinates `(u, y, s)` the inverse image of `D₂` is `V((u + y²)·u·s)`: the surfaces `V(u + y²)` and `V(u)` both have tangent plane `du = 0` along `u = y = 0`, so the inverse image is not a normal crossings divisor at `V₀ = X₁`, and no chain satisfies the conditions of 0.4. For birationality, `I = 0` gives `X₁ = ∅`, regular.

   The smallest change: in the Summary, "is the blow-up of a coherent ideal with X₁ regular" becomes "is the birational blow-up of a coherent ideal with X₁ regular and the inverse image of D₂ in X₁ a normal crossings divisor". The instance is then excluded.

4. **F04** (P2) In 2.3 (i) the module on which the stabilizer must act trivially is not the source's: `Algebra.H1Cotangent` tensored with `k(x′)` is a different object from the first homology of the derived tensor product

   An implementer would formalize the criterion on the wrong module. The source's condition (abramovich-temkin2018, Theorem 5.6.4 (i), line 1638) is on the first homology of `L_{X′/X} ⊗^L k(x′)`. The README (lines 465–467) writes "`H¹` of the cotangent complex, Mathlib `Algebra.H1Cotangent` of `O_{X,f(x′)} → O_{X′,x′}` tensored with `k(x′)`", which reads as `H₁(L) ⊗ k(x′)`.

   The two differ. For `k → A = k[x]/(x²)` (characteristic not 2), `L = [A·e → A·dx]` with `e` the class of `x²` and `e ↦ 2x dx`. Then `H₁(L) = xA·e`, so `H₁(L) ⊗ k` is the line spanned by `x·e`; while `L ⊗^L k = [k·e → k·dx]` with zero differential, so its first homology is the line spanned by `e`, and the natural map between the two is zero. With `x` of weight 1 the characters are 3 and 2: for `μ₃` the stabilizer acts trivially on the first and not on the second. I did not find an instance satisfying the other hypotheses of (i) on which the criterion changes truth value; the objects differ, and the source proves the statement only for its own.

   The smallest change: "acts trivially on the first homology of `L_{X′/X} ⊗^L k(x′)`", adding that it receives `Algebra.H1Cotangent ⊗ k(x′)` with cokernel `Tor₁(Ω_{X′/X}, k(x′))`; and "H₁", not "H¹".

5. **F05** (P2) `U`-admissible blow-ups are given a second owner

   The Scope (line 1251) lists `U`-admissible blow-ups among what this roadmap owns and 0.2 (lines 142–143) defines them. On main, SchemeAndStackFoundations already uses the notion in §4.12 (flattening and `modification_domination`, "a `U`-admissible blow-up `S′ → S` (StableReduction Layer 4)") and its ownership list assigns "blow-ups, admissible blow-ups, strict transforms" to StableReduction Layers 0–4. So the object the route of 8.5 takes from `modification_domination` and the object 0.2 defines have two owners on paper, and a roadmap on main is the earlier one.

   The smallest change: in 0.2, cite the notion ("a `U`-admissible blow-up in the sense of SchemeAndStackFoundations §4.12") instead of defining it, keeping the sentence on the isomorphism over `U`; and delete "U-admissible blow-ups" from the first paragraph of the Scope. The statements of 0.2 and 8.5 are unchanged.

**Summary.** The design is sound in its architecture, its supply direction and its headline statements in the layers, and all fifteen sampled targets match their sources except in two places. Changes are needed for five findings, all P2: two false sentences taken over from slips in the torification paper (the deformation-to-the-normal-cone Check of 4.3 and the last clause of 4.4), a headline in the Summary that drops two hypotheses of 8.4, a hypothesis of Luna's lemma (2.3 (i)) stated on a different object from the source's, and a second owner for `U`-admissible blow-ups. There are six small corrections and five format notes, none blocking.

## C01 — The route of the fourth item of 0.2 uses `F_k = F_1^k` for the given `O_Y(1)`, which needs a power

The route (lines 175–178) says the twisted direct images are generated in degree one. For the `O_Y(1)` of an arbitrary projective embedding this holds only after replacing it by a suitable power, as the source does (abramovich-temkin2019 §2.1.8, line 284, which also chooses the power functorially for flat surjective morphisms). The ideal `I_f` and its functoriality then depend on that choice. Add the clause "after replacing `O_Y(1)` by the least power for which the algebra of twisted direct images is generated in degree one".

## C02 — The second Check of 5.1 does not test the item it names

It says Assumption 4.1.1 is needed for the first item, with `E_{a_max}` vanishing at one closed point `s`. The first item is about nonemptiness of the whole semistable locus, which still holds at `a_max` in that instance (it is nonempty over the other points). An instance on which the first item fails: `S` two points, `E` of weight 0 on one and weight 2 on the other, `a = 1`; the semistable locus is empty although `0 ≤ 1 ≤ 2`.

## C03 — In the first Check of 1.3, the action of weights `(1, 1)` on `𝔸²` has two orbit types, not three

The origin (stabilizer 𝔾_m) and the punctured lines (trivial stabilizer). "Three" belongs to weights `(1, −1)` (1.1, Checks). The conclusion of the Check stands.

## C04 — The third Check of 3.3 describes the `μ₂`-action as `x ↦ −x` in characteristic 2

There the map is the identity on points; the action meant is the grading with `x` of odd degree, as the README's own Check in 1.2 distinguishes. Write "with x of odd degree".

## C05 — In the second Check of 4.1 the locator for the torific ideal of a set of characters is Definition 3.1.4 as well

Definition 3.1.1 of Abramovich–Karu–Matsuki–Włodarczyk defines the ideal of one character (akmw2002 line 1144); the product over a finite set, called the torific ideal, is Definition 3.1.4 with the paragraph before it (lines 1179–1188). Cite "Definitions 3.1.1 and 3.1.4".

## C06 — The `needs` sentence of the gap `functorial-resolution-of-pairs` in `design/plan.json` says "permissible blow-ups", the README contract says normal crossings

The README's contract (and Assumption 2.2.7 of the source) asks for centres with normal crossings with the union of the preimage of `Z` and the exceptional divisor, for normal crossings pairs; "permissible" in 0.3 means simple normal crossings with a strict normal crossings boundary, which a non-strict normal crossings pair does not have. Use the README's wording in the plan.

## N01 — In 0.2 (lines 170–171) a line break falls inside the sentence and the continuation line lost its indentation, so the bullet renders broken.

## N02 — Checks in 3.3 ("as (ii) allows") and 4.3 ("as (iv) of Theorem 4.6.3 requires") refer to item numbers of the source that the README's bullets do not carry; name the item in words.

## N03 — 8.1 calls the `B^{ss}_{a_i}`, `1 ≤ i ≤ m − 1`, "interior chambers"; they are the semistable loci at the interior walls.

## N04 — 4.2, first item, says "all four constructions" after naming two; 1.3 introduces the periodic case with "Conversely", which it is not.

## N05 — `design/plan.json` lists CrystallineCohomology CR.5:log-algebra.1 and .4 as supplier sections; the README also cites .2 and .3.

## Questions for the author

- 0.1, composites: the product `X₁ × X₃` is not said to be over which base, and for the image of `Γ₁ ×_{X₂} Γ₂` to be proper over `X₁` it must be of finite type over `X₁`. Is the product over `Spec ℤ`, and where does finite type come from when `X₃` is not of finite type over a common base? I could not settle this either way.
- 0.3, second item: ResolutionOfSingularitiesCharacteristicZero §1.3 words simultaneous SNC with a clause on coordinate subspaces "not contained in" the hyperplanes used, while §1.5 allows a centre inside a component. Is the comparison meant with §1.5 only?

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, sign rule | 𝔾_m on `𝔸¹`, weight 1 | `x(t·p) = t·x(p)`; limit at 0 for all `p`, at ∞ only `p = 0` | holds | — |
| 0.2 item 4 and Check 3 | `(x², xy)` on `𝔸²` | `F_1 = (x)·(x, y)`, `M = (x)`, `I_f = (x, y)` | holds; route needs a power | C01 |
| 0.3 | `V(y − x²)`, `V(x)` against `V(xy)`; `V(x, y)` in `V(x) ⊂ 𝔸³` | parameters must be unit multiples of `x, y`: parabola fails, axis holds | holds | — |
| 0.4, Summary headline 2 | `I = (x − y², z)`, `D₂ = V(xz)` in `𝔸³`; `I = 0` | inverse image `V((u + y²)us)`, tangent along `u = y = 0`; `X₁ = ∅` | Summary fails, 0.4 and 8.4 hold | R03 |
| 1.3 | `𝔸² ∖ 0` weights `(1,1)`; `𝔸²`; fibre ring | `ℙ¹`; orbit types: 2; `A_y/m` graded field with degree-zero part `k(y)` | holds, count off | C03 |
| 1.4 | weight 1 on `𝔸¹`; `(1, 1, −1)` on `𝔸³` | `X₋ = ∅`, `X₊ = 𝔸¹ ∖ 0`; `X₋ = {z₃ ≠ 0}`, quotient `Spec k[z₁z₃, z₂z₃]`; `X₊/𝔾_m`: chart `k[z₂/z₁, z₁z₃]`, the blow-up | holds | — |
| 2.1 | `𝔾_m ⊂ 𝔸¹` | quotients both `Spec k`; `𝔸¹ ×_k k = 𝔸¹ ≠ 𝔾_m` | holds | — |
| 2.3 (i) | `k → k[x]/(x²)` | `H₁(L) ⊗ k = k·xe` (weight 3), `H₁(L ⊗^L k) = k·e` (weight 2), map zero | two objects | R04 |
| 3.2 | (source) | invariant completion `C_x⟦M₀⟧⟦t⟧/(θ)`, as Theorem 3.2.14 (ii) | matches | — |
| 3.3 | `(1, −1)` with `V(xy)`; `(1,1,−1,−1)` with ∅ and with `V(xyzw)` | `M̄₀ = ℕ(1,1)`; quotient `uv = st` singular; `M₀` generated by `xz, xw, yz, yw` | holds | C04 |
| 4.1 | `(1, −1)`; `(1, 1, −1)`; `𝔸¹` and `𝔾_m` | `(xy)`; `σ⁰ = {1,1,−1,−1}`, `(x,y)²(z)²`, unit where `xz ≠ 0`; `I_{−1} = 0` and unit | holds | C05 |
| 4.3 Check 2 | `X = 𝔸¹`, `Z = 0` | `E ≅ ℙ¹` with nontrivial action; weights `(1, −1)` in one chart; `I_1 = (s/x)` in the other | false | R01 |
| 4.3 Check 3 | `(1,1)` on `(𝔸², ∅)` | `σ⁰ = {1,1,−2}`, `A_{−2} = 0`, ideal 0; `I_σ = (x,y)²` | holds | — |
| 4.4 last clause | `(1,1,−1)` on `(𝔸³, V(xyz))` | right side `𝔸²`, left side blow-up of the origin | false | R02 |
| 5.1 | `E` of weights 0, 1; two points with weights 0 and 2 | `un₀ = V(T₀)`, `ss₁ = {T₁ ≠ 0}`, `ss₂ = ∅`; inclusion criterion: `ss_{a₁} ⊄ ss_{a₂}` iff some weight in `[a₁, a₂)`; `ss₁ = ∅` on two points | holds | C02 |
| 5.2 | Veronese of `ℙ¹`; orbit plus fixed point; two fixed points | walls 0, 2; `(B^{ss}_0)₊ = {T₀T₁ ≠ 0} = B^{ss}_1`, `(B^{ss}_0)₋ = ∅`; `B^{ss}_1 = B^{ss}_3`; `B^{ss}_1 = ∅` | holds | — |
| 6.1 toric model | `⟨(e₁,0), (e₂,0), ((1,1),1)⟩` | `p + εv₀ ∈ Θ` iff both first coefficients positive: upper boundary the two faces through the third ray (star subdivision), lower the quadrant; weights `−1, −1, 1` | holds | — |
| 6.2 | `I = O`; pieces `B_{a_i}` | `B° = 𝔾_{m,X₂}`; complement of `B^{ss}_a` is `{b_min > a} ∪ {b_max < a}`, the removed `F⁺`, `F⁻` | holds | — |
| 6.3 | `I = O`; `I = (x, y)` | coordinates `T₀², T₀T₁, T₀T₁, T₁²`; `un₂` = total transform of `{0} × X₂` = `X₁` and the cone | holds | — |
| 6.5 | `I = O` | walls 0, 2, `m = 1`, no interior wall | holds | — |
| 7.1 | flatness count | `dim O_{x′} = dim O_x + dim` fibre, `dim O_x = dim O_x/I_x + rank` | holds | — |
| 7.2 | Cremona | barycentres `e₁+e₂, −e₁, −e₂` and `−e₁−e₂, e₁, e₂`; six rays; `l = 2`, `i₀ = 1` | holds | — |
| 8.1 | over `U` | `B = ℙ¹_U` with the standard action through every re-embedding, free on `𝔾_{m,U}` | holds | N03 |
| 8.4, 8.5 | chain of the route of 8.5 | `Γ → X₂` an isomorphism over `φ(U)` (graph closed, `X₁` separated); `Z₁ → Z₂` a blow-up by Lemma 2.1.9; `R` a blow-up of both ends with ideals trivial on `U`, `φ(U)`; index at `R` | holds | — |

## Verified sound

- Dependency check, run on the design README:

      candidate: WeakFactorizationOfBirationalMaps is not in the merge order yet; checked as if placed after ToricWeakFactorization (the intake inserts it when its design is accepted)
      depcheck: 46 roadmaps, 174 edges, 0 problem(s)

  No UPWARD or CYCLE line. Every `*Needs:*` line names sections of roadmaps on main or earlier in the merge order; no notion had to be moved down.
- Library declarations opened at the pins, all present: Mathlib `AlgebraicGeometry.Scheme.PartialIso` and `.trans` (`Mathlib/AlgebraicGeometry/Birational/Birational.lean`), `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite` (`Mathlib/AlgebraicGeometry/ZariskisMainTheorem.lean`), `AlgebraicGeometry.Scheme.Hom.normalization` (`Mathlib/AlgebraicGeometry/Normalization.lean`), `Algebra.H1Cotangent`; Tau Ceti `IdealSheafData.blowup`, `blowupToBase` (`TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`), `blowupLift`, `existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier` (`Blowup/UniversalProperty.lean`), `isProper_blowupToBase`, `isIso_blowupToBase_restrict_of_disjoint_support` (`Blowup/Restriction.lean`; it needs no finiteness), `blowupMap`, `isPullback_blowupMap_of_flat` (`Blowup/Pullback.lean`), `TauCeti.AlgebraicGeometry.IsModification` (proper, isomorphism over a dense open with dense preimage; no integrality), `IsModification.isIso_of_isFinite`, `TauCeti.AlgebraicGeometry.IsRegular`, `TauCeti.AffineInvariantQuotient.quotient`, `TauCeti/AlgebraicGeometry/GroupAction/`.
- Cross-roadmap citations resolved, 60 sections in 17 roadmaps: on main SchemeAndStackFoundations §§0.3, 0.21, 1.13, 1.17, 4.12, 4.13, 4.17 (with `IsQuasiExcellentScheme`, `IsGeometricQuotient`, `modification_domination`, `nc_to_snc`, `IsNormalCrossings`; the same headings at the head of its open revision), ResolutionOfSingularitiesCharacteristicZero §§1.3, 1.5, 7.0, 7.5–7.7, StableReduction §§2.5, 4.1, PurityForFlatCohomology §7.4, GroupSchemesOverABase §1.1, EquivariantIntersectionTheory Conventions item 2, AdicCoefficientsAndComparisonsPartII §§4.2, 4.3, CrystallineCohomology CR.5:log-algebra.1–4, WeilConjectures §6.2, EllipticKTheory §6.4, NeronModelsAndSemistableAbelianVarietiesPartII §4.0; at open heads ToricWeakFactorization §§2.2, 5.2, 7.1, 7.3, 7.4, WeightedBlowUps §§0.2, 0.3, 0.5, 4.7, LocalUniformization §3.2, IntegralClosureOfIdealsAndReductionsPartII §6.5, ConeComplexesAndSubdivisions §§1.1, 2.1, 4.2, 6.1; ToroidalEmbeddings (22 sections) in its design on the board, the only place it exists; the citation tool's one lead ("ToroidalEmbeddings §§2.2") is explained by that.
- Declared gaps: three, each with the same slug in the plan and in the README's supplier contracts, each with a named supplier. `functorial-resolution-of-pairs` and `functorial-principalization-of-monoidal-triples` ask for what ResolutionOfSingularitiesCharacteristicZero §§7.6, 7.7 do not have (§7.6 is functoriality of the non-embedded resolution; §7.7 says its pair construction is not claimed functorial). `kato-completed-local-structure`: no statement of the completed local ring of a log regular scheme in CrystallineCohomology. Not raised.
- Sampled targets, 15, each read at its locator: 0.3 (abramovich-temkin2019 §2.3.1), 1.3 (abramovich-temkin2018 §5.1.7, Theorem 5.1.2), 2.1 (§§5.3.1, 5.3.3, 5.4.1, Lemma 5.3.2, Remark 5.3.4 (ii), Corollary 5.4.5), 3.2 (abramovich-temkin2017 Proposition 3.2.10, Theorem 3.2.14, Corollaries 3.2.16, 3.2.18), 3.3 (§§3.3.1, 3.3.2, Theorem 3.3.12 (i)–(iv)), 4.1 (§§4.2.1, 4.2.7, 4.2.8, 4.2.12, Lemmas 4.2.11, 4.2.13, Remark 4.2.2), 4.3 (§4.6.1, Theorems 4.5.1, 4.6.3, 4.6.5, Lemmas 4.7.2, 4.7.4: R01), 4.4 (§§5.3.1, 5.3.3, 5.4.1, Lemma 5.3.2, Theorems 1.1.2, 5.3.8, 5.4.2, Lemma 5.5.5, Proposition 5.5.6: R02), 5.1 (abramovich-temkin2019 Assumption 4.1.1, Lemma 4.1.2 (1)–(3)), 6.2 (§4.3; akmw2002 Theorem 2.3.1, Definition 2.4.2, Proposition 2.4.4, Lemmas 2.4.5, 2.5.1, Proposition 2.5.2), 6.5 (§5.1), 7.1 (§3.2 (2), (3)), 8.1 (Theorem 5.2.2), 8.2 (§§5.3.1–5.3.6, Lemma 5.3.7), 8.4 (§1.2, Definitions 1.3.1, 1.3.2, Theorems 1.2.1, 1.3.3 (1), §5.4). Also read: §1.6, §§2.1.8–2.1.10, Assumption 2.2.7, Theorem 2.2.10, §§2.3.5–2.3.9, Proposition 3.1.1, Lemma 4.2.1, Appendix A; abramovich-temkin2018 §5.1.17, Lemma 5.1.18, §5.5.3, Theorem 5.6.4; akmw2002 Theorems 0.1.1, 0.3.1, 1.6.1, 2.7.1, Definitions 1.5.3, 1.7.1, 2.1.1–2.1.6, Example 2.2.1, Lemma 2.4.1.
- The README's two departures from abramovich-temkin2019 Lemma 4.2.1 (no converse in the inclusion criterion; nonemptiness only under Assumption 4.2.3) are right: recomputed on its two instances (table, 5.2). Its reading of Example 2.2.1 of akmw2002 is right: recomputed for `a = (1, 1, −1)`.
- Headline theorems (four in the Summary): 8.5, 8.4, 7.2 with 7.3, 4.4 with 3.3. The first, third and fourth carry the hypotheses of their layers; the second is R03. No `Suggested.lean` exists at the design stage: nothing to probe for padding, and elaboration is not available in this lane.
- Downstream use: weak factorization of proper birational maps (8.5; the target's first theorem and the consumer named for Bittner's presentation), 7 clauses: separated regular Noetherian schemes → Mathlib, Tau Ceti `IsRegular`; quasi-excellent → SchemeAndStackFoundations §0.21; over ℚ → Mathlib; proper birational map → 0.1 on Mathlib `PartialIso`; isomorphism on `U` → 0.1; weak factorization respecting `U` → 0.4 on Tau Ceti blow-ups; projectivity index → 0.4. For the consumer: a smooth complete variety over a field of characteristic zero satisfies all of them, and every `V_i` is a blow-up of one end, hence complete.
- Downstream use: functorial weak factorization of blowings up (8.4), 6 clauses: object of `Bl_rs` → 0.4 with SchemeAndStackFoundations §4.17; regular surjective arrows → ResolutionOfSingularitiesCharacteristicZero §7.0; ideals `J_i` and blow-ups → 0.4, Tau Ceti `blowupMap`; normal crossings of centres → 0.3; the category `Fact_rs` and the forgetful functor → 0.4; the section → 8.4 through the two declared gaps.
- Duplication by object, searched on main and at the open heads: birational cobordisms, torific ideals, relatively affine actions, strongly equivariant morphisms, Luna's lemma for diagonalizable groups and weak factorization of birational maps are stated by no other roadmap; ToricWeakFactorization, WeightedBlowUps and ToroidalEmbeddings each name this roadmap as the planned owner. The one shared object is R05.
- Overlap check: read ToricWeakFactorization, WeightedBlowUps, ConeComplexesAndSubdivisions, LocalUniformization, AdicCoefficientsAndComparisonsPartII, ResolutionOfSingularitiesCharacteristicZero; affine quotients by diagonalizable groups and periodic rings: WeightedBlowUps (cited); factorization of fans and cone complexes: ToricWeakFactorization (cited); composites of blow-ups: LocalUniformization (cited); monoidal desingularization: AdicCoefficientsAndComparisonsPartII (cited); `U`-admissible blow-ups: StableReduction through SchemeAndStackFoundations §4.12 (R05).
- Organisation: the layers are the roadmap's own. Set beside the sections of abramovich-temkin2019, Layer 7 (its §3) stands after Layers 5 and 6 (its §4) and Layer 8 is its §5; Layers 1–4 come from two other papers. The orders inside Layers 1–2 and 3–4 are forced: 2.1 needs 1.1–1.2, 2.3 needs 2.1–2.2, 3.3 needs 3.2, 4.2 needs 4.1, 4.4 needs 4.3.
- Source independence: 27 passages compared with 4 sources, none shared beyond formulas and lists of hypotheses; largest share abramovich-temkin2019, 35 of about 110 locators; contents compared with abramovich-temkin2019: independent.
- Research link: 8.4 and 8.5 are Theorems 1.2.1 and 1.3.3 (1) of Abramovich–Temkin 2019, generalizing Theorem 0.1.1 of Abramovich–Karu–Matsuki–Włodarczyk 2002 and Włodarczyk 2003; Layers 1–4 are Abramovich–Temkin 2017 and 2018; Bittner 2004, Theorem 3.1, uses 8.5. Rests on the README's references and the four texts read.

## Not verifiable

- Elaboration: not available (this lane does not elaborate); the design has no `Suggested.lean`.
- Not opened in this round, so their locators are unchecked: wlodarczyk2000 (Definitions 2, 4), wlodarczyk2003, wlodarczyk2009 (Theorem 0.0.1, Definition 1.1.2), bonavero2002, luna1973, bittner2004, temkin2018, stacks (0C5R, 0C5S). Of matsuki2000 only the heading of item 2 was read.
- The published numbering of the four main sources read as preprints was not compared with the journal versions; the manifest says the same.
- abramovich-temkin2019 Lemma 4.1.2 (4) and the lines after it (projectivity of the morphisms of quotients, third item of 5.1) were not read.
- Ownership was checked against the open pull requests through the search tool over their READMEs, not by reading each.
- Automatic checks set aside as false positives: the citation lead on ToroidalEmbeddings §§2.2 (the roadmap is a design on the board, where the section exists).

## Source issues

- **Error** in abramovich-temkin2017 at Lemma 4.7.4 and its proof, §4.7.3: the source says the action on the whole blow-up of `X × 𝔸¹` along `Z × 0` is relatively affine, with product charts and torific ideal `(x)`; it should be the complement of the strict transform of `Z × 𝔸¹`, a line bundle over `Bl_Z X`, with torific ideal that of the zero section; affects a stated result.
- **Misprint** in abramovich-temkin2017 at §5.5.4, Lemma 5.5.5 and Proposition 5.5.6 (i): the source says the quotient of `Y_±` is a blow-up of, and a fibre product with, the quotient of `Y`; it should be the quotient of `X_±`, as in Proposition 5.5.6 (iii); affects nothing.
- **Error** in abramovich-temkin2019 at Lemma 4.2.1 (1) and (3): the source says nonemptiness and the inclusions of semistable loci of `B` hold precisely under the stated conditions; it should be "if" in (3), and (1) only under Assumption 4.2.3; affects nothing.
- **Misprint** in abramovich-temkin2019 at Proposition 3.1.1: the source says the forgetful functor from toroidal factorizations goes to `Bl_rs`; it should be to `TorBl_rs`; affects nothing.
- **Misprint** in akmw2002 at Example 2.2.1, printed page 547: the source says the quotients of `B₋` and `B₊` are the toric varieties of the projected upper and lower boundaries, in that order; it should be lower and upper, as its next paragraph has it; affects nothing.

## For the human reviewers

- Scope: none; the headline theorems are those of refereed articles (abramovich-temkin2019, akmw2002) with a named later use (bittner2004).
- Licence: `sources.toml` records five texts as held locally by the operator (wlodarczyk2000, wlodarczyk2003, wlodarczyk2009, abramovich-temkin2017, matsuki2000), read as arXiv versions; akmw2002 is from the second author's page.
- Not tested: the supplier ToroidalEmbeddings exists only as a design on the board, not as a roadmap on main or a pull request; 22 of its sections are cited.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3dc54a78812e5d18d0c301d84731e06b901d4a28", "job": "REV-DESIGN-WeakFactorizationOfBirationalMaps", "model": "fable", "worker": "chris-x29"} -->
