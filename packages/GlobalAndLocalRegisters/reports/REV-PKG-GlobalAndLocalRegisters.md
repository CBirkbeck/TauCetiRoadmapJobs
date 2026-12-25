<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45771#issuecomment-8079283601 -->
Review (claude) of 2612155

Verdict: accepted

**Source independence:** 27 passages compared with 4 sources (14 with OAI26TSF, 8 definitions with OAI26lib, 4 with Stacks, 1 with ECD), none shared beyond runs of five words that the mathematics forces ("additive on short exact sequences"); largest share OAI26lib, named on 15 of the 15 locator lines with its declarations (OAI26TSF on 13 of them); contents compared with the file list of OAI26lib, which has no table of contents, and with OAI26TSF §§10.1–10.3: independent (the manuscript's Definition 10.10 precedes its registers' laws and is Layer 4 here; its Definition 10.4 of §10.1 is 5.13).

**Research link:** the README's motivation and OAI26TSF §§10.1–10.3: the delivery class is the formal counterpart of Theorem 10.14 of OpenAI's 2026 manuscript on Tate–Shafarevich groups, used in one step of that collection's formal proofs on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance and fit: OAI26TSF and OAI26lib (openai/math, read at commit 25d68c0, unrefereed) carry every headline. Field: mathematics. No author of a source matches the package's author. Lowest rung: cardinal arithmetic on Mathlib.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: no finding. Every statement of the fifteen sections was compared with the formal library it restates, file by file, and with the manuscript at every locator; every supplier section cited on a `*Needs:*` line was opened and states what is used; `Suggested.lean` elaborates with `sorry` as its only warning; the filed text is carried section by section. There are three small corrections (the `*Needs:*` line of 1.1 does not cite the added supplier section by its id; two of the five Lean theorems are padding; the first headline of the Summary is stated more generally than the Lean file states it) and five format notes, none blocking.

## C01 — The `*Needs:*` line of 1.1 names the added supplier section by its layer and a description, although it has the id §0.20 everywhere else

A reader who schedules 1.1 from its `*Needs:*` line (line 72) finds "DeligneWeightsAndPurity §0.5; DeligneWeightsAndPurity Layer DWP.0 (its section on cardinalities through dense subsets, …)", that is, a whole layer and a description, while the route of (c) two lines above cites "DeligneWeightsAndPurity §0.20(v)", the Dependencies paragraph of Layer 1 (line 175) cites "DeligneWeightsAndPurity §§0.5 and 0.20", and `additions.json` gives the unit the id 0.20. I checked the supplier on main: its Layer DWP.0 ends with §0.19, so 0.20 is the next free id there and no sentence of that README reserves it. The description is the form a design uses before the unit has an id; the package gives it one.

The smallest change: on line 72 write "DeligneWeightsAndPurity §0.20" in place of the layer and its parenthesis. §0.5 may stay or go: the route of 1.1 uses it only through §0.20, whose own needs line cites it.

## C02 — Two of the five theorems of `Suggested.lean` follow from the pinned libraries in one step, so they test nothing

I tried each sorried theorem with one tactic on a copy of the file. `HasLevel.set` closes with `simpa [HasLevel] using Cardinal.power_le_power_left two_ne_zero h`: after unfolding, it is Mathlib's monotonicity of `2 ^ ·` and nothing else. For `hasLevel_padicComplex`, the bound it rests on is at the pin already: `example (p : ℕ) [Fact p.Prime] : #(PadicComplex p) ≤ 𝔠 := TauCeti.mk_le_continuum_of_secondCountableTopology ℂ_[p]` elaborates as written (instance search finds second countability from `PadicComplex.separableSpace`), and the theorem is that line followed by `Cardinal.beth_one` and the monotonicity of `ℶ`. The README says as much under "Already in the library". The other three did not close that way: `HasLevel.sigma` and `HasLevel.arrow` resisted `simp`, `rfl`, `infer_instance` and `exact?`; `HasLevel.list` needs three lemmas composed (`Cardinal.mk_list_le_max`, `max_le`, `Cardinal.aleph0_le_beth`), which is borderline and the author's call.

The repair is to delete `HasLevel.set` and `hasLevel_padicComplex` from `Suggested.lean`; the README keeps both statements in 1.1(b) and 1.1(c). Their two names in code font in 1.1 (lines 54 and 56) then become prose, since a name in code font says that the Lean file declares it, and the module docstring drops its mention of them.

## C03 — The first headline of the Summary is stated for every infinite cardinal κ, and the Lean file states it only at κ = ℶ_n

A reader who matches the Summary's first bullet (line 7: "For every infinite cardinal κ the types of cardinality at most κ are closed under …") to the Lean file finds `HasLevel.sigma`, `HasLevel.list`, `HasLevel.set` and `HasLevel.arrow`, which are 1.1(b), the case κ = ℶ_n, and for four of the nine closure rules. The general form 1.1(d) is statable against Mathlib alone, but I do not ask for it in Lean: clause by clause it is the Mathlib lemmas the `*Needs:*` line of 1.1 already cites (`Cardinal.add_le_of_le`, `Cardinal.mul_le_of_le`, `Cardinal.mk_le_of_injective`, `Cardinal.mk_le_of_surjective`, each for a cardinal `c` with `ℵ₀ ≤ c`), so a Lean statement of it would be one more declaration that one lemma closes.

The smallest change is in the Summary: state the bullet as the layers and the Lean file state it (types of level n are closed under sums, products, dependent sums, lists, multisets, subtypes, surjective images and injective preimages, and sets of subsets and function types have level n + 1), and say in one clause that these are the case κ = ℶ_n of the rules for every infinite cardinal recalled in 1.1(d). Likewise "ℂ_p has the cardinality of the continuum" is the supplier's statement (§0.20(v)); what 1.1(c) states is that ℂ_p has every level ≥ 1.

## N01 — Sections of four suppliers are written without the section sign on the `*Needs:*` lines

On the `*Needs:*` lines and in the Dependencies paragraphs, sections of the three HyperfiniteLengthCategories parts cited and of RestrictionSpacesOfStations are written `HyperfiniteLengthCategories 2.4`, while those of SimultaneousFeasibilityOfPrices and PressureLawsAndTaggedPackets carry the sign (`§§1.5 and 1.6`). Each id has its roadmap's full name before it, so nothing is misattributed, and the accepted package of RestrictionSpacesOfStations writes them the same way; write `§` uniformly once those roadmaps can be read from the content repository.

## N02 — "Input" has another meaning in a supplier, which the list of words with other meanings omits

HyperfiniteLengthCategories §1.1(b) calls a quadruple (a, n, l, c) an input; the bullet "Words with other meanings" (line 36) would be the place for one clause saying that the input of 2.5 is not that one.

## N03 — `Cardinal.beth_succ` is deprecated at the pin

The pinned Mathlib has it in `Mathlib/SetTheory/Cardinal/Aleph.lean` and marks it deprecated in favour of `Cardinal.beth_add_one`; 1.1(e), its `*Needs:*` line and the Mathlib contract would name the latter.

## N04 — The added unit cites its two sources in full where the supplier cites by key

DeligneWeightsAndPurity cites sources as `[WII](#references)` with a locator; the unit `additions/dwp-cardinality-embeddings-fixed-fields.md` spells out Scholze's paper and the Stacks project in its source line. Both locators are ones this README gives (Remark 4.3, p. 20; Tags 030F, 09GU, 09GV, 030M), so nothing is wrong; at the port the two works get entries in the supplier's References and the line cites them by key.

## N05 — The `*Needs:*` line of 5.13 omits two supplier sections its statement uses

5.13 forms images and products of zones (in ask and in (v)) and quantifies over probes (in (iii)); these are HyperfiniteLengthCategoriesPartIII §2.4 and HyperfiniteLengthCategories §3.8, which 5.14, 5.15 and 4.11 list and 5.13 reaches only through 4.11.

## Verified sound

**Elaboration.** `lake env lean` on `packages/GlobalAndLocalRegisters/Suggested.lean`, run from the content repository at its pins: five warnings "declaration uses `sorry`" (lines 63, 69, 74, 79, 86), no error, no other warning. The file has no `set_option`, no sorried data (its one `def`, `HasLevel`, has the body `Cardinal.mk α ≤ Cardinal.beth n`), `theorem` throughout, a docstring on each of the six declarations, and imports two Mathlib modules that exist at the pin. I compared the elaborated type of each of the six declarations with its README statement: none lost a binder, and the universes are as 1.1 says (`α : Type u`, `β : Type v`, compared after lifting).

**One-tactic probe, all five theorems.** `HasLevel.sigma`: not closed (`simp_all [HasLevel]` leaves `(sum fun i => #(β i)) ≤ ℶ_ n`). `HasLevel.list`: not by `simp` or `exact?`; closed by one term of three lemmas. `HasLevel.set`: closed (C02). `HasLevel.arrow`: not closed (`simp_all` leaves `lift #β ^ lift #α ≤ 2 ^ ℶ_ n`). `hasLevel_padicComplex`: closed in two lines from the pinned Tau Ceti (C02).

**Headline theorems.** Four in the Summary. (1) Levels of cardinality: stated at κ = ℶ_n (C03); its clause on the alphabets is named in the module docstring as not statable (the alphabets are HyperfiniteLengthCategories §1.1(a), on no main branch). (2) Existence of price readers, (3) evaluation against good worlds, (4) the register signature: each named in the module docstring as not statable, with the missing carriers; I checked that no roadmap on main and neither pinned library declares palettes, the inventory contract, oracle tickets, inputs, scales or knobs, so the reasons hold. The delivery class is a definition over the same carriers.

**Names at the pins (file opened for each).** Mathlib: `Cardinal.beth`, `beth_zero`, `beth_succ` (deprecated, N03) in `SetTheory/Cardinal/Aleph.lean`; `mk_set`, `cantor`, `mk_le_of_injective`, `mk_le_of_surjective`, `power_le_power_left`, `sum_le_sum` in `SetTheory/Cardinal/Order.lean`; `mk_nat`, `mk_sigma`, `mk_arrow` in `SetTheory/Cardinal/Defs.lean`; `add_le_of_le`, `mul_le_of_le`, `mk_list_le_max` in `SetTheory/Cardinal/Arithmetic.lean`; `mk_le_aleph0` in `SetTheory/Cardinal/Basic.lean`; `continuum_power_aleph0` in `SetTheory/Cardinal/Continuum.lean`; `Cardinal.mk_real` in `Analysis/Real/Cardinality.lean`; `Function.graph_injective` in `Basic/Rel.lean`; `PadicComplex` in `NumberTheory/Padics/Complex.lean` (the completion of `PadicAlgCl p`); `Function.invFun`, `Function.invFun_eq` in `Logic/Function/Basic.lean`; and, for the added unit, `mem_closure_iff_seq_limit`, `tendsto_nhds_unique`, `UniformSpace.Completion.denseRange_coe`, `continuum_le_cardinal_of_nontriviallyNormedField`, `AlgEquiv.lift_trdeg_eq`, `faithfulSMul_iff_algebraMap_injective`, `IsTranscendenceBasis.lift_cardinalMk_eq_max_lift`, `Algebra.IsAlgebraic.cardinalMk_le_max`. Tau Ceti: `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq` and `TauCeti.IsAlgClosed.exists_ringEquiv_extend` (`FieldTheory/IsAlgClosed/Embedding.lean`; the second is for a countable ring, as the README says); `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` (perfect field), `Transcendental.exists_algEquiv_apply_eq_add_one`, `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed` (`FieldTheory/IsAlgClosed/Automorphism.lean`); `TauCeti.IntermediateField.isPurelyInseparable_fixedField_top` (`FieldTheory/Normal/FixedField.lean`); `TauCeti.Padic.cardinalMk_eq_continuum_of_isAlgebraic` (`NumberTheory/Padics/Cardinality.lean`); `PadicComplex.separableSpace` (`NumberTheory/Padics/Complex/Basic.lean`); `TauCeti.mk_le_continuum_of_secondCountableTopology` (`Topology/Bases.lean`). The ten `LinearMap` definitions of 3.8 (`proj`, `single`, `pi`, `id`, `comp`, `prod`, `fst`, `snd`, `inl`, `inr`) are in `Algebra/Module/Pi.lean`, `LinearAlgebra/Pi.lean`, `Algebra/Module/LinearMap/Defs.lean` and `LinearAlgebra/Prod.lean`. All exist with the statements the README gives them. The six names in code font that the README gives this roadmap are the six declarations of the Lean file.

**Sources: the sample (all fifteen sections) and every locator.** Manuscript OAI26TSF, printed pages read from the running heads: Definition 7.5 and §7.3.2 on p. 130, §7.3.3 on p. 131, §10.1.1 on p. 271, Definition 10.4 on p. 273 (the score, the factor 1 + δ with δ = 1/E_15, the table bounding boosted scores, the join), §10.2.1 and Definition 10.8 on p. 277 (fixed levels of the cumulative hierarchy; one scale e_50), Definitions 10.9–10.12 on p. 278, Definition 10.13 with the height inequalities on p. 279 (the factor 1 − e_15⁻¹ on the parts), Theorem 10.14 and the paragraphs after it on p. 280 (Kronecker identities for moderate lists; coordinate matrices; e_16-Lipschitz; Base to Full; the optional scalar hypothesis), p. 281 (five levels; the acyclic diagram of depth Mid; Definition 10.15 and the naming with flatness; colength and stacking), Definition 10.19 on p. 282, Definition 10.20 on p. 283, §10.3 on pp. 290–292 (the local answer function of §7.3.2; the scales e_17, e_13, e_9; the two syntaxes independent of the changes of scale). Every locator is correct, and each supports the sentence it is attached to. Formal library OAI26lib: I read the 24 files the README restates and RankCircuits/EC/Extend.lean. Each definition and statement agrees with its file field by field: `Space` and its 17 rules, `cp`, `ainf` (1.1); `Admits`, `Qualified`, `Book`, `admits`, `Spine` with `space` and `val` at level 6, `dry`, `Line`, `space_line`, `Code`, `covers` (1.2); `Requested`, `Reader` with `honors`, `quote`, `spend`, `fresh`, `Frame` (1.3); `State`, `digest`, `space`, `winning`, `exists_reader` (1.4); the ten fields of `Input` and `j_size`, `g_size`, `d_size`, `d_eq` (2.5); `good_iff`, `needs_empty`, `honored`, `optimistic_on`, `eval_on`, `eval_mono`, `optimistic`, `pessimistic`, `eval_le`, `le_eval`, each for an `Oracle.Eye` (2.6); `Active`, `Reg`, `Map`, `focus`, `pi₀`, `pi_active`, `skeleton`, `many`, `many_base`, `unpack` (3.7); `want`, `eval`, `single`, `tuple`, `diag`, `subtotal`, the `Coherent` instance (3.8); `Projects`, `normOre`, `feeOre`, `feeMap`, `Fine`, `fine_prodOre` (3.9); `Voice`, `joint`, `Valid`, `tap`, `blind`, `stereo`, `beam`, `meter`, `waitCmd`, `Clear`, `clear_of` (3.10); `Schematic`, `IDC`, `legal`, `reindex`, `ite`, `subst` (4.11); `Readout`, the ten fields of `Compiler`, `Catalog`, `Cold`, `Hot`, `Pairing` (4.12); the fifteen fields of `Mill` (5.13); the eleven of `Plant` (5.14); `Zoom`, `high`, `up`, `fold`, `spread`, the thirteen fields of `Chute`, `Yield`, `Delivery` (5.15). None of the 25 files contains `sorry`, an `axiom` or `native_decide`. Stacks, chapter Fields: Tags 09GU (Lemma 10.5), 09GV (Lemma 10.6), 030F (Lemma 26.3), 030M (Lemma 27.3) are those lemmas. Scholze, arXiv:1709.07343v4: Remark 4.3 is on the page whose running head reads 20 and gives the bound λ^ω by Cauchy sequences.

**Adversarial pass.**

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(b), levels | ℕ, ℝ, Set ℝ, List (Fin 1), α = ∅ | #ℕ = ℵ₀ = ℶ_0; #ℝ = 𝔠 = ℶ_1 > ℶ_0; #Set ℝ = 2^𝔠 = ℶ_2 > ℶ_1; #List (Fin 1) = ℵ₀ = max(ℵ₀, 1); List ∅, Set ∅, ∅ → β have 1 element, α → ∅ has 0 for α ≠ ∅ | true; the Checks agree | none |
| 1.1(d), every infinite κ | κ = 1; κ = ℵ₀ | Unit ⊕ Unit has 2 > 1, so "infinite" is needed; #(ℕ → ℕ) = 𝔠 = 2^ℵ₀, the bound is attained | true | none |
| 1.1(c), (f); `hasLevel_padicComplex` | n = 0, n = 1; A_inf | #ℂ_p = 𝔠 > ℶ_0, so n ≥ 1 is needed; 𝔠 = ℶ_1 (`Cardinal.beth_one`); A_inf ⊆ (ℤ → ℂ_p), 𝔠^ℵ₀ = 𝔠, level 1 | true; the bound is one lemma at the pin | C02 |
| `HasLevel.sigma`, `HasLevel.arrow` | universes u ≠ v; β empty; α empty | lift ℶ_n = ℶ_n; (lift #β)^(lift #α) ≤ ℶ_n^ℶ_n = 2^ℶ_n = ℶ_(n+1); values 0 and 1 in the empty cases | true | none |
| 1.2(c), lines | Ω = {0, 1, 2}, parity | fibre map 0, 2 ↦ {0, 2}, 1 ↦ {1}; both reads induce {{0, 2}, {1}} | true | none |
| 1.2(e), codes | table 0 on rendered queries, 1 elsewhere | at a qualified q whose index type is not a Fin n: p(q) = 1, p(render c) = 0 | Invariant is needed, as the Check says | none |
| 1.3(b), caps | empty query; token of volume 0 | d = 0: \|quote\| ≤ 0·M^20 = 0; 0 ≤ spend ≤ Γ³·0 = 0; the supplier has d·M^20 and G³·vol (SimultaneousFeasibilityOfPrices §1.7(b), (f)) | true | none |
| 1.4, existence | levels; world of more than M tickets; two tickets with one screen | slots 6, codes 7, digests 8, sets of digests 9 ≤ 32; auxiliaries of level n give n + 3 ≤ 32 iff n ≤ 29; contract at ∅; only post(pre(post t)) = post t is used | route sound | none |
| 2.5, sizes | A = 1; G = ⊥; d | hypothesis becomes 1 ≺ J; L ≥ J infinite is not ≤ 2^n, so G > ⊥; 1/L ≤ d ≤ 1/J: infinitesimal, not tiny, res d > 0; l ≤ l^32 uses l ≥ 1 | true | none |
| 2.6(b)–(e), evaluation | c = ω.eval f − 1/M; fullness False; −f; ν ≤ M | 1/M < v(G)^(−n) as M ≥ Γ^64 ≥ Γ > v(G)^n; at evaluation at the empty world with the reader 0 on Done-worlds and 1 elsewhere, (b) would read 1 ≤ₐ 0; (b) for −f gives the lower clause; card w ≤ ν ≤ M | true; fullness needed; fitting does not depend on the triple (HyperfiniteLengthCategoriesPartV §1.1(b)) | none |
| 3.7, registers | I empty; I = ℕˢ; pair | volume 0, active; pi₀ = empty shape; vol = v + v′ | true | none |
| 3.8, signature | I = [2], p = {0}; ℕˢ | subtotal_p(x₀, x₁) = x₀, codiag = x₀ + x₁ = eval_1 + subtotal_p; many over ℕˢ is empty, eval_0∘diag = 0 ≠ id for a ≠ 0; the 7 + 8 identities are those of HyperfiniteLengthCategoriesPartIII §1.2(b), one for one | true | none |
| 3.9, bundles | nil; x fine, y not | count 0, cap 0, cost 0; count(prod) − count(x) = count(y), not moderate | true | none |
| 3.10, commands | ℤ/2 named by ℤ; wait(t, −1); indicator of 0 on ℤ/3 | code(1 + 1) = 0 ≠ 2, cast∘code = id; depth 0 − (−1) = 1 > 0; (1, 1) and (1, 2) agree on both indicators (0, 0) and differ on the indicator of n − n′ = 0 (1 against 0) | true; negative controls hold | none |
| 4.11, programs | D = 0; c true everywhere; ⊤ = ⊥ | no t < 0; (f ⊓ ⊤) ⊔ (g ⊓ ⊥) = f; Sub V has one element | true | none |
| 4.12, compilers | Readout of 0; hot budget | r = 0 has evaluation 0 everywhere; conversely res x = 0 for x =ₐ 0, so W(i, 0); Fast(d) gives Fast(0), then Fast(e) for e ≥ 0 | true | none |
| 5.13, mill | constant mean; empty register; U = ⊥ | res\|Ω\|·c/res\|Ω\| = c with res\|Ω\| > 0; dim U ≤ res 0 = 0, so U = ⊥; (vi) reads val(−2·lip·ask) ≤ₐ S; δ = res(1/l) > 0 against the gauge's δ ≥ 0 | consistent | none |
| 5.14, plant | t = 0; d = 0; stereo(0, 0) | dim red − dim mute(0) = 0 and meter(p, x, 0) = 0 (starts 0 and test 0 give d = 0 in 1.3(b)); pull(red, 0, mute) = red ⊓ mute = mute by ρ_0 = id; red(zone x × zone y) = red × red (RestrictionSpacesOfStations §5.18(c)) | consistent | none |
| 5.15, zooms and chutes | G′ = G; G′ < G | up, fold, drop are identities and every clause of a chute holds; v(G) is not moderate at G′, and N = ⌈v(G)/m⌉ gives v(G) ≤ N·m < v(G) + m | true | none |
| DeligneWeightsAndPurity §0.20(v) | ℚ ⊂ ℝ; indiscrete space; D = ∅ | 𝔠 = ℵ₀^ℵ₀; more than 𝔠 points against 1^ℵ₀ = 1; 0 ≤ 0 | true; Hausdorff needed | none |
| §0.20(vi) | ℚ̄ and the closure of ℚ(x); K = ℚ, L = M = ℂ | both ℵ₀, degrees 0 and 1: κ > max(#K, ℵ₀) is needed; both degrees 𝔠 | true | none |
| §0.20(vii) | characteristic 0; k = 𝔽_p(t); z transcendental | q = 1, fixed field k; t^(1/p) is fixed and not in k; z ↦ z + 1 | true | none |

**Supplier citations of every `*Needs:*` line.** HyperfiniteLengthCategories and its Parts II, III and V are read as the designs accepted on the board (`packages/<Name>/design/README.md`); RestrictionSpacesOfStations as its accepted package (`packages/RestrictionSpacesOfStations/README.md` at board commit ad1d2bc75); SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV at the heads of the pull requests that add them; DeligneWeightsAndPurity on main. All are earlier in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories §1.1 | yes | yes | (a) Alphabet_0 = ℕ, Alphabet_(n+1) = subsets; accepted design |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | yes | yes | A_inf = W(ℂ_p), a set of maps ℤ → ℂ_p, ghost_j(x) = x(j); open pull request |
| 1.1 | DeligneWeightsAndPurity §0.5 | yes | yes | on main: (iii) #ℚ_ℓ = #ℚ̄_ℓ = 𝔠; used only through §0.20 |
| 1.1 | DeligneWeightsAndPurity Layer DWP.0 (its section on cardinalities) | yes | yes | the unit this package adds as §0.20; clause (v) gives #ℂ_p = 𝔠; see C01 |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | yes | yes | ports, reads, tests, pull-back, retime, shift, determines, Can, ≤; open pull request |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | bounded by d, shifted, additive tests; clause (o); open pull request |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | grids, shapes, vol, contexts, clocks, queries, tables (no law), ent, catalogs; open pull request |
| 1.2 | SimultaneousFeasibilityOfPrices §1.3 | yes | yes | (a) reindexings, (b) the two clauses of Invariant; open pull request |
| 1.3 | SimultaneousFeasibilityOfPrices §1.2 | yes | yes | tokens, forks, token catalog, offer; open pull request |
| 1.3 | SimultaneousFeasibilityOfPrices §1.5 | yes | yes | (a) J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M, 1 ≤ B ≤ l, disc = 1/l; open pull request |
| 1.3 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes | (a) rolls (nonempty), (b) coupons and ask, (c) palettes with rate, cost, accept; open pull request |
| 1.3 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | (b) Blanket: d·M^20; (c) Prices; (f) Cap: G^3·vol; (g) joints; (h) tickets, Holds, contract; open pull request |
| 1.3 | HyperfiniteLengthCategoriesPartV §1.1 | yes | yes | (a) tickets in Alphabet_32, worlds, readers; (c) parameter triples, width; (d) singletons fit; accepted design |
| 1.4 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | grids, shapes, vol, contexts, clocks, queries, tables (no law), ent, catalogs; open pull request |
| 1.4 | SimultaneousFeasibilityOfPrices §1.2 | yes | yes | tokens, forks, token catalog, offer; open pull request |
| 1.4 | SimultaneousFeasibilityOfPrices §1.4 | yes | yes | blocks, bundles with x.ctx and x.l, (c) prices from a table; open pull request |
| 1.4 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes | (a) rolls (nonempty), (b) coupons and ask, (c) palettes with rate, cost, accept; open pull request |
| 1.4 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | (b) Blanket: d·M^20; (c) Prices; (f) Cap: G^3·vol; (g) joints; (h) tickets, Holds, contract; open pull request |
| 1.4 | HyperfiniteLengthCategoriesPartV §1.1 | yes | yes | (a) tickets in Alphabet_32, worlds, readers; (c) parameter triples, width; (d) singletons fit; accepted design |
| 2.5 | SimultaneousFeasibilityOfPrices §1.5 | yes | yes | (a) J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M, 1 ≤ B ≤ l, disc = 1/l; open pull request |
| 2.5 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes | (a) rolls (nonempty), (b) coupons and ask, (c) palettes with rate, cost, accept; open pull request |
| 2.5 | HyperfiniteLengthCategories §2.4 | yes | yes | (c) internal types, standard internal type; accepted design |
| 2.5 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer and the quotation ★; accepted design |
| 2.5 | HyperfiniteLengthCategories §3.8 | yes | yes | (b) testable types; probes are the testable types of level 3; accepted design |
| 2.5 | HyperfiniteLengthCategoriesPartII §1.1 | yes | yes | ≼_g, ≺_g (failure of the converse), ≤ₐ_g, =ₐ_g, (b) laws; accepted design |
| 2.5 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | (b) scales, v(G), ⊥; (c) order; (d) moderate and tiny, closure, G ≤ G′; accepted design |
| 2.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (a) light sets, small at G′ ≥ G; (b) Σ and hsum =ₐ val Σ; (d) res(card) > 0; accepted design |
| 2.5 | HyperfiniteLengthCategoriesPartV §1.1 | yes | yes | (a) tickets in Alphabet_32, worlds, readers; (c) parameter triples, width; (d) singletons fit; accepted design |
| 2.5 | HyperfiniteLengthCategoriesPartV §1.2 | yes | yes | (a) observers with a fullness, (b) near, (d) ready; accepted design |
| 2.6 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | (b) Blanket: d·M^20; (c) Prices; (f) Cap: G^3·vol; (g) joints; (h) tickets, Holds, contract; open pull request |
| 2.6 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer and the quotation ★; accepted design |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.1 | yes | yes | ≼_g, ≺_g (failure of the converse), ≤ₐ_g, =ₐ_g, (b) laws; accepted design |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | (b) scales, v(G), ⊥; (c) order; (d) moderate and tiny, closure, G ≤ G′; accepted design |
| 2.6 | HyperfiniteLengthCategoriesPartV §1.1 | yes | yes | (a) tickets in Alphabet_32, worlds, readers; (c) parameter triples, width; (d) singletons fit; accepted design |
| 2.6 | HyperfiniteLengthCategoriesPartV §1.2 | yes | yes | (a) observers with a fullness, (b) near, (d) ready; accepted design |
| 2.6 | HyperfiniteLengthCategoriesPartV §1.4 | yes | yes | (b) linearity, (c) bounded readers, (d) monotonicity along Good(t, w) when full holds; accepted design |
| 3.7 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | grids, shapes, vol, contexts, clocks, queries, tables (no law), ent, catalogs; open pull request |
| 3.7 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer and the quotation ★; accepted design |
| 3.7 | HyperfiniteLengthCategories §3.6 | yes | yes | internal maps, predicates, finiteness, (d) Dyn and box; accepted design |
| 3.7 | HyperfiniteLengthCategories §4.11 | yes | yes | closure rules, (a) ★ preserves plots; accepted design |
| 3.7 | HyperfiniteLengthCategories §4.12 | yes | yes | (a) packing, (b) packs of plots, (c) sections; accepted design |
| 3.7 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | (b) scales, v(G), ⊥; (c) order; (d) moderate and tiny, closure, G ≤ G′; accepted design |
| 3.7 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | (a) R_G, val moderate; (b) res and its laws; accepted design |
| 3.7 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | (b) lifts; (d) small types are internally finite and testable; accepted design |
| 3.7 | HyperfiniteLengthCategoriesPartII §4.10 | yes | yes | hsum_s f = ∫ f d count(s); accepted design |
| 3.7 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (a) light sets, small at G′ ≥ G; (b) Σ and hsum =ₐ val Σ; (d) res(card) > 0; accepted design |
| 3.8 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer and the quotation ★; accepted design |
| 3.8 | HyperfiniteLengthCategories §3.6 | yes | yes | internal maps, predicates, finiteness, (d) Dyn and box; accepted design |
| 3.8 | HyperfiniteLengthCategories §4.9 | yes | yes | spaces, laws, plots, legal elements, (c) constructions; accepted design |
| 3.8 | HyperfiniteLengthCategories §4.10 | yes | yes | (a) every internal type has the law box and is all-legal; accepted design |
| 3.8 | HyperfiniteLengthCategories §4.11 | yes | yes | closure rules, (a) ★ preserves plots; accepted design |
| 3.8 | HyperfiniteLengthCategories §4.12 | yes | yes | (a) packing, (b) packs of plots, (c) sections; accepted design |
| 3.8 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | (b) lifts; (d) small types are internally finite and testable; accepted design |
| 3.8 | HyperfiniteLengthCategoriesPartIII §1.2 | yes | yes | (a) knobs, (b) the 7 + 8 coherence identities, (c) signature at G; accepted design |
| 3.9 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | grids, shapes, vol, contexts, clocks, queries, tables (no law), ent, catalogs; open pull request |
| 3.9 | SimultaneousFeasibilityOfPrices §1.4 | yes | yes | blocks, bundles with x.ctx and x.l, (c) prices from a table; open pull request |
| 3.9 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes | (a) rolls (nonempty), (b) coupons and ask, (c) palettes with rate, cost, accept; open pull request |
| 3.9 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer and the quotation ★; accepted design |
| 3.9 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | (b) scales, v(G), ⊥; (c) order; (d) moderate and tiny, closure, G ≤ G′; accepted design |
| 3.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes | ports, reads, tests, pull-back, retime, shift, determines, Can, ≤; open pull request |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | bounded by d, shifted, additive tests; clause (o); open pull request |
| 3.10 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer and the quotation ★; accepted design |
| 3.10 | HyperfiniteLengthCategoriesPartV §1.4 | yes | yes | (b) linearity, (c) bounded readers, (d) monotonicity along Good(t, w) when full holds; accepted design |
| 4.11 | HyperfiniteLengthCategories §3.8 | yes | yes | (b) testable types; probes are the testable types of level 3; accepted design |
| 4.11 | HyperfiniteLengthCategories §4.11 | yes | yes | closure rules, (a) ★ preserves plots; accepted design |
| 4.11 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | (b) lifts; (d) small types are internally finite and testable; accepted design |
| 4.11 | HyperfiniteLengthCategoriesPartIII §2.4 | yes | yes | length categories: zones, image, ker, ×, axiom (L); accepted design |
| 4.11 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | (a) objects, (b) Sub V with ⊥ = den, ⊤ = num, (c) dim; accepted design |
| 4.11 | HyperfiniteLengthCategoriesPartIII §4.16 | yes | yes | (d) joins ⋁ over small index types; accepted design |
| 4.12 | HyperfiniteLengthCategories §3.6 | yes | yes | internal maps, predicates, finiteness, (d) Dyn and box; accepted design |
| 4.12 | HyperfiniteLengthCategories §3.8 | yes | yes | (b) testable types; probes are the testable types of level 3; accepted design |
| 4.12 | HyperfiniteLengthCategories §4.9 | yes | yes | spaces, laws, plots, legal elements, (c) constructions; accepted design |
| 4.12 | HyperfiniteLengthCategoriesPartII §1.1 | yes | yes | ≼_g, ≺_g (failure of the converse), ≤ₐ_g, =ₐ_g, (b) laws; accepted design |
| 4.12 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | (b) scales, v(G), ⊥; (c) order; (d) moderate and tiny, closure, G ≤ G′; accepted design |
| 4.12 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | (a) R_G, val moderate; (b) res and its laws; accepted design |
| 4.12 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | (b) lifts; (d) small types are internally finite and testable; accepted design |
| 4.12 | HyperfiniteLengthCategoriesPartIII §2.4 | yes | yes | length categories: zones, image, ker, ×, axiom (L); accepted design |
| 4.12 | HyperfiniteLengthCategoriesPartIII §4.15 | yes | yes | (a) product zones ΠU; accepted design |
| 4.12 | HyperfiniteLengthCategoriesPartV §1.1 | yes | yes | (a) tickets in Alphabet_32, worlds, readers; (c) parameter triples, width; (d) singletons fit; accepted design |
| 4.12 | HyperfiniteLengthCategoriesPartV §1.2 | yes | yes | (a) observers with a fullness, (b) near, (d) ready; accepted design |
| 4.12 | HyperfiniteLengthCategoriesPartV §1.3 | yes | yes | (d) the master oracle, an observer with fullness ready; accepted design |
| 4.12 | HyperfiniteLengthCategoriesPartV §3.11 | yes | yes | (b) boxed families; accepted design |
| 4.12 | RestrictionSpacesOfStations §2.8 | yes | yes | (a) rolling actions, push, pull, ρ_t = id for t ≤ 0; accepted package on the board |
| 5.13 | RestrictionSpacesOfStations §5.17 | yes | yes | (a) reduction data, (b) gauges with δ, lip, ht and the grading with rebate; accepted package on the board |
| 5.13 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes | (a) rolls (nonempty), (b) coupons and ask, (c) palettes with rate, cost, accept; open pull request |
| 5.13 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | (a) R_G, val moderate; (b) res and its laws; accepted design |
| 5.13 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (a) light sets, small at G′ ≥ G; (b) Σ and hsum =ₐ val Σ; (d) res(card) > 0; accepted design |
| 5.13 | HyperfiniteLengthCategoriesPartIII §2.6 | yes | yes | lattice of zones, (e) dim legal; accepted design |
| 5.13 | HyperfiniteLengthCategoriesPartIII §2.7 | yes | yes | (b) dim U = 0 iff U = ⊥; accepted design |
| 5.13 | HyperfiniteLengthCategoriesPartV §1.3 | yes | yes | (d) the master oracle, an observer with fullness ready; accepted design |
| 5.14 | RestrictionSpacesOfStations §2.8 | yes | yes | (a) rolling actions, push, pull, ρ_t = id for t ≤ 0; accepted package on the board |
| 5.14 | RestrictionSpacesOfStations §5.17 | yes | yes | (a) reduction data, (b) gauges with δ, lip, ht and the grading with rebate; accepted package on the board |
| 5.14 | HyperfiniteLengthCategoriesPartIII §2.4 | yes | yes | length categories: zones, image, ker, ×, axiom (L); accepted design |
| 5.14 | HyperfiniteLengthCategoriesPartIII §2.6 | yes | yes | lattice of zones, (e) dim legal; accepted design |
| 5.15 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | (b) scales, v(G), ⊥; (c) order; (d) moderate and tiny, closure, G ≤ G′; accepted design |
| 5.15 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | (b) lifts; (d) small types are internally finite and testable; accepted design |
| 5.15 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (a) light sets, small at G′ ≥ G; (b) Σ and hsum =ₐ val Σ; (d) res(card) > 0; accepted design |
| 5.15 | HyperfiniteLengthCategoriesPartIII §2.4 | yes | yes | length categories: zones, image, ker, ×, axiom (L); accepted design |
| 5.15 | HyperfiniteLengthCategoriesPartIII §2.6 | yes | yes | lattice of zones, (e) dim legal; accepted design |
| 5.15 | HyperfiniteLengthCategoriesPartIII §4.15 | yes | yes | (a) product zones ΠU; accepted design |

The sections cited in prose only were opened too: HyperfiniteLengthCategories §4.13(c) and its Check on the predicate "standard"; HyperfiniteLengthCategoriesPartIII Conventions and §1.3; HyperfiniteLengthCategoriesPartV §1.2, Checks; SimultaneousFeasibilityOfPrices §§1.3(c) and 4.14; PressureLawsAndTaggedPackets §1.1; RestrictionSpacesOfStations §§3.12, 5.18(c), 5.19(a); BooleanCircuitsAndBitArithmetic Conventions ("Selectors") and §§1.2, 1.3, 3.4; PerfectoidSpaces §P6.2; BelyiMaps §10.5. Each exists and says what the README says of it.

**The supplier addition** (`additions.json`, `additions/dwp-cardinality-embeddings-fixed-fields.md`). The unit is a heading of the level and form of the supplier's last unit (`### 0.19. …`), with the next free id 0.20 of Layer DWP.0; it has a statement, a route, Checks, a needs line in the supplier's linked form and a source line, and no record line and no gap. It is general (a first-countable Hausdorff space; an integral domain; any subfield), belongs beside §0.5, and is not stated elsewhere: the pinned Tau Ceti has the existence half of (vi) and its cardinal clause for a countable ring only, and (vii) over a perfect field only; neither pinned library states the bound #Y ≤ (#D)^ℵ₀ (Mathlib's `IsClosed.two_pow_mk_le_two_pow_mk_dense` bounds a closed discrete subset of a normal space, another statement); PerfectoidSpaces §P6.2 and BelyiMaps §10.5 state special cases, as the README's scope section says. Its three clauses follow from what its route cites (table above). The plan's one planned addition has its record.

**Dependency check.** `depcheck: 137 roadmaps, 682 edges, 0 problem(s)`: no UPWARD or CYCLE line.

**Section check.** `sections: 0 finding(s) against dde383d0208e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; it read the citations of PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIV and SimultaneousFeasibilityOfPrices against the heads of the pull requests that add them.

**Duplication and ownership.** No roadmap on main or in an open pull request, and neither pinned library, declares a level of cardinality by beth numbers, a price reader, an input, a register signature, a compiler in this sense, or a mill, plant, yield, chute or delivery. No other open pull request changes this roadmap, drops an id it cites, or adds the id 0.20 to DeligneWeightsAndPurity. `TauCetiRoadmap.GlobalAndLocalRegisters.HasLevel` and the five theorem names are declared by no other roadmap. The consumers the README names (GlobalAndLocalRegistersPartII to PartV, SimultaneousNearMinimizers, InterpolationAtRetainedPlaces, VerticalFluxReduction, ExtractionOfGaussianFlags, RestrictionToSynchronizedIntervals, EllipticCurveEnvironments, LocalDifferentsThroughEmbeddings, TateShafarevichFiniteness) are folders on the board; SimultaneousNearMinimizers' filed text does state ready as its result and cites 1.1(a)–(b).

Overlap check: read SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV, PressureLawsAndTaggedPacketsPartIV (no roadmap on main is close, and none is close by results or headings); nothing shared: shapes, tables, palettes and the contract are SimultaneousFeasibilityOfPrices', the order on tests PressureLawsAndTaggedPacketsPartIV's, and this roadmap cites both.

Downstream use: the delivery class (5.15(d), the filed headline, used by GlobalAndLocalRegistersPartII, PartIV and PartV), 9 clauses: input → 2.5; gauge at G for the labels, marks, depth res D and sig(z) → RestrictionSpacesOfStations §5.17(b) with 3.8; mill fields → 5.13 with 3.9, 4.11, SimultaneousFeasibilityOfPrices §1.6(b), HyperfiniteLengthCategoriesPartII §4.12; clearness, namings, commands, metered price → 3.10; observation zones and their laws → 5.14 with RestrictionSpacesOfStations §2.8(a); compiler pairing with A that of z → 4.12(f), 5.15(a); zoom and high input → 5.15(b); chute → 5.15(c); "for every input and every zoom" → 5.15(d). In Lean: not statable, as the docstring says; no carrier is at the pins.

Downstream use: existence of price readers (1.4, used by GlobalAndLocalRegistersPartV), 6 clauses: palette with countably many keys → SimultaneousFeasibilityOfPrices §§1.1(e), 1.6(c); auxiliaries of level 6 → 1.1; extra → SimultaneousFeasibilityOfPrices §1.7(a); book with spines → 1.2(d); the contract → SimultaneousFeasibilityOfPrices §1.7(h); price reader → 1.3(a).

Downstream use: evaluation against good worlds (2.6(d)–(e), used by InterpolationAtRetainedPlaces and GlobalAndLocalRegistersPartIII), 6 clauses: input → 2.5; parameter triple with ν ≤ M → HyperfiniteLengthCategoriesPartV §1.1(c); observer with a fullness that holds → HyperfiniteLengthCategoriesPartV §1.2(a); bounded internal reader → HyperfiniteLengthCategoriesPartV §1.4(c); good world → 1.3(c), 2.6; ≤ₐ at v(G) → HyperfiniteLengthCategoriesPartII §1.1.

**Completeness and form.** Every section has a `*Needs:*` line, a status and locators; every layer has Examples and Dependencies; the 51 Checks (15 blocks) are true (those with a computation are in the table) and each could fail for a named wrong variant. The README has no LaTeX delimiter, no pull-request number, no machine path and no process narrative; `metadata.toml` has `core = true` under `math.NT`; `sources.toml` records the four cited works and no local path. The first two sentences of the Summary name the three end goals with the roadmaps that state them and the chain through GlobalAndLocalRegistersPartV, as the filed text gives them.

**Organisation.** The five layers are those of the filed text. The dependency lines force the order within Layers 1 to 3 and 5 (1.2 needs 1.1; 1.3 needs 1.2; 1.4 needs 1.1–1.3; 2.5 needs 1.3; 2.6 needs 2.5; 3.7 needs 2.5; 3.8 and 3.9 need 3.7; 3.10 needs 2.6 and 3.9; 5.13 needs 3.8, 3.9 and 4.11; 5.14 needs 3.10 and 5.13; 5.15 needs 4.12 and 5.14); Layer 4 needs no earlier layer and stands where the filed text puts it. No layer is named after a source, and the README does not say it follows one.

Filed text: 16 sections compared, with the scope paragraph, the conventions and the list of what is owned elsewhere (board issue 41566); departures: none. §§1–15 are carried as 1.1–5.15 with their statuses, statements, routes and Checks; §16 is "Relation to the manuscript" with its six differences; the headline of §15 is carried as the citation of GlobalAndLocalRegistersPartV; the family's short citations follow the cited texts to their present section numbers through the table of the Conventions; the addition the filed §1 asks of DeligneWeightsAndPurity §0.5 is the unit §0.20, whose clauses keep the labels (v)–(vii), with (v) widened from metric spaces to first-countable Hausdorff spaces and the metric case kept. Beyond the filed text, each true and sourced as checked above: 1.1(d), (e), (f); 2.6(e); the Checks; the translation table; the Lean file.

Source independence: 27 passages compared with 4 sources (14 with OAI26TSF, 8 definitions with OAI26lib, 4 with Stacks, 1 with ECD), none shared beyond runs of five words that the mathematics forces ("additive on short exact sequences"); largest share OAI26lib, named on 15 of the 15 locator lines with its declarations (OAI26TSF on 13 of them); contents compared with the file list of OAI26lib, which has no table of contents, and with OAI26TSF §§10.1–10.3: independent (the manuscript's Definition 10.10 precedes its registers' laws and is Layer 4 here; its Definition 10.4 of §10.1 is 5.13).

Research link: the README's motivation and OAI26TSF §§10.1–10.3: the delivery class is the formal counterpart of Theorem 10.14 of OpenAI's 2026 manuscript on Tate–Shafarevich groups, used in one step of that collection's formal proofs on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance and fit: OAI26TSF and OAI26lib (openai/math, read at commit 25d68c0, unrefereed) carry every headline. Field: mathematics. No author of a source matches the package's author. Lowest rung: cardinal arithmetic on Mathlib.

## Not verifiable

- That the construction of a delivery (EllipticRank/FQ/Finish.lean) and the proof of ready (EllipticRank/Particle/Ready.lean) are closed terms: the README only locates these two files and states nothing from them; I did not read them.
- The clause-by-clause uses listed under "Downstream consumers" for InterpolationAtRetainedPlaces, VerticalFluxReduction, ExtractionOfGaussianFlags and RestrictionToSynchronizedIntervals: those roadmaps are filed targets on the board with no accepted text yet; I checked that the folders exist and read SimultaneousNearMinimizers' filed text only.
- HyperfiniteLengthCategories and its Parts II, III and V have no package yet: their sections were checked against the accepted designs, whose ids the packages may still change.

## Source issues

- none

## For the human reviewers

- **Licence.** The five theorems of `packages/GlobalAndLocalRegisters/Suggested.lean` restate, under other names and with `ℶ_n` for `#(Alphabet n)`, `Space.sigma`, `Space.list`, `Space.set`, `Space.arrow` and `Space.cp` of openai/math, lean/OAI/NumberTheory/EllipticRank/FQ (Apache-2.0; the files carry no copyright line).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2612155f6d7a36491157aa2e48b5895d2f8e9cdb", "job": "REV-PKG-GlobalAndLocalRegisters", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
