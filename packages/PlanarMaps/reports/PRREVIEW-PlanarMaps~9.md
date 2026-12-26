# Review of PlanarMaps (pull request #7229 at 5df2edb)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in the incremental change. The tree-carrier migration preserves the mathematical statements, and the pull-request description accounts for it. One small correction and two format notes remain on untouched text; none blocks acceptance. Nothing additional requires a human decision.

## C01 — Untouched text: README §1.3 does not state transport invariance

An implementer using classes on different dart types has no explicit invariance target for `transport e`. In `TauCetiRoadmap/PlanarMaps/README.md`, lines 306–313, transport is defined, but the preservation bullet names only relabelling. In a separate change, extend that bullet to transport along a bijection, preserving the cell counts, degrees, connectedness, genus, planarity, bipartiteness and distances.

## N01 — Untouched text: README §2.2 gives too narrow a page locator

At `TauCetiRoadmap/PlanarMaps/README.md`, line 563, the successor construction cited as Mz17 §2.3, p. 7 continues on p. 8 (the rule itself is on p. 8). “pp. 7–8” would locate it correctly in a separate change.

## N02 — Untouched text: Suggested.lean retains specifications beyond its headline theorems

The inherited specifications of §§3.5 and 4.7 and `blossomPairs` in `TauCetiRoadmap/PlanarMaps/Suggested.lean` remain larger than the acceptance-test role needs. The previous note stands for a separate change; the new definitions support existing headline signatures.

## Previous findings

The previous report had no R-numbered findings. Its six nonblocking remarks are accounted for here:

- C01 — repaired: the opening and ownership paragraph now name the topology of surfaces and maps, without the dropped roadmap names.
- C02 — not repaired: §1.3 still states preservation for relabelling alone; carried as C01 on untouched text.
- N01 — repaired: the roadmap import is replaced by three individual Tau Ceti imports.
- N02 — repaired: §1.2 now gives the four permutation-triple declarations their full namespaces.
- N03 — not repaired: the successor locator still gives p. 7; carried as N01.
- N04 — not repaired: the inherited detailed specifications remain; carried as N02.

## Verified sound

Here `L` denotes a leaf and `S` the root with two leaf children. Old and new refer to the supplier's former carrier and the unit-labelled Tau Ceti carrier.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| PlaneTree, vertices, size, degreeAt | L; S; invalid address [0] | Old/new: sizes 1,3; S vertices [],[1],[2]; degrees 2,0,0; invalid degree 0 | agree | carrier only |
| contourAddresses | L; S | Old/new: [[]]; [[],[1],[],[2],[]] | agree; Lean rfl probe | none |
| childContourAddresses | empty forest; [L,L], starting at 2 | Old/new: []; [[2],[],[3],[]] | agree | none |
| PlaneTree.degrees | L; S | Old/new: [0]; [2,0,0] | agree; Lean rfl probe | none |
| PlaneTree.heights | L; S | Old/new: [0]; [0,1,1] | agree; Lean rfl probe | none |
| jsWhite | L; S | Old/new: L; path of three vertices | agree; Lean rfl probe | constructor labels only |
| jsChain | []; [L,L] | Old/new: L; path of three vertices | agree | constructor labels only |
| jsWhiteList | []; [L,S] | Old/new: []; [L, three-vertex path] | agree | none |
| MeasurableSpace PlaneTree | empty set; singleton L | Both measurable: true, true | discrete conventions agree | none |
| PlaneTree.weight | S; w(0)=2,w(2)=3 | Old recursive product 3·2·2=12; new degree product 12 | agree | none |
| partitionFunction | w=1; n=0,1,2,3 | Old/new: 0,1,1,2 | agree | none |
| simplyGeneratedLaw | w=1,n=3; zero or infinite partition | Both trees mass 1/2; exceptional laws mass 0 | agree | none |
| sizeConditionedLaw | ν=(δ₀+δ₂)/2; n=2,3 | Old/new: zero measure at 2; mass 1 on S at 3 | agree | none |
| toLocallyFinite | L; S | Both degree functions: all zero; root 2 and zero elsewhere | agree | none |
| bgwLaw | ν=δ₀; ν=δ₁ | Old/new: leaf mass 1; infinite unary path mass 1 | agree | none |
| offspringMean and jsOffspringLaw_spec | q₂=1/12, others zero; Z=2 | p₀=p₂=1/2; mean=1; Z²w₂=4·1/4=1; S mass=1/8=w(S)/Z | agree | native mean |
| map_boltzmannLaw | same weights; exclude L | Event mass 1−1/2=1/2; S conditional mass (1/8)/(1/2)=1/4 on both sides | agree | native leaf |
| §1.2 library names | single edge; trivial degree-two triple | χ=2; trivial χ=4=2·2, two components; conjugation leaves counts unchanged | names resolve | namespace only |
| §1.7 contour map, affected carrier | one edge | α=φ=(0 1), σ=1; V−E+F=2−1+1=2 | agree | none |
| §1.3 transport (C01) | single edge, renamed darts | Before/after V,E,F=2,1,1; χ=2 | definition agrees; explicit target absent | separate correction |

Rows for untouched statements stand as in the previous review of d4a067d.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Tree conventions and supplier contracts | BienaymeGaltonWatsonTrees §1.1 | yes, main | yes | ordered children, addresses, size, degree |
| Supplier contracts | BienaymeGaltonWatsonTrees §1.3 | yes, main | yes | canonical degree functions and pruning |
| Supplier contracts | BienaymeGaltonWatsonTrees §§2.1–2.3 | yes, main | yes | degrees, heights, address contour |
| Supplier contracts | BienaymeGaltonWatsonTrees §§3.1, 3.3–3.4 | yes, main | yes | product-law construction, finiteness and singleton mass |
| Supplier contracts | BienaymeGaltonWatsonTrees §§4.1–4.3 | yes, main | yes | product weights, size conditioning, tilting |
| Supplier contracts | PopulationDynamics §1.1 | yes | yes | same lower integral for the mean |

- Sources: LGM §5.4.2, p. 31; JS (A.8)–(A.13), pp. 32–33 and Appendix p. 34; Mz17 §2.3, p. 8 compared with the affected conventions and previous locator note.
- Pinned declarations opened: Plane/Basic.lean:32; Plane/Address.lean:65; Tree/LocallyFinite.lean:80,153; GaltonWatson/Kernel.lean:71; PermutationTriple/Basic.lean:462; EulerCharacteristic.lean:82,103,137 (all under TauCeti).
- Six supplier citation groups resolved above; structural recursion gives the same contour, degrees and heights under erasing unit labels. Probability constructions then have identical index sets, weights and measures.
- Automatic checks all passed, including the targeted build and supplier-gap check. Independent dependency output: `depcheck: 139 roadmaps, 686 edges, 0 problem(s)`.
- Independent section output: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`.
- Direct Lean elaboration and the scratch probe both exited 0, with only sorry warnings; 16 changed/affected signatures printed with explicit hypotheses intact, and four concrete tree equalities proved by rfl.
- All 36 reported editorial fingerprint changes preserve their requirements under this carrier identification; no layer, section or theorem was removed. Outside-folder diff after the specified exclusions is empty. The description accurately records the migration and full names; its shared-folder paragraph addresses rebasing against #7944.
- Filed text: none found.

Overlap check: read BienaymeGaltonWatsonTrees, UniformInfinitePlanarTriangulation, BrownianSnake, PositiveLabelledTrees (#7913), BrownianMap (#7914), and CondensationInRandomTrees. Tree coding and BGW theory remain owned by BienaymeGaltonWatsonTrees; the small native definitions make existing headlines statable. PlanarMaps owns finite map bijections; the other roadmaps consume them for local or scaling limits. SurfaceTopology remains dropped, and the changed text no longer names it. No new ownership claim is introduced.

Source independence: changed passages only. Eight affected passages compared with LGM, JS and the cited supplier definitions; no source prose or illustrative material is reproduced. No new literature locator or layer arrangement was added; the previous arrangement assessment stands. The new native definitions retain the supplier's mathematical conventions and attribution.

Research link: Layers 2 and 4 are the tree codings and their laws on which the scaling limits of random maps are proved (Le Gall–Miermont 2011; Marckert–Miermont 2007; Janson–Stefánsson 2015; Marzouk 2018). 3.5 and 4.6 are the peeling step of Curien's notes. This rests on the README's Downstream consumers and on LGM §§6–7.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: LGM (Clay Math. Proc. 15, 2012), MM, JS (Ann. Probab. 35, 2007; 43, 2015), CS (Probab. Theory Related Fields 128, 2004), K (Electron. J. Combin. 14, 2007); venues from the texts, CS's from citing references, K's from the manifest.

## Not verifiable

- None for the change. Unchanged theorem locators were not reviewed afresh; the seeded sample was revisited only for the affected tree representation and probability conventions.

## Source issues

- none

## For the human reviewers

- none
