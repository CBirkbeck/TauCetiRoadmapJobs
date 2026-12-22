# PORT-NoPatchRuleByDiagonalization

- **Branch:** `roadmap/no-patch-rule-by-diagonalization`
- **Head commit:** `bc4377da8db0997ff340906138a542efc1d963bb` (`bc4377d`), "NoPatchRuleByDiagonalization: roadmap (README, Suggested.lean, metadata)", on main at `4e3ab09`.
- **Files:** `TauCetiRoadmap/NoPatchRuleByDiagonalization/README.md`, `TauCetiRoadmap/NoPatchRuleByDiagonalization/Suggested.lean`, `TauCetiRoadmap/NoPatchRuleByDiagonalization/metadata.toml`. Nothing outside the folder changed. There are no supplier additions (`additions.json` is `{"additions": []}`).

## Build

`lake build TauCetiRoadmap.NoPatchRuleByDiagonalization.Suggested`:

```text
Build completed successfully (2100 jobs).
```

There are 3 warnings, all `declaration uses 'sorry'`: lines 484 (`balanced_iff_exists_realises`), 516 (`not_hostDiagonal_and_phaseA_and_phaseB`) and 522 (`not_patchRule`). There is no other warning.

## Gate

```text
gate NoPatchRuleByDiagonalization: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
```

Dependency check (`gate --depcheck … --movable`):

```text
depcheck: 74 roadmaps, 263 edges, 0 problem(s)
```

Section check (`gate --sections … --base origin/main`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 4e3ab09dde15 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

This roadmap serves arithmetic end goals that other roadmaps state given named inputs. The first are the two statements of the planned DivisorClassesOnSurfacesOverFiniteFields: classes of line bundles span the Frobenius-fixed part of ℓ-adic H²(1) for smooth projective schemes of dimension at most 2 over finite fields, and abelian varieties over global function fields have finite Ш and satisfy the rank and leading-coefficient formula. These are reached modulo a prime, through the planar input of PlanarPricesInPositiveCharacteristic. The others are the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, reached in the dyadic reading through ArithmeticTensorProductFormula. The roadmap is the first of ten planned parts that write out the diagonal argument by which the patch rule fails. The patch rule says that every small patch of local rules on a map with four ports at each vertex is a short combination of disc-shaped pieces. The argument is stated once for both readings, the dyadic one and the one modulo every m ≥ 2:

- the three definitions in which the readings differ, and nearness with its comparison to the norm of the circle ℝ/μℤ;
- scales and the bit language;
- port maps, with flows, disks and open lifts along arbitrary lists of darts, panels with any number of terminals and cuts for arbitrary names;
- the values in a reading of soups, hosts, patches, bundles of kits and looms;
- the seven classes on maps and certificates, and the four inputs, as named statements.

From these the roadmap proves that the host diagonal, phase A and phase B cannot all hold, so the patch rule fails in every reading. ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §§2.1–2.5 state the two readings separately and give their inputs with locators only. Putting both readings in one text lets each later part prove its class or input once. `Suggested.lean` states three theorems:

- the failure of the patch rule in every reading (`not_patchRule`);
- the diagonal (`not_hostDiagonal_and_phaseA_and_phaseB`);
- the existence half of the socket theorem (`balanced_iff_exists_realises`).

The objects of ArithmeticTensorPricesPartII §8.1 that these theorems need are restated in the file.

## Dependencies that are still pull requests

- ArithmeticTensorPricesPartII (§8.1). Read at its open head `571f6d5`.
- PlanarPricesInPositiveCharacteristic (§§2.1, 2.2, 2.3, 2.4, 2.5). Read at its open head `36ed10d`.

Both come before this roadmap in the merge order (lines 521 and 524; this roadmap is line 526). PlanarMaps (§§1.1–1.2) and LaplacianSpectraAndSpanningTrees (§11.3) are on main.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the Lean form the brief asks for:

- it states three headline theorems with `sorry`, and only the definitions they need, each with a real body;
- it has no sorry'd data, no `set_option`, no padding and no `lemma`;
- its docstring names the conditional failure 5.1(b) as not stated, and says why;
- it imports individual Mathlib modules and no `TauCeti.*` module, since Tau Ceti has none of these objects.

I ran `#min_imports` on the file. It suggested replacing `Mathlib.Data.Int.Bitwise` by `Batteries.Data.Int`, an import of another package, which the brief does not allow. So I kept the Mathlib module and left the header unchanged. Every imported module exists at the pin (checked file by file under the pinned Mathlib).

**Signatures.** I put `#check @name` for all 61 declarations into one scratch copy and elaborated it once with `lake env lean`: exit 0, no error. I compared every elaborated type with its README statement. `balanced_iff_exists_realises` keeps `[Fintype V]` in its own signature. The two Layer 5 theorems depend only on `φ : Reading`, and `Reading.modulo` carries `2 ≤ m` itself. No binder was lost and nothing changed.

## Supplier replacements and duplication removals

There were none. Details of the checks:

- **Library declarations at the pin.** All of these exist at the pinned Mathlib and Batteries:
  - `ZMod` (`Mathlib/Data/ZMod/Defs.lean:138`);
  - `AddCircle.norm_eq` (`Mathlib/Analysis/Normed/Group/AddCircle.lean:70`);
  - `round_le` (`Mathlib/Algebra/Order/Round.lean:160`);
  - `norm_add_le` (`Mathlib/Analysis/Normed/Group/Basic.lean:101`, additive form);
  - `Nat.clog` (`Mathlib/Data/Nat/Log.lean:336`);
  - `Filter.atTop` (`Mathlib/Order/Filter/AtTopBot/Defs.lean:43`);
  - `Int.testBit` (`Batteries/Data/Int.lean:19`).

  `TauCeti.PermutationTriple.IsConnected` exists at the pinned Tau Ceti (`TauCeti/Combinatorics/PermutationTriple/Basic.lean:450`) and requires `n ≠ 0`, as 2.2 says.
- **Tau Ceti at the pin.** Searched by object: no port maps, Boolean circuits or derivations, soups, sockets or patch rule. Nothing to cite and nothing to delete.
- **Roadmaps on main.** `roadmaps grep` found nothing on main stating these objects (port maps, patch rule, sockets, soups and hosts, open lifts, two's-complement derivability, host diagonal). The hits for "soup", "open lift" and "area identity" on main are unrelated: wide-open lifts, energy–area and coarea identities.
- **Open pull requests.** I used the 65 checkouts listed and `roadmaps grep` across all open heads. The overlaps by object are:
  - **ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §§2.1–2.5.** These are the suppliers. The package already cites them for every object they define, and restates them only as instances of its wider carriers, which it owns: integer weights, arbitrary Δ, arbitrary lists of darts, b = 0 panels and general cuts.
  - **BooleanCircuitsAndBitArithmetic** (open; merge-order line 547, after this roadmap). Its derivations over B_max(4,w) (its §1.5) are the derivability of ArithmeticTensorPricesPartII §8.1, which this roadmap cites in 1.4. Its encodings with validity tests (its §7.2) are the presentations of the same section. This roadmap owns only easy functions, emissions, the standard presentations as definitions, and their monotonicity. It proves no gate count of a validity test. Being later in the order, BooleanCircuitsAndBitArithmetic cannot supply this roadmap, and this roadmap does not cite it. See "Unresolved".
  - **EdgeSeparatorsOfMinorSparseGraphs** (open; line 548, after this roadmap). Its §§1.1–1.2 develop (c, k)-minor-sparse multigraphs and their minor form in general. This roadmap's 2.2(b) is only the comparison, for port maps, of the k-sparsity of PlanarPricesInPositiveCharacteristic §2.2 with minors of LaplacianSpectraAndSpanningTrees §11.3. That roadmap names Parts II, III and IX of this programme as its consumers, not this part. No removal.
  - **RankTestsAndBlockApproximation, RankGapsOnThickCrosses** and the other close roadmaps in vocabulary: no shared object, as the package review found.
- **Lean names.** No declaration of `Suggested.lean` has the fully qualified name of a declaration in a readable roadmap. All are in `TauCetiRoadmap.NoPatchRuleByDiagonalization`, and neither supplier's `Suggested.lean` declares these objects.

## Small corrections made in the port

1. **Summary, first two sentences.** The opening named only DivisorClassesOnSurfacesOverFiniteFields's two statements as "the end goals". The other three end goals only appeared in the second sentence. The first sentence now names all of them, as the filed "Why it matters" does, with the shortest chain first. The second sentence gives the two chains ("the first two modulo a prime … the others in the dyadic reading"). No claim was added.
2. **Summary, how the roadmap sits.** The text said PlanarPricesInPositiveCharacteristic "supplies … port maps". Port maps themselves are those of ArithmeticTensorPricesPartII §8.1 (Conventions, "Inherited objects"). PlanarPricesInPositiveCharacteristic §2.2 supplies tests, limitation and sparseness on them. The sentence now says "tests, limitation and sparseness on port maps".
3. **4.1, *Needs:*.** (GA) is phrased with "easy" (accessible functions), and so is (MS) ("whose key is easy"). Easy functions are defined in 1.4, which the *Needs:* line did not list. It now reads "1.4, 2.3; PlanarPricesInPositiveCharacteristic §2.2; ArithmeticTensorPricesPartII §8.1", and the Layer 4 Dependencies match. This makes no cycle, since 1.4 needs only ArithmeticTensorPricesPartII §8.1.
4. **Exact supplier contracts, From Mathlib.** The contract gave `AddCircle`'s file as `Mathlib/Analysis/Normed/Group/AddCircle.lean`. That file holds its normed-group instance (line 45) and `AddCircle.norm_eq`, but `AddCircle` is defined in `Mathlib/Topology/Instances/AddCircle/Defs.lean` (line 189). The line now gives both.

The package README was already in the upstream order (Summary, Conventions, Layers 1–5, Downstream consumers, Scope and ownership, Exact supplier contracts, References), so no reordering was needed. `metadata.toml` (`topic = "math.CO"`, `core = true`) is the same as on the package and has the same shape as `TauCetiRoadmap/PlanarMaps/metadata.toml`. The roadmap builds combinatorics on finite maps, multisets and circuits, so it is core.

## Adversarial pass (values computed in this port)

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Summary end goals against filed "Why it matters" | the filed list | filed: 2 statements (DivisorClasses…) plus 3 roadmaps (zeros, rank, Ш). Old first sentence: 2; new: 5 | old opening incomplete | wording |
| 4.1 needs against its text | (GA) "accessible … easy", (MS) "key is easy" | "easy" is defined in 1.4 only; ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2 do not use the word | need missing | 1.4 added |
| `AddCircle.norm_eq` as the contract quotes it | the pinned statement | Mathlib: `‖(x : AddCircle p)‖ = |x - round (p⁻¹ * x) * p|`; README: abs(x − round(x/p)·p); x/p = p⁻¹·x in ℝ | agree | file locator of `AddCircle` |
| 1.2 Check "The circle" | modulus 3, u − u′ = 2.6 | 2.6/3 ≈ 0.867, round = 1, abs(2.6 − 3) = 0.4; 0.4 ≤ 0.4 holds, 0.4 ≤ 0.3 fails | true | none |
| 1.2 Check "(iii) needs c < a" | modulus 2, err(1) = 1/2 | abs(0 − 1/2) = 1/2, abs(1/2 − 1) = 1/2; abs(−1 − 2z) ≥ 1 > 1/2 for all integers z | true | none |
| 1.3 Check "A non-scale" | f = 10^5000, T = f + 1 | log₂(10^5000) = 5000·log₂10 ≈ 16609.6 > 16000; T^f ≥ f^f = 2^(f·16609.6…) > 2^(f + 1) = 2^T | not a scale, true | none |
| 1.3 Check "construction at t = 0" | u = 2·10^5000, T = 2^(4·10^5000) | T^f = 2^(4·10^5000·10^5000) = 2^(4·10^10000); 4·10^10000 < 2^(4·10^5000) = T | scale, true | none |
| 1.4 Check "Binary digits" | {0,…,4} on 3 digits | ¬(b₂ ∧ (b₁ ∨ b₀)) on 000…111: 1,1,1,1,1,0,0,0, which is exactly the values below 5; one gate of arity 3 ≤ 4 | true | none |
| 2.1 Check "Port order matters" | (1,0),(0,1),(−1,0),(0,−1) | port order: wedges 1, 0, −1, 1, 0, 1, sum 2; order 0,2,1,3: 0, 1, −1, −1, 1, 0, sum 0 | not a disk along 0,2,1,3, true | none |
| 2.1 Check "Reversal" | (0,−1),(−1,0),(0,1),(1,0) | wedges −1, 0, 1, −1, 0, −1, sum −2 | true | none |
| 2.2 Check "Two one-vertex maps" | α = (0 1)(2 3), then (0 2)(1 3); σ = (0 1 2 3) | σα = (0 2)(1)(3): χ = 1 − 2 + 3 = 2; σα = (0 3 2 1): χ = 1 − 2 + 1 = 0 | true | none |
| 3.1 Check "Modulo 2 is not dyadic" | C_0 = 0, C_1 = 1 | dyadic 2^(−1)·1 = 1/2; modulo 2, [−1 = 0]·1 = 0; all pins at weight 1: 1 | true | none |
| 3.2 Check "Why s > 0" | one vertex, one state of weight −1, messages (0,0) | Z = −1; empty piece value 1; dyadic Σ_j 2^(e_j) ≥ 0 ≠ −1; modulo m, m − 1 copies give m − 1 ≡ −1 | true | none |
| 3.3 Check "Coincident keys" | sockets (0,0),(0,0),(0,0),(1,1) | involutions of {0,1,2} fixing 3: identity, (01), (02), (12), so 4; (1,1) pairs with no (0,0) | true | none |
| 3.4 Check "The empty family" and "Coefficients" | r = 0, j = 0; c(τ) = 1, j = −1, −2 | left side ω(0)·1 = 1; not err-near 0 since err < 1 (1.2(b)(iv)), so κ(0,0) = 1, i.e. every l(δ) ≥ 0. Exponents 0 and −1: dyadic 1 and 1/2, modulo 2 1 and 0 | true | none |
| 4.1 Check "The budget of (MS)" | f(n) = B(10^24·32^n) | f(n)^32 = 2^(32·10^24·32^n·T) = 2^(10^24·32^(n+1)·T) = f(n + 1); f(n) ≥ 2^T ≥ 4096 | true | none |
| 4.2 Check "Types A and B" | caps N·B(10^1000 + 10^20), N·B(10^1000 − 10^899) | ratio 2^((10^20 + 10^899)T) = B(10^20 + 10^899) > 1; natural subtractions 10^1000 − 10^900 and 10^1000 − 10^899 are positive, so no truncation in `Soup.SmallA` or `Soup.SmallB` | true | none |
| 5.1(a), `not_hostDiagonal_and_phaseA_and_phaseB` | dyadic μ = 2; modulo m ≥ 2 | 1/4 + 1/4 = 1/2; abs(1 − μz) = 1 at z = 0 and ≥ μ·abs(z) − 1 ≥ 1 otherwise; 1 > 1/2 | contradiction closes; `Reading.modulo` carries 2 ≤ m | none |
| `balanced_iff_exists_realises` | V empty; one record (a,b),(b,a),(c,c),(c,c); a socket (a,b), a ≠ b, without (b,a) | empty: both sides true (the empty partner map is involutive, `Realises` is vacuous); balanced and realised by pairing 0–1; unbalanced and no realisation | both directions agree | none |
| `PatchRule` modulo m | e_j = 0, w ≥ 1, L, H > 2M, M > 0 | −Lw ≤ 0 ≤ (H + M)w; (−L + M)w < 0 < Hw, so pieces are at width 1000w | true | none |

## Unresolved

- **BooleanCircuitsAndBitArithmetic (open) names this roadmap as a consumer.** Its Summary and Downstream consumers list "NoPatchRuleByDiagonalization, Part I: derivations (1.5) over B_max(4,w), and the encodings of 7.2–7.4" as a planned consumer, which makes it a supplier of this roadmap. In the merge order it comes after this roadmap (547 against 526), so this roadmap cannot cite it. This roadmap takes derivability and presentations from ArithmeticTensorPricesPartII §8.1, which is earlier. That entry is that roadmap's to correct, either by dropping Part I from its consumers or by reading the use as a comparison, as its own Scope does for ArithmeticTensorPricesPartII. This roadmap needs no change.
- **Summary length.** The overview before `## Conventions` is about 585 words, against "up to about 500" for a long roadmap. Each paragraph carries an item the shape asks for (end goals and chains; what is built; four headline statements; neighbours; guide to the layers), so I did not cut content.
- **Inherited, not verified.** As in the package reviews, nobody verified exhaustively the claim of 1.1 that exactly two proofs of the library split by the reading. Nobody kernel-checked the library's assembly terms either. Statuses stay as filed.
- **Pull-request text.** Nothing in the pull requests, reviews or files read was an instruction, and nothing was suspicious.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 (readings; nearness; where the readings differ) | 1.1, 1.2; Conventions "Readings" | reworded |
| §2 (scales; notation peak, gap) | 1.3; Conventions "Notation" | reworded |
| §3 (the bit language) | 1.4 | derivability, presentations and fastness: cited: ArithmeticTensorPricesPartII §8.1. Easy functions, emissions and standard presentations reworded |
| §4 (port maps and the area identity) | Layer 2 introduction, 2.1, 2.2 | reworded. Limited maps and k-sparseness: cited: PlanarPricesInPositiveCharacteristic §2.2. Flows, disks and open lifts along any list, and panels with b ≥ 0, stated here |
| §5 (soups and hosts) | 3.1, 4.2 | definitions: cited: ArithmeticTensorPricesPartII §8.1. Values in a reading and §5(d) reworded as 3.1(a) |
| §6 (local rules and the patch rule) | 3.2 | reworded |
| §7 (sockets, kits, decks, slabs, compression) | 3.3, 3.4 | reworded |
| §8 (looms) | 3.5 | reworded |
| §9 ((OL), (SR), (NS), (PC)) | 4.1 | cited: PlanarPricesInPositiveCharacteristic §2.2(a)–(d) |
| §10 (cuts; (CS), (GA), (MS)) | 2.3 (cuts for arbitrary names and K ∈ ℕ); 4.1 | cuts reworded. Classes cited: PlanarPricesInPositiveCharacteristic §2.2(e)–(g); this port added 1.4 to the needs of 4.1 |
| §11 (phases, host diagonal, four inputs) | 4.2, 4.3 | reworded |
| §12 (the failure of the patch rule) | 5.1, 5.2 | reworded. Statuses as filed: 5.1 in full given the named statements; 5.2 holds as far as Parts II, III, V and VIII–X prove them |
| §13 (the manuscripts) | Scope and ownership (last paragraph); References | reworded in the roadmap's own words, a copied passage carried as its facts (RT-NoPatchRuleByDiagonalization~2b/F01 of the package) |

The end goal of the filed "Why it matters" is carried by the Summary's first two sentences, now naming all five end goals (small correction 1 above). No filed statement is `NOT CARRIED`, and no package report has a `corrected:` row.

## Beyond the filed text

This port adds nothing mathematical. It adds the need of 4.1 on 1.4, the second Mathlib file for `AddCircle`, and two wording corrections in the Summary. Everything else beyond the filed text was added in the package and is listed in its reports:

- the circle comparison (1.2(a)) and the API of nearness;
- the Checks of every section;
- flows with values in ℚ and the coordinate statement (2.1(d));
- the comparisons with combinatorial maps and minors (2.2);
- the instance statements of 3.1(b), 3.2, 3.4 and 4.2(a), and the relations of 4.3;
- the pin form of the diagonal (4.2(b));
- the full kits of decks as a target (3.3(b));
- the finiteness statements of 3.4 and 3.5.

## Doubts about the filed text

None new. I did not reopen OAI26lib at commit 25d68c0 in this port: the statuses rest on the package reviews' reading of the named files and declarations, recorded in `reports/REV-PKG-NoPatchRuleByDiagonalization~2.md`, and they stay as filed. The filed misprint the package records (the header of D/SeparatorSpec.lean calls K polynomial where 1025^(32768a)·(8a + 1) is exponential in a) is still stated as such in 4.1 (CS).


Pull request: #7807 (roadmap/no-patch-rule-by-diagonalization at bc4377d)
