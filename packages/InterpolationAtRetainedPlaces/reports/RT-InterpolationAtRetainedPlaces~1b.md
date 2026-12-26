<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46553#issuecomment-8098618571 -->
Red team round 1 pass b (claude) of a8b687f

Verdict: needs_changes

**Source independence:** 8 passages compared with 2 sources (the README cites OAI26BSD by titles and numbers only; OAI26TSF Definitions 8.12, 8.14, 8.16, Example 8.15, the one-record estimate, Theorem 8.19 and the paragraph after it; OAI26lib Frost/Mark.lean), none shared beyond formulas and declaration names; largest share OAI26lib, 22 of 22 Locators lines (OAI26TSF 13 printed locators, OAI26BSD 5); contents not compared with OAI26lib: only one of its files could be read.

**Research link:** The sections restate tools of the formal proof of OAI26TSF Theorem 15.1 (OpenAI, 2026), with Theorem 8.19 for the supply, which the README's Summary says the same collection uses for zeros and ranks of elliptic curves over ℚ and for finiteness of Tate–Shafarevich groups; rests on the README and on OAI26TSF §§8.2 and 15.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are carried by the OpenAI collection's Lean library and two unrefereed preprints (OpenAI Math Release, 2026; venue read from the texts' own heads), which meets the tests of published mathematics, personal mathematics and importance. Field: number theory, mathematics. No cited author is the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second sentence of 3.14(b), which 3.14(b′) cites on its own, has lost the hypothesis Denom(A, d) and is false without it

   An implementer who formalises 3.14(b′) ("the second sentence of (b) holds without assuming PrismAPI") is sent to a sentence in which d is free: "dyeMask(n, s, A)(x, f) holds exactly when Tagged_x(entry(n, s, σ), a ↦ twist(A, d, σ)(f(a))_i) holds for all σ and i" (3.14(b), README line 473; (b′) at line 475). The hypothesis Denom(A, d) stands only in the sentence before it. The filed text (board issue 41808, §14(b)) has one sentence, joined by a semicolon, so that Denom(A, d) governs both clauses.

   Without Denom(A, d) the equivalence fails. Take K = ℚ, one lane, A = (1/2) and d = 1 (the fork of the section's own Check, where Denom(A, 1) fails). act reads the entry 1/2 as 0 (RestrictionSpacesOfStationsPartII §1.3, Checks), so twist(A, 1, id)(p₁, p₂) = p₂. For f = (u, 0) with u : α → ℤ the right side is the tag of the zero map, which always holds. The left side is shade(hue)(x, −u/2), which by 1.2(b) with the clearing 2 and the dye law at c = −1 is hue(n, s, id)(x, u). The sentence would make every integer map tagged at every order on every desk; the ceiling 2.9(b) excludes that on a fresh desk on X(w) (2.8(b)) once n·t_sℓ_s ≥ w and w exceeds the slush. With d = 2 the twist is 2p₂ − p₁ and both sides are hue(x, u).

   Smallest repair: open the second sentence with the hypothesis, "If Denom(A, d), then under PrismAPI and K Galois, dyeMask(n, s, A)(x, f) holds exactly when …", so that (b′) inherits it.

**Summary.** One finding (a hypothesis lost when a filed clause was cut into two sentences), three small corrections and two format notes. Every numeric Check was recomputed and agrees; every supplier section cited on a *Needs:* line that an open head carries was opened; the three theorems of `Suggested.lean` are true as typed.

## C01 — Section 5.22 reuses for other objects the letters F and v that Layer 5 fixes

The layer's opening fixes "a prism P at (v, J)" with v an embedding of K, and F = T[1/(πU)] (README line 555). The statement of 5.22 (line 675) then takes "a setup G over a number field F" and "v : F → ℂ_p", while f still has values in O_K^L and the prism is still P. A reader cannot tell from the statement that the setup's field and its embedding are independent of the prism's K and v (as the generality sentence at line 687 intends), nor that F is no longer the localised ring. Other letters for the setup, its field and its embedding would do (in 5.19 the instance is the setup P over K, the embedding v and the prism P_v).

## C02 — The bound M_I of 6.20(b)–(c) is not defined in this roadmap

6.20(b) calls a code small when its volume is at most M_I, lines have n ≤ M_I, and the route of (c) uses "G ≤ M_I (SimultaneousFeasibilityOfPrices §1.5(b))" (README lines 721 and 730). The layer's opening names the numbers of the scale as L, G, M and dust; SimultaneousFeasibilityOfPrices §1.5 writes the scale (J, l, G, M, B, L) and proves G ≤ G³ ≤ M. If M_I is that M (the scale of the stage), say so once at the head of the layer; g(one), Pair(one), U_t and roll_t, win(j) and score(j) are likewise used as the cited sections' notation without a word saying so.

## C03 — `finite_setOf_codeVolume_le` names no object of this roadmap and is not one of its headline theorems

The Summary names four headline theorems (the ceiling, the spin, the discount, the dial); the module docstring of `Suggested.lean` says the file "states the roadmap's headline theorems that are statable" and then states three counting facts. Two of them are about the roadmap's own `side` and `chunk`. The third (`Suggested.lean`, the Layer 6 block) is a fact about the codes of a grid of SimultaneousFeasibilityOfPrices §1.1, with codes re-encoded as `Σ n, Fin n → C`: an auxiliary step of 6.20(b) stated on a written-out copy of a supplier's carrier. The statement is true (C empty: only the empty code; otherwise n·min mass ≤ x bounds n). Would the authors either delete it from `Suggested.lean` (the README keeps 6.20(a) and its Check), or say in the docstring that the three statements are auxiliary bounds and that no headline is statable?

## N01 — The Check of 3.12 cites "PressureLawsAndTaggedPackets §2.12, Checks" for discFactor at m = 1, 2, 4 and 3

That Check lists m = 1, 8 and 3; the values at 2 and 4 follow from the definition in §2.12 (1 at powers of 2). Cite the section, not its Checks.

## N02 — Two *Needs:* lines carry a remark in brackets

5.16 ("PressureLawsAndTaggedPacketsPartIV §3.7 (the pane and probe data of its route)") and 5.19 ("§3.7 (the coupon bound of its route)"). The remark belongs in the route; the line would then cite the section alone.

## Verified sound

Counts: 6 declarations read (all of `Suggested.lean`), 22 sections read with every clause, 16 source locators verified (10 in OAI26TSF, 5 in OAI26BSD, 1 file of OAI26lib), 54 Checks read, each recomputed or tested against its statement, 127 supplier citations on *Needs:* lines resolved (table below), 10 Mathlib names opened at the pin. No Lean was run (read-only pass); each declaration's elaborated type was compared with its README statement, and none has lost a binder.

### Declarations of `Suggested.lean`

| declaration | context | instances tried, values | result |
| --- | --- | --- | --- |
| `side` | no variables; ℝ → ℕ | side(0) = 1, side(1) = 3, side(2) = 8, side(2.5) = 13, side(−10) = 1 | real body, ≥ 1 |
| `log_card_le_mul_log_side` | `[Fintype I] [Fintype α] [Nonempty α]`, all binders explicit | I empty: #α = 1, 0 ≤ 0; α = X(1)², x = 1: log 9 = 2·log 3 ≈ 2.197225 (equality) | true; equals 2.7(b) |
| `log_card_le_mul_add_two` | same, `0 ≤ x` | reduction: 2e^x < e^(x+1), log side(x + 1) ≤ x + 2; x < 0 excluded (side(−10) = 1, log 1 = 0 > −9) | true; equals 2.7(b) |
| `chunk` | value in `ZMod (side (b − log m))`; m = 0 gives ⌊n/0⌋ = 0 and modulus side(b) ≥ 1 | m = 3, b = 2: modulus ⌈e²/3⌉ = 3; chunks of 7, 1, 10 are 2, 0, 0 | real body |
| `eq_of_chunk_eq_of_modEq` | `0 < m` explicit | 7, 1: distance 6 < e² ≈ 7.389, chunks differ; 10, 1: equal chunks, distance 9 > e², so the distance hypothesis is needed | true; equals 2.11(a) |
| `finite_setOf_codeVolume_le` | `[Finite C]`, positive masses | C empty: one code; masses 1/2, 1/3, x = 1: 1 + 2 + 4 + 1 = 8 codes; a mass 0 gives infinitely many | true; see C03 |

Not padding by the one-tactic probe: none of the four theorems follows from one library lemma (each needs a residue or a counting argument). `Fintype.card_le_of_injective`, `Finsupp.finite_of_degree_le` and the other near-matches are weaker or different statements.

### Statements of the README, with the values computed

| statement | instances tried and values | result |
| --- | --- | --- |
| Conventions, stamp witness | band (1, 2), t = 1/2: ℓ = 0.693147, μ_b = 1/2, fine length 0.346574, m(3) = ⌈1.5⌉ = 2 | agrees |
| 1.1 | empty predicate fails vanish and zero; A = 0; "f = 0" against point models (PressureLawsAndTaggedPacketsPartXI §1.2, Checks); library structure has the same four laws (OAI26lib line 21) | sound |
| 1.2 | (1/2, 1/3) cleared by 6 and 12; d = 0 would trivialise Pass; carry law needs one d for both alphabets (finite, PressureLawsAndTaggedPackets §1.9) and Carries quantified over all l : X → A_inf (§1.5) | sound |
| 1.3 | orders ⌈1.5⌉ = 2 ≥ ⌈1⌉ = 1 at n = 5, both 1 at n = 3; c = 0; order 0; s′ ≤ s is the order of RestrictionSpacesOfStations §1.6 (band of s′ within that of s, t smaller), and "inside" is strict in PressureLawsAndTaggedPackets Conventions, so inner bands of s′ are inner bands of s | sound |
| 1.4 | row i of act(A)F = Σ_j A_ij F(σ)(j); A with one entry A_12 = 1; identity message gives spray(v − u); (c) by 1.1(a) in both directions | sound |
| 2.5 | slice by 0: e_k = e(d_p); slice by id: e_k = 0; meld: e(d_p) + e(d_q) = ent prod | sound |
| 2.6 | I = ∅: 0 ≤ 0; diagonal deck: ent y ≤ 2·ent y, mean ent x/2 ≤ ent y; quote route: 2·#I·u − ent block − ent x ≤ 2·#I·u − 2·ent x since ent block = #I·ent q ≥ ent x; Sink with J = ∅ forces u ≥ 0, consistent with m = 0 | sound |
| 2.7 | values above; e^x(e − 1) ≥ 1 for x ≥ 0; n < ⌈y⌉ ⟺ n < y for integers n | sound |
| 2.8 | e³ + e³ ≈ 40.171 ≤ e⁴ ≈ 54.598; cube over ℤ at w = 1: support {0, 1, 2}, log 3 ≈ 1.098612 ≥ 1; I = ℕ example | sound |
| 2.9 | ℓ(profiles) = (1/D)·D·Σ m_iℓ_i; ℚ(i) profile: m = (2, 4), ℓ = 1.961659, breadth 6 ≤ 10; no stamps: 1 + 100·log 5 = 161.943791; one stamp: 1 + 100·log 13 = 257.494936; max(0, o + w − ℓ) ≤ max(0, w − nΣtℓ) + o | sound |
| 2.10 | mcap at n = 2, band (1, 2), t = b = u = v = o = 1: 3 + 0 + 1 + 100·log 12 = 252.490665; sum of #J ≤ e^d rods | sound |
| 2.11 | side(2 − log 3) = 3; log side(1/2) = 0.693147 ≤ 1.106531; log 21 = 3.044522 ≤ 3.367879; (b) with w′ = w − log m + e^(−g) ≥ g | sound |
| 3.12 | r ≤ 2 + 2De^B ≤ 10De^B; ℚ(i): radius 3, r ≤ 4 ≤ 20; 10De^cost ≤ De^cost·e^(1+w) for w ≥ 10; both clauses of Packets (§2.12) give the stated e and h; price 12/3 = 2·(12/6) | sound |
| 3.13 | fresh desk: C·log 13 ≈ 2.564949·C at w = 2.5, one point at w = −1; readiness 4 at ℚ(i): 2·(20 − log 2 − 2/e) = 37.142188; heights and entropies sum over D colours to C·(…) | sound |
| 3.14 | flare at the fork (1/2), d = 2: log 2 + 2 + 10 = 12.693147, e^(flare−4) ≈ 5961.9; twists in [−3, 3]; (c) holds with coeff in place of the matrix | (b): R01 |
| 4.15 | notch 1.5 of ((1, 2), t = 1): 0.405465 + 0.287682 = 0.693147; dial(s.a) = 0, dial(s.b) = id; reversed convention gives id∘0 ≠ id; smaller slots of a live slot are live (RestrictionSpacesOfStationsPartII §1.1(c)), which the commutation with dial(t) needs | sound |
| 5.16 | k_D = 0: 𝔡 = R, Value ⟺ ρ ≤ 0; windows of (d): −eμ + q₁h ≤ q₁(h − t) ⟺ q₁t ≤ eμ, so t ≤ 0.2/1.5 ≈ 0.133333, and t ≥ 0.2 for the converse | sound (T2 clauses: see Not verifiable) |
| 5.17, 5.18 | m = 0: β = 1, g_X = F (RestrictionSpacesOfStationsPartIV §4.16(b)), every lattice above g_X is F, lengths 0; K = ℚ | sound |
| 5.19 | 4·(2·log 2·(1 + e⁻¹) + e⁻¹) = 9.056652 = 5.545177 + 3.511475; ρ = fee − lint and Σ_v wt = 1; X = B_s(sep) gives fee 0; dusk is the depth of the scanner of 5.22 at h = 2bn | sound |
| 5.22 | Σ(1/a − 1/b)·b = N·err, Σ(1/a − 1/b) = 1 − 1/p, N(e^δ − 1) ≤ Nδe^δ; p = 2, N = 10: 0.720167 ≤ 0.752897, N·err = 0.717735 ≤ 0.742897; p = 3, N = 5: depths (9, 11, 13, 17, 20), 2.562739 ≤ 3.037151, increment 0.024573; len(floor) = #(L × B)·k·d·μ agrees with RestrictionSpacesOfStationsPartIV §2.9(b) and with the constant of PressureLawsAndTaggedPacketsPartIV §3.7, step 3 | sound; notation C01 |
| 6.20 | m = 1 + 2 + 3 = 6, eight codes of volume ≤ 1; dyadic(0); grids have finitely many colours (SimultaneousFeasibilityOfPrices §1.1), which the route's sum needs | sound; C02 |
| 6.21 | empty family; two factors against GlobalAndLocalRegisters §5.13(v) | sound as far as read |

Section 5.22 as the one statement the package adds (the record of the package's list of additions names this roadmap as its place): it is general (every setup with the flow laws and Probing, every prism and mesh), it says where it belongs (PressureLawsAndTaggedPacketsPartIV, end of Layer 3, whose title it quotes correctly), that roadmap is an open pull request and not on main, so stating it here is the rule; no roadmap on main or open states a mesh coupon or its price (searched by the library's names and by object); it carries no record line and no gap.

Ownership: the library files this roadmap restates (the folder Frost, Tin, Capacity, Sale, the probe and mail files, the four Flux files) are restated by no roadmap on main or open; PressureLawsAndTaggedPacketsPartXII mentions one of them in a sentence and states nothing from it. The homonyms listed in Conventions were not opened one by one.

Mathlib at the pin: `IsLocalization.exist_integer_multiples_of_finite` (RingTheory/Localization/Integer.lean), `exists_integral_multiples` (RingTheory/DedekindDomain/IntegralClosure.lean, root namespace), `Ideal.absNorm_mem`, `IsGalois.card_aut_eq_finrank`, `NumberField.Embeddings.card`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Real.log_le_sub_one_of_pos`, `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs`, `Algebra.TensorProduct.basis`: all present, each with the statement the README gives.

Source locators: OAI26TSF Definition 8.12 (p. 172, line 8523), the one-record estimate and Definition 8.14 (p. 173, lines 8543 and 8563), Example 8.15 and Definition 8.16 (p. 174, lines 8593 and 8601), Theorem 8.19 and the paragraph after it (p. 175, lines 8643 and 8663), the third condition's (w − µ)⁺ (line 8682), Definition 8.20 (p. 176), §8.2.5, Theorem 15.1 and Definition 15.2 (p. 399), Definition 15.16 (p. 405), §15.2 (p. 406); printed page numbers read from the running heads. OAI26BSD Definitions 3.28 (p. 50), 3.32 (p. 52), 3.42 and Proposition 3.43 (p. 63), Definition 3.44 (p. 68). OAI26lib Frost/Mark.lean: the structure, accepts, neg, add, of_sub, sum, pull, all, both, Stronger.

Policy: only the package folder changes; no `set_option`, no `lemma` declaration, no machine path, no pull-request number in the README, the Lean file or the manifest; every section has a locator, a status and a *Needs:* line.

### Supplier citations of the *Needs:* lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | open head | yes | worlds, labels, Hit, Tag (order 0 always holds), Carries over every l : X → A_inf |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | open head | yes | setups over F, finite nonempty alphabets, H_x, e_x, PowerTag(κ, b, m), Vanish; lower orders and inner bands |
| 1.1 | SimultaneousArithmeticRealizationPartII §1.1 | open head | yes | (a) budgets; (b) the preorder; (c) packets and their decks; (d) good flows, fresh packets |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | open head | yes | setups over F, finite nonempty alphabets, H_x, e_x, PowerTag(κ, b, m), Vanish; lower orders and inner bands |
| 1.3 | PressureLawsAndTaggedPackets §1.4 | open head | yes | W(A), ghost_j, Deep, branch(v, j), signal; Check Deep_k(c, 0) |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | open head | yes | worlds, labels, Hit, Tag (order 0 always holds), Carries over every l : X → A_inf |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | open head | yes | setups over F, finite nonempty alphabets, H_x, e_x, PowerTag(κ, b, m), Vanish; lower orders and inner bands |
| 1.3 | PressureLawsAndTaggedPackets §2.1 | open head | yes | world rules, tag rule (K Galois, horizontally bounded cells), WAPI |
| 1.3 | PressureLawsAndTaggedPackets §2.6 | open head | yes | entries, separated, ℓ(e) = wt Σ m ℓ, breadth = wt Σ m, Harvest second clause as quoted in 2.9 |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes | prisms at (v, J), |ghost_0(map u)| = e^(−μ), β(i) prime, PrismAPI |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.8 | open head | yes | PrismAPI holds |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §4.9 | open head | yes | (a) branch kernels and products of powers; (b) tag rule; (c), (d) WAPI |
| 1.3 | PressureLawsAndTaggedPacketsPartXI §1.1 | open head | yes | (a) sums, differences, constants for α finite; (b) Vanish and constants give PowerTag, transport along Carries under WAPI for K Galois |
| 1.3 | RestrictionSpacesOfStations §1.6 | open head | yes | stamps (b ≤ 2a, t > 0, m(n) = ⌈nt⌉, the order s ≤ s′), slots, cells, μ_s(l, r), restrictions |
| 1.4 | PressureLawsAndTaggedPacketsPartXI §1.2 | open head | yes | (a) reveals; (b) merges and products with e and ht; (d)(i) functions of vanishing maps; Check on point models |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | open head | yes | Grading: flow laws, fresh desk (e = log#α, ht = 0), merge, image, kernel, block |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | open head | yes | decks, mk, push/map, prod, point, support (finite nonempty), + |
| 2.5 | PressureLawsAndTaggedPacketsPartXI §1.2 | open head | yes | (a) reveals; (b) merges and products with e and ht; (d)(i) functions of vanishing maps; Check on point models |
| 2.5 | RestrictionSpacesOfStations §4.14 | open head | yes | (a) kernels of decks and gap_m |
| 2.5 | RestrictionSpacesOfStations §4.16 | open head | yes | (a) "under"; (b) Dom gives under, under gives ≤ |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.1 | open head | yes | (a) budgets; (b) the preorder; (c) packets and their decks; (d) good flows, fresh packets |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.2 | open head | yes | (a) sums of product contexts; (c) Π of decks; (d) blocks, ent block = #I·ent |
| 2.6 | PressureLawsAndTaggedPackets §1.8 | open head | yes | flow laws: Q(v,0,exact(d,f)) ≤ d·ent f for d ≥ 0; ent ≤ rangeLog |
| 2.6 | PressureLawsAndTaggedPackets §2.3 | open head | yes | Grading: flow laws, fresh desk (e = log#α, ht = 0), merge, image, kernel, block |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes | (o), (a) monotonicity of Q; (f) constants, composition, pair |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.1 | open head | yes | decks, mk, push/map, prod, point, support (finite nonempty), + |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.2 | open head | yes | ent of decks, ent ≤ log#support, ent prod = sum, pair bound |
| 2.6 | RestrictionSpacesOfStations §4.15 | open head | yes | (a) the two rules generating Quote_m |
| 2.6 | RestrictionSpacesOfStations §4.16 | open head | yes | (a) "under"; (b) Dom gives under, under gives ≤ |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.1 | open head | yes | (a) budgets; (b) the preorder; (c) packets and their decks; (d) good flows, fresh packets |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.2 | open head | yes | (a) sums of product contexts; (c) Π of decks; (d) blocks, ent block = #I·ent |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.1 | open head | yes | decks, mk, push/map, prod, point, support (finite nonempty), + |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.2 | open head | yes | ent of decks, ent ≤ log#support, ent prod = sum, pair bound |
| 2.8 | SimultaneousArithmeticRealizationPartII §1.1 | open head | yes | (a) budgets; (b) the preorder; (c) packets and their decks; (d) good flows, fresh packets |
| 2.9 | PressureLawsAndTaggedPackets §2.6 | open head | yes | entries, separated, ℓ(e) = wt Σ m ℓ, breadth = wt Σ m, Harvest second clause as quoted in 2.9 |
| 2.9 | RestrictionSpacesOfStations §1.4 | open head | yes | kits: basis indexed by Arch K, cost ≥ 0, |σ(b_τ)| ≤ e^cost |
| 2.9 | RestrictionSpacesOfStations §1.6 | open head | yes | stamps (b ≤ 2a, t > 0, m(n) = ⌈nt⌉, the order s ≤ s′), slots, cells, μ_s(l, r), restrictions |
| 2.9 | RestrictionSpacesOfStationsPartII §1.3 | open head | yes | coeff, act (0 on non-integral entries), coord_L, surcharge = log[K:ℚ] + cost + 1 and its three bounds |
| 2.10 | PressureLawsAndTaggedPackets §2.3 | open head | yes | Grading: flow laws, fresh desk (e = log#α, ht = 0), merge, image, kernel, block |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes | (o), (a) monotonicity of Q; (f) constants, composition, pair |
| 2.10 | PressureLawsAndTaggedPacketsPartV §1.2 | open head | yes | ent of decks, ent ≤ log#support, ent prod = sum, pair bound |
| 2.10 | PressureLawsAndTaggedPacketsPartXI §1.2 | open head | yes | (a) reveals; (b) merges and products with e and ht; (d)(i) functions of vanishing maps; Check on point models |
| 2.11 | PressureLawsAndTaggedPackets §1.6 | open head | yes | reads, tests, "determines at depth d", the order ≤ |
| 2.11 | PressureLawsAndTaggedPackets §1.8 | open head | yes | flow laws: Q(v,0,exact(d,f)) ≤ d·ent f for d ≥ 0; ent ≤ rangeLog |
| 2.11 | PressureLawsAndTaggedPackets §2.3 | open head | yes | Grading: flow laws, fresh desk (e = log#α, ht = 0), merge, image, kernel, block |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes | (o), (a) monotonicity of Q; (f) constants, composition, pair |
| 3.12 | PressureLawsAndTaggedPackets §1.10 | open head | yes | batches, lanes, h and e per lane, Tagged(κ, b, m) |
| 3.12 | PressureLawsAndTaggedPackets §2.12 | open head | yes | discFactor, r_F, both clauses of Packets with the bounds 3.12(b) uses |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §4.9 | open head | yes | (a) branch kernels and products of powers; (b) tag rule; (c), (d) WAPI |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §4.8 | open head | yes | (b) basis tiling of radius 1 + Σ_j sup_i |e_i(b_j)|; (c) r_K within 1 of the infimum |
| 3.12 | PressureLawsAndTaggedPacketsPartXI §1.1 | open head | yes | (a) sums, differences, constants for α finite; (b) Vanish and constants give PowerTag, transport along Carries under WAPI for K Galois |
| 3.12 | PressureLawsAndTaggedPacketsPartXI §1.3 | open head | yes | (a) Out, Copy (e equal, h not larger), tags of copies under WAPI; (b) spreads |
| 3.12 | RestrictionSpacesOfStations §1.4 | open head | yes | kits: basis indexed by Arch K, cost ≥ 0, |σ(b_τ)| ≤ e^cost |
| 3.12 | RestrictionSpacesOfStationsPartII §1.3 | open head | yes | coeff, act (0 on non-integral entries), coord_L, surcharge = log[K:ℚ] + cost + 1 and its three bounds |
| 3.13 | PressureLawsAndTaggedPackets §2.3 | open head | yes | Grading: flow laws, fresh desk (e = log#α, ht = 0), merge, image, kernel, block |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.2 | open head | yes | (a) reveals; (b) merges and products with e and ht; (d)(i) functions of vanishing maps; Check on point models |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.3 | open head | yes | (a) Out, Copy (e equal, h not larger), tags of copies under WAPI; (b) spreads |
| 3.14 | RestrictionSpacesOfStations §1.1 | open head | yes | rowHt = log⁺ of the row-sum size, integral matrices |
| 3.14 | RestrictionSpacesOfStationsPartII §1.3 | open head | yes | coeff, act (0 on non-integral entries), coord_L, surcharge = log[K:ℚ] + cost + 1 and its three bounds |
| 4.15 | RestrictionSpacesOfStations §1.6 | open head | yes | stamps (b ≤ 2a, t > 0, m(n) = ⌈nt⌉, the order s ≤ s′), slots, cells, μ_s(l, r), restrictions |
| 4.15 | RestrictionSpacesOfStations §1.7 | open head | yes | roofs and station parameters at G |
| 4.15 | RestrictionSpacesOfStations §3.11 | open head | yes | (b) radial views on [a, b]; (c) rank slice = difference of ranks |
| 4.15 | RestrictionSpacesOfStations §3.12 | open head | yes | sized on (s, k): k ≥ 0, val k ≼ 1, rank slice(l, r) = k·res μ_s(l, r) |
| 4.15 | RestrictionSpacesOfStationsPartII §1.1 | open head | yes | live slots; smaller slots of live slots are live; t moderate at d |
| 5.16 | PressureLawsAndTaggedPackets §1.4 | open head | yes | W(A), ghost_j, Deep, branch(v, j), signal; Check Deep_k(c, 0) |
| 5.16 | PressureLawsAndTaggedPackets §1.5 | open head | yes | worlds, labels, Hit, Tag (order 0 always holds), Carries over every l : X → A_inf |
| 5.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes | prisms at (v, J), |ghost_0(map u)| = e^(−μ), β(i) prime, PrismAPI |
| 5.16 | PressureLawsAndTaggedPacketsPartIV §3.7 | open head | yes | Rebates(G) under flow laws and Probing; route steps 1–3 hold meshes, panes, values and the coupon bound with the constant of 5.22 |
| 5.16 | PressureLawsAndTaggedPacketsPartXI §1.1 | open head | yes | (a) sums, differences, constants for α finite; (b) Vanish and constants give PowerTag, transport along Carries under WAPI for K Galois |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.1 | open head | yes | ind, len = μ·log ind/log q, lanes, the transfer of indices |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.4 | open head | yes | F = T[1/(πU)], ι, κ with κ(a) = ι(1 ⊗ a) |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.5 | open head | yes | congruence modulo x, I(x) = ι(x)·F |
| 5.16 | RestrictionSpacesOfStationsPartIV §2.9 | open head | yes | crates; (b) len(C(k, d), O) = k·d·n_K·μ |
| 5.16 | RestrictionSpacesOfStationsPartV §1.1 | open head | yes | meshes (err = e^δ − 1), atlases, chips, depth(P, h, i) = ⌈b_i·h/μ⌉, panes, scanners and fit; (c) the ceiling bounds |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes | prisms at (v, J), |ghost_0(map u)| = e^(−μ), β(i) prime, PrismAPI |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §4.9 | open head | yes | (a) branch kernels and products of powers; (b) tag rule; (c), (d) WAPI |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.4 | open head | yes | F = T[1/(πU)], ι, κ with κ(a) = ι(1 ⊗ a) |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.5 | open head | yes | congruence modulo x, I(x) = ι(x)·F |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.6 | open head | yes | lat(x) = O + I(x); (a) representatives in T |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.7 | open head | heading and definition read | forks and the focus f(x, y); used by 5.17 only through 3.10 |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.9 | open head | yes | crates; (b) len(C(k, d), O) = k·d·n_K·μ |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.10 | open head | yes | branch powers, stitching st, st(a) ≡ a_σ mod B_σ, congruence modulo X_j^m |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.12 | open head | yes | sep(j, m), (a) st maps into sep and representatives modulo X_j^m |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.15 | open head | heading and definition read | lanes and matrix maps A· |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.16 | open head | yes | cabins, c_X, g_X = I(c_X); (b) m = 0 gives g_X = F and every lattice above it is F |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.17 | open head | yes | realisations of branch messages; (d) two realisations differ by a map into g_X |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.1 | open head | yes | ind, len = μ·log ind/log q, lanes, the transfer of indices |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.4 | open head | yes | F = T[1/(πU)], ι, κ with κ(a) = ι(1 ⊗ a) |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.5 | open head | yes | congruence modulo x, I(x) = ι(x)·F |
| 5.18 | RestrictionSpacesOfStationsPartIV §3.10 | open head | yes | branch powers, stitching st, st(a) ≡ a_σ mod B_σ, congruence modulo X_j^m |
| 5.18 | RestrictionSpacesOfStationsPartIV §3.12 | open head | yes | sep(j, m), (a) st maps into sep and representatives modulo X_j^m |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.15 | open head | heading and definition read | lanes and matrix maps A· |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.16 | open head | yes | cabins, c_X, g_X = I(c_X); (b) m = 0 gives g_X = F and every lattice above it is F |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.17 | open head | yes | realisations of branch messages; (d) two realisations differ by a map into g_X |
| 5.19 | PressureLawsAndTaggedPackets §1.9 | open head | yes | setups over F, finite nonempty alphabets, H_x, e_x, PowerTag(κ, b, m), Vanish; lower orders and inner bands |
| 5.19 | PressureLawsAndTaggedPackets §2.5 | open head | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §4.9 | open head | yes | (a) branch kernels and products of powers; (b) tag rule; (c), (d) WAPI |
| 5.19 | PressureLawsAndTaggedPacketsPartIV §3.7 | open head | yes | Rebates(G) under flow laws and Probing; route steps 1–3 hold meshes, panes, values and the coupon bound with the constant of 5.22 |
| 5.19 | RestrictionSpacesOfStationsPartII §1.3 | open head | yes | coeff, act (0 on non-integral entries), coord_L, surcharge = log[K:ℚ] + cost + 1 and its three bounds |
| 5.19 | RestrictionSpacesOfStationsPartV §1.1 | open head | yes | meshes (err = e^δ − 1), atlases, chips, depth(P, h, i) = ⌈b_i·h/μ⌉, panes, scanners and fit; (c) the ceiling bounds |
| 5.19 | RestrictionSpacesOfStationsPartV §1.2 | open head | yes | lands |
| 5.19 | RestrictionSpacesOfStationsPartV §1.6 | open head | yes | len at a chip; req(X, Y)(v) = Σ_i (1/a_i − 1/b_i)·len_(v,i)(X, Y) |
| 5.19 | RestrictionSpacesOfStationsPartV §2.7 | open head | yes | rods, pens, r^* |
| 5.19 | RestrictionSpacesOfStationsPartV §2.8 | open head | yes | winds, gusts U^d, ballasts p^e |
| 5.19 | RestrictionSpacesOfStationsPartV §3.10 | open head | yes | rooms (order 0 at unlit chips), berths B_s(a); s.b ≤ b puts the pitch in the band |
| 5.19 | RestrictionSpacesOfStationsPartV §3.16 | open head | yes | messages and Note(s, r, M) |
| 5.22 | PressureLawsAndTaggedPackets §1.4 | open head | yes | W(A), ghost_j, Deep, branch(v, j), signal; Check Deep_k(c, 0) |
| 5.22 | PressureLawsAndTaggedPackets §1.5 | open head | yes | worlds, labels, Hit, Tag (order 0 always holds), Carries over every l : X → A_inf |
| 5.22 | PressureLawsAndTaggedPackets §1.6 | open head | yes | reads, tests, "determines at depth d", the order ≤ |
| 5.22 | PressureLawsAndTaggedPackets §1.7 | open head | yes | flows, contexts, Q, ent, Dom |
| 5.22 | PressureLawsAndTaggedPackets §1.8 | open head | yes | flow laws: Q(v,0,exact(d,f)) ≤ d·ent f for d ≥ 0; ent ≤ rangeLog |
| 5.22 | PressureLawsAndTaggedPackets §2.2 | open head | yes | Probing |
| 5.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes | prisms at (v, J), |ghost_0(map u)| = e^(−μ), β(i) prime, PrismAPI |
| 5.22 | RestrictionSpacesOfStationsPartIV §1.1 | open head | yes | ind, len = μ·log ind/log q, lanes, the transfer of indices |
| 5.22 | RestrictionSpacesOfStationsPartIV §2.9 | open head | yes | crates; (b) len(C(k, d), O) = k·d·n_K·μ |
| 5.22 | RestrictionSpacesOfStationsPartV §1.1 | open head | yes | meshes (err = e^δ − 1), atlases, chips, depth(P, h, i) = ⌈b_i·h/μ⌉, panes, scanners and fit; (c) the ceiling bounds |
| 6.20 | SimultaneousFeasibilityOfPrices §1.1 | open head | yes | grids with a finite type of colours and masses ≥ 0; codes, volumes |
| 6.20 | SimultaneousFeasibilityOfPrices §1.4 | open head | yes | (b) bundles, single, turn, Π |
| 6.20 | SimultaneousFeasibilityOfPrices §1.5 | open head | yes | scales (J, l, G, M, B, L), dust; (b) G ≤ G³ ≤ M |
| 6.20 | SimultaneousFeasibilityOfPrices §1.6 | open head | yes | rolls with a fair bit, coupons (src, fog, noise, dst, test, S), ask, palettes with accept |
| 6.20 | SimultaneousFeasibilityOfPrices §1.7 | open head | yes | (a) menus and extras; rkey_p |
| 6.21 | GlobalAndLocalRegisters §2.5 | open head | opening read | inputs with internal frame and scale G; the rest of the list not compared |
| 6.21 | GlobalAndLocalRegisters §3.7 | open head | yes | registers, many(w); (b), (c) |
| 6.21 | GlobalAndLocalRegisters §3.8 | open head | heading and statement read | the signature sig(z); 6.21 does not use it visibly |
| 6.21 | GlobalAndLocalRegisters §3.9 | open head | yes | (a) projects to; (b) cap; (c) Ore, count, fine |
| 6.21 | GlobalAndLocalRegisters §5.13 | open head | yes | mills; (v) zones of ores, images under projections, zone(prod) = product for fine ores, cap against dim |
| 6.21 | SimultaneousFeasibilityOfPrices §1.4 | open head | yes | (b) bundles, single, turn, Π |
| 4.15 | HyperfiniteLengthCategories §§4.9, 4.10, 4.11 | board design only | headings exist (spaces and legal elements; legality on internal types; closure rules) | not on main, no open pull request; statements not compared |
| 4.15 | HyperfiniteLengthCategoriesPartII §§1.2, 1.4, 2.6 | board design only | headings exist (scales; density of scales; residue field and residue map) | as above |
| 4.15 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.10, 3.12, 3.13 | board design only | headings exist (length categories; binary products; maps, images and kernels; injective and surjective maps) | as above |
| 6.21 | HyperfiniteLengthCategories §§4.9–4.12 | board design only | headings exist (4.12: packing) | as above |
| 6.21 | HyperfiniteLengthCategoriesPartII §§2.7, 4.12 | board design only | headings exist (small types; residue sums) | as above |
| 6.21 | HyperfiniteLengthCategoriesPartIII §§2.7, 3.12, 4.15, 4.17 | board design only | headings exist (detection and rank–nullity; maps and kernels; hyperfinite products; their dimension) | as above |
| 6.20 | SimultaneousArithmeticRealization §§2.8, 3.12, 3.13, 3.15 | not found in this checkout | not opened | see Not verifiable |

"open head" is the head of the open pull request that adds the roadmap, as the section check resolved it.

### The two checks

    depcheck: 156 roadmaps, 830 edges, 0 problem(s)
    sections: 0 finding(s) against 885d10c4fb52 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Filed text: 21 sections and the scope, status and notation paragraphs compared; departures: R01

On that line: in R01 the hypothesis of the filed §14(b) no longer reaches its second clause. The two citations of LinearFormsInLogarithms §3.3 (filed §§2 and 14) are carried as Mathlib citations because that roadmap may not be cited as a supplier; the package's report says so. The entropy and monotonicity citations of filed §§6, 10 and 11 follow the text to PressureLawsAndTaggedPacketsPartIV §1.1, with PressureLawsAndTaggedPacketsPartV §1.2 kept on the same *Needs:* lines. The route of filed §5 is carried with "=" where the filed route has "≤"; the equality follows from the reveal and implies the filed inequality.

## Not verifiable

- SimultaneousArithmeticRealization §§2.8, 3.12, 3.13 and 3.15 (used by 6.20(b)–(d)): the roadmap is neither on main, nor an open pull request, nor in the merge order, and no design of it is in this checkout; 6.20(b)–(d) were checked for internal consistency only.
- The HyperfiniteLengthCategories citations of 4.15 and 6.21: read as headings of the board designs; the statements used (legality, additivity of res on moderate arguments, rank–nullity, dimension of a hyperfinite product) were not compared.
- The T2 clauses (1.3(a), 5.16(a), (c), (d) and the submodule claim, 5.17(a), 5.22) name library steps in files that the sources cache does not hold (it holds Frost/Mark.lean only); the steps were checked for consistency with the cited supplier sections, not against the library.
- The Locators lines of every section but 1.1, for the same reason; and the claim that the primed clauses and the preorder remark have no declaration in the library.
- ObstructionToMixingPartIII §6.21, HyperfiniteLengthCategoriesPartV §1.2(d), GlobalAndLocalRegistersPartV §6.16(d) and the other citations of the Boundaries paragraph: prose about the family's headline, no *Needs:* edge; not opened.
- The claims of the Downstream consumers paragraph about what Parts II to V "are to use".

## Source issues

- none

Source independence: 8 passages compared with 2 sources (the README cites OAI26BSD by titles and numbers only; OAI26TSF Definitions 8.12, 8.14, 8.16, Example 8.15, the one-record estimate, Theorem 8.19 and the paragraph after it; OAI26lib Frost/Mark.lean), none shared beyond formulas and declaration names; largest share OAI26lib, 22 of 22 Locators lines (OAI26TSF 13 printed locators, OAI26BSD 5); contents not compared with OAI26lib: only one of its files could be read.

Research link: The sections restate tools of the formal proof of OAI26TSF Theorem 15.1 (OpenAI, 2026), with Theorem 8.19 for the supply, which the README's Summary says the same collection uses for zeros and ranks of elliptic curves over ℚ and for finiteness of Tate–Shafarevich groups; rests on the README and on OAI26TSF §§8.2 and 15.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are carried by the OpenAI collection's Lean library and two unrefereed preprints (OpenAI Math Release, 2026; venue read from the texts' own heads), which meets the tests of published mathematics, personal mathematics and importance. Field: number theory, mathematics. No cited author is the pull request's author.

## For the human reviewers

- **Scope.** SimultaneousArithmeticRealization, which 6.20 cites (§§2.8, 3.12, 3.13, 3.15), is not in the merge order and has no pull request; the package's report says it has three candidate designs. Its ids may still change.
- **Licence.** `side` and `chunk` in `Suggested.lean` carry the names the README's Locators give for declarations of openai/math (Rectangle/Tin.lean, Frost/Granule.lean; Apache-2.0 per the filed text). The files were not readable here, so the statements were not compared.
- **Not tested.** OAI26lib has the largest share of the locators, and each README section names one or two of its files; only Frost/Mark.lean was readable, so wording (part 1) and arrangement (part 2) were tested against that file alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a8b687f43707b4717731db9fbc180805372a474e", "job": "RT-InterpolationAtRetainedPlaces~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
