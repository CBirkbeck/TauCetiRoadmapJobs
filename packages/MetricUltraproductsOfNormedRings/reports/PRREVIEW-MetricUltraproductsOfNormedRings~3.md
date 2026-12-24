# Review of MetricUltraproductsOfNormedRings (pull request #7675 at 7fcc237)

**Verdict:** accepted

**Summary.** Accepted: every section was recomputed and no false, vacuous or unprovable statement was found; `Suggested.lean` elaborates with only its twelve `sorry` warnings, and the ten sections of the filed text are all carried. There are no findings, five small corrections (C01–C05) and no format notes. The corrections concern the names and the present tense of the end-goal chains in the Summary, one source locator that covers more than the source states, and two hypotheses in `Suggested.lean` that the conclusions do not use. One thing is left to a human: whether the unrefereed Lean development that alone carries Layer 4 and §6.5 is weighed as the maintainers' decision intends.

## C01 — The Summary names three roadmaps under names no folder carries

`TauCetiRoadmap/MetricUltraproductsOfNormedRings/README.md`, lines 8–11, and the same sentence in the pull request description. The Summary says the statements on zeros of elliptic L-functions, on rank and order of vanishing and on Tate–Shafarevich groups are those that "TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, RankAndOrderOfVanishingForRationalEllipticCurves and TorsorPointsAndPairingIncrementsForTateShafarevichClasses state". No folder on `main` and no folder at the head of an open pull request has any of these three names, so a reader cannot follow the chain. The roadmaps that state those results are ZerosOfEllipticLFunctions (open, #7622), RankAndOrderOfVanishing (open, #7620) and TateShafarevichFiniteness (on `main`); these are also the names the filed text (board issue 40681) uses and the names PressureLawsAndTaggedPacketsPartIII (open, #8415) writes in its own Summary.

**Repair.** Replace the three names in the README Summary and in the description by ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

## C02 — The Summary says two roadmaps use this one; at their heads they do not, and a later part does

README lines 6–7 and 12–13: ResolutionInPositiveCharacteristic "uses the metric ultrapowers built here" and PressureLawsAndTaggedPackets "uses the compactness of norm profiles proved here". ResolutionInPositiveCharacteristic at the head of #7690 and PressureLawsAndTaggedPackets at the head of #7656 contain no metric ultrapower, reduced product or norm profile and cite no section of this roadmap. The use is in later parts. Three of them (ResolutionInPositiveCharacteristicPartIV, PartVI and PartVII) are planned and `## Downstream consumers` says so. The fourth exists: PressureLawsAndTaggedPacketsPartIII §1.1 (open, #8415) cites §§1.2, 1.4, 1.5, 2.1, 2.2, 2.3, 2.5, 4.2 and 4.3 here, while `## Downstream consumers` still speaks of "Planned parts of PressureLawsAndTaggedPackets" that "are to use Layer 4".

**Repair.** In the Summary write "through planned parts of ResolutionInPositiveCharacteristic, which are to use the metric ultrapowers built here" and "through PressureLawsAndTaggedPacketsPartIII, which uses the reduced products of normed algebras and the compactness of norm profiles proved here". In `## Downstream consumers` replace the last bullet by one naming PressureLawsAndTaggedPacketsPartIII §1.1 and the sections it cites: §§1.2, 1.4, 1.5, 2.1–2.3 and 2.5 of Layers 1–2 and §§4.2–4.3 of Layer 4.

## C03 — The GLG22 locator in §1.3 covers more than GLG22 states

README line 233: "Prove (GLG22, §2.1, p. 2, for metric ultraproducts):" heads five bullets. GLG22 §2.1, p. 2, defines the metric ultraproduct as the quotient of the bounded families by the families whose norms tend to zero along the ultrafilter, and no more; that is the first sentence of the first bullet in the ultrafilter case. The estimate `‖[x] − [y]‖ ≤ limsup_F ε_i`, families bounded on a member of `F`, near representatives, restriction to a member and the pushforward along a map of index sets are not in that section.

**Repair.** Write "Prove:" and move the locator to the first bullet: "Two bounded families that agree for `F`-most `i` have the same class (for metric ultraproducts: GLG22, §2.1, p. 2)." After the list add "The other statements are proved here."

## C04 — `isUnit_mk_nullIdeal_iff` and `isCompact_setOf_profile` carry a hypothesis their conclusions do not use

`TauCetiRoadmap/MetricUltraproductsOfNormedRings/Suggested.lean`, lines 163 and 214.

In `isUnit_mk_nullIdeal_iff` the hypothesis `hB` asks `‖(1 : B i)‖ ≤ 1` for `F`-most `i` as well as completeness. Neither direction needs it. If `xy − 1` and `yx − 1` have limsup `0`, then for `F`-most `i` both have norm `< 1/2`, so `x_i y_i` and `y_i x_i` are units of the complete ring `B i`, `x_i` is a unit, and `‖x_i⁻¹‖ ≤ ‖y_i‖ ‖(x_i y_i)⁻¹‖ ≤ ‖y_i‖ (‖1‖ + 1)` by Mathlib's `tsum_geometric_le_of_norm_lt_one`. The factor `‖1‖` is bounded for `F`-most `i`, because the constant family `1` is the unit of `lp B ∞`. The converse is the computation `‖x_i b_i − 1‖ = 0`. The bound `‖1‖ ≤ 1` is used only for the constant `2` of README §2.6(b).

In `isCompact_setOf_profile` the hypothesis `hk : ‖(1 : k)‖ ≤ 1` is not used: the conditions `b(c · w) = ‖c‖ b(w)` and `b(w) ≤ N(w)` are closed in the product topology for any seminormed commutative ring `k`, and the profile set is nonempty or empty without it; an empty set is compact.

Both hypotheses are as in the filed text, so neither is wrong; each makes the theorem slightly weaker than the mathematics.

**Repair.** Drop `‖(1 : B i)‖ ≤ 1` from `hB` and drop `hk`, or keep them and add one docstring clause to each saying the hypothesis is the roadmap's standing convention and is not needed for the conclusion.

## C05 — `## Scope and ownership` does not say which statements here specialise to LengthSpacesAndPointedLimitsDictionary §1.7

README, the ultralimit bullet of `## Scope and ownership`, with §3.7. LengthSpacesAndPointedLimitsDictionary §1.7 (open, #6314) proves, for ultralimits of pointed metric spaces, that a point near a class has a representative near a given representative at every index, and that the ultralimit is complete when the factors are complete or the ultrafilter is countably incomplete. For normed groups along an ultrafilter these are §1.3 "Near representatives", §1.4 and §5.2 here. §3.7 identifies the two objects, so nothing is proved twice with different content, but the scope bullet records only the identification and not the three statements that coincide.

**Repair.** Add one sentence to the bullet: "Along an ultrafilter the near representatives of §1.3 and the completeness statements of §§1.4 and 5.2 are the corresponding statements of LengthSpacesAndPointedLimitsDictionary §1.7 for the pointed spaces `(E_i, 0)`; they are stated here because they are needed for proper filters and for groups with their algebraic structure."

## Verified sound

| target | attack | computed | result |
|---|---|---|---|
| §1.2 quotient norm is `limsup_F ‖x_i‖` | `x = (2,1,1,…)` on `ℕ`, cofinite filter; then `F = ⊥` | Quotient norm `1`, sup norm `2`; for `⊥` both sides `0` under the stated convention | holds |
| §1.3 near representatives | `‖ξ − ξ′‖ < ε` with representative of `ξ′` far from `x` off a member | Replace `x′_i` by `x_i` where `‖x_i − x′_i‖ ≥ ε`; changed set is not in `F`-most | holds |
| §1.4 completeness for complete factors (headline) | `ℓ∞(ℚ)/c₀`: incomplete factors, countably incomplete filter | Diagonal `x_i = x^i_i` is within `2^(1−n)` of the `n`-th class; factors not used | holds; consistent with §5.2 |
| §1.5 third Check | `δ = 2`, `ε = 1` | The two images are at distance exactly `1` | holds |
| §2.3 operator norm of induced map | Take the constant family; then a family with norms frequent near `L` | `≤` from the family bound; `≥ L − 2ε` after shell rescaling on a frequent set | holds, proper filters |
| §2.5 norm is submultiplicative, not multiplicative | `x = (1,0,1,0,…)`, `y = (0,1,0,1,…)` in `ℓ∞/c₀` | `‖x‖ = ‖y‖ = 1`, `xy = 0`; with weights `2` vs `4` | holds |
| §2.6 units (headline; `isUnit_mk_nullIdeal_iff`) | Drop completeness: `ℝ[t]`; drop `‖1‖ ≤ 1`; zero ring | `‖x b_n − 1‖ = 2^(−n)` with no inverse; `(⇒)` holds with bound `M(‖1‖+1)`; zero ring both sides true | holds; see C04 |
| §3.2 ultraproduct of fields is a field | `Φ = |y − √2|` over `ℚ`-factors | Infimum `0` attained in the ultrapower, not in `ℚ` | holds |
| §3.4 residue and value data | `ℚ_p` over the primes; `[p]` with `‖p‖ = p^(−(i+1))` | Norms in `{0, 1}` in the limit; `‖[p]‖ = 0` | holds |
| §3.6 algebraic ultraproduct | `b = [p^i]` | Nonzero in the algebraic ultraproduct, zero in the metric one; map is not injective | holds |
| §3.7 ultralimits | `Δ` onto for a proper `E`, countably incomplete `U` | Onto fails: an `ε`-separated or non-convergent Cauchy sequence read along `n(i)` | holds as stated |
| §4.1 norm profiles | `2p + 1` in `ℚ_p`; `𝔽₂[t]` | Unit of norm `1 ≤ 3`; ratios `2^(n² − n)` unbounded, so the bound hypothesis is needed | holds |
| §4.3 compactness (headline; `isCompact_setOf_profile`) | Empty profile set; `‖1‖ > 1` in `k` | Closed subset of a product of compact intervals in every case | holds; see C04 |
| §4.4 non-attainment Check | `a₁, a₂` alternating | Limit profile is attained only in the ultrapower | holds |
| §5.3 saturation (`exists_forall_limsup_le_zero`) | `F = ⊥`; a constant `C < 0` | `⊥` gives the zero quotient, trivially true; `C < 0` makes the hypothesis vacuous or forces `d = 0` | holds |
| §5.4 centre-nested vs spherical | Non-monotone radii | Running minima `s_n` and dropped indices give the Tau Ceti class | holds |
| §5.5(a) (headline; `sphericallyCompleteSpace_of_countablyIncomplete`) | Cofinite filter on `ℕ`; unbounded diagonal | `C = ‖ξ₀‖ + r₀` bounds it; `ξ_k` solves the first `k+1` conditions | holds for every countably incomplete proper filter |
| §6.1 roots (`exists_isRoot_ultraproduct`) | `p = 0`; leading coefficient tending to `0` | `p = 0` trivial; Cauchy bound uses the stated lower bound on the leading coefficient | holds |
| §6.2(d) value group | Radii in `[r/2, 2r]` | Finitely many powers of a generator there; limit value attained | holds |
| §6.3 embedding (headline) | `ℂ_p`, principal vs `Filter.hyperfilter ℕ` | Principal gives `ℂ_p`, not spherically complete; hyperfilter gives the stated extension | holds |
| §6.5 p-basis transfer (`exists_isPBasis_ultraproduct`) | `𝔽_p(t, s)` with unbounded distortion | Without the uniform bound the family is not `p`-independent in the limit; with it `‖c‖^p ≤ a‖y‖C^(r(p−1))` | holds |

- Sections recomputed: 33 of 33 in Layers 1–6, every Check included; false statements: none.
- `Suggested.lean`: elaborates at the head with 12 warnings, all `declaration uses sorry`; no `set_option`, no sorried data, 12 sorried theorems.
- Padding probe (`rfl`, `infer_instance`, `simp`, `exact?`) on the 12 theorems: none closes.
- Library names cited in the README: about 110 checked at the pins, all resolve (`exists_injective_nat` through Mathlib's `export Countable`).
- Duplication at the pins: Mathlib and Tau Ceti have no reduced product or metric ultraproduct of normed groups; Tau Ceti's `lp.c0Ideal` and `SphericallyCompleteSpace` are used, not restated.
- Source locators read: HEI80, GLG22, MIH26, HL22, FHS10, DAW07 (arXiv) and eleven OAI26lib files; every locator read states what is cited, with C03 the one too-wide locator.
- Filed text: 10 sections compared; departures: none
- Pull request diff: three files, all inside the folder; no fingerprint change to an existing section.

Downstream use: PressureLawsAndTaggedPacketsPartIII §1.1, reduced product of normed algebras with its limsup norm → §§1.2, 2.1, 2.2.
Downstream use: PressureLawsAndTaggedPacketsPartIII §1.1, contractions induced by uniformly bounded families → §2.3.
Downstream use: PressureLawsAndTaggedPacketsPartIII §1.1, ultrametric and power-multiplicative norms pass to the quotient → §2.5.
Downstream use: PressureLawsAndTaggedPacketsPartIII §1.1, completeness of the limit algebra → §1.4.
Downstream use: PressureLawsAndTaggedPacketsPartIII §1.1, words evaluated coordinatewise and the profile as a limsup → §§1.5, 4.2.
Downstream use: PressureLawsAndTaggedPacketsPartIII §1.1, compactness of the set of profiles and realisation of a limit profile → §4.3.
Downstream use: ResolutionInPositiveCharacteristicPartIV, PartVI and PartVII are planned and have no text; the clauses `## Downstream consumers` lists for them (diagonal isometry → §2.4, spherical completeness along `Filter.hyperfilter ℕ` → §5.5, embedding → §6.3, p-basis transfer → §6.5) are stated with hypotheses a complete field of characteristic `p` meets.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, §3.7, §5.5, Scope | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, open #6314 | yes | ultralimit along any ultrafilter, bounded representatives, completeness, countable incompleteness; merge after #6314 |
| Conventions, §6.5, Scope | DerivedDeRhamCohomology §0.23 | yes | yes | p-bases; `TauCeti.IsPBasis` at the pin |
| §6.5, Scope | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes | yes | |
| §3.6, Scope | ArcTopologyAndDescent §3.6 | yes | yes | algebraic ultraproducts of valuation domains |
| §6.3 | DefectOfValuedFields §9.2 | yes | yes | `ℂ_p` algebraically closed of height one |
| §6.3 | LocallyAnalyticDistributions §0.3 | yes | yes | `ℂ_p` not spherically complete |
| Scope | LocallyAnalyticDistributions §0.2 | yes | yes | Hahn–Banach over spherically complete fields |
| Scope | PadicFunctionalAnalysis §1.3 | yes | yes | spherical completeness statements |
| Scope | EnhancedDerivedSheaves §E1.7 | yes | yes | uses `TauCeti.SphericallyCompleteSpace` |
| Scope | BanachSpaceTheory §1.3 | yes | yes | Banach limits on `ℓ∞` modulo `c₀` |
| Scope | CStarAlgebras §5.4 | yes | yes | bounded product modulo `c₀` |
| §5.3 | CStarClassification §5.1 | yes | yes | used by a Check only: the ultrapower `A_ω` along a free ultrafilter on `ℕ` and its relative commutants; §5.1 constructs both |
| Scope | CStarClassification §5.1 | yes | yes | `A∞`, `A_ω` |
| Scope | VonNeumannAlgebras Layer 12, §13.2 | yes | yes | §13.2 heading carries the tag (V13b) |
| Scope | SchattenClassesAndSchurMultipliers §6.4 | yes | yes | |
| Scope | FactorRigidity, CategoricalOperatorAlgebras | yes | yes | tracial and Ocneanu ultrapowers, no section number given |
| Scope | MeasurableCardinalsAndUltrapowers §1.1 | yes | yes | first-order ultrapowers |
| Scope | SaturationAndQuantifierElimination §0.4 | yes | yes | |
| Scope | MotivesAndAlgebraicCyclesPartII §0.4 | yes | yes | ultraproduct residue fields of bounded products |
| Scope | ContinuousRankLatticesAndFiltrations §§11.4–11.5 | yes, open #6941 | yes | |
| Scope | ContinuousRankLatticesAndFiltrationsPartII §6.2 | yes, open #7002 | yes | |
| Scope | RationalTwoTorsionTwoConverse §2.6 | yes, open #3403 | yes | the quotient of `∏ O_j` is a discrete valuation ring |

Overlap check: read ResolutionInPositiveCharacteristicPartV (#7897), ContinuousRankLatticesAndFiltrationsPartII (#7002), LengthSpacesAndPointedLimitsDictionary (#6314), PressureLawsAndTaggedPacketsPartIII (#8415), MeasurableCardinalsAndUltrapowers (#7280 and on `main`) and PadicFunctionalAnalysis; nothing shared. LengthSpacesAndPointedLimitsDictionary §1.7 is cited and identified in §3.7 (see C05); PressureLawsAndTaggedPacketsPartIII is a consumer; ResolutionInPositiveCharacteristicPartV uses hyperreals only. RelativeFarguesFontainePartII §11.5 and DiamondSixOperations cite maximally complete fields inside routes and state no second copy of §6.3(b).

Dependency check: `depcheck: 104 roadmaps, 477 edges, 0 problem(s)`.

Section check: `sections: 0 finding(s)` against `main` at 784cd2c, with LengthSpacesAndPointedLimitsDictionary read at the head of #6314.

## Not verifiable

- BBHU08 (four locators in Layers 1 and 5): no legally readable copy was at hand; the statements it is cited for were checked mathematically and against HEI80 and FHS10 only.
- DAW07: locators were read in the arXiv version (§1.1, pp. 2–3); the journal pagination was not compared.
- OAI26lib: `Saturation/Ultrapower.lean`, `PotentArc.lean` and `FieldExtensions.lean` were not read; the eleven files read are those the headline sections cite.
- The venues the References give for DAW07, GLG22, FHS10 and BBHU08 were not reopened this round; HEI80 was confirmed from the scan and HL22 from the publisher's page (J. Symb. Log. 91(4), 2026, 1365–1387).
- ResolutionInPositiveCharacteristicPartIV, PartVI and PartVII have no README, so the downstream-use check for them rests on what `## Downstream consumers` says they need.

## Source issues

- none

Source independence: OAI26lib has the largest share of locators in the layers (21 of 66), then HEI80 (13). The six layers follow neither HEI80's section order nor the file layout of OAI26lib; proper filters, noncommutative rings and the `lp` carriers are in neither. Twelve passages were compared with seven sources and none shares wording; for example §5.1 chooses the largest `k ≤ n(i)` where GLG22 uses the sets `I_n \ I_(n+1)`.

Research link: Banach-space ultraproducts (Heinrich, J. reine angew. Math. 1980), continuous model theory (BBHU08; Farah–Hart–Sherman), ultraproducts of valued fields (Hils–Ludwig, J. Symb. Log. 2026). In the repository, PressureLawsAndTaggedPacketsPartIII §1.1 (open, #8415) cites nine sections here, and the planned parts of ResolutionInPositiveCharacteristic are to use Layers 3, 5 and 6.

Scope: in scope by a maintainers' decision — reduced products and metric ultraproducts are refereed mathematics (HEI80, HL22), but the unit criterion, spherical completeness, the embedding of §6.3, profile compactness and p-basis distortion are carried only by the unrefereed OpenAI `openai/math` development, which Decision 1 admits; the filter-level form of §5.5(a), beyond that development's ultrafilter form, is covered by the maintainer's decision on this pull request.

## For the human reviewers

- Layer 4 and §6.5 have no refereed source: only OAI26lib carries them. The mathematics was recomputed here and is sound; whether Decision 1 is meant to cover whole layers is a maintainers' judgement.
- §5.5(a) for every countably incomplete proper filter is proved in no cited source; the route in the README was checked step by step and is complete.
- Merge order: §3.7 and §5.5 cite LengthSpacesAndPointedLimitsDictionary §1.7, which is not on `main`; this pull request should land after #6314.
- C01 and C02 also apply to the pull request description, which repeats the Summary's sentences.
- BBHU08 was not read; its four locators are unchecked.
