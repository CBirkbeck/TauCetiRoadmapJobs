# Review of AccessibleCopresheaves (pull request #4989 at 15aa773)
**Verdict:** needs changes

**Summary.** Changes are needed for four prohibited elaborator-option overrides; deleting those four lines was sufficient for the file to elaborate in a scratch copy. No mathematical counterexample or missing standing hypothesis was found in the presentation, characterization, limit, or restriction statements. There are two small corrections and two format notes, none blocking. Adámek–Rosický Chapter 2 was unavailable for inspection, which remains for human review.

## R01 (P2) — Four unnecessary elaborator overrides violate the default-options requirement.

The acceptance file must elaborate without local option overrides. `TauCetiRoadmap/AccessibleCopresheaves/Suggested.lean`, lines 93, 116, 137 and 157, each sets `backward.isDefEq.respectTransparency` to `false`. Removing exactly these four lines, with every declaration and proof otherwise unchanged, produced a successful `lake env lean` run. Delete those four lines.

## C01 — Attach the source locators to the statements they actually support.

The five sections have no individual source locators, so the bibliography at `TauCetiRoadmap/AccessibleCopresheaves/README.md`, lines 61–63, leaves the reader to infer their correspondence. In particular, Day–Lack §2, pp. 3–4 of arXiv v1, proves the characterization for a locally presentable base; Remark 2.1 explicitly leaves the accessible-base variant unformulated.

Attach Di Liberti, Corollary 2.2.7, p. 7, to §2.2 and Proposition 2.2.14, p. 8, to §2.3; its proof states the accessible-base characterization of §2.1. Identify §§1.1–1.2 as the explicit derivation given here and name their precise library inputs, including `coyonedaEquiv`, `HasCardinalFilteredGenerator.exists_small_generator`, `IsCardinalPresentable.exists_hom_of_isColimit`, and `Types.FilteredColimit.isColimit_eq_iff`. This is a traceability correction: the supplied Lean proofs establish these constructions independently of the broad bibliography.

## C02 — Mark this category-theory roadmap as core.

`TauCetiRoadmap/AccessibleCopresheaves/metadata.toml`, line 1, contains only `topic = "math.CT"`. Add `core = true` so that workers selecting core mathematics include this roadmap.

## N01 — Replace the LaTeX delimiters with Unicode or code spans.

In `TauCetiRoadmap/AccessibleCopresheaves/README.md`, lines 9, 15, 35 and 41, write the universes, cardinal and functors in the project's supported notation.

## N02 — Put Suggested.lean in acceptance-test form.

`TauCetiRoadmap/AccessibleCopresheaves/Suggested.lean` imports another roadmap at line 3, uses the supplier's namespace from line 24, and carries a proved implementation rather than headline signatures. Use permitted pinned-library imports, `TauCetiRoadmap.AccessibleCopresheaves`, and headline theorems with `sorry`, retaining only their necessary simple definitions; identify genuinely unavailable supplier carriers in the module docstring. The proved prototype can inform the implementation without serving as an API catalogue in this file.

## Verified sound

The headline theorems are §2.1 (smallness iff accessibility), §2.2 (pointwise small limits, their existence in the full subcategory, and preservation by inclusion), and §2.3 (accessible precomposition). Section 1.2 is the principal presentation theorem supporting them. All have matching declarations in the submitted module; their shared small-copresheaf carriers come from the sibling roadmap, not from the pinned libraries.

For the computations below, T is the terminal category. D is the cover of the singleton functor on T with two generators a,b, both mapping to ∗, and one relation for every ordered pair. E covers the two-element functor on T by its two distinct elements, with relations only for equal generators. H_A denotes the covariant functor Set(A,−). These are mathematical computations, separate from Lean elaboration.

| Statement | Instance | First value | Compared value | Result / change |
| --- | --- | --- | --- | --- |
| §1.1 presentation | D; empty cover of the empty functor | Quotient of {a,b}: {∗}; empty quotient: ∅ | Functor values: {∗}; ∅ | Agree; no change |
| §1.2 accessible presentation | Set, identity, finite-set generators | Singleton generator 0 mapped to x gives x | Arbitrary element x of a set | Every element covered; no change |
| §2.1 characterization | H_ℕ on Set | Small: one corepresentable | Accessible at ℵ₁, not at ℵ₀ | Both predicates true; no fixed-rank claim |
| §2.1 base hypothesis | Discrete base with more than w-smallly many objects, constant singleton | Smallness false: small support cannot cover base | Functor accessibility true; base accessibility false | Excluded by base hypothesis |
| §2.2 small limits | Empty diagram; product of constant sets 2 and 3 | Pointwise values 1; 6 | Small presentations: one; six singleton generators | Agree; no change |
| §2.2 cardinal bound | Countable product of identity functors; chain of finite subsets of ℕ | Colimit of n^ℕ contains only bounded-image sequences | ℕ^ℕ contains the unbounded identity sequence | ℵ₀ fails; raising to ℵ₁ resolves it |
| §2.3 precomposition | f(S)=S×S; restrict H₂ | H₂(f(S))=S⁴; at S=2: 16 | H₄(S); at S=2: 16 | Accessible and small; correct variance |
| Conventions | Base 0→1 | H₀=(1,1), H₁=(0,1); induced map H₁→H₀ | At 0 the map is ∅→{∗} | Opposite source required; no change |
| `CopresheafCover` | E; empty index proposed for constant singleton | E's images {0,1}; empty image ∅ | Required values {0,1}; {∗} | E succeeds; empty wrong model fails |
| `CopresheafRelationFamily` | D; delete all relations | With relations: every equal-image pair factors | Without relations: a,b map equally but have no witness | `factors` excludes wrong model |
| Relation compatibility | E; add a proposed relation from 0 to 1 | Left image 0 | Right image 1 | `compatible` excludes over-identification |
| `representation` | D at ∗ | Chosen pair (a,id) or (b,id) | Both images ∗ | Choice need not be canonical |
| `representation_spec` | D at ∗ | Image of either possible chosen pair: ∗ | Original element ∗ | Agree |
| `shape` | D | Four left objects; two right objects | Ordered relation pairs 2²; generators 2 | Agree |
| `representingIndex` | D | Six objects mapped to op(∗); every leg id | Corepresentable relation legs id:1→1 | Agree |
| `relation_comm` | D, pair (a,b) | Composite 1→1 sends ∗ to ∗ | Other composite sends ∗ to ∗ | Agree |
| `cocone` | D | All components 1→1 are identity | Both composites on each span are identity | Cocone equations hold |
| `descValue` | D; a cocone with both generator values 3 | Chosen generator maps to 3 | Other generator also maps to 3 | Choice-independent value |
| `descValue_image` | Same cocone, either generator | Descended value 3 | Original leg value 3 | Agree |
| `desc` | Same cocone on T | Component ∗↦3 | Naturality along id: 3=3 | Agree |
| `coconeIsColimit` | D; cocones into a set S | Compatible generator pairs {(s,s):s∈S} | Maps 1→S correspond to s∈S | Unique descent |
| `presentation` | D | Multispan colimit has one element | Original functor has one element | Actual colimiting presentation |
| `CopresheafRelationFamily.isSmallCopresheaf` | D | Presentation witness exists | Smallness predicate true | Agree |
| `ElementIndex` | Set identity, finite-set skeleton | Pairs (n,i) with i<n; none at n=0 | Elements of generator values | Correct dependent sum |
| `element` | Shrunk index of (1,0) | Decoded pair (1,0) | Original pair (1,0) | Shrink equivalence preserves data |
| `cover` | Set identity; target {0,1}, element 1 | Singleton generator mapped by 0↦1 | Target element 1 | Coverage holds |
| `cover_leg_apply` | Same singleton generator and map | Yoneda leg evaluates to 1 | Identity functor applied to map sends 0 to 1 | Agree |
| `RelationDatum` | Two singleton generators with distinguished 0 | Arrows into singleton have equal image 0=0 | Pair into {0,1} selecting 0,1 has images 0≠1 | Equal pair included; unequal excluded |
| `relation` | Shrunk singleton-stage equality datum | Decodes (1,(id,id),0=0) | Original equality datum | No changed arrows or equality |
| `relations` | Singleton maps f=g:1→{0,1} selecting 1 | Relation stage 1, h(0)=1; both composites f | Required pair (f,g) | Simultaneous factorization |
| `AccessibleCopresheaf.isSmallCopresheaf` | Identity on Set | Finite generators and relation stages give a presentation | Identity=H₁ has a one-object presentation | Smallness true by both constructions |
| `isSmallCopresheaf_of_isAccessible` | Constant empty functor on Set | Preserves filtered colimits of empty sets: ∅ | Empty presentation gives ∅ | Agree |
| `smallCorepresentable` | H₂, evaluated at a two-element set | Underlying value has 2²=4 elements | Four maps 2→2 | Agree |
| `smallEvaluationCorepresentableBy` | H₂ and identity on Set | Nat(H₂,Id) has two elements | Id(2) has two elements | Correct Yoneda direction |
| `smallCopresheavesInclusion_preservesLimits` | T; product of sets 2 and 3 | Included product has six elements | Ambient product has six elements | Agree; asserts preservation, not existence |
| `colimit_isCardinalAccessible` | Constant 2, coequalizer of id and swap | Pointwise coequalizer is singleton | Filtered colimit of singleton values is singleton | Nonfiltered outer shape allowed |
| `colimit_isAccessible` | Empty outer diagram | Colimit functor is constant ∅ | Filtered colimits of ∅ are ∅ | Accessible at ℵ₀ |
| `isAccessible_of_smallCopresheaf` | H_ℕ | One-object small presentation | ℵ₁-filtered colimits commute with ℕ-indexed products | Accessibility true |
| `isSmallCopresheaf_iff_isAccessible` | Empty base | Unique functor has empty presentation | Preservation condition vacuous | Both sides true |
| `smallLimit_isAccessible` | Countable product of Id on Set | Product functor H_ℕ | Preserves ℵ₁-filtered colimits | Accessibility true, rank may increase |
| `isSmallCopresheaf_smallLimit_of_accessible` | Same countable product | Product S^ℕ | Corepresentable H_ℕ(S)=S^ℕ | Small presentation exists |
| `smallCopresheaves_closedUnderSmallLimits_of_accessible` | Empty diagram on Set | Terminal functor S↦1 | H_∅(S)=1 | Closure includes empty limits |
| `smallCopresheaves_hasSmallLimits_of_accessible` | Empty accessible base | Small-copresheaf category has one object and one arrow | Every diagram's limit is that object | Empty-base boundary holds |
| `pAdmissible_of_isAccessible` | Constant f:Set→Set with value ∅; restrict H₁ | H₁(f(S))=∅ | Empty presentation | Admissible restriction remains small |
| R01: option removal | All four declaration-local commands removed | Original elaboration: exit 0 | Default-options copy: exit 0 | Delete four commands |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SmallPresheaves §1.1 | Yes | Yes | README line 19; small diagram, actual colimiting cocone, smallness and full subcategory. |
| 2.1 | SmallPresheaves §1.1 | Yes | Yes | README line 21; arbitrary small corepresentable presentations, including the empty diagram. |
| 2.2 | SmallPresheaves §1.1 | Yes | Yes | README line 21; full subcategory and corepresentable objects. |
| 2.3 | SmallPresheaves §3.1 | Yes | Yes | README line 47; all-copresheaf admissibility iff the corepresentable test. |
| 2.3 | SmallPresheaves §3.2 | Yes | Yes | README line 53; restriction on objects and natural transformations. |

- Source sample: all five sections examined; Day–Lack arXiv v1 §§1–2, pp. 2–4, and Di Liberti arXiv v3 Corollary 2.2.7, p. 7, Proposition 2.2.14 and its proof, p. 8, read; §§1.1–1.2 checked as explicit derivations, not as verbatim source theorems.
- Library evidence: `Mathlib/CategoryTheory/Presentable/Basic.lean:51,113,125,332`, `LocallyPresentable.lean:86,101`, `Uniformization.lean:80`, `Limits.lean:154`, `CardinalFilteredPresentation.lean:183`; hypotheses and universe arguments opened at the pin.
- Construction evidence: `Mathlib/CategoryTheory/Yoneda.lean:991,1004`, `Limits/Shapes/Multiequalizer.lean:60,309,418`, `Limits/Types/Filtered.lean:136`; supplier declarations at `TauCetiRoadmap/SmallPresheaves/Suggested.lean:37,77,89,101,113,431` opened.
- Supplier audit: five section edges resolved at the same PR head; no upward edge, cycle, missing supplier statement, or supplier gap found. Dependency output: `depcheck: 155 roadmaps, 800 edges, 0 problem(s)`.
- Lean validation: targeted module build succeeded; original file and all 35 explicit `#check @name` signatures elaborated with exit 0 and no warnings. No standing hypothesis disappeared. The default-options copy also elaborated with exit 0.
- Acceptance and padding: zero sorried declarations, so no admitted-theorem one-tactic probe applies; read all 35 declarations and their proofs. The helper formula at line 249 is exactly `coyonedaEquiv_symm_app_apply`; API bulk is addressed in N02.
- Automatic checks: option overrides confirmed (R01); notation and roadmap import confirmed (N01–N02); chosen-representation objection set aside below. Description matches the new three-folder scope and proved prototypes; no outside-folder diff or removed base material.
- Filed text: none found.

Downstream use: §2.1 characterization, 4 clauses: locally small accessible base → Mathlib `IsAccessibleCategory` plus the hom-universe convention; F:X→Type w → native functor; smallness → SmallPresheaves §1.1; equivalence with accessibility → §§1.2 and 2.1, `isSmallCopresheaf_iff_isAccessible`.

Downstream use: §2.2 pointwise small limits, 5 clauses: small diagram of small functors → SmallPresheaves §1.1 and `SmallCategory J`; a common regular cardinal and arrow bound → Mathlib `uniformization_of_small` and `HasCardinalLT.exists_regular_cardinal`; accessibility of the limit → Mathlib `Functor.isCardinalAccessible_of_isLimit`; smallness and inherited existence → §2.2 and the two closure/existence instances; inclusion preservation → §2.2, `smallEvaluationCorepresentableBy` and `smallCopresheavesInclusion_preservesLimits`.

Downstream use: §2.3 restriction, 5 clauses: accessible bases and accessible f → Mathlib category/functor classes; small restricted corepresentables → §2.1 and composition of accessible functors; admissibility → SmallPresheaves §3.1; actual functor P(Y)→P(X) → SmallPresheaves §3.2; action F↦f⋙F and α↦(α at f(x)) → `smallCopresheafRestriction`. A scratch consumer defined this functor and proved both component formulas by `rfl`, with no extra mathematical hypotheses.

Overlap check: read AccessibleInfinityCategories (#2270), PresentableInfinityCategories (#2270), ModelCategoryTheory (#6810/main), AccessibleLimits, WeakFactorizationSystems, ModelCategories, SmallPresheaves and SmallCopresheafKanExtensions. Shared ordinary accessibility and uniformization belong to Mathlib; small-copresheaf carriers and restriction belong to SmallPresheaves; Kan extension belongs to SmallCopresheafKanExtensions. The infinity-category and model-category roadmaps own different objects. No second owner of the accessible-copresheaf characterization or its small-limit closure was found by object searches across the indexed open heads, main, board packages and pinned libraries.

Source independence: 10 passages compared with 2 sources (five sampled sections, three Summary sentences, two headline docstrings); no copied distinctive wording or reused tables found. Counting separately the five locators in the bibliography, Day–Lack and Di Liberti tie at 2 of 5. Both contents structures were compared: independent; the cover/relation layer supplies the characterization, which supplies the limit and restriction layer, as the Needs lines require. Adámek–Rosický Chapter 2 was not available.

Research link: The characterization and restriction criterion enter Di Liberti's generalized-ionad theory (2022, §2.2). Day–Lack (2007, introduction and §§2–3) studies free cocompletions and their limits, with applications to abstract homotopy theory. This connection is in the sources read, not an inferred downstream promise.

Scope: mainstream mathematics — Category theory; Adámek–Rosický, Cambridge University Press (1994); Day–Lack, Journal of Pure and Applied Algebra 210 (2007); Di Liberti, the same journal 226 (2022). Publisher pages verified all venues; Di Liberti's cited results and Day–Lack's small-functor theory supply the headline context.

Scope evidence: The field is ordinary category theory. The cited authors are Adámek, Rosický, Day, Lack and Di Liberti; no cited manuscript or repository is attributed to Yonoha, and no headline relies solely on a contributor-owned source. The definitions and targets serve free completions and generalized ionads, as the two papers state. The lowest rung directly uses Mathlib's existing Yoneda, multispan, accessibility, uniformization and filtered-colimit APIs. Venues verified at the [Cambridge book page](https://www.cambridge.org/core/books/locally-presentable-and-accessible-categories/94CB48295B6AF097FC232313A57BDE17), [Day–Lack publisher page](https://www.sciencedirect.com/science/article/pii/S0022404906002635), and [Di Liberti publisher page](https://www.sciencedirect.com/science/article/pii/S0022404921001791).

## Not verifiable

- Adámek–Rosický, Chapter 2: the approved source service could not obtain a legal text from its DOI/publisher landing page; no alternative host was attempted. The five targets were also assessed using the available papers, library inputs and supplied proofs.
- The section check is unavailable because this checkout has no `.github/scripts/check_sections.py`; no replacement checker was written.

Automatic checks set aside as false positives: the objection to choice in `CopresheafCover.representation`, reported twice, concerns an explicitly chosen representative; `representation_spec` fixes its image and `descValue_image` proves the induced descent independent of that choice. No canonical representative is asserted.

## Source issues

- none

## For the human reviewers

- Adámek–Rosický Chapter 2 could not be inspected. Decide whether the available source and Lean evidence suffices or obtain a legal copy for that remaining comparison.
