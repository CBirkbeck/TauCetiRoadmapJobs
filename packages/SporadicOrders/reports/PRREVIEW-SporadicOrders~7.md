# Review of SporadicOrders (pull request #5319 at 9998ec0)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 100 changed lines since `32c9f79`. The folder is unchanged since the previous review; the new §1.3 (the stabilizer of a letter in `M24`, its order 10200960, and the number of letters each element fixes as a function of its order) was recomputed from scratch and is correct as stated: its table, its four route steps and its seven Checks agree with a full enumeration of two letter stabilizers, and every library name it cites exists at the pins. There are no findings. There are five small corrections, two of them on untouched text for a separate pull request, and one format note; none blocks. The description's sentence on the K3 contract, wrong at the previous head, is now true. One fact is left for the human reviewers.

## C01 — Step 1 of §1.3 applies a Tau Ceti instance on Tau Ceti's carrier to the carrier of §1.1 without identifying the two

`TauCeti.Sporadic.M24.isPretransitive` is an instance for `TauCeti.Sporadic.M24`, while §1.3 is stated for "the carrier `M24` of 1.1", which `Suggested.lean` declares as its own constant. An implementer must first prove the two subgroups equal, and Scope and ownership (line 559) says carriers are identified by data, not by name.

They are equal: both are the closure of the same two permutations. In a copy of `Suggested.lean`, `M24 = TauCeti.Sporadic.M24` elaborates from `TauCeti.Sporadic.M24_def` and two `decide +kernel` equations between the generators, and the instance then transfers along it. One sentence in step 1 (line 342) would do: "The carrier of 1.1 is Tau Ceti's `TauCeti.Sporadic.M24`: both are the closure of the same two permutations (`TauCeti.Sporadic.M24_def`)", with `TauCeti.Sporadic.M24_def` added to the *Needs:* line.

## C02 — §1.3 is statable at the pins, but neither `Suggested.lean` nor the overview mentions it

§1.3 is the one target of this roadmap that another roadmap consumes as open work, yet the module docstring still describes the file as the orders and the surjections ("Every headline theorem is statable at the pins"), and the overview's guide says Layer 1 "defines the ten models from their ATLAS files and proves their orders" (lines 49–50). A reader of either does not learn that the target exists.

Both statements elaborate when appended to `Suggested.lean`, with only the `sorry` warnings; neither closes by `simp` or `decide`:

```lean
theorem card_stabilizer_M24 (x : Fin 24) :
    Nat.card (MulAction.stabilizer M24 x) = 10200960 := sorry

theorem card_fixedBy_stabilizer_M24 (x : Fin 24) (g : MulAction.stabilizer M24 x) :
    (orderOf g, Nat.card (MulAction.fixedBy (Fin 24) g)) ∈
      ({(1, 24), (2, 8), (3, 6), (4, 4), (5, 4), (6, 2), (7, 3), (8, 2), (11, 2), (14, 1),
        (15, 1), (23, 1)} : Finset (ℕ × ℕ)) := sorry
```

Would either add the two declarations and name them in §1.3, or say in the docstring that §1.3 is a supporting target stated only in the README; in both cases add a clause on §1.3 to the overview's guide to Layer 1.

## C03 — The sentence handing the comparison with the `M23` carrier to CFSGBasicProperties P1 points at a milestone that does not plan it

§1.3 says (lines 338–339) "comparisons of carriers are CFSGBasicProperties P1's, as Scope and ownership records". On main, P1 is Layer 6 of CFSGBasicProperties: §6.2 consumes the ten carriers, §6.3 builds four further models, §6.4 proves simplicity. None compares a point stabilizer of `M24` with the 23-point `M23`, and the word "stabilizer" does not occur in that layer. The consumer does not need the comparison: it takes M₂₃ to be the stabilizer itself.

Would write: "The stabilizer is not compared here with the 23-point carrier `M23` of 1.1; its consumer does not need that comparison."

## C04 — Untouched text: README.md, §2.2 (lines 467–470): the route omits the two lemmas that carry the closure through the homomorphism

The route says the range "is the closure of the `τᵢ` by `PresentedGroup.toGroup.of` and `PresentedGroup.closure_range_of`". That step also needs `MonoidHom.range_eq_map` (`Mathlib/Algebra/Group/Subgroup/Ker.lean`) and `MonoidHom.map_closure` (`Mathlib/Algebra/Group/Subgroup/Map.lean`), both at the pin. Name them in the route, on its *Needs:* line and in the Layer 2 Dependencies, in a separate pull request.

## C05 — Untouched text: README.md §§1.1, 1.2, 2.2 and Suggested.lean: Tau Ceti at the pin proves all twenty headline theorems, and the roadmap does not say so

At the Tau Ceti pin `f98bd9c`, `TauCeti.Sporadic.card_<Name>` and `TauCeti.Sporadic.exists_surjective_<Name>` exist for all ten names (under `TauCeti/GroupTheory/SpecificGroups/Sporadic/` and `…/CFSG/Sporadic/`). The README items carry no *In Tau Ceti:* line and `Suggested.lean` restates all twenty with `sorry`. In a separate pull request: name the carriers and theorems on *In Tau Ceti:* lines under 1.1, 1.2 and 2.2, and either drop the twenty restatements or keep them as the transfer from Tau Ceti's carriers to the file's.

## N01 — §1.3 does not list all of its inputs

The *Needs:* line (lines 383–388) omits four Mathlib lemmas the route uses: `orderOf_dvd_natCard` (every prime of an order divides 10200960), `orderOf_pow_orderOf_div` (`g ^ (n / r)` has order `r`), `MulAction.stabilizer_smul_eq_stabilizer_map_conj` (the conjugate stabilizers of step 2) and `Subgroup.orderOf_coe` (the order in the stabilizer is the order as a permutation). The Layer 1 Dependencies (line 423) and "From Tau Ceti" (line 591) name none of §1.3's Tau Ceti and Sylow inputs. Step 4's exclusions of orders 12 and 28 also use `m_1 ≥ 1` (the element fixes `x`) and that `m_3`, `m_7` are multiples of 3, 7; a clause saying so would help.

## Verified sound

Head `9998ec0`, merge base `32c9f79`, main `2c85d3b` (the folder on main equals the merge base). Pins: Mathlib `9a422c5`, Tau Ceti `f98bd9c`. Products are Mathlib's, `(σ * τ) x = σ (τ x)`; letters are `0, …, 23`. All values below were computed in this review.

| Statement | Instances tried | Values computed (README / computed) | Result |
| --- | --- | --- | --- |
| §1.3, order of the stabilizer | `x = 0`, `x = 23`; stabilizer chain of `⟨a, b⟩` | README 10200960; computed 23·22·21·20·16·3 = 10200960 = 244823040/24 = 2⁷·3²·5·7·11·23, both letters | holds |
| §1.3, the table | all 10200960 elements of each of the two stabilizers | orders exactly {1,2,3,4,5,6,7,8,11,14,15,23}; fixed letters 24,8,6,4,4,2,3,2,2,1,1,1 with no exception | holds |
| §1.3, wrong variant: count on the 23 other letters | same enumeration | would give 23 at order 1 and 0 at orders 14, 15, 23; README's 24 and 1 exclude it | pinned |
| Step 1 | `MulAction.index_stabilizer_of_transitive`, `Subgroup.card_mul_index` opened | index = 24; `Nat.card S · 24 = 244823040` | holds |
| Step 3, `P₂` | a subgroup of order 128 of the stabilizer of 0, by closure | 1, 35, 76, 16 elements of orders 1, 2, 4, 8 fixing 24, 8, 4, 2 | matches step 3 and the Check |
| Step 3, odd primes | enumeration | no element of order 9, 25, 49, 121, 529 or 16; orders 3, 5, 7, 11, 23 fix 6, 4, 3, 2, 1 | holds |
| Step 4, pairs of primes | all 15 pairs under `m₁ ≤ min`, the two congruences | {2,3}→{2}, {2,7}→{1}, {3,5}→{1}; the other 12 pairs → ∅ | holds |
| Step 4, orders 12, 28 | `m₁+m₂=2, m₁+m₃=4`; `m₁+m₂=1, m₁+m₇=4`, with `m₁ ≥ 1` | 12: m₁=1, m₂=1 odd; 28: m₁=1, m₇=3 not a multiple of 7 | holds (N01) |
| Check `a * b` | direct | order 23, fixes {0}; `b * a` fixes {3} instead | holds, pins the product order |
| Check `b` | direct | order 3, fixes {6,7,10,11,19,21} | holds |
| Check `g` | direct | g: 8, {20,22}; g²: 4, {9,19,20,22}; g⁴: 2, {2,4,9,13,19,20,21,22} | holds |
| Check `h` | direct | h: 14, {7}; h²: 7, {4,7,12}; h⁷: 2, 8 letters; periods m₁,m₂,m₇,m₁₄ = 1,2,7,14 | holds |
| Check: stabilizer hypothesis needed | `a`, `g⁴` | `a`: involution, 0 fixed letters; `g⁴`: involution, 8 | holds, discriminates |
| Check: class counts, Burnside | enumeration, `x = 0` | 1, 3795, 56672, 318780, 680064, 850080, 1457280, 1275120, 1854720, 1457280, 1360128, 887040; sum 10200960; weighted 20401920 | holds |
| Carrier identity (C01) | copy of `Suggested.lean` | `M24 = TauCeti.Sporadic.M24` elaborates; the pretransitivity instance transfers | holds |
| Downstream paragraph | K3SurfacesAndSymplecticBoundedness at this head | *Needs:* of §6.10 (line 917) and §6.11 (line 931) cite SporadicOrders §1.3; contract (line 1427) consumes §§1.1–1.3 | holds |
| Headline theorems (unchanged) | elaboration; Tau Ceti pin | 20 `sorry` warnings only; all 20 exist in `TauCeti.Sporadic` | C05 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.3 route (lines 338–339) | CFSGBasicProperties P1 (Layer 6) | yes, on main | no: no comparison of a point stabilizer with `M23` there | C03; not a *Needs:* item |
| Downstream consumers (lines 515–518) | K3SurfacesAndSymplecticBoundedness §§6.10, 6.11 | yes, at this head (lines 911, 925) | yes: both *Needs:* lines cite §1.3 | a consumer, not a supplier |
| §1.3 *Needs:* | Tau Ceti `TauCeti.Sporadic.M24.isPretransitive` | yes, `CFSG/Sporadic/Mathieu/TwentyFour/PermutationModel.lean` | yes, for Tau Ceti's carrier, equal to 1.1's | C01 |

- Previous review (accepted, no findings): its remark on the description's K3 sentence is repaired (the K3 contract now names `TauCeti.Sporadic.M24`, `.isPretransitive` and `card_M24`); its other five remarks stand, since the folder is unchanged, and are C01–C05 and N01 here.
- The change: README only, 100 insertions, 0 deletions; one heading added (1.3, unused at the merge base), none removed or retitled; no layer removed, renamed or added; `Suggested.lean` unchanged; no `gap:` token and no "must provide" contract added; nothing changed outside the pull request's own ten folders.
- Library declarations opened at the pins: 13 Mathlib names of the *Needs:* line (`Index.lean`, `FixedPoints.lean`, `Perm/Cycle/Type.lean`, `Sylow.lean`, `PGroup.lean`, `Dynamics/PeriodicPts/Defs.lean`), the 4 of N01, the 2 of C04; Tau Ceti `M24`, `M24_def`, `M24.isPretransitive`, `card_M24` and the 20 theorems of C05.
- Seeded sample: 1.3 falls in the change and was verified by computation (it cites no source); 0.1–0.3, 1.1, 1.2, 2.1, 2.2 are untouched and unaffected. The generators of `Suggested.lean` and of Tau Ceti's `M24.a`, `M24.b` agree (cycle by cycle, and by the elaborated equality).
- Automatic checks: all pass on this head. Dependency check output: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. `lake env lean` on `Suggested.lean`: exit 0, exactly 20 `sorry` warnings.
- Lean probe: the two statements of C02 and the equality of C01 elaborate in a copy; `simp` and `decide` do not close the order statement. No section binder is involved.
- Pull request text against this head: the SporadicOrders row of the table (§1.3 for K3SurfacesAndSymplecticBoundedness), the note on where the Mathieu request is answered, the note on the K3 contract, and "FiniteTwoTransitiveGroups cites SporadicOrders Layers 0 and 1" (its line 1173 on main) are all true.
- Downstream use: K3SurfacesAndSymplecticBoundedness §§6.10–6.11, M₂₃ as a point stabilizer with its fixed-letter numbers, 4 clauses: faithful `M₂₄ ≤ S₂₄` → §1.1 (`TauCeti.Sporadic.M24`); its order → §1.2 (`TauCeti.Sporadic.card_M24`); stabilizer of order 10200960 → §1.3 step 1; fixed letters by order → §1.3 steps 2–4.

Overlap check: read CFSGBasicProperties, FiniteTwoTransitiveGroups, CFSGStatement; nothing shared. The letter stabilizer of `M24` and its table are stated nowhere else on main, at the open heads or in the pinned Tau Ceti (its `10200960` is the order of the 23-point `M23`); FiniteTwoTransitiveGroups and CFSGBasicProperties consume this roadmap's layers.

Source independence: changed passages only; 13 passages of §1.3 (statement, table, four steps, seven Checks) and the consumer paragraph compared with 2 sources (the ATLAS `M24` files' data as Tau Ceti records it, and the consumer's contract citing Mukai (0.2)), none shared; §1.3 cites no source; largest share [atlas]; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–2 check that the sporadic presentations used for the classification of finite simple groups do not collapse (CFSGBasicProperties). §1.3 is the permutation character of M₂₃ on 24 letters that Mukai (1988) uses to bound symplectic automorphism groups of K3 surfaces. Basis: the README's overview and consumers, and the consumer's README.

## Not verifiable

- Mukai, Invent. Math. 94 (1988), (0.2), the consumer's source for the same table: not read; §1.3 cites no source and its table was verified by enumeration.
- Seress §4.1 and Dixon–Mortimer Theorem 1.4A (untouched passages): paywalled, not read.

Automatic checks set aside as false positives: a run of the checks from this folder reports six sibling folders of this pull request (BelyiMaps, DerivedModuleAlgebra, DirectSummandsAndBigCohenMacaulay, K3SurfacesAndSymplecticBoundedness, ProfiniteCohomologyPartII, QWittVectors) as changes outside the folder that are not supplier additions. A roadmap's pull request changes only its own folder and its suppliers' additions; these six folders are this pull request's own, each with its own review, so nothing is wrong in SporadicOrders.

## Source issues

- none

## For the human reviewers

- The generated `TauCetiRoadmap/SporadicOrders/STATUS.md` records Layers 0–2 as done, with all twenty end theorems in `TauCeti.Sporadic`. §1.3 adds the roadmap's only open target, inside Layer 1.
