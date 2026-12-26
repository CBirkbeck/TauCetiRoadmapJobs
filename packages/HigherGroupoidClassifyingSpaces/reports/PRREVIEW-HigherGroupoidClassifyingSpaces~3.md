# Review of HigherGroupoidClassifyingSpaces (pull request #6817 at a1c7fc6)

**Verdict:** needs changes

**Summary.** One finding remains: the strengthened normalization equations need not admit any homomorphism, so the nerve maps and their downstream comparisons still lack the claimed construction. The other previous corrections are repaired. There are no small corrections or format notes, and no question reserved for human reviewers.

## R01 (P2) — The strengthened normalization equations cannot always be satisfied in a weak bicategory

The replacement promised in TauCetiRoadmap/HigherGroupoidClassifyingSpaces/README.md §0.2, lines 99–107, still cannot supply the maps used in §§1.1, 1.3 and 2.1. It requires “H(r•_x)∘χ_(x,I)=r′•_(Hx)”. Consider the one-object bicategory whose hom-category is the indiscrete groupoid on ℕ, with identity 1-cell 0 and composition a∘b=a+b+1. Its associators and unitors are the unique 2-isomorphisms; all coherence equations hold because parallel 2-cells are unique. Give it the tensor pseudofunctor constant at 0 on 1-cells, and choose the monoidal associator and unitors to have component 0, with all higher comparisons the unique ones. Every 1-cell is an equivalence, the sole object is tensor-invertible, and r•_I=l_I=0. Thus this is an allowed bicategorical group. For any endohomomorphism H, the left side of the displayed normalization equation is H(0)+χ_(I,I)+1≥1, whereas its right side is 0. There is no normalized replacement, even for the identity homomorphism. Raw identity push-forward likewise sends a degenerate triangle labelled 0 to 0∘0=1, not 0.

The pinned `CategoryTheory.Bicategory` explicitly permits this: Mathlib/CategoryTheory/Bicategory/Basic.lean, lines 61–73, supplies unitor isomorphisms rather than identity equations. Cegarra–Heredia, arXiv v2, Lemma 2.6.1(i)–(iii), printed pp. 14–16, works with homomorphic representations and supplies a comparison even for identity push-forward; it does not establish this stronger normalization. The previous review's suggested equations were therefore insufficient. Use the source's classifying-space route through Theorem 4.2.2 and Theorem 5.6.1, defining induced maps up to homotopy and explicitly constructing the based refinements needed here. Update §§0.2, 1.1, 1.3 and 2.1 together; an isomorphism substituted for the equation alone does not make raw push-forward preserve degeneracies.

## Previous findings

- R01 — partly repaired: §0.3 now fixes r•_I=l_I, and §1.1 replaces strict composition with homotopy; §0.2's stronger unit equations need not admit a replacement, as the counterexample above shows.
- C01 — repaired: Conventions distinguish monoidal bigroupoids from bicategorical groups; §0.2 restricts translation biequivalences to the latter.
- C02 — repaired: the Summary now opens with the fusion-extension classification, its O₃/O₄ obstructions and the named consumer.
- C03 — repaired: metadata.toml now contains `core = true` after `topic = "math.AT"`.
- C04 — repaired: §1.2 explicitly derives the sixth coherence equation from the five given equations in dimension 5.
- N01 — repaired: References now names the published Cegarra–Heredia article and explicitly retains arXiv v2 numbering.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions and §0.2 translations | discrete ℕ; discrete S₃ | ℕ: 1+ℕ excludes 0; S₃: g⁻¹(gx)=x | invertible-object hypothesis now present | none |
| §0.2 normalized replacement | one object; indiscrete ℕ hom-groupoid; a∘b=a+b+1 | H(0)+χ+1≥1; required unitor label 0 | no normalized endohomomorphism | R01 |
| §0.3 unit degeneracies | same model, I sole object | r•_I=l_I=0; unique higher comparison on each boundary | unitary representations exist | none |
| §1.1 identity push-forward | identity H; degenerate triangle F_(a,1)=0 | H(0)∘χ=0∘0=1; required 0 | raw push-forward not unital | R01 |
| §1.1 composite homotopy | strict terminal bicategorical group | both maps have one simplex per degree; homotopy constant | boundary case works; general construction still blocked | R01 |
| §1.2 dimension-5 coherence | abelian top labels in ℤ | δ²c=0; alternating sum of six face defects=0; five zeros force sixth zero | cancellation step now stated | none |
| §1.3 replacement independence | same indiscrete ℕ model | π₁=π₂=π₃=0; normalized replacements of identity: empty | realization exists; specified transport route fails | R01 |
| §2.1 based naturality | G=C₂, discrete target S₃ | four homomorphisms; identity postcomposition preserves all four; free quotient has two classes | based distinction retained; general target transport rests on R01 | R01 |

Untouched statement rows stand as in the previous review of `12fee26`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | TauCetiRoadmap.StableHomotopyKTheory §§1.32–1.33 | yes | yes | group bar comparison and groupoid Kan property |
| 2.1 | TauCetiRoadmap.StableHomotopyKTheory §1.3 | yes | yes | realization CW structure |
| 2.1 | TauCetiRoadmap.StableHomotopyKTheory §1.10 | yes | yes | transformation homotopies, with tracks |
| 2.1 | TauCetiRoadmap.StableHomotopyKTheory §1.30 | yes | yes | based comparison with supplied BG |
| 2.1 | TauCetiRoadmap.StableHomotopyKTheory §1.32 | yes | yes | group nerve/bar comparison |
| 2.1 | TauCetiRoadmap.AlgebraicTopology §4.7 | yes | yes | realization and CW structure |
| 2.1 | TauCetiRoadmap.AlgebraicTopology §8.2 | yes | yes | Kan/realization comparison with product convention |

- Source text reopened: Cegarra–Heredia arXiv v2 §1.2, Definition 2.1.1's unitary conditions, Lemma 2.6.1(i)–(iii), Theorem 4.2.2, Theorem 5.6.1 and §5.7; the changed normalization claim fails as above.
- Pinned native carrier reopened: Mathlib/CategoryTheory/Bicategory/Basic.lean:61–73; unitors are isomorphisms, with no strict unit law.
- Supplier citations: seven rows, eight sections resolved on main; the consumer's opening and marking conventions were also read.
- Dependency check output: `depcheck: 148 roadmaps, 758 edges, 0 problem(s)`; no UPWARD or CYCLE.
- Section check output: `sections: 0 finding(s) against bca30b5814e4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; independent `lake env lean` elaboration exited 0 without output. Suggested.lean is unchanged and declares nothing; signature and one-tactic probes have no declarations to test.
- Pull-request title and description checked against this head; they disclose the stronger normalization claim and the absence of a printed proof. No changes lie outside the two authorized roadmap folders.
- Filed text: none found.

Overlap check: the previous scope reads of GrCategoriesAndCrossedModules, InfinityCategoryFoundations, MatesDoubleCategories, StableHomotopyKTheory, FusionExtensionsAndBrauerPicard, FourManifolds and Foams stand for unchanged ownership. This repair adds no owned object or supplier; its normalization claim belongs to this roadmap's weak monoidal-bicategory construction.

Source independence: changed passages only; five passages compared with one source, Cegarra–Heredia, with no copied expression beyond forced mathematical notation. Cegarra–Heredia remains the largest source share (11 of 20 explicit author-named citation occurrences before References). No layer was added, removed or reordered; the previous independent arrangement comparison stands.

Research link: The targets are the homotopy-theoretic inputs of Etingof–Nikshych–Ostrik (2010), Theorem 7.7 and Proposition 7.6, on extensions of fusion categories, and the statement of Cegarra–Heredia (2014), §5.7, that bicategorical groups model connected 3-types; README Summary and both sources as read.

Scope: mainstream mathematics — Cegarra–Heredia, Algebr. Geom. Topol. 14 (2014), 1997–2064 (journal reference on the arXiv listing) and Etingof–Nikshych–Ostrik, Quantum Topol. 1 (2010), 209–273 (publisher's page) state the headline targets; neither author list contains the pull request's author; the lowest rung is one definition layer above Mathlib's bicategories.

## Filed text

Filed text: none found.

## Not verifiable

- The newly supplied published title was not independently confirmed: the [arXiv listing](https://arxiv.org/abs/1203.3664) confirms journal, year and pages, but the publisher endpoint was inaccessible; mathematical locators were checked in arXiv v2.

## Source issues

- none

## For the human reviewers

- none
