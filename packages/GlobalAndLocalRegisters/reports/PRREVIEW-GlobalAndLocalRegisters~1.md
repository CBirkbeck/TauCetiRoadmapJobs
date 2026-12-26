# Review of GlobalAndLocalRegisters (pull request #9167 at 53ac7d2)
**Verdict:** accepted

**Summary.** Accepted, with no findings. I checked the fifteen sampled sections, the four headline theorems and the supplier addition DeligneWeightsAndPurity §0.20 against the OpenAI library at 25d68c0, the manuscript at its printed pages, ECD and the Stacks project, the supplier sections and computed instances, and all of them hold. The four Lean statements elaborate and say what 1.1(b) and 1.1(d) say. There is one small correction: the description calls everything off main and outside its merge-order list a consumer, but the four HyperfiniteLengthCategories parts are suppliers that carry 79 of the 122 cross-roadmap *Needs:* items. There are two format notes. One question is left for the human reviewers: the merge order relative to those four suppliers, which exist only as accepted designs on the board.

## C01 — The description presents the four HyperfiniteLengthCategories parts as non-prerequisites

The dependency paragraph of the description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite". Its merge-order list names only open pull requests. HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartV are none of these, yet they are suppliers: they carry 79 of the 122 cross-roadmap items on the *Needs:* lines, in every section except 1.2. A reader who approves from the description would not learn that most of Layers 2–5 rest on four roadmaps that are not yet in the repository. Nor would they learn that the validation line's "0 problem(s)" is reached without those citations being read. The same paragraph also says "new sections" for what is one section, §0.20.

Suggested wording: "It also rests on HyperfiniteLengthCategories and its Parts II, III and V, cited by section; they have no pull request yet and must reach main first. Supplier addition: DeligneWeightsAndPurity §0.20, at the end of its Layer DWP.0."

## N01 — The HyperfiniteLengthCategories citations carry no section sign

The *Needs:* lines and Dependencies paragraphs cite the four HyperfiniteLengthCategories parts without a section sign (`HyperfiniteLengthCategoriesPartIII 2.4`). Every other supplier on those lines carries one (`SimultaneousFeasibilityOfPrices §§1.5 and 1.6`). I ran the content repository's citation parser on this README. Today it reads none of these items as citations, because no roadmap of that name is in the tree. On a copy where the cited roadmap is in the tree, it reads a bare id after the name as that roadmap's section, even where this roadmap has a section with the same number (`DeligneWeightsAndPurity 1.1` came out as DeligneWeightsAndPurity §1.1). So no edge will be misattributed. The fix: write `§` before these ids once those roadmaps can be read from the repository. A sentence in the Conventions would tell readers why these four citations differ from the rest.

## N02 — The DeligneWeightsAndPurity addition adds no References or Downstream consumers entry

§0.20 cites ECD and the Stacks project inline, in full. The supplier's References list has no entry for either, and its Downstream consumers paragraph does not name GlobalAndLocalRegisters. One entry in each would let a reader of DeligneWeightsAndPurity find the new sources and the roadmap that uses the section.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(c), (e), (f) levels (headline) | ℝ, Set ℝ, ℕ → ℝ, List (Fin 1), A_inf | #ℝ = 2^ℵ₀ > ℵ₀; #Set ℝ = 2^𝔠 > 𝔠; 𝔠^ℵ₀ = 𝔠 = ℶ_1; #List(Fin 1) = ℵ₀; A_inf ⊆ (ℤ → ℂ_p), so 𝔠 | true | none |
| 1.1(d), the two Lean statements | κ = 2 with Fin 2 index and fibres; κ = 3 for maps | #Σ = 4 > 2; #(Fin 3 → Fin 3) = 27 > 2³ = 8, so ℵ₀ ≤ κ is needed; with it κ·κ = κ and κ^κ = 2^κ | true; the hypothesis is needed | none |
| 1.1(c), ℂ_p has level 1 (headline) | every prime p | #ℂ_p ≤ 𝔠 by Tau Ceti's second-countable bound (one line, elaborated), ≥ 𝔠 for complete nontrivially normed fields | true | none |
| 1.2 reads, lines, codes | Ω = {0, 1, 2} with the parity map; a book that is false everywhere | fibre map: 0, 2 ↦ {0, 2} and 1 ↦ {1}; ex(d, fibres) and ex(d, f) are each ≤ the other; lines ≤ ℶ_6; codes ≤ ℶ_7 | true; = Narrow.lean | none |
| 1.3 caps, requested tickets | the empty query; a volume-0 token; add(j) | d = 0 gives abs(quote) ≤ 0·M²⁰ = 0; 0 ≤ spend ≤ Γ³·0; requested iff every block is qualified (Frame.lean) | true | none |
| 1.4 price readers exist (headline) | auxiliaries of level n; card w > M | codes at level 7, digests at 8 (𝔠^ℶ_7 = ℶ_8), sets of digests at 9 ≤ 32; n + 3 ≤ 32 iff n ≤ 29; the contract at ∅ | true; = exists_reader | none |
| 2.5 inputs | A = 1; Γ ∈ {0, 1}; J ≼ 1 | 1 ≺ J is then the hypothesis; J ≼ 1 ≤ A gives J ≼ A, a contradiction; l ≥ J > 1 gives l ≤ l³² ≤ L | true | none |
| 2.6 evaluation, (a)–(e) (headline) | c = ω.eval f − 1/M; the blank-world observer; ν ≤ M | 1/M < v(G)^(−n) as M ≥ Γ > v(G)^n; with fullness False, the 0/1 reader makes (b) read 1 ≤ₐ 0; card w ≤ ν ≤ M | true; fullness is needed | none |
| 3.7 registers | I = ∅, I = ℕˢ | pi₀ over ∅ has volume 0 and is active; over ℕˢ it is the empty shape; vol pi₀ = hsum =ₐ val Σ res, which is moderate | true | none |
| 3.8 register signature (headline) | I = [2] with p = {0}; ℕˢ | subtotal_p = x₀ and codiag = x₀ + x₁ = eval₁ + subtotal_p; the wrong rule gives codiag = 0; over ℕˢ eval₀∘diag = 0 ≠ id | true; the 15 identities are those of HyperfiniteLengthCategoriesPartIII §1.2(b) | none |
| 3.9 bundles | nil; single k; x fine and y not | count 0 and cap 0; cap(single k) = rate(key k); count(y) = count(prod) − count(x) is not moderate | true | none |
| 3.10 namings, commands | ℤ/2 named by ℤ; wait(ex(0, id), −1); indicator on ℤ/3 | code(1+1) = 0 ≠ 2; the read moves to depth 1 > 0; f(1) = f(2) = 0 but f(1−1) = 1 and f(1−2) = 0 | true | none |
| 4.11 programs, depth completeness | c ≡ true or false; D = 0; ⊤ = ⊥; c = "p is standard" | (f⊓⊤)⊔(g⊓⊥) = f, otherwise g; y constant; Sub V a singleton; overspill on [horizonN] rules out legality | true | none |
| 4.12 compilers | readout of f ≡ 0; hot budgets | Readout(0, W) iff W(i, 0) for all i; Fast(d) gives Fast(0), then Fast(e) for e ≥ 0; every field matches Compiler.lean | true | none |
| 5.13 mill | the mean of a constant; the empty register; U = ⊥ | mean c = res(card Ω)·c/res(card Ω) = c with res(card Ω) > 0; dim U ≤ res 0 forces U = ⊥; cash reads val(−2·lip·y) ≤ₐ S | true; = Mill.lean | none |
| 5.14 plant | t = 0; wait with d = 0; stereo(0, 0) | mute(0) = red(zone x) and meter =ₐ 0 at good worlds; pull(U, 0, V) = U ⊓ V = mute; red(U × V) = red U × red V | true; = Plant.lean | none |
| 5.15 zooms, chutes, deliveries | G′ = G; G′ < G with a colour of mass m; no inputs | drop = id is a chute; N = ⌈v(G)/m⌉ gives v(G) ≤ Nm < v(G) + m, moderate at G but not at G′; delivery vacuous | true; = Chute.lean, Delivery.lean | none |
| DWP §0.20(v) | ℚ ⊂ ℝ; indiscrete Y with #Y > 𝔠; D = ∅ | 𝔠 = ℵ₀^ℵ₀; 1^ℵ₀ = 1 < #Y, so Hausdorff is needed; Y = ∅ gives 0 ≤ 0^ℵ₀ = 0 | true | none |
| DWP §0.20(vi)–(vii) | K = ℚ, L = ℚ̄, M = closure of ℚ(x); k = 𝔽_p(t) | transcendence degrees 0 and 1, and κ = ℵ₀ is not > ℵ₀; t^(1/p) is fixed and ∉ k; in characteristic 0, q = 1 | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 1.1 | accepted board design | yes | (a) Alphabet_0 = ℕ, Alphabet_(n+1) = sets of subsets |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | open head 4300cfd | yes | A_inf = W(ℂ_p), a set of maps ℤ → ℂ_p |
| 1.1 | DeligneWeightsAndPurity §§0.5 and 0.20 | this head | yes | (iii) #ℚ̄_ℓ = 𝔠; (v) #ℂ_p = 𝔠 |
| 1.2, 3.10 | PressureLawsAndTaggedPackets §1.6 | open head 4300cfd | yes | reads, tests, pull-back, determines, ≤, T ≤ S + T |
| 1.2, 3.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head 9924448 | yes | (o): transitivity, the sum rule, ex ≤ T iff T determines f; additive tests |
| 1.2 | SimultaneousFeasibilityOfPrices §§1.1 and 1.3 | open head a3ca37f | yes | contexts, queries, tables; reindexings, Invariant |
| 1.3, 1.4 | SimultaneousFeasibilityOfPrices §§1.1, 1.2, 1.4–1.7 (§1.3 Check) | open head a3ca37f | yes | Blanket d·M²⁰; Cap G³·vol; tickets, Holds, the contract over at most M tickets |
| 1.3, 1.4 | HyperfiniteLengthCategoriesPartV 1.1 | accepted board design | yes | tickets in Alphabet_32, worlds, readers |
| 2.5 | SimultaneousFeasibilityOfPrices §§1.1, 1.5 and 1.6 | open head a3ca37f | yes | J ≤ l, l³² ≤ L, G⁶⁴ ≤ M, 1 ≤ B ≤ l, disc = 1/l |
| 2.5 | HyperfiniteLengthCategories 2.4, 2.5, 3.8 | accepted board design | yes | αˢ, transfer, testable types |
| 2.5, 2.6 | HyperfiniteLengthCategoriesPartII 1.1, 1.2 (4.12 for 2.5) | accepted board design | yes | ≼, ≺, ≤ₐ laws; scales, moderate and tiny; light sets |
| 2.5, 2.6 | HyperfiniteLengthCategoriesPartV 1.1, 1.2 (1.4 for 2.6) | accepted board design | yes | width; fullness, ready; monotonicity along Good when the fullness holds |
| 2.6 | SimultaneousFeasibilityOfPrices §1.7 (§1.5 Check) | open head a3ca37f | yes | Prices, the menu ticket, Holds; l ≤ L ≤ G ≤ M |
| 2.6, 3.9, 3.10 | HyperfiniteLengthCategories 2.5 | accepted board design | yes | transfer |
| 3.7 | HyperfiniteLengthCategories 2.5, 3.6, 3.8, 4.11, 4.12 | accepted board design | yes | packing, closure rules, testable types |
| 3.7 | HyperfiniteLengthCategoriesPartII 1.2, 2.6, 2.7, 4.10, 4.12 | accepted board design | yes | val is moderate; small types are testable; hsum =ₐ val Σ |
| 3.7, 3.8, 5.15 (Check) | SimultaneousFeasibilityOfPrices §1.1 | open head a3ca37f | yes | vol additive on products; masses ≥ 0; modulus > 1 |
| 3.8 | HyperfiniteLengthCategories 2.5, 3.6, 4.9, 4.10, 4.11, 4.12 | accepted board design | yes | laws, box, legality |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartIII 1.2 | accepted board design | yes | knobs, coherence (7 + 8 identities), signature at G |
| 3.9 | SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.6; HyperfiniteLengthCategoriesPartII 1.2 | head; design | yes | bundles, rate, cost; moderate elements closed under sums |
| 3.10 | SimultaneousFeasibilityOfPrices §§1.1 and 1.4; HyperfiniteLengthCategoriesPartV 1.4 | head; design | yes | bundles and contexts; bounded readers |
| 4.11 | HyperfiniteLengthCategories 3.8, 4.11, 4.13 (Check) | accepted board design | yes | overspill (c); "standard" is not legal (Checks) |
| 4.11 | HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartIII 2.4, 3.9, 4.16, 2.6 (Check) | accepted board design | yes | Sub V with ⊤ = num, ⊥ = den; joins over G-small types |
| 4.12 | HyperfiniteLengthCategories 3.6, 3.8, 4.9; HyperfiniteLengthCategoriesPartII 1.1, 1.2, 2.6, 2.7 | accepted board design | yes | probes; =ₐ, res, val |
| 4.12 | HyperfiniteLengthCategoriesPartIII 1.2, 2.4, 2.6, 4.15; HyperfiniteLengthCategoriesPartV 1.1–1.3, 3.11 (1.4 Check) | accepted board design | yes | axiom (L); what holds near ω holds at ω; master; boxed families |
| 4.12, 5.14 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | push, pull, ρ_t = id for t ≤ 0 |
| 5.13 | RestrictionSpacesOfStations §5.17 (§5.19 Check) | open head 6d21986 | yes | gauges with δ, lip, ht; ht(0) = 0 |
| 5.13 | SimultaneousFeasibilityOfPrices §1.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 2.6, 4.12; HyperfiniteLengthCategoriesPartIII 2.4, 2.6, 2.7; HyperfiniteLengthCategoriesPartV 1.3 | head; design | yes | coupons, accept; Σ c = res(card)·c; dim U = 0 iff U = ⊥ |
| 5.14 | RestrictionSpacesOfStations §5.17 (§5.18 Check); SimultaneousFeasibilityOfPrices §§1.3, 1.7 (Check); HyperfiniteLengthCategoriesPartIII 2.4, 2.6 | heads; design | yes | red(U × V) = red U × red V; the zero law of LocalCore |
| 5.15 | HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.2, 2.7, 4.12; HyperfiniteLengthCategoriesPartIII 2.4, 2.6, 4.15 | accepted board design | yes | moderate at G gives moderate at G′ ≥ G; small at G′; product zones |

Downstream use: the delivery class 5.15(d) (the filed headline, constructed in GlobalAndLocalRegistersPartV by FQ.delivery, a definition with no hypothesis), 6 clauses: input → 2.5 (HyperfiniteLengthCategoriesPartV §1.2(d), HyperfiniteLengthCategories §§2.4(c), 3.8(b), HyperfiniteLengthCategoriesPartII §§1.2, 4.12(a)); yield → 5.15(a) over the plant 5.14 and the mill 5.13, a gauge of RestrictionSpacesOfStations §5.17(b) at sig(z) of 3.8; compiler pairing → 4.12(f); zoom → 5.15(b) (HyperfiniteLengthCategoriesPartII §1.2(c)–(d)); chute → 5.15(c) (HyperfiniteLengthCategoriesPartIII §§2.4, 2.6, 4.15(a)); delivery → 5.15(d). Lean: not statable (carriers absent), named in the module docstring.

Downstream use: 1.1(a)–(b) for SimultaneousNearMinimizers, 3 clauses: type and level → 1.1 with HyperfiniteLengthCategories §1.1(a), and 1.1(e) for ℶ_n; closure under sums and maps → 1.1(b) and (d); Lean → `HasLevel`, `HasLevel.sigma`, `HasLevel.arrow`, stated.

Downstream use: 2.6(d) for InterpolationAtRetainedPlaces, 5 clauses: input → 2.5; eye → Conventions with HyperfiniteLengthCategoriesPartV §§1.2(a), 1.3(d); bounded internal reader → HyperfiniteLengthCategoriesPartV §1.4(c); good world → 2.6 through 1.3(c) and SimultaneousFeasibilityOfPrices §1.7(c); ≤ₐ at v(G) → HyperfiniteLengthCategoriesPartII §1.1(a). Lean: not statable, named in the module docstring.

Overlap check: read RestrictionSpacesOfStations, SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII and RestrictionSpacesOfStationsPartIII (the lists by main vocabulary and by results were empty); nothing shared. SimultaneousFeasibilityOfPricesPartII's "delivery" is a relation on cargos, another object. PerfectoidSpaces P6.2 (on main) owns the completion case of DeligneWeightsAndPurity §0.20(v), which this README cites only as a comparison. No roadmap on main or at an open head states #ℂ_p = 𝔠, the general dense-subset bound, or levels of cardinality.

- Source locators checked against the text: all 27 OAI26lib files cited, at 25d68c0, with none holding sorry, axiom or native_decide; every declaration named in the 15 sampled sections was found, and each section's statement matches its file. 24 OAI26TSF locators, at printed pages 130, 131, 271–283 and 290–292 (page marker = printed page). ECD Remark 4.3, printed p. 20. Stacks Tags 09GU, 09GV, 030F, 030M.
- Library declarations opened at the pins: 20 Mathlib names of 1.1–1.4 in the files the supplier contracts give (for instance `Function.graph_injective` in Mathlib/Basic/Rel.lean, `Cardinal.continuum_power_aleph0` in SetTheory/Cardinal/Continuum.lean). The 8 Mathlib names of the §0.20 route. The 9 Tau Ceti names of the supplier contracts, with their hypotheses: perfect field, normal subfield, countable ring, second-countable T₀.
- Cross-roadmap *Needs:* items resolved: 122. Of these, 43 were resolved at the open heads of SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIV and RestrictionSpacesOfStations, and at this head for DeligneWeightsAndPurity; 79 against the accepted board designs of the four HyperfiniteLengthCategories parts. The comparisons with BooleanCircuitsAndBitArithmetic (Conventions "Selectors", §§1.2, 1.3, 3.4) were also checked.
- Automatic checks: all passed at this head. Rerun: the dependency check gives 148 roadmaps, 761 edges and 0 problems; the section check gives 0 findings. `Suggested.lean` elaborates with `sorry` as the only warning (4). The `#check` types of the 5 declarations match 1.1(b) and 1.1(d). One-tactic probes (`simp`, `exact?`, `aesop`) close none of the 4 theorems.
- The content repository's citation parser reads the 79 unsigned HyperfiniteLengthCategories items as nothing today. With a known roadmap name in the tree, it reads `Name 1.1` as Name §1.1, even though this roadmap has its own §1.1.
- Copying: a scan for 8-word runs shared with OAI26TSF, ECD, Stacks and the 27 OAI26lib files, over the README, the §0.20 addition and `Suggested.lean`, found only titles, formula fragments and one 8-word descriptive phrase in difference (5).
- Filed text: 16 sections compared; departures: none. The README adds 1.1(d)–(f), 2.6(e), Checks and the Lean file, all verified above. The filed additions (v)–(vii) to DeligneWeightsAndPurity §0.5 stand as §0.20, with (v) widened from metric to first-countable Hausdorff spaces and the metric case kept.
- Fingerprints: no unit of this folder changes its fingerprint.

Source independence: 15 sampled sections and 6 further passages (the Summary, Conventions, Relation to the manuscript, Scope, DeligneWeightsAndPurity §0.20 and the Lean docstrings) compared with 4 sources (OAI26TSF, 27 OAI26lib files, ECD, Stacks), plus an 8-word-run scan of the whole README: nothing shared beyond titles and formula fragments. Largest share OAI26TSF, 63 of 97 locators. Contents compared with OAI26TSF Chapter 10: independent; Layer 1 has no counterpart there, and the *Needs:* lines force the order of the layers.

Research link: Layers 1–5 restate the vocabulary and delivery class of the Lean counterpart (OpenAI 2026) of OAI26TSF Theorem 10.14. Per the README, the collection's unrefereed assemblies for finiteness of Ш, rank equality and RH for elliptic curves over ℚ use it (FQ.delivery, consumed in EllipticRank/Ambient). 1.1 is classical cardinal arithmetic. This rests on the README and the sources I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published, personal and fit tests: the four headlines and the delivery class are openai/math at 25d68c0 (FQ/ShelfSpace, Reader, Good, Wire, Delivery; OAI26TSF uses arithmetic tensor geometry). Field: mathematics (cardinal arithmetic, nonstandard analysis). No cited author matches CBirkbeck; 1.1 sits directly on Mathlib's cardinals.

## Not verifiable

- The sections of HyperfiniteLengthCategories and its Parts II, III and V: I read them only in their accepted board designs, as no pull request or text in the repository holds them.
- OAI26lib: I read the files as text at 25d68c0 and did not build them.

## Source issues

- **Gap** in ECD at Remark 4.3, printed p. 20: the source passes from λ^ω ≤ (2^λ)^ω to 2^λ, using λ·ω = λ; it should say λ is infinite (automatic for a dense subalgebra of a Tate ring); affects nothing.

## For the human reviewers

- HyperfiniteLengthCategories and its Parts II, III and V exist only as accepted board designs (no pull request, not on main), at merge-order lines 526–532 before this roadmap (623). 79 of the 122 cross-roadmap *Needs:* items cite them. Should this pull request wait for them?
- Licence: `HasLevel`, `HasLevel.sigma` and `HasLevel.arrow` restate, with ℶ_n and universe-polymorphic types, `Space`, `Space.sigma` and `Space.arrow` of openai/math lean/OAI/NumberTheory/EllipticRank/FQ/ShelfSpace.lean. That repository is Apache-2.0; the file itself carries no header. The docstrings cite the source.
