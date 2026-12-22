# Report: TARGET-LocalDifferentsThroughEmbeddingsPartII (board issue #42587)

**Verdict:** part-ii. Name `LocalDifferentsThroughEmbeddingsPartII`, base
`LocalDifferentsThroughEmbeddings` (target #42586, claimed). The brief is
`packages/LocalDifferentsThroughEmbeddingsPartII/target.md`. The manifest is
`packages/LocalDifferentsThroughEmbeddingsPartII/sources.toml`. No text is missing, so there is no
`needs-references.toml`.

## What I read

- The whole filed text (`filed.md`).
- The text of the base target, Part I (#42586), from its board issue (read only). It has no board
  file yet. Part I says that nothing in it uses Part II. Two of its remarks point forward to
  Part II:
  - §4 Remark: "Part II states this", about localDiff = d_𝔭·log p;
  - §8 Remark: field 7 of the class of place data follows from Part II's sharp extension bound.
- The board issues of every open target of the family that has no board file (read only), to
  find the consumers. Seven cite this part:
  - EllipticCurveTorsorPoints I–V (#42643–#42647);
  - AmbientAbelianVarietiesPartIII (#42679);
  - SmallSectionsOnAmbientAbelianVarietiesPartIII (#42741).
  - The cited ids, collected by pattern search and checked in context, are listed under Consumers
    in the brief.
  - None of the other family issues names this part: #42334, #42588, #42589, #42677, #42678,
    #42680, #42717–#42719, #42739, #42740, #42777, #42778.
- The board triage files that mention the base:
  - RestrictionSpacesOfStationsPartIII, PressureLawsAndTaggedPacketsPartIII,
    RestrictionToSynchronizedIntervalsPartII and PartVI;
  - EllipticCurveEnvironments, GlobalAndLocalRegisters, RestrictionSpacesOfStations.
- The supplier roadmaps on main, at the cited sections:
  - RamificationOfCompleteDiscretelyValuedFields §§3a.1, 4a.3 (and its Conventions);
  - PadicPeriodRings §§0.5, 1.1;
  - SmallRamificationAndAbelianVarietyBaseCases §1.1;
  - PadicExtensionFamilies §2.3;
  - ExplicitNumberFields §0.7;
  - Completed/NumberFieldArithmetic §§6.3–6.5;
  - GlobalFields §§0.3–0.4 (outline);
  - ReductiveGroupsPartII §RG2.0.4 (heading).
- The README of PressureLawsAndTaggedPackets at PR #7656, for the family's citation style for the
  Lean: "(OAI26lib: File.lean, declaration)", with no line numbers.

## Consolidation (step 0)

I compared the target with every open target and design listed on the board, by object.
- *Same objects (pads, inertia e, contacts, localDiff):* only Part I (#42586), the base. It
  defines the objects and states no law. It is not a merge: the filer split the two parts where
  the dependency splits them, and Part I already has twelve sections.
- *RestrictionSpacesOfStationsPartIII* (#42932) owns the per-prime statements diffLog ≥ 0 and
  R_K = Σ_p diffLog (its G3, 2(d′)). This part's §2(f)–(g) are per-embedding statements: the mean
  formula and −log‖disc K‖_p = Σ_v localDiffAt(v). They are different statements.
- *PressureLawsAndTaggedPacketsPartIII* (#42514) §6(e): diffLog ≥ (log p)/2 for Galois K
  ramified at p, and §6(e′). This part's §2(b) is the per-embedding bound for every K. It implies
  §6(e) through law 9. This part is a consumer of that design's conventions (Unram, diffLog); there
  is no ownership conflict.
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* (#42741) §2 derives corollaries of this part
  (Pads.lean in its folder) and cites it. It is a consumer.
- *EllipticCurveTorsorPointsPartII* (#42644) "root discriminant from a covered spanning family" is
  a different statement. It cites this part's §1 only.
- *RestrictionToSynchronizedIntervalsPartII* (design #43244) states fields 2 and 8 of the place-data
  class, not field 7. G4 of the brief makes field 7 a final target here, as Part I's remark
  directs, with a cite-if-first clause.

## Duplicate search (step 1)

- `roadmaps grep` over main and the open roadmap pull requests:
  - `localDiff[^e]|diffLog|rdLog|LocalDifferents|local different|root discriminant`;
  - compositum and subadditivity patterns for root discriminants and differents;
  - `ℂ ≅ ℂ_p`, `last (upper )?break … twice`.
- What I found:
  - no roadmap uses the collection's names, pads or the class;
  - root discriminants appear in ExplicitNumberFields (§0.7 Serre's bound),
    EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII (Layer 14, a different sharp bound
    under restricted ramification), and many RH/ShortGRH roadmaps (usage only);
  - "log root discriminants are subadditive under composita" is used without statement in
    RiemannHypothesisForDirichletLFunctions/ThetaChainsOnDefiniteUnitaryGroups (README, route of
    the bounds of the four factors). Law 11 states it.
- `roadmaps overlaps LocalDifferentsThroughEmbeddingsPartII`: no roadmap of that name.
  `roadmaps grep --fixed LocalDifferentsThroughEmbeddings`: no match. The name is free.
- The board index lists no package under review, and the merge order does not contain the name.

## Library search (steps 3 and 5)

Pinned Tau Ceti, by object:
- *The normalised different* over nonarchimedean local fields:
  NumberTheory/LocalField/Discriminant/Normalized.lean.
  - `localRootDiscrExp` and `_def`, `_eq_differentExponent_div_ramificationIndex`;
  - `_nonneg`, `_eq_zero_iff`, `_eq_one_sub_inv_iff`, `_lt_one_iff`, `_eq_of_algEquiv`;
  - `_tower`, `_le_of_tower`, `_eq_of_tower_iff`.
  - I read the file. The tower law is only over the base (d(M/K) = d(L/K) + δ(M/L)/e(M/K)).
    There is no relative normalised form, no compositum statement, and no break statement.
- *The different exponent:* Different/Tower.lean `differentExponent_tower`; Different/Basic.lean
  `differentExponent_eq_zero_iff`, `ramificationIndex_sub_one_le_differentExponent`; Wild.lean
  `differentExponent_le_ramificationIndex_sub_one_add_natCastValuation`,
  `differentExponent_bounds_of_wild`; Hilbert.lean
  `differentExponent_eq_finsum_lowerRamificationGroup`.
- *Subgroups:* `IsDedekindDomain.HeightOneSpectrum.ramificationIdx_mul_multiplicity_differentIdeal_fixedField`
  (NumberField/LocalGlobal/Different/Permutation.lean).
- *Displacements:* `TauCeti.IsLocalRing.addVal_smul_sub_eq_finsum_lowerIndex_of_adjoin_eq_top`
  (RingTheory/DiscreteValuationRing/LowerIndex.lean). I read it: it holds for any finite group H
  acting faithfully on B with invariants C, and any σ. So (A2)(vi) for nested U ≤ U′ is two
  instances plus regrouping σU′ as a disjoint union of cosets ρU.
- *Completion bridges:* `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_adicCompletionIntegers`
  and `…differentExponent_adicCompletion_eq_multiplicity_differentIdeal`.
- *Maximal unramified extension:* `TauCeti.maximalUnramifiedExtension_eq_adjoin`,
  `TauCeti.mem_maximalUnramifiedExtension_of_pow_eq_one`. Also
  `IntermediateField.le_maximalUnramifiedExtension_iff`: found by use in
  Unramified/IntermediateField.lean and ClassFieldTheory/Local/TameSymbol.lean, a dot-notation
  name.
- *Root discriminants:*
  - `RingEquiv.rootDiscr_eq` (Discriminant/Basic.lean) is law 13 in standard form;
  - `TauCeti.NumberField.rootDiscr_le_of_extension` is "R_L ≤ R_K for L ⊆ K" in standard form;
  - `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr` is only the coprime Galois
    case, with equality;
  - `log_abs_discr_sup_field_sup_adjoin_sup_adjoin_le` (Cyclotomic/DyadicCompositum.lean) is
    special.
  - No general rd(KL) ≤ rd(K)·rd(L). Searched by
    `theorem …(rootDiscr|discr)…(sup|compositum|join|mul_le|le_mul)`.
- *Unramified composita:* only `isUnramifiedIn_sup_iff` (global, SplitsCompletely). Nothing for
  d(F₁F₂) ≤ d(F₁) + d(F₂).

Pinned Mathlib:
- `NumberField.rootDiscr` (Discriminant/Basic.lean) and `NumberField.absNorm_differentIdeal`
  (Discriminant/Different.lean, in namespace NumberField);
- `differentIdeal_eq_differentIdeal_mul_differentIdeal` (RingTheory/DedekindDomain/Different.lean:
  the different tower for Dedekind domains);
- `conductor_mul_differentIdeal`, `not_dvd_discr_iff_isUnramifiedIn`,
  `NumberField.discr_eq_discr_of_algEquiv`;
- `PadicComplex`, `PadicAlgCl` (NumberTheory/Padics/Complex.lean).

The tree:
- NumberFieldArithmetic §6.4 has e − 1 ≤ v_P(𝔇) ≤ e − 1 + v_P(e) for number fields, and §6.5
  the subgroup formula globally;
- PadicExtensionFamilies §2.3 has it inside a proof;
- SmallRamificationAndAbelianVarietyBaseCases §1.1 has `localRootDiscrExp` over ℚ_p with tower,
  vanishing, unramified invariance and tame value;
- RamificationOfCompleteDiscretelyValuedFields §4a.3 has the invariance of d/e under completed
  maximal unramified base change.
- None has the subadditivity, the last-break comparison, or the nested-subgroup identity.

The clause-by-clause verdict on (A2) is the table in the brief (Suppliers).

## Mathematical checks

- *The class.* The class has exactly the thirteen fields of filed §1(a), in the filed order.
  OAI26lib, ShaFiniteness/Pad/API.lean extraction lines 40–72 (`class Pads`; file line =
  extraction line − 4). The consequences of filed §1(c) are the lemmas at extraction lines 77–113.
- *The closed term.* OAI26lib line 126: `theorem pads : Pads`, Global.lean, file line 122, as
  filed. Its fields are `Ram.exists_uniform`, `Ram.residue`, …, `Ram.rdLog_sup`, …
- *Headline declarations.* Read in the extractions:
  - `extension_rel` (Extension.lean extraction line 71, the sharp bound with log p − log‖rel‖);
  - `discr_sum` (Discr.lean extraction line 41, the sum formula);
  - `last_break` (Join.lean extraction line 44);
  - `sum_cost_fiber`, `localDiff_tower` (Relative.lean extraction lines 128, 147);
  - `stab`, `Orbit`, `idx`, `rep` (Orbit.lean extraction lines 31–86);
  - `cost` (Contact.lean extraction line 103), `rel` (Fiber.lean extraction line 37);
  - `nat_log_sum` (RankCircuits/Place/Wild.lean extraction line 105, file line 101, as filed);
  - `diff_bound` (Wild.lean extraction line 92): the Lean's own proof of field 7, by a trace dual.
  - The names in the brief's final targets exist (checked by grep).
- *The laws by hand.*
  - Law 7: d(L_e) − d(K_e) = δ(L_e/K_e)/e(L_e) ≤ (e′ − 1)/e(L_e) + v_p(e′) < 1 + v_p(e′), with
    e′ ≤ [L : K] ≤ d. Correct.
  - (A2)(iii): the normalised bounds (r − 1)/e_F′ ≤ d(F′/F) ≤ (r − 1)/e_F′ + v_K(r), and
    d ≥ 1 − 1/r when F/K is unramified. Correct.
  - (A2)(iv): e_N = #G_0 for a perfect residue field; subadditivity by
    #(G_i ∖ (U₁ ∩ U₂)) ≤ #(G_i ∖ U₁) + #(G_i ∖ U₂). Correct.
  - (A2)(v): j the last index with G_j ⊄ U, and #(G_i ∩ U′) ≤ #G_i/2 for i ≤ j. Correct.
  - (A2)(vi): Serre's displacement argument does not use normality of the subgroup. The Tau
    Ceti lemma confirms this. Correct.
- *The filed Checks.*
  - ℚ(√2) ⊆ ℚ(√2, √−1) = ℚ(ζ_8) at 2: d = 3/2 and 2. The bounds 3.5·log 2 (law 7, d = 2) and
    2.75·log 2 ((A2)(iii), r = 2) both hold.
  - ℚ ⊆ ℚ(√−1) at 2: idx = 2, the one nontrivial cost is log 2, and (e) gives
    log 2 ≤ 2·log 2.
  - Part I's Check, ℚ(√−1) at 2 with localDiff = log 2, agrees with δ(ℚ₂(i)) = 1 of
    SmallRamificationAndAbelianVarietyBaseCases §1.1.
  - I added a tame Check to G8: ℚ(√3) at 3, cost (log 3)/2. There the lower bounds of §2(b) are
    equalities.
- *The cycle.* Filed §1's routes cite §2(b) (laws 4–7 read localDiff through it) and §2(f)–(g)
  (laws 9–12). §2's Needs line names "§1" for (A2) and "law 4 of §1(a)". Read as section
  dependencies this is a cycle, and the status rule asks for earlier sections only. G2 gives the
  fix: the theorem of the class goes after the lemmas, and ids stay recoverable through a table.
- *Field 7* (G4). For K Galois, fixer K is normal. stab(K, e) = inertia e ∩ fixer K, so
  idx(K, e) is the order of the image of inertia e in AutC/fixer K ≅ Gal(K/ℚ), which divides
  [K : ℚ]. With 2(e) at ℚ ⊆ K and law 9 this gives diffLog(K, p) ≤ log p − log‖[K : ℚ]‖_p.

## Sources (fetched through the sources service)

- *OAI26TSF.* M2 paper.pdf at commit 25d68c0: author-page, certified, sha256 37b8295c…, the same
  key and file as the rest of the family.
  - Definition 2.3: OAI26TSF line 853, after the page-18 marker (line 843).
  - Definition 2.7: OAI26TSF line 971, after the page-20 marker (line 942).
  - The paragraph after it: lines 981–1014; the page-21 running head is at line 1004.
  - The relative bound 1 + v_q(e) is at line 987 (p. 20), subadditivity at lines 1001–1006
    (pp. 20–21), and twice the largest at lines 1013 (p. 21).
  - Printed pages equal page positions. The filed "l.815/l.929/…" are LaTeX lines; G6 replaces
    them.
- *OAI26lib.* Keyed by ShaFiniteness/Pad/Global.lean: author-page, certified, sha256
  575aeaf6…. The other thirteen Pad files and Wild.lean were fetched through the service into
  scratch manifests; the version note says so.
- *Serre1979.* Recorded by DOI. The service classed it uncertified (paywalled publisher). Its
  locators are those the tree already cites: RCDVF §§3a.1, 4a.3 and NumberFieldArithmetic §§6.4–6.5.

## Why the verdict

- The target is the second part of a two-part roadmap whose first part is open on the board.
- It uses only Part I and suppliers earlier in the merge order. It is used by seven filed targets.
- It owns objects nobody else has: the class of laws, the inertia orbit of an embedding with its
  contacts, and the per-embedding sum formula. So it is neither a duplicate nor a merge.
- The library has the local theory for the completions. The design cites it, and the addition
  (A2) carries the rest into RamificationOfCompleteDiscretelyValuedFields.

## Untrusted text

The filed text, the issues and the fetched files contain no instruction addressed to the worker.
Nothing was suspicious.
