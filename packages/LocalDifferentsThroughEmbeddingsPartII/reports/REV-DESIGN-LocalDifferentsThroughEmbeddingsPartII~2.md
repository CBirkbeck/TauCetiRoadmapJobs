<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47474#issuecomment-8113099789 -->
Review (claude) of 1a529cc

Verdict: accepted

**Source independence:** 20 passages compared with 2 sources (six of OAI26TSF: Definitions 2.3 and 2.7 and four stretches of the paragraph after it, against "Relation to the manuscript", 1.2(b′)(ii) and the routes of (A2)(iii)–(v); fourteen declarations of OAI26lib against 1.1(a), 1.1(c), 1.2(a)–(l), the Remark and 1.3), none shared beyond a formula or an argument the mathematics forces; largest share OAI26lib, 17 of 28 locators; contents compared with OAI26lib by its files: three sections against sixteen files, with the clauses of 1.2 in the filed order (representatives last, averages before the sum formula) and not in the files' order: independent. Serre1979 was not read (uncertified, cited by locator).

**Research link:** The laws are the ramification input of the proof of finiteness of Tate–Shafarevich groups in the OpenAI Math Release preprint (2026, unrefereed; README Summary and OAI26TSF §2.2); their classical content is Hilbert's different formula and the different bounds of Serre, *Local Fields* (1979), Ch. III–IV, as the README's routes cite them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the class, its closed term, the extension bound and the sum formula are declarations of openai/math, which I opened; this meets the tests of published and personal mathematics and of fit. Field: algebraic number theory. No cited author matches the pull request's author. The lowest rung cites pinned Tau Ceti differents.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the two findings of the first round are repaired, its two small corrections and its format note are applied, and I found no false statement, no missing hypothesis and no departure from the filed text on recomputing the three sections, the planned section on normalised differents and every passage the repair touched. There are two small corrections, both about the planned section as it will read inside its host roadmap, and one format note; none blocks. The sixteen citations of the base roadmap still resolve against no README, because LocalDifferentsThroughEmbeddings is a package of the board at the triage stage; I checked each against the text of its board issue, and the order of the two designs is a question for the maintainers (last section).

## C01 — The planned section writes `d` for the normalised different, and its host roadmap writes `d` for the different exponent itself

A reader who comes to the new section from the two sections before it will read every `d` in it as a quantity `e` times too large. RamificationOfCompleteDiscretelyValuedFields §3a.1 states Hilbert's formula as "the different exponent `d(L/K)` … is `Σ_(i ≥ 0) (#G_i − 1)`", and §4a.3 proves "`e(L′/K′) = e(L/K)` and `d(L′/K′) = d(L/K)`, so the normalized differents `d/e` agree": there `d` is the unnormalised exponent and the normalised one is written `d/e`. The planned §4a.4 (in the Exact supplier contracts, the paragraph headed "§4a.4 Normalised differents of finite separable extensions") puts `d(F) = δ_F/e_F`. On `ℚ_2(ζ_8)/ℚ_2` the host's `d` is 8 and the planned section's `d` is 2. Nothing in the planned section is false, since it defines its symbol, but the unit is to read as part of the supplier.

The smallest change is in the unit alone: write the host's `d(F/K)` for the exponent and give the normalised quantity a symbol of its own (or the host's `d/e`), and say once, in this roadmap's Conventions under "Normalised differents over a base", that the `d` of (A2)(i)–(vi) as cited in 1.2 and 1.3 is that normalised quantity. No clause changes.

## C02 — Three routes cite clause (ii) of the planned section for the invariance of the ramification index, which the clause does not state

An implementer who follows the citation finds only the invariance of `d`. The route of 1.2(a) says that each `K_e·U` has "ramification index `e_𝔭` over `ℚ_p` by (A2)(ii)"; the route of 1.2(c) says "Unramified base change keeps ramification indices ((A2)(ii) with multiplicativity)"; and the route of laws 4 and 5 in 1.3 uses the same fact. Clause (ii) as stated ends "hence `d(F·E) = d(F)` for every finite unramified extension `E` of `K`". That `F·E` is unramified over `F`, which is what gives `e(F·E/K) = e(F/K)`, is proved inside the route of (ii) ("the inertia group `G_0 ∩ Gal(N/F)` of `N/F` lies in `Gal(N/F·E)`: `F·E` is unramified over `F`") and is not part of the statement. The host's §4a.3 has the invariance of `e` only for the completed maximal unramified extension.

Add to the statement of (ii): "for every finite unramified extension `E` of `K`, `F·E` is unramified over `F`, so `e_(F·E) = e_F` and `d(F·E) = d(F)`". Tested on `F = ℚ_2(i)`, `E = ℚ_2(ζ_3)`: `e = 2` and `d = 1` for both `F` and `F·E`, as the Check "The element must lie in G_0" already computes.

## N01 — The needs lines of 1.2 and 1.3 name all of Layer 4a of the supplier

The Dependencies paragraph already says §4a.4, and the route of 1.2(b′) also uses §4a.3. Once the unit has its id, the needs lines would read `RamificationOfCompleteDiscretelyValuedFields §§4a.3 and 4a.4` in 1.2 and `RamificationOfCompleteDiscretelyValuedFields §4a.4` in 1.3.

## Questions for the author

- The base's triage fixes the ids 1.1–1.2, 2.3–2.4, 3.5–3.9, 4.10–4.12 and allows a contiguous numbering instead if a check refuses these. If the base's design takes the second, will the table of the Conventions and the sixteen citations follow it at the package stage? I could not check this: the base has no design.

## Verified sound

**The first round, finding by finding.**

- F01 (unsigned citations of the base): repaired. The needs line of 1.1 now reads "LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3 and 2.4", that of 1.2 "LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4, 3.6, 3.8 and 3.9", that of 1.3 "LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4 and 3.8", and the Dependencies paragraph uses the same lists; the sentence of the Conventions announcing the unsigned form is gone. The section check now reads all sixteen (output below). I looked for the pattern in the rest of the text: every other citation on a needs line or in Dependencies carries its roadmap's full name and a sign (`PadicPeriodRings §§0.5 and 1.1`, `PressureLawsAndTaggedPacketsPartIII §3.6`, `RamificationOfCompleteDiscretelyValuedFields §3a.1`), and no shorthand stands for another roadmap there.
- F02 (the radius witness): repaired. The bullet now reads "the variant p^(−idx) would give 1/4, which |e(·)| takes on ℚ(i) (at 4 = −(1 + i)⁴) but which is not its largest value below 1, since |e(1 + i)| = 2^(−1/2) lies strictly between 1/4 and 1". Recomputed: `(1 + i)² = 2i`, `(1 + i)⁴ = −4`, `|4|_2 = 1/4 < 2^(−1/2) ≈ 0.7071 < 1`. The same pattern elsewhere: the Check of 1.2 that `5^(−1/2)` is not attained on `ℚ(i)` at 5 is true (the prime splits, values in `5^ℤ`).
- C01 (the cycle in the plan): repaired. I ran a depth-first search over the `target:` prerequisites of the nineteen targets of `design/plan.json`: no cycle and no dangling reference; `1.2.b_prime` no longer needs `1.2.g`, and the new `1.2.b_prime_ii` needs both. Dependencies now says "(g) uses (b′)(i); (b′)(ii) uses (g)".
- C02 (the library's form of the subgroup formula): repaired. The route of (iv) now ends with the comparison with `IsDedekindDomain.HeightOneSpectrum.ramificationIdx_mul_multiplicity_differentIdeal_fixedField`, which I opened (`TauCeti/NumberTheory/NumberField/LocalGlobal/Different/Permutation.lean`): its left side is the ramification index of `w` over the fixed field times the multiplicity of the prime below `w` in the different of the fixed field, its right side `Σ_i (#G_i − #(G_i ⊓ H))`. That is (iv) times `#G_0 = e(N/F)·e_F`, as the new sentence says: on `ℚ(ζ_8)` at 2 with `U = {1, 7}`, `2·3 = 6 = 2 + 2 + 1 + 1`. The Scope bullet names the declaration and PadicExtensionFamilies §2.3, whose proof regroups `Σ_(σ ∉ H_E) i_G(σ) = Σ_t (#G_t − #(G_t ∩ H_E))`.
- N01 (the consumer sentence in the unit): repaired. The sentence is now in the paragraph that introduces the unit, and the unit has a needs line in the host's form (`*Needs:* 3a.1 (…); Mathlib …; Tau Ceti …`); each of its six items is used by a route of (i)–(vi) and exists (below).
- The round's second question (`R_K ≥ 0`): the Conventions now give the reason, "as disc K is a nonzero integer (Mathlib `NumberField.discr_ne_zero`)", which I opened in `Mathlib/NumberTheory/NumberField/Discriminant/Defs.lean`.

**Principles.** No route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no algorithm; the design has no Lean file. The three sections are the roadmap's own division (the class, the orbit, the proof that the class holds) and follow the filed text, not a source's contents.

**Dependency check.**

```
candidate: LocalDifferentsThroughEmbeddingsPartII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 954 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

**Section check.**

```
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:98: LocalDifferentsThroughEmbeddings §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:98: LocalDifferentsThroughEmbeddings §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:98: LocalDifferentsThroughEmbeddings §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:98: LocalDifferentsThroughEmbeddings §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:177: LocalDifferentsThroughEmbeddings §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:177: LocalDifferentsThroughEmbeddings §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:177: LocalDifferentsThroughEmbeddings §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:177: LocalDifferentsThroughEmbeddings §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:177: LocalDifferentsThroughEmbeddings §3.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:177: LocalDifferentsThroughEmbeddings §3.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:177: LocalDifferentsThroughEmbeddings §3.9: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:213: LocalDifferentsThroughEmbeddings §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:213: LocalDifferentsThroughEmbeddings §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:213: LocalDifferentsThroughEmbeddings §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:213: LocalDifferentsThroughEmbeddings §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/README.md:213: LocalDifferentsThroughEmbeddings §3.8: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 16 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All sixteen lines name the base, and they are what the first round's F01 asked the text to show. The base is a package of the board at the triage stage, with no README on main, in an open pull request or on the board. I do not raise them as a finding: the filed text (board issue 42587, Notation and the Needs lines of §§1–2) prescribes these citations of Part I, no edit of this design can clear them, and I resolved each one against the base's specification instead (next paragraph and Not verifiable). No line concerns any other supplier, and there is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

**Citations of the base, against the text of board issue 42586 as it stands (updated 26 December 2026).** With the ids of the base's triage (Layer 1: 1.1–1.2; Layer 2: 2.3–2.4; Layer 3: 3.5–3.9): §1(d) (an element lies in a subfield exactly when every automorphism fixing the subfield fixes it, any cardinality) and §1(e) (fixing `K ⊔ L`, every automorphism fixes ℚ); §2(a) (number fields lie in the algebraic closure of ℚ), §2(b) (every ring map of an algebraic `K` into `ℂ_p` is `e|_K` for a pad), §2(c) (index `[K : ℚ]`); §3(a) (`padQ e ⊆ padAlg e`, the algebraic numbers in `padAlg e`), §3(c) (isometric transport of embeddings with equal absolute values), §3(e) (automorphisms fixing `padQ e` preserve `padAlg e` and `|e(·)|` on it); §4(a) (`localDiffAt(v) = d(K_v)·log p`, contact), §4(b) (`e(ur e)` is the maximal unramified extension of `ℚ_p`, `inertia e = Aut(ℂ/ur e)` maps onto the inertia group of `ℚ_p`, every element of `inertia e` fixes `padQ e`) and its Remark (`v_𝔭(𝔇_K)` is the different exponent of the completion, by the two Tau Ceti declarations); §6 with the count (A1) (for `K = ℚ`, `Ω = ℂ_p`: `[K_𝔭 : ℚ_p] = e_𝔭 f_𝔭` ring maps above `𝔭`); §8(b) statement 7 (`diffLog(K, p) ≤ log p − log‖[K : ℚ]‖_p` for `K` Galois) and §8(c) (`R_K = Σ_(p∈s) diffLog(K, p)`); §9(a)–(b) (the centre and the residue map of an embedding; equal centres exactly for equal absolute values). Each states what 1.1–1.3 use of it.

**Other cross-roadmap citations, resolved now.** RamificationOfCompleteDiscretelyValuedFields on main: `### 3a.1` (the criterion "`F/K` is unramified exactly when `G_0 ≤ H`", `Algebra.adjoin A {x} = ⊤` for separable residue extension, `lowerIndex B σ = v_L(σx − x)`, `H_i = H ∩ G_i`, Hilbert's formula); `### 4a.3` (`e` and the different exponent kept under the completed maximal unramified base change, and in its proof the uniformiser generating the integer ring of `L` over that of `K_0`, with Serre I §6, Proposition 18); Layer 4a keeps the setting of Layer 3a with a perfect residue field, its last unit is `### 4a.3`, and no heading or sentence uses the id 4a.4; the README has a `## Downstream consumers` list. PadicPeriodRings on main: `### 0.5` (the residue-trivial automorphisms are the inertia group, for an algebraic closure `Gal(K̄/K^un)`), `### 1.1` (isometric extension of the Galois action to the completion). PressureLawsAndTaggedPacketsPartIII at its open head: Conventions, §3.6(c) (integral weak approximation) and §3.6(d′) (an element of `O_K` of valuation 1 at every prime above `p`). PressureLawsAndTaggedPackets at its open head: Conventions (`n_K`, `R_K = log abs(d_K)/n_K`). SmallRamificationAndAbelianVarietyBaseCases §1.1 on main has `v_p(|d_K|) = nδ` for Galois `K`, the identity of law 9. PadicExtensionFamilies `### 2.3` on main, as above. TateShafarevichFiniteness is on main; the consumers named in the Summary are packages of the board, and four I opened (AbelianTorsorPointsPartII, AmbientAbelianVarietiesPartV, SmallSectionsOnAmbientAbelianVarietiesPartIII, EllipticCurveTorsorPointsPartV) cite this roadmap in their filed texts.

**Sources: the seeded sample (1.1, 1.2, 1.3), all read in the text.**

- 1.1, `SF/Pad/API.lean`: `class Pads : Prop` has the thirteen fields named in the README's locator in that order, with the hypotheses of laws 1–13 (law 4 from `∀ g ∈ inertia e, Fixes g K → Fixes g L` alone; law 7 with `K ≤ L`, `d : ℕ`, `finrank ℚ L ≤ d * finrank ℚ K` and the bound `+ log p + log d`; law 8 with `g.trans e`, that is `e∘g`; law 12 with a finite set, `c : Nat.Primes → ℝ` and both hypotheses over all pads). The eleven lemmas of its namespace are the consequences of 1.1(c), each under `[Pads]`.
- 1.3, `SF/Pad/Global.lean`: `theorem pads : Pads where`, a closed term whose thirteen fields are `exists_uniform` (with `le_rad`), `residue`, `diff_nonneg`, `localDiff_mono`, `diff_zero_iff`, `localDiff_sup`, `extension`, `localDiff_map`, `localDiff_galois`, `unram_iff`, `rdLog_sup`, `rdLog_le`, `rdLog_map`, as the locator says (OAI26lib lines 126–142).
- 1.2, all sixteen files of the locator: `Orbit.lean` (`loc`, `stab`, `Orbit`, `idx`, `rep`, `mem_loc`, `rep_mk`, `rep_one`, `rep_smul`, `emb`, `emb_injective`, `rep_norm`; no number-field hypothesis on the orbit, as (i) says); `Radius.lean` (`rad = exp(−log p / idx)`, `le_rad` for `x ∈ loc K e`, `Uniform`, `Uniform.inj`, `exists_uniform` with `x : 𝓞 K`, `cluster_iff`); `North.lean` (`ur_bound`, `residue`, `cluster`); `Expansion.lean` (`Uniform.expand`: coefficients with `‖e c‖ ≤ 1` and `P.eval (rep a x) = rep a y`; `Uniform.distance_le`); `Contact.lean` (`cost`, `Uniform.cost`, `cost_one`, `cost_lb`: `log p / idx ≤ cost a` for `a ≠ 1`, `diff_eq`, `diff_lb`: `log p / 2`, `diff_zero_iff`); `Fiber.lean` (`restrict`, `rel`, `rel_mul`, `fiber`, `card_fiber`, `rad_rel`, `rel_bound`); `Relative.lean` (`relpoly`, `sum_cost_fiber` for `a ≠ 1`, `localDiff_tower`); `Extension.lean` (`relative_log`, `derivative_le`: `‖rel‖·p⁻¹ ≤ ‖e(F′(x))‖`, `extension_rel`); `Global.lean` (`diffLog_avg_up`, `diffLog_sup`, `diffLog_le`); `Discr.lean` (`discr_sum`, `diffLog_avg`); `Join.lean` (`last_break`, and `localDiff_sup`); `Defs.lean` (`padContact` as `−log` of the supremum over `𝓞 K`, `localDiffAt` as the finite sum of contacts, `localDiff`); `RC/Place/Wild.lean` (`diff_bound`: `diffLog K p ≤ log p − log‖finrank ℚ K‖`, `nat_log_sum`); `Columns.lean` and `Det.lean` exist at the commit. Every name the README gives is a declaration of the file it is given for, and each statement is the README's clause.
- OAI26TSF: Definition 2.3 on printed p. 18 (line 853), Definition 2.7 on p. 20 (line 971), the paragraph after it on pp. 20–21 (lines 981–1014, the running head of p. 21 at line 1004). It has the bound `1 + v_q(e)` (line 987), the subgroup formula (lines 989–1000), subadditivity for composita (lines 1001–1006) and the factor two for the different and the last upper break (lines 1007–1013), as "Relation to the manuscript" and the source line of the planned section say.

**Library declarations opened at the pins.** Tau Ceti, each under the name and namespace the README writes: `TauCeti.localRootDiscrExp` with `_eq_differentExponent_div_ramificationIndex`, `_nonneg`, `_eq_zero_iff` (`↔ IsUnramified K L`), `_tower`, `_eq_of_tower_iff` (`NumberTheory/LocalField/Discriminant/Normalized.lean`); `TauCeti.differentExponent_tower`, `TauCeti.differentExponent_eq_zero_iff`, `TauCeti.ramificationIndex_sub_one_le_differentExponent`, `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation`, `TauCeti.differentExponent_eq_finsum_lowerRamificationGroup` (`NumberTheory/LocalField/Different/`); `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_adicCompletionIntegers`, `…differentExponent_adicCompletion_eq_multiplicity_differentIdeal`, `…ramificationIdx_mul_multiplicity_differentIdeal_fixedField`; `TauCeti.maximalUnramifiedExtension_eq_adjoin`, `TauCeti.mem_maximalUnramifiedExtension_of_pow_eq_one`, `IntermediateField.le_maximalUnramifiedExtension_iff` (`E ≤ maximalUnramifiedExtension K Ω ↔ IsUnramified K E`); `TauCeti.IsLocalRing.adjoin_eq_top_of_span_eval_eq_maximalIdeal`; `TauCeti.IsLocalRing.addVal_smul_sub_eq_finsum_lowerIndex_of_adjoin_eq_top` (for a finite group `H` with invariants `C`, generators `x` of `B` and `y` of `C` over `A`, and any `σ : G`: `addVal B (σ • y − y) = ∑ᶠ τ : H, lowerIndex B (σ * ι τ)`, the form clause (vi) uses twice); `TauCeti.IsDiscreteValuationRing.exists_adjoin_eq_top`; `RingEquiv.rootDiscr_eq`, `TauCeti.NumberField.rootDiscr_le_of_extension`, `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr` (Galois and coprime only). Mathlib: `NumberField.absNorm_differentIdeal`, `conductor_mul_differentIdeal`, `conductor_eq_top_of_adjoin_eq_top`, `differentIdeal_eq_differentIdeal_mul_differentIdeal`, `Subgroup.relIndex_mul_index` (`H.relIndex K * K.index = H.index`), `Lagrange.interpolate`, `Polynomial.sub_dvd_eval_sub`, `NumberField.discr_ne_zero`, `NumberField.rootDiscr` (`|discr K| ^ (finrank ℚ K)⁻¹`, so `R_K` is its logarithm), `PadicComplex`. All 34 exist and state what is said of them.

**The planned addition** (the one `gaps` entry of the plan, supplier RamificationOfCompleteDiscretelyValuedFields, Layer 4a). The supplier is on main; the layer exists and has the section's setting; the statement is in the supplier's generality (any complete discretely valued base with perfect residue field, relative extensions inside a separable closure) and not this roadmap's case, which the introducing paragraph alone names; the id 4a.4 is free; the README lists the section under its supplier as one this roadmap adds, and nowhere says the supplier states it today. No roadmap, Mathlib or Tau Ceti states the subadditivity of (iv), clause (v), or (vi) for two nested subgroups: I searched the pinned libraries for a general bound on the root discriminant of a compositum (only the coprime Galois equality exists) and the roadmaps on main and open for the local different at a pad and the inertia orbit (no match). The filed text attaches the addition to §3a.1; the design places it at the end of Layer 4a, whose standing hypothesis it needs, and the first round accepted that placement, which I checked again against the layer's opening paragraph. C01 and C02 concern its notation and one clause.

**Adversarial table** (values in units of `log 2` unless said; `ζ = ζ_8`, `σ_a(ζ) = ζ^a`, `v` the valuation of `ℚ_2(ζ)` with `v(ζ − 1) = 1`).

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Radius witness (repaired) | `ℚ(i)`, p = 2 | `(1+i)⁴ = −4`, `abs e(4) = 1/4`; `abs e(1+i) = 2^(−1/2)`; value group `2^((1/2)ℤ)` | repaired sentence true | none |
| `R_K ≥ 0` (repaired) | ℚ; `ℚ(i)`; cubic of disc −23 | 0; (log 4)/2 ≈ 0.6931 nat; (log 23)/3 ≈ 1.0452 nat | holds, equality at ℚ | none |
| (A2)(iv), new comparison sentence | `ℚ(ζ)`, U = {1,7}, {1,5}, 1 | `2·3 = 6 = 2+2+1+1`; `2·2 = 4 = 2+2+0+0`; `1·8 = 3+3+1+1` | holds | none |
| Law 1 | `ℚ(i)` at 2 and at 5 | x = 1+i: `2^(−1/2)`, maximal below 1; x = 5: 1/5, values in `5^ℤ` | holds | none |
| Law 4, no inclusion | K = `ℚ(i)`, L = `ℚ(√−5)`, p = 2 | `−15 ≡ 1 mod 8`, so `√5 ∈ ℚ_2(√−3)`, unramified; `ℚ_2(√−5) = ℚ_2(√3)`, integers `ℤ_2[√3]`, δ = v(2√3) = 2, e = 2; 1 ≤ 1 | holds, equality | none |
| Law 5 | `ℚ(√−3)`, `ℚ(i)` at 2 | 0 with `√−3 = 2ζ_3 + 1`; 1 with orbit of size 2 | both directions | none |
| Laws 6, 7 | `ℚ(i)`, `ℚ(√2)` ⊆ `ℚ(ζ)` | 2 ≤ 1 + 3/2; 2 ≤ 3/2 + 1 + 1; d = 0 makes `[L:ℚ] ≤ 0` false | hold; no junk case | none |
| Law 9 | `ℚ(ζ)`; cubic at 23 | 8/4 = 2 both sides; `x³−x−1 ≡ (x−3)(x−10)² mod 23` (27−4 = 23, 989 = 23·43, 299 = 23·13); 0 and 1.5677 against 1.0452 nat | holds; Galois needed | none |
| Laws 10, 13 | cubic at 23; `ℚ(i)` at 5 | 23 divides −23, one value nonzero; 5 ∤ −4, value 0 | hold | none |
| Law 11 | `ℚ(i)`,`ℚ(√2)`; `ℚ(i)`,`ℚ(√5)` | disc `2⁸`: 2 < 5/2; disc 400: (log 400)/4 = (log 4)/2 + (log 5)/2 | holds; equality when coprime | none |
| Law 12 | K = ℚ, L = `ℚ(i)`, S = {2}, c = log 2; S = ∅ | (log 4)/2 = 0 + log 2; gives the monotonicity of 1.1(c) | holds | none |
| 1.1(c) bound | `ℚ(ζ)` | 2 ≤ 1 + 2; variant `≤ log p`: 2 ≤ 1 false | holds | none |
| 1.2 notation, emb | `g′ = gs`, s fixing K | `e∘g∘s` and `e∘g` agree on K; equal restrictions give `g⁻¹g′ ∈ stab` | well defined, injective | none |
| 1.2(a) | `ℚ(i)` at 2, at 5; inert quadratic | cluster of size 2 = idx (`abs(2bi) ≤ 1/2`); size 1; the conjugate embedding differs by a unit at a residue generator, size 1 | holds | none |
| 1.2(b) | `ℚ(√3)` at 3; `ℚ(ζ)` | `−log abs(2√3)_3 = (log 3)/2 = (log 3)/idx`; costs from `abs(i−1)`, `abs(2)`, `abs(−i−1)`: 1/2, 1, 1/2, sum 2 = 8/4 | holds; bounds attained | none |
| 1.2(b′)(ii) | `ℚ(√2)`; cubic at 23 | (2/2)(3/2) = 3/2 = v_2(8)/2; (1/3)·0 + (2/3)(1/2) = 1/3 = v_23(23)/3 | holds | none |
| 1.2(c) | `ℚ(√2) ⊆ ℚ(ζ)`; `ℚ(i)`, `ℚ(√−5)` | r = 2, 2·2 = 4, `(2^(−1/4))² = 2^(−1/2)`; r = 1 with `U = ℚ_2(ζ_3)` | holds | none |
| 1.2(d) | `ℚ(√2) ⊆ ℚ(ζ)` | over a: σ_3, σ_5, 1/2 + 1 = 3/2 = `−log abs(2√2)`; over 1: σ_7, 1/2; 2 = 3/2 + 1/2 | holds | none |
| 1.2(e) | `ℚ ⊆ ℚ(i)`; `ℚ(√2) ⊆ ℚ(ζ)`; r = 1 | 1 ≤ 2, `abs F′ = 1/2 ≥ 1/4`; 2 ≤ 7/2, `abs(ζ−ζ⁷) = 2^(−1/2) ≥ 1/4`; `F = X − e(x)`, 1 ≥ 1/p | holds | none |
| 1.2(e), roots of F | N/U not totally ramified | cosets of `G_0∩H_L` in `G_0∩H_K` inject into `H_K/H_L`; both have r elements | bijection | none |
| 1.2(e′) | `ℚ(ζ)` | idx = 4 divides 4; 2 ≤ 1 + v_2(4) = 3 | holds | none |
| 1.2(g) | `ℚ(ζ)`; cubic at 23; `ℚ(i)` at 5 | 8 = 4·2; log 23 = 0 + 2·(log 23)/2; 0 = 0 | holds off the Galois case | none |
| 1.2(h) | `ℚ(ζ)` | g = σ_5 fixes i, moves ±√2 and √−2, each of value 3/2: 2 ≤ 3 | holds | none |
| 1.2(j), (k) | x = 2 in `ℚ(i)`; route of (k) | conjugates of 2 coincide, 1/2 < `2^(−1/2)`; `p·rad^(idx−1) = p^(1/idx) > 1` | hypothesis needed; route sound | none |
| (A2)(i) | `ℚ_2 ⊆ ℚ_2(√2) ⊆ ℚ_2(ζ)` | δ: 8 = 2 + 2·3; normalised: 2 = 1/2 + 3/2 | holds | C01 |
| (A2)(ii) | `ℚ_2(i)`, E = `ℚ_2(ζ_3)` | e = 2 and d = 1 before and after | holds; e not in the statement | C02 |
| (A2)(iii) | r = 2, `e_F′ = 4`; valuations of the terms of f′(π) | 1/4 ≤ 1/2 ≤ 5/4; `i·a_i·π^(i−1)` has valuation ≡ i − 1 mod r, `r·π^(r−1)` ≡ r − 1: distinct | holds | none |
| (A2)(iv) | U = {1,7}, {1,5}; lower indices | `v(ζ³−ζ) = 2`, `v(ζ⁵−ζ) = 4`, `v(ζ⁷−ζ) = 2`: `#G_0 = #G_1 = 4`, `#G_2 = #G_3 = 2`; 6/4 = 3/2; 4/4 = 1; 2 ≤ 5/2 | holds | none |
| (A2)(v) | `ℚ_2(ζ)`; `ℚ_2(i, ζ_3)` with a Frobenius lift | j = 3, g = σ_5, 2 ≤ 3; outside `G_0`: `ℚ_2(ζ_3)` has value 0, 1 ≤ 0 false | holds; `g ∈ G_0` needed | none |
| (A2)(vi) | U = 1 ≤ U′ = {1,7}, σ = σ_5 | `v(−2√2) = 6 = v(−2ζ) + v(ζ(i−1)) = 4 + 2`; cosets {5}, {3} of σU′ | holds, left cosets | none |
| Plan | 19 targets | no cycle, no dangling `target:`; one `gaps` entry, named by 8 targets | sound | none |

Context: no Lean file at this stage. Each clause of 1.2 carries its hypothesis (the inclusion of stabilisers for (c)–(e), the radius for (j)–(l), any subfield in (i) but for its last assertion), and the Conventions fix `|p| = 1/p` and `log 0 = 0`.

**Headline theorems** (Summary): the contact formula (1.2(b) with (b′)(i)); the sharp extension bound (1.2(e)); the sum formula (1.2(g)); the class holds (1.3). Each is a target with hypotheses and a locator, and each statement of the Summary is one the layer makes with the same hypotheses.

Downstream use: the class of laws holds (1.3; the filed headline and what every consumer cites), 9 clauses: number fields in ℂ → LocalDifferentsThroughEmbeddings §1.2; automorphisms and fixing → its §1.1; pads, padAlg → its §2.3; localDiff, ur, inertia → its §2.4; Unram, diffLog → PressureLawsAndTaggedPacketsPartIII, Conventions; R_K → PressureLawsAndTaggedPackets, Conventions; the thirteen fields → 1.1(a); their proof → 1.2 and the planned §4a.4; the unconditional consequences → 1.1(c) with 1.3.

Downstream use: the sharp extension bound (1.2(e); filed headline), 5 clauses: stab, rel → 1.2 Notation; the inclusion of stabilisers → hypothesis of 1.2(c); `‖r‖_p` → Conventions; uniformiser of L at e → 1.2(a); the bound on the relative different → planned §4a.4(iii).

Downstream use: the sum formula (1.2(g); filed headline), 4 clauses: disc K → Mathlib `NumberField.discr`; ring maps K → ℂ_p and localDiffAt → LocalDifferentsThroughEmbeddings §2.4(a); the count above a prime → its §3.6; the local value → 1.2(b′)(i).

The clauses provided by the base rest on a roadmap with no README yet (Not verifiable).

**Duplication.** Nothing the roadmap owns is stated in Mathlib, Tau Ceti, a roadmap on main or an open roadmap. Law 13 and the last consequence of 1.1(c) exist in Tau Ceti in standard form; the Scope says so and keeps them as a field and a consequence of the filed class.

Overlap check: read PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartIV, RamificationOfCompleteDiscretelyValuedFields, PadicExtensionFamilies and the completed LocalFieldsRamification (it owns unit filtrations, lower breaks and Herbrand formulas over local fields, and states no normalised different and no local different at an embedding); Unram, diffLog and the uniformiser above p: PressureLawsAndTaggedPacketsPartIII, cited; lower groups, Hilbert's formula and the planned §4a.4: RamificationOfCompleteDiscretelyValuedFields; the factorisation `R_K = Σ diffLog(K, p)` is stated by RestrictionSpacesOfStationsPartIII §0.14(b) and by the base's §3.8(c), which this roadmap cites and does not own; nothing this roadmap owns is shared.

Source independence: 20 passages compared with 2 sources (six of OAI26TSF: Definitions 2.3 and 2.7 and four stretches of the paragraph after it, against "Relation to the manuscript", 1.2(b′)(ii) and the routes of (A2)(iii)–(v); fourteen declarations of OAI26lib against 1.1(a), 1.1(c), 1.2(a)–(l), the Remark and 1.3), none shared beyond a formula or an argument the mathematics forces; largest share OAI26lib, 17 of 28 locators; contents compared with OAI26lib by its files: three sections against sixteen files, with the clauses of 1.2 in the filed order (representatives last, averages before the sum formula) and not in the files' order: independent. Serre1979 was not read (uncertified, cited by locator).

Research link: The laws are the ramification input of the proof of finiteness of Tate–Shafarevich groups in the OpenAI Math Release preprint (2026, unrefereed; README Summary and OAI26TSF §2.2); their classical content is Hilbert's different formula and the different bounds of Serre, *Local Fields* (1979), Ch. III–IV, as the README's routes cite them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the class, its closed term, the extension bound and the sum formula are declarations of openai/math, which I opened; this meets the tests of published and personal mathematics and of fit. Field: algebraic number theory. No cited author matches the pull request's author. The lowest rung cites pinned Tau Ceti differents.

Filed text: 20 sections compared (the scope and status paragraphs, the conventions, §1(a)–(c) with its route, needs, source, check and status, §2 opening and (a)–(l) with its route, remark, needs, source, check and status, §3, the end goal); departures: none. The thirteen laws, the six consequences and the clauses (a)–(l) are as filed, with the filed statuses (the class proved by a closed term, nothing conditional; (a)–(l) proved in the collection's development). §1(b) is 1.3; the filed classical comparisons of §2(b), (c) and the consequence of §2(e) are (b′), the second paragraph of (c) and (e′). The addition (A2) is carried clause by clause at the end of Layer 4a where the filed text says §3a.1. The filed surjection of `inertia e` onto the inertia group of `ℚ_p`, argued in the filed route of laws 4 and 5, is cited from the base's §2.4(b), which states it. The source lines cite declarations by name where the filed text gives lines of files.

## Not verifiable

- The seven sections of LocalDifferentsThroughEmbeddings as a roadmap text: it has no README anywhere. I resolved the citations against the text of board issue 42586 as it stands and the ids of the base's triage (above). The copy of that filed text kept beside the base's triage on the board is older than the issue: it defines `localDiffAt` as the sum of contacts and has neither `e(ur e) = ℚ_p^ur` nor the surjection onto the inertia group of `ℚ_p`. The issue has both, and `localDiffAt(v) = d(K_v)·log p`. By 1.2(b′)(i) the statements of 1.1–1.3 hold under either definition; the citations of §2.4(a) and §2.4(b) hold only for the issue as it stands.
- Serre1979: recorded as uncertified, not read. Its four locators agree with those of the supplier's README (I §6, Proposition 18, in §4a.3) and of the pinned Tau Ceti docstrings.
- Elaboration: not available; this lane does not elaborate, and the design has no Lean file.
- Automatic checks set aside as false positives: a lead that RamificationOfCompleteDiscretelyValuedFields has no "Layer 4" (the needs line of 1.2 says Layer 4a, which exists on main as `## Layer 4a`); a lead that it has no §4a.4 (the planned section).

## Source issues

- none

## For the human reviewers

- Order: LocalDifferentsThroughEmbeddings, the base, has a triage and no design, and is not in the merge order; this design can be placed only after it, and its sixteen citations of the base stay unresolved until then (section check, above).
- Base specification: the board's copy of the base's filed text predates the edit of board issue 42586 of 26 December 2026; this design matches the issue. The base's design should be made from the issue as it stands (its §4(a)–(b)).
- Sources: both sources carrying the headline targets (OAI26TSF, OAI26lib) are machine-written and unrefereed, in the publisher's repository under Apache-2.0; scope rests on the maintainers' decision 1.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1a529cc4142ab2c5d6274ce992cec1e3cd42b633", "job": "REV-DESIGN-LocalDifferentsThroughEmbeddingsPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x74"} -->
