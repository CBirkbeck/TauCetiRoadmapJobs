# Review of SporadicOrders (pull request #5319 at f451ded)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 100 changed lines since `32c9f79`. The new §1.3 (the stabilizer of a letter in `M24`, its order 10200960, and the number of letters each element fixes as a function of its order) is correct as stated. Its table, its four route steps and all seven Checks were recomputed, including a full enumeration of two letter stabilizers and of a Sylow 2-subgroup, and every library name it cites exists at the pins. There are no findings. There are six small corrections, two of them on untouched text for a separate pull request, and one format note; none blocks. One fact is left for the human reviewers: §1.3 adds the only open target to a roadmap whose three layers Tau Ceti has otherwise completed.

## C01 — Step 1 of §1.3 applies a Tau Ceti instance about Tau Ceti's carrier to the carrier of §1.1, without identifying the two

`TauCeti.Sporadic.M24.isPretransitive` is an instance on `TauCeti.Sporadic.M24`. But §1.3 is stated for "the carrier `M24` of 1.1", which `Suggested.lean` declares as a separate constant. So an implementer must first prove the two subgroups equal, and the Scope section (line 559) says carriers are identified by data, not by name.

They are equal. Both are the closure of the same two permutations, which agree with the ATLAS files `M24G1-p24B0.m1` and `.m2` read as images. Appended to `Suggested.lean`, the equation `M24 = TauCeti.Sporadic.M24` elaborates from `TauCeti.Sporadic.M24_def` and two `decide +kernel` equations between the generators.

One sentence in step 1 (line 342) would close the gap: "The carrier of 1.1 is Tau Ceti's `TauCeti.Sporadic.M24`: both are the closure of the same two permutations (`TauCeti.Sporadic.M24_def`)." Add `TauCeti.Sporadic.M24_def` to the *Needs:* line. Step 1 could then take the order from `TauCeti.Sporadic.card_M24` as well as from 1.2.

## C02 — §1.3 can be stated at the pins, but neither `Suggested.lean` nor the overview mentions it

§1.3 is the one target of this roadmap that another roadmap (K3SurfacesAndSymplecticBoundedness §§6.10–6.11) consumes as open work. Yet the module docstring still describes the file as the orders and the surjections and says "Every headline theorem is statable at the pins". The overview's guide says Layer 1 "defines the ten models from their ATLAS files and proves their orders" (lines 49–50).

Both statements of §1.3 elaborate when appended to `Suggested.lean`, with only the `sorry` warnings:

```lean
theorem card_stabilizer_M24 (x : Fin 24) :
    Nat.card (MulAction.stabilizer M24 x) = 10200960 := sorry

theorem card_fixedBy_stabilizer_M24 (x : Fin 24) (g : MulAction.stabilizer M24 x) :
    (orderOf g, Nat.card (MulAction.fixedBy (Fin 24) g)) ∈
      ({(1, 24), (2, 8), (3, 6), (4, 4), (5, 4), (6, 2), (7, 3), (8, 2), (11, 2), (14, 1),
        (15, 1), (23, 1)} : Finset (ℕ × ℕ)) := sorry
```

Either of two repairs would do:
- add the two declarations to `Suggested.lean` and their names to §1.3;
- or say in the docstring that §1.3 is a supporting target stated only in the README.

In either case, add a clause on §1.3 to the overview's guide to Layer 1.

## C03 — The sentence that hands the comparison with the `M23` carrier to CFSGBasicProperties P1 points at a milestone that does not plan it

§1.3 says (lines 338–339) that "comparisons of carriers are CFSGBasicProperties P1's, as Scope and ownership records". On main, CFSGBasicProperties P1 is its Layer 6:
- §6.2 consumes the ten carriers;
- §6.3 builds four further models;
- §6.4 compares external simplicity proofs with the selected models.

None of these compares a point stabilizer of `M24` with the 23-point `M23`, and no roadmap on main or in an open pull request does. Nothing needs the comparison either: the consumer takes M₂₃ to be the stabilizer itself.

Would write instead: "The stabilizer is not compared here with the 23-point carrier `M23` of 1.1; its consumer does not need that comparison." Alternatively, add the comparison to CFSGBasicProperties if it is wanted there.

## C04 — The description says the K3 contract names Tau Ceti declarations; at this head it names none

The description says: "The SporadicOrders contract of K3SurfacesAndSymplecticBoundedness names the Tau Ceti declarations of the `M₂₄` model and its order (`TauCeti.Sporadic.M24`, `TauCeti.Sporadic.M24.isPretransitive`, `TauCeti.Sporadic.card_M24`)".

At this head, that contract (the K3SurfacesAndSymplecticBoundedness README, `### From TauCetiRoadmap.SporadicOrders`, line 1425) consumes "§§1.1–1.3" and names no Tau Ceti declaration. No `TauCeti.Sporadic` name occurs anywhere in that README.

Right text: "The SporadicOrders contract of K3SurfacesAndSymplecticBoundedness consumes §§1.1–1.3: the carrier `M24` and its order from §§1.1–1.2, which Tau Ceti already realises, and the stabilizer table of §1.3, the only one of them still a target."

## C05 — Untouched text: README.md, §2.2 (lines 466–470): the route still omits the two lemmas that carry the closure through the homomorphism

The previous review of this roadmap raised this, and it is not repaired. The route says the range "is the closure of the `τᵢ` by `PresentedGroup.toGroup.of` and `PresentedGroup.closure_range_of`". That step also needs two lemmas, both at the pin:
- `MonoidHom.range_eq_map`: `f.range = (⊤).map f` (`Mathlib/Algebra/Group/Subgroup/Ker.lean`);
- `MonoidHom.map_closure`: `(closure s).map f = closure (f '' s)` (`Mathlib/Algebra/Group/Subgroup/Map.lean`).

Name them in the route, on its *Needs:* line and in the Layer 2 Dependencies, in a separate pull request.

## C06 — Untouched text: README.md §§1.1, 1.2 and 2.2, and Suggested.lean (lines 251–329): Tau Ceti at the pin proves all twenty headline theorems, and the roadmap does not say so

At the Tau Ceti pin `f98bd9c`, both `TauCeti.Sporadic.card_<Name>` and `TauCeti.Sporadic.exists_surjective_<Name>` exist for all ten names. They are proved on carriers that cite the same ATLAS files; for `M24` the two carriers are provably equal (C01). The README items carry no *In Tau Ceti:* line, and `Suggested.lean` restates all twenty statements with `sorry`.

In a separate pull request: name the carriers and the theorems on *In Tau Ceti:* lines under 1.1, 1.2 and 2.2. Then either drop the twenty restatements, or keep them as what they now stand for: the transfer of each result from Tau Ceti's carrier to the file's.

## N01 — §1.3 does not list all of its inputs

The *Needs:* line (lines 383–388) omits four Mathlib lemmas the route uses:
- `orderOf_dvd_natCard`, for "every prime dividing an element's order divides 10200960" (step 4);
- `orderOf_pow_orderOf_div`, for "`g ^ (n / r)` has order `r`";
- `MulAction.stabilizer_smul_eq_stabilizer_map_conj`, for the conjugate stabilizers of step 2;
- `Subgroup.orderOf_coe`, since an element's order in the stabilizer is its order as a permutation.

Separately, the Layer 1 Dependencies (line 423) and "From Tau Ceti" (lines 591–592, "this is CFSGStatement S0–S1") name none of §1.3's Tau Ceti and Sylow inputs.

## Verified sound

Head `f451ded`, merge base `32c9f79`, main `76ef65d` (the folder is unchanged on main since the merge base). Pins: Mathlib `9a422c5`, Tau Ceti `f98bd9c`. Products are Mathlib's, `(σ * τ) x = σ (τ x)`. Letters are `0, …, 23`.

**Adversarial table** (the statements the diff adds, and the statements a remark touches).

| Statement | Instances tried | Values computed (README / computed) | Result |
| --- | --- | --- | --- |
| §1.3, order of the stabilizer | `x = 0` and `x = 23`; Schreier–Sims on `⟨a, b⟩` | README `10200960 = 2⁷·3²·5·7·11·23`; computed `244823040 / 24 = 10200960` for both letters | holds |
| §1.3, the table | full enumeration of both stabilizers, 10200960 elements each | exactly the orders {1,2,3,4,5,6,7,8,11,14,15,23}; fixed letters 24,8,6,4,4,2,3,2,2,1,1,1 for every element | holds, no exception |
| §1.3, wrong variant: counting on the other 23 letters | same enumeration | would give 23,7,5,3,3,1,2,1,1,0,0,0; the README's 24 at order 1 excludes it | the table pins the 24-letter count |
| Step 1 | `MulAction.index_stabilizer_of_transitive`, `Subgroup.card_mul_index` at the pin | index `= Nat.card (Fin 24) = 24`; `Nat.card S · 24 = 244823040` | holds |
| Step 3, `P₂` | Sylow 2-subgroup of the centralizer (order 2688) of an involution of the stabilizer of 0 | order 128; 1, 35, 76, 16 elements of orders 1, 2, 4, 8, fixing 24, 8, 4, 2 letters | matches step 3 and the Check |
| Step 3, `P₃ … P₂₃` | enumeration | no elements of order 9, 16, 25, 49, 121 or 529; every element of order 3, 5, 7, 11, 23 fixes 6, 4, 3, 2, 1 letters | holds |
| Step 4, pairs of primes | all 15 pairs under the README's three conditions, then adding `pq ∣ m_pq ≥ 0` | survivors: {2,3}→2, {2,7}→1, {3,5}→1; the other 12 pairs give the empty set both ways | holds |
| Step 4, orders 12 and 28 | `m₁+m₂=2, m₁+m₃=4` and `m₁+m₂=1, m₁+m₇=4` | no solution in either; 24 and 56 are excluded through powers of orders 12 and 28 | holds |
| Check `a * b` | direct computation | order 23, fixes only {0} | holds |
| Check `b` | direct computation | order 3, fixes {6,7,10,11,19,21} | holds |
| Check `g = a b a b a b a b⁻¹` | direct computation | g: order 8, fixes {20,22}; g²: order 4, fixes {9,19,20,22}; g⁴: order 2, fixes {2,4,9,13,19,20,21,22} | holds |
| Check `h = a b a b a b a b⁻¹ a b⁻¹` | direct computation | h: order 14, fixes {7}; h²: order 7, fixes {4,7,12}; h⁷: order 2, fixes 8 letters; m₁, m₂, m₇, m₁₄ = 1, 2, 7, 14 | holds |
| Check that the stabilizer hypothesis is needed | `a` and `g⁴` | `a` is an involution fixing no letter; `g⁴` is an involution fixing 8 | holds and discriminates |
| Check on class counts and Burnside | enumeration, `x = 0` | counts 1, 3795, 56672, 318780, 680064, 850080, 1457280, 1275120, 1854720, 1457280, 1360128, 887040; Σ fix = 20401920 = 2·10200960 | holds |
| Product convention | `b * a` in place of `a * b` | `b * a` fixes 3, not 0 (`(b * a) 0 = 5`) | the first Check pins Mathlib's order |
| Generators against the ATLAS files | `M24G1-p24B0.m1`, `.m2`, read as images | `.m1` 4,7,17,1,…,20 and `.m2` 4,21,9,6,…,23, minus one, equal `a` and `b` | holds |
| Carrier identity (C01) | appended to `Suggested.lean` | `M24 = TauCeti.Sporadic.M24` from `M24_def` and two `decide +kernel` equations; both §1.3 statements elaborate | holds |
| Downstream paragraph | K3SurfacesAndSymplecticBoundedness at this head | the *Needs:* lines of §6.10 (line 917) and §6.11 (line 931) cite SporadicOrders §1.3; its contract (line 1425) consumes §§1.1–1.3 | holds |
| Attribution to CFSGBasicProperties P1 (C03) | main, and the open heads of CFSGBasicProperties | P1's §§6.2–6.4 plan no stabilizer–`M23` comparison | C03 |
| Headline theorems (unchanged) | elaboration; the Tau Ceti pin | 20 `sorry` warnings and nothing else; all 20 are proved in Tau Ceti on its carriers | C06 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.3 route (lines 338–339) | CFSGBasicProperties P1 (Layer 6) | yes, on main | no: §6.4 compares simplicity realisations, not a point stabilizer with `M23` | C03; not a *Needs:* item |
| Downstream consumers (lines 515–518) | K3SurfacesAndSymplecticBoundedness §§6.10, 6.11 | yes, at this head (headings at lines 911 and 925) | yes: both *Needs:* lines cite §1.3 | a consumer, not a supplier |
| §1.3 *Needs:* | Tau Ceti `TauCeti.Sporadic.M24.isPretransitive` | yes, in `CFSG/Sporadic/Mathieu/TwentyFour/PermutationModel.lean` | yes for Tau Ceti's carrier, which equals 1.1's | C01 |

- The change: README only, 100 insertions and 0 deletions. One heading is added and none is removed or retitled. The id 1.3 was unused at the merge base. `Suggested.lean` and `lake-manifest.json` are unchanged. Nothing changed outside this pull request's own folders. The change adds no `gap:` token and no "must provide" contract.
- Library names opened at the pins:
  - Mathlib: `MulAction.index_stabilizer_of_transitive` (`GroupTheory/Index.lean`), `Subgroup.card_mul_index`, `MulAction.smul_fixedBy` (`GroupAction/FixedPoints.lean`), `Equiv.Perm.cycleType_conj`, `Equiv.Perm.lcm_cycleType` (`Perm/Cycle/Type.lean`), `Sylow.ofCard`, `IsPGroup.exists_le_sylow`, `Sylow.isPretransitive_of_finite` (`Sylow.lean`), `IsPGroup.iff_orderOf` (`PGroup.lean`), `Function.minimalPeriod`, `Function.isPeriodicPt_iff_minimalPeriod_dvd` (`Dynamics/PeriodicPts/Defs.lean`), `MulAction.stabilizer`, `MulAction.fixedBy`. Also the four lemmas of N01 and the two of C05.
  - Tau Ceti: `TauCeti.Sporadic.M24`, `M24_def`, `M24.isPretransitive` and `card_M24` (`CFSG/Sporadic/Mathieu/TwentyFour/Order.lean`), and the twenty `card_`/`exists_surjective_` theorems of C06.
- Computation: a deterministic Schreier–Sims on the generators gives `M24` the base 0,…,6 with basic orbits 24, 23, 22, 21, 20, 16, 3. The stabilizers of 0 and of 23 were enumerated in full. The centralizer of an involution has order 2688; its Sylow 2-subgroup was found by closure.
- Source: the two ATLAS files `M24G1-p24B0.m1` and `.m2` were read at the URLs in [atlas]. All 48 images agree with `Suggested.lean` and with Tau Ceti.
- Automatic checks: the worker's checks all pass. The dependency check prints `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. `lake env lean` on `Suggested.lean` exits 0 with exactly 20 `sorry` warnings (lines 251–329) and nothing else.
- Lean probe: the two statements of C02 and the carrier equality of C01 elaborate in a copy of `Suggested.lean`, with only `sorry` warnings and no section binder involved. Probing `card_M24` through `TauCeti.Sporadic.card_M24` was not run, because Tau Ceti's `Order` module has no object file here.
- Previous review: its one note, on the §2.2 route lemmas, is not repaired. It lies in untouched text and is C05.
- Downstream use: K3SurfacesAndSymplecticBoundedness takes M₂₃ as a point stabilizer with its fixed-letter character. Its 4 clauses and their providers: faithful `M₂₄ ≤ S₂₄` → §1.1 `M24` (equal to `TauCeti.Sporadic.M24`); its order → §1.2 and `TauCeti.Sporadic.card_M24`; a stabilizer of order 10200960 → §1.3 step 1; fixed-letter numbers by order → §1.3 steps 2–4.

Overlap check: read CFSGBasicProperties (on main and at its open heads), FiniteTwoTransitiveGroups and CFSGStatement. Nothing is shared: the letter stabilizer of `M24` and its table are owned here alone. FiniteTwoTransitiveGroups §4.1 consumes SporadicOrders Layers 0–1, and CFSGBasicProperties §6.2 consumes Layers 1–2. A search of main and of all open heads for the order 10200960 finds only the consumer's contract and the order of the presented `M23`.

Source independence: changed passages only. §1.3 cites no source and states computed facts against Mathlib declarations. I compared its 13 passages (the statement, the table, four route steps, seven Checks) and the consumer paragraph with the ATLAS `M24` files they rest on and with the consumer's contract, which cites Mukai (0.2): no wording is shared. The diff adds no layer, so the arrangement was not compared. The largest share of the README's source citations is [atlas]'s, 21 of about 40.

Research link: Layers 1–2 verify that the sporadic presentations used toward the classification of finite simple groups do not collapse (CFSGBasicProperties). §1.3 is the permutation character of M₂₃ on 24 letters, which Mukai (1988) uses to bound finite symplectic automorphism groups of K3 surfaces, consumed by K3SurfacesAndSymplecticBoundedness §§6.10–6.11. Basis: the README's overview and downstream consumers, and the consumer's README.

## Not verifiable

- Mukai, Invent. Math. 94 (1988), (0.2): this is the consumer's source for the same table. Not read: §1.3 cites no source, and its table was verified by enumeration instead.
- Seress §4.1 and Dixon–Mortimer, Theorem 1.4A: these are in untouched passages and are paywalled, as in the earlier reviews.

Automatic checks set aside as false positives: a run of the full gate from this folder reports six sibling folders of this pull request (BelyiMaps, DerivedModuleAlgebra, DirectSummandsAndBigCohenMacaulay, K3SurfacesAndSymplecticBoundedness, ProfiniteCohomologyPartII, QWittVectors) as changes outside the folder that are not supplier additions. Those folders are this pull request's own, each with its own review, so they are not a defect of SporadicOrders.

## Source issues

- none

## For the human reviewers

- The generated `TauCetiRoadmap/SporadicOrders/STATUS.md` (to `742227b`) records Layers 0–2 as done, with all twenty end theorems in `TauCeti.Sporadic`. §1.3 adds the roadmap's only open target, inside Layer 1.
