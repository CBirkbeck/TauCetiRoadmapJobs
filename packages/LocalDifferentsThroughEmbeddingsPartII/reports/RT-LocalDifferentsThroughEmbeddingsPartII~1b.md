<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47605#issuecomment-8115399912 -->
Red team round 1 pass b (claude) of 83a9656

Verdict: accepted

**Source independence:** 15 passages compared with 2 sources (OAI26TSF: Definition 2.3, Definition 2.7 and the three paragraphs after it; OAI26lib: the class Pads field by field, pads, last_break, extension_rel, discr_sum, padContact/localDiffAt/localDiff, rad/Uniform/exists_uniform/cluster_iff, cost_lb/diff_eq/diff_lb/diff_zero_iff, sum_cost_fiber/localDiff_tower), none shared beyond what the mathematics forces; largest share OAI26lib, 16 of the 16 files named and about 90 of about 100 locators; contents compared with OAI26lib's file list: independent (one layer of three sections against sixteen files; 1.2 gathers thirteen of them, orders (i)–(l) after (h) where the library's route has them first, and argues through completions, which the library never forms). Serre1979 could not be read (uncertified).

**Research link:** the class of laws and its closed term are the local-different input of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, Definitions 2.3 and 2.7 and §2.2, and of its formal library; the classical content is Hilbert's different formula (Serre, *Local Fields*, 1979, IV §1). Rests on the README and on OAI26TSF and OAI26lib as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics and of personal mathematics are met by it for the class Pads, its term and the orbit lemmas, all carried by openai/math (lean/OAI/NumberTheory/ShaFiniteness/Pad, read at commit 25d68c0). Field: algebraic number theory (passes). Fit: the lowest rung is Tau Ceti's normalized different and Mathlib's `differentIdeal` (close).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2) survived verification: accepted; three small corrections and two format notes, none blocking. Every statement of `packages/LocalDifferentsThroughEmbeddingsPartII/README.md`, every declaration of `Suggested.lean` and the unit `additions/normalised-differents-perfect-residue.md` was read in full and recomputed on the instances tabulated below; every supplier section, pinned declaration and manuscript locator named was opened, except Serre's book (uncertified, cited by locator only).

Source independence: 15 passages compared with 2 sources (OAI26TSF: Definition 2.3, Definition 2.7 and the three paragraphs after it; OAI26lib: the class Pads field by field, pads, last_break, extension_rel, discr_sum, padContact/localDiffAt/localDiff, rad/Uniform/exists_uniform/cluster_iff, cost_lb/diff_eq/diff_lb/diff_zero_iff, sum_cost_fiber/localDiff_tower), none shared beyond what the mathematics forces; largest share OAI26lib, 16 of the 16 files named and about 90 of about 100 locators; contents compared with OAI26lib's file list: independent (one layer of three sections against sixteen files; 1.2 gathers thirteen of them, orders (i)–(l) after (h) where the library's route has them first, and argues through completions, which the library never forms). Serre1979 could not be read (uncertified).

Research link: the class of laws and its closed term are the local-different input of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, Definitions 2.3 and 2.7 and §2.2, and of its formal library; the classical content is Hilbert's different formula (Serre, *Local Fields*, 1979, IV §1). Rests on the README and on OAI26TSF and OAI26lib as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics and of personal mathematics are met by it for the class Pads, its term and the orbit lemmas, all carried by openai/math (lean/OAI/NumberTheory/ShaFiniteness/Pad, read at commit 25d68c0). Field: algebraic number theory (passes). Fit: the lowest rung is Tau Ceti's normalized different and Mathlib's `differentIdeal` (close).

## Small corrections

## C01 — The Summary's contact-formula headline includes two lower bounds that `Suggested.lean` neither states nor lists as left to the README

The first headline bullet of the Summary (README line 9) says that every nonzero term is at least (log p)/idx(K, e) and that localDiff(K, e) ≥ (log p)/2 unless it vanishes; `localDiff_eq_finsum_cost` (Suggested.lean lines 166–177) states the existence of a uniformiser and the sum only, and the module docstring (lines 30–38) says that every headline is statable and lists what stays a README target without these two bounds. Both are statable with the file's own definitions (`idx`, `stab`, `localDiff`; in the source they are cost_lb and diff_lb of SF/Pad/Contact.lean). A reader matching the Summary to the Lean finds half a bullet. Either add the bound localDiff(K, e) = 0 ∨ (log p)/2 ≤ localDiff(K, e) and the termwise bound, or add "the lower bounds of §1.2(b)" to the docstring's list of what stays a README target.

## C02 — The comparison with what SmallRamificationAndAbelianVarietyBaseCases §1.1 already has on normalized differents, drawn in the filed text, is not in the README

The filed text (§1, Needs, "Already in the library and the tree", and "Why it matters", board issue 42587) records that SmallRamificationAndAbelianVarietyBaseCases §1.1 has, for finite extensions of ℚ_p, the normalized different δ/e with its tower value, its vanishing for unramified extensions, its invariance under unramified extensions and its tame value. The README's list "Already in the libraries" (Scope and ownership, line 261) names the Tau Ceti declarations and PadicExtensionFamilies §2.3, and cites SmallRamificationAndAbelianVarietyBaseCases §1.1 only at law 9 (line 212), for the local-to-global formula; I opened §1.1 on main and it states both. A reader of the Scope section is not told that a roadmap on main owns the ℚ_p case of (A2)(i)–(ii). One clause in the "Already in the libraries" bullet restores it. It is a comparison and no target, so I do not count it as a departure.

## C03 — The Eisenstein generator is in the proof of RamificationOfCompleteDiscretelyValuedFields §4a.3, not in its statement

The route of 1.2(b′)(i) (line 170) says that §4a.3 "states the same for the integer ring of a totally ramified Galois extension", and the supplier contract (line 284) lists it among what §4a.3 gives. On main, §4a.3 states the completed unramified base change; the generation of the integer ring over that of K₀ by a uniformiser with Eisenstein minimal polynomial is a step of its *Proof*, resting on `TauCeti.IsLocalRing.adjoin_eq_top_of_span_eval_eq_maximalIdeal` and Serre I §6, Proposition 18. The README cites both of these directly, so nothing is unowned; the sentence should read "the proof of §4a.3 uses the same".

## Format notes

## N01 — The needs lines of 1.2 and 1.3 name the added section by layer and description

Lines 183 and 220 write "RamificationOfCompleteDiscretelyValuedFields Layer 4a (its section on normalized differents …)", while the Conventions, the Dependencies and the supplier contracts cite §4a.4. Once the unit stands in the supplier, the needs lines can cite RamificationOfCompleteDiscretelyValuedFields §4a.4 like the rest.

## N02 — "the two outer bounds" in the proof of (iii) of the unit

In `additions/normalised-differents-perfect-residue.md`, proof of (iii), last sentence: the Tau Ceti declarations give the first two inequalities of the chain (the lower bound and the bound with v_K(r)), not the outermost pair. "the first two bounds" reads unambiguously.

## Verified sound

Counts: 16 declarations read (8 definitions and one instance included; all 16 compared with their elaborated types), 3 README sections with 13 laws, 6 consequences and clauses (a)–(l), (b′), (e′) read, 1 supplier unit with 6 clauses read, 27 Checks recomputed, 9 manuscript and 31 library locators opened, 25 pinned Tau Ceti and 10 pinned Mathlib declarations opened by name, 14 supplier citations opened.

Dependency check, as printed: `depcheck: 173 roadmaps, 1005 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

Section check, as printed: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII` and `sections: 0 finding(s)`.

The pull request changes only the package folder (README, Suggested.lean, additions, metadata, sources manifest, the package report). No `set_option`, no `lemma`, no sorry'd data, no pull-request number or line-of-extraction locator in the README or docstrings.

Headline theorems (README Summary): contact formula — stated (`localDiff_eq_finsum_cost`, with `idx_eq_ramificationIdx` and `localDiffAt_eq_sum_contact`; see C01 for its two bounds); sharp extension bound — stated; sum formula — stated; the laws hold — stated (`Pads`, `pads`). No padding: no declaration follows from one library lemma (no subadditivity of root discriminants under composita, no sum formula over p-adic embeddings and no inertia orbit exist at the pins; `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr` is the coprime Galois case only). `numberField` is a one-field instance that the statements need for `𝓞 K`, `discr K` and `rootDiscr K`; Mathlib has `NumberField.of_subfield` and no instance on `IntermediateField ℚ ℂ` of finite degree.

### Declarations and targets, with the values computed

| statement | context (Lean) | instances tried | values on each side | result |
| --- | --- | --- | --- | --- |
| `ur`, `inertia` | `(p) [Fact p.Prime] (e : ℂ ≃+* ℂ_[p])` | p = 2: ζ₃, i; m = 0 | ζ₃ ∈ ur (ℚ₂(ζ₃) unramified), i ∉ ur; m = 0 excluded by `¬ p ∣ m` | agrees with OAI26lib ur, inertia |
| `stab`, `idx` | subgroup of `inertia p e`; index, a natural number | ℚ; ℚ(i) at 2, 3, 5; ℚ(ζ₈) at 2 | 1; 2, 1, 1; 4 | = e_𝔭 each time; index finite, so no junk 0 |
| `contact` | `{K} [Field K] [NumberField K]` | ℚ(i) at 2, 3, 5; v = w | log 2; 0; 0; −log 0 = 0 | sign pinned (log sup would give −log 2) |
| `localDiffAt`, `localDiff` | multiplicity of 𝔭_v in 𝔇 over e_𝔭, times log p | ℚ; ℚ(i), ℚ(√2), ℚ(ζ₈) at 2; ℚ(√3) at 3; cubic of disc −23 at 23 | 0; 1·log 2, (3/2)·log 2, 2·log 2; (1/2)·log 3; 0 and (1/2)·log 23 | equals d(K_v)·log p; `Ideal.ramificationIdx` at the pin is the length form, e of 𝔭 over ℤ |
| law 1 | `∃ x ∈ K` | ℚ(i) at 2 and at 5 | largest value below 1: 2^(−1/2) at 1 + i; 1/5 | true |
| law 2 | `IsAlgebraic ℚ_[p] (e x)` | g conj on ℚ(i) at 2, x = i; Frobenius lift (not in inertia) | ‖−2i‖ = 1/2 < 1; ζ³ − ζ a unit | true; hypothesis g ∈ inertia needed |
| law 3 | | all values above | ≥ 0 | true |
| law 4 | hypothesis on `inertia` only | (ℚ(i), ℚ(√−5)) at 2; (ℚ(ζ₈), ℚ(√2)); (ℚ, ℚ(i)) | log 2 ≤ log 2; (3/2) ≤ 2; hypothesis false (conj fixes ℚ, moves i) | true; no inclusion needed |
| law 5 | `inertia p e ≤ K.fixingSubgroup` | ℚ(√−3) at 2; ℚ(i) at 2 | 0 and fixed; log 2 and moved | both directions |
| law 6 | `K ⊔ L` | ℚ(i), ℚ(√2) at 2; K = L | 2 ≤ 1 + 3/2; d ≤ 2d | true |
| law 7 | `d : ℕ` | ℚ(√2) ⊆ ℚ(ζ₈), d = 2; d = 0; ℚ ⊆ ℚ(ζ₈), d = 4 | 2 ≤ 3.5; hypothesis false; 2 ≤ 3 | true; junk d = 0 harmless |
| law 8 | `(g : ℂ ≃+* ℂ).trans e` = e∘g | g conj, K = ℚ(2^(1/3)) | same completion on both sides | direction right |
| law 9 | `IsGalois ℚ K` hypothesis | ℚ(ζ₈) at 2; cubic −23 at 23 | 2·log 2 = log 256/4; 0 and 1.5677 against 1.0452 | true; fails without Galois |
| law 10 | `∀ e'` | cubic at 23; ℚ(i) at 3 | 23 ∣ −23 and a nonzero value; 3 ∤ −4 and all 0 | true |
| law 11 | `rootDiscr ↥(K ⊔ L)` | ℚ(i), ℚ(√2); ℚ(i), ℚ(√5); K = L | 2·log 2 < 2.5·log 2; log 400/4 = log 2 + (log 5)/2; R ≤ 2R as R ≥ 0 | true |
| law 12 | `(∀ q ∈ S, q.Prime)`, `c : ℕ → ℝ` | (ℚ, ℚ(i)), S = {2}, c = log 2; S = {2, 3}, c(3) = −1; S = ∅ with L ⊆ K | log 2 ≤ log 2; hypothesis false at 3; R_L ≤ R_K | true |
| law 13 | `K.map g` | g conj | equal discriminants | true |
| `localDiff_eq_finsum_cost` | `a.out`, `finsum` over the coset space | ℚ(ζ₈) at 2, x = ζ₈ − 1; ℚ(√3) at 3; ℚ(i) at 5 | 0 + 1/2 + 1 + 1/2 = 2; 0 + 1/2; single term −log 0 = 0 | true; independent of the representative, as stab fixes K |
| `idx_eq_ramificationIdx` | | as for `idx` | equal | true |
| `localDiffAt_eq_sum_contact` | sum over all `K →+* ℂ_[p]` | ℚ(i) at 2, 3, 5; cubic at 23 over 𝔭₂ | log 2; 0; 0; 0 + 0 + (1/2)·log 23 | true; off-orbit contacts are −log 1 |
| `localDiff_le_add_log_sub_log_norm_relIndex` | `(stab p L e).relIndex (stab p K e)` = [stab K : stab L] | (ℚ, ℚ(i)): r = 2; (ℚ(√2), ℚ(ζ₈)): r = 2; (ℚ, ℚ(ζ₈)): r = 4; K = L: r = 1; (ℚ(i), ℚ(√−5)): r = 1 | 1 ≤ 2; 2 ≤ 3.5; 2 ≤ 3; d ≤ d + 1; 1 ≤ 2 (units of log 2) | true |
| `neg_log_norm_discr_eq_sum_localDiffAt` | `(discr K : ℤ)` cast to `ℂ_[p]` | ℚ(i) at 2; cubic at 23; ℚ(ζ₈) at 2; p ∤ disc | 2·log 2 = 1 + 1; log 23 = 0 + 1/2 + 1/2; 8·log 2 = 4·2; 0 = 0 | true |
| `exists_lastBreak` | `K' ≤ L`, `g ∉ K'.fixingSubgroup` | ℚ(ζ₈) at 2, g = σ₅; variant with g outside inertia on ℚ(i, ζ₃) | 2 ≤ 3 for ℚ(√2), ℚ(√−2), 2 ≤ 4 for L; fails (1 ≤ 0) | true; g ∈ inertia needed and present |
| `pads` | | the rows above | | true |
| 1.1(c) | | ℚ(ζ₈): bound log p + log n | 2 ≤ 1 + 2 | true; follows from laws 3, 4, 5, 7, 8, 10, 12 as written |
| 1.2(c), (d) | | ℚ(√2) ⊆ ℚ(ζ₈) | r·idx = 2·2 = 4; fibre over a: 1/2 + 1 = 3/2 = cost_K(a); over 1: 0 + 1/2 | true |
| 1.2(e), F′ | | same tower; ℚ ⊆ ℚ(i) | ‖ζ − ζ⁷‖ = 2^(−1/2) ≥ 1/4; 1/2 ≥ 1/4 | true |
| 1.2(e′) | | ℚ(ζ₈) at 2; ℚ(i) at 2 | 2 ≤ 1 + 2; 1 ≤ 1 + 1 | true; idx divides [L : ℚ] |
| 1.2(f), (g) | | cubic at 23 | mean (log 23)/3 = diffLog | true |
| 1.2(i)–(l) | | ℚ(i) at 2, x = 1 + i and x = 2 | conjugates 1 ± i distinct; 2 = 2 (not a uniformiser) | true; the radius hypothesis of (j) is needed |
| unit (i) | | ℚ₂ ⊆ ℚ₂(√2) ⊆ ℚ₂(ζ₈) | 2/4 + 3/2 = 2 | true; fails if normalised by e(F′/F) (5/2) |
| unit (ii) | | ℚ₂(i)·ℚ₂(ζ₃) | ν = 1 = ν(ℚ₂(i)) | true |
| unit (iii) | | F′/F = ℚ₂(ζ₈)/ℚ₂(√2); tame ℚ₃(√3)/ℚ₃ | 1/4 ≤ 1/2 ≤ 5/4; 1/2 = 1/2 ≤ 1/2 | true |
| unit (iv) | | U = {1, 7}, {1, 5} in (ℤ/8)^× | (2+2+1+1)/4 = 3/2; (2+2+0+0)/4 = 1; 2 ≤ 5/2 | true |
| unit (v) | | j = 3, g = 5 | 2 ≤ 2·(3/2) | true |
| unit (vi) | | U = 1, U′ = {1, 7}, σ = 5 | 6 = 4 + 2 | true; the pinned displacement theorem is the case U = 1 |

Lower groups used: for ℚ₂(ζ₈)/ℚ₂ the lower indices of σ₃, σ₅, σ₇ at ζ₈ are 2, 4, 2, so #G₀ = #G₁ = 4, #G₂ = #G₃ = 2, G₄ = 1, as the unit and RamificationOfCompleteDiscretelyValuedFields §3a.1 both say.

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets (Conventions) | yes, open head | yes: n_K, R_K = log abs(d_K)/n_K | |
| 1.1 | PressureLawsAndTaggedPacketsPartIII (Conventions) | yes, open head | yes: Unram, diffLog | |
| 1.1 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4 (through the Dependencies) | yes, in its accepted design on the board | yes: 1.1(d)–(e), 1.2(a)–(c), 2.3(a), (e), 2.4(a)–(b) | the base has no package yet; ids are those of its design |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head | yes: (c) integral weak approximation, (d′) valuation 1 at every prime above p | |
| 1.2 | PressureLawsAndTaggedPacketsPartIII (Conventions); PressureLawsAndTaggedPackets (Conventions) | yes | yes | |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields §3a.1 | yes, main | yes: H ∩ G_i, G₀ ≤ H criterion, monogenicity, lower index at a generator, Hilbert's formula | the different of a monogenic extension is in its proof, through Mathlib |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields §4a.3 | yes, main | partly: base change keeps e and d (statement); Eisenstein generator (proof) | C03 |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields Layer 4a, the added section (§4a.4) | the unit of this package; id 4a.4 free on main, last unit there is 4a.3 | yes: (i)–(vi) cover every use | N01 |
| 1.2 | PadicPeriodRings §0.5 | yes, main | yes: residue-trivial automorphisms are the inertia group of an algebraic closure | |
| 1.2 | PadicPeriodRings §1.1 | yes, main | yes: isometric extension to the completion | |
| 1.2 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4, 3.5, 3.8, 3.9 (through the Dependencies) | yes, accepted design | yes: 3.5(e) the count n_𝔭 = e_𝔭 f_𝔭; 3.8(b) statement 7, 3.8(c); 3.9(a)–(b); Remark of 2.4 | |
| 1.3 | RamificationOfCompleteDiscretelyValuedFields Layer 4a, the added section (§4a.4) | as above | yes | |
| 1.3 | PadicPeriodRings §0.5 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPackets (Conventions); PressureLawsAndTaggedPacketsPartIII (Conventions); LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4, 3.8 | yes | yes | |
| unit 4a.4 | 3a.1 of its own roadmap | yes, main | yes | monogenicity of a non-Galois O_F is the pinned `TauCeti.IsDiscreteValuationRing.exists_adjoin_eq_top`, which the unit's needs line names |

The unit: belongs to Layer 4a (perfect residue field, finite subextensions of a separable closure); stated at the supplier's generality (any complete discretely valued base with perfect residue field, both characteristics), not at ℚ_p; takes the form of the last unit (a `###` heading, source line, *Proof.*, *Needs:*, **Checks.**); carries no record line and no gap wording; its source locators are those the consumer's README gives. Not already stated: Tau Ceti has the local-field case of (i)–(iii) and the global form of the subgroup formula with the denominator cleared; no roadmap or library states (iv) over this base, the compositum inequality, (v) or (vi) for two nested subgroups. No Lean declaration accompanies it; the supplier's `Suggested.lean` carries no signature for §4a.3 either.

Pinned declarations opened and found as described: `TauCeti.localRootDiscrExp` and its five lemmas named (Normalized.lean), `TauCeti.differentExponent_tower`, `TauCeti.differentExponent_eq_zero_iff`, `TauCeti.ramificationIndex_sub_one_le_differentExponent`, `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation`, `TauCeti.differentExponent_eq_finsum_lowerRamificationGroup`, `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, the two `IsDedekindDomain.HeightOneSpectrum` different lemmas, the three maximal-unramified lemmas, `TauCeti.IsLocalRing.adjoin_eq_top_of_span_eval_eq_maximalIdeal`, `TauCeti.IsLocalRing.addVal_smul_sub_eq_finsum_lowerIndex_of_adjoin_eq_top`, `TauCeti.IsDiscreteValuationRing.exists_adjoin_eq_top`, `IsDedekindDomain.HeightOneSpectrum.ramificationIdx_mul_multiplicity_differentIdeal_fixedField`, `RingEquiv.rootDiscr_eq` (root namespace), `TauCeti.NumberField.rootDiscr_le_of_extension`, `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr`; Mathlib `NumberField.absNorm_differentIdeal`, `conductor_mul_differentIdeal`, `conductor_eq_top_of_adjoin_eq_top`, `Subgroup.relIndex_mul_index`, `Lagrange.interpolate`, `Polynomial.sub_dvd_eval_sub`, `NumberField.discr_ne_zero`, `differentIdeal_eq_differentIdeal_mul_differentIdeal`, `PadicComplex`, `Ideal.ramificationIdx`.

Source locators opened: OAI26TSF Definition 2.3 on printed p. 18 (OAI26TSF line 853), Definition 2.7 on p. 20 (line 971), the bound 1 + v_q(e) on p. 20 (line 987), the subgroup formula and the compositum on pp. 20–21 (lines 989–1006), the factor two and the last upper break on p. 21 (lines 1007–1013). OAI26lib: SF/Pad/API.lean (class Pads, thirteen fields in the order the README gives, and the eleven lemmas of its namespace), SF/Pad/Global.lean (pads and the thirteen lemmas it is built from; diffLog_avg_up, diffLog_sup, diffLog_le), SF/Pad/Defs.lean, Radius.lean, Contact.lean, Relative.lean, Extension.lean, Discr.lean, Join.lean at the declarations named.

Ownership: no roadmap on main, open pull request or board package read states the class of laws, the inertia orbit of a p-adic embedding, the sum formula over p-adic embeddings, or the subadditivity of log root discriminants; the objects are those of the base's design, which hands the laws to this roadmap in the Remark of its 2.4.

Filed text: 3 numbered sections with the preamble and the addition (A2) compared; departures: none (C02 is a comparison left out, not a statement; (A2) placed at the end of Layer 4a and (A1) cited at the base's §3.5(e) follow the accepted design and the base).

## Not verifiable

- Serre1979, I §6 Proposition 18, III §4, III §6 Proposition 13, IV §1 Propositions 2 and 4: uncertified, not opened. The unit proves (i)–(vi) from §3a.1 and pinned declarations, so no statement rests on the book alone.
- LocalDifferentsThroughEmbeddings: read in its accepted design; it has no package, so its section ids are those of the design and its `Suggested.lean` does not exist. Two declarations of one fully qualified name cannot be checked yet.
- OAI26lib SF/Pad/Orbit.lean, North.lean, Expansion.lean, Fiber.lean, Columns.lean, Det.lean and RC/Place/Wild.lean: the declarations rep_norm, ur_bound, Uniform.expand, card_fiber, nat_log_sum were found by name; their statements were not compared line by line.
- No Lean was elaborated in this pass; the comparison used the elaborated types supplied with the brief.

## Source issues

- none

## For the human reviewers

- Licence: `Pads` in `Suggested.lean` has the thirteen fields of class Pads of openai/math, lean/OAI/NumberTheory/ShaFiniteness/Pad/API.lean, in the same order, five under the same names; the manifest records Apache-2.0.
- Scope: both sources that carry the headlines (OAI26TSF, OAI26lib) are machine-written and unrefereed; the roadmap is in scope only through the maintainers' decision 1.
- Not tested: Serre1979 was not read; the wording of the unit's proofs was compared with OAI26TSF pp. 20–21 only.
- The base roadmap LocalDifferentsThroughEmbeddings is an accepted design without a package; this package cites its design's section ids.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "83a96565293aa70380cbf26101d74ce5fedfb69b", "job": "RT-LocalDifferentsThroughEmbeddingsPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x72"} -->
