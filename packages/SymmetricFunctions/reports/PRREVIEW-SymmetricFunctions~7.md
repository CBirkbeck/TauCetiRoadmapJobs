# Review of SymmetricFunctions (pull request #6060 at b831d87)

**Verdict:** accepted

**Summary.** The previous blocking finding is repaired: §5.2 again states its definitions and the fundamental theorem of P-partitions, and its consumer now cites it. No blocking finding remains; there is one small correction to the pull request description and no format notes. The earlier source-access and formalisation-licence limitations remain for human reviewers.

## C01 — The description still assigns the P-partition decomposition to its consumer

The description's “What it builds” row for LabelledPosetsAndRankSelection says “labelled posets and the decomposition by linear extensions”, leaving the old ownership claim beside the corrected SymmetricFunctions bullet. `TauCetiRoadmap/LabelledPosetsAndRankSelection/README.md`, lines 101 and 143–145, now imports both from SymmetricFunctions §5.2. Replace that phrase with “enumeration using the P-partitions and decomposition of SymmetricFunctions §5.2”; the order-polynomial, reciprocity and flag-vector entries can stay.

## Previous findings

- R01 — repaired: §5.2, lines 1278–1307, restores the definitions, decomposition and Stanley volume 1 citation; its Needs line uses §5.1 and Mathlib. LabelledPosetsAndRankSelection §§1.1–1.2 cites this owner.
- Previous C01 — repaired: the SymmetricFunctions description bullet now names the rim-hook multiplication, rectangular-tableau size shift, retained P-partition ownership and replacement of its quasisymmetry predicate by the library's.
- Previous C02 — repaired: §2.6 cites arXiv:1408.4497v2, §10.2, Definition 10.4; the definition at printed page 46 has the stated descent convention.
- Previous N01 — repaired: the unchecked fine-grained locators and their hidden comments are removed; the broader book citations remain uncertified below.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.2 labelled poset and partition definition | Two-element chain; three values; increasing/decreasing labels | Weak: six pairs; strict: `(0,1),(0,2),(1,2)`, three pairs | Correct strictness | Restored |
| §5.2 linear extensions | Empty poset, singleton, chain, antichain, three-element fork | Extension counts `1,1,1,2,2`; monotone inverse bijections have the same counts | Correct direction | Restored |
| §5.2 descent composition | Fork labels `(1,0,2)`; words `102`, `120` | Subsets `{1}`, `{2}`; compositions `(1,2)`, `(2,1)` | Correct index shift | Retained with definitions |
| §5.2 generating components and compatibility | Fork; three variables, then set the last to zero | Coefficients of `x₀²x₁,x₀²x₂` both 1; surviving maps `2 =` two-variable count | Quasisymmetric, compatible | Reworded |
| §5.2 fundamental decomposition | Antichain and fork; values below three | `9 = 6+3`; `8 = 4+4`; each map belongs to exactly one cone | Disjoint and exhaustive | Restored |
| §5.2 sum over one word | Words `01`, `10`, `102`, `120`; variables all 1, three variables | Map counts `6,3,4,4 = F₂,F₁₁,F₁₂,F₂₁` | Correct fundamental functions | Reworded |
| §5.2 fundamental expansion | Fork; coefficients of `x₀²x₁,x₀x₁²,x₀x₁x₂` | Direct counts `(1,1,2)`; `F₁₂+F₂₁` coefficients `(1,1,2)` | Equal | Reworded |
| §5.2 product | Disjoint union of two singletons; three values | `9 = 3·3`; polynomial `(x₀+x₁+x₂)²` on both sides | Equal | Retained |
| §5.2 covering-pair dependence | Three-chain labels `(1,0,2)` and `(2,0,1)` | Both give `(0,1,1),(0,1,2),(0,2,2),(1,2,2)` despite different endpoint label order | Same partitions | Retained |
| §5.2 empty case and label hypothesis | Empty poset; antichain with equal labels as negative control | Empty: `1 = F∅`; equal labels put a constant map in two cones, excluded by injectivity | Boundary and hypothesis hold | Restored definitions |
| §2.6 corrected descent citation | Column with entries `0,1`; source entries `1,2` | Roadmap descent `{0}`, major 1; source descent `{1}`, major 1 | Same convention | Locator repaired |

Untouched statement rows stand as in the previous review of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.4 | SchurWeyl §7.5 | main, line 688 | yes | Elementary/complete inverse relation and Newton recursion |
| §1.6 | SchurWeyl §7.7 | main, line 771 | yes | Coproduct compared with splitting alphabets |
| §1.7 | SchurWeyl §7.5 | main, line 688 | yes | Stable involution and specializations |
| §2.3 | SchurWeyl §7.5 | main, line 688 | yes | Both straight-shape Jacobi–Trudi identities |
| §2.6 | SchurWeyl §7.1 | main, line 447 | yes | Standard skew tableaux, transpose and straight comparison |
| §3.6 | SchurWeyl §7.1 | main, line 447 | yes | Standard skew tableaux |
| §5.3, which uses restored §5.2 | SchurWeyl §7.1 | main, line 447 | yes | Skew shapes and standard tableaux |
| §6.3 | SchurWeyl §7.6 | main, line 739 | yes | Stable characteristic and cycle-type formula |
| §6.4 | SchurWeyl §7.2 | main, line 489 | yes | Littlewood–Richardson coefficients as natural counts |
| §6.4 | SchurWeyl §7.6 | main, line 739 | yes | Characteristic of a Specht character |

- Source text: GrinbergReiner Definition 5.2.1, Remark 5.2.3, Propositions 5.2.9–5.2.10, Theorem 5.2.11 and its decomposition proof, Lemma 5.2.17; Adin–Roichman Definition 10.4. Seven locators read in two sources.
- Seeded sample: changed citations in §§1.6, 2.3, 2.6, 3.5, 6.2 and 6.4 inspected; Adin–Roichman verified directly, unavailable book locators listed below. No new mathematical assertion is added by those citation edits.
- Pinned library: `TauCeti.SkewStandardYoungTableau`, `.transpose`, `.botEquiv` read in `TauCeti/Combinatorics/Young/StandardTableau/Skew.lean`, lines 35, 168 and 254; their zero-based entries agree with §2.6.
- All 56 Lean declarations are unchanged since `4610b53`; only the module docstring changes. Direct elaboration succeeds with 33 `sorry` warnings and no other diagnostics; the previous signature and one-tactic checks stand.
- Automatic checks: all passed, including the targeted build, dependency, section and supplier-gap checks. Independent reruns: `depcheck: 66 roadmaps, 235 edges, 0 problem(s)`; `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`.
- Record: restored §5.2 compared with the merge base and main; all old statements retained. Editorial units compared with main; §5.2 correctly classified strengthened for its additional component statements. No unclassified transition; no changes outside the PR-owned paths; `core = true` present.
- Ten cross-roadmap supplier citations resolved above; §5.2 now has no external roadmap supplier, and its consumer's §§1.1–1.2 explicitly import it.
- Filed text: none found.

Overlap check: read SchurWeyl (main and #3027), ClassicalGroups (#3027 and #4629), DifferentialPosets (#3550), IntegralWeylModulesOfGeneralLinearGroups (#3027), PSHAlgebras and NonintersectingPathsAndLGV; none owns the restored P-partition decomposition. Read LabelledPosetsAndRankSelection §§1.1–1.2 and OrderAndChainPolytopes: both cite its owner, SymmetricFunctions §5.2. Other ownership boundaries stand as in the previous review.

Source independence: changed passages only: seven passages compared with two sources, Grinberg–Reiner and Adin–Roichman; only formulas and standard terminology shared. Stanley/EC2 retains the largest locator share, appearing in all 13 numbered sections whose text or citations changed. No layer was added, removed or reordered; the earlier inability to compare EC2's contents remains.

Research link: Layer 6 states Theorems A2.7 and A2.8 of Stanley (1999, Appendix 2 to Chapter 7), the character form of plethysm of Macdonald (1995, I.8) and James–Kerber (1981); ClassicalGroups §4.4 of this pull request uses plethysm for composites of polynomial representations. Rests on the README.

Scope: mainstream mathematics — the added targets are stated in Stanley, *Enumerative Combinatorics* 2 (Cambridge Studies in Advanced Mathematics 62, Cambridge University Press, 1999) and Macdonald, *Symmetric Functions and Hall Polynomials* (2nd ed., Oxford University Press, 1995), venues read in the bibliography of Grinberg–Reiner; no cited manuscript is the pull request author's.

## Not verifiable

- Stanley, *Enumerative Combinatorics* 1, §3.15, and volume 2: their text was not among the sources supplied for this review; the restored decomposition was verified in Grinberg–Reiner instead.
- Broadened references to Macdonald, James–Kerber, Sagan, Fulton, Comtet, Kung–Rota–Yan, Bressoud and Bergeron–Labelle–Leroux: no source text available in this review; deleting an unchecked locator does not certify the remaining attribution.

## Source issues

- none

## For the human reviewers

- **Not tested.** Stanley, *Enumerative Combinatorics* 2 carries most source locators of the added sections; its text and contents page could not be read, so wording and the arrangement of the new Layer 6 were not compared with it.
- **Licence.** Layer 6 of `Suggested.lean` has names parallel to the Axiom formalisation (Apache-2.0, cited under Provenance), for example `sum_prod_cycleProduct` beside its `sum_prod_wreathCycleProduct`; the statements are on different carriers.
