# Review of NoPatchRuleByDiagonalization (pull request #7807 at bc4377d)
**Verdict:** accepted

**Summary.** Accepted: an independent second pass over the unchanged head found no error in the mathematics, the source locators or the supplier citations, and the three Lean theorems say what the README says and what the library's `bal_tab`, `diagonal_impossible` and `no_patch` say at commit 25d68c0. There are two small corrections (the *Needs:* lines of 3.2 and 4.1 omit 2.1; one sentence of a Check in 3.2 has no clear referent) and one format note on the description; none blocks. Two questions go to the author, and a licence question and the fact that the library was read and not built are left to the human reviewers.

## C01 — The *Needs:* lines of 3.2 and 4.1 omit 2.1, which both sections use

A scheduler reading these lines may start 3.2 or 4.1 before 2.1, and then two Checks cite facts that are not yet there. The Check "Why s > 0" of 3.2 (line 283) takes the empty map of 2.1(c) as a piece for 0 legs, and the Lean `Piece` is built on `PortMap.Connected` and `PortMap.IsDisk`, which the README lists under 2.1; the *Needs:* line of 3.2 (line 275) names 1.1 and the suppliers only. The Check "b ≥ 1 in (PC)" of 4.1 (line 396) uses the panel with no terminal of 2.1; the *Needs:* line of 4.1 (line 390) names 1.4 and 2.3.

Adding 2.1 to both lines and to their entries under Dependencies (lines 370 and 457) repairs it. No cycle arises: 2.1 needs only ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2. The head is the one the previous review read, so this correction stands as it did there.

## C02 — In the Check "Every value of the legs" of 3.2, "what make it hold" has nothing to refer to

The Check (line 281) ends "The masks of PlanarPricesInPositiveCharacteristic §2.3(f) are what make it hold." The only candidate for "it" is the expansion at values of the legs that do not fit in w bits, and by 5.2 the patch rule holds in no reading, so a reader cannot tell which statement the masks secure. The masks serve where a patch rule is derived: in PlanarPricesInPositiveCharacteristic §3.2 (from an exact resolution) and in the step of ArithmeticTensorPricesPartII §8.1(b), where they make the pieces vanish at such values. Saying that ("in the derivations of the rule, PlanarPricesInPositiveCharacteristic §3.2 and ArithmeticTensorPricesPartII §8.1(b), the masks of §2.3(f) give the expansion at these values") would be exact.

## N01 — One sentence of the description ends in a colon with nothing after it

The paragraph after the summary block ends "the dyadic one and the one modulo every m ≥ 2:" and the next paragraph begins "Roadmap folder …". A full stop, or the list that was meant, would close it.

## Questions for the author

- The Summary (line 3) and Downstream consumers (line 510) say the failure reaches the statements on zeros, rank and Ш in the dyadic reading "through ArithmeticTensorProductFormula". Which section of that roadmap, or of a planned part of it, uses the failure? Its README at the head of its open pull request cites neither this roadmap nor ArithmeticTensorPricesPartII §8.1 nor the crossing rule; its Summary speaks of modular prices that later parts of its family are planned to state. The filed text gives the same chain, so this is a question and not a correction.
- ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.4 carry the inputs as targets of their own ("Prove, as the inputs …"), and 4.3 plans their routes for Parts V and VIII–X of this roadmap. Which roadmap's item is meant to record the proof of, say, the host diagonal once it is formalised? The later parts are not in this pull request, so I could not read how they answer it.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 readings, expansion | modulo 2 vs dyadic at e = −1; x = 3; J empty; a = 1, b = −1 | ω: 1/2 vs 0; 2·1 + 1 = 3 dyadic only, 3 ≡ 1 mod 2 only; empty: x = 0 vs m ∣ x; ω(1)ω(−1) = 0 < 1 = ω(0) | holds; = D/Flavor.lean (cash, modulus, Expands) | none |
| 1.2 nearness (a), (b)(i)–(iv) | m = 1, 2, 3, 4; a = b = c = 1; empty index set | m = 1: \|1 − 1\| = 0, (iv) fails; m = 2: \|−1 − 2z\| ≥ 1; m = 4: \|2 − 4z\| ≥ 2; 2.6 mod 3: 0.4 | holds; = Near.trans, sum_budget, trans_budget, diag; `AddCircle.norm_eq` has no hypothesis on p | none |
| 1.3 scales | t = 0; T = f + 1 | t = 0: 2uf = 4·10^10000 < 2^(4·10^5000); T = f + 1: T^f ≥ 2^(16609 f) > 2^(f + 1) | holds; = Scale.exists_large (u ≥ max(t, 2f), T = 2^(2u)) | none |
| 1.4 bit language | {0,…,4}; {0}; z = −1; M = 0 | 3 digits, invalid words b₂ ∧ (b₁ ∨ b₀); clog 2 1 = 0; every digit of −1 is 1; clog 2 0 = 0 | holds; list form of `Derivable` equals the library's inductive Makes | none |
| 2.1 flows, disks, panels | square in orders 0123, 0213, reversed; paired darts; repeated dart; b = 0 | areas 2, 0, −2 (six wedges each); flows (a, −a, 0, 0), both sides 0; repeated dart: only flow 0, no open lift | holds; `area` here = library's area (wedge linear in second argument) | none |
| 2.2 maps and minors | α = (01)(23), (02)(13) with σ = (0123); empty map; path u–v–w | σα = (0 2)(1)(3): χ = 1 − 2 + 3 = 2; σα = (0 3 2 1): χ = 0; torus flows area 2·wedge(a, b); 2 arcs, 1 edge | holds; PlanarMaps face permutation is σ·α | none |
| 2.3 cuts | repeated names; K = 0; keys 2, 2, 0 vs 0, 0, 2 | 0 ≤ 2 + 2k; K = 0 only on the empty map; block {u, v} of key 2 has names 0, 1; 0, 0, 2: a·0 ≤ 3 + 2k | holds; = Cut of D/SeparatorSpec.lean, field by field | none |
| 3.1 soups, hosts, (a) | pins C₀ = 0, C₁ = 1; empty multiset; count of multisets | 1/2 dyadic vs 0 mod 2; empty: ω(0)·1 = 1; C(r + cap, cap) ≤ (r + 1)^cap; 2^(nNL/2) wirings | holds; = Soup.val_by_pin, Host.val_eq_one_add | none |
| 3.2 patch rule (touched by C01, C02) | s = 0 patch of weight −1; w = 0, w ≥ 1 modulo m; s ≤ 4 modulo m | −1 ≠ Σ 2^e; m − 1 empty pieces; (−L + M)w < 0 < Hw; one vertex with m·2^(2ws) ≤ 2^(1000w) states meets s ≤ 4, so only many legs obstruct | holds; `PatchRule` = library PatchRule, CanExpand, Piece.Bounds; neither vacuous nor trivially false | C01, C02 |
| 3.3 sockets, decks | (a,b),(b,a),(c,c)²; (0,0)³,(1,1); lone (a,b); V empty | 2 realisations; 1 + 3 = 4 involutions; none; empty map realises the empty multiset | holds; = bal_tab, Map.Match.unique, Deck.full | none |
| 3.4 bundle values, compression | r = 0 at j = 0 and j < −D; c(τ) = 1 at j = −1, −2; one-vertex slab; Δ = ℕ | 1 vs κ(0, 0) forces l ≥ 0; empty tuple forces rejection below −D (g = −1, l = D fits); κ: 1, 1 and 1/2, 0; slab ±1 | holds; = Compression, HasCompression, CostGate.coeff | none |
| 3.5 looms | no marks; empty multiset; two inputs | N ≥ 1 marked labels needed: value 0; empty multiset weavable, valid nowhere; marked label at p carries x(p) | holds; = Loom.Checks, Loom.Valid, Loom.val | none |
| 4.1 classes (touched by C01) | (PC) at b = 0; (MS) budget; (CS) constant | b = 0: clauses clash on the four-stub vertex; f(n)^32 = f(n + 1); Q = 2a, b = 4Q: 1025^(32768a)(8a + 1) | holds; = DiskSpec, SeparatorSpec, SeparatorGraded, MesoSpec | C01 |
| 4.2 phases, host diagonal | caps A vs B; fast A ⇒ fast B; quantifier order | factor B(10^20 + 10^899); B(1000) ≤ B(30000), B(10^200) ≤ B(10^600); host before soup | holds; = PhaseA, PhaseB, HostDiagonal | none |
| 4.3 inputs | classes taken by each library term | I2: PanelCert, OpenLift, SparseGenus, Separator; I3: SparseGenus, Meso; I1, I4: none | holds; = the four stepFlavor declarations | none |
| 5.1(a) diagonal (headline) | μ = 2, z = 1; every μ ≥ 2; thresholds | 1/4 + 1/4 = 1/2 < 1 ≤ \|1 − μz\|; scale at max(T_A, T_B) by 1.3 | holds; = diagonal_impossible; no one-tactic proof | none |
| 5.2 `not_patchRule` (headline) | dyadic and modulo m; K small | s ≤ 4 never refutes the rule, so the failure needs large K; library: ¬PatchRule for every flavour | holds as far as the suppliers' inputs; = no_patch; no one-tactic proof | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ArithmeticTensorPricesPartII §8.1 | yes, open head | yes: ε-nearness modulo 2 | |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.1 | yes, open head | yes: (iv), and composition in its API | |
| 1.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes: scales, processors, inputs | |
| 1.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes: derivability, presentations, fastness, point charges | |
| 2.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes: maps, the area identity along distinct stubs | signed areas, factor 2 |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes: flows, open lifts, panels with b ≥ 1 | |
| 2.2 | PlanarMaps §§1.1 and 1.2 | yes, main | yes: σ, fixed-point-free α, face permutation σ·α; connectedness | |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes: minor models with connected disjoint branch sets | |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes: 200(#s + k) arcs, limited maps, its one-vertex Check | |
| 2.3 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes: cuts for distinct names and K ≥ 1 | |
| 3.1 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.1 | yes | yes: soups, hosts; (i), (ii), integrality | |
| 3.2 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §§2.1 and 2.3 | yes | yes: the rule and its bounds; (v); pieces, masks (f) | |
| 3.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes: kits, assembly condition, balance | |
| 3.4 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.1 | yes | yes: gates, slabs, compression; (iii) | |
| 3.5 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes: scales; tests on environments | |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2; ArithmeticTensorPricesPartII §8.1 | yes | yes: (a)–(g), K = 1025^(32768a)(8a + 1) | |
| 4.2 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.4 | yes | yes: (a), (d), (e); (a_m), (d_m), (e_m) | |
| 4.3 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §§2.2 and 2.4 | yes | yes: inputs without class hypotheses; classes | |
| 5.2 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.5 | yes | yes: (a)–(e), route step 1; failure at every m ≥ 2 | |

- Previous review: it had no finding; its small correction (C01 here) and its format note (N01 here) stand unchanged, the head being the same commit.
- Source locators: all 16 Locator lines of the 15 sampled sections and 5.1 checked against 33 modules of OAI26lib fetched at 25d68c0 (21 read at the cited declarations, 12 searched for the proof terms), and OAI26 §16 against its text (printed page 77 in the contents and running head). No `sorry` or `axiom` in the 12 proof modules searched.
- Library declarations opened at the pins: Mathlib `AddCircle.norm_eq` (Analysis/Normed/Group/AddCircle.lean), `round_le` (Algebra/Order/Round.lean), `Nat.clog` (Data/Nat/Log.lean), `ZMod` (Data/ZMod/Defs.lean), `AddCircle` (Topology/Instances/AddCircle/Defs.lean); Batteries `Int.testBit` (Batteries/Data/Int.lean); Tau Ceti `TauCeti.PermutationTriple.IsConnected` (Combinatorics/PermutationTriple/Basic.lean). Tau Ceti has no port map, soup or patch rule; the three same-name library leads (`Valid`, `LocalRule.Small`, `Balanced`) are other objects.
- Cross-roadmap citations resolved: every *Needs:* citation (table above), PlanarMaps and LaplacianSpectraAndSpanningTrees on main, the two other suppliers at their open heads. Neither supplier's `Suggested.lean` declares scales, soups, hosts or a patch rule.
- Automatic checks: all passed. Dependency check: `depcheck: 76 roadmaps, 269 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4e3ab09dde15`, ArithmeticTensorPricesPartII read at its open head. No change outside the folder. `metadata.toml`: math.CO with `core = true`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/NoPatchRuleByDiagonalization/Suggested.lean` gives three `sorry` warnings only (lines 484, 516, 522). The elaborated signatures agree with the README and lose no binder. The probes `simp`, `rfl`, `tauto`, `simp` with the definitions unfolded, and `exact?` close none of the three theorems.
- Filed text: 13 sections compared (board issue 40685); departures: none. §§5, 9 and 10 are carried partly as citations of ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2; the cited soups do not ask for a coordinate, which the filed §5 itself records; the filed kit with its heat is 3.3's kit together with "kit with heat"; the filed citations of PlanarPricesInPositiveCharacteristic follow that text to its present §§2.1–2.5 and Layer 3.
- Fingerprints: no unit of the folder changes; the roadmap is new.

Downstream use: 5.2 `not_patchRule`, 4 clauses: reading φ → 1.1 `Reading`; PR_φ → 3.2 `PatchRule` (pieces on 2.1 `PortMap.IsDisk`, `PortMap.Connected`; expansion 1.1; Mathlib `Filter.atTop`); the inputs → ArithmeticTensorPricesPartII §8.1(a), (c), (d), (e) and PlanarPricesInPositiveCharacteristic §§2.4, 2.5 through 4.3(a); contradiction → 5.1(a).
Downstream use: 5.1(a) `not_hostDiagonal_and_phaseA_and_phaseB`, 4 clauses: HD_φ, PA_φ, PB_φ → 4.2 (values 3.1; smallness and fastness of ArithmeticTensorPricesPartII §8.1, restated in Lean); a scale beyond both thresholds → 1.3; composition of nearness → 1.2(b)(i); final inequality → 1.2(b)(iv).
Downstream use: 5.1(b), the conditional failure the later parts discharge, 3 clauses: (I1_φ)–(I4_φ) → 4.3 (with CP_φ of 3.4); the classes (OL), (SR), (PC), (CS), (MS) → 4.1; conclusion → 5.1(a). Not in Lean; the module docstring gives the reason (the classes and the compression property would have to be restated), which holds at the suppliers as they are.

Overlap check: read PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, BooleanCircuitsAndBitArithmetic, EdgeSeparatorsOfMinorSparseGraphs and RankTestsAndBlockApproximation. The dyadic definitions and inputs are owned by ArithmeticTensorPricesPartII §8.1 and cited here; the residue reading, the classes, the inputs and the failure modulo m are owned by PlanarPricesInPositiveCharacteristic §§2.1–2.5 and cited here; this roadmap owns the statements with the reading as a parameter and the wider carriers of 2.1, 2.3 and 3.2–3.4. BooleanCircuitsAndBitArithmetic, later in the merge order, names this roadmap as a consumer of its derivations; nothing else is shared.

Source independence: 27 passages compared with 2 sources (the 16 Locator sections against their modules; the headers or docstrings of Map.lean, Disk.lean, PatchSpec.lean, PatchLocal.lean, GrammarKnit.lean, GrammarSpec.lean, Near.lean, SeparatorSpec.lean, DSL.lean and Final.lean against Layer 2, 2.1, 3.2, 3.3, 3.4, 1.2, 2.3, 1.4 and 5.1; OAI26 §16 against Scope and ownership), none shared beyond standard names; largest share OAI26lib, all but two of the source citations; contents compared with OAI26lib's folder D: independent, a folder of modules having no chapter order and the layers following the *Needs:* lines.

Research link: by the README's Summary and its suppliers, 5.2 is the diagonal step of the OpenAI collection's argument (OAI26lib, FF/NoPatch.lean and D/Final.lean, OpenAI 2026); PlanarPricesInPositiveCharacteristic §3.3 derives from it that the crossing has no exact resolution modulo m, and ArithmeticTensorPricesPartII §8.1 the failure of the two-error crossing rule.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments …") meets published mathematics, personal mathematics and importance and fit: every headline and central notion is carried by openai/math, lean/OAI (folder Diagonal and FF/NoPatch.lean), read at 25d68c0. Field: combinatorics of port maps, partition functions and Boolean circuits, which is mathematics. No cited author or owner matches CBirkbeck.

## Not verifiable

- 1.1 says that exactly two proofs of the folder D split by the reading. Both named proofs do (D/Clip.lean, D/GrammarExpand.lean); that no other does needs all 76 modules, of which 33 were read or searched.
- That the library's proofs of the classes and inputs are complete: the library was read as text and not built. The 12 proof modules searched contain no `sorry` or `axiom`; their imports were not followed.
- 4.3 says that the threshold of the term for (I2_φ) is not made explicit: the term obtains it from a lemma of D/GrammarStep.lean (`plan`) whose statement was not read.

## Source issues

- **Error** in OAI26lib at D/SeparatorSpec.lean, module header: the source says the block size K is polynomial in the shrink parameter; it should be exponential, the term of D/SeparatorConstruction.lean (HasSeparator.assemblyStep) being 1025^(32768a)·(8a + 1); affects nothing.
- **Misprint** in OAI26lib at D/Near.lean, module title: the source says the approximation is modulo even integers; it should be modulo multiples of the flavour's modulus, any m ≥ 2 in the residue flavour, as its definition has it; affects nothing.

## For the human reviewers

- Licence: `Suggested.lean` follows OAI26lib's Lean closely (`Reading` and Flavor, the fields of `Soup`, `Piece` and `PatchRule` against D/PatchSpec.lean, the three theorems). The openai/math repository is Apache-2.0 with its copyright placeholder unfilled; the cited files carry no header.
- Not tested: OAI26lib, which carries every headline, is machine-written and unrefereed and was read as text at 25d68c0, not built; `not_patchRule` is stated without hypotheses on that basis and on the suppliers' inputs.
