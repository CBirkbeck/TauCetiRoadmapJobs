# Review of AlgebraicWeakFactorizationSystems (pull request #7683 at 39f634f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 441 changed lines since `784cd2c`. Every statement the change adds or alters (§2.1.1–§2.1.4, §3.1.2, §3.2.2, §6.2.3, §7.2.1–§7.2.3, §7.4.1, §7.4.2, the new Checks and the three Lean declarations) was checked against Bourke–Garner, Garner–Kędziorek–Riehl and Rosický and against the supplier sections it cites; the mathematics is sound and the previous review's correction is repaired. One finding blocks: the change gives the published numbers §2.1.1 and §7.2.2 to new statements and moves the statements they named on `main` to §2.1.2 and §7.2.3. There are four small corrections and one format note, none blocking, and two points for the human reviewers.

## R01 (P1) — §2.1.1 and §7.2.2 name different statements than they do on `main`

A section number of a roadmap on `main` is a permanent identifier: the progress record and every citation are keyed by it, so a number that changes its subject makes the record say something false about what was planned under it. On `main`, `TauCetiRoadmap/AlgebraicWeakFactorizationSystems/README.md` has "**2.1.1.** Prove: for an AWFS, the comonad `L` is over the domain and the monad `R` is over the codomain" and "**7.2.2.** Prove: for `D` locally presentable, an accessible monad `T` on `D` and an accessible AWFS on `D`, the projective lifting along the forgetful functor `T-Alg ⥤ D` exists". At this head §2.1.1 (line 218) is "Define an algebraic weak factorization system on `C`" and §7.2.2 (line 749) is the lifting along arbitrary adjoints; the two statements of `main` stand unchanged under §2.1.2 (line 229) and §7.2.3 (line 767). The fingerprint record's own note says so for the first ("§2.1.1 is a new definition and the former §2.1.1 is §2.1.2").

The smallest repair keeps both old numbers on their statements and gives the new statements the next numbers: the theorem on `L` and `R` stays §2.1.1 and the definition becomes §2.1.2 (§2.1.3 and §2.1.4 stay); the lifting of `T-Alg`, pointwise, diagram and slice AWFS stays §7.2.2 and the lifting along adjoints becomes §7.2.3. The printed order may stay as it is, since a needs line may point forward where no cycle arises (§2.1.1 then needs §1.2.1 and §2.1.2; §7.2.2 needs §7.2.3). The citations that follow: `§2.1.1` on lines 80, 235, 246, 251, 261 and 444 and `§2.1.2` on line 358; `§7.2.2` on lines 778, 782, 784, 851, 855 and 870; the section numbers in the docstrings of `Suggested.lean` (the module docstring's `README §2.1.1` and `README §7.2.2`, and the docstring of `AlgebraicWFS`); and the section numbers in the pull request's description. No other roadmap cites either number, so nothing outside the folder moves.

## C01 — Two locators of the new text point at the wrong place in their source

In §2.1.3 (line 240) the underlying weak factorization system is cited as "BG, §2.4". In arXiv v3 of Bourke–Garner §2.4 is the lifting of coalgebras against algebras; the underlying weak factorization system, obtained by closing the two classes under retracts, is §2.6. Write `BG, §2.6`. The second locator, GKR Lemma 3.3, p. 11, is right.

In §7.2.2 (line 752) "GKR, Prop. 3.9, pp. 12–13": the proposition and the sketch of its proof are on p. 13 of the arXiv version (the only arXiv version, v1); it is Def. 3.7, cited in §7.2.1 with "p. 12", that runs over pp. 12–13.

## C02 — §7.4.2 speaks of "the double category of cloven left maps", whose composition law no cited section defines

§7.4.2 (lines 847–853) asks for accessible AWFS "whose double category of coalgebras is that of cloven left maps (WeakFactorizationSystems §3.3.1)". WeakFactorizationSystems §3.3.1 defines `Clov(L)` and `Clov(R)` as categories only. An AWFS is determined by its double category of coalgebras and not by the category of coalgebras over `Arrow C` alone (§3.2.1: extensions of a monad correspond to composition laws), so an implementer does not know which AWFS is meant until the vertical composition of cloven maps is fixed. GKR, Prop. 4.2 (p. 16) fixes it: a cloven left structure on `f` is the same as a lifting operation of `f` against the `R`-algebras, natural in maps of algebras, and two such operations compose by lifting first against `f` and then against `g`, as in the composite of §3.1.2. One sentence in §7.4.2 saying this, with that locator, completes the statement; the sentence would also name the given AWFS as an input, since the composition uses its algebras.

## C03 — Two needs lines of new sections omit sections their statements and routes use

The route of §7.2.2 (lines 755–765) uses that the forgetful functor of `R-Alg` is an isofibration and creates limits, and that the forgetful functor of `L-Coalg` creates colimits. Those are AccessibleLimits §5.1.3, which the needs line (line 767) does not list; §6.2.3 and §7.2.3 list it for the same use. Add `AccessibleLimits §5.1.3`.

§7.4.2 states that the new AWFS have "the same underlying weak factorization system" and cites WeakFactorizationSystems §3.3.1 in its statement; its needs line (line 855) lists neither §2.1.3 nor WeakFactorizationSystems §3.3.1. Add both (the second is listed in the layer's Dependencies already).

## C04 — Two headings changed their words without keeping their old anchors

`### 2.1 The data of an algebraic weak factorization system` is now `### 2.1 Algebraic weak factorization systems` (line 216), and `### 7.2 Projective and injective liftings` is now `### 7.2 Projective and injective liftings along adjoints` (line 737). The ids and subjects stay, but a link to either old heading no longer lands. A line `<a id="21-the-data-of-an-algebraic-weak-factorization-system"></a>` before the first and `<a id="72-projective-and-injective-liftings"></a>` before the second keeps them; I found no roadmap that links to either today.

## N01 — `Suggested.lean` imports another roadmap's `Suggested.lean`

Line 3 is `public import TauCetiRoadmap.ModelCategoryTheory.WeakFactorizationSystems.Suggested`, for `lFun`, `rFun`, `copoint`, `point` and `IsAccessibleWFS`. The project's rule for these files is Mathlib modules and individual `TauCeti.*` modules only, and its tools refuse a roadmap's module in the header (the file then cannot be elaborated wherever the other roadmap's object file is absent). The file elaborates in this branch, with `sorry` its only warning. If the rule is to hold, the five small definitions would be restated in this file's namespace with their bodies; if the import is the agreed design, a maintainer has to allow it. See the first point for the human reviewers.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.1.1 on `main` and at head | The label's text at the merge base and at the head | `main`: "Prove: … `L` is over the domain and `R` over the codomain". Head: "Define an algebraic weak factorization system". | Subject changed | R01 |
| §7.2.2 on `main` and at head | Same | `main`: lifting along `T-Alg ⥤ D`, pointwise, diagram, slice. Head: lifting along every adjoint; the former is §7.2.3. | Subject changed | R01 |
| §2.1.1 and `AlgebraicWFS` | Types of the four distributive-law fields; left components of `left_counit` | `Δ_f : L(R f) ⟶ R(L f)`; `(Δ_f).left, (δ_f).right : Z f ⟶ Z(i_f)`; `(δ_f).left ≫ 𝟙 = 𝟙` forces `(δ_f).left = 𝟙`. | Matches BG §2.2 (iv) | none |
| §2.1.3 | `A ⟶ A ⊔ B ⟶ B` on sets; identity factorization `f = 𝟙 ≫ f` | Coalgebra maps: injections; algebra maps: split surjections. Identity: coalgebras the isomorphisms, algebras all maps. | (injections, surjections); (isos, all): both weak factorization systems | C01 (locator) |
| §2.1.4, §7.1.1 | Split-epimorphism AWFS on sets | `Z f = A ⊔ B` preserves filtered colimits; so do `L f = (A ⟶ A ⊔ B)` and `R f`. | Accessible in all three forms | none |
| §3.2.2 | All maps with all squares; isomorphisms with all squares | Vertical functors: identity of `Arrow C`; replete reflective inclusion with reflector `f ↦ 𝟙_{cod f}`. Both right-connected. | AWFS `f = 𝟙 ≫ f` and `f = f ≫ 𝟙`: classes (isos, all), (all, isos) | none |
| §6.2.3 | `J` discrete on `{∅ ⟶ 1}` in sets; `J` empty | Algebras: maps with a chosen preimage of each point, i.e. sections. Empty `J`: every map, uniquely. `I.rlp`: surjections; all maps. | Split-epimorphism AWFS; identity AWFS; classes agree with `(I.rlp.llp, I.rlp)` | none |
| §7.2.2 | Split-epi AWFS on sets along `Ab ⥤ Set`; identity functor | Pullback algebras: homomorphisms with a set-theoretic section; left adjoint gives `X ⟶ X ⊕ F(Y) ⟶ Y`. Identity: pullback is `R-𝔸lg`. | Projective lifting exists, `Z` accessible | C03 (needs) |
| §7.4.1 and `isAccessibleWFS_iff_exists_algebraicWFS` | Converse direction unfolded in Lean; `C` not locally presentable | Converse: `⟨h2, h1, A.fact, h3⟩` closes it. Without local presentability both sides are false. `simp`, `aesop`, `rfl` leave the forward direction open. | Forward direction is the theorem; no padding | none |
| §7.4.1, classes | `(L, R)` a weak factorization system, `A : AlgebraicWFS L R` | Coalgebra maps are retracts of `i_f ∈ L`; each `f ∈ L` is a retract of `i_f`, a cofree coalgebra. | Underlying classes are `(L, R)`: Lean form equals the README's | none |
| §7.4.2 | GKR Props 4.1, 4.2, 4.5 | `Clov(L)` as a category in WeakFactorizationSystems §3.3.1; composition law only in GKR Prop. 4.2. | Statement true; composition unspecified | C02 |
| Check, modules over `ℤ/6` | `0 ⟶ ℤ/6`; a general coalgebra `f : X ⟶ Y` | `Y ≅ X ⊕ free`; `V Y` killed by 2, so the free part of `V Y` is 0 and `V f` is an isomorphism; a retraction would factor `𝟙_{ℤ/2}` through 0. `V(ℤ/6) = ℤ/2`, projective. | Not a retract; in the left-lifted class | none |
| Check, `{1, e}`-sets | `∅ ⟶ X` with trivial action | A fixed point of `B` lifts along a surjection `A ⟶ B` to `e·a`, fixed since `e² = e`. Free `M`-sets `M × S` have the non-fixed point `(1, s)`. | Every `∅ ⟶ X` in the lifted class; only `X = ∅` free | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1.1 | WeakFactorizationSystems §3.1.1 | yes | yes | `Lfun`, `Rfun`, copoint, point |
| §2.1.3 | WeakFactorizationSystems §3.1.2 | yes | yes | A factorization realizes a weak factorization system iff `Lfun f`, `Rfun f` carry (co)algebra structures |
| §6.2.3 | AccessibleLimits §§5.1.3, 6.1.1, 7.1.2, 7.1.3 | yes | yes | Limits created; algebra categories accessible; adjoint functor theorem; complete accessible is cocomplete |
| §7.2.2 | AccessibleLimits §3.2.2 | yes | yes | Strict pullback along an isofibration is equivalent to the pseudopullback |
| §7.2.2 | AccessibleLimits §§6.1.1, 7.1.2, 7.1.3 | yes | yes | Pseudopullback accessible with accessible projections; both adjoint functor theorems |
| §7.2.2 | AccessibleLimits §5.1.3 (used, not listed) | yes | yes | C03 |
| §7.2.3 | AccessibleLimits §§5.1.3, 6.1.1, 7.1.3, 7.1.4 | yes | yes | Unchanged from the previous review |
| 7.3 | AccessibleLimits §§5.1.3, 6.1.1, 7.1.2, 7.1.3 | yes | yes | §7.3.1, untouched by the change: limits created for algebras of a pointed endofunctor; equifier accessible; left adjoint from the adjoint functor theorem; complete accessible is cocomplete. The equifier's closure under limits is AccessibleLimits §1.2.2, which the needs line does not list |
| §7.4.1 | WeakFactorizationSystems §3.2.1 | yes | yes | Accessible weak factorization system, `IsAccessibleWFS` |
| §7.4.1 | WeakFactorizationSystems §3.3.2 | yes | yes | `Clov(L)` locally presentable, forgetful functor a left adjoint with image `L` |
| §7.4.2 | WeakFactorizationSystems §3.3.1 | yes | partly | The categories of cloven maps, not their composition: C02 |
| §7.4.2 | WeakFactorizationSystems §§3.3.2, 4.2.3 | yes | yes | Images of the forgetful functors; left- and right-lifted systems exist and are accessible |

- Previous review: its one correction (the source note of the former §7.2.2) is repaired; §7.2.3, lines 775–778, now separates Bourke–Garner's projective statements over cocomplete bases from the injective construction, which assumes local presentability.
- Source locators checked against the text: BG §2.2, §2.6, §4.5 with (4.5), (4.6), Props 13, 14, 16 and Thm 6 (arXiv v3); GKR Defs 2.4, 2.8, 3.2, 3.7, Lemmas 2.11, 3.3, Rem. 3.4, Props 3.5, 3.9, 4.1, 4.2, 4.5, Thm 3.6, Exs 3.13–3.15 (arXiv v1); Rosický Def. 4.1, Thm 4.3, Rem. 4.5 (arXiv v2). Two wrong: C01.
- Seeded sample: of the fifteen sampled sections the change touches 2.1, 2.2 (a needs line), 4.2 (a needs line), 7.1, 7.2 and 7.4; these were read in full. The others are untouched and unaffected.
- Lean: `Suggested.lean` elaborates with `sorry` as its only warning; the three signatures were printed with `#check` and compared with §2.1.1, §2.1.4 and §7.4.1 (no section variable lost: `C` and its category instance only). The three declarations are those `main` has in the supplier's file, moved with their bodies unchanged.
- Dependency check: `depcheck: 77 roadmaps, 269 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`.
- Record against `main`: eight layers, none removed or retitled; no item removed; the two numbers of R01 change subject. Fingerprint record: all 95 units of this folder are recorded as strengthened and read so; none is called editorial.
- Pull request text: the title and description agree with the head (the sections they list, the three declarations, the suppliers, `core = true`); the numbers in them follow R01's repair.
- Filed text: none found.

Downstream use: (1) `isAccessibleWFS_iff_exists_algebraicWFS`, 4 clauses: accessible weak factorization system → WeakFactorizationSystems §3.2.1; AWFS → §2.1.1; accessibility → §2.1.4; underlying system → §2.1.3. (2) Beck theorem §3.2.2, 4 clauses: concrete double category over `Sq(C)` → §3.1.1; `R-𝔸lg` → §3.1.2; strict monadicity → §1.1.1; right-connectedness → Conventions and §3.1.3.

Overlap check: read WeakFactorizationSystems, AccessibleLimits and ModelCategoryTheory on main and at this head, and ModelCategoryTheory, MonoidalModelCategories and CylinderModelStructures at the open revision of the family; AWFS, their double categories, Garner's small object argument and their liftings are owned here at this head and by no other roadmap (the supplier drops its Layer 5 in the same pull request); accessible weak factorization systems and cloven maps stay with WeakFactorizationSystems.

Source independence: changed passages only — 9 passages compared with 3 sources (BG, GKR, Rosický), none shared beyond statements the mathematics forces; largest share BG, 76 of about 104 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The added targets are Bourke–Garner (2016) Thm 6, Props 13 and 16, and Garner–Kędziorek–Riehl (2020) Props 3.5, 3.9, 4.1–4.5, the algebraic route to lifting accessible model structures; Rosický (2017) Thm 4.3 gives the comparison. README references and the three texts read.

Scope: mainstream mathematics — category theory; headline targets in Bourke–Garner, J. Pure Appl. Algebra 220 (2016); Garner–Kędziorek–Riehl, J. Topol. 13 (2020) 59–76; Rosický, Appl. Categ. Structures 25 (2017) 187–196 (the last two verified in Crossref's records). The pull request's author co-wrote the second, a refereed article.

## Filed text

Filed text: none found.

## Not verifiable

- Garner, *Understanding the small object argument*, Thm 4.4, cited again in §6.2.3: not reopened in this review; the citation is carried from `main`.

## Source issues

- none

## For the human reviewers

- `TauCetiRoadmap/AlgebraicWeakFactorizationSystems/Suggested.lean`, line 3, imports the `Suggested.lean` of ModelCategoryTheory/WeakFactorizationSystems; the project's rule and its tools allow only Mathlib and `TauCeti.*` modules there. The description says the move was agreed with the family's author.
- The pull request removes Layer 5 from ModelCategoryTheory/WeakFactorizationSystems, a roadmap on `main`, and states its content here; whether a layer may leave a roadmap this way is decided in that folder's review and by a maintainer.
