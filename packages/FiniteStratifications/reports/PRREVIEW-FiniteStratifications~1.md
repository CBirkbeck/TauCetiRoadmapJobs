# Review of FiniteStratifications (pull request #7637 at f06c2cf)
**Verdict:** needs changes

**Summary.** One Lean target is false. `isOpenMap_toLowerSet_iff` drops the hypothesis that the order on the index is the incidence order, and a two-point discrete space refutes it; the refutation is proved in Lean. Two Checks assert false facts: the cut interval is placed inside complexes that do not contain it as an open constructible subset, and the stratified simplex is presented as a case of §3.3. No target carries a locator, although Dorn–Douglas Appendix B and Lurie's *Higher Algebra* §A.6 state nearly all of them. Two §2.1 headlines that can be stated at the pins are missing from `Suggested.lean`. There are seven small corrections and three format notes, and one question for the human reviewers about how closely the selection of material follows Dorn–Douglas Appendix B.

## R01 (P1) — `isOpenMap_toLowerSet_iff` is false: continuity alone does not make the frontier condition imply openness

The Lean target in `Suggested.lean`, lines 77–80, assumes only that `WithLowerSet.toLowerSet ∘ σ` is continuous. Continuity gives "incidence implies `≤`" and nothing in the other direction. When `≤` is strictly larger than the order that incidence generates, the frontier condition can hold while the map is not open. An implementer is asked to prove something false.

Counterexample: `X = Bool` with the discrete topology, `P = Bool` with `false < true`, `σ = id`. The map is continuous. `ClosureMeets σ s t` holds only for `s = t`, so the frontier condition holds. The image of the open set `{true}` is `{true}`, which is not a lower set, so the map is not open. This refutation compiles at the pins (≈15 lines against this file). The README's version (§1.1, lines 91–93) is about the characteristic map *to the entrance poset*, and with that hypothesis it is true (Dorn–Douglas, Lemma B.53, p. 245). The ⇒ direction holds as stated.

Repair: add the hypothesis `(hq : ∀ s t, s ≤ t → Relation.ReflTransGen (ClosureMeets σ) s t)`, or `IsQuotientMap (WithLowerSet.toLowerSet ∘ σ)` together with surjectivity, and say in the docstring that `P` is the entrance poset.

## R02 (P2) — The cut interval is not an open constructible subset of the complexes the Checks name

Three places say this. The §2.1 Check (lines 181–182) says it is "the open constructible subset of the classifying stratification of the cospan `a → p ← b`". The §3.2 Check (lines 271–272) calls it "an open constructible subset of the closed interval with three cells". The Worked examples (lines 299–300) say the same as §3.2. A reader who tests §2.1 or §3.2 on these examples gets objects that do not exist.

Computation: the classifying stratification of `{a, b < p}` is the closed interval `[a, b]` with strata `[a, p)`, `{p}`, `(p, b]`. Each lower set gives a union of these strata, and none of them is the open interval with strata `(0, ½)`, `{½}`, `(½, 1)`. The three-cell closed interval has open cells `{0}`, `(0, 1)`, `{1}`, and `(0, 1)` is not cut at `½`.

Repair:
- In the §3.2 Check and the Worked examples, use the closed interval subdivided at its midpoint (three vertices, two edges, five cells). The cut interval is its open constructible subset over the lower set `{e₁, m, e₂}`, whose entrance poset is the cospan.
- In §2.1, the Check could state the computed classifying stratification of the cospan instead.

## R03 (P2) — The §3.3 Check's justification is false: the classifying stratification of `[n]` is not an open-cell stratification

The §3.3 Check (lines 293–295) says that `Entr [n] ⟶ nerve [n]` is "the case `X = |Δ([n])|` with its classifying stratification, a regular cell complex by RegularCellComplexes §2.1". This sends a reader to §3.3 for a fact that §3.3 does not cover.

For `n = 1` the strata are `[v₀, v₁)` and `{v₁}`, and `[v₀, v₁)` is not homeomorphic to an open cell. In general, by §2.1 an open-cell stratification is the classifying stratification of the dual face poset `Fᵒᵈ`. That poset is a chain only for a point, since the boundary of a regular `k`-cell has at least two `(k − 1)`-cells. The conclusion itself is true, but it comes from §3.1, not §3.3:
- the last bullet of §3.1 makes `Entr [n] ⟶ nerve [n]` a trivial fibration, so `Entr [n]` is a quasicategory;
- Tau Ceti's `SSet.QCat.IsCategoricalEquivalence.of_rlp_monomorphisms` then makes it a categorical equivalence.

Repair: replace the justification with that one, and move the Check to §3.1 (or mark it as used by §3.3).

## R04 (P2) — No target carries a source locator, although the sources state nearly all of them

None of §§1.1–3.3 cites a source at a claim. The References (lines 357–362) name "Appendix B … especially Lemma B.80 and Corollary B.81" and "Appendix A.6", but no target is tied to them. As written, the research-level §3.3 and the characterizations of §1.2 are unsupported in the text, and none of the seven sections could be checked against a locator. Every result below was read at its locator; pages are the printed pages of arXiv:2112.14700v1 and of the 2017 *Higher Algebra* on Lurie's page.

| Section | Locators to add |
|---|---|
| §1.1 | Dorn–Douglas Def. B.6, B.8, B.10 (p. 236); Lemma B.22 (p. 238) for continuity; Lemma B.53 (p. 245) for the frontier bullet (stated for the map to `Entr(f)`); Terminology B.62 (p. 248) for products |
| §1.2 | Lemma B.26 (p. 239), the same hypotheses as the first bullet; Lemma B.31 (p. 240); Construction B.36 and Lemma B.37(1) (pp. 241–242). Note on B.36: Dorn–Douglas remark that the split characteristic map need not be continuous; the README's hypothesis of finitely many components is what makes it so. Lemma B.55 (p. 246) for coarsenings |
| §2.1 | Construction B.43 (p. 244); Construction B.57 (p. 247); Proposition B.75 (p. 251), with the explicit chart of HA Proposition A.6.8 (p. 1435); Proposition B.76 (p. 251) |
| §2.2 | Def. B.44 (p. 244); Def. B.61 and Observation B.63 (pp. 247–248); Def. B.64 (p. 248); Observation B.68 (p. 249); Observation B.77 (p. 251) |
| §3.1 | Def. B.5 (p. 236), Def. B.78 (p. 252); HA Def. A.6.2 and Thm A.6.4 (p. 1428), in the exit convention |
| §§3.2–3.3 | Lemma B.80 and Corollary B.81 (p. 252); HA Thm A.6.10 (p. 1435) for simplicial complexes |

Repair: put these locators at the claims.

## R05 (P2) — Two §2.1 headlines that can be stated at the pins are absent from `Suggested.lean`

The overview's second headline has two parts the file does not state, and the module docstring (lines 23–26) does not call them unstatable:
- the open-cell stratification of a finite regular CW complex is isomorphic to the classifying stratification of its entrance poset;
- the classifying stratification is natural in monotone maps.

For the first, the docstring's reason ("which uses RegularCellComplexes §2.1") is about the proof, not about whether it can be stated. Both statements elaborate against this file, given the extra import `TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Map`, using the same CW encoding as `exists_isEntrancePath_iff_of_regular`:

```lean
theorem exists_homeomorph_classifying_of_regular [T2Space X] (C : Set X) [CWComplex C]
    [RelCWComplex.Finite C] (hreg : …) (σ : X → P) (hsurj : ∀ p, ∃ x ∈ C, σ x = p)
    (hσ : …) : -- hreg, hσ as in exists_isEntrancePath_iff_of_regular; [Nonempty P] [Finite P]
    ∃ e : Realization (orderComplex P) ≃ₜ C, ∀ z, σ (e z) = classifying P z
theorem classifying_realizationMap [DecidableEq Q] (g : P →o Q) (x : Realization (orderComplex P)) :
    classifying Q ((TauCeti.AbstractSimplicialComplex.orderComplexMap g).realizationMap x) =
      g (classifying P x)
```

Repair:
- state both;
- name conicality in the docstring as not statable, with the missing carrier (an open cone on a stratified space), unless the author states it.

## C01 — The universal property of the connected refinement is worded in the reversed direction

Two places use the wrong direction:
- §1.2, lines 128–129: "every stratification whose characteristic map factors through `f`";
- the docstring of `exists_connectedRefinement`, lines 90–91: "every stratification factoring through it".

The intended stratifications τ′ are those through which `f` factors (`f = h ∘ τ′`). Read literally, the claim is false: a stratification `f` with connected fibres and the constant τ′ = k ∘ f have one part, which is not contained in a component of a fibre. Write "every stratification through whose characteristic map `f` factors", as in Dorn–Douglas Lemma B.37(1).

## C02 — `exists_connectedRefinement` does not pin the order of `Q` to the entrance order of `τ`

The statement (lines 92–98) asks only that `τ` be continuous and that its incidence be antisymmetric, so any partial order on `Q` containing the incidence relation is allowed. The docstring speaks of "entrance posets" and of the universal property, and neither is stated. Add `∀ a b, a ≤ b ↔ Relation.ReflTransGen (ClosureMeets τ) a b`. Then either state the factorization property or drop it from the docstring: it follows from the partition clause.

## C03 — `isOpen_preimage_classifying_iff` follows from `isQuotientMap_classifying` in one step

The statement (lines 122–126) closes by a single `exact` from `(isQuotientMap_classifying P).1.isOpen_preimage` and `Topology.IsLowerSet.isOpen_iff_isLowerSet`. As a target it asks for nothing beyond the quotient-map theorem. Mark it as a sanity check of that theorem, or move it to the README as a Check.

## C04 — The triangle Check of §2.2 needs the total space restratified with the base

Lines 218–219 say that with the base stratified by `(0, 1]` and `{0}` the projection is stratumwise locally trivial. If the triangle keeps a single stratum, `τ ∘ p` takes two values while the triangle's characteristic map is constant, so `p` is not a stratified map. Add "and the triangle by the preimages of these strata".

## C05 — The open sets of the index are unions of open stars, not the open stars themselves

Conventions, lines 60–61: "The open sets of the index are the open stars `Iic t`". For two incomparable elements, `Iic a ∪ Iic b` is open and is no `Iic t`, and `∅` is open too. Write "the open stars `Iic t` are the minimal open neighbourhoods, and the open sets are the lower sets".

## C06 — The open-simplex bullet of §2.1 restates AlgebraicTopologyPartII §16.1a

Lines 170–172 ask to prove that open simplices give the dual face poset. AlgebraicTopologyPartII §16.1a, which is on main, already states for any abstract simplicial complex that open simplices satisfy the frontier condition with incidence order the face order. With the frontier bullet of §1.1, that gives this bullet at once. Cite §16.1a on the §2.1 *Needs* line and present the bullet as its translation through `OrderDual`.

## C07 — The currying bullet of §2.2 uses a stratification that is not one when `Z` is disconnected

Lines 197–198: "a locally compact Hausdorff `Z` with the trivial stratification". In this roadmap strata are connected, so for disconnected `Z` neither `Z` nor `Z × X` is stratified as stated. Either assume `Z` connected, or define the maps by the equation `τ ∘ F = φ ∘ σ ∘ pr₂`, which needs no stratification of `Z`.

## N01 — Tau Ceti's order-complex names lack their namespace

`AbstractSimplicialComplex.orderComplex` and `orderComplexMap` (lines 63, 157, 174, 341) are `TauCeti.AbstractSimplicialComplex.*` at the pin.

## N02 — "Layer 1.2" in the §1.1 Check (line 108) means §1.2.

## N03 — "realizes covers as a map of posets" (line 132) is defined only for maps from spaces

Say "every cover `q ⋖ q′` of `Q` has `p ≤ p′` in `P` with `h p = q`, `h p′ = q′`" (Dorn–Douglas Remark B.27).

## Questions for the author

- Could the entrance simplicial set be a `SSet.Subcomplex` of `TopCat.toSSet.obj X`? Its simplices would be the singular simplices whose composite with `σ` factors through the least-support map of the topological simplex. That would make §§3.2–3.3 statable against Mathlib's `SSet.hoFunctor` and Tau Ceti's `SSet.QCat.IsCategoricalEquivalence`. I did not write the closure proof, so I cannot say whether this is light enough for the file.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.1 incidence; `continuous_toLowerSet_iff` | cut interval; sin(1/x) example; two half-open arcs | cut: a→p, b→p; sin: C→A, C→B, A→B, cl A ∩ B = {0}×[−1,1] ≠ B; arcs: a→b→a | iff holds; Checks true | none |
| §1.1 lower set, products | chain through intermediate stratum; product steps | intermediate a_i ≤ t ∈ L stays in L; (s,u)→(t,u)→(t,v) by coordinates | holds | none |
| `isQuotientMap_toLowerSet_iff` | P = {s<t}, X discrete two points | not quotient ({t} preimage open, not lower); generated order is equality ≠ ≤ | both sides false: holds | none |
| `isOpenMap_toLowerSet_iff` | X = Bool discrete, σ = id | continuous ✓; frontier ✓; image {true} not lower: not open | false (Lean proof) | R01 |
| `isStratification_toDual` | Lean proof | preimage Ici s = complement of preimage of lower (Ici s)ᶜ; five lines | holds | none |
| §1.2 quotient iff realizes covers | [0,1] = (½,1] ∪ (0,½] ∪ {0} | a⋖b, b⋖c realized; a ≤ c only through b | holds (DD B.26) | R04 |
| §1.2 coarsenings | monotone h has convex fibres | convex F: comparability-connected ⇔ →-connected | holds (DD B.55) | none |
| `exists_connectedRefinement` | [0,1]→{g<p}; components in one fibre | refinement {g}<{p₀,p₁}; components closed in fibre, no arrows | true; order of Q free | C01, C02 |
| `isQuotientMap_classifying` | P = [1]; cospan {a,b<p} | [1]: [v₀,v₁),{v₁}; ClosureMeets s t ⇔ s ≤ t; fibres star-shaped | holds | none |
| `isOpen_preimage_classifying_iff` | one-tactic probe | closes by one exact from the quotient theorem | sanity check | C03 |
| §2.1 functoriality | g : [1]→[0] | support {0,1} ↦ {0}; min 0 ↦ 0 = g(0) | holds; statable, absent | R05 |
| §2.1 conicality | P = {a<p<b} at p | star(p) ≅ C°{a} × C°{b}; cone point ↦ p, else a | holds (HA A.6.8, DD B.75) | R04 |
| §2.1 regular cells | 3-cell interval, F = {v₀,v₁<e} | max_F(support) = cell: e-interior, vertices match | holds; statable, absent | R05 |
| §2.1 / §3.2 Checks, Worked examples: cut interval | cospan strata; 3-cell open cells | [a,p),{p},(p,b]; {0},(0,1),{1}: (0,1) cut at ½ in neither | false | R02 |
| §2.2 C_id([1],[1]) | straight-line homotopy | h_s(1)=1; x<1 ⇒ (1−s)f(x)+sx < 1 | holds | none |
| §2.2 triangle Check | base restratified only | σ_E constant, τ∘p two-valued: not stratified | slip | C04 |
| §2.2 currying | Z = two points; `Homeomorph.curry` | strata of Z × X disconnected; curry needs local compactness of Z, X | wording | C07 |
| §3.1 `IsEntrancePath.le` | σ⁻¹(Iic σy) open at γ(1) | γ(t) in stratum of x near 1 ⇒ σx ≤ σy | holds | none |
| §3.1 lifting property | m = 0; m ≥ 1 cone from barycentre | strata of |Δ[n]| convex; interior ↦ min support φ(0) | holds | none |
| §3.1 circle Check | Entr S¹ = Sing S¹ | π₁ = ℤ: not equivalent to a point | holds | none |
| `exists_isEntrancePath_iff_of_regular` | triangle: x in 2-cell, y vertex | ⇐ segment in ball, interior open; ⇒ y ∈ closed cell, normality (RegularCellComplexes §1.1) | holds | none |
| §3.3 statement | simplicial (HA A.6.10); regular cells (DD B.80) | mapping spaces contractible or empty | holds | R04 |
| §3.3 Check | [1] classifying stratum [v₀,v₁) ≅ [0,1) | not an open cell; true via §3.1 and `of_rlp_monomorphisms` | false justification | R03 |
| §3.3 S² remark | Sing S² → Δ[0] | ho = Π₁ ≃ point; π₂ = ℤ ≠ 0 | holds | none |
| Conventions: open stars | P = {a,b} discrete | Iic a ∪ Iic b open, no Iic t | wording | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | RegularCellComplexes §2.1 | yes (this pull request) | yes: `h` carries points with support maximum `c` onto `openCell c` | none |
| §2.1 | GeometricTopology §11.1 | yes (main) | partly: closed star = join, vertex star = cone on link | product of cones on a join is §2.1's own step (HA A.6.8 chart) |
| §3.2 | RegularCellComplexes §2.1 | yes | yes | none |
| §3.3 Check | RegularCellComplexes §2.1 | yes | no: classifying stratification of `[n]` is not an open-cell one | R03 |
| §2.1 (prose) | AlgebraicTopologyPartII §16.1a | yes (main) | yes, open-simplex item | C06 |
| overview, scope | ImplicitAtlases §6.1 | yes (main) | yes, cell-like stratifications | none |

- Downstream use: §3.3 categorical equivalence, 7 clauses:
  - finite regular complex → Mathlib `CWComplex` + RegularCellComplexes §1.1;
  - open-cell strata → §2.1;
  - open constructible `U` → §2.1;
  - `P_U` → §1.1 lower-set bullet;
  - `Entr U` and its map to the nerve → §3.1 (no Lean carrier, question above);
  - `Quasicategory` → Mathlib;
  - `IsCategoricalEquivalence` → Tau Ceti (nerve instance `Mathlib/AlgebraicTopology/Quasicategory/Nerve.lean`).
- Downstream use: §2.1 regular-cell comparison, 5 clauses:
  - complex → RegularCellComplexes §1.1;
  - face poset → RegularCellComplexes §1.2;
  - `classifying` → this file;
  - homeomorphism → RegularCellComplexes §2.1;
  - `σ ∘ h = λ` → §2.1 (Lean absent: R05).
- Downstream use: §1.2 stratifications = connected quotients, 4 clauses:
  - `WithLowerSet` → Mathlib;
  - `IsQuotientMap` → Mathlib;
  - connected fibres → `IsConnected`;
  - stratification → `IsFiniteConnectedStratification`.
- Source locators checked against the text: Dorn–Douglas Defs. B.5–B.10, B.44, B.47, B.61, B.64, B.78; Lemmas B.19, B.22, B.26, B.31, B.37, B.53, B.55, B.80; Constr. B.36, B.43, B.57; Obs. B.63, B.68, B.77; Props. B.75, B.76; Cor. B.81. HA Def. A.6.2, Thms A.6.4, A.6.10, Prop. A.6.8. Treumann Thm 1.2.
- Library declarations opened at the pins:
  - Tau Ceti `FiniteStratification` (`Topology/Stratification/Finite.lean`);
  - Tau Ceti `IsStratification`, `isStratification_iff_continuous`, `restrictPreimage`, `prodMap` (`CellLike.lean`);
  - Tau Ceti `orderComplex`, `orderComplexMap`, `Realization`, `openStarRealization`, `closedStarJoinHomeomorph`, `SimplicialMap.realizationMap`, `SSet.QCat.IsCategoricalEquivalence`, `of_rlp_monomorphisms`;
  - Mathlib `isOpen_iff_isLowerSet`, `WithUpperSet.toDualHomeomorph`, `continuous_comp'`, `Homeomorph.curry`, `IsQuotientMap`, `IsLocallyClosed`, `connectedComponentIn`, `IsConnected.union`, `FiberBundle`, `Trivialization`, `RelCWComplex.map`/`source_eq`, `SSet.hoFunctor`, `SSet.Quasicategory`.
- Cross-roadmap citations resolved: 4 roadmaps, 5 citations (table above). Tau Ceti's `IsStratification.restrictPreimage` and `prodMap` give only the closedness parts of the §1.1 lower-set and product bullets, so these bullets are not duplicates.
- Dependency check: "depcheck: 55 roadmaps, 186 edges, 0 problem(s)", with no UPWARD or CYCLE line. Section check: "sections: 0 finding(s) against 1871f3adfe78". The worker's text checks all passed.
- Elaboration:
  - `Suggested.lean` elaborates with 9 `sorry` warnings only.
  - `#check` of all 14 declarations agrees with their README statements; `IsEntrancePath` loses an unused `[PartialOrder P]`, which is harmless.
  - Probes: R01's refutation compiles; both R05 statements elaborate.
- `metadata.toml` has `topic = "math.AT"` and `core = true`, which is correct for an algebraic-topology roadmap.

Overlap check: read RegularCellComplexes, Trusses, InfinityCategoryFoundations, CartesianFibrations, AdjointFunctorsAndLocalizations, ImplicitAtlases and AlgebraicTopologyPartII. Two objects are shared:
- the regular-cell reconstruction, owned by RegularCellComplexes §2.1 and cited here;
- the open-simplex stratification, owned by AlgebraicTopologyPartII §16.1a (C06).

Nothing else is shared, and no other roadmap mentions exit or entrance paths.

Source independence: 10 passages compared with 3 sources (Dorn–Douglas, HA §A.5–A.8, Treumann), with no wording shared beyond a bibliography title. The largest share of locators is Dorn–Douglas, 3 of 4 locators (all in the References). Contents compared with Dorn–Douglas Appendix B (B.1–B.3): not one to one, and the order is forced by the *Needs* lines:
- Layer 1 takes the first three parts of B.1 together with B.53 and B.55 from B.2;
- §2.1 joins B.1's classifying stratifications with B.3;
- Layer 3 goes beyond B.78–B.81 (the exit simplicial set, the lifting property, the homotopy-category form);
- the order follows §2.1 → §§1.1–1.2, §2.2 → §2.1 and §3.1 → §§2.1–2.2.

Research link: Layers 1–3 are the stratified foundations of Dorn–Douglas's framed combinatorial topology (arXiv 2021, Appendix B) and the exit-path ∞-categories of Lurie's HA §A.6 (Thms A.6.4, A.6.10). These underlie MacPherson's description of constructible sheaves (Treumann 2009, Thm 1.2). This line rests on the README's References and the texts read.

Scope: mainstream mathematics — exit paths of stratified spaces in Treumann, Compositio Math. 145(6) (2009), 1504–1532, and regular CW complexes in Björner, European J. Combin. 5(1) (1984), 7–16 (both venues checked against Crossref). The targets in their stated form are in Dorn–Douglas, an arXiv preprint whose arXiv page lists no journal reference, and in Lurie's HA (the author's manuscript).

## Not verifiable

- Björner 1984: Elsevier paywall, not read. It is cited in the References only, for no target.
- Lundell–Weingram's normality theorem, used in checking `exists_isEntrancePath_iff_of_regular`: taken from RegularCellComplexes §1.1's statement, not read.

## Source issues

- **Misprint** in DD21 at the proof of Lemma B.26, p. 240: the source says the second direction assumes the preimage of p′ meets the closure of the preimage of p′; it should be the closure of the preimage of p; affects nothing.
- **Misprint** in DD21 at Definition B.47, p. 244: the source says a coarsening is a refinement of (Y, f) by (X, f); it should be a refinement of (Y, g) by (X, f); affects nothing.
- **Error** in DD21 at Observation B.63, p. 248: the source says the entrance poset of Z × (X, f) is Entr(f) for any space Z; with Z's components as strata it is π₀(Z) × Entr(f), so Z must be connected; affects a stated result.

## For the human reviewers

- The README's targets are, item for item, Dorn–Douglas Appendix B results: B.26, B.31, B.37, B.43, B.53, B.55, B.57, B.63–B.68, B.75–B.81. They are arranged in a dependency-forced order, with §§3.1–3.2 going beyond them. Whether the References entry suffices as attribution of that selection is yours to judge.
