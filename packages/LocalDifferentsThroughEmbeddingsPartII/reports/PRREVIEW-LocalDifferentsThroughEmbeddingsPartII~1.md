# Review of LocalDifferentsThroughEmbeddingsPartII (pull request #9547 at d681716)
**Verdict:** accepted

**Summary.** Accepted, with no findings. The thirteen laws of `Pads`, the contact formula with its two lower bounds, the identification idx = e_𝔭, the sharp extension bound, the sum formula and the last break all match the collection's Lean at the cited locators. They also recompute correctly on ℚ(i), ℚ(√2), ℚ(√−5), ℚ(√3), ℚ(ζ_8) and the cubic field of discriminant −23. The supplier addition, RamificationOfCompleteDiscretelyValuedFields §4a.4, is correct, general and placed by the rule. There is one format note and nothing blocking. One licence question is left for the human reviewers: several `Suggested.lean` names are shared with the openai/math Lean files.

## N01 — The supplier addition adds §4a.4 but no line to the supplier's own lists, so the host roadmap does not say who uses the new section

In RamificationOfCompleteDiscretelyValuedFields, the Downstream consumers section (line 1170) does not name LocalDifferentsThroughEmbeddingsPartII. The within-roadmap order in the Dependency order paragraph (line 1158) also still ends at §4a.3. A reader of the supplier therefore cannot see that §4a.4 rests only on §3a.1, or that this roadmap consumes it. One sentence appended to each list would fix both.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 laws 6, 7 (Check) | ℚ(√2) ⊆ ℚ(ζ_8), p = 2 | localDiff 1.5·log 2 and 2·log 2; law 7 allows 3.5·log 2; (A2)(iii) gives 2.75·log 2; law 6 for ℚ(i), ℚ(√2): 2 ≤ 1 + 1.5 | holds | none |
| 1.1 law 4, no inclusion | ℚ(i), ℚ(√−5), p = 2 | −5·3⁻¹ ≡ 1 mod 8, so √5 ∈ ℚ₂(√−3) ⊆ e(ur e); 1 + √3 root of X² − 2X − 2, derivative 2√3 has v = 2, d = 1 on both sides | log 2 ≤ log 2 | none |
| 1.1 law 9 needs Galois | α³ = α + 1, p = 23 | localDiff 0 and (log 23)/2 ≈ 1.5677 against diffLog (log 23)/3 ≈ 1.0452; law 10: 23 divides −23 | negative control holds | none |
| 1.1 law 11 | ℚ(i)·ℚ(√2); ℚ(i)·ℚ(√5) | 2·log 2 < 2.5·log 2; ‖disc‖ = 4²·5² = 400, (log 400)/4 = log 2 + (log 5)/2 (equality) | holds | none |
| 1.1 law 12 | K = ℚ, L = ℚ(i); S = {2}, and S = {2, 3} with c(3) = −1 | R = log 2 ≤ log 2; the hypothesis at 3 reads 0 ≤ −1, so the false conclusion log 2 ≤ log 2 − 1 is not asserted | holds | none |
| 1.1(c) bound | ℚ(ζ_8) at 2 | 2·log 2 ≤ log 2 + log 4; the variant "≤ log p" fails | holds | none |
| `Pads` against OAI API.lean | the 13 fields one by one; `ur`, `inertia`, `stab`, `idx`, `rel` bodies | same hypotheses and conclusions; rdLog = log of Mathlib `rootDiscr` = log‖d‖/n | match | none |
| `localDiff_eq_finsum_cost` (1.2(a)–(b)) | ℚ(ζ_8) at 2, x = ζ_8 − 1 | ‖x‖ = 2^(−1/4); costs for a = 3, 5, 7 are ½, 1, ½ (×log 2), sum 2·log 2 = (8/4)·log 2 | holds | none |
| `log_div_idx_le_neg_log_norm_sub` | ℚ(√3) at 3; ℚ(ζ_8) at 2 | −log‖2√3‖ = (log 3)/2 = (log 3)/idx (equality, tame); ζ_8 costs ≥ (log 2)/4; gx ≠ x by 1.2(j) | holds | none |
| `localDiff_eq_zero_or_log_div_two_le` | ℚ(√3) at 3; ℚ(i) at 5 | (log 3)/2 exactly; split prime gives 0 | holds | none |
| `idx_eq_ramificationIdx` | ℚ(i) at 2, 3, 5 | idx = 2, 1, 1 = e_𝔭; the variant idx = [K : ℚ] gives rad 5^(−1/2), which is not attained (values in 5^ℤ) | holds | none |
| `localDiffAt_eq_sum_contact` | ℚ(i) at 3; ℚ(√2) at 2; K = ℚ | ‖2i‖ = 1, so the contact is 0 = v_𝔭(𝔇)·log 3/1; contact ‖2√2‖ gives 1.5·log 2 = (3/2)·log 2; for ℚ, multiplicity 0 and e = 1 | holds | none |
| `localDiff_le_add_log_sub_log_norm_relIndex` | ℚ ⊆ ℚ(i); ℚ(√2) ⊆ ℚ(ζ_8) | log 2 ≤ 2·log 2; 2 ≤ 3.5 (×log 2); ‖F′(e(x))‖ = 2^(−1/2) ≥ ‖2‖/2 = 1/4 | holds | none |
| `neg_log_norm_discr_eq_sum_localDiffAt` | cubic at 23; ℚ(ζ_8) at 2 | 0 + 2·(log 23)/2 = log 23 = −log‖−23‖; 4·2·log 2 = 8·log 2 = −log‖256‖ | holds | none |
| `exists_lastBreak` | ℚ(ζ_8) at 2 | g = σ_5; ℚ(√2) and ℚ(√−2) each 1.5·log 2, so 2 ≤ 3; ℚ(i) is fixed by σ_5 and exempt | holds | none |
| 1.2(c)–(d) on a tower | ℚ(√2) ⊆ ℚ(ζ_8) | r = 2, 2·2 = 4 = idx(L), rad(L)² = 2^(−1/2) = rad(K); over a: ½ + 1 = 3/2 = cost_K(a); over 1: σ_7 contributes ½ | holds | none |
| 1.2(j) radius needed | x = 2 in ℚ(i) at 2 | ‖2‖ = ½ < 2^(−1/2), and both conjugates equal 2 | negative control holds | none |
| 1.2(e′) | L Galois, K = ℚ | idx(L) divides [L : ℚ], so −log‖[L:ℚ]‖ ≥ −log‖idx‖; matches LDTE §3.8(b) statement 7 | holds | none |
| `pads` (1.3) | OAI Global.lean `theorem pads`, 13 field terms | field lemmas exists_uniform … rdLog_map as listed; contact-sum local different, linked by `localDiffAt_eq_sum_contact` | holds | none |
| RCDVF §4a.4(i) | ℚ₂ ⊆ ℚ₂(√2) ⊆ ℚ₂(ζ_8) | 2/4 + 3/2 = 2 = 8/4; normalising by e(F′/F) gives 5/2 ≠ 2 | holds | none |
| §4a.4(iii) | r = 2, e(F′/ℚ₂) = 4 | 1/4 ≤ 1/2 ≤ 1/4 + 1; over an unramified base, ν ≥ 1 − 1/r | holds | none |
| §4a.4(iv) | U = {1,7}, U = {1,5} in (ℤ/8)^× | (2+2+1+1)/4 = 3/2 and (2+2+0+0)/4 = 1; subadditivity 2 ≤ 5/2 | holds | none |
| §4a.4(v) | ℚ₂(ζ_8); ℚ₂(i, ζ_3) | j = 3, g = 5, 2 ≤ 2·(3/2); Frobenius lift φ moves ℚ₂(ζ_3), where ν = 0, so the G_0 hypothesis is needed | holds | none |
| §4a.4(vi) | N = ℚ₂(ζ_8), U′ = {1,7}, σ = 5 | v_N(−2√2) = 6 = v_N(−2ζ) + v_N(ζ(i−1)) = 4 + 2 | holds | none |
| Conventions witnesses | ℚ(i) at 2 | contact(v, v̄) = log 2 at x = i; rad 2^(−1/2) = ‖1+i‖, against 1/4 = ‖4‖ with 4 = −(1+i)⁴ | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3 and 2.4 | yes, at #9539 head 233d19e | yes | fixing calculus 1.1(d)–(e), surjectivity of pads 1.2(b), padQ/padAlg 2.3(a), localDiff/ur/inertia 2.4 |
| 1.1 | PressureLawsAndTaggedPackets (Conventions) | yes, #7656 | yes | R_K = log‖d_K‖/n_K |
| 1.1 | PressureLawsAndTaggedPacketsPartIII (Conventions) | yes, #8415 | yes | Unram, diffLog |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes | (c) integral weak approximation, (d′) element of valuation 1 at every prime above p |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields §§3a.1 and 4a.4 | yes (4a.4 added here) | yes | monogenic different by conductor; (A2)(i)–(vi) |
| 1.2 | PadicPeriodRings §§0.5 and 1.1 | yes, main | yes | residue-trivial inertia; isometric extension to ℂ_p |
| 1.2 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4, 3.5, 3.8 and 3.9 | yes | yes | 3.5(e) count n_𝔭 = e_𝔭f_𝔭; 3.8(b) statements 7–8, (c), (i), Remark; 3.9(a)–(b) |
| 1.3 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4 and 3.8 | yes | yes | 3.8(c) R_K = Σ diffLog |
| 1.3 | RamificationOfCompleteDiscretelyValuedFields §4a.4 | yes | yes | (i)–(iv) |
| 1.3 | PadicPeriodRings §0.5 | yes | yes | law 2 |
| 1.3 | PressureLawsAndTaggedPackets / PressureLawsAndTaggedPacketsPartIII (Conventions) | yes | yes | R_K, Unram, diffLog |

Downstream use: `pads` (1.3, the class every consumer cites), 9 clauses: number fields K, L ⊆ ℂ → Mathlib `IntermediateField` + `numberField`; prime p → `Fact`; pad → `ℂ ≃+* ℂ_[p]`; g → `ℂ ≃ₐ[ℚ] ℂ`; localDiff → `localDiff` / LocalDifferentsThroughEmbeddings §2.4(a); ur, inertia → Lean defs / LocalDifferentsThroughEmbeddings §2.4(b); padAlg → `IsAlgebraic ℚ_[p]` / LocalDifferentsThroughEmbeddings §2.3(a); R_K, Unram, diffLog → Mathlib `rootDiscr`, `discr` / PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII Conventions; route → 1.2, RamificationOfCompleteDiscretelyValuedFields §4a.4, PadicPeriodRings §0.5, LocalDifferentsThroughEmbeddings §3.8(c).

Downstream use: sharp extension bound 1.2(e), 5 clauses: stab → `stab`; r → Mathlib `Subgroup.relIndex`; ‖r‖_p → `PadicComplex` norm; uniformiser and F → 1.2(a); inequality → RamificationOfCompleteDiscretelyValuedFields §4a.4(i)–(iii) through 1.2(c).

Downstream use: sum formula 1.2(g), 4 clauses: localDiffAt → Lean def (v_𝔭(𝔇)/e_𝔭)·log p at Tau Ceti `RingHom.padicPrime`; finitely many ring maps K → ℂ_p → Mathlib instance; count n_𝔭 → LocalDifferentsThroughEmbeddings §3.5(e); |disc| = N(𝔇) → Mathlib `NumberField.absNorm_differentIdeal`.

- Source locators checked against the text: OAI26lib, 14 files (API, Defs, Global, Contact, Radius, Orbit, North, Expansion, Fiber, Relative, Extension, Join, Discr, RC/Place/Wild), all 60-odd declaration names cited present, and the statements of Pads, pads, cost_lb, diff_eq, diff_lb, extension_rel, discr_sum, last_break, rel, diff_bound and nat_log_sum compared; OAI26TSF Definition 2.3 (p. 18), Definition 2.7 (p. 20), the following paragraph (pp. 20–21); printed page = marker.
- Library declarations opened at the pins: Tau Ceti `RingHom.padicPrime`/`mem_padicPrime_iff`; `TauCeti.localRootDiscrExp` with `_eq_differentExponent_div_ramificationIndex`, `_tower`, `_eq_of_tower_iff`, `_nonneg`, `_eq_zero_iff`; `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr`, `rootDiscr_le_of_extension`, `RingEquiv.rootDiscr_eq`; `TauCeti.IsLocalRing.addVal_smul_sub_eq_finsum_lowerIndex_of_adjoin_eq_top`, `adjoin_eq_top_of_span_eval_eq_maximalIdeal`; `IsDedekindDomain.HeightOneSpectrum.ramificationIdx_mul_multiplicity_differentIdeal_fixedField`; the three `maximalUnramifiedExtension` lemmas. Mathlib `Ideal.ramificationIdx`, `multiplicity`, `NumberField.rootDiscr`, `Subgroup.relIndex_mul_index`, `Polynomial.sub_dvd_eval_sub`, `conductor_mul_differentIdeal`, `conductor_eq_top_of_adjoin_eq_top`, `NumberField.absNorm_differentIdeal`, `differentIdeal_eq_differentIdeal_mul_differentIdeal`. Every other backticked name was found by grep.
- Cross-roadmap citations resolved: LocalDifferentsThroughEmbeddings (#9539 at 233d19e), 14 clauses; PressureLawsAndTaggedPacketsPartIII (#8415), Conventions and §3.6(c), (d′); PressureLawsAndTaggedPackets (#7656), Conventions; on main, RamificationOfCompleteDiscretelyValuedFields §§3a.1, 4a.3, PadicPeriodRings §§0.5, 1.1, SmallRamificationAndAbelianVarietyBaseCases §1.1 and TateShafarevichFiniteness (Summary); the consumers named are board packages.
- Automatic checks: full gate with supplier gaps, every counter 0; dependency check "179 roadmaps, 1073 edges, 0 problem(s)"; section check "0 finding(s)".
- Elaboration: a copy of Suggested.lean with 20 `#check @…` lines elaborates with 9 `sorry` warnings only, and the elaborated types match the README with no binder lost. The one-tactic probe (rfl, simp, infer_instance, norm_num, positivity, le_rfl) leaves all 9 theorems unsolved.
- Copy scan: shared 8-word runs of the README, Suggested.lean and the addition against the manuscript and 14 library files are only titles and formula fragments (largest: localDiff sums from the Pads fields).
- Filed text: 3 sections compared (§§1–3 of board issue 42587, with the addition (A2)); departures: none. (A1) follows its text to LocalDifferentsThroughEmbeddings §3.5(e), and (A2) is at RamificationOfCompleteDiscretelyValuedFields §4a.4, as the accepted design placed them.
- Overlap check: read LocalDifferentsThroughEmbeddings, PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartIV, RamificationOfCompleteDiscretelyValuedFields (main and #6810, which merges cleanly), PadicExtensionFamilies and NumberFieldArithmetic. Shared: contact, localDiff, ur and inertia are owned by LocalDifferentsThroughEmbeddings §2.4 (cited); R_K = Σ diffLog is owned by RestrictionSpacesOfStationsPartIII §0.14(b) through LocalDifferentsThroughEmbeddings §3.8(c) (cited); normalized differents over a base are owned by RamificationOfCompleteDiscretelyValuedFields §4a.4 (added here); nothing else is shared.

Source independence: 22 passages compared with 2 readable sources (OAI26TSF and OAI26lib), none shared beyond titles and formulas; largest share OAI26lib, 29 of about 50 locators; contents compared with OAI26lib's SF/Pad file list: independent (1.1/1.2/1.3 and the clause letters follow the filed text, and the clauses do not follow the library's file order).

Research link: the laws are the local discriminant bounds that OAI26TSF §2.2 (pp. 20–21) uses for the fields of points on torsors in its finiteness argument for Ш. They rest on Hilbert's different formula and the subgroup formula (Serre, Local Fields, IV §1). Based on the README's Relation to the manuscript and the manuscript's pages read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and fit tests: the laws and the contact, extension, sum and last-break theorems are OAI26lib SF/Pad (API, Contact, Extension, Discr, Join, Global), built on arithmetic tensor geometry (OAI26TSF pp. 2–3). Field: number theory. No author matches CBirkbeck. Serves TateShafarevichFiniteness (main).

## Not verifiable

- Serre1979 locators (Ch. I §6 Proposition 18; III §4; III §6 Proposition 13; IV §1 Propositions 2 and 4), used in the routes of 1.2 and in the source line of §4a.4: the manifest settles the book as uncertified, with no legal text.
- OAI26lib SF/Pad/Columns.lean and Det.lean are cited only in the Remark's outline; they were not opened. The library was read as text and not built.

## Source issues

- none

## For the human reviewers

- Licence: the structure `Pads` with its five fields, and `pads`, `ur`, `inertia`, `stab`, `idx`, in TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/Suggested.lean share names and statements with openai/math lean/OAI/NumberTheory/ShaFiniteness/Pad/{API, Orbit, Global}.lean at 25d68c0 (Apache-2.0; these files carry no header).
