# Review of Trusses (pull request #7636 at 03955a3)
**Verdict:** needs changes

**Summary.** Changes are needed to the definition of normality: with the stated arbitrary carriers, even a one-point normal form has nonidentity coarsenings to isomorphic copies. Replace literal identity by isomorphism, or explicitly interpret normality on isomorphism classes. There is one P2 finding, no small corrections and no format notes; the maintainer’s scope decision permits the full review, and no further human decision is requested.

## R01 (P2) — Normality must allow isomorphic copies of the total carrier.

The normality assertion in §3.1, line 422 of `TauCetiRoadmap/Trusses/README.md`, makes the promised normal forms impossible on the carriers used here: “its only labelled coarsening is the identity.” Take the bundle over a point with total poset `{0}`, dimension constantly one and constant label `c`. The map `{0} → {1}` is surjective, preserves both orders and dimension, and preserves its constant labelling strictly. It is therefore a labelled coarsening by lines 394–400, but it is not the identity. The same construction renames any total carrier. The skeleton convention at lines 75–77 applies to `TBord` and `LBord C`, not to bundles; `Suggested.lean`, lines 137–140, explicitly quantifies over arbitrary target types.

Say instead that every labelled coarsening of a normal bundle is an isomorphism, equivalently that its only coarsening **up to the unique isomorphism under its source** is the identity. Use that meaning of normal in §3.2 as well. The terminal-factorization statement in `Suggested.lean` already allows these copies and needs no change.

## Verified sound

The table records finite adversarial witnesses, not proofs of the general targets. The headline targets are coordinate classification (§1.1), singular determination and the open/closed equivalences (§1.2), bundle and iterated classification (§§2.1–2.2), the zigzag equivalence (§2.3), and terminal strict coarsenings (§§3.1–3.2).

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 coordinate classification | Singletons, both dimensions | One order bijection; starting dimension respectively 0 and 1 | Agree | None |
| 1.1 face recovery | 𝕋(3,1) | Strict faces {(0,1),(2,1)}; adjacent regular-to-singular pairs identical | Agree | None |
| 1.1 alternation and counts | 𝕋(1,0), 𝕋(2,0), 𝕋(3,1) | Singular minus regular counts 1,0,−1; endpoint rules give 1,0,−1 | Agree | None |
| 1.1 map classes | Constant 𝕋(3,1)→𝕋(1,1) | Regular preservation true; singular preservation false; injectivity false | Negative control works | None |
| 1.1 strict dimension | Two comparable points, both dimension zero | Adjacency true; strict dimension law false | Wrong model excluded | None |
| 1.1 duality | 𝕋(3,1) | Dimensions 1,0,1→0,1,0; second dual restores 1,0,1 | Agree | None |
| 1.2 bordism classification | All 36 shape pairs with 1–3 elements | 21 bordisms in total; 21 endpoint-preserving monotone singular maps | Counts agree pairwise | None |
| 1.2 dimension and endpoints | Open singleton→𝕋(3,1) | Relation has three pairs; target dimensions 1,0,1≤1; both endpoints related | Agree | None |
| 1.2 singular determination | Open lengths 0→1 and 1→0 | Bordism counts 1,0; monotone map counts 1,0 | Agree | None |
| 1.2 corrected endpoint criterion | Closed singleton→𝕋(2,0), full relation | Singular functionality true; right endpoint clause false; regular cofunctionality false | Counterexample excluded | None |
| 1.2 composition and identity | Open 0→1→closed singleton | Composite relation singleton; five pairs in identity of 𝕋(3,1) | Relation composition agrees | None |
| 1.2 invertibility | Identity of 𝕋(3,1) | Five pairs in face relation; three pairs in diagonal graph | Graph model excluded | None |
| 1.2 open/closed equivalences | Closed 𝕋(1,0)→𝕋(3,0) | Zero bordisms; zero maps Fin 1→Fin 0 in reversed regular direction | Agree | None |
| 1.2 regular dual | f:Fin 2→Fin 1 constant | Counts of f(i)<m are (0,2); regular map sends endpoints to 0,2 | Direction agrees | None |
| 1.2 transpose duality | Open singleton→closed singleton | One relation pair; transposed dual also one pair | Agree | None |
| 1.3 labels | Walking arrow, singleton labels 0→1 and 1→0 | Labelled bordism counts 1,0; Hom counts 1,0 | Agree | None |
| 1.3 composition independence | Three middle elements with constant label c | Three composites id≫id; all equal id | Agree | None |
| 1.3 change of labels | Constant label functor c↦d | Three labels c become d; each identity maps to id_d | Agree | None |
| 1.3 preorder labels | Walking arrow | Inequalities 0≤1 true, 1≤0 false; cross-label existence true,false | Agree | None |
| 2.1 totalization | Open lengths 0→1 over two-element chain | Fibre sizes 1+3=4; totalization has four objects | Agree | None |
| 2.1 functorial classification | Lengths 0→1→closed singleton | Composite and direct transition both relate the sole source to the sole target | Agree | None |
| 2.1 concordances versus maps | Open length 1→0 over a point | Zero bordisms; one constant regular truss map | Distinction necessary | None |
| 2.1 pullback | Restrict preceding four-object bundle to either endpoint | Fibre cardinalities 1 and 3; corresponding functor values 1 and 3 | Agree | None |
| 2.1 labelled classification | One-point base, constant fibre label c | Classifying object is the same labelled fibre; totalization reproduces its labels | Agree | None |
| 2.1 duality | Four-object bundle over 0<1 | Reversed base has fibre sizes 3,1; all dimensions complemented | Agree | None |
| 2.1 empty base | Empty total poset | No fibres and one empty functor; one empty bundle | Agree | None |
| 2.2 iteration | n=0 and displayed open 2-truss | n=0 gives c∈C; top fibre lengths (0,1,0) give cospan 0→1←0 | Agree | None |
| 2.2 dual towers | Open one-point base and open singleton fibre | Both dimensions 1 become 0; dual is closed singleton tower | Agree | None |
| 2.3 collage/zigzag comparison | Length 2→1, parallel arrows u≠v | Outer squares give u=u,v=v; inner triangle requires u=v | Third equation necessary | None |
| 2.3 identity regular slices | Length 0 labelled 0→length 1 labelled 0→1←0 | Two regular slices id_0; two composites equal unique 0→1 | Agree | None |
| 2.3 simple degeneracy | Insert identity into length zero | Singular map empty→Fin 1; regular dual (0,0); both triangle composites id | Agree | None |
| 2.3 discrete labels | Discrete category with two objects | Two components, each has Hom(0,1)=1 and Hom(1,0)=0 | Augmented simplex copies agree | None |
| 2.3 strict versus iso normality | Walking isomorphism 0→1←0 | Identity legs: zero; invertible legs: two; strict removable heights: zero | Distinction agrees | None |
| 3.1 retained-set classification | Coordinate shapes of sizes 1–5, both dimensions | Coarsening counts (2,1),(2,2),(4,2),(4,4),(8,4); equal 2 to the singular count | Agree | None |
| 3.1 factorization order | 𝕋(3,1), retained sets {s},∅ | Identity factors to collapse; {s}⊇∅ | Reversal agrees | None |
| 3.1 strict label descent | Identity cospan and walking-isomorphism cospan | Removable heights 1 and 0; identity-leg tests true and false | Agree | None |
| 3.1 forced closure | Chain 0<1 with nonidentity leg below | N₀={s₀}; closure N={s₀,s₁}; two levels retained | Agree | None |
| 3.1 base change | Restrict forced example to {1} and {0} | Upper: 0 retained versus 1 pulled back; lower: 1 versus 1 | Claimed distinction agrees | None |
| 3.1 change of labels | Collapse walking isomorphism category to terminal category | Before: one retained height; after: zero; functor does not reflect identities | Hypothesis necessary | None |
| 3.1 terminality | Identity-labelled 𝕋(3,1) | Normal target singleton; each of two quotient shapes has exactly one factorization to it | Agree | None |
| 3.1 literal normality | Regular singleton {0} renamed {1} | Labelled coarsening exists; identity on {0} has different codomain | False literally | R01 |
| 3.1 endpoint types | Identity-labelled closed 𝕋(3,0) | Retained set ∅; target has one regular element; endpoint-preserving version retains both endpoints | Agree | None |
| 3.2 forced tower | Top lengths (1,1,1), nonidentity legs only over r₀ | Normalized lengths (1,1,0); base cospan 1→1←0 is not an identity cospan | Base retained | None |
| 3.2 base coarsening | Top lengths (0,0,0), constant labels | Base length 1→0; top total cardinality 3→1 | Agree | None |
| 3.2 zero stage | Labelled point c | No positive-stage maps; unique factorization is identity | Agree | None |

- Sources: all eight seeded sections checked; principal locators include DorDou21 Definitions 2.9, 2.40, 2.54, 2.130, 2.132, 2.125, 2.168, Lemmas 2.51, 2.135, Constructions 2.68–2.74, 2.153–2.159, Proposition 2.179, Terminologies 2.214–2.217, Definition 5.3 and Proposition 5.69; HeiReuVic22 Definitions 1–2 and 5, Lemma 4, Proposition 15; ReuVic19 Definition 7; Dor18 Theorem S.3.4.1.
- Libraries: opened `Mathlib/CategoryTheory/Category/Preorder.lean:46` and `:156`, `Mathlib/CategoryTheory/IsConnected.lean:314`, `Mathlib/AlgebraicTopology/SimplexCategory/Augmented/Basic.lean:35`, and `Mathlib/Logic/Relation.lean:144`; object searches found no existing truss carrier or headline theorem at either pin.
- Ownership: two closest open roadmaps and three related main roadmaps read; zero cross-roadmap supplier citations, zero competing truss owners found; no supplier-citation table is applicable.
- Automatic checks: all worker checks passed, including targeted build and supplier-gap check; independent dependency and section checks also passed, with their output below.
- Lean: original file and nine actual declarations’ explicit `#check @name` probes elaborate, with only three `sorry` warnings and no lost hypotheses; the apparent tenth declaration “on” is prose in a docstring.
- Padding: none of the three theorem probes closes with `simp`, `rfl` or `infer_instance`; the library search supplies no single-lemma replacement.
- Change: new roadmap, no removed base units or fingerprint records; current three-file diff is confined to this folder, metadata has `core = true`, and description matches this head.
- Filed text: none found.

Dependency-check output:
```text
depcheck: 139 roadmaps, 683 edges, 0 problem(s)
sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: open labelled trusses as zigzags (Summary and §2.3), 4 clauses: finite shape and direction → §1.1; bordism and slice indices → §1.2; cross labels and composition → §1.3; equivalence respecting shapes → §2.3. The category carriers are correctly listed as unavailable at the pins in the Lean docstring.

Downstream use: terminal strict labelled bundle coarsening (Summary and §3.1), 4 clauses: finite base and total poset → §2.1 and `OneTrussBundle`; arbitrary category labels → `CategoryTheory.Functor`; strict quotient condition → `IsLabelledCoarsening`; unique terminal factorization → `exists_terminal_labelledCoarsening`. Its complete signature elaborates without additional assumptions.

Downstream use: terminal coarsening of labelled towers (Summary and §3.2), 4 clauses: tower and labels → §2.2; fibrewise surjective regular maps → §3.2; fixed-base normalization and base change → §3.1; induction through labelled classification → §§2.1–2.2 and §3.2. Normality uses the correction R01; the missing tower carrier is explicitly named in the Lean docstring.

Overlap check: read FiniteStratifications (#7637), RegularCellComplexes (#7635), GeometricTopology, DiagrammaticCoherence and ZigzagPreprojective; no shared owned target. FiniteStratifications owns topological entrance stratifications, RegularCellComplexes owns regular CW reconstruction, GeometricTopology owns PL comparisons, DiagrammaticCoherence owns monoidal coherence, and ZigzagPreprojective owns algebras; Trusses owns the finite combinatorial truss and labelled-bordism constructions.

Source independence: 13 passages compared with 4 mathematical sources, with no copied exposition found; largest share DorDou21, 34 of 41 source-specific locator groups in the mathematical body (adjacent locators in one citation grouped together). Contents compared with DorDou21: independent. Its scaffold-order section is omitted, labelled bordisms precede bundle classification, and zigzags and strict normalization are regrouped around the targets; §§1.2, 1.3, 2.1 and 2.2 explicitly force the foundational order.

Research link: the targets provide finite combinatorial diagrams and normal forms for associative higher categories, as described in Reutter–Vicary (2019), Definition 12, and Heidemann–Reutter–Vicary (2022), §§1–2 and Proposition 15. The README’s zigzag comparison and strict normalization distinguish their own variants from those sources.

Scope: in scope by a maintainers’ decision — the specific decision to admit this pull request covers its new comparison and strict-normalization variants. The field is order and category theory; the LICS 2019 and 2022 proceedings are verified through their conference listings. Dorn–Douglas is an AMS monograph according to Dorn’s author page; Dorn’s thesis and Wei’s repository are unrefereed. No cited author matches kim-em. The lowest rung uses Mathlib’s finite orders directly.

Venue evidence: [LICS 2019 accepted papers](https://lics.siglog.org/lics19/accepted.php), [LICS 2022 accepted papers](https://lics.siglog.org/lics22/accepted.php), and [Dorn’s book page](https://cxdorn.github.io/fct-book/). The reviewed DorDou21 numbering is explicitly that of arXiv v1, not the later monograph.

## Not verifiable

- Wei26’s cached text is a repository landing page, not the Lean modules; module-level provenance and reuse were not verified. No target relies solely on a claimed theorem from that code.
- No cited source directly states the exact strict all-endpoint normalization variant or the truss–zigzag equivalence; their explicit constructions and routes were reviewed, without treating the comparison citations as proofs of those variants.

## Source issues

- **Error** in DorDou21 at Definition 2.9, printed p. 81: the source permits dimension to stay constant along a strict face; it should require strict dimension decrease for the asserted interval classification; affects a stated result.
- **Error** in DorDou21 at Observation 2.25, printed p. 84: regular open maps and singular closed maps are asserted balanced without injectivity; it should include injectivity, as in Observation 2.213; affects a stated result.
- **Error** in DorDou21 at Corollary 2.53, printed p. 90: full matching and one functionality condition are asserted sufficient without endpoint conditions; it should include the corresponding endpoint-preservation conditions; affects a stated result.
- **Misprint** in DorDou21 at Observation 2.44, printed p. 88: regular functions are composed in forward order; they should compose in the reverse order because their direction is contravariant; affects a stated result.
- **Misprint** in HeiReuVic22 at Definition 2, printed p. 7: singular slices are indexed below the target length m; they should be indexed below the source length n; affects a stated result.

## For the human reviewers

- none
