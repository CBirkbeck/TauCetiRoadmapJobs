# Review of ReductiveGroups (pull request #7831 at cf6e843)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `3f88161`. Checked: the labelling of §9A's items 2–5 as 9A.2–9A.5, the five new *Needs:* lines and 9C's rewritten one against the text they serve, LieHighestWeight §§3.1, 3.2 and 7.1 and the pinned Tau Ceti, the new sentence of 9A.5 on the derived algebra, the edges the content repository's reader takes from those lines, and the fingerprint record of the eight changed units. Accepted with no finding; the earlier review's remarks on the changed text are all repaired. Two small corrections remain, both in untouched text and neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the supplier contracts and §9B name `TauCeti.UniversalEnvelopingAlgebra.kostantToralSchemePointMulEquiv`, which the pinned Tau Ceti does not declare

The name stands in *Native signed ADE Lie algebras and explicit carriers* (line 1075) and in §9B (line 5352). A reader who searches the pinned library for it finds nothing: no file under `TauCeti/` contains the string. The file `TauCeti/Algebra/Lie/UniversalEnveloping/Kostant/RootSubgroup/Scheme/ToralClosure/Points.lean` declares `kostantToralPointsSubgroup`, `kostantToralRootSubgroupPoints` and `kostantToralWeightTorusPoints`, among others. Name the declaration that identifies convolution points with scheme points, or describe the identification in prose. This is for a separate pull request.

## C02 — Untouched text: 9A.5's opening links to "LieHighestWeight Layers 3–4", and LieHighestWeight has no Layer 4

In 9A.5 (line 5233) the prose consumes "the characteristic-zero split Lie highest-module and finite-dimensionality construction of LieHighestWeight Layers 3–4". On `main` LieHighestWeight's layers are 0, 3, 5, 6, 7, 8, 9 and 10, so a reader who follows the link finds no Layer 4. The finite-dimensionality statement is in the pinned Tau Ceti, and the *Needs:* line this change adds to 9A.5 already names it: `TauCeti.finiteDimensional_irreducibleQuotient_of_isDominantIntegral` (`TauCeti/Algebra/Lie/HighestWeight/FiniteDimensional.lean`). The prose would read "LieHighestWeight Layer 3 and Tau Ceti's finite-dimensionality theorem for `L(λ)`". This is for a separate pull request.

## Verified sound

Earlier review's remarks at this head:

- The three *Needs:* lines that pointed to "(supplier contracts)" for unlisted Tau Ceti inputs: repaired. 9A.1c names `TauCeti.DynkinType.lieAlgebra`, `TauCeti.DynkinType.chevalleyInvolution` and `TauCeti.IsChevalleySystem`; 9A.3 names `Module.Basis.pbwBasis` and `TauCeti.UniversalEnvelopingAlgebra.instHopfAlgebraKostantForm`; 9A.5 names `TauCeti.VermaModule`, `TauCeti.irreducibleQuotient` and `TauCeti.finiteDimensional_irreducibleQuotient_of_isDominantIntegral`. All eight exist at the pin.
- 9C not reaching 9A.4: repaired. Its line reads "§§9A.2–9A.4 (the integral form, its basis and its base change); 9B.1's big cell; Layer 0's Hopf maps", and the reader takes edges to 9A.2, 9A.3 and 9A.4.
- The undeclared `kostantToralSchemePointMulEquiv`: not repaired; untouched text, C01 above.
- Whole layers of LieHighestWeight cited where sections are used: repaired ("LieHighestWeight §7.1", "LieHighestWeight §§3.1, 3.2 and 7.1").
- The question on where the derived algebra is shown split Killing-semisimple: answered in 9A.5 ("9A.1c's comparison identifies the ideal of each irreducible component of Φ over ℚ with `TauCeti.DynkinType.lieAlgebra`, whose Killing form is nondegenerate"), and 9A.5's line lists 9A.1c.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §9A opening: "Items 1–5 of §9A are 9A.1–9A.5" | labels at lines 4650, 5153, 5167, 5196, 5230; citers "§9A, item 5", "§9A" | item 5's producer paragraph lies in 9A.5; items 2–4 keep their text under bold labels | holds; outside citations stay valid | none |
| 9A.1: frame is not "the integral PBW theorem of 9A.3" | 9A.3 at head against item 3 at the base | same text, the ordered divided-power basis | holds | none |
| 9A.1c *Needs:* and its A₁ Check | ω: e↦−f, f↦−e, h↦−h | [ωe,ωf]=[f,e]=−h=ωh; edges read: 9A.1, LieHighestWeight §7.1 | holds; unsigned e↦f excluded | none |
| 9A.2: `binom(H_y,m)` acts by `binom(⟨λ,y⟩,m)` | ⟨λ,y⟩=3, m=2; ⟨λ,y⟩=−1, m=2; m=0 | 3; (−1)(−2)/2=1; 1 | integers; edge read: 9A.1 | none |
| 9A.3 opposite-root rule | a=b=1 | r=0: FE; r=1: binom(H−2+2,1)=H; so EF=FE+H | holds; edges read: 9A.2, 9A.1, Layer 0 | none |
| 9A.4 Checks | Y=ℤ; y′=y₁+y₂ at H₁=H₂=1, m=2; char 2 | H²=2·binom(H,2)+H; binom(2,2)=1=0+1·1+0; E·E=2E^(2)=0 | true; edges read: 9A.2, 9A.3 | none |
| 9A.5 new sentence: the derived algebra is split Killing-semisimple | A₁; GL₂ datum; A₁×A₁; root-free torus | κ(h,h)=8, κ(e,f)=4, nondegenerate; gl₂ derived = sl₂, centre (1,1) excluded, ⟨α,(a,b)⟩=a−b∈ℤ; product of two Killing ideals; derived algebra 0 | holds; `instIsKillingLieAlgebra` is for every valid type | none |
| 9A.5 *Needs:* | edges read | 9A.1, 9A.1c, 9A.3; LieHighestWeight §§3.1, 3.2, 7.1 | every item read; no cycle (9B needs 9A.1c, 9A.5) | none |
| 9A.5 Checks | SL₂ standard; adjoint; GL₂ | F^(2)v⁺=0; E(Fv⁺/2)=v⁺/2 not in the lattice; 0, ±2ϖ span 2ℤϖ; e₁, e₂ span ℤ² | holds | none |
| 9C *Needs:* "§§9A.2–9A.4" | A=𝔽_p basis 1⊗F^(a)·binom(H,b)·E^(c) | uses 9A.3's basis and 9A.4's base change; edges read: 9A.2, 9A.3, 9A.4, 9B.1, Layer 0 | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9A.1c | LieHighestWeight §7.1 | yes, on main | yes: "Serre's relations and the split-field presentation of `L`", char 0, Killing, triangularizable Cartan; owns `serreLift_injective_of_base` | |
| 9A.5 | LieHighestWeight §3.1 | yes, on main | yes: PBW | |
| 9A.5 | LieHighestWeight §3.2 | yes, on main | yes: the induced-tensor presentation of the native Verma module | |
| 9A.5 | LieHighestWeight §7.1 | yes, on main | yes: the Serre presentation with `TauCeti.serreChevalleyInvolution`, the source of the anti-involution | |
| 9A | RootSystems §5.1 | yes, on main (`TauCetiRoadmap/RepresentationTheory/RootSystems/README.md`) | yes: the Weyl group complements the base stabilizer in the root-pairing automorphisms, over a characteristic-zero domain, so over ℤ; A₂ gives 12=6·2 | untouched line of item 1 (9A.1a-L) |
| 9A | RootSystems §5.2 | yes, on main | yes: the based subgroup is the Cartan-preserving permutations of the base (spanning system), the diagram automorphisms of 9A.1b | untouched line of item 1 (9A.1a-L) |

- Automatic checks: all passed at this head. Rerun here: dependency check `depcheck: 153 roadmaps, 797 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 3f881611a266 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of the unchanged `Suggested.lean` with `lake env lean`: 15 `sorry` warnings, no error, no other warning.
- Library declarations opened at the pin: 10 (the eight on the new lines, `TauCeti.DynkinType.instIsKillingLieAlgebra` in `…/SimplyConnectedRootDatum/LieAlgebra/Killing.lean`, `TauCeti.UniversalEnvelopingAlgebra.kostantForm` in `…/Kostant/Form.lean`); one name searched and absent (C01).
- Fingerprint record, 8 units read at the base and the head: 9A, 9A.1, 9A.2, 9A.3 and 9C keep their text and gain a needs line, a title or a renumbered citation; 9A.1c loses items 2–5, none a result it rests on; 9A.4 gains Checks that are instances of 9A.3–9A.4; 9A.5 gains the producer, the lattice proofs and the Killing sentence, so `strengthened` is right. The "id now names another section" notes on 9A.2, 9A.3 and 9A.5 are the same items under bold titles.
- Record kept: 27 layers at the base and the head; no heading, id or section tag removed. Outside the folder the pull request changes only the six other roadmap folders it names and its fingerprint record.
- Other open pull requests changing this README (#2450, #3027, #4629, #5447, #6682): none has a hunk in §9A or 9C. Trial three-way merges of the README: clean with #2450, #4629 and #5447; with #3027 and #6682 the conflicts are the same in number against `main` itself (6 and 3) and lie outside lines 4640–5290 and 6126. §§5.1 and 5.3 exist only at #4629's head, so this change drops no cited id.
- The description against the head: each ReductiveGroups sentence holds (9A.5 lists 9A.1c; 9C cites §§9A.2–9A.4; thirteen editorial entries and one strengthened). Seeded sample: none of the 15 sampled sections lies in or is affected by the change.
- Filed text: none found.

Downstream use: LocallyAnalyticRepresentationsOfLocalGroups' "ReductiveGroups §9A, item 5 (*The split-field producer used here*)", 4 clauses: split reductive Lie algebra over a characteristic-zero field → 9A.5's producer (componentwise, central character); dominant integral λ → 9A.5; finite-dimensional `L_K(λ)` with `K̄ ⊗_K L_K(λ) ≃ L_K̄(λ)` → 9A.5 with `TauCeti.finiteDimensional_irreducibleQuotient_of_isDominantIntegral`; "item 5" → 9A.5 by the opening's sentence.

Downstream use: 9B's needs, 3 clauses: normalized full frame → 9A.1c; full admissible ℤ-lattices whose weights generate X → 9A.5; divided powers and full-Y binomials → 9A.2–9A.3 through 9A.5's and 9A.3's needs.

Overlap check: read ChevalleyGroups, GroupSchemesOverABase, ReductiveGroupsPartIII, FiniteReductiveGroups; ChevalleyGroups consumes 9A.1c's frame and owns none of 9A.2–9A.5; nothing shared.

Source independence: changed passages only. 12 passages compared with 1 source (one sentence of §9A's opening, one renumbered citation, four section titles, six *Needs:* lines and the Killing sentence of 9A.5): none carries source wording. The one locator among them, Humphreys §26 in 9A.3, is moved unchanged and its text is uncertified. The change adds no locator; contents not compared, since no layer is added, removed or reordered.

Research link: §§9A.2–9A.5 are Kostant's ℤ-form, its divided-power basis and admissible lattices (Humphreys 1972, §26), the input of the Chevalley–Demazure group schemes of 9B and of the distribution algebras and Frobenius splitting of 9C (Gros–Kaneda 2017). This rests on the README's §§9A–9C and References.

Scope: mainstream mathematics — the change adds no section, target or source. Its subject, Kostant's ℤ-form and admissible lattices, is in Humphreys, Introduction to Lie Algebras and Representation Theory (Springer, GTM 9, 1972), §26. The venue is from the sources manifest, not read in a copy.

## Filed text

Filed text: none found.

## Not verifiable

- Humphreys §26 (9A.3, moved unchanged): recorded as uncertified; no legal copy was read.
- The published venue of Humphreys: only the sources manifest's record was available.

## Source issues

- none

## For the human reviewers

- none
