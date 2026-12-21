# Review of Trusses (pull request #7636 at 32bf24a)
**Verdict:** needs changes

**Summary.** Changes are needed. Three stated results are false:
- The category `Zig C` of §2.3 lacks one family of Heidemann–Reutter–Vicary's equations, so the headline equivalence with open labelled 1-trusses fails.
- §1.1 asserts that regular maps of open 1-trusses are balanced, which its own Checks refute.
- §1.2 calls invertible bordisms "graphs" of isomorphisms, but the identity bordism ⊴ is not a graph.

There are also four P2 findings:
- A bordism criterion in §1.2 drops the profunctor hypothesis.
- No statement carries a locator, and the one pointer for normal forms names the wrong chapter.
- `Suggested.lean` omits the single-bundle strict normal form, which can be stated at the pins.
- The file states the open-truss comparison only as an equality of cardinalities.

There are six small corrections and two format notes. One licence question is left for the human reviewers.

## R01 (P1) — The morphisms of `Zig C` (§2.3) lack the equations between consecutive singular slices with a common image, so `Zig C` is not equivalent to the open part of `LBord C`

This makes the *Zigzags* headline false for the category as defined. The identification of open `n`-trusses with `n`-fold zigzags in the Summary depends on it. Heidemann–Reutter–Vicary, Definition 2 (pp. 7–8), require three things for every target height `i` whose preimage under `f` runs from `p` to `q`:
- the two outer squares at `p` and `q`;
- for `p ≤ j < q`, the equation `X(r_(j+1) ⟶ s_j) ≫ f_j = X(r_(j+1) ⟶ s_(j+1)) ≫ f_(j+1)`.

The first condition of §2.3 (lines 305–306), read over all pairs `(i, m)`, gives exactly the two outer squares (`m = f(p)` and `m = f(q) + 1`). The second condition (lines 307–308) concerns only heights outside the image, so the middle equations are never imposed.

Here is an instance. Take `C` the walking parallel pair `u, v : a ⟶ b`. Let `X` have length 2, constant at `a` with identity legs, and let `Y = (a →u b ←v a)` have length 1. Take `f` constant, `f₀ = u`, `f₁ = v` and `g₀ = g₁ = 𝟙_a`. Both conditions of §2.3 hold, so this is a morphism of `Zig C`. In the collage of the bordism with this singular map, however, the arrow from `r₁` of `X` to the singular element of `Y` factors through `s₀` and through `s₁` of `X`. Any labelled bordism with these cross labels therefore forces `u = v`, so the functor of the first bullet is not full.

Smallest change: add the third condition ("for consecutive singular heights `i, i+1` of the source with `f(i) = f(i+1)`, `X(r_(i+1) ⟶ s_i) ≫ f_i = X(r_(i+1) ⟶ s_(i+1)) ≫ f_(i+1)`"). Cite HRV Definition 2, and keep the instance as a negative-control Check.

## R02 (P1) — §1.1 asserts that regular maps between open 1-trusses and singular maps between closed 1-trusses are balanced; the Checks of the same section refute both halves

The sentence at lines 109–110 contradicts the third Check (lines 125–127). That Check maps `𝕋(3, 1) → 𝕋(1, 1)` onto the regular element: both trusses are open, and the map is regular but not singular. It also maps `𝕋(3, 0) → 𝕋(1, 0)`: both trusses are closed, and the map is singular but not regular. Both Checks are correct.

A nontrivial target fails too. The map `𝕋(5, 1) → 𝕋(3, 1)` sending `r₀, s₀, r₁ ↦ r₀'`, `s₁ ↦ s₀'` and `r₂ ↦ r₁'` is monotone for both orders and regular, but it sends `s₀` to a regular element.

The sentence reproduces Dorn–Douglas, Observation 2.25 (p. 84), which has the same error (see Source issues). The true statement is for injective maps: injective regular maps between open 1-trusses and injective singular maps between closed ones are balanced (their Observation 2.213, p. 126). Restrict the sentence to injective maps, or remove it.

## R03 (P1) — "Invertible bordisms are the graphs of balanced isomorphisms" (§1.2, lines 155–156) is false

The same bullet makes the face order ⊴ of `T` the identity bordism, and ⊴ is invertible. On `𝕋(3, 1)`, ⊴ relates `r₀` to both `r₀` and `s₀`, so it is the graph of no map. More generally, the graph of a balanced isomorphism between 1-trusses with at least two elements is never closed under the profunctor condition. A reader who takes the sentence at its word will look for the wrong morphisms.

Smallest change: "invertible bordisms are the relations `R(a, b) ⟺ φ(a) ⊴ b` for a balanced isomorphism `φ`, and are unique when they exist" (Dorn–Douglas, Remark 2.47, p. 88).

## R04 (P2) — The third bullet of §1.2 (lines 151–152) drops the profunctor hypothesis, without which the criterion is false

The bullet reads "a bimonotone relation that relates every element on both sides and is functional on singular elements, or cofunctional on regular ones, is a bordism". The diagonal relation on `𝕋(3, 1)` satisfies all of this:
- it is bimonotone;
- it relates every element on both sides;
- it is functional on `{s₀}` and cofunctional on the regular elements.

It is not a bordism, because `r₀ ◁ s₀` holds but `R(r₀, s₀)` does not. The unique bordism whose singular map is the identity is ⊴. Dorn–Douglas, Corollary 2.53 (p. 90), assumes that `R` is a Boolean profunctor.

Smallest change: "a relation satisfying the profunctor condition of the Conventions that is bimonotone, relates every element on both sides and …".

## R05 (P2) — No statement carries a locator, and the one pointer given for normal forms names the wrong chapter

The binding rule is that statements come with exact locators. Here a reader can check none of the classifications, the zigzag comparison or the normal forms against a source. The places where the README deliberately departs from its sources are also invisible:
- §1.1's dimension condition is stricter than Dorn–Douglas, Definition 2.9;
- §3.1 omits the endpoint condition of their Terminology 2.214;
- §3.2's normal forms are strict where Heidemann–Reutter–Vicary's are up to isomorphism.

The References (lines 458–467) give only "Chapter 2" and "Chapter 3 for the coarsest truss" of arXiv:2112.14700. Chapter 3 of that text is the equivalence of flat framed regular cell complexes with trusses. Coarsest refining meshes are §5.1.3, and normalized stratified trusses are Definition 5.3 (p. 192). The thesis and the two LICS papers are cited without any number.

Smallest change: add a locator at each statement. The ones I checked against the text are these:
- **§1.1:** Dorn–Douglas Definitions 2.9, 2.15–2.16, 2.21, Terminology 2.22, Construction 2.26 and Observations 2.28–2.29 (pp. 81–85).
- **§1.2:** Definitions 2.30, 2.38, 2.40, Observation 2.46, Remark 2.47, Construction 2.48, Lemmas 2.49–2.51 and Corollaries 2.52–2.53 (pp. 86–90). The equivalences with the augmented simplex category are Heidemann–Reutter–Vicary §2 (Wraith's equivalence `Δ₊ ≃ Δ₌ᵒᵖ` and `Z(1) ≅ Δ₊`, pp. 7–9).
- **§1.3:** Definitions 2.130, 2.132, 2.134, Lemma 2.135 and Definitions 2.136, 2.139 (pp. 110–112).
- **§2.1:** Definition 2.54, Constructions 2.68–2.69, Observation 2.74, Definitions 2.76 and 2.80 (pp. 90–96); the labelled versions are Constructions 2.153–2.154 and Observation 2.159 (pp. 115–116).
- **§2.2:** Definitions 2.125, 2.168 and 2.176–2.177, and Proposition 2.179 (pp. 108–120).
- **§2.3:** Heidemann–Reutter–Vicary Definitions 1–2, Lemma 4 and Definition 5 (pp. 6–11); Reutter–Vicary Definition 7 (p. 7).
- **§§3.1–3.2:** Dorn–Douglas Terminology 2.214 and 2.217 (pp. 127–128) and Definition 5.3; Dorn's thesis, Theorem S.3.4.1 (p. 62); Heidemann–Reutter–Vicary Propositions 15–16 (pp. 15–17).

## R06 (P2) — The strict normal form of a labelled bundle (§3.1) can be stated at the pins, but `Suggested.lean` leaves it out on a reason that does not apply to it

The Summary makes strict normalization a headline. The module docstring (lines 19–21) leaves it out as "stated through" `TBord` and `LBord C`. §3.1 uses neither: a coarsening there is a map of total posets over `B`, and the bundle of §2.1 is defined fibrewise, with no functor to `TBord`.

The following is abridged from a statement that elaborates against the pinned Mathlib next to the file's own `OneTruss` and `IsBordism`. The coarsening predicate is a five-clause `def`, shown as a comment, every definition has a real body, and no option is set:

```lean
structure OneTrussBundle (B T : Type*) [PartialOrder B] [PartialOrder T] where
  proj : T →o B
  fibre : ∀ x : B, OneTruss {a : T // proj a = x}
  bordism : ∀ x y : B, x ≤ y → IsBordism (fibre x) (fibre y) (fun a b => a.1 ≤ b.1)
-- IsLabelledCoarsening p L p' L' q: proj ∘ q = proj, q surjective, regular, fibrewise
-- frame-monotone, and L = q.monotone.functor ⋙ L'
theorem exists_terminal_labelledCoarsening {B T : Type u} {C : Type*} [PartialOrder B] [Fintype B]
    [PartialOrder T] [Fintype T] [Category C] (p : OneTrussBundle B T) (L : T ⥤ C) :
    ∃ (N : Type u) (_ : PartialOrder N) (pN : OneTrussBundle B N) (LN : N ⥤ C) (q : T →o N),
      IsLabelledCoarsening p L pN LN q ∧ ∀ (D : Type u) (_ : PartialOrder D) (pD : OneTrussBundle B D)
        (LD : D ⥤ C) (r : T →o D), IsLabelledCoarsening p L pD LD r →
          ∃! h : D →o N, IsLabelledCoarsening pD LD pN LN h ∧ h.comp r = q
```

Smallest change: state it, with the bundle structure and the coarsening predicate as the definitions it needs. Alternatively, keep it out and say in the docstring what makes it impossible to state.

## R07 (P2) — `nonempty_bordism_equiv_orderHom_of_open` says only that two finite sets have the same size, which stands in for the equivalence with the augmented simplex category

§1.2 (lines 157–159) states that sending "a bordism to `sing_R` is an equivalence" onto `AugmentedSimplexCategory`. Both sides of the Lean statement are finite, so `Nonempty (A ≃ B)` amounts to `Nat.card A = Nat.card B`. It does not say that the bijection is `R ↦ sing_R`, nor that it respects composition. A counting argument discharges it without touching either.

The category equivalence itself cannot be stated without `TBord`. Its content can, in either of two forms:
- the bijection `R ↦ sing_R` read through the frame enumerations of the singular elements (`∃ e, ∀ R i, R (ιT i) (ιS (e R i))`), together with `sing_(R'∘R) = sing_R' ∘ sing_R` for relational composition;
- or no stand-in at all, naming the open and closed equivalences in the docstring as not statable without `TBord`.

## C01 — "The numbers of singular and regular elements and the endpoint types determine one another" (§1.1, lines 104–106) is not right in either direction

`𝕋(2, 0)` and `𝕋(2, 1)` each have one singular and one regular element but opposite half-open types. In the other direction, open 1-trusses of every length share one endpoint type. A precise version: `#sing T − #reg T` is `1`, `0` or `−1` according as `T` is closed, half-open or open; together with `dim (end₋ T)` this gives the type.

## C02 — "Globular maps" in §2.3 (line 316) clashes with Heidemann–Reutter–Vicary's term

Their Definition 20 (p. 22) calls a zigzag map globular when its regular slices are isomorphisms and its singular slices are recursively globular. §2.3 uses the word for maps whose regular slices are identities, so a reader comparing the two gets a different class. "The zigzag maps of Reutter and Vicary" alone, or another name, would avoid the clash.

## C03 — The route of §3.2 (lines 401–405) pulls the top bundle back in the wrong direction

The top bundle lives over `T_(n−1)`, which is the source of the base coarsening `q_(n−1) : T_(n−1) → D_(n−1)`. There is nothing to pull back along that map. The new top bundle is instead the totalization (§2.1) of the normalized `LBord C`-labelling over `D_(n−1)`, and the old top bundle is its pullback along `q_(n−1)`.

## C04 — The text gives the realization of trusses as framed regular cell complexes to two roadmaps that do not own it

The Summary (lines 34–36) says it "belongs to RegularCellComplexes and FiniteStratifications". FiniteStratifications lists "mesh bundles and framed stratifications" among what it does not treat. RegularCellComplexes owns unframed regular CW complexes, face posets and shellability. Say instead that the realization is outside this roadmap and that no roadmap owns it.

## C05 — The coarsenings of §3.1 may change endpoint type, unlike those of Dorn–Douglas

Dorn–Douglas, Terminology 2.214 (p. 127), require a coarsening to keep the endpoint type, so a closed truss stays closed. §3.1 (lines 345–347) does not. Under §3.1, the closed `𝕋(3, 0)` with identity labels (for instance, unlabelled) coarsens to `q_∅` and normalizes to the open `𝕋(1, 1)`: the closed interval becomes an open one. No stated result of the README is false with its own definition. Say which notion is meant, and add this case as a Check in either reading.

## C06 — The reference to "Y. Wei's Lean development of trusses" (line 468) gives no location

A reader cannot find the development from this entry. Give its repository (and licence) so that the cited source can be read.

## N01 — The name `nonempty_bordism_equiv_singMap` does not match its statement

The statement is `∃ e, …` with a property, not `Nonempty`. A name such as `exists_bordism_equiv_singMap` would match.

## N02 — Say in a clause that §1.1's condition (i) strengthens Dorn–Douglas, Definition 2.9

Definition 2.9 only asks that `dim` be monotone. Saying so at the definition would explain the fourth Check of §1.1 once locators are added.

## Questions for the author

- Is the equivalence of §2.3 between open labelled 1-trusses and the zigzags of Heidemann–Reutter–Vicary stated in a published source? The same question applies to the strict (identity-label) normal forms of §§3.1–3.2. Neither the Dorn–Douglas arXiv text, Reutter–Vicary 2019 nor Heidemann–Reutter–Vicary 2022 states the comparison, and I found it nowhere else.

## Verified sound

| statement | instances tried | values computed (README side / other side) | result | change |
| --- | --- | --- | --- | --- |
| §1.1 1-trusses, classification | `𝕋(1,0)`, `𝕋(1,1)`, `𝕋(3,1)`; two points `a ◁ b` both dim 0 | `𝕋(3,1)`: strict faces `r₀◁s₀`, `r₁◁s₀` only; pair excluded by (i), admitted by DD Def 2.9 | holds; stricter than source, rightly | N02 |
| §1.1 balanced maps | `𝕋(3,1)→𝕋(1,1)`, `𝕋(5,1)→𝕋(3,1)`, `𝕋(3,0)→𝕋(1,0)` | `s₀ ↦` regular (regular, not singular); `r₀ ↦` point (singular, not regular) | false | R02 |
| §1.2 singular determination | `𝕋(3,1)⇸𝕋(3,1)`, `𝕋(1,0)⇸𝕋(3,0)`, `𝕋(3,1)⇸𝕋(1,1)` | 1 bordism ↔ 1 monotone `Fin1→Fin1`; endpoints forbid; `Fin1→Fin0` empty ↔ none | holds | none |
| §1.2 invertible bordisms | identity on `𝕋(3,1)` | ⊴ relates `r₀` to `r₀` and `s₀`: no graph; `φ(a) ⊴ b` invertible | false | R03 |
| §1.2 bordism criterion | diagonal on `𝕋(3,1)` | bimonotone, total, functional on `{s₀}`; `R(r₀,s₀)` fails; bordism with identity singular map is ⊴ | false without profunctor | R04 |
| §1.2 open ≃ `Δ₊`, closed ≃ `Δ₊ᵒᵖ` | `f : Fin 2 → Fin 1`; lengths 0,1 | `#{i : f i < m}` = HRV `min{j : f j ≥ m}`: (0,2) both; `Fin0→Fin1` 1 bordism | holds | none |
| §1.3 labelled composition | `𝕋(1,1)⇸𝕋(3,1)⇸𝕋(1,0)`, walking arrow | middle set `{r₀',s₀',r₁'}` frame interval; consecutive face-comparable, composites equal | holds | none |
| §2.1 classification | `x≤y≤z`; three Checks | `R_yz∘R_xy`, `R_xz` bordisms with equal singular maps ⇒ equal (DD Lemma 2.51) | holds | none |
| §2.2 iterated classification | open 2-truss over `𝕋(3,1)`; closed over `𝕋(1,0)` | classifying functor cospan `0→1←0`; closed 1-truss | holds | none |
| §2.3 `Zig C` ≃ open `LBord C` | walking parallel pair, `k=2`, `l=1`, `f` constant | README: `f₀=u`, `f₁=v` allowed; collage `r₁→s₀'` forces `u=v` | false | R01 |
| §2.3 Checks, normality | discrete `C`; `ℕ`; walking isomorphism | `Σ_c Δ₊`; one map `0→(0→1←0)`, none back; iso legs, no identity leg | holds | C02 |
| §3.1 retained sets | `𝕋(3,0)` over a point, `S=∅`, `S={s₁}` | `q_∅ : 𝕋(3,0)→𝕋(1,1)`; `q_{s₁}` onto `𝕋(2,1)`; DD Term 2.214 forbids both | holds by own definition | C05 |
| §3.1 normal form, base change | forced level over `0<1`; pullback to `{1}` | `N` keeps both points; upper set: normal form drops point, pullback keeps | holds | none |
| §3.2 towers | two-stage forced level; base coarsening | `s₀` retained (legs not identities in `LBord C`); second normalizes to `𝕋(1,1)` over `𝕋(1,1)` | holds | C03 |
| Lean `existsUnique_orderIso_coord` | `simp` | not closed; unique frame isomorphism onto `Fin n`, `d = dim end₋` | sound | none |
| Lean `nonempty_bordism_equiv_singMap` | `exact?` | not closed; `R a (e R a)` pins `e` to `sing_R` | sound | N01 |
| Lean `nonempty_bordism_equiv_orderHom_of_open` | `exact?` | not closed; finite sides ⇒ only `Nat.card` equality | weak | R07 |
| Strict normal form of a bundle (headline) | the statement in R06 | elaborates under default options; real-bodied definitions | statable | R06 |

- Source statements checked against the text: 0 theorem locators given by the README, 2 chapter pointers (1 wrong). I matched 41 statements against Dorn–Douglas (arXiv:2112.14700v1) Ch. 2, Terminology 2.214 and Definition 5.3, Heidemann–Reutter–Vicary Definitions 1, 2, 5, 20, Lemma 4 and Propositions 15–16, Reutter–Vicary Definition 7, and Dorn's thesis Theorem S.3.4.1.
- Library declarations opened at the pin:
  - `AugmentedSimplexCategory` (`Mathlib/AlgebraicTopology/SimplexCategory/Augmented/Basic.lean`);
  - `Preorder.smallCategory` and `Monotone.functor` (`Mathlib/CategoryTheory/Category/Preorder.lean`);
  - `Relation.Comp` (`Mathlib/Logic/Relation.lean`);
  - `CategoryTheory.Zigzag` (`Mathlib/CategoryTheory/IsConnected.lean`);
  - `CategoryTheory.Sigma` (`Mathlib/CategoryTheory/Sigma/Basic.lean`);
  - `SimplexCategory.δ` and `SimplexCategory.mk`.
- Cross-roadmap citations: none on a *Needs:* line. Prose mentions were resolved for DiagrammaticCoherence, ZigzagPreprojective and TopologicalDataAnalysis (main) and RegularCellComplexes and FiniteStratifications (open), the last two in C04.
- Elaboration: `Suggested.lean` elaborates with only the three `sorry` warnings. `#check @` of every declaration matches the README binders. One-tactic probes close nothing.
- Dependency check: `depcheck: 55 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 1871f3adfe78`.
- Core key: `topic = "math.CT"`, `core = true`, as for every math.CT roadmap on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| (none) | no section cites another roadmap | — | — | suppliers are Mathlib only |

Downstream use: open `C`-labelled 1-trusses ≃ zigzags of cospans (Summary; §2.3; the README's link to diagrammatic Tau Ceti), 6 clauses:
- category `C` → Mathlib `CategoryTheory.Category`;
- open labelled 1-truss → §§1.1, 1.3;
- labelled bordisms and their composition → §1.3;
- the open full subcategory → §1.3 with the §1.1 endpoint types;
- `Zig C` and its composition → §2.3 (missing equations, R01);
- equivalence → Mathlib `CategoryTheory.Equivalence`.

Downstream use: terminal labelled coarsening of a `C`-labelled `n`-truss (Summary; §3.2), 6 clauses:
- `n`-truss and labelling → §2.2;
- labelled coarsening of towers → §3.2;
- one-bundle normal form → §3.1;
- base change → §3.1;
- identification with `LBord C`-labelled `(n−1)`-trusses → §2.2;
- uniqueness of factorizations → §3.1.

In Lean the one-bundle case can be stated but is absent (R06).

Downstream use: classification of bordisms (Summary; §1.2), 4 clauses:
- 1-truss → §1.1 `OneTruss`;
- bordism → §1.2 `IsBordism`;
- monotone endpoint-preserving singular maps → `nonempty_bordism_equiv_singMap`;
- equivalence with `AugmentedSimplexCategory` → needs `TBord`, stated only as a cardinality (R07).

Overlap check: read FiniteStratifications and MatesDoubleCategories (the closest by vocabulary; the list by results is empty), and RegularCellComplexes, DiagrammaticCoherence and ZigzagPreprojective, which the text names. Nothing is shared. Searches of the open heads and main for trusses, bordisms of 1-trusses, zigzags of cospans and associative `n`-categories find no other owner.

Source independence: 8 passages compared with 3 sources (Dorn–Douglas, Heidemann–Reutter–Vicary, Dorn's thesis); none shared beyond the standard terms bifunctionality and bimonotonicity. Largest share: Dorn–Douglas, 2 of 2 chapter pointers (no theorem locators). Contents compared with Dorn–Douglas's table of contents: independent. §2.3 and Layer 3 come from other sources, Dorn–Douglas §2.2 (truss induction) has no counterpart, and the order 1.1→1.2→1.3→2.1→2.2→3.1→3.2 is the one the *Needs:* lines force.

Research link: the trusses, labelled bordisms and normal forms here are combinatorial carriers for associative `n`-categories. These are the zigzags and zigzag normalisation of Reutter–Vicary (2019) and Heidemann–Reutter–Vicary (2022), which underlie homotopy.io, and Dorn–Douglas's framed combinatorial topology (2021). This rests on the README Summary and those sources as read.

Scope: mainstream mathematics — trusses, bordisms, bundles: Dorn–Douglas, Framed combinatorial topology, to appear in AMS Mathematical Surveys and Monographs (2026), status from both authors' pages, arXiv preprint read; zigzags and normalisation: Reutter–Vicary, LICS 2019 (IEEE), Heidemann–Reutter–Vicary, LICS 2022 (ACM), venues verified on arXiv and LICS records.

## Not verifiable

- The publisher's listing of Dorn–Douglas's AMS volume refused access. The "to appear 2026" status is taken from both authors' own pages, and the arXiv v1 text was read.
- Y. Wei's Lean development of trusses: the README gives no location, and a web search found none.

Automatic checks set aside as false positives: the code span `sing_R` in §1.2 is notation for the singular function inside a formula, not a proposed Lean declaration, so its absence from `Suggested.lean` is no defect.

## Source issues

- **Gap** in Dorn–Douglas arXiv:2112.14700v1 at Definition 2.9, p. 81: the source says the dimension map need only be order-preserving to `[1]ᵒᵖ`, which admits `a ◁ b` with equal dimensions and contradicts Remark 2.13; it should be strictly decreasing along `◁` (the height map of Observation 2.4); affects nothing.
- **Error** in Dorn–Douglas arXiv:2112.14700v1 at Observation 2.25, p. 84: the source says regular maps of open trusses and singular maps of closed trusses are balanced; the constant map from the three-element open 1-truss onto the trivial open one is regular and not singular, so it should be restricted to injective maps (cf. Observation 2.213); affects a stated result.
- **Misprint** in Dorn–Douglas arXiv:2112.14700v1 at Remark 2.41, p. 87: the source says the singular image lies in `sing T` and the regular argument in `reg T`; it should be `sing S` and `reg S`; affects nothing.
- **Misprint** in Dorn–Douglas arXiv:2112.14700v1 at Observation 2.44, p. 88: the source says the regular function of `R′∘R` is `reg_R′ ∘ reg_R`; it should be `reg_R ∘ reg_R′`, since regular functions run backwards; affects nothing.

## For the human reviewers

- The README's References (line 468) cite "Y. Wei's Lean development of trusses" with no location or licence. I could not locate it, so whether `OneTruss` and `IsBordism` in `Suggested.lean` are adapted from it is unchecked.
