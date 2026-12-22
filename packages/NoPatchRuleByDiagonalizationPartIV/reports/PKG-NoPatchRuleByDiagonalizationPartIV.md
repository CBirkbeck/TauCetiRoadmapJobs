# PKG-NoPatchRuleByDiagonalizationPartIV

Package of the accepted design (review REV-DESIGN-NoPatchRuleByDiagonalizationPartIV~3: accepted, 0 findings, 2 small corrections, 3 format notes). This package does not re-plan. It writes the README in final form and applies the review's five notes. It also adds `Suggested.lean`, `metadata.toml` and `additions.json`.

Files written:

- `packages/NoPatchRuleByDiagonalizationPartIV/README.md`
- `packages/NoPatchRuleByDiagonalizationPartIV/Suggested.lean`
- `packages/NoPatchRuleByDiagonalizationPartIV/metadata.toml`
- `packages/NoPatchRuleByDiagonalizationPartIV/additions.json`

`packages/NoPatchRuleByDiagonalizationPartIV/sources.toml` is unchanged: no new source is cited. `design/plan.json` is unchanged.

## Headline theorems

All the headline theorems are statable at the pins, and all are stated in `Suggested.lean` with `sorry`.

| headline | README | status | Lean name |
| --- | --- | --- | --- |
| Derivations are equations: bits derived in k steps are the value of an equation system with k unknowns and exactly one solution at every input | 5.2 | stated (the general form; the first bullet is its case x = identity) | `EquationSystem.exists_of_derivable` |
| The slab theorem: a fast weighted enumeration with \|γ\| ≤ 1 is the value of a slab within size (b + k + 6)⁴ and width w + 10 | 6.4 | stated | `exists_slab` |
| Pairwise lifting: with helper words, agreement in every pair of columns forces R(x) and y = H(x) | 7.2 | stated | `Presentation.exists_helpers_agreesPairwise_iff` |
| Permissions at short addresses: one table of permissions decides it | 7.3, first bullet | stated, for every numbering of the pairs and every injective placement of the address bits | `Presentation.exists_permissions` |
| The order of monomials in a tower | 8.1(a) | stated | `Grade.value_lt_value` |
| The order of monomials at a scale (the filed statement) | 8.1(b) | stated | `Grade.scaleValue_lt_scaleValue` |

Definitions added only to make these statable:

- `EquationSystem`, with `EquationSystem.Ref`, `EquationSystem.read` and `EquationSystem.value` (README 5.1).
- `AgreesPairwise` (7.1).
- `Presentation.row`, the row V(x, y), and `Presentation.request`, the word Q_i(x, y) (7.2, 7.3).
- `Grade`, `Grade.value`, `Grade.Precedes` and `Grade.scaleValue` (8.1).

A roadmap file imports no other, so the supplier objects these statements use are restated from NoPatchRuleByDiagonalization §§1.3, 1.4, 2.1, 3.2 and 3.4. Each is copied from that roadmap's `Suggested.lean` at #7807 head 665c444 where it has one. The panel and the slab, which that file does not declare, follow its README §§2.1 and 3.4. The restated objects are:

- `Derivable`, `IntDerivable`, `Presentation`, `Presentation.bitSet`, `Presentation.Fast`;
- `PortMap`, `PortMap.Connected`, `PortMap.IsFlow`, `wedge`, `area`, `totalArea`, `PortMap.IsDisk`, `PortMap.IsPanel`;
- `LocalRule`, `LocalRule.Small`;
- `Slab`, `Slab.value`, `Slab.Within`;
- `Scale`, `Scale.B`, `Scale.N`.

No declaration has a fully qualified name of another roadmap's declaration. Everything sits in `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIV`.

The panel, slab and slab value were checked against OAI26lib: `Map.Panel` in D/Disk.lean, extraction lines 79–84; `Slab` and `Slab.value` in D/GrammarSpec.lean, lines 40–70; `Map.Match` in D/GrammarSocket.lean, line 195. `LocalRule.Small` was checked against D/PatchLocal.lean, lines 39–43. They agree with Part I's definitions: |wt| ≤ 1 is the same as wt ∈ {−1, 0, 1} on ℤ, and `Nat.card` is the same as `Fintype.card`.

The headline statements were checked against their library forms:

- 5.2 against `Makes.realize_from` (D/DSLRealize.lean, line 1174) and `WirePlan` (line 1036).
- 6.4 against `Codec.Fast.slab` (D/DSLGrid.lean, line 351): λ easy into the word presentation means every bit of cost k, and γ is given through `Digits`.
- 7.2 and 7.3 against `JointPairs.lift` (D/DSLLift.lean, line 205) and `JointPairs.realize` (line 274).

## What the README could not support

Nothing. `Suggested.lean` omits:

- the second bullet of 7.3 (easiness of the requests), which is an API fact;
- the non-headline targets, which the module docstring and the README's Conventions name.

## Notions moved down from later roadmaps

**6.5, grids are panels, with the area form 6.5(a).** This is the design's `gaps` entry `grids-are-panels`. It belongs with the disc theory of NoPatchRuleByDiagonalizationPartII. That roadmap comes after this one in the merge order (Part IV at line 548, Part II at line 550), so the statement is made here, with a sentence saying where it belongs. It is recorded in `additions.json` as a section of this roadmap: supplier `NoPatchRuleByDiagonalizationPartIV`, id 6.5, no unit file.

**For the maintainer: Part II duplicates it.** The board package of NoPatchRuleByDiagonalizationPartII (its accepted design, which has been packaged and reviewed) states the same objects:

- the area form as its 1.1(a) and (c);
- grids as panels as its 5.2.

Its downstream-consumer list names this roadmap as a consumer of its 5.2. Part II is later in the merge order, so this roadmap is the earlier owner and cannot cite Part II without an UPWARD edge. The repair belongs to Part II: cite NoPatchRuleByDiagonalizationPartIV §6.5 there, and drop Part IV from its consumers of 5.2. This README says, in its downstream consumers and its Scope, that Part II is to cite 6.5.

## Review notes applied

| note | applied |
| --- | --- |
| C01 (later parts written as existing) | The Downstream consumers now say that Parts V, IX and X are "planned as roadmaps of their own" and "are to apply". Part II "comes after this roadmap" and "is to cite" 6.5, in 6.5 and in the Scope too. The Scope writes "is to write" for the (GA) route of Part IX and "is planned for" for Part V's sorting. The Summary writes "planned" for the end-goal roadmaps (all of them are board packages, not on main) and for the ten parts. |
| C02 (8.1 Check names the wrong alternative) | It now reads "satisfy the third alternative (n = n′, b < b′, with t = 0 < h and e = 2 ≤ h)". Recomputed: v = 2·3⁰·2⁰·4⁰ = 2 and 1·3⁰·2¹·4⁰ = 2; T^h = 9 > B = 2. |
| N01 (section sign on Needs lines) | All 22 occurrences of "NoPatchRuleByDiagonalization N.m" now carry §. The double citations are merged: "NoPatchRuleByDiagonalization §§1.4 and 3.1" in 4.6 and "§§3.2 and 3.4" in 6.3, on their Needs lines and in Dependencies. |
| N02 ("from the third on") | Now "every digit z_i with i ≥ 3 being 1". Check: −6 = …11010, so z_0..z_4 = 0, 1, 0, 1, 1. |
| N03 (3.5's Needs lacks 1.3) | 1.3 is added to the Needs line and to the Dependencies. The route names "one ∧ of 1.3(iii)". |

Other edits:

- The Summary is tightened, from about 750 tokens to about 690, counting symbols. Its headline statements are unchanged in content. The 8.1 headline is now phrased by "the first entry at which the grades differ"; it is checked below. The list of the ten parts moved from the Summary to the Scope.
- Added the Conventions bullet **Formal statements** and a "Lean: …" sentence in 5.1, 5.2, 6.4, 7.1, 7.2, 7.3 and 8.1.
- 8.1 now defines "g precedes g′ below h" (the five alternatives with e′ ≥ 1, as filed) and states (a) and (b) with it.
- 3.2's comparison and the Scope add BooleanCircuitsAndBitArithmetic §6.3, the same B₂ count for the n low bits. This was found in the duplication sweep.
- From Mathlib now lists the declarations `Suggested.lean` uses. From NoPatchRuleByDiagonalization notes the restated definitions.

## Duplication sweep

Every definition and theorem was checked by object against:

- the roadmaps on main;
- the open roadmap pull requests (the `roadmaps grep` tool, 438 heads);
- the board packages of the family;
- the pinned Mathlib and Tau Ceti.

| object | where looked | result |
| --- | --- | --- |
| derivability, presentations, easiness, emissions, fastness, monotonicity, cost 0, word presentation fast at #I | NoPatchRuleByDiagonalization §1.4 (#7807 at 665c444) | owned there, cited (as in the design) |
| circuits, composition, juxtaposition, derivations over a basis, gate equations, pairwise form, two's complement, adder | BooleanCircuitsAndBitArithmetic §§1.3–1.5, 3.1, 3.5, 4.2, 5.1 (#7729 at 9cb6560) | owned there, cited |
| comparison, equality, two's-complement arithmetic, multiplication, lookup, encodings | BooleanCircuitsAndBitArithmetic §§5.3–5.5, 6.1, 6.3, 7.1–7.3 | counted there over B₂; the costs here are over B_r and derived here; comparisons in prose (§6.3 added) |
| fast soups | ArithmeticTensorPricesPartII §8.1 (#6991 at 571f6d5) | owned there, cited; its monotonicity (4.6) is stated nowhere else (NoPatchRuleByDiagonalization 4.2 Checks uses it "by 1.4") |
| amounts at grades, arithmetic of amounts | PlanarPricesInPositiveCharacteristic §2.2(f) | a different "grade" (the class (GA)), named in the Scope via NoPatchRuleByDiagonalization §4.1; no overlap with Layer 8 |
| area(a ++ b), reversal, negation of the area form | `roadmaps grep` over main and open heads: no match; NoPatchRuleByDiagonalization §2.1 defines area but states no identity | owned here (6.5(a)); the Part II board package duplicates it (above) |
| grids as panels | open heads: none; Part II board package 5.2 | owned here (above) |
| equation systems with a unique solution, pairwise agreement, grades and the order of monomials, grid realisations, slabs | Mathlib and Tau Ceti at the pins (searched for Boolean derivation, gate, port map, slab, wedge and pairwise objects) | nothing; Tau Ceti has comparator networks (`TauCeti/Combinatorics/ComparatorNetwork/Basic.lean`) and none of these |

**Removals: none.** The design had already cited every supplier-owned object, and the sweep found nothing new for this roadmap to delete.

**Ownership against open pull requests.** I checked all 80 listed in the scratch list through the `roadmaps grep` and `roadmaps show` tools, as above. The closest roadmaps by vocabulary (NoPatchRuleByDiagonalization, BooleanCircuitsAndBitArithmetic, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, NEXPNotSubsetPPoly, AlgebraicCircuitsAndValiantsClasses) are as the design review found. `overlaps.md` lists no pull request that changes this roadmap and no dropped id.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary headline, order of monomials (reworded) | each of the five alternatives read as "first differing entry smaller, later exponents < h, coefficient ≤ h, no bound when the difference is in e"; identical grades | n: b, t < h, e ≤ h; b: t < h, e ≤ h; t: e ≤ h; e: none; identical grades: only e = 0, and then e′ = 0 fails e′ ≥ 1 | same as 8.1(a) | reworded |
| 8.1(a) with `Grade.Precedes` | exhaustive, n ≤ 2, b, t ≤ h + 1, e ≤ h + 2: (h, T) = (1, 2), (2, 3), (3, 4) with B = T^h, N = B^h; degenerate h = 0, T = B = N = 1 | qualifying / total pairs: 2,511 / 11,664, 12,768 / 57,600, 48,000 / 202,500, 2,268 / 11,664; failures 0, 0, 0, 0 | holds | stated with the defined relation |
| 8.1(b) | toy scale, 10^5000 replaced by 2 (f = h = 2, T = 5, B = 2⁵, N = 2^1024); chain h < T, T^h ≤ B(1), B(1)^h ≤ N, fT < T² < B(1)² | 12,768 / 57,600 qualify, 0 failures; 25 < 32, 25 ≤ 32, 2^10 ≤ 2^1024, 10 < 25 < 1024 | holds | reworded |
| 8.1 Check C02 | h = 2, T = 3, B = 2, N = 4 | Precedes holds (third alternative); values 2 and 2; T^h = 9 > 2 | negative control true | wording |
| 8.1 Check "e ≤ h is needed" | h = 2, T = 3, B = 9, N = 81; (0,0,1,3), (0,1,0,1) | Precedes false (e = 3 > 2); dropping e ≤ h: values 9 and 9 | negative control true | none |
| Conventions, digits witness (N02) | −6, 5 | −6: 0,1,0,1,1,…; 5: 1,0,1,0,0,…; −(−6) − 1 = 5 | holds | wording |
| 3.5 route (N03) | — | the image test is (below 2^(len c)) ∧ (a code): one gate, the "+1" of 3(⌈log₂ m⌉ + 3) + k + 1 | Needs complete | 1.3 added |
| `Derivable`, `IntDerivable` | width 0 (r = 4), parity of five coordinates; z = −1 | one step reads ≤ 4 arguments, so two steps; −1 has every digit 1, each a constant, cost 0 | as Part I §1.4 | restated |
| `Presentation.Fast` | the one-point set by no bit; {0,1,2} by two digits | card 0 ≤ k, test the constant 1 (cost 0); test ¬(u₀ ∧ u₁), one gate, so fast at k ≥ 2 | as Part I §1.4 | restated |
| `EquationSystem` (5.1) | k = 0; t₀ = ¬t₀; t₀ = t₀ | Fin 0 → Bool has one element, so `solution_iff` holds trivially; ¬: 0 solutions, identity: 2, so neither has a `solution` field | the uniqueness is a field | new |
| 5.2 `EquationSystem.exists_of_derivable` | x not injective (σ ≠ σ′ with x σ = x σ′); I empty; k = 0 | derived bits are functions of x(σ) by induction, so y σ = y σ′ is forced; I empty forces A = ∅ through `hx`; k = 0 makes the outputs input or constant references | holds | stated |
| `PortMap.IsPanel` | one vertex with four stubs, b = 0 and b = 1 | b = 0: flows exposed on [] vanish, both sides 0; b = 1: u(v,1..3) = 0 and the vertex sum gives u(v,0) = 0, both sides 0; r 0 = v, stub | panel in both cases, as Part I §2.1 and §3.4 Checks | new (per Part I §2.1) |
| `Slab.value` | Part I's one-vertex slab: terminal 0, two states of weights 1, −1, bits 0, 1, messages (0,0) | value 1 at x = 0 and −1 at x = 1; without the terminal clause, 0 at both | agrees with Part I §3.4 Checks; the terminal clause is needed | new (per Part I §3.4) |
| 6.4 `exists_slab` | b = 0; α empty; a one-point α fast at 0 with γ = 1 | Fin 0 → Bool has one x, value Σ_a γ(a); α empty, value 0; 1 at the empty word | consistent with 6.3 Checks | stated |
| `AgreesPairwise` (7.1) | parity on {0,1}³, row 000 | agrees through 001, 010, 100; R(000) = 0 | as 7.1 Check | new |
| 7.2 `Presentation.exists_helpers_agreesPairwise_iff` | Ξ = {0,1}² with R = x₀ ∧ x₁; {0,1}³ with (x₀ ⊕ x₁) ∧ x₂; {0,1}² with three steps; q = 4; H = gate arguments padded | 64, 2048 and 16384 pairs (x, y), 0 disagreements; the one-point Ξ with k = 0 and R false agrees vacuously, so K ≠ ∅ is needed | holds | stated |
| 7.3 `Presentation.request`, `Presentation.exists_permissions` | the three cases above plus AND with 3 spare positions; random numbering of pairs and random injective positions; m = 9, 9, 25, 25 pairs, clog = 4, 4, 5, 5, n = 12, 15, 13, 13 | 0 disagreements in each; i < m ≤ 2^clog (9 ≤ 16, 25 ≤ 32), so the address digits fix i | holds for every choice | stated |
| 7.3 hypothesis k ≥ 1 | k = 0 with R a code bit, on {0,1}² and {0,1}³ | 4 and 8 pairs, 0 disagreements | k ≥ 1 is only the library's way to K ≠ ∅; kept as filed (an unused-hypothesis remark, not a finding) | none |
| `Grade.Precedes` | g = g′ = (0,0,0,0) | without e′ ≥ 1, the e = 0 alternative would assert 0 < 0 | e′ ≥ 1 is needed and present | new |
| `Scale`, `Scale.B`, `Scale.N` | — | the same fields as Part I §1.3; N = 2^(B(10⁶)) = 2^L | restated | restated |

**Context check.** Every `sorry`'d theorem carries its hypotheses in its own signature. I put `#check @name` for all 38 declarations in one scratch copy, elaborated it once and compared the types with the README statements:

- Each theorem has every binder explicit: `[Fintype V]` on `PortMap.IsDisk` and `PortMap.IsPanel`; `hc`, `hlab`, `hγ` and `hγ1` on `exists_slab`; `hR`, `hq` and `hK` on 7.2; `hR`, `hq` and `hk` with a numbering and a positions embedding on 7.3; `hT`, `hB` and `hN` on 8.1(a).
- No section variable is silently dropped.
- Nothing changed after the check.

**Generality.** The README and the Lean agree:

- 5.2: I and J are arbitrary sets.
- 6.4: α is any set; a presentation forces it to be finite, and the sum is a `finsum`.
- 7.3: "for every choice" of numbering and positions. An injection of the ⌈log₂((len c + k)²)⌉ + 2q positions into n exists exactly when n is at least that number, so the README's hypothesis on n is the existence of the embedding.

`Presentation.Index : Type`, as in Part I, is the one universe restriction. It is harmless.

## Elaboration

Command: `lake env lean <Suggested.lean>`, run from the content checkout. The final file gave:

- 6 warnings `declaration uses 'sorry'`, at lines 146, 275, 303, 328, 370 and 398 (the six theorems);
- no other message.

The imports are the `#min_imports` suggestion, with `Batteries.Data.Int` replaced by `Mathlib.Data.Int.Bitwise`; the gate refuses another package. The import list is:

- `Mathlib.Algebra.BigOperators.Finprod`
- `Mathlib.Algebra.Group.End`
- `Mathlib.Algebra.Order.Group.Unbundled.Abs`
- `Mathlib.Algebra.Ring.Rat`
- `Mathlib.Data.Fintype.Pi`
- `Mathlib.Data.Fintype.Prod`
- `Mathlib.Data.Int.Bitwise`
- `Mathlib.Data.Nat.Log`

There is no `set_option`, no sorry'd data, no `#eval` and no `lemma`.

The gate's own scans, run read-only with the worker's Python, came back empty:

- the README identifiers missing from `Suggested.lean`;
- the Lean hygiene scans;
- the imports against the pinned Mathlib and Tau Ceti;
- LaTeX, process residue, pull-request numbers, private paths, layer ids, target ids and long fences.

`additions.package_problems` returned no problem.

## Dependency check

```
depcheck: 78 roadmaps, 279 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The roadmap is already in the merge order (line 548), after all its suppliers.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalization (#7807 at 665c444); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against cb16fe9842df (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README found no cross-roadmap citation and no Lean name missing anywhere.

## Supplier citations

Read at the heads named above. These sections are unchanged from the design except for the section signs. They were confirmed again:

- NoPatchRuleByDiagonalization §§1.3, 1.4, 2.1, 3.1, 3.2, 3.4, 3.5 and 4.1 exist, with the headings and content the contracts describe.
- BooleanCircuitsAndBitArithmetic §§1.3, 1.4, 1.5, 3.1, 3.5, 4.2 and 5.1 exist and state what is used: the circuit bullet; the laws and pullback of §1.5; the unique solution; the pairwise form with n + s ≥ 1 and q ≥ r; |z| ≤ 2^n on n + 2 bits; 2n gates over B_r, r ≥ 3. The same holds for the comparisons §§3.4, 5.3–5.5, 6.1, 6.3 and 7.1–7.3.
- ArithmeticTensorPricesPartII §8.1 exists and defines fast soups.

## Supplier additions

`additions.json` has one record: `grids-are-panels`, supplier `NoPatchRuleByDiagonalizationPartIV` (this roadmap), layer "Layer 6: Grid realisations, grids as panels and the slab theorem", id 6.5, title "Grids are panels". It has no unit under `additions/`.

No addition is made to another roadmap. Every supplier (NoPatchRuleByDiagonalization, BooleanCircuitsAndBitArithmetic, ArithmeticTensorPricesPartII) is still an open pull request, and the one statement found missing belongs to a later roadmap.

## Metadata

`topic = "math.CO"`, `core = true`, as for NoPatchRuleByDiagonalization. What this roadmap builds is combinatorics on finite structures:

- Boolean derivations with costs;
- presentations;
- integer arithmetic on digits;
- port maps with the area identity, slabs and partition functions;
- grids;
- an order on monomials.

It serves a number-theoretic programme. It is not a theoretical-computer-science roadmap of complexity classes, which is why BooleanCircuitsAndBitArithmetic, a classical circuit text, leaves the key out while this part keeps it.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope paragraph (parts, ownership, BCBA classical content) | Summary (the fourth of ten parts), Scope and ownership (the ten parts listed) | reworded; Part I citations follow that text to its present numbering (§2 → §1.3, §3 → §1.4, §4(c) → §2.1, §5 → §3.1, §6(a) → §3.2, §7(e) → §3.4, §8 → §3.5, §10(b) → §4.1) |
| Statuses (T1, proved in the Lean development; Checks and comparisons written here) | Conventions "Reading the library"; each section's "Proved in OAI26lib at …" and "Route detail: in full" | same |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded: Part I ids as above; Part II §7 → 6.5 here (moved down; Part II's own numbering for it is now 5.2, and it comes later); BCBA lettering → its numbers (1(c) → §1.5, 2(a)–(b) → §§1.3–1.4, 3(a) → §3.1, 3(c) → §3.3, 3(d) → §3.4, 4(b) → §4.2, 5(a) → §5.1, 5(c)–(e) → §§5.3–5.5, 6(a) → §6.1, 7(a) → §7.1, 7(b) → §§7.2–7.3) |
| Notation and conventions | Conventions; 1.1(a) (circuit reading) | reworded |
| §1 (a)–(h), Route, Check | 1.1–1.8 | same, as in the design (1.1(b), 1.2–1.8); pullback and the first two rules of 1.2 cited: BooleanCircuitsAndBitArithmetic §1.5 through 1.1; cost 0 of A and constants cited: NoPatchRuleByDiagonalization §1.4 |
| §2 (a)–(d), Route, Check | 2.1–2.4 | same; "word set at #I" cited: NoPatchRuleByDiagonalization §1.4 |
| §3 (a)–(e), Route, Check | 3.1–3.5 | same; 3.5's Needs line gains 1.3 (a need of the filed route, not a change of statement) |
| §4 preamble, (a)–(f), Route, Check | Layer 4 opening, 4.1–4.6 | same; monotonicity of emission and "0 at cost 0" cited: NoPatchRuleByDiagonalization §1.4 |
| §5 (a)–(c), Route, Check | 5.1–5.3 | same; Lean: 5.1 `EquationSystem`, 5.2 `EquationSystem.exists_of_derivable` |
| §6 (a)–(d), Route, Check, paragraph on looms | 6.1–6.4, Checks, 6.1 Comparison | same; "a panel by Part II §7" → 6.5 (moved down); Lean: 6.4 `exists_slab` |
| §7 (a)–(d), Route, Check, Comparison | 7.1–7.4 | same; Lean: 7.1 `AgreesPairwise`, 7.2 and the first bullet of 7.3 |
| §7 Needs: addition to BCBA §3 (pairwise form) | cited: BooleanCircuitsAndBitArithmetic §3.5 | cited: BooleanCircuitsAndBitArithmetic §3.5, which states it with n + s ≥ 1 and q ≥ r, rows over all inputs; this roadmap's 7.2 is its form with input bits repeated as words, over the codes |
| §8(a) Lemma | 8.1(b) | reworded: the five alternatives with e′ ≥ 1 are named "g precedes g′ below h" and the lemma is stated with that name; same hypotheses and conclusion; the general tower form 8.1(a) stands beside it as in the design; Lean `Grade.scaleValue_lt_scaleValue` |
| §8 Check | 8.1 Checks | same |
| §8(b) Remark | 8.2 Remark | same (a remark, not a statement) |
| "Not in this entry" | Scope and ownership | same |
| Why it matters (end goal) | Summary, first paragraph | reworded; the end-goal roadmaps are called planned, as they are board packages |
| Known sources | References; `sources.toml` | same work, key OAI26lib |

## Beyond the filed text

Added in this package:

- the Conventions bullet "Formal statements" and the "Lean: …" sentences;
- the name "precedes below h" in 8.1;
- the BooleanCircuitsAndBitArithmetic §6.3 comparison in 3.2;
- the list of the ten parts in the Scope;
- `Suggested.lean`, with the definitions it restates from NoPatchRuleByDiagonalization and its own (`EquationSystem`, `AgreesPairwise`, `Presentation.row`, `Presentation.request`, `Grade`, `Grade.Precedes`, `Grade.value`, `Grade.scaleValue`).

The rest is as listed in the design report:

- the circuit reading 1.1(a);
- 6.5(a);
- 8.1(a);
- 8.2;
- the variant of 5.3;
- the computed Checks;
- the consumers.

## Doubts about the filed text

- §7(c) asks k ≥ 1. The statement also holds for k = 0 when the presentation has at least one code bit (computed: 0 disagreements on {0,1}² and {0,1}³ with R a code bit). The hypothesis is the formal library's way to a nonempty set of columns. It is kept as filed.
- No filed statement was found false.

## Suspicious text

None. No input contains an instruction addressed to the reader.
