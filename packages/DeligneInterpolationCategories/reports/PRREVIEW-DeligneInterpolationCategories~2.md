# Review of DeligneInterpolationCategories (pull request #6419 at 8415b3d)

**Verdict:** needs changes

**Summary.** Needs changes: three findings. The roadmap plans again, "constructed in this subsection", theory that roadmaps on main and the pinned Tau Ceti already hold (the Brauer algebra and its invariant theory, Specht modules and the hook-length formula, cellular algebras, the Weyl dimension and branching rules, the monoidal `Mat_`/Karoubi extension, super vector spaces); the universal property of `Rep(S_t)` in §2.1 is attributed to an EGNO theorem that does not state it; and the folder has no `Suggested.lean`. The mathematics I could compute is correct (composition rule, the Frobenius relations, the signed symplectic convention, the restriction functors, the Bell bound). There are four small corrections and four format notes, none blocking, and two points for a human.

## R01 (P2) — Sections 0.2, 1.1, 3.1, 3.2 and 4.1 plan as their own several theories that roadmaps on main and the pinned Tau Ceti already own

A roadmap imports what another plans, by name and section; here an implementer would build a second Brauer algebra, a second theory of Specht modules and a second cellular theory beside the existing ones, and the two would have to be compared afterwards. What I found, object by object:

- **Brauer diagrams and the Brauer algebra** (§0.2 "Construct the self-dual Brauer category, its presentation"; §3.2 "Brauer cell modules and Gram forms … semisimplicity criteria"). The pinned Tau Ceti has `TauCeti.BrauerDiagram`, `TauCeti.composeDiagram`, `TauCeti.middleLoopCount`, `TauCeti.permToBrauer` (`TauCeti/Combinatorics/Brauer/`) and `TauCeti.BrauerAlgebra R δ k` with its diagram basis (`TauCeti/Algebra/BrauerAlgebra/Basic.lean`). RepresentationTheory/SchurWeyl §9.1 owns the algebra, its generator presentation and base change; §§9.2–9.3 own the orthogonal and symplectic actions on tensor space and the first fundamental theorem (the "invariant-theory comparison" of §§3.2 and 4.1); §9.8 owns generic semisimplicity and Rui's criterion. What is new here is the category with varying numbers of points (TemperleyLieb §2.2 says the Brauer stacking at the pin is for one fixed size), the oriented version and the walled Brauer algebra.
- **Specht modules, Young symmetrizers, hook lengths** (§3.1 Needs: "the Specht modules, Young symmetrizers, hook-length and branching comparisons constructed in this subsection"; the contract "Construct the Specht modules"). SchurWeyl Layers 2–5 own them, and Tau Ceti has `TauCeti.youngSymmetrizer`, `TauCeti.spechtModule` and the hook-length files under `TauCeti/Combinatorics/Young/HookLength/`.
- **Cell modules, Gram forms, radicals** (§§3.1–3.2). TemperleyLieb §5.1 builds the general theory on `TauCeti.CellularBasis` (cell modules, the form, its radical, the classification of simples and the Gram-determinant semisimplicity criterion over a field) and says that Brauer and partition algebras reuse it. Only the cell data of the partition, walled Brauer and Brauer algebras are this roadmap's.
- **Weyl dimension polynomials and classical branching** (§3.2 "classical invariant-theory/Weyl comparisons constructed in this subsection"; §4.2 branching). RepresentationTheory/ClassicalGroups §5.1 and §§6.1–6.2 own the classical side.
- **Envelopes** (§1.1 "Build linear, rigid … structures on the actual matrices and idempotents. Give inclusions, extension functors"). TemperleyLieb §7.1 already records the monoidal, linear and rigid instances on `Mat_ C` and `Karoubi C` as Tau Ceti's, and TemperleyLieb §8.1 owns the strong monoidal extension along both with its recognition criterion. The symmetric structure and the symmetric extension are what remains.
- **Super vector spaces with the Koszul symmetry** (§4.1 "Construct the needed super representation categories and their parity symmetry here, starting from graded vector spaces"). HopfologicalAlgebra §7.3 owns the graded category with a bicharacter braiding, the super case included, and TannakianCategories §4.4 extends it to super modules and to `Rep(G, ε)`. I found no owner for the supergroups `GL(p|q)` and `OSp(p|2q)` themselves, so those stay here.

The smallest change: in each of these places replace "constructed in this subsection / here" by the citation (the sections and declarations above), keep as targets only what is new, and name the roadmaps in the supplier contracts. The heading "From TannakianCategories and RepresentationTheory" names a folder that is an index of roadmaps, not a roadmap, and cites no section: name SchurWeyl and ClassicalGroups with the sections used.

## R02 (P2) — The universal property of §2.1 is attributed to EGNO Theorem 9.12.5, which does not state one

A reader who opens the locator finds no statement to implement against. Theorem 9.12.5 (EGNO p. 307) has three parts: the indecomposables and their dimensions, semisimplicity for `t` not a nonnegative integer, and the functor to `Rep(S_n)`. Nothing in §9.12.1 mentions Frobenius algebras or functors out of `Rep(S_t)`; EGNO states universal properties only for `GL_t`, `O_t` and `Sp_t` (Theorems 9.12.10(ii) and 9.12.13(ii)). The statement itself is right (I checked the relations on the generators: merge after split is a single block with no erased component, so `μ∘Δ = id`; counit after unit erases one component, so `ε∘η = t`).

Cite a source that states it. Comes–Ostrik use the universal property at their Definition 6.7 and refer to §8.3 of Deligne's 2007 paper, which is in the references here without a locator; I could not read that paper, so the locator is the author's to confirm.

## R03 (P2) — The folder has no `Suggested.lean`

Every roadmap is tested against the file that states its headline theorems at the pins, and the module `TauCetiRoadmap.DeligneInterpolationCategories.Suggested` cannot be built because it does not exist. As far as I can see none of the headlines (the universal properties of §§2.1–2.2, the classification and semisimplicity of §§3.1–3.2, the specialization functors of §4.1, the Bell bound of §4.2) is statable at the pins: the pinned libraries have no partition category, no oriented Brauer category, and the Brauer diagrams only for a fixed number of points (`TauCeti.BrauerDiagram k`). In that case the file is short: the module docstring says that the roadmap is the README, lists these headlines and names the missing carrier for each, inside `namespace TauCetiRoadmap.DeligneInterpolationCategories`, and states nothing.

## C01 — "Incompatibility with exponential growth" in §4.2 names no statement

The sentence is a colloquial milestone. The notion exists: TannakianCategories §4.4 defines moderate growth (`length(X^{⊗n}) ≤ Nⁿ`) and states Deligne's theorem. The target would then read: for `t` not a nonnegative integer the generator of `Rep(S_t)` has `length(X^{⊗n}) ≥ B_n` (the multiplicity of the unit, the number of set partitions of `n` points), so it is not of moderate growth in the sense of TannakianCategories §4.4 and `Rep(S_t)` is not super-Tannakian. The source is EGNO Remark 9.12.6.

## C02 — The classical symplectic specialization promised in the conventions is not a target

The conventions say that `Rep(Sp_t)` has "classical specialization" `t = 2n` and ask to "prove the skew-pairing and dimension comparison", and the Check of §0.2 uses `k^(2n)`; §4.1 constructs functors for `S_n`, `GL(p|q)` and `OSp(p|2q)` only. Add the functor `Rep(Sp_{2n}) → Rep(Sp_{2n})` sending the generator to `k^(2n)` with its skew form (it comes from §2.2), or say in §4.1 which of its functors it is meant to be.

## C03 — "Semisimple abelian" in §§3.1–3.2 names no predicate and no route to abelianness

These categories have infinitely many simple objects, so Tau Ceti's finite semisimple predicate does not apply, and the conventions rightly say that abelianness is a theorem. TemperleyLieb §7.3 proves exactly the recognition step for such envelopes (a `K`-linear additive category in which every object is a finite biproduct of objects `X_i` with `End(X_i) = K` and no maps between different `X_i` is abelian with simple `X_i`). Say that this is the meaning and cite it in the Needs lines.

## C04 — The contract with PivotalSpherical lists more than §2.1 states

"Use scalar trace definitions, cyclicity and additive/tensor compatibility" is cited to PivotalSpherical §2.1, which is about objects with scalar endomorphisms (trace of `f` is its scalar times the dimension) and so serves the simple summands only; §1.2 takes traces of arbitrary endomorphisms of `X^m`. The trace itself is Tau Ceti's (`TauCeti.leftTrace`, `TauCeti.trace` under `TauCeti/CategoryTheory/Monoidal/Pivotal/`). Cite those declarations for the definition and its general properties and keep §2.1 for the scalar comparison.

## N01 — The line "Contribution author: …" inside Scope and ownership carries an e-mail address and the tools used; it is not part of the roadmap's text and belongs in the pull request.

## N02 — Library inputs are named in words ("Mathlib Mat_ and Karoubi", "Mathlib rigid categories", "Mathlib algebra and coalgebra objects"); give the declarations (`CategoryTheory.Mat_`, `CategoryTheory.Idempotents.Karoubi`, `CategoryTheory.RigidCategory`, the monoid and comonoid objects of `Mathlib/CategoryTheory/Monoidal/`).

## N03 — Five source lines cite the whole of EGNO §9.12, and the two Deligne papers have no locator

The exact places, which I read: composition rule, Lemma 9.12.1 (p. 306); partition algebra, Remark 9.12.3; walled Brauer algebra, Remark 9.12.8; `dim [m] = t^m`, p. 307 after Definition 9.12.4; the orthogonal/symplectic sign change, p. 310 before Theorem 9.12.13; restriction functors, Theorems 9.12.10(iv) and 9.12.13(iv); the symmetric-group restriction, Comes–Ostrik Definition 6.7; the Bell bound, Remark 9.12.6; the dimension formulas of §3.2, Exercises 9.12.11 and 9.12.14 (see the source issues below). The sentence "The additional comparisons and APIs stated here are roadmap targets", repeated under every section, could be said once in the conventions.

## N04 — A Check for §2.1 would separate the stated relations from a plausible weaker set

Dropping `μ∘Δ = id` gives the universal property of the two-dimensional cobordism category instead. Witness: `k[x]/(x²)` with counit `ε(1) = 0`, `ε(x) = 1` is a commutative Frobenius algebra with `Δ(1) = 1⊗x + x⊗1`, so `μ∘Δ(1) = 2x ≠ 1`: it defines no functor out of `Rep(S_t)` for any `t`.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | TemperleyLieb §7.1 | yes, on main | yes | monoidal, linear, rigid `Mat_`/Karoubi instances; the extension functors used are its §8.1, not cited (R01) |
| 1.2 | PivotalSpherical §2.1 | yes, on main | in part | scalar-endomorphism objects only; the trace and its general laws are Tau Ceti declarations (C04) |
| 4.1 | TannakianCategories §4.4 | yes, on main | yes | super fiber functors, Koszul sign rule, `Rep(G, ε)`; the underlying graded category is HopfologicalAlgebra §7.3 (R01) |

Dependency check: `depcheck: 31 roadmaps, 122 edges, 0 problem(s)`; no upward or cyclic edge.

Overlap check: read BasedRingsAndFusionGradings, DistinguishedObjectsAndQuasiHopfIntegrals, FusionArithmeticAndLifting, BraidedFusionWittAndCores, CoalgebraFiltrationsAndChevalley, TensorFibreFunctorsAndReconstruction, NonsymmetricTannakaReconstruction, TensorMoritaAndCentres; nothing shared with these. Shared with others: Brauer algebra and its invariant theory (owner RepresentationTheory/SchurWeyl Layer 9), Specht modules and hook lengths (SchurWeyl Layers 2–5), cellular theory (TemperleyLieb §5.1), envelope extension (TemperleyLieb §8.1), super vector spaces (HopfologicalAlgebra §7.3), all in R01. No roadmap on main or open owns the partition category, the oriented Brauer category or the four interpolation categories.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 0.1 composition `Q∘P = t^c (Q⋆P)` | EGNO Example 9.12.2; README Check | source: two free middle classes give `n²`; README: two erased components give `t²` | agree with Lemma 9.12.1 | locator (N03) |
| 0.2 signed symplectic convention | `k^(2n)` with skew form | Brauer loop `−2n`; odd generator, dimension `−(−2n) = 2n`; EGNO: `Rep(O_t)` with new braiding is `Rep(Sp_{−t})` | agree | none |
| 0.2 Brauer category | pin and SchurWeyl §9.1 | `TauCeti.BrauerAlgebra R δ k`, fixed size `k`; README plans variable size and presentation | partly owned elsewhere | R01 |
| 1.1 definitions | EGNO Defs 9.12.4, 9.12.9, 9.12.12 | each: Karoubian envelope of the additive completion; README: additive completion then Karoubi | agree | R01 for the instances |
| 1.2 `dim X^m = t^m` | `m = 0, 1`; `[r,s]` | `Hom([0],[0])` has one basis element, dimension `1 = t⁰`; one loop gives `t`; EGNO `t^m`, `t^{r+s}` | agree | C04 |
| 2.1 universal property of `Rep(S_t)` | generators; `Fun(X,k)`, `|X| = n`; `k[x]/(x²)` | `μΔ` one block, no erased component: `id`; `εη = t`; `Fun(X,k)`: `μΔ(δ_x) = δ_x`, `εη = n`; `k[x]/(x²)`: `μΔ(1) = 2x` | statement true; source wrong | R02, N04 |
| 2.2 universal properties | EGNO 9.12.10(ii), 9.12.13(ii); Comes–Wilson Prop. 3.5.1 | dimension `t`; symmetric resp. skew isomorphism `X → X*`; Comes–Wilson: equivalence of categories, morphisms included | agree; groupoid form supported | none |
| 3.1 labels and semisimplicity | `t = 0`; `t ∉ ℤ≥0` | EGNO 9.12.5(i),(ii); Comes–Ostrik Thm 3.7, Cor. 5.23: semisimple iff `t` not a nonnegative integer; `t = 0` excluded on both sides | agree | R01, C03 |
| 3.2 labels and semisimplicity | `t ∉ ℤ` | EGNO 9.12.10(i), 9.12.13(i); bipartitions (Comes–Wilson Thm 4.6.2), partitions for `O_t` | agree | R01, C03 |
| 4.1 specializations | `S_n`; `p − q = n`; `p − 2q = n` | EGNO 9.12.5(iii), 9.12.10(iii), 9.12.13(iii): same parameters, functors not faithful | agree | R01, C02 |
| 4.2 restriction | dimensions of the new generators | `(t−1)+1 = t`; `(2t−2)+2 = 2t`; `A ⊕ 𝟙`: special on each summand, `εη = (t−1)+1` | agree with 9.12.10(iv), 9.12.13(iv), Comes–Ostrik Def. 6.7 | none |
| 4.2 Bell bound | `t ∉ ℤ≥0` | `length([m]) ≥ dim Hom([0],[m]) = B_m` (EGNO Remark 9.12.6); `B_m` exceeds every `N^m` | true | C01 |

- Source locators checked against the text: 14 (EGNO Lemma 9.12.1, Remarks 9.12.3, 9.12.6, 9.12.8, Definitions 9.12.4, 9.12.9, 9.12.12, Theorems 9.12.5, 9.12.10, 9.12.13; Comes–Ostrik Thm 3.7, Cor. 5.23, Def. 6.7; Comes–Wilson Prop. 3.5.1, Thm 4.6.2).
- Library declarations opened at the pin: `TauCeti.BrauerAlgebra` (`TauCeti/Algebra/BrauerAlgebra/Basic.lean`), `TauCeti.composeDiagram` (`TauCeti/Combinatorics/Brauer/Compose.lean`), `TauCeti.permToBrauer`, `TauCeti.card_brauerDiagram` (`…/Brauer/Diagram.lean`), `TauCeti.CellularBasis` (`TauCeti/Algebra/Cellular/Basic.lean`), `youngSymmetrizer` (`TauCeti/RepresentationTheory/Symmetric/Symmetrizer.lean`), `leftTrace` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Trace.lean`), the rigid instances on `Mat_` and `Karoubi` (`TauCeti/CategoryTheory/Monoidal/Envelope/`).
- Cross-roadmap citations resolved: 3 of 3 exist on main (table above); 6 further sections opened for R01 (SchurWeyl §§9.1–9.3, 9.8; TemperleyLieb §§5.1, 7.3, 8.1; HopfologicalAlgebra §7.3).
- Automatic checks: one failure, the missing `Suggested.lean` (R03); dependency check clean. No elaboration was possible: there is no Lean file.
- Downstream use: the universal property of `Rep(S_t)` (taken from §2.1; the README names no consumer), 6 clauses: `Rep(S_t)` → §1.1; additive idempotent-complete `R`-linear symmetric monoidal target → Mathlib classes, conventions; strong symmetric monoidal functors and monoidal natural isomorphisms → Mathlib; commutative Frobenius object with `μΔ = id`, `εη = t` → §2.1 itself on Mathlib monoid and comonoid objects; equivalence of groupoids → §2.1; source → none valid (R02).
- Downstream use: semisimplicity of `Rep(S_t)` for `t ∉ ℤ≥0` over an algebraically closed field of characteristic zero (§3.1), 4 clauses: category → §1.1; field → conventions; labels → §3.1 with SchurWeyl Layers 2–5 (R01); "semisimple abelian" → no named predicate (C03).

Source independence: 12 passages compared with 3 sources (EGNO, Comes–Ostrik, Comes–Wilson), none shared; largest share EGNO, 10 of 14 locators; contents compared with EGNO §9.12 (9.12.1 symmetric, 9.12.2 general linear, 9.12.3 orthogonal and symplectic, one group at a time): independent, the layers here run by construction stage across all four families. Deligne 2007 and Deligne 2002 were not read.

Research link: The four categories are those of Deligne–Milne 1982 and Deligne 2007; Layer 3 states results of Comes–Ostrik 2011 and Comes–Wilson 2012, Layer 4 the specializations to supergroups, and §4.2 the failure of the growth condition of Deligne 2002. Rests on the README's references and on EGNO §9.12, Comes–Ostrik and Comes–Wilson as read.

## Not verifiable

- Deligne, La catégorie des représentations du groupe symétrique S_t (2007): no legal copy found by the sources service; its §8.3 is known to me only through Comes–Ostrik's reference at their Definition 6.7.
- Deligne, Catégories tensorielles (2002): not opened; the growth theorem was read only as TannakianCategories §4.4 restates it.
- "Generic branching rules" (§4.2) and "the criterion for two idempotent presentations to be isomorphic" (§1.2) carry no locator and no explicit statement, so there was nothing to check them against.

## Source issues

- **Misprint** in EGNO at §9.12.1, p. 306: the source writes the refinement relation and the sum defining the second basis with the inequality one way round; it should be reversed, the sum running over coarser partitions; affects nothing; corrected in print at the authors' errata list, entry for p. 306, line 10.
- **Misprint** in EGNO at Exercise 9.12.11, p. 309: the source describes the factor `d_λ` as the dimension of a representation of the general linear group of rank `|λ|`; it should be rank `r`, the number of parts; affects nothing; corrected in print at the authors' errata list, entry for p. 309.
- **Misprint** in EGNO at §9.12.3, p. 310, last paragraph: the source gives the highest weight as the sum of `λ_i ω_i`; it should be the sum of `(λ_i − λ_{i+1}) ω_i` with `λ_{r+1} = 0`; affects nothing; corrected in print at the authors' errata list, entry for p. 310.

## For the human reviewers

- **Licence / authorship.** The description and README line 118 state the text was written "aided by Muse Spark and Codex", and the description says no Lean was run; README line 118 also publishes the contributor's e-mail address.
- **Not tested.** Deligne 2007, the primary source for the symmetric-group category and its universal property, could not be read; §2.1 was checked by computation and against Comes–Ostrik only.
