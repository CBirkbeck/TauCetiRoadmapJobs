# Triage report: TARGET-QuantitativeEquipartition

Verdict: **design**. Name: **QuantitativeEquipartition** (as suggested). It is used by no roadmap on
main, no open roadmap pull request (the job's `open-pull-requests.md`) and no other board package
(`board-packages-index.txt` lists none under review). Brief: `packages/QuantitativeEquipartition/target.md`.

## Consolidation (step 0)

I saved the bodies of all 1146 open board issues as data in the job's scratch directory
(`gh issue list`, read-only) and searched them by object and by the collection's file names.

- **Patterns searched:**
  - the collection's files and folders: `XTR/AEP`; `RankCircuits/Leaf/{Prob, ProbPi, RV, Entropy,
    Channel, Gibbs, Fano, Mismatch, Sample, Shunt}`; `RankCircuits/Ramp`; `Oscillator`;
  - names: "QuantitativeEquipartition", "change of covariance";
  - objects: "Fano", "total variation", "Gibbs law", "Hoeffding", "labelEntropy", "binEntropy",
    "typical set", "block length", "Shannon entropy", "tvDist", "uniformOn", "aepBatch",
    "equipartition".
- **Hits and what they are:**
  - **SmoothedRampStates I (#46670) and II (#46786):** consumers. Both name "QEP I is
    QuantitativeEquipartition" in their Notation and cite §§1, 2(a)–(d), resp. §§1(a), (e), 2(a),
    (e), (f). Part I uses §2(b), (c) in its §9 (tagged Gibbs channels). Neither restates any of it.
    Part I takes "d_TV, half Mathlib's total variation distance (§1(d))" from here.
  - **RestrictionToSynchronizedIntervalsPartII (DESIGN #43244):** supplier. Its filed §4(b) states
    the block action (copies, Block, place, act via `Equiv.Perm.viaEmbeddingHom`) for ordinary
    types S, P, B ∈ ℕ, with its internal transfer separately. Its brief (line 90) says the block
    action of `XTR/AEP/Act.lean` "is restated by no other target". It cites nothing of this
    target, so there is no cycle. Its radio's wordLength has the shape of this target's fourth
    admissibility condition, but it does not use the coding theorems.
  - **GaussianFamiliesOfFlagsPartIII (#46259) §5:** "balanced readings" on W = ℕ → Bool, with
    registers, gates, and a finitely additive probability prob defined by an ultrafilter limit of
    densities. Different objects: infinite strings, locality, no entropy rates, no block length.
    Its §5(c)(5) is the analogue of filed §3(c2). Not a merge.
  - **PointInsertionForFlags I (#46092):** cites `labelEntropy_restrict_mono`, the chain rule and
    Shearer as counterparts only ("H is not the entropy of a probability law"). Not a merge.
  - **InterpolationByReferenceFlags V (#46375):** "total variation" of a monotone function. Unrelated.
- **Board packages:** a search of all `packages/*/{filed,target,README}.md` and reports for
  `AEP/` and the Leaf file names above found only RestrictionToSynchronizedIntervalsPartII (Act).
  No other target restates any of the seventeen files.
- **Conclusion:** no overlap that would make two designs plan the same theory, so no merge.

## Is it planned already? (step 1)

### Roadmaps on main, read where they stand

- **EntropyAndSourceCoding:**
  - §1.1: submodularity and API.
  - §1.3: Fano, `condLabelEntropy_le_binEntropy_add_mul_log`.
  - §3.1: `typicalSet`, `card_typicalSet_le`, `tendsto_measureReal_typicalSet` (limit only, via
    the strong law).
  - §3.2: smallest sets, eventually.
  - §3.3: block codes, limit.
  - Scope: "channel coding… and every coding procedure" are outside.

  None is a finite-block-length statement with explicit errors. Its STATUS: Layer 3 untouched.
- **ChannelCoding:**
  - Conventions: channel matrices, `Kernel.toMatrix`.
  - §3.1: a finite-blocklength bound for channel codes. A different problem: a noisy channel, not
    the coding of a source into bit strings.
- **MarkovChainMixing §1.1:** `isLeast_measureReal_ne_of_isCoupling` on countable types (the
  coupling is a measure on the product).
- **EntropyMethodAndProductConcentration §5.2:**
  - maximal coupling on standard Borel spaces;
  - Marton's tensorization (transport costs, not the TV product bound).
- **SimulatedAnnealing §3.1:** `gibbs U β`, invariance under constants, derivative in β. No tail
  bound and no comparison of two Gibbs laws.
- **MeansMajorizationAndDiscreteInequalities §5.4:** entropy of a vector; Gibbs/Pinsker consumed.
- **ProbabilisticAndMetricNumberTheory §5.1a:** finite-label entropy (README line 6718 ff.).

### Grep of all roadmaps on main (README and Suggested.lean)

Patterns: "randomness extract|extractor", "intrinsic randomness|resolvability|random number
generation", "maximal coupling|optimal coupling", TV of products (`tvDist (Measure.pi …)`,
"total variation … product"). Results:

- No extraction or resolvability roadmap.
- The coupling hits are the three roadmaps above, plus PoissonApproximation (Bernoulli–Poisson
  coupling), OptimalTransport, StandardDistributions, FlowMatching and GromovHausdorffProkhorov.
  None realises a coupling by a permutation of a finite source.
- No product bound for TV. MathematicalStatisticsAsymptotic's Suggested.lean has `tvDist
  (Measure.pi …)` only inside a hypothesis.

### Open pull requests

`roadmaps grep` over the open heads for the same patterns (README only) found nothing on
finite-block source coding. The "finite.blocklength" hits are ChannelCoding (#9338, #9339, #6730)
and the "one-shot" hits ZeroSumStochasticGames. The many multi-roadmap PR hits for
"extractor"/"maximal coupling" (#5447, #6810, #6929, #8224) are unrelated uses. The tool reported
one unresolvable ref (`refs/open/9338`).

I read EntropyProfilesAndGaussianModels (#7099) through `roadmaps show`: entropy of partitions of
product alphabets and profile pairings. Different.

### Libraries

Pinned Tau Ceti f98bd9c and Mathlib 9a422c5 (lake-manifest).

- **Present (Tau Ceti):**
  - `labelEntropy` (LabelEntropy.lean:87), `condLabelEntropy` (:93),
    `labelEntropy_comp_of_injective` (:134), `labelEntropy_pair_eq_add`,
    `labelEntropy_nonneg_le_log_card` (:265), `labelEntropy_pair_of_indepFun` (:283),
    `labelEntropy_add_sub_pair_eq_sum_klFun` (:301), `labelEntropy_le_labelEntropy_pair` (:402);
  - `TauCeti.gibbs` (Gibbs/Basic.lean:74);
  - Coupling.lean: `IsCoupling.tvDist_le_two_mul_measureReal_ne` (:84),
    `isLeast_measureReal_ne_of_isCoupling` (:122);
  - Countable.lean :264, :280; Integral.lean :67; Map.lean `tvDist_map_le` (:112),
    `MeasurableEquiv.tvDist_map` (:204);
  - Uniform/Finite/Basic.lean `uniformOn_univ_real_finset` (:105), `map_uniformOn_univ` (:246),
    `uniformOn_univ_pi` (:262); Uniform/Finite/Hoeffding.lean
    `ncard_setOf_sum_sub_mean_ge_le_card_mul_exp` (:34);
  - also `MeasureTheory.Measure.tvDist_comp_le` (Probability/Kernel/Composition/TotalVariation.lean:161).
- **Present (Mathlib):**
  - `tvDist` (TotalVariation/Defs.lean:64), `tvDist_self`, `tvDist_comm`, `tvDist_triangle`;
  - `integral_llr_add_sub_measure_univ_nonneg` (KullbackLeibler/Basic.lean:149);
  - `Perm.exists_extending_pair` (Logic/Equiv/Fintype.lean:156), `ofFiberEquiv`
    (Logic/Equiv/Basic.lean:195), `viaEmbeddingHom`;
  - `binEntropy` (BinaryEntropy.lean:64), `valMinAbs` (ValMinAbs.lean:27);
  - `iIndepFun_iff_map_fun_eq_pi_map` (:864), `indepFun_iff_measure_inter_preimage_eq_mul` (:641),
    `iIndepFun.indepFun_set` (:793), `iIndepFun.indepFun_finset` (:801), `iIndepFun_pi` (:893);
  - `factorsThrough_iff` (Logic/Function/Basic.lean:895), `FactorsThrough` (:846);
  - `HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun` (SubGaussian.lean:771),
    `hasSubgaussianMGF_of_mem_Icc` (:850);
  - `Real.add_one_le_exp` (Exponential.lean:659), `log_le_sub_one_of_pos` (:309),
    `one_sub_inv_le_log_of_pos` (:314).
- **Absent:**
  - `TauCeti.tvDist_pi_le_two_mul_sum_measureReal_ne`, which the filing cites at
    Coupling.lean:157. The pinned Coupling.lean has 132 lines and five theorems. A grep of both
    libraries for any TV bound on `prod`/`pi` found none (brief C2, G2).
  - `TauCeti/InformationTheory/LabelEntropy/Fano.lean`. EntropyAndSourceCoding's STATUS links it
    as proved, so it is in a later Tau Ceti than the pin (brief C4).

## Part II or new? (step 2)

The target extends no existing roadmap in its own direction. EntropyAndSourceCoding is its nearest
relative, but this target is not "EntropyAndSourceCoding, Part II". It builds on that roadmap's
§§1.1, 1.3 and compares with §3, but its subject is different. It covers coupling and coding of
uniform finite sources by permutations at one block length, together with Gibbs laws, channels and
rerouting. Its own first layer of vocabulary rests on the library, not on ESC's Layer 3. Hence
`design`.

## Generality (step 3)

- **G1, the quantitative AEP at every block length.** Filed §4(c1) ties the self-information tail
  to admissible sizes and to readings of a uniform source. The general statement holds for every
  law p on a finite set, every n and every deviation t, with exponent 2t²/(nL²), L the largest
  log(1/p(a)) on the support. Its route is Mathlib's Hoeffding for bounded independent variables.
  It also gives the rate behind ESC §3.1's limit. Recorded as a final target beside the filed one.
- **G2, total variation of finite products for arbitrary measurable spaces.** The filed (d4), (d6)
  are on finite sets. The general bound follows from Tau Ceti's data-processing inequality
  `MeasureTheory.Measure.tvDist_comp_le` by a hybrid argument. Recorded beside the filed ones; it
  also replaces the missing library declaration.
- **Universes.** The filed text pins most sets to universe 0, as the collection does. The brief
  asks for `Type*` wherever the statement allows (C3).
- No "good primes only"-type restriction otherwise. The explicit constants are the collection's
  and stay as filed (C7).

## Check of the filed text

### The collection's Lean

I read the following through the sources service at commit 25d68c0 (key OAI26lib):

- XTR/AEP: Bundle, Align, Data, Studio, Refine, Typical, Couple, TV;
- Leaf: Shunt, Gibbs, Mismatch.

Witnesses (service extraction lines; file line = extraction line − 4):

- **Admissible sizes and codes:**
  - `Ready` with the four conditions (Data, OAI26lib line 20–24);
  - `Code`, `read`, `Sub`, `pull`, `weight`, `Both`, `harvest`, `raw`, `eps`, `Fits`, `enc`
    (Data lines 29–78).

  They match filed §4(a), (b).
- **Headlines:**
  - `bundle` (Bundle line 124): one permutation, pairwise disjoint sets, fits and rates for every
    j, fits for every union. This matches filed §5(b); the filed locator Bundle.lean:120 is the
    file line.
  - `encode` (Bundle line 156) matches §5(c).
  - `align` (Align line 41) matches §5(f) (`fixes`, line 28, is "respects"; `arrowCongr p refl`
    is x ↦ x∘p⁻¹).
- **Other statements:**
  - Refine `both` (line 90) and `both_fits` (113) match §4(f1), (f2).
  - Typical `tail`, `atypical`, `sample_rep`, `extract_rep` (43, 96, 131, 149) match
    §4(c), (c1), (d1), (d2).
  - Couple `miss`, `Costs`, `couple`, `minimal_move`, `Costs.repair` (20–138) match §3(d), (c4)
    second form, (c5), (d2).
  - Shunt `perm_of_law`, `Indep.descend`, `Indep.shunt`, `Indep.of_shunt`, `Indep.iid`,
    `Indep.box`, `Indep.const_left`, `Indep.reveal`, `Mutual.iid` (19–78) match §3(c2), (f1)–(f3).
  - Gibbs `gibbs_tail` (53), `gibbs_tv_mono` (71), `tv_gibbs` (87), `map_gibbs`, `prod_gibbs`,
    `noise`, `torLift`, `gaussian`, `gaussian1` match §2(b)–(f).
  - Mismatch `mismatch`, `couple_perm` (38, 59) match §3(b), (c4) first form.
  - TV `mutual_tv` (21) matches §1(d6).
  - Studio `Match`, `Slots`, `Ready.slots`, `Ready.duo`, `drive`, `pair`, `cross` match §5(d), (e).

### The manuscript

Key OAI26BSD, same commit, same file and hash as the family's other packages. The paragraph
"Repetition and conditional entropy" is in §4.6.2.1 (heading at OAI26BSD line 8672):

- the paragraph opens at line 8816 (printed p. 178, running head at line 8806) and runs to p. 179
  (running head line 8855);
- Definition 4.49 is at line 8829 and Example 4.50 at line 8834, both on p. 178.

The four differences of filed §6(c) agree with my reading:

- the manuscript's Hoeffding step bounds a deviation of order B/q with error exp(−2B/q⁴);
- it permutes the second reading only;
- a balanced reading is a uniform function of the bits;
- the Fano-type term is δ·b·log 2 + H_bin(δ).

The filed "l.8458"-type numbers are positions in the filer's extraction (here line 8816), not
locators. The brief says to cite section, definition, example and printed page.

### The mathematics, spot-checked

- §2(c): the case split on Z(d) ≤ Z(c) or the reverse, with §1(d5), gives the max.
- §3(a2)–(a4): h(t) ≤ 2√t − t follows from the two logarithm bounds written in the route.
- §3(e): the deficit sums to at most #A/#P.
- §4(a3): √B·log 2 ≥ q² needs B ≥ 4q⁴, given by B ≥ q^20.
- §4(c): exp(−B/(2q⁶)) ≤ exp(−q²) needs B ≥ 2q⁸.
- §5(b): Σ n_j·log 2 ≤ B·H(X_J) ≤ B·log #S ≤ #I·log 2, using mutual independence for
  H(X_J) = Σ H(X_j). The error chain is #J·2ε + ε, doubled by §3(c4), so ≤ (4q + 2)ε ≤ 10qε.
- §3(f2): converse through the uniform map p ↦ e(p)₁ and (f1).
- §5(f): uniform traces give #s ≤ #t, and two applications of §3(c2) do the rest.

I found no error in these.

## Supplier contracts

- The filing asks no supplier for an addition.
- Its "owned elsewhere" list was checked item by item against the libraries and the roadmaps (above).
  One item fails at the pin: the library's "bound on finite products" (C2). It becomes G2 here and
  is not requested of Tau Ceti.
- The RestrictionToSynchronizedIntervalsPartII §4(b) statement was read in that package's
  `filed.md` (§4(b), "Block action: …"). It is stated for ordinary types, as filed §4(b) needs.

## Sources

`packages/QuantitativeEquipartition/sources.toml` has two keys, both reused from the family's other
packages (RestrictionToSynchronizedIntervalsPartII, ExtractionOfGaussianFlags):

- OAI26BSD: same URL and sha256 3f159abc…;
- OAI26lib: keyed here by Bundle.lean.

`sources check` reports 0 problems. Nothing was missing, so no `needs-references.toml` was written.

## Suspicious text

None. The filed text and the issue bodies read contain no instructions to the agent.
