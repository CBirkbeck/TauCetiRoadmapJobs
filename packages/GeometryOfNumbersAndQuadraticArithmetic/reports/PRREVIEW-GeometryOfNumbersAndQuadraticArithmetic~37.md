# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 36 lines of the README changed since `61d121e`; `Suggested.lean` is unchanged. The change is the merge of `main`: citations of AdelicAlgebraicGroups written `AA.1`, `AA.3.4`, `AA.4.2` now read "Layer 1", "§3.4", "§4.2", the `*Needs:*` line of 3.3.1 names the Tau Ceti theorem in place of IntegralLattices 2C, and one `*Needs:*` line of 6.4 is reordered; no statement changes. Every rewritten citation resolves at this head and states what is used. No finding. Three small corrections and one format note are carried over, none blocking; three facts are left for the human reviewers.

## C01 — Five open pull requests change this README in conflict with this one, and the description states no order

A reader of either side cannot tell which is rebased on which. The heads of #4186, #4189, #4349, #4628 and #4629 each conflict with this head in `TauCetiRoadmap/GeometryOfNumbersAndQuadraticArithmetic/README.md` (among other files); the description of this pull request names none of them. Those five rewrite citations, generated lists or the division of layers across the tree, while this one adds statements, so the lighter course is that they are rebased on this one once it merges. One sentence in the description saying so, or the opposite order if that is intended, would settle it.

## C02 — ReductiveGroups §9D.1, which 2.4.7 and 2.4.8 cite, is a different section at three other open heads

This pull request adds "9D.1 Unitary groups of Hermitian spaces" to ReductiveGroups (README line 6088 there), and 2.4.7, 2.4.8 and the Layer 2 dependencies cite it by that id. The heads of #4396, #4628 and #4629 each add a §9D.1 of their own to ReductiveGroups. The second to merge renumbers its addition and its citations; if that is this pull request, the three citations here follow the new id.

## C03 — Untouched text: the scope paragraph still consumes the `𝔽₂` Arf algebra "under the supplier gap gap:finite-quadratic-arf"

In *Scope and ownership*, the paragraph "It leaves to other roadmaps, and cites" (README line 3256) says of GeometricTopology Layer 4.3.1 "consumed under the supplier gap gap:finite-quadratic-arf"; the same gap is named in the overview (line 64), in §6.8 (line 2865) and in the supplier contracts (lines 3388, 3423). The phrase is on `main` and this pull request does not introduce it, so it is a remark for a separate change: a reader cannot tell from it whether GeometricTopology states the Arf invariant over `𝔽₂` with the properties listed. Either GeometricTopology 4.3.1 states them, and the words "under the supplier gap …" go; or the statement is added to GeometricTopology as a new section at the end of its Layer 4.3 and cited by its id; or §6.8 states the `𝔽₂` case itself.

## N01 — 2.5.7 could name the Tau Ceti theorem that is its inclusion case

Carried over. For a square matrix `A` of nonzero determinant over a principal ideal domain, the pinned Tau Ceti proves `length(Rⁿ/A·Rⁿ) = ord(det A)` (`Matrix.length_quotient_range_mulVecLin_eq_ord_det`, `TauCeti/RingTheory/Length/Determinant.lean`), which is `idx(A, gA) = v(det g)` when `gA ⊆ A`. The `*Needs:*` line of 2.5.7 lists only Mathlib; naming this theorem would tell an implementer that what remains is the integer-valued index without inclusion and its additivity.

## Previous findings

- none: the previous review, of `61d121e`, had no finding.
- C01 of that review (conflicting open pull requests, no stated order) — not repaired: written again above, now with five pull requests (#4355 has merged into `main`, and #4396 no longer changes this README).
- C02 of that review (two adders of ReductiveGroups §9D.1) — not repaired: written again above.
- C03 of that review (inherited `gap:finite-quadratic-arf`) — not repaired: written again above.
- N01 of that review — written again above.

## Deferred findings

- D01 — resolved: at this head HermitianFormsAndLattices quotes 2.4.7 (c) (README lines 2419–2424) and 2.4.8 (b) (lines 2458–2460) without "totally definite".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 2.4.7 (b), (c), whose proof and `*Needs:*` now cite AdelicAlgebraicGroups §4.2 | hypotheses of *strong-approximation-sufficiency* against `SU(V)`, n ≥ 2; n = 1; `S = ∞ ∪ {w}` | supplier asks: connected, absolutely almost simple, simply connected, `G_S` noncompact; `SU(V)` a form of `SL_n`, `A_{n−1}` irreducible for n ≥ 2; n = 1: `SU` trivial, excluded by n ≥ 2 | hypotheses covered; statement unchanged | none |
| 2.4.7 (a), finiteness now cited as AdelicAlgebraicGroups §3.4 | `G = U(1)`, `U = det(K_L)` open compact | §3.4 gives `G(F)\G(𝔸_f)/U` finite for every linear algebraic group and compact open `U`; `U(1)` is a torus, `det(K_L)` open | covered | none |
| 3.3.1, `*Needs:*` now names `TauCeti.IntegralLattice.IsPosDef.finite_isometry` | `(ℤ, x²)`; indefinite `⟨1, −2⟩` | pinned theorem: `M.IsPosDef → Finite (Isometry L M)`; `(ℤ, x²)`: {±1}; `⟨1, −2⟩`: units `±(3+2√2)^k` infinite, not positive definite, so outside the theorem | the declaration is what the route uses | none |

The rows for the statements the change does not touch stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4.3 | AdelicAlgebraicGroups Layer 1 | yes (head and `main`) | yes: adelic points of a linear algebraic group, restricted-product realization (§1.2) | formerly written `AA.1` |
| 2.4.5 (`*Needs:*`, README line 426) | AdelicAlgebraicGroups Layer 1; RepresentationTheory/SpinRepresentations Layer 2 | yes; yes | yes: finite adelic points; Pin and Spin groups and the double covers | |
| 2.4.7 | AdelicAlgebraicGroups Layer 1, §3.4 (*class-number-finite*), §4.2 (*strong-approximation-sufficiency*) | yes: §3.4 "Adelic reduction and arithmetic quotients", §4.2 "Strong approximation and arithmetic closures", each holding the labelled target | yes, hypotheses as in the table above | the labels stand in those sections at this head |
| 2.4.7 | ReductiveGroups 9D.1 | yes, at this head (added by this pull request) | yes: `U(V)`, `SU(V)`, `U(1)`, `det` | see C02 |
| Layer 2 Dependencies | AdelicAlgebraicGroups Layer 1, §3.4, §4.2; ReductiveGroups 9D.1 | yes | yes, as above | |
| 3.3.4 | AdelicAlgebraicGroups Layers 2, 3 | yes | yes: quotient and Tamagawa measures; reduction, finite class sets and finite volume | |
| 3.3, `orthogonalTamagawa_two` | AdelicAlgebraicGroups Layers 1–3; QuadraticFormInvariants Layers 1–2, 5–6 | yes | yes: adelic points, Tamagawa measures, finite volume without definiteness | |
| Layer 3 Dependencies | AdelicAlgebraicGroups Layers 2, 3 | yes | yes | |
| 4.2, `generalUnipotentNoEscape` | RepresentationTheory/LieGroups Layer 9; AdelicAlgebraicGroups Layer 2 | yes; yes | yes: §2.3 rational quotients, discrete subgroups with finite invariant measure | |
| 4.3 (Check and source line of `indefinite_quadratic_surjective`) | AdelicAlgebraicGroups Layer 3; LieGroups Layers 2, 4; LieHighestWeight Layer 0 | yes | yes: `Γ\G(F_∞)` of finite invariant volume iff `X*_F(G) = 0` (§3.4) | |
| 4.6.1 and Layer 4 Dependencies | AdelicAlgebraicGroups Layers 2 and 3 | yes | yes: invariant measure and finite volume of `SL_n(ℝ)/SL_n(ℤ)` | |
| 6.4 (`*Needs:*`, README line 2410) | QuadraticFormInvariants Layer 4 | yes, on `main` | yes: the Witt ring of a field | order of the list changed only |
| 2.4 | QuadraticFormInvariants Layer 6 | yes: "forms over a nonarchimedean local field" | yes: local isometry classes of quadratic spaces, used by 2.4.1 and by the orbit map of 2.4.5 | untouched `*Needs:*` lines of 2.4.1 and 2.4.6 |
| 2.4 | GlobalQuadraticForms Layer 6 | yes: "representation and isometry", §6.3 Hasse–Minkowski isometry | yes: the rational comparison behind `IntegralGenus.localIsometry` | untouched line |
| 2.4 | SpinRepresentations Layer 2 (under RepresentationTheory) | yes: "the Pin and Spin groups and the double covers" | yes: `Spin(q) → SO(q)` and its kernel, used by 2.4.5 | untouched but for the AdelicAlgebraicGroups id on the same line |
| 2.4 | ReductiveGroups 9D.1 | yes, at this head | yes: `U(V)`, `SU(V)`, `U(1)`, `det` | see C02 |
| 2.4 | AdelicAlgebraicGroups Layer 1, §3.4, §4.2 | yes | yes, as in the rows for 2.4.3, 2.4.5 and 2.4.7 above | |
| 3.3 | IntegralLattices 2G | yes: "Reduction and finiteness of classes" | yes: finitely many positive definite classes of given rank and determinant (3.3.2) | untouched line |
| 3.3 | IntegralLattices 7E | yes: "The archimedean factor" | yes: the Euclidean volume of `SO(n)`, `O(n)` and the sphere fibration | untouched line |
| 3.3 | LFunctions Layers 0, 3, 5 | yes: "completed L-function data", "Dedekind zeta", "finite-order Hecke L-functions" | yes: `dedekindZetaC`, `dedekindZetaC_eq`, `completedDedekindZeta_eq`, `completedDedekindZeta_one_sub` stand in Layer 3; the continued `L(s, η)` in Layer 5 | `AnalyticLFunctionData.gammaFactor` and `eventuallyEq_of_meromorphic_of_eqOn_halfPlane` are Tau Ceti declarations, found at the pin |
| 3.3 | AnalyticNumberTheoryPartI §2.7 | yes: "Quadratic zeta factorization and the residue quotient" | yes: `ζ_E(s) = ζ_F(s) L_f(s, η)` on `Re s > 1` for a quadratic extension of number fields, ramified factors included | untouched line |
| 3.3 | ReductiveGroups §§9B, 9B.6 | yes: "Pinned groups and their explicit carriers", "Orthogonal groups of a quadratic module and the Dickson invariant" | yes: root maps, cocharacter lattice, the pinned split `SO` | untouched line |
| 3.3 | DifferentialGeometry 12.1, 12.4 | yes: "Metrics", "Volume form, density, measure" in Layer 12 | yes: Riemannian metrics and their densities | untouched line |
| 3.3 | QuadraticFormInvariants Layers 1–2, 5–6 | yes | yes: reflections and Cartan–Dieudonné (Layer 1), quaternion algebras (Layer 2), Brauer-valued invariants and local Hilbert symbols (Layers 5–6) | untouched lines |
| 3.3 | AdelicAlgebraicGroups Layers 1–3 | yes | yes, as in the rows for 3.3.4 and `orthogonalTamagawa_two` above | |
| 4.2 | LieGroups Layer 9 (under RepresentationTheory) | yes: "the Cartan, Iwasawa, and KAK decompositions" | yes for the decompositions and `G/K`; the adjoint action it is cited for is stated in that roadmap's Layer 1 and used by Layer 9 | untouched wording, passed by the previous review |
| 4.2 | ProbabilisticAndMetricNumberTheory §4.9b | yes: "The modular lattice and Mahler's criterion" | yes: `mahler_relativelyCompact_iff` is proved there for `SL_n(ℝ)/SL_n(ℤ)` | untouched line |
| 4.2 | AdelicAlgebraicGroups Layer 2 | yes | yes, as in the row for `generalUnipotentNoEscape` above | |
| 4.3 | IntegralLattices B2, B4–B5 | yes: "Forms and ideal classes", "Automorphisms, ambiguous classes, and the Pell criterion", "Reduction of forms, and the class number" | yes: primitive binary form classes and their units | untouched line |
| 4.3 | AdelicAlgebraicGroups Layer 3 | yes | yes, as in the row for 4.3 above | |
| 4.6 | AdelicAlgebraicGroups Layers 2 and 3 | yes | yes, as in the row for 4.6.1 above | |
| 6.4 | QuadraticFormInvariants Layer 4 | yes: "the Witt ring and the fundamental ideal" | yes | both `*Needs:*` lines of 6.4 that cite it |
| supplier contracts, *From AdelicAlgebraicGroups* | Layers 1–3, §3.4, §4.2 | yes | yes | |

- The 18 changed lines read one by one against the previous head: 16 rewrite an AdelicAlgebraicGroups id (`AA.n` to "Layer n", `AA.3.4` to "§3.4", `AA.4.2` to "§4.2"), one replaces "IntegralLattices 2C" by the Tau Ceti declaration in the `*Needs:*` of 3.3.1, one reorders a `*Needs:*` list. No `AA.` id remains in the README or in `Suggested.lean`.
- AdelicAlgebraicGroups at this head: Layers 1, 2, 3 and §§3.4, 4.2 keep their numbers and titles from `main`; *class-number-finite* stands in §3.4 and *strong-approximation-sufficiency* in §4.2. `AA.n.m` is that roadmap's own prefix for its §n.m, so the two spellings name the same sections.
- Library declaration opened at the pin: `TauCeti.IntegralLattice.IsPosDef.finite_isometry` (`TauCeti/LinearAlgebra/IntegralLattice/PosDef/Finite.lean`): `Finite (Isometry L M)` for positive definite `M`. IntegralLattices milestone 2C, still named in the source line of 3.3.1 and in the supplier contracts, exists on `main`.
- Record: against the README at the merge base `2c00ae5` the folder differs by 385 lines, as before; no layer or item removed or renumbered; Layer 2a and §2.12 are the new ids.
- Elaboration: `Suggested.lean` elaborates at the pins with 23 `sorry` warnings and no error; the file is unchanged since `61d121e`.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes against the base outside roadmap folders, or in a roadmap folder that is not the pull request's own: none.
- The pull request's text: its sentence on this roadmap (Layer 2a; §§2.4.7–2.4.8, 2.7.4–2.7.7, 2.9.2, 2.9.3a, §2.12 with 2.12.1–2.12.4, §2.9 retitled; §§2.2.6, 2.5.7; §§3.2.8–3.2.9) agrees with the head; the change of this round is the base's own citation style and needs no sentence.

Overlap check: read HermitianFormsAndLattices (on main and at this head), HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory; Landherr's theorem, special genera, neighbours, Jordan splittings and hermitian local densities are owned here at this head, and HermitianFormsAndLattices cites them as corollaries; nothing shared with the other two. The change of this round adds no object.

Source independence: changed passages only; the 18 changed lines hold no source locator and no new prose (ids of a supplier and one declaration name), so 0 passages were compared with 0 sources; largest share and contents as in the previous review (Kirschmer 2016, 20 of 55 locators in the pull request's change to this folder; independent), no layer being added, removed or reordered since. The body of Voight2026 was not read.

Research link: Layer 2a and 2.4.7–2.4.8, 2.7.4–2.7.7, 2.12, 3.2.8–3.2.9 state Landherr's classification (1936), Jacobowitz's local theory (1962), Shimura's special genera (1964) and the Gan–Yu densities (2000), used by the hermitian mass formula (Gan–Hanke–Yu 2001; Kirschmer 2016, Chapter 4) and Kudla's coherent collections (1997). Rests on the README's sources and Kirschmer 2016.

## Not verifiable

- Voight2026 (Theorem 9.4.9, Lemma 9.5.3, Definition 9.6.1, Lemma 9.6.4, cited by 2.2.6 and 2.5.7; Definition 9.7.13, cited by 3.3.1): the book's text is not among the texts held for this roadmap. Not touched by this round's change.
- Landherr 1936, Jacobson 1940, Jacobowitz 1962, Shimura 1964, Kneser 1957, O'Meara 1963, Scharlau 1985, Knus 1991, Witt 1937, Gan–Yu 2000, Hironaka 1998, Braun 1941, Kudla 1997, Harris–Kudla–Sweet 1996, Hoffmann 1991, Schiemann 1998: no open legal copy was read; as in the previous review, and not touched by this round's change.
- The seeded sample: none of its fifteen targets has a statement or a locator in the changed lines (4.3 and 4.6 change only in the spelling of an AdelicAlgebraicGroups id, 2.4 likewise); their locators were not read again.

## Source issues

- none

## For the human reviewers

- Decision applied (published theorems live in the general roadmaps): Landherr's theorem, on `main` in HermitianFormsAndLattices §§3.1–3.2, is stated here in 2a.1–2a.2; those sections remain there as corollaries citing 2a.1–2a.2, and both `Suggested.lean` files declare the Gram-matrix statements, each in its own namespace.
- The change's most-cited source, Kirschmer 2016, is a Habilitationsschrift on its author's page (README References); the refereed sources it quotes for these theorems (Landherr 1936, Jacobowitz 1962, Shimura 1964, Gan–Yu 2000) are paywalled and were not read.
- Not tested: the body of Voight2026, cited for 2.2.6 and 2.5.7, was not read (only its errata list, in an earlier review); its wording was not compared.
