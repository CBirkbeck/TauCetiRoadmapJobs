# Review of DAHAQuantumInvariants (pull request #4845 at 4111b98)

**Verdict:** needs changes

**Summary.** Changes are still needed: the folder is byte-for-byte what the previous review read, so its five findings stand unrepaired. The comparison theorems name no link in S³ and cite none of the existing owners of torus knots, satellites and the HOMFLY polynomial; the type-A quantum-group comparison has no stated theorem and no owned input; the `(q,t)` integral form `J_λ` and the spherical subalgebra are attributed to suppliers that do not state them; the geometric and integrality targets cite places that quote their theorems without proof; and one Lean target is a Mathlib lemma. The rewritten description is accurate about pins, merge base and scope, but repairs nothing in the files; there are five small corrections and three format notes, and one point for a human to decide.

## R01 (P2) — The comparisons with coloured HOMFLY and Jones invariants never say which link in S³ they are about, and the roadmaps and library that own torus knots, satellites and these polynomials are not cited

An implementer cannot write the right-hand side of any comparison of 2.3: the text gives combinatorial data and no link. In 2.3 (line 141) the object is "a finite ordered sequence of primitive slopes and a specified longitude/framing convention", and "torus knot", "iterated cable", "colored HOMFLY" and "colored Jones" are then used without a definition or an owner.

These objects exist. The pinned Tau Ceti has `TauCeti.torusKnot p q h` for coprime integers, with `TauCeti.mirror_torusKnot` and `TauCeti.reverse_torusKnot` (`TauCeti/KnotTheory/TorusKnot.lean`), and the HOMFLY polynomial of braid closures under `TauCeti/KnotTheory/Homfly/`. GeometricTopology on main owns the rest: §4.11 has torus knots as braid closures and satellites with a pattern in a marked solid torus, §4.6 the HOMFLY polynomial of oriented links, §4.8.1 coloured cabling. The README mentions none of them.

The smallest change: in 2.3 define the `(m, n)` cable as the GeometricTopology §4.11 satellite whose pattern is the torus knot in the solid torus, saying for each source which longitude is used (Morton–Samuelson Definition 7.1 the framing longitude, Samuelson Definition 5.1 the zero-framed one); state each comparison as an equality about `TauCeti.torusKnot` or that satellite; cite §4.6 for the uncoloured polynomial; add GeometricTopology to the Needs line of 2.3 and to the ownership section.

## R02 (P2) — The comparison with the type-A quantum-group invariant is not stated as a theorem, the source cited for it does not prove it, and the input it rests on has no owner

This is the statement the title promises, and as written it cannot be proved from the listed inputs. 2.3 (lines 160–165) says to "compare the resulting reduced invariant with the type-A quantum-group invariant" and that "Cherednik §2.1 and Proposition 2.3 establish the type-A torus comparison".

Cherednik's Proposition 2.3 is the formula (2.8) for `JD_{r,s}` at `k_ν ∈ {0, 1}`; it does not mention quantum groups. The coincidence is obtained in the paragraph after it by matching (2.8) with a formula for the quantum-group invariant of a torus knot taken from two other papers, and the text says the details are not discussed. So the comparison needs a closed formula for the Reshetikhin–Turaev invariant of a torus knot coloured by `V_λ`. That formula is not a target here, DiagrammaticCoherence §§7–8 and GenericQuantumGroupTensorCategories §§1.1–1.2 do not state it, and a search of the roadmaps on main and at the open heads finds it nowhere. The Morton–Samuelson route ends at the skein evaluation of a knot decorated by `Q_λ`; identifying that with the `U_q(sl_N)` invariant of `V_λ` is again a theorem nobody states.

The smallest change: state the comparison in 2.3 as a target with its hypotheses (type `A_{N−1}`, the weight `b` and its partition, `k = 1`, the reduced normalization, equality up to a stated power of `q`), and add its input as a target with a locator in a primary source: either the torus-knot formula for the Reshetikhin–Turaev invariant, or the identification of the `Q_λ`-decorated HOMFLY skein evaluation with the `U_q(sl_N)` invariant of `V_λ`. Replace "establish" by what Proposition 2.3 gives.

## R03 (P2) — The integral Macdonald form `J_λ(q,t)` and the spherical subalgebra are said to be supplied, and neither named supplier states them

Sections 1.1, 1.2 and 2.1 build on both, so their Needs lines point at nothing. The Conventions (lines 17–20) say DoubleAffineHeckeAlgebras supplies the "symmetric corner" and that "MacdonaldPolynomials supplies P, integral J and stable symmetric functions"; 1.2 needs "supplied principal evaluation and integral Macdonald forms".

Read again at their open heads: MacdonaldPolynomials defines an integral form only for Jack functions (`J_λ^(α) = c_λ(α) P_λ^(α)`, its §3.1); the `(q,t)` form and the polynomiality of its monomial coefficients appear nowhere in it, nor in DoubleAffineHeckeAlgebras. The latter's README contains neither "spherical" nor "corner": its §2.2 proves that the finite Hecke symmetrizer projects onto symmetric Laurent polynomials and defines no subalgebra `e·H·e`. Both are used here: the evaluation vector `v(u)` of Gorsky–Neguț (18) is a sum of `J_λ / (h_λ h′_λ)`, Cherednik–Danilenko Theorems 4.3 and 5.1 are for `J_λ`, and the operators `P_(n,m)^(λ,N)` live in `e·H_N·e` (Gorsky–Neguț §2.4).

The smallest change: state both here. Define `J_λ = ∏_{s∈λ}(1 − q^{a(s)} t^{l(s)+1}) P_λ` in 1.2 and add its integrality as a target with a locator; define the spherical subalgebra in 1.1 from the supplier's symmetrizer, with the invertibility of `Σ_w t^{ℓ(w)}` it needs, and prove that the two elementary automorphisms preserve it. Correct the two sentences of the Conventions accordingly.

## R04 (P2) — The locators for the Hilbert-scheme representation, and for integrality and symmetries of iterated links, lead to statements whose proofs are in other works that the README does not cite

Someone who opens the cited places finds no proof to follow. 3.1 says to prove the geometric representation, its comparison with the Macdonald representation and the correspondence formula, with "Source: Gorsky–Neguț §4.1–4.4, Theorems 4.1–4.2 and (31)–(37)".

In that text Theorem 4.1 is quoted from Feigin–Tsymbaliuk and Schiffmann–Vasserot, Theorem 4.2 from Haiman and Okounkov–Pandharipande, and (33), (34), (37) are introduced as results of Neguț's paper on moduli of flags of sheaves; none is proved there. The same holds in 1.1 for the independence statement (Gorsky–Neguț Definition 2.5 refers elsewhere) and in 2.1 for the elliptic Hall isomorphism behind §3.3–3.4. In 1.2, Cherednik–Danilenko's proof of Theorem 4.2 rests on theorems of two earlier papers; Theorem 4.3 is stated with details of its proof omitted; Theorem 5.1 has a sketch only (§5.2).

The smallest change: add the primary sources to the references and give each of these targets a locator in the work that proves it: Schiffmann–Vasserot (both papers), Feigin–Tsymbaliuk, Haiman, Neguț for Layer 3 and 2.1; Cherednik's *DAHA-Jones polynomials of torus knots* (arXiv:1406.3959) and Cherednik–Danilenko's *DAHA and iterated torus knots* (arXiv:1408.4348) for 1.2. The present locators can stay as the place where the statements are assembled.

## R05 (P2) — `primitive_completion` is a special case of Mathlib's `IsCoprime.exists_SL2_col`

The target asks an implementer for a result the pinned Mathlib has. `IsCoprime.exists_SL2_col` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`) gives, for coprime `a b` in a commutative ring and a column `j`, a `g : SL(2, R)` with `g 0 j = a` and `g 1 j = b`. Elaborated again on a scratch copy at this head, the target closes with `obtain ⟨g, h0, h1⟩ := h.exists_SL2_col 0` followed by `exact ⟨g, g.det_coe, by simp [firstColumn, h0, h1]⟩`.

The smallest change: delete the declaration and cite the Mathlib lemma in 1.1 (with `j = 1` it also gives the second-column form that Gorsky–Neguț and Samuelson use).

## C01 — The two remaining Lean targets are not headline theorems, and the module docstring does not name the headline theorems that cannot be stated

`same_column_stabilizer` is arithmetic on a `2 × 2` integer matrix and `stable_specializations_unique` is `Polynomial.eq_of_infinite_eval_eq` applied to an infinite set of points; neither mentions an object the roadmap constructs. If they are kept as the sanity checks behind lift independence and uniqueness of the stable polynomial, say so in their docstrings; otherwise they belong in the README as Checks. The docstring lists missing constructions but not the theorems: name them (the torus-knot comparison at `t = q`, the two specializations of Morton–Samuelson Theorem 7.4, Samuelson Theorem 5.8, the tableau formula of Gorsky–Neguț Theorem 1.1) with the carrier each lacks at the pins.

## C02 — The display of 2.1 defines a scalar by the same symbol as the operator

In 2.1 (line 95) `P_(n,m)^(λ,N)=ev_N(P_(n,m)^(λ,N)·1)` has one symbol on both sides. Give the scalar its own name, for example `P_(n,m)^(λ,N)(q,t) = ev_N(P_(n,m)^(λ,N)·1)` with the left side declared an element of `K`.

## C03 — 2.3 does not carry over the hypotheses of Morton–Samuelson Theorem 7.4 or say that its cable is not Samuelson's

Theorem 7.4 is for sequences with `m_i, n_i` coprime and `m_i > 0`, for the "algebraic" cable of Definition 7.1 (Remark 7.2 says this is not the usual topological cable), with `λ` of at most `N` parts in the second specialization. Samuelson's Theorem 5.8 is for the zero-framed topological cable of his Definition 5.1. 2.3 speaks of "primitive slopes" and "a specified longitude/framing convention" for both. State the two conventions and the condition `m_i > 0` where each theorem is invoked.

## C04 — The description's prose on suppliers still omits two that the README cites directly

The description's ownership paragraph names DoubleAffineHeckeAlgebras, GenericQuantumGroupTensorCategories, DiagrammaticCoherence, SchemeAndStackFoundations §4.14 and SchemeKTheoryOperations. MacdonaldPolynomials now appears in the list of open suppliers that merge first, but not in the prose, and SchurWeyl's stable ring (README 2.1, Needs line) appears nowhere. Add a sentence: "MacdonaldPolynomials supplies the stable `P` basis and SchurWeyl §§7.5–7.9 the stable ring."

## C05 — The description says existing owners on main were verified, while the head cites no owner for the knots and polynomials it compares with

"Author verification covered exact source statements and hypotheses, existing main/open owners, dependency direction and native carriers." At this head the README cites neither GeometricTopology §§4.6, 4.8.1, 4.11 nor the pinned `TauCeti.torusKnot` (R01), and attributes `J_λ(q,t)` and the spherical subalgebra to suppliers that lack them (R03). Either repair the README as in R01 and R03, or narrow the sentence to what was checked (the DAHA, quantum-group, ribbon, Hilbert/Quot and K-theory owners). The description also does not say that the previous review's points are unaddressed in the files; one sentence saying so would spare a reader looking for the change.

## N01 — Process and authorship narrative in the README

The last paragraph ("extending the original **sol 6.1** roadmap campaign", "Follow-up drafting is AI-assisted") and "The hard open suppliers are" (line 244) describe how and when the text was produced. The description, which now carries the same provenance, is the place for it.

## N02 — Most targets are written as tasks without the statement to be proved

For example 1.2 asks for "regularity of the relevant normalized specializations" and 3.1 for "the representation and its comparison with the completed Macdonald representation". An opening overview stating the two to four headline theorems with their hypotheses, and one sentence of statement per target, would let a reader check each against its locator.

## N03 — The reference to Cherednik's paper gives no arXiv version

The other four references are pinned to a version; arXiv:1111.6195 is not.

## Previous findings

- R01 — not repaired: 2.3 still reads "Represent an iterated cable by a finite ordered sequence of primitive slopes and a specified longitude/framing convention"; no citation of GeometricTopology or `TauCeti.torusKnot`.
- R02 — not repaired: 2.3 still reads "Cherednik §2.1 and Proposition 2.3 establish the type-A torus comparison"; no stated target, no owned torus-knot formula.
- R03 — not repaired: Conventions still read "MacdonaldPolynomials supplies P, integral J and stable symmetric functions" and "symmetric corner"; both suppliers re-read at their heads, neither states them.
- R04 — not repaired: 3.1 still reads "Source: Gorsky–Neguț §4.1–4.4, Theorems 4.1–4.2 and (31)–(37)"; references unchanged, five works.
- R05 — not repaired: `primitive_completion` is still declared in `Suggested.lean` with `sorry`; it closes from `IsCoprime.exists_SL2_col`.
- C01, C02, C03, N01, N02, N03 — not repaired (files unchanged); written again above.
- C04 — partly repaired: the description's dependency list now names MacdonaldPolynomials; its prose names neither it nor SchurWeyl.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 completion (`primitive_completion`) | scratch proof from `IsCoprime.exists_SL2_col 0`; bare `simp [firstColumn]` | first elaborates with no error; `simp` leaves `∃ M, det M = 1 ∧ M 0 0 = r ∧ M 1 0 = s` | equals the Mathlib lemma | R05 |
| 1.1 stabilizer (`same_column_stabilizer`) | `M=[[2,1],[3,2]]`, `N=[[2,3],[3,5]]` by `decide` | both determinants 1; `M·[[1,1],[0,1]] = N`, so `z = 1` | true | C01 |
| 2.3 headline comparisons, knot side | pinned Tau Ceti and GeometricTopology on main searched | `TauCeti.torusKnot` (coprime `p q`), `KnotTheory/Homfly/`; headings 4.6, 4.8.1 present on main | owners exist, uncited | R01 |
| 2.3 quantum-group comparison | README lines 160–165; search of main and open heads for a torus-knot Reshetikhin–Turaev formula | no target states it; no roadmap hit | unowned | R02 |
| Conventions: supplied `J_λ`, spherical corner | DoubleAffineHeckeAlgebras and MacdonaldPolynomials heads | "spherical", "corner": 0 hits; symmetrizer only in §2.2; `J` only as `J_λ^(α)` (Jack) | two claims fail | R03 |
| Description: pins and baseline | lake manifest, toolchain, merge base | Tau Ceti `2fd255d`, Mathlib `1b1ccf4`, Lean 4.36.0-rc2, merge base `c648f06`, head `4111b98`: all as stated | true | none |
| Description: open suppliers | the three listed pull requests | DoubleAffineHeckeAlgebras, GenericQuantumGroupTensorCategories, MacdonaldPolynomials are open new roadmaps by the same author | true; prose omits two | C04 |

The rows of the previous review for untouched statements stand as in the previous review, of `4111b98`.

- Folder diff since the previous review: 0 lines; no file changed outside the folder.
- Library declarations opened at the pin: `IsCoprime.exists_SL2_col` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`), `Polynomial.eq_of_infinite_eval_eq` (`Mathlib/Algebra/Polynomial/Roots.lean`), `TauCeti.torusKnot` (`TauCeti/KnotTheory/TorusKnot.lean`).
- Cross-roadmap citations resolved again: DoubleAffineHeckeAlgebras §2.2, MacdonaldPolynomials §3.1 (open heads); GeometricTopology §§4.6, 4.8.1, DiagrammaticCoherence, SchemeAndStackFoundations, SchemeKTheoryOperations, EllipticKTheory (on main).
- Dependency check: `depcheck: 48 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else; no `set_option`, no sorried data; signature pass on 5 declarations, no section variables, none lost.
- Source locators: not re-read (no passage of the folder changed); the 31 of the previous review stand.
- Overlap check: read MacdonaldPolynomials, DoubleAffineHeckeAlgebras, AffineHeckePolynomialRepresentations, FiniteGelfandPairsAndZonalPolynomials, EquivariantGlNLinkHomology, DiagrammaticCoherence, and GeometricTopology; torus knots, satellites, HOMFLY and coloured polynomials are shared with GeometricTopology (owner: GeometricTopology §§4.6, 4.8.1, 4.11, on main); the torus skein algebra, elliptic Hall algebra, `SL₂(ℤ)` action and Hilbert-scheme K-theory are stated nowhere else (owner: this roadmap).
- Source independence: changed passages only; the folder has none and the description copies no source passage; the previous comparison stands (31 passages with 5 sources, none shared; largest share Gorsky–Neguț, about 20 of 54 locators; contents independent).
- Research link: The headline targets are Cherednik's DAHA–Jones construction (arXiv 2011), its stabilization and Hilbert-scheme formula by Gorsky–Neguț (arXiv 2013), and the skein and cabling comparisons of Morton–Samuelson (arXiv 2014), Samuelson (arXiv 2014) and Cherednik–Danilenko (arXiv 2015); rests on the README's references and the five texts read.

## Not verifiable

- The description's validation paragraph (an external run with a receipt and two SHA256 values) and its statement that the continuous-integration run passed refer to records outside the repository; not checked.
- The two papers behind Cherednik's coincidence statement and the primary sources named in R04 were not opened; R02 and R04 rely only on what the cited texts say of them.

## Source issues

- none

## For the human reviewers

- **Scope.** The README states almost no theorem in full (N02) and ends with a paragraph on its drafting ("sol 6.1 roadmap campaign", AI-assisted); the description says the author ran no local Lean compilation. Whether that provenance text belongs in the folder is yours to decide.
