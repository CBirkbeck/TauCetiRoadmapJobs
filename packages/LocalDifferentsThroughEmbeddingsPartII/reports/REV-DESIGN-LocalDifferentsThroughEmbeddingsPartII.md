<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47474#issuecomment-8111333291 -->
Review (claude) of 48046b7

Verdict: needs_changes

**Source independence:** 11 passages compared with 2 sources (three definitions and paragraphs of OAI26TSF, eight declarations of OAI26lib), none shared beyond a formula; largest share OAI26lib, about 17 of 26 locators; contents compared with OAI26lib by the files the README names: three sections against fifteen files, clause order that of the filed text and not of the files: independent. Serre1979 was not read (paywalled, cited by locator).

**Research link:** The laws are the ramification input of the proof of finiteness of Tate–Shafarevich groups in the OpenAI Math Release preprint (2026, unrefereed; README Summary and OAI26TSF §2.2); their classical content is Hilbert's different formula and the different bounds of Serre, *Local Fields* (1979), Ch. III–IV, as the README's routes cite them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the class, its closed term, the extension bound and the sum formula are declarations of openai/math, which I opened; this meets the tests of published and personal mathematics and of fit. Field: algebraic number theory. No cited author matches the pull request's author. The lowest rung cites pinned Tau Ceti differents.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The needs lines cite the base roadmap without the section sign, so the tools record no dependency of this roadmap on LocalDifferentsThroughEmbeddings

   Whoever schedules this roadmap from its needs lines will place it without regard to its base. The needs lines of 1.1, 1.2 and 1.3 (lines 98, 177 and 213) and the Dependencies paragraph (line 227) write `LocalDifferentsThroughEmbeddings 1.1`, `LocalDifferentsThroughEmbeddings 2.4` and so on, and the Conventions (line 40) announce this as the form chosen for those lines. The house style asks for the roadmap's full name and a sign there, and the reason it gives applies in full: an id with no sign of its own is read as possibly this roadmap's, and this roadmap has sections 1.1 and 1.2, the very ids cited most.

   How I know. The dependency check, run on the design as it stands, places the roadmap after PressureLawsAndTaggedPacketsPartIII and names no edge to LocalDifferentsThroughEmbeddings (output under Verified sound). I then put the sign on the three needs lines in a scratch copy and changed nothing else: the section check reads sixteen citations of the base (four on line 98, seven on line 177, five on line 213) and resolves none of them, because no roadmap of that name has a README yet. In the unsigned form it reports nothing. So the unsigned form is what keeps the sixteen citations out of the tools' sight.

   The smallest change: write the citations with the sign, as lists, `LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3 and 2.4` on line 98, `LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4, 3.6, 3.8 and 3.9` on line 177, `LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4 and 3.8` on line 213, the same in the Dependencies paragraph, and delete from line 40 the sentence that announces the unsigned form. Tested on the scratch copy: the tools then see all sixteen. They stay unresolved until LocalDifferentsThroughEmbeddings has a README; that is the true state of the supply, and it is not the author's to repair (see the note to the human reviewers). I do not raise the missing base itself as a finding: the filed text prescribes these citations, and the base is a package of the board at the triage stage.

2. **F02** (P2) The witness for the radius says that `1/4` is not a value of `|e(·)|` on `ℚ(i)`, and it is

   A reader checking the convention against the example finds it refuted by one line of arithmetic, and cannot tell what the wrong variant actually gets wrong. In the Conventions, under "Conventions with witnesses", the bullet on the radius (line 51) says that the variant `p^(−idx)` would give `1/4`, "a value |e(·)| does not take on ℚ(i)". But `|e(4)| = 1/4` at `p = 2`, and `4 = −(1 + i)^4` lies in `ℚ(i)`; the value group of `ℚ(i)` at 2 is `2^((1/2)ℤ)`, which contains `1/4`.

   What the wrong variant fails is being the largest value below 1: `1/4 < |e(1 + i)| = 2^(−1/2) < 1`. The smallest change is to say that: "the variant `p^(−idx)` would give `1/4`, which is not the largest value of `|e(·)|` below 1 on `ℚ(i)`, since `|e(1 + i)| = 2^(−1/2)` lies strictly between." The companion Check of 1.2 (line 189), that `5^(−1/2)` is not attained on `ℚ(i)` at the split prime 5, is correct as written: there the value group is `5^ℤ`.

**Summary.** The mathematics of the design is sound: I recomputed every law, every clause of 1.2 and every clause of the planned section on normalised differents on explicit fields and found no false statement among the targets. Two findings block. The citations of the base roadmap on the three needs lines are written in a form the tools do not read, so no dependency on LocalDifferentsThroughEmbeddings is recorded; and one witness in the Conventions asserts something false about the values of `|e(·)|` on `ℚ(i)`. There are two small corrections and one format note, none blocking.

## C01 — In the plan, the targets for 1.2(b′) and 1.2(g) each list the other as a prerequisite

A scheduler that orders the plan's targets cannot start either one. In `design/plan.json` the target `1.2.b_prime` has `target:1.2.g` among its prerequisites and `1.2.g` has `target:1.2.b_prime`. The mathematics is not circular: the route of 1.2 proves (b′)(i), then (g) from it and the count of embeddings above a prime, then (b′)(ii) by dividing (g) by the degree. Only (b′)(ii) uses (g).

Either remove `target:1.2.g` from `1.2.b_prime` and carry (b′)(ii) in the statement of `1.2.g` as its place-sum form, or split the plan's target into (b′)(i) and (b′)(ii), the second needing `1.2.g`. In the README's Dependencies paragraph (line 227), "(g) uses (b′)" would then read "(g) uses (b′)(i); (b′)(ii) uses (g)". No other pair of targets is cyclic; I checked all nineteen.

## C02 — The planned section on normalised differents does not say that the library already has its subgroup formula at a prime of a number field

A reader of clause (iv) of the planned §4a.4 would take the formula `d(F) = (1/#G_0)·Σ(#G_i − #(G_i ∩ U))` to be new to the library in every setting. The pinned Tau Ceti has it for a Galois extension of number fields at a prime, `IsDedekindDomain.HeightOneSpectrum.ramificationIdx_mul_multiplicity_differentIdeal_fixedField` in `TauCeti/NumberTheory/NumberField/LocalGlobal/Different/Permutation.lean`, which I opened, and PadicExtensionFamilies §2.3 uses the local form inside a proof. The filed text (board issue 42587, §1, the paragraph "Already in the library and the tree") names both; the README names neither, although it does name the library's counterparts of (i), (ii), (iii) and (vi).

The planned statement stays: over a complete base with an arbitrary perfect residue field it is more general, and the subadditivity and clause (v) are new. One sentence in the route of (iv), in the manner of the last sentence of the route of (iii), would restore the comparison, and the bullet "Already in the libraries" of Scope and ownership would name the declaration.

## N01 — The text of the planned section carries a sentence about its consumer

The paragraph after clause (vi) says which cases LocalDifferentsThroughEmbeddingsPartII uses. When the section is written into RamificationOfCompleteDiscretelyValuedFields, that sentence belongs in that roadmap's list of downstream consumers, and the section itself takes a needs line.

## Questions for the author

- The copy of the base's filed text kept in the board checkout defines `localDiffAt` as the sum of contacts and does not state that `inertia e` maps onto the inertia group of `ℚ_p`. The text of board issue 42586 as it stands defines `localDiffAt(v) = d(K_v)·log p` and states the surjection, and it is the one this design follows. Is the design of the base to be made from the issue as it stands? If it were made from the older copy, the citations of §2.4(a) and §2.4(b) in 1.2 and 1.3 would not state what is used.
- The Conventions attribute `R_K ≥ 0` to the Conventions of PressureLawsAndTaggedPackets. At the head I read, that paragraph defines `R_K` and does not state the inequality. It is true (the discriminant is a nonzero integer); is the attribution meant?

## Verified sound

**Principles.** No route-specific shortcut, no re-planned roadmap, no algorithm, no Lean file at this stage. The organisation is three sections worked back from the theorem that the class holds; it is the filed text's and follows no source's contents.

**Dependency check** (the design as it stands):

```
candidate: LocalDifferentsThroughEmbeddingsPartII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 954 edges, 0 problem(s)
```

No UPWARD or CYCLE line. R01 says what this output does not see.

**Section check** (the design as it stands):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 5b3fffb4989a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Sources, the seeded sample (1.1, 1.2, 1.3) and the manuscript.**

- 1.1: the class in `SF/Pad/API.lean` has exactly the thirteen fields named in the README's locator, in that order, with the hypotheses of laws 1–13 as stated (law 4 with no inclusion; law 7 with `K ≤ L`, `d : ℕ` and `finrank ℚ L ≤ d * finrank ℚ K`; law 12 with a finite set and a real function on primes). The eleven consequences of its namespace are those of 1.1(c), under the class as an instance.
- 1.3: `SF/Pad/Global.lean`, `theorem pads`, is a closed term with the thirteen fields in the order the locator gives (OAI26lib lines 126–142). The lemmas of 1.2(f) are in the same file (lines 73–95), and laws 11 and 12 (lines 98–120).
- 1.2: I opened `Discr.lean` (`discr_sum`, the statement of (g)), `Join.lean` (`last_break`, the statement of (h) word for word in content), `Extension.lean` (`relative_log`, `derivative_le`, `extension_rel`, the three assertions of (e)). The other files of the locator (`Orbit`, `Radius`, `North`, `Expansion`, `Contact`, `Fiber`, `Relative`, `Columns`, `Det`, `Defs`, `Wild`) I did not open; see Not verifiable.
- OAI26TSF: Definition 2.3 is on printed p. 18 (line 853), Definition 2.7 on p. 20 (line 971), and the paragraph after it runs over pp. 20–21 (lines 981–1014; the running head of p. 21 is at line 1004). The two differences listed in "Relation to the manuscript" are as the manuscript has them: the bound `1 + v_q(e)` (line 987) and the factor two for the different and the last upper break (lines 1007–1013).

**Library declarations opened at the pins.** Mathlib: `NumberField.absNorm_differentIdeal` (`NumberTheory/NumberField/Discriminant/Different.lean`), `conductor_mul_differentIdeal`, `conductor_eq_top_of_adjoin_eq_top`, `differentIdeal_eq_differentIdeal_mul_differentIdeal`, `Subgroup.relIndex_mul_index`, `Lagrange.interpolate`, `Polynomial.sub_dvd_eval_sub`, `NumberField.rootDiscr`, `NumberField.discr_ne_zero`, `PadicComplex`. Tau Ceti: `TauCeti.localRootDiscrExp` with `_eq_differentExponent_div_ramificationIndex`, `_nonneg`, `_eq_zero_iff`, `_tower`, `_eq_of_tower_iff`; `TauCeti.differentExponent_tower`, `TauCeti.differentExponent_eq_zero_iff`, `TauCeti.ramificationIndex_sub_one_le_differentExponent`, `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation`, `TauCeti.differentExponent_eq_finsum_lowerRamificationGroup`; the two completion lemmas under `IsDedekindDomain.HeightOneSpectrum`; `TauCeti.maximalUnramifiedExtension_eq_adjoin`, `TauCeti.mem_maximalUnramifiedExtension_of_pow_eq_one`, `IntermediateField.le_maximalUnramifiedExtension_iff`; `TauCeti.IsLocalRing.adjoin_eq_top_of_span_eval_eq_maximalIdeal`, `TauCeti.IsLocalRing.addVal_smul_sub_eq_finsum_lowerIndex_of_adjoin_eq_top`, `TauCeti.IsDiscreteValuationRing.exists_adjoin_eq_top`; `RingEquiv.rootDiscr_eq`, `TauCeti.NumberField.rootDiscr_le_of_extension`, `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr`. All 32 exist under the names and namespaces the README writes, and each states what the README says of it. The displacement lemma is stated for a finite group `H` with invariants `C` and an arbitrary `σ`, as clause (vi) needs.

**Cross-roadmap citations resolved.** RamificationOfCompleteDiscretelyValuedFields on main: §3a.1 states the lower groups of a subgroup, monogenicity, the lower index at a generator, the unramified criterion `G_0 ≤ H` and Hilbert's formula; §4a.3 states that the completed unramified base change keeps `e` and the different, and its proof has the uniformiser generating the integer ring of a totally ramified extension; Layer 4a exists with sections 4a.1–4a.3, and no heading or sentence of that README uses the id 4a.4. PadicPeriodRings on main: §0.5 (inertia as the residue-trivial automorphisms, the inertia group for an algebraic closure) and §1.1 (isometric extension of the Galois action to the completion). PressureLawsAndTaggedPacketsPartIII at its open head: Conventions (`Unram`, `diffLog`), §3.6(c) and §3.6(d′). PressureLawsAndTaggedPackets at its open head: Conventions (`n_K`, `R_K`). SmallRamificationAndAbelianVarietyBaseCases §1.1 and PadicExtensionFamilies §2.3 exist on main. The seven sections of LocalDifferentsThroughEmbeddings: see Not verifiable.

**The planned addition** (normalised differents, RamificationOfCompleteDiscretelyValuedFields Layer 4a). The supplier is on main under `TauCetiRoadmap/`. Its Conventions reserve the maximal unramified extension and the perfect residue field to Layer 4a, and §4a.3 already speaks of normalised differents of finite separable extensions, so the layer is the right one; the filed text attaches the addition to §3a.1, and the design's move to the end of Layer 4a follows the supplier's own division. The statement is general (any complete discretely valued base with perfect residue field, relative extensions). No roadmap, Mathlib or Tau Ceti states clauses (iv) subadditivity, (v) or (vi) for nested subgroups; C02 records what the library has of (iv). The README lists the section under its supplier as one this roadmap adds, with the expected id.

**Adversarial table.** Values in units of `log 2` unless said otherwise; `ζ = ζ_8`, `σ_a(ζ) = ζ^a`.

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Law 1 | `ℚ(i)`, p = 2; `ℚ(i)`, p = 5 | x = 1 + i: 2^(−1/2), values in 2^((1/2)ℤ); x = 5: 1/5, values in 5^ℤ | holds | none |
| Law 4, no inclusion | K = `ℚ(i)`, L = `ℚ(√−5)`, p = 2 | −15 ≡ 1 mod 8, so `ℚ_2(√5) = ℚ_2(√−3)` unramified and `ℚ_2(√−5) = ℚ_2(√3)`; X² + 2X − 2 Eisenstein, δ = v(2√3) = 2, d = 1; both sides 1 | holds with equality | none |
| Law 5 | `ℚ(√−3)`, p = 2; `ℚ(i)`, p = 2 | 0 with √−3 = 2ζ_3 + 1 in the unramified field; 1 with orbit of size 2 | holds both ways | none |
| Law 6 | `ℚ(i)`, `ℚ(√2)` | 2 ≤ 1 + 3/2 | holds | none |
| Law 7 | `ℚ(√2) ⊆ ℚ(ζ)`, d = 2; d = 0 | 2 ≤ 3/2 + 1 + 1; d = 0 makes the hypothesis `[L:ℚ] ≤ 0` false | holds; no junk case | none |
| Law 9 | `ℚ(ζ)`; cubic of discriminant −23 at 23 | 8/4 = 2 on both sides; 0 and (log 23)/2 ≈ 1.5677 against (log 23)/3 ≈ 1.0452 | holds; Galois hypothesis needed | none |
| Law 10 | cubic at 23; `ℚ(i)` at 5 | 23 divides −23 and one value is nonzero; 5 ∤ −4 and the value is 0 | holds | none |
| Law 11 | `ℚ(i)`, `ℚ(√2)`; `ℚ(i)`, `ℚ(√5)` | disc `ℚ(ζ)` = 2⁸: 2 < 1 + 3/2; disc = (−4)·5·(−20) = 400: (log 400)/4 = (log 4)/2 + (log 5)/2 | holds, equality in the coprime case | none |
| Law 12 | K = ℚ, L = `ℚ(i)`, S = {2}, c = log 2 | (log 4)/2 = 0 + log 2 | holds with equality | none |
| 1.1(c), bound | `ℚ(ζ)` | 2 ≤ 1 + 2; the variant `≤ log p` gives 2 ≤ 1, false | holds | none |
| Radius witness (Conventions) | `ℚ(i)`, p = 2 | `|e(4)| = 1/4`, 4 = −(1 + i)⁴ | the sentence is false | R02 |
| 1.2(a) | `ℚ(i)`, p = 2 and 5 | both maps agree to within `|2i| = 1/2` on `ℤ[i]`: class of size 2 = idx; at 5 the two maps differ by a unit at i: class of size 1 | holds | none |
| 1.2(b) | `ℚ(√3)`, p = 3; `ℚ(ζ)` | −log`|2√3|` = (log 3)/2 = (log 3)/idx; costs 1/2, 1, 1/2 from `|ζ²−1|`, `|2|`, `|ζ⁶−1|`, sum 2 = 8/4 | holds; lower bounds attained in the tame case | none |
| 1.2(b′)(ii) | `ℚ(√2)`, p = 2; cubic at 23 | (2·1/2)·(3/2) = 3/2 = v_2(8)/2; (1/3)·0 + (2/3)·(1/2) = 1/3 = v_23(23)/3 | holds | none |
| 1.2(c) | `ℚ(√2) ⊆ ℚ(ζ)`; `ℚ(i)`, `ℚ(√−5)` | r = 2, 2·2 = 4, (2^(−1/4))² = 2^(−1/2); equal stabilisers, r = 1 = [L_eU : K_eU] with U = `ℚ_2(ζ_3)` | holds | none |
| 1.2(d) | `ℚ(√2) ⊆ ℚ(ζ)` | over a: σ_3, σ_5, 1/2 + 1 = 3/2 = −log`|2√2|`; over 1: σ_7, 1/2; 2 = 3/2 + 1/2 | holds | none |
| 1.2(e) | `ℚ ⊆ ℚ(i)`; `ℚ(√2) ⊆ ℚ(ζ)`; r = 1 | 1 ≤ 0 + 1 + 1, `|F′| = |2i| = 1/2 ≥ 1/4`; 2 ≤ 3/2 + 2, `|ζ − ζ⁷| = 2^(−1/2) ≥ 1/4`; F = X − e(x), 1 ≥ 1/p | holds | none |
| 1.2(e′) | `ℚ(ζ)` | idx = 4 divides 4; 2 ≤ 1 + v_2(4) = 3 | holds | none |
| 1.2(g) | `ℚ(ζ)`; cubic at 23; `ℚ(i)` at 5 | 8 = 4·2; log 23 = 0 + 2·(log 23)/2; 0 = 0 | holds off the Galois case | none |
| 1.2(h) | `ℚ(ζ)` | g = σ_5 fixes i, moves √2 and √−2, each of value 3/2: 2 ≤ 3 | holds | none |
| 1.2(j), (k) | x = 2 in `ℚ(i)`; K = ℚ, x = p | conjugates of 2 coincide, 1/2 < 2^(−1/2); P constant, coefficient of size ≤ 1 | hypothesis needed; holds | none |
| Addition (i) | `ℚ_2 ⊆ ℚ_2(√2) ⊆ ℚ_2(ζ)` | δ: 8 = 2 + 2·3; d: 2 = 1/2 + 3/2 | holds | none |
| Addition (iii) | same step, r = 2, e = 4; route | 1/4 ≤ 1/2 ≤ 1/4 + 1; terms of f′(π) have valuations ≡ i − 1 mod r, distinct | holds | none |
| Addition (iv) | U = {1, 7}, {1, 5} in (ℤ/8)^× | lower indices 2, 4, 2 for σ_3, σ_5, σ_7, so #G_0 = #G_1 = 4, #G_2 = #G_3 = 2; (2+2+1+1)/4 = 3/2; (2+2+0+0)/4 = 1; 2 ≤ 3/2 + 1 | holds | C02 |
| Addition (v) | `ℚ_2(ζ)`; `ℚ_2(i, ζ_3)` with a Frobenius lift | j = 3, g = σ_5, 2 ≤ 2·(3/2); for g outside G_0, F′ = `ℚ_2(ζ_3)` has d = 0 and 1 ≤ 0 fails | holds; `g ∈ G_0` is needed | none |
| Addition (vi) | U = 1 ≤ U′ = {1, 7}, σ = σ_5 | v(−2√2) = 6 = v(ζ⁵ − ζ) + v(ζ³ − ζ) = 4 + 2 | holds; left cosets | none |
| Plan, prerequisites | all 19 targets | `1.2.b_prime → 1.2.g → 1.2.b_prime` | one cycle | C01 |
| Needs lines | signed scratch copy | 4 + 7 + 5 = 16 citations of the base seen, none resolved; 0 seen unsigned | edge hidden | R01 |

Context: the design has no Lean file. Every clause of 1.2 states its own hypothesis (the inclusion of stabilisers for (c)–(e), the radius for (j)–(l), any subfield for (i) except its last assertion), and the Conventions fix `|p| = 1/p` and `log 0 = 0`, the junk value the identity coset relies on.

**Headline theorems** (from the Summary): the contact formula 1.2(b) with (b′)(i); the sharp extension bound 1.2(e); the sum formula 1.2(g); the class holds, 1.3. Each is a target with its hypotheses and a locator.

Downstream use: the class of laws holds (1.3; the filed headline, and what every consumer of the plan cites), 9 clauses: number fields in ℂ → LocalDifferentsThroughEmbeddings §1.2; automorphisms and fixing → its §1.1; pads, padAlg → its §2.3; localDiff, inertia → its §2.4; Unram, diffLog → PressureLawsAndTaggedPacketsPartIII, Conventions; R_K → PressureLawsAndTaggedPackets, Conventions; the thirteen fields → 1.1(a); their proof → 1.2 and the planned §4a.4; the unconditional consequences → 1.1(c) with 1.3.

Downstream use: the sharp extension bound (1.2(e); filed headline), 5 clauses: stab, rel → 1.2 Notation; the inclusion of stabilisers → hypothesis of 1.2(c); `‖r‖_p` → Conventions; uniformiser of L at e → 1.2(a); the bound on the relative different → planned §4a.4(iii).

Downstream use: the sum formula (1.2(g); filed headline), 4 clauses: disc K → Mathlib `NumberField.discr`; ring maps K → ℂ_p and localDiffAt → LocalDifferentsThroughEmbeddings §2.4(a); the count above a prime → its §3.6; the local value → 1.2(b′)(i).

In each line the clauses provided by LocalDifferentsThroughEmbeddings rest on a roadmap with no README yet (Not verifiable).

**Duplication.** No roadmap on main or open owns the class, the inertia orbit of an embedding of a number field, the sum formula over embeddings or the subadditivity of log root discriminants; Tau Ceti has only the coprime Galois case of the last, which the README cites. Law 13 and the last consequence of 1.1(c) are in Tau Ceti in standard form; the README says so in Scope and keeps them as fields and consequences of the filed class.

Overlap check: read PressureLawsAndTaggedPacketsPartIII, RamificationOfCompleteDiscretelyValuedFields, PadicExtensionFamilies (and the scope of LocalFieldsRamification through the former); Unram, diffLog and the uniformiser above p are owned by PressureLawsAndTaggedPacketsPartIII and cited; lower groups, Hilbert's formula and the planned §4a.4 are owned by RamificationOfCompleteDiscretelyValuedFields; nothing has two owners.

Source independence: 11 passages compared with 2 sources (three definitions and paragraphs of OAI26TSF, eight declarations of OAI26lib), none shared beyond a formula; largest share OAI26lib, about 17 of 26 locators; contents compared with OAI26lib by the files the README names: three sections against fifteen files, clause order that of the filed text and not of the files: independent. Serre1979 was not read (paywalled, cited by locator).

Research link: The laws are the ramification input of the proof of finiteness of Tate–Shafarevich groups in the OpenAI Math Release preprint (2026, unrefereed; README Summary and OAI26TSF §2.2); their classical content is Hilbert's different formula and the different bounds of Serre, *Local Fields* (1979), Ch. III–IV, as the README's routes cite them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the class, its closed term, the extension bound and the sum formula are declarations of openai/math, which I opened; this meets the tests of published and personal mathematics and of fit. Field: algebraic number theory. No cited author matches the pull request's author. The lowest rung cites pinned Tau Ceti differents.

Filed text: 20 sections compared (the scope and status paragraphs, the conventions, §1(a)–(c) with its route, needs, source, check and status, §2 opening and (a)–(l) with its route, remark, needs, source, check and status, §3, the end goal); departures: none. §1(b) is carried as 1.3 and §1(c) as 1.1(c) with 1.3, with the filed status (proved by a closed term, nothing conditional). The filed needs line of §2 names §1 of the same part, which with §1's need of §2 is a cycle; the design keeps every statement and takes the two uses from LocalDifferentsThroughEmbeddings §2.4(b) and from 1.2(b) and (g). The addition is carried in full at the end of Layer 4a where the filed text says §3a.1 (above). C02 concerns a filed remark on the library, not a filed definition or theorem.

## Not verifiable

- The seven sections of LocalDifferentsThroughEmbeddings that this design cites (1.1, 1.2, 2.3, 2.4, 3.6, 3.8, 3.9). That roadmap has no README on main, in an open pull request or on the board: it is a package at the triage stage. I compared each citation with its filed text instead (board issue 42586 as it stands): §1(d)–(e), §2(a)–(d), §3(a), (c), (e), §4(a)–(b) with its Remark, §6 with the count of embeddings it asks of GlobalFields §0.4, §8(b) statement 7 and (c), §9(a)–(b) state what 1.1–1.3 use, and its triage fixes the ids k.n that this design writes. Whether the base's design will state them so cannot be checked today.
- Eleven of the sixteen files of OAI26lib named in the locators of 1.2 were not opened in this review (I opened `API`, `Global`, `Discr`, `Join`, `Extension`); their declaration names are as the README gives them, unchecked by me.
- Serre1979: recorded as uncertified, not read. Its locators agree with those the pinned Tau Ceti docstrings give (Ch. III §4; Ch. III §6, Proposition 13; Ch. IV §1, Proposition 4), which I did open.
- Elaboration: not available; this lane does not elaborate, and the design has no Lean file.

## Source issues

- none

## For the human reviewers

- Order: the base LocalDifferentsThroughEmbeddings has no design and is not in the merge order; this roadmap can be placed only after it. Whether this design waits for the base's is yours to decide (R01; the author's report says the same).
- Sources: both sources that carry the headline targets (OAI26TSF, OAI26lib) are machine-written and unrefereed, in the publisher's repository under Apache-2.0; scope rests on the maintainers' decision 1.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "48046b71ec7a724561832277f4d71c01531dc688", "job": "REV-DESIGN-LocalDifferentsThroughEmbeddingsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
