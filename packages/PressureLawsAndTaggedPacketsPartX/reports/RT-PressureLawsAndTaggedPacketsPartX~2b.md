<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44995#issuecomment-8054467848 -->
Red team round 2 pass b (claude) of ecd2edf

Verdict: needs_changes

**Source independence:** 44 passages compared with 2 sources (OAI26RHE at 9 places, the statements of 35 files of OAI26lib), none shared beyond formulas and declaration names; largest share OAI26lib, a locator line in 11 of 11 sections (OAI26RHE in 7, Neukirch99 in 1); contents compared with OAI26RHE §3.6 (independent: the README's order is 3.6.3, 3.6.8, 3.6.5, 3.6.14, 3.6.6) and with the file layout of OAI26lib (its Test folder is split over Layers 1, 2 and 4, Realize enters 2.7, Payload is Layer 3; the order is forced by the needs of 2.7, 2.8, 3.10 and 4.11). Neukirch99 is uncertified and was not read.

**Research link:** The gate step (4.11) supplies Engines(P, C), the hypothesis of the packet estimates of PressureLawsAndTaggedPacketsPartXII, through which the family reaches the statements on zeros of elliptic L-functions, rank and order of vanishing and Tate–Shafarevich groups of OpenAI (2026); README Summary and OAI26RHE 3.6.6–3.6.14. No refereed work uses these notions.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose files Supply, Complete, Transmission and Gates state the headline targets (opened). Field: number theory, passes. The pull request's author matches no author of a source.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The coding claim 1.1(d)(iii) is false when the target of l is empty: the library's lemma asks a nonempty target, and the README drops it

   An implementer who states 1.1(d)(iii) as written (line 64: "every map l out of β has a map g out of O_K with l ∘ f = g ∘ enc ∘ f") cannot prove it. Take α = β = ∅ and l the empty map from β to the empty set: no map g from O_K to the empty set exists, O_K being nonempty, so the conclusion fails; a radio on the empty set is allowed (α is only asked to be finite). The route (line 74) shows where it breaks: "g is l after the inverse of enc on its image, extended arbitrarily", and an extension off the image needs a point of the target. The source has the hypothesis: the library's coding lemma takes the target type `Z` with `[Inhabited Z]` (OAI26lib, Sharp/Test/Frozen.lean, codec, line 106 of that file's extraction). The uses in this roadmap are unaffected: 1.1(d)(v), 1.4(d) and 2.7(a) apply it to maps into A_inf and O_K.

   The smallest repair is in the statement: "every map l from β to a nonempty set has a map g out of O_K with l ∘ f = g ∘ enc ∘ f". On the instance above the claim is then not asserted, and for β nonempty nothing changes (a target that receives a map from a nonempty β is nonempty).

**Summary.** One finding (P2), one small correction and one format note. Every repair of round 1 is in place and none introduced an error; the repaired route of 2.7(g) was recomputed step by step against the definitions of a live game and of the machine game. In the fresh pass I compared the README's statements with the declarations of 35 files of the formal library (25 of them not opened in round 1); the one finding is a hypothesis of the library's coding lemma that 1.1(d)(iii) drops.

Source independence: 44 passages compared with 2 sources (OAI26RHE at 9 places, the statements of 35 files of OAI26lib), none shared beyond formulas and declaration names; largest share OAI26lib, a locator line in 11 of 11 sections (OAI26RHE in 7, Neukirch99 in 1); contents compared with OAI26RHE §3.6 (independent: the README's order is 3.6.3, 3.6.8, 3.6.5, 3.6.14, 3.6.6) and with the file layout of OAI26lib (its Test folder is split over Layers 1, 2 and 4, Realize enters 2.7, Payload is Layer 3; the order is forced by the needs of 2.7, 2.8, 3.10 and 4.11). Neukirch99 is uncertified and was not read.

Research link: The gate step (4.11) supplies Engines(P, C), the hypothesis of the packet estimates of PressureLawsAndTaggedPacketsPartXII, through which the family reaches the statements on zeros of elliptic L-functions, rank and order of vanishing and Tate–Shafarevich groups of OpenAI (2026); README Summary and OAI26RHE 3.6.6–3.6.14. No refereed work uses these notions.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose files Supply, Complete, Transmission and Gates state the headline targets (opened). Field: number theory, passes. The pull request's author matches no author of a source.

## Earlier findings, one by one

- **Round 1, pass b, F01 (P2), the route of 2.7(g) did not show liveness: repaired.** The route (line 294) now has the four steps *Liveness*, *Restriction*, *Compact clause*, *Split clause* before *Consoles*: "some value f(b) of D is taken at the seats seat(b, k) for infinitely many k … The cabins c₁ with seat₁(b, n) = seat(b, k_b(n)) … restrict c along the identity", and "the cabins c₂ with seat₂((j, b), n) = seat₁(b, ν(j, n)) … restrict c₁ along pr₂". Recomputed against PressureLawsAndTaggedPacketsPartV §§2.4(b) and 3.7(c): at a watch watch(s, h) of the state reached, h(a) ∈ room₂(j, b) with (j, b) = sym(a), so u(h(a)) = read(j) and v(h(a)) = read(D(h(a))) − read(j) = read(f(b) − j), room₂(j, b) lying in room₁(b) where D = f(b); sizes: |j| ≤ e^(8g), |f(b) − j| ≤ e^g + e^(8g) ≤ e^(32g); costs 0 + e^(−g) = the budget of Get(g). The two Mathlib names exist at the pin (`Finite.exists_infinite_fiber`, Mathlib/Data/Fintype/Pigeonhole.lean; `Nat.nth_injective`, Mathlib/Data/Nat/Nth.lean). No new error.
- **Round 1, pass a, C01, the filed remark on import closures: repaired.** Line 40 now ends "the import closures of TS/Transmission.lean (125 files of the collection) and of PL/Complete.lean (54 files) contain no file of RC/Analytic/Zeta or RC/Analytic/DES and not RC/Analytic/PNT.lean, and SH/Gates.lean reaches RC/Analytic/PNT.lean only through SH/Flowering.lean". Recounted from the import lines of the cached library files: 113 modules reached from Transmission with 9 more named but not cached, 51 from Complete with 2 not cached, none of them a Zeta, DES or PNT file; Gates imports Transmission, Realize/Console and Flowering, and of the three only the closure of Flowering contains Analytic/PNT. The counts 125 and 54 are consistent with this and could not be made exact (see Not verifiable).
- **Round 1, pass a, C02 with pass b, N03, two restatements of an owner's text: repaired.** The route of 1.1(d)(ii) (line 73) now cites finite interpolation and adds only "it is applied to the subalgebra of still functions of (i)"; the Check of 2.7 (line 305) reads "The numbers are those of the Check "The fresh desk pays for the split" of PressureLawsAndTaggedPacketsPartV §3.7 … What this section adds is the bound δ(8g + 2) + 4e^(−7g) ≈ 0.003648". Both numbers recomputed (below).
- **Round 1, pass a, C03, additivity of matching: disputed by the repair, and the dispute is right.** PressureLawsAndTaggedPacketsPartVI §1.4(d) has the bullet "Separation of slopes. If Slope(l, a, x), Slope(−l, b, y) and −b < t < a, then Matches(high(l, t), x + y, x)", which is the sum form that the route of 1.1(d)(iv) uses. Nothing to repair.
- **Round 1, pass a, N01: repaired.** The docstring of `digitSupply` ends "As in DigitSupply, the number fields range over `K : Type`; every number field has a model there."
- **Round 1, pass a, N02: repaired.** 2.7 opens "Throughout, x is a desk of P on a finite set α; in (a) and (b), f is a map from α to a set β."
- **Round 1, pass b, C01, the consumer entry: repaired.** Line 505 reads "takes Engines(P, C), which asks Gates(κ, C, D) for every κ (PressureLawsAndTaggedPackets §2.10), as a hypothesis of its packet estimates; 4.11 proves it for every setup with the pressure laws". PressureLawsAndTaggedPacketsPartXII at its head names this roadmap four times, each as where the gate step is proved or compared, and cites no section of it.
- **Round 1, pass b, C02, the grid as a headline: repaired.** The first headline bullet ends "So DigitSupply holds; the grid of 81 buckets, a chip system, makes its constants explicit."
- **Round 1, pass b, N01, U for the ultrafilter: repaired.** No "U-most", "U-large" or "U being proper" remains; 1.1(b) says "𝒰 being the ultrafilter of the germ stage (PressureLawsAndTaggedPacketsPartV §2.5(c))".
- **Round 1, pass b, N02, the need of the third Check of 1.4: repaired.** The needs line of 1.4 ends "PressureLawsAndTaggedPacketsPartVI §1.3 (for the third Check only)", and the Dependencies paragraph of Layer 1 says the same.
- **Round 1, pass a, the question on Neukirch99 (7.3): answered.** The References entry now describes (7.3) as "the logarithms of the units form a full lattice in the trace-zero hyperplane, the lattice statement within Dirichlet's unit theorem".

## C01 — 3.10(f) bounds H by #Chip(wide) without saying for which chip system

In 3.10(f) (line 411) H is any real with H ≥ max(1000, A, B, n_K, r_K, #Chip(wide)), and step 4 of its route takes "a wide peel (3.9(c))". Chip(z) of 3.9(b) is built from a chip system 𝒞, which 3.9(a) leaves free and 3.10 never fixes, so a reader cannot tell which number bounds H. The library takes its chosen chip system (OAI26lib, Sharp/Payload/Complete.lean, high_exists). One clause would do: "for a chip system 𝒞 (3.9(a)), with Chip(wide) formed from it", as 4.11(c) already says for C₀. The constant C = 10⁶A² does not depend on 𝒞, so no stated constant changes.

## N01 — Two citations in the module docstring of `Suggested.lean` are shorthands

"the layer structures of Local (its §4.10)" and "the ring of two-sided ghost sequences (its §1.4)" (lines 36 and 41) stand for PressureLawsAndTaggedPacketsPartIII §4.10 and PressureLawsAndTaggedPackets §1.4; the full names would let a reader of the file alone resolve them.

## Verified sound

**Counts.** Declarations read: 9 of 9 (the whole file, 131 lines), each compared with its elaborated type and with its README statement. README: all 593 lines, 11 sections with every clause. Locators verified: 9 of OAI26RHE at their printed pages; 35 files of OAI26lib by their declarations (25 not opened in round 1). Checks recomputed: 22. Supplier citations checked: 43 rows below, plus the 5 compared-only citations. Pinned declarations opened: 11 of Mathlib, 1 of Tau Ceti.

**Declarations of `Suggested.lean`.** The file has no `variable`, `include` or section; every binder is in the declaration's own signature.

| declaration | binders and instances | README | values compared | result |
| --- | --- | --- | --- | --- |
| `charge` | `(H : ℝ) (N : ℕ) : ℝ` | 3.9(e) | charge(1, 324) = 1 + 2·324·3 = 1945; the library's body 1 + (H + 1)(N(1 + (H + 1))) is the same polynomial | agrees |
| `IsChipSystem` | `{𝒞 : Type*} (bucket : ℝ → ℂ → 𝒞)` | 3.9(a) | the library's `Chips.close` has the same three hypotheses and bound e^(w−1); an empty 𝒞 admits no bucket, so no vacuous instance | agrees |
| `Mode` | `(K) [Field K]`; wide, focus σ with σ : K →+* ℂ | Part V §4.8(b) | the library's `Zoom`: two constructors | agrees |
| `Mode.Admissible` | `[Field K]` | Part V §4.8(b) | in ℚ: 3/4 admissible in focus (2²·3/4 = 3), not in wide; 1/3 in neither | agrees |
| `Mode.active` | `[Field K]` | Part V §4.8(b) | `Set.univ`; `{σ}` | agrees |
| `Digitizes` | `[Field K] (z) (H D : ℝ)` | Part V §4.8(b) | five clauses: admissible c_i, κ_i ≥ 0, Σ c_i·bit_i(x) = x on admissible bounded x ∈ S, Σ e^(−κ_i) ≤ 1, Σ ‖σ c_i‖e^(Hκ_i) ≤ e^(D+w) at active σ; not trivial: the one-bit-per-element family needs #S^(H+1) ≤ e^D | agrees |
| `digitizes_focus` | `[Fintype 𝒞]`, `IsChipSystem bucket`, `[Field K] [NumberField K]`, `0 < H`, σ | 3.9(e), (f′) | N = 4·#𝒞: Σe^(−κ) = N e^(−N(H+2)) Σ_i e^(−i/(H+1)) ≤ N(H + 2)e^(−N(H+2)) ≤ 1/e; (H + 1)κ − i = N(H + 1)(H + 2) = D − 1; weighted sum ≤ e^(D+w−1) | agrees, true |
| `digitizes_wide` | the same, K explicit | 3.9(e), (f′) | `4 * Fintype.card 𝒞 ^ Module.finrank ℚ K` parses as 4·(#𝒞)^(n_K) = #Chip(wide), by `NumberField.Embeddings.card` | agrees, true |
| `digitSupply` | no hypothesis; `K : Type` | 3.9(f) | D = charge(H, 4#𝒞) ≥ 1 for a chip system, which exists (3.9(a)); D′ = charge(H, 4#𝒞^(n_K)) ≥ 1; the library's `digitSupply` takes the same D | agrees, true |

None follows by one tactic from the library; `digitSupply` needs the existence of a chip system. No `set_option`, no sorry'd data, no `lemma`, no `True` placeholder. The three headlines listed as not statable lack worlds, radios, setups, designs and layouts, none of which the pinned Tau Ceti has.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), (a′) | M = ℤ, K = ℚ, I = 2ℤ; M = ℤ/2 | 2·1 = ι(2), so ι(1) ∈ rational(2ℤ), 1 ∉ 2ℤ; 𝒬_M = 0, 2y = 0 forces I = 𝔹_M | saturation needed, injectivity not | none |
| 1.1(d)(iii) | α = β = ∅, l : ∅ → ∅ | no g : O_K → ∅ | false as stated | S01 |
| 1.1(d)(iv) | −b < t < a | Part VI §1.4(d) gives Matches(high(l, t), tune x + tune y, tune x); η is All | holds | none |
| 1.3(c) | c < a + b, e with c − b < e < a | c − e < b, digit(e)·digit(c − e) ⊆ digit(c); T(j, a)·T(k, b) ⊆ depth((a + b)d − (j + k)fee) | holds | none |
| 1.3(d) | d < 0 | Paid: depth(r_o·d) with r_o·d < 0 is everything; Hit: c ≤ q₁d < 0 is no condition | both sides true | none |
| 1.4 Checks | ℚ: π = 2, r = 1; ℚ(i): π = 1 + i, r = 2; y = 1 | 2 = −i(1 + i)²; 1 ∈ port_0, slices 0, 1 ∉ L_1 (2 not a unit of the quotient, Part III §4.10) | as stated | none |
| 1.5(c) | fee = λ(r_o/L)(aμ_c + ε) | λr_s·aμ_i ≤ fee gives depth(r_s(λ(D − aμ_i) − h)) ⊆ T(1, r_s); m·fee = λr_o(m/L)(aμ_c + ε) ≤ λr_o(rate + ε) | holds, soft and λ ≥ 0 needed, both stated | none |
| 1.5(d) | w = r_sL/r_o; L = t = 1, δ = 0 | |log w − log t| ≤ δ; r_s = w·r_o/L ∈ w·b ⊂ k | holds; the library's lemma has the same hypotheses | none |
| 1.5(e) | ε = 1/10, a = 1, b = (0.9, 1.1), c = (0.8, 1.3); ε = 1 | δ = ε⁴e^(−128) ≤ ε/100; |w − 1| ≤ 2|log w| ≤ ε/50; w·b ⊆ (0.8775, 1.1275); (w − 1)aμ_c ≤ ε/2; at ε = 1, b_c > 5a/2 > 2a | holds; vacuous at ε = 1, as the Check says | none |
| 2.7(f) split bound | g = 1, t = 0; g ≥ 1 | fee′ ≤ 1/2 gives fee(t + δ) + fee(−t + δ) ≤ 1 + δ; ⌊r + s⌋ − ⌊s⌋ ≤ r + 1 ≤ 2r; log 5961 = 8.692994, log 5967 = 8.694000; 0.000503 ≤ 0.003648 ≤ 0.367879 | holds | none |
| 2.7(g) | Ω = ℕ, β = {∗}, D(n) = (n mod 3) − 1 | f(∗) = −1 on seats 3n; u ∘ h = read ∘ pr₁ ∘ sym, v ∘ h = read ∘ d ∘ sym | route complete | none |
| 3.9(a′), (a″) | grid; coarser grid | √2/4 = 0.353553 < e^(−1) = 0.367879; 0.24 + 0.24i and its negative 0.678823 apart; #𝒞 ≥ 4e² = 29.556 | holds | none |
| 3.9(b), (c) | x = 0; x = q; q unbounded | flags force coef(tag 0) = 0 and coef(tag q) = q when Bound_w(q); the library's peel_one has the same conclusion | holds | none |
| 3.10(a) | K = ℚ; n large | |u|_v ≥ N^(j+1) > e^(W+h); |σu|/e^(w−q) = (|σe|/|e|_v)^n·e^(h+q) → 0 | holds | none |
| 3.10(c) | n = 0, 1; W = 0 | |axis| ≤ e^W(1/2 − 2^(−n−1)), radius e^W·2^(−n−1), sum e^W/2; step(0, 1, −) = −1/8 | holds | none |
| 3.10(d) | K = ℚ, k = 0, 1 | |har_σ(x − 2^k y)| ≤ 2^k r and |σz| ≤ |Re| + |Im| = max(|har_σ z|, |har_σ̄ z|) | holds | none |
| 3.10(f) step 7 | A = g = 1 | 14400 + 960 = 15360 ≤ 250000 = 10⁶/4; the library sets C = 1000000·A·A and takes H from an existence lemma with the seven bounds | as stated | C01 |
| 4.11(c′) | #𝒞 = 81; #𝒞 ≤ e^(10⁶)/10^53 | 1000003000002·324 = 324000972000648; C₀ = 324000973000649; 10⁴⁰C₀ < 10^47 + 0.400002·e^(10⁶) | A = e^(10⁶) | none |

**Statements against the library.** The declarations of these files were read and agree with the README, hypothesis by hypothesis, except at S01: Test/{Radio, Channel, Slots, Frozen, Tags, Station, Routing, Seeding, Homing, Purchase, Reports, SeedGate, Perturbation, Transmission}, Payload/{Peel, Supply, Places, Beacon, Mix, Intervals, Residue, Complete}, Realize/{Barrier, Pad, Moves, Console}, Gates, Flowering, Zoom. None contains `sorry`. Witnesses: the routing lemma asks 0 < L, 0 < o, 0 < s and the two-part supply hypothesis of 1.5(d); `Routed.paid` asks soft and σ ≥ 0, as 1.5(c); `Step.e_zero` has the hypothesis of 2.7(c) word for word; `transmission` takes the prism class, Local, DigitSupply, Layouts and ConsoleSupply and concludes for every number field F; `gates` concludes GateStep, whose F is Galois.

**Supplier citations.** Each cited section was found at the head of the pull request that adds its roadmap (Isoperimetry on main) and read for what the section here uses; the heads are those the section check names.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5 | yes | yes | positive cells and slabs; signal models; two-sided ghost sequences, signal; forward worlds, Carries |
| 1.1 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.5 and 3.6 | yes | yes | equal cuts of equivalent normals; germ stage and its ultrafilter; radios, claims (v)–(vii) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4 and 1.5 | yes | yes | slab laws; separation of slopes in sum form; products on a hue |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes | (d)(ii) finite interpolation, (d)(iii) separation of values; its needs name no section of this roadmap or of Part V |
| 1.2 | PressureLawsAndTaggedPackets §§1.4, 1.5, 1.9, 2.1 and 2.2 | yes | yes | branch(v, 0), Tag, PowerTag, the tag rule, Probing |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §§2.4, 3.7 and 4.9 | yes | yes | A_inf-linearity; PrismAPI with its fine clause; branch kernels and the tag rule |
| 1.2 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | stations, home stations |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks |
| 1.3 | PressureLawsAndTaggedPackets §§1.4 and 1.5 | yes | yes | Deep_k, Hit, labels |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | Teichmüller elements, (c), (e) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks |
| 1.4 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Quiet |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | both definitions; strictness for every m ≥ 2 at p; silence, decoding, padding |
| 1.4 | PressureLawsAndTaggedPacketsPartV §§2.5 and 3.6 | yes | yes | germ stage; ι injective |
| 1.4 | PressureLawsAndTaggedPacketsPartVII §§2.5 and 3.9 | yes | yes | layers, levels; Decode |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | the slice of 1, for the third Check only |
| 1.5 | PressureLawsAndTaggedPackets §§1.9, 2.9 and 2.10 | yes | yes | Scale, Fit, rate; designs |
| 1.5 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | padding with 2a_b < b_b |
| 1.5 | PressureLawsAndTaggedPacketsPartV §§3.6 and 4.8 | yes | yes | Supplies (strict containment, soft clause), layouts, Valid |
| 1.5 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | windows, likeness |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §§2.5, 3.8, 3.9 and 4.12 | yes | yes | Pure; the prefix relation; decoding and recovery; seed precision 32 − log ε |
| 1.5 | PressureLawsAndTaggedPacketsPartIX §4.10 | yes | yes | supplies, the lane upshot |
| 1.6 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9, 2.2 and 2.9 | yes | yes | exact reads, contexts, flow laws, desks, Sound and the cold law, Free |
| 1.6 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | stations |
| 2.7 | PressureLawsAndTaggedPackets §§1.5, 1.7, 1.9, 2.2, 2.3, 2.4 and 2.9 | yes | yes | Carries on horizontally bounded cells; Dom; Vanish; quiet law; Grading with merge; Angular with flankFee; Upgrade |
| 2.7 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4, 3.6 and 3.7 | yes | yes | live games (compact at −e^(32g), split with sizes 32g); machine game, restriction of cabins; moves; consoles; its Scope leaves these proofs here |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | markers under a ceiling |
| 2.8 | PressureLawsAndTaggedPackets §§2.2, 2.3, 2.4, 2.5, 2.9 and 2.10 | yes | yes | Laws; SeedGate; Works |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | PrismAPI |
| 2.8 | PressureLawsAndTaggedPacketsPartV §§2.4, 3.6, 3.7 and 4.8 | yes | yes | one play at 0.9c; Valid |
| 2.8 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel |
| 2.8 | PressureLawsAndTaggedPacketsPartVII §§4.11 and 4.12 | yes | yes | β(C, W) = 16C + W + 1 and B = 1000β; the seed transaction at 0.9·Lε |
| 2.8 | PressureLawsAndTaggedPacketsPartIX §§3.9, 4.10 and 4.11 | yes | yes | Vocabulary; targetWidth; the lane transaction |
| 3.9 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b) modes, Digits, DigitSupply |
| 3.9 | Isoperimetry Layer 2 | yes | yes | the layer's introduction records the isodiametric inequality as in Tau Ceti; no numbered section states it, so the layer is the right locator |
| 3.10 | PressureLawsAndTaggedPackets §§1.10, 2.8, 2.9, 2.10 and 2.12 | yes | yes | Cube; Forecast; Scale, Fit; Good; the radius |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §4.8 | yes | yes | tilings, box counts |
| 3.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (c) Layouts with C ≥ A and D ≥ B |
| 4.11 | PressureLawsAndTaggedPackets §§2.5 and 2.10 | yes | yes | Laws contains Angular and Grading; Engines |
| 4.11 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.10 | yes | yes | Local for every Galois K with r ≥ 1 |
| 4.11 | PressureLawsAndTaggedPacketsPartV §§3.7, 4.8 and 4.9 | yes | yes | ConsoleSupply; Transmission with the hypotheses of 4.11(a); composition 4.9(c) |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | the fuel supply |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §4.11 | yes | yes | existence of prefix fuel |
| 4.11 | PressureLawsAndTaggedPacketsPartIX §§2.6 and 3.9 | yes | yes | the reserve; the response table |

**Pinned declarations.** `IsCompact.finite_cover_balls` (an alias in Mathlib/Topology/MetricSpace/Pseudo/Basic.lean), `NumberField.Embeddings.card`, `Real.add_one_le_exp`, `NumberField.Units.dirichletUnitTheorem.exists_unit` (log(w u) < 0 at every w ≠ w₁), `NumberField.Embeddings.pow_eq_one_of_norm_le_one`, `Ideal.absNorm_span_natCast`, `IsLocalization.mem_map_algebraMap_iff`, `Finite.exists_infinite_fiber`, `Nat.nth` with `Nat.nth_injective`, and Tau Ceti's `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two` (a bounded set, no measurability) exist at the pins with the statements the contracts give.

**Sources.** OAI26RHE: "Reduction to bits" (p. 251), "Combining tags on a packet" (p. 258), "Multiplying the order at a prime P" and "Encoding the initial digits" (p. 259), "A uniform construction at order m" and "Specializing the masks" (p. 260), Definition 3.139 (p. 278), Definition 3.140 and "Encoding the archimedean coordinates" (p. 279), each at its printed page (OAI26RHE lines 12826, 13206, 13231, 13246, 13281, 13292, 14213, 14235, 14249).

**Dependency check.** Output: `depcheck: 125 roadmaps, 572 edges, 0 problem(s)`. No UPWARD or CYCLE line.

**Section check.** Output: `sections: 0 finding(s) against f72de1b22908 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, the citations of the eight roadmaps not on main read at the heads of the pull requests that add them.

**Policy.** The pull request changes only the package's folder; `additions.json` holds no addition, and none is needed (no gap, no "must provide"). No pull-request number, machine path or source line number in the README or the docstrings; `theorem` throughout; no `set_option`. Every citation of another roadmap's sections carries the roadmap's full name and a section sign.

**Ownership against open work.** Checked against the 127 sibling checkouts for the objects of this roadmap (chip systems, modes and digit expansions, layouts, the machine game, frozen maps). PressureLawsAndTaggedPacketsPartV defines the objects and states the six claims that 1.1(d) and 2.7(d)–(g) prove, and its Scope leaves those proofs, with DigitSupply, Layouts and Transmission, to this roadmap; the README says so. No second owner and no second declaration of a name of `Suggested.lean`.

Filed text: 11 sections compared, with the scope, analytic-input, status and notation paragraphs (board issue 40992); departures: none. 4.11(b) states GateStepAll beside the filed GateStep, which follows from it; the clauses listed in the Conventions as having no counterpart are additions.

## Not verifiable

- Neukirch99, Chapter I, (7.3): paywalled and recorded as uncertified; the route of 3.10(a) rests on the Mathlib declarations, which I opened.
- The exact counts 125 and 54 of line 40: eleven modules named in the import lines are not among the texts I could read (among them the library's Cash folder and its base file for the ghost ring), so their own imports were not followed. What could be read gives 113 + 9 and 51 + 2.
- The T2 outline of 3.10(f), steps 1–10, was checked for its arithmetic and for the lemmas it takes from 3.9(c) and 3.10(a)–(e), not line by line against the seventeen library files.
- No Lean was elaborated in this pass; the types compared are the elaborated types supplied with the file, which the repair did not change (it edited one docstring).

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` keeps the names `Digitizes`, `charge` and `digitSupply` of openai/math (Sharp/Zoom.lean, Sharp/Payload/Supply.lean; Apache-2.0) and renames `Zoom` to `Mode`; the statements agree clause by clause.
- **Licence.** The README says it restates a formal library (line 5) and keeps ten of its predicate names (line 22); each section corresponds to a group of the library's files, as the filed text fixes. Both sources are machine-written and unrefereed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ecd2edf8e3ce294ed39847bae10ba070d63b0054", "job": "RT-PressureLawsAndTaggedPacketsPartX~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
