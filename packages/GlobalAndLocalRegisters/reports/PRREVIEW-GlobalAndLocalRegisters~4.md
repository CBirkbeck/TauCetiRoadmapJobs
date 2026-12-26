# Review of GlobalAndLocalRegisters (pull request #9167 at e7d3cee)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the last review, the description's earlier defect is repaired, and no finding remains. The one use this roadmap makes of the rewritten supplier section, `#ℂ_p = 𝔠` in 1.1(c), is still stated there and was recomputed. Two small corrections (the README still describes the supplier section as it was before its rewrite; one sentence on who else cites that section) and two format notes, none blocking. The availability of four suppliers and the attribution of adapted formal statements remain for the human reviewers.

## C01 — The README describes DeligneWeightsAndPurity §0.20(v) as a bound for dense subsets, which that section no longer states

A reader who follows these sentences to the supplier finds only `#ℂ_p = 𝔠` under clause (v): at this head §0.20 is titled “The cardinality of `ℂ_p`, isomorphisms extending two embeddings, and fixed fields of automorphism groups”, clause (v) is “For every prime `p`, `#ℂ_p = 𝔠`”, cited from the pinned libraries, and its source line names the Stacks project alone. No route of this roadmap is affected: 1.1(c) and 1.1(f) use `#ℂ_p = 𝔠` only. The sentences of `TauCetiRoadmap/GlobalAndLocalRegisters/README.md` that are out of date:

- the supplier entry (line 680): “§0.20, cardinalities through dense subsets … Used here: clause (v), that #Y ≤ (#D)^ℵ₀ for every dense subset D of a first-countable Hausdorff space Y …” and “It rests on [ECD] Remark 4.3 (p. 20) for (v)”;
- Scope and ownership (line 601): “The cardinality of a space with a dense subset … belong to DeligneWeightsAndPurity §0.20”;
- the comparison (line 605): PerfectoidSpaces §P6.2 “is the case of DeligneWeightsAndPurity §0.20(v) for a completion”;
- the locators of 1.1 (line 74): §0.20 “states clause (v) and its companions (vi) and (vii) in a generality the library does not state”, which now holds for (vi) and (vii) only, the formal library's mk_Cp being the same statement as (v);
- lines 603 and 620: the separability of ℂ_p with the bound for second-countable T₀ spaces is said to give `#ℂ_p ≤ 𝔠` “by another route” and “the first seven are cited in DeligneWeightsAndPurity §0.20; the last two give #ℂ_p ≤ 𝔠 by the other route”. That route is now §0.20's own, and §0.20 no longer names `TauCeti.Padic.cardinalMk_eq_continuum_of_isAlgebraic`;
- the reference entry [ECD] (line 687): “Cited for DeligneWeightsAndPurity §0.20”, which no longer cites it.

The smallest change: in line 680, “§0.20, the cardinality of ℂ_p, isomorphisms extending two embeddings, and fixed fields of automorphism groups … Used here: clause (v), that #ℂ_p = 𝔠 for every prime p, cited there from Tau Ceti `PadicComplex.separableSpace` and `TauCeti.mk_le_continuum_of_secondCountableTopology` with Mathlib `continuum_le_cardinal_of_nontriviallyNormedField`”; in line 601, “The cardinality of ℂ_p, …”; in lines 603 and 620, say that these two declarations are the route of §0.20(v); drop the comparison with PerfectoidSpaces §P6.2 and the sentence on [ECD], or keep [ECD] as a comparison of this roadmap's own.

## C02 — No roadmap that can be read cites DeligneWeightsAndPurity §0.20 besides this one

The description says “EllipticCurveEnvironments and LocalDifferentsThroughEmbeddings use DeligneWeightsAndPurity §0.20”, and Scope and ownership (line 601) says they “cite its clauses (v)–(vii)”. At the head of its open pull request, EllipticCurveEnvironments cites DeligneWeightsAndPurity §0.5(ii) together with Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend` and `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` for these facts, and never §0.20; LocalDifferentsThroughEmbeddings has no roadmap text on main or in an open pull request. A search of every roadmap on main and at the open heads finds the citation “DeligneWeightsAndPurity §0.20” in this README only.

Both sentences would be right as: “EllipticCurveEnvironments states the cases it needs from DeligneWeightsAndPurity §0.5(ii) and the pinned Tau Ceti; clauses (vi) and (vii) of §0.20 are the general forms of those cases”, with LocalDifferentsThroughEmbeddings named only if its text is to cite the section.

## N01 — The HyperfiniteLengthCategories citations omit section signs

The Needs lines and Dependencies paragraphs of `TauCetiRoadmap/GlobalAndLocalRegisters/README.md` use forms such as “HyperfiniteLengthCategoriesPartIII 2.4” (and “HyperfiniteLengthCategoriesPartV 1.1” on the Needs line of 1.4), nineteen lines in all. Write “HyperfiniteLengthCategoriesPartIII §2.4”, consistently with the other suppliers.

## N02 — The supplier's list of consumers does not name this roadmap

DeligneWeightsAndPurity's References now has the Stacks entry for §0.20, and §0.20 no longer cites [ECD]. Its “Downstream consumers” still has no entry for GlobalAndLocalRegisters, the one roadmap that cites §0.20; a sentence there would make the addition discoverable from that list.

## Previous findings

- R01 — repaired: unchanged since the last review; the Check of 1.4 reads “1.3(a) asks no ticket to hold at such a world. Some tickets hold there all the same”.
- C01 — repaired: the description now says “The roadmap also depends on HyperfiniteLengthCategories and its Parts II, III and V … not yet on main or in a pull request” and “gains one section, §0.20”.
- N01 — not repaired: the Needs line of 4.11 still has “HyperfiniteLengthCategoriesPartIII 2.4”; written again above.
- N02 — partly repaired: the supplier's References has “[Stacks] The Stacks project authors … chapter Fields”; its Downstream consumers has no entry for this roadmap; written again above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1(c): ℂ_p has every level ≥ 1, by DeligneWeightsAndPurity §0.20(v) as rewritten | any prime p, p = 2 included; level 0 as negative control | upper: algebraic numbers countable and dense, metric ⇒ second countable ⇒ #ℂ_p ≤ 𝔠; lower: complete nontrivially normed ⇒ 𝔠 ≤ #ℂ_p; ℶ_1 = 2^ℵ₀ = 𝔠; level 0 needs 𝔠 ≤ ℵ₀, false | true; no dependence on p | none |
| 1.1(c), A_inf: every level ≥ 2 | A_inf ↪ (ℤ → ℂ_p) | ℤ and ℂ_p of level 1, so (b) gives level 2 for ℤ → ℂ_p; injective preimage keeps it | true; uses only #ℂ_p = 𝔠 from the supplier | none |
| 1.1(f): #(ℤ → ℂ_p) = 𝔠 | the same map | 𝔠^ℵ₀ = (2^ℵ₀)^ℵ₀ = 2^(ℵ₀·ℵ₀) = 𝔠 = ℶ_1 | true; consistent with (c) (level 1 implies level 2) | none |
| supplier contract for §0.20 (line 680) against §0.20 at this head | clause (v) as described; clause (v) as stated | described: #Y ≤ (#D)^ℵ₀ and #ℂ_p = 𝔠; stated: #ℂ_p = 𝔠 only | the use holds; the description is out of date | C01 |

The rows for the untouched statements stand as in the previous review, of `7c69287`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DeligneWeightsAndPurity §0.5 | this pull request's head | yes | clause (iii), #ℚ_ℓ = #ℚ̄_ℓ = 𝔠, to which §0.20(v) refers |
| 1.1 | DeligneWeightsAndPurity §0.20 | this pull request's head | yes | clause (v): #ℂ_p = 𝔠 for every prime p; the dense-subset bound the contract also names is no longer there and is used by no route (C01) |

- Change read: the folder changed by 0 lines since `7c69287`; outside it, `TauCetiRoadmap/DeligneWeightsAndPurity/README.md` changed (§0.20 rewritten, one library entry and one reference added), read in full against every sentence of this README that names §0.20 (lines 67, 72, 74, 175, 601, 603, 605, 620, 679–680, 686–687). Outside the two named folders the pull request changes nothing.
- Library declarations opened at the pin for §0.20(v): 3. `PadicComplex.separableSpace` (TauCeti/NumberTheory/Padics/Complex/Basic.lean, line 226), `TauCeti.mk_le_continuum_of_secondCountableTopology` (TauCeti/Topology/Bases.lean, line 101; hypotheses second countable and T₀), `continuum_le_cardinal_of_nontriviallyNormedField` (Mathlib/Topology/Algebra/Module/Cardinality.lean, line 37; hypotheses nontrivially normed and complete).
- Cross-roadmap citations resolved: 2 (the table above); the search for other citations of §0.20 covered main and the open heads (C02).
- Seeded sample: of the fifteen sampled sections only 1.1 is affected, through its supplier; recomputed above. The other fourteen stand as previously read.
- Automatic checks: every one passed (the targeted build, the dependency check, the section check, the supplier-gap check); none set aside. Rerun: `depcheck: 163 roadmaps, 884 edges, 0 problem(s)`; `sections: 0 finding(s) against 7a5aaec87197 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with citations of roadmaps not on main read at the open heads of PressureLawsAndTaggedPackets (4300cfd), PressureLawsAndTaggedPacketsPartIV (9924448), SimultaneousFeasibilityOfPrices (b287ea0) and RestrictionSpacesOfStations (cbeab32).
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings and nothing else; the file is unchanged, so the signatures and the one-tactic probes of the earlier reviews stand. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Pull request text: title and description read against this head. It adds a roadmap (787 lines, 40 headings, 5 declarations) and says so; the paragraph on the supplier addition (one section §0.20, clause (v) cited from the pins, one library entry, one Stacks entry) agrees with the head; the summary block opens its second paragraph with the three end results and the chain through GlobalAndLocalRegistersPartV, as the README's Summary gives them; the four HyperfiniteLengthCategories suppliers are in the merge order (before this roadmap) and neither on main nor in an open pull request, as stated. The one remark is C02.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: one paragraph compared (the supplier clause (v) of the Needs paragraph of §1, board issue 41566); departures: none. The filed clause (v) carried a bound for dense subsets of metric spaces; the supplier's own review found it unused and already owned by PerfectoidSpaces §P6.2, and its repair is a correction, not a departure; `#ℂ_p = 𝔠`, the filed consequence, is carried.

Overlap check: read EllipticCurveEnvironments and DeligneWeightsAndPurity for the changed supplier text; nothing shared. The closest-roadmap lists (open, by vocabulary: GlobalAndLocalRegistersPartIII, SimultaneousFeasibilityOfPrices, InterpolationAtRetainedPlacesPartII, SimultaneousFeasibilityOfPricesPartII, InterpolationAtRetainedPlacesPartIII; the two other lists are empty) were not read again: the folder adds no object since the last review, whose ownership reading stands: shapes, bundles, palettes and the contract are owned by SimultaneousFeasibilityOfPrices and cited here; levels of cardinality (1.1) are owned here. By object, for the changed supplier text: the completion cardinality bound is owned by PerfectoidSpaces §P6.2 on main, and §0.20 no longer states it.

Source independence: changed passages only: the folder has no changed passage; the rewritten §0.20(v) and its route (1 passage) compared with 1 source (Stacks, chapter Fields, which states nothing on ℂ_p), none shared; largest share OAI26lib, 27 of 50 locators, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered).

Research link: OpenAI (2026), OAI26lib FQ/Finish and OAI26TSF Theorem 10.14, connect the delivery vocabulary to the collection's arithmetic tensor programme. The README and filed text identify its use in assemblies for elliptic rank, elliptic L-function zeros and finiteness of Tate–Shafarevich groups, each from named inputs. The cardinality layer meets Mathlib directly.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers the unrefereed OpenAI formal collection and meets the publication, personal-mathematics and fit tests. The central objects and headlines occur in FQ/ShelfSpace, Reader, Good, Wire and Delivery. The field is mathematics: cardinal arithmetic and nonstandard length structures. No cited author matches CBirkbeck; the lowest layer uses pinned Mathlib cardinal arithmetic.

## Not verifiable

- OAI26lib, EllipticRank/FQ/Reader.lean and RC/EC/Extend.lean (mk_Cp, extend_pair_inj, exists_of_fixed): the text of the library available to this review is a short index without the declarations, so the locators of 1.1 for the supplier clauses were not read again.
- HyperfiniteLengthCategories and Parts II, III and V are readable as accepted board designs, but not as main or open-pull-request files.
- LocalDifferentsThroughEmbeddings has no roadmap text yet (a filed target only), so whether it will cite DeligneWeightsAndPurity §0.20 could not be read (C02).

## Source issues

- **Gap** in ECD at Remark 4.3, printed p. 20: the source simplifies 2^(λ·ℵ₀) to 2^λ without separating finite λ; it should replace λ by max(#A₀, ℵ₀) in this estimate; affects nothing.

## For the human reviewers

- HyperfiniteLengthCategories and Parts II, III and V are earlier in the permitted merge order but exist only as board designs. Confirm their integration order before implementation; 79 Needs items in this roadmap use them.
- Suggested.lean's HasLevel definition and two specialised theorems adapt Space, Space.sigma and Space.arrow from OAI26lib, EllipticRank/FQ/ShelfSpace.lean, with beth numbers and different universe binders. Confirm attribution and licence treatment for that adaptation.
