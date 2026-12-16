# Review of ComplexMultiplicationAndExplicitReciprocityPartII (pull request #6292 at fe986f2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `17bb72a`, and a check of the pull request's title and description against this head. The change replaces the supplier gap on the discriminant of an order in a product of CM fields by a proof route in §12.1 from four Mathlib declarations; the route is correct (recomputed on a coupled order in ℤ×ℤ and on ℤ+2ℤ[i]), the four declarations state what is used at the pin, and the description records the change accurately. No finding. There are three small corrections (one Scope sentence the change leaves out of date; four supplier gaps carried from `main`; in untouched text, the class of forms in §4.2) and five format notes, none blocking, and nothing is left for a human to decide.

## C01 — The Scope paragraph still says GlobalNumberFields Layer 11 owns the discriminant identity for orders in a product, which §12.1 now proves here

A reader of "Scope and ownership" (README line 940) is told "GlobalNumberFields Layer 11 owns the finite étale order extension", and would look there for D_x=J_x²∏D_Ki. That layer ("orders and Picard groups") defines `NumberFieldOrder K` inside one number field only and has no statement on a product of fields; at this head the product case is §12.1's own, by the route added in line 750, and the contract "From Tau Ceti" (line 966) already says so. Would write, in place of that clause, "the extension to a full order in a finite product of number fields is proved in §12.1 from the Mathlib declarations of the contract".

## C02 — Four supplier gaps are carried from `main`

The README still declares `gap:absolute-hodge-padic-comparison` (AutomorphicBundles §1.3), `gap:narrow-cm-norm-different` (ClassFieldTheory Layer 13), `gap:quantitative-cm-torus-orbit` (ShimuraVarieties §§4.1–4.6) and `gap:quantitative-siegel-hermitian-reduction` (GeometryOfNumbersAndQuadraticArithmetic §2.7). All four stand at the merge base; this pull request adds none and removes a fifth. For each, the repair is to state it in the named supplier as a new section at the end of the named layer and cite it, or to state it here where it is special to this roadmap. Not blocking.

## C03 — Untouched text: §4.2 (line 505) admits every harmonic weak Maass form, while [A] and the cited supplier construct the lift only for those whose shadow is a cusp form

As in the review of `17bb72a`: "For a harmonic weak Maass form f of weight 1−n/2 in the lattice Weil representation" takes its term from QSeriesPartitionsAndMockModularForms §8.3, where H_k allows polar shadows; [A] §4.7 (pp. 453–454, sequence (4.7.3)) and GrossZagierAndArithmeticHeights §6.19b assume H⁺. Would write "a harmonic weak Maass form f ∈ H⁺ of weight 1−n/2 (its shadow a cusp form)". Not blocking.

## N01 — The new Mathlib contract paragraph gives a line number after each of its four declarations

Line 958 writes "(line 85)", "(line 107)", "(line 150)", "(line 49)". All four are right at the pin, and all four drift with the next Mathlib commit; the name and file suffice.

## N02 — Untouched text: locators into a text extraction

§4.2 still cites "A line 2487" and "A line 2574" beside the printed locators, and §12.1 "T line 250" and "T12 line 596"; the same form stands on some fifty further lines. A reader of the published papers cannot resolve them.

## N03 — Untouched text: line numbers after Tau Ceti names in "From Tau Ceti" have drifted

Line 966 gives lines 70, 85 and 115 of `TauCeti/NumberTheory/NumberField/Global/Orders/Discriminant.lean` for `index`, `discr` and `discr_eq_index_sq_mul`; at the pin they stand at 71, 86 and 116. The abelian-variety structure cited at line 95 stands at line 78.

## N04 — Untouched text: §2.6 could name the declaration that proves Q₀ positive definite

`TauCeti.StarLinearSelf.normForm_posDef` in `TauCeti/NumberTheory/NumberField/CMField/StandardQuadraticLine.lean`; an *In Tau Ceti:* line after the statement would record it.

## N05 — Untouched text: §4.2 could identify Φ(f) with the lift of GrossZagierAndArithmeticHeights §6.19b

The description still lists this as open. Bruinier–Yang 2009, (2.4), (2.9), (3.1) and (4.8), which [A] §4.7 cites for Φ(f), agree with §6.19b's theta function, type, pairing and regularization, so "Φ(f) is GrossZagierAndArithmeticHeights §6.19b's Φ_L(·, f) on each component" could replace the reference to §6.19a alone, with §6.19b added to the *Needs:* line.

## Previous findings

- none: the report on `17bb72a` had no finding. Its C01 is repaired: the Layer 4 Dependencies now read "GrossZagierAndArithmeticHeights §§6.19a, 6.20a(e)–(f)". Its C02 is partly repaired (five gaps became four; C02 above). Its C03 and N01–N05 stand as C03 and N02–N05 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §12.1, D_x=J_x²∏D_Ki, coupled order | R={(a,b)∈ℤ×ℤ: a≡b mod 2}, basis (1,1),(0,2) | trace matrix [[2,2],[2,4]], det 4; J=2, ∏D=1, J²∏D=4 | holds; R is not a product of orders |
| §12.1, field case and the layer's example | ℤ+2ℤ[i], basis 1, 2i | trace matrix diag(2,−8), \|det\|=16; J=2, D_K=4, 2²·4=16 | holds |
| Route step: disc O_x=∏disc K_i | O_x=ℤ[i]×ℤ[√−2], bases (1,i),(1,√−2) | block diagonal diag(2,−2)⊕diag(2,−4); det (−4)(−8)=32=\|−4\|·\|−8\| | holds |
| Route step: \|det P\|=J_x and disc R=(det P)² disc O | P=[[1,0],[1,2]] for the coupled order | det P=2=[ℤ²:R]; 2²·1=4 = computed disc | holds |
| Sign under the absolute value | ℤ+2ℤ[i] | disc R=−16, disc O=−4, (det P)²=4>0: signs agree, \|·\| consistent | holds |
| Degenerate: R_x=O_x | P=identity | J=1, D_x=∏D_Ki | consistent with §12.4's "I_x=P=1" case |
| §12.4 *Needs:* now §12.1 | route sentence "Combine … D_x=J_x²∏D_Ki" | identity is §12.1's stated target at this head | citation resolves |
| `relative_class_number_growth`, `distant_cm_isogenies` | elaboration at this head | two `sorry` warnings (lines 50, 72), nothing else; file unchanged | unchanged |

The rows of the previous review, of `17bb72a`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §12.1 | AbelianSchemesAndArithmeticModuli §§A6.22, A6.25, A6.37–A6.38 | yes | yes | unchanged item; headings present at this head |
| §12.1 | ComplexMultiplicationAndExplicitReciprocity §§0.1–0.2 | yes | yes | unchanged item |
| §12.4 | IntegralIwasawaTheory §3.4 | yes | yes, as read for the earlier reviews | unchanged item; heading present |
| §12.4 | ShimuraVarieties §§4.1–4.6 | yes | no: the quantitative orbit bound is the inherited gap | C02 |
| §12.4 | PELModuli §§M6.1, M6.8, M6.10 | yes | yes, as read for the earlier reviews | unchanged item; headings present |
| Layer 4 Dependencies | GrossZagierAndArithmeticHeights §6.19a | yes, "6.19a Borcherds regularized integral", added by this pull request | yes | repairs the earlier C01 |

- Source locators checked against the text: none new; the changed passages add no source locator (the route of §12.1 is derived from Mathlib declarations).
- Library declarations opened at the pin: `Submodule.natAbs_det_basis_change` (`Mathlib/LinearAlgebra/FreeModule/Finite/CardQuotient.lean`: `(b.det ((↑) ∘ bN)).natAbs = Nat.card (M ⧸ N)`), `Algebra.discr_of_matrix_vecMul` (`Mathlib/RingTheory/Discriminant.lean`: `P.det ^ 2 * discr A b`), `Algebra.trace_prod_apply` (`Mathlib/RingTheory/Trace/Defs.lean`, both factors finite free), `NumberField.discr_eq_discr` (`Mathlib/NumberTheory/NumberField/Discriminant/Defs.lean`); Tau Ceti `NumberFieldOrder.index`, `discr`, `discr_eq_index_sq_mul`. Each says what line 958 says of it.
- Cross-roadmap citations resolved: 6 (table); GlobalNumberFields Layer 11 read on `main` (orders in one number field only), still cited by §13.2 for full orders and multiplier rings, which it has.
- Record: against the merge base the folder differs in 24 lines of the README; no heading, layer or item removed; 10 layers at both.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed (a note on the bare `import Mathlib`, not raised). Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else.
- Overlaps: the other open pull request that changes this folder, #5417, merges cleanly with this one; no cited id is dropped by an open pull request and this one drops none.
- Pull request text, read in full on the live description: the paragraph on §12.1 (the four Mathlib names, the gap removed with its contract paragraph, §12.4 needing §12.1, "four other gaps from `main` stay"), the sentence on §4.2 and §6.19a, and the merge-order line naming #5417 all agree with the head. The title counts the roadmaps that gain sections; this folder gains none and is described under the changes to existing text.

Overlap check: read ArakelovGeometryAndAbelianHeights, FaltingsFinitenessAndIsogenyTheoremsPartII, GrossZagierAndArithmeticHeightsPartII, ComplexMultiplicationAndExplicitReciprocity and GlobalNumberFields; the discriminant identity for an order in one number field is Tau Ceti's (`discr_eq_index_sq_mul`, cited), its extension to a product of fields is stated by no other roadmap and is §12.1's; nothing else shared.

Source independence: changed passages only; 3 passages (the route sentence of §12.1, the Mathlib contract paragraph, the closing sentence of the Tau Ceti contract) compared with 2 sources ([T] §5, [T12] §7.1–7.2), none shared: neither source writes out this computation; largest share A; no layer added, removed or reordered, so contents not compared.

Research link: Layers 0–9 prove the averaged Colmez formula of Andreatta–Goren–Howard–Madapusi Pera (2018), also proved by Yuan–Zhang (2018); Layers 10–12 give Tsimerman's (2018) Galois-orbit lower bounds for CM points, used for André–Oort for A_g; Layer 13 gives the Pila–Tsimerman CM height bounds used by Masser–Zannier (2020). Rests on the README summary and on A as read.

## Not verifiable

- The sampled targets 0.3, 0.4, 1.3, 2.1, 2.3, 2.6, 3.5, 4.2, 4.2c, 4.2d, 4.5, 11.1, 13.2, 13.4 and 13.5 lie outside the changed and affected passages; their locators were not reopened in this review of the change.

## Source issues

- none

## For the human reviewers

- none
