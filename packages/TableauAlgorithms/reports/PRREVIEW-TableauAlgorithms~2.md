# Review of TableauAlgorithms (pull request #6060 at b831d87)
**Verdict:** accepted

**Summary.** Accepted: the repairs introduce no blocking mathematical or dependency defect. There is one small correction, a missing section number in the new DifferentialPosets credit, and no format notes. The earlier licence question and the inability to compare EC2's text remain for human reviewers.

## C01 — The new DifferentialPosets credit should identify §4.3

The added sentence in §2.2, line 436 of `TauCetiRoadmap/TableauAlgorithms/README.md`, credits DifferentialPosets without locating its result. DifferentialPosets §4.3, “Chains in Young's lattice are standard tableaux,” states `chainCount μ.card μ = TauCeti.standardCount μ` and gives the corner recursion. Write “DifferentialPosets §4.3” in that sentence; this is a comparison, not a prerequisite.

## Previous findings

There were no R-numbered findings in the previous report. Its corrections and notes are accounted for below.

- C01 — repaired: §0.2 now gives EC1 Theorem 3.20.1, p. 376, as requested. This round could not independently reopen EC1.
- C02 — repaired: PlanePartitions is no longer named as a consumer in the Summary or Downstream consumers.
- C03 — repaired: §2.1 explicitly assigns the rectification–Knuth equivalence to SchurWeyl §7.1, using the Knuth reading word of §1.1.
- C04 — partly repaired: §2.2 credits DifferentialPosets and distinguishes the bijective refinement; the section number is still absent (C01 above).
- N01 — repaired: the two roadmap imports are gone; `LinExt` and `standardize` have real local bodies and explicit ownership credits.
- N02 — repaired: both missing docstrings and all seven missing README names have been supplied.
- N03 — repaired: the unverified secondary locators and working comments have been removed; the arXiv numbering convention remains explicit.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `LinExt`, conventions and §0.1 supplier | empty, singleton, two-chain, two-antichain | extension counts: 1, 1, 1, 2; reverse two-chain word rejected | agrees with SymmetricFunctions §5.2 | local carrier |
| §0.2 unique promotion chain, new docstring | two-antichain, word 01; two-chain, word 01 | unique chains [0] and [0,1]; promotion gives 10 and 01 | true | docstring only |
| `standardize`, §1.2 | empty word; 110; 121 | ranks [], 120, 021; sorted positions [], 201, 021 | inverse stable sort, including ties | local definition |
| §1.1 Knuth class, added name references | 121 and 211 | both insertion tableaux 11/2; reading word 211 inserts to 11/2 | unchanged comparison holds | names only |
| §1.3 dual Greene, revised source line | 110, k = 0,1,2 | decreasing-union maxima 0,2,3; column sums 0,2,3 | true | citation only |
| §1.4 preservation, new docstring | insert 1 into row 12; empty tableau | column insertion gives 112 and [1]; both weak rows, strict columns | true | docstring only |
| §2.1 ownership of rectification–Knuth equivalence | skew (2,1)/(1), upper 1/lower 0; exchanged entries | words 01 and 10 rectify to row 01 and column 0/1; different insertion tableaux | equality and inequality distinguished | supplier credit |
| §2.2 chain count and linear extensions | shape (2,1); empty shape | two chains via (2) or (1,1), two tableaux, two extensions; empty counts all 1 | agrees with DifferentialPosets §4.3 | C01 |
| §2.3 `wordShape`, added name reference | word 102 | insertion 02/1; shape (2,1) from both row lengths and cells | true | name only |
| §2.4 reflection, revised source line | the two tableaux of shape (2,1) | evacuation exchanges 02/1 and 01/2; initial two-cell shapes (2) and (1,1) exchange | true | citation only |
| §2.5 promotion, revised source line | tableau 02/1 | sliding and adjacent-swap promotion both give 01/2 | true | citation only |
| §3.1 involution, revised source line | permutation 102 | P = Q = 02/1; one fixed point, one odd column | true | citation only |
| §3.2 dual RSK, revised source line | empty array; [(0,0)] | outputs ([],[]) and ([[0]],[[0]]); respective target counts 1 and 1 | true | citation only |
| §3.3 growth diagram, relocated locator | permutation 10, square i=k=1 | lower corner ∅, middle corners (1),(1), upper (1,1); second-row addition gives (1,1) | true | citation only |

Untouched statements and their adversarial rows stand as in the previous review of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SymmetricFunctions §5.2 | yes | yes: finite-poset linear extensions | replacement supplier |
| 0.2 | SymmetricFunctions §5.2 | yes | yes: same carrier | replacement supplier |
| 1.1 | SchurWeyl §7.1 | yes | yes: Knuth relations and insertion characterization | ownership retained |
| 1.2 | WordAndPermutationStatistics §1.1 | yes | yes: inverse stable sort | local body agrees |
| 1.2 | SchurWeyl §§7.1–7.2 | yes | yes: standardization and matrix RSK | unchanged |
| 1.3 | SchurWeyl §7.1 | yes | yes: increasing Greene invariants | unchanged |
| 1.4 | SchurWeyl §7.1 | yes | yes: insertion and Knuth equivalence | unchanged |
| 2.1 | SchurWeyl §7.1 | yes | yes: slides, rectification and Knuth characterization | credit repaired |
| 2.1 | SymmetricFunctions §2.6 | yes | yes: skew standard descents | unchanged |
| 2.2 | SymmetricFunctions §5.2 | yes | yes: linear extensions | replacement supplier |
| 2.2 | PartitionProductsAndShapes §4.1 | yes | yes: covers as adding one cell | unchanged |
| 2.3 | SchurWeyl §7.1 | yes | yes: inward slides | unchanged |
| 2.4 | SchurWeyl §§7.1–7.2 | yes | yes: rectification and evacuation | unchanged |
| 2.5 | SchurWeyl §7.2 | yes | yes: evacuation | unchanged |
| 3.1 | SchurWeyl §7.2 | yes | yes: transposition symmetry of matrix RSK | unchanged |

- Sources reopened: Stanley arXiv:0806.4717v2, §2, Theorem 2.1 and Lemma 2.2; Adin–Roichman arXiv:1408.4497v2, §2.5.1–2.5.2. EC1's requested page correction matches the preceding review's witness; EC2's relocated theorem remains uncertified.
- Pinned declaration inspected: `Tuple.sort`, `Mathlib/Data/Fin/Tuple/Sort.lean:82`; local `standardize` is exactly the supplier's body. No new sorried theorem was introduced, so the prior padding probes stand.
- Signatures: all 76 declarations checked with `#check @name` on a copy; the new carriers retain their order/finiteness binders. The four flagged order-instance omissions concern order-independent list operations or an explicitly supplied relation, not lost hypotheses.
- Automatic gate: every check passed, including targeted build, dependency, section and supplier-gap checks. Independent elaboration succeeded with 41 `sorry` warnings and no other warnings.
- Dependency output: `depcheck: 66 roadmaps, 233 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- PR text and outside changes: the folder is correctly described as new; its headline list is unchanged. The merge-base diff contains only the named folders and fingerprint record; intervening main-branch changes are not this PR's edits. `core = true` is present.
- Filed text: none found.

Overlap check: read SchurWeyl, SymmetricFunctions, NonintersectingPathsAndLGV and DifferentialPosets; linear extensions belong to SymmetricFunctions §5.2, rectification–Knuth characterization to SchurWeyl §7.1, the general chain-count development to DifferentialPosets §4.3. TableauAlgorithms retains the skew-shape bijections; NonintersectingPathsAndLGV owns path determinants. No new ownership conflict in the changed passages.

Source independence: changed passages only; five passages compared with two sources (the three linear-extension descriptions and the promotion-chain docstring against Stanley §2, the chain-count credit against Adin–Roichman §2.5); no copied prose found. EC2 has the largest share, appearing in 11 of 14 section Source blocks; its text remains unreadable. No layer was added, removed or reordered, so the previous arrangement assessment stands.

Research link: Layer 0 is Schützenberger's promotion and evacuation (1972) in the form of Haiman (1992) and Stanley (2009); Layer 1 is Schensted (1961), Knuth (1970), Greene (1974) and Lascoux–Schützenberger (1981); Layers 2–3 are Fomin's growth diagrams (1994, 1995). From the README's source lines and Stanley 2009, §2.

Scope: mainstream mathematics — Stanley, Electron. J. Combin. 16(2) (2009); Stanley, EC1, Cambridge University Press 2012; Knuth, Pacific J. Math. 34 (1970); Schensted, Canad. J. Math. 13 (1961); Fomin, J. Algebraic Combin. 4 (1995). Venues from the texts read and from the DOI landing pages; no cited author is the pull request's author.

## Not verifiable

- EC2, including Theorem 7.13.5 moved to §3.3 and its second-edition p. 363: no readable legal text supplied; relocation fits the previous report's second-hand witness, not a fresh source certification.
- EC1 Theorem 3.20.1: the sources service refused the author's abbreviated URL; the p. 376 correction relies on the preceding report's direct witness.
- Sagan, Fulton, Aigner, Knuth 1970, Schensted 1961 and the other inaccessible sources listed in the previous review were not newly certified. Removing their unverified locators does not certify their contents.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` shares the names `deltaWord`, `gammaWord`, `gammaStarWord`, `KnuthMove`, `KnuthEquiv`, `stdWord`, `colInsert` with AxiomMath/EnumerativeCombinatorics (Apache-2.0, commit 21382f1, `Poset/Promotion/PromotionEvacuation.lean`, `YoungTableau/Knuth/KnuthEquivalence.lean`); the definitions differ, and the README cites the repository.
- Not tested: EC2 carries the largest share of the locators (13 of 48) and could not be read; wording and arrangement were not compared with its text.
