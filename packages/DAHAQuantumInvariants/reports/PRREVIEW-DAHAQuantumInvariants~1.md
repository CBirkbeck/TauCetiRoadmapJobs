# Review of DAHAQuantumInvariants (pull request #4845 at 4111b98)

**Verdict:** needs changes

**Summary.** Changes are needed: five findings. The comparison theorems name no knot on the topological side although the pinned Tau Ceti and GeometricTopology on main already own torus knots, satellites and the HOMFLY and Jones polynomials; the type-A quantum-group comparison has no stated theorem and rests on an input nobody owns; two objects are said to be supplied that the named suppliers do not state; the geometric layer cites a text that quotes its main theorems without proof; and one Lean target is a Mathlib lemma. There are four small corrections and three format notes, and one point for a human to decide.

## R01 (P2) — The comparisons with coloured HOMFLY and Jones invariants never say which link in S³ they are about, and the roadmaps and library that own torus knots, satellites and these polynomials are not cited

An implementer cannot write the right-hand side of any comparison of 2.3: the text gives combinatorial data and no link. In 2.3 (line 141) the object is introduced as "a finite ordered sequence of primitive slopes and a specified longitude/framing convention", and "torus knot", "iterated cable", "colored HOMFLY" and "colored Jones" are then used without a definition or an owner.

These objects exist. The pinned Tau Ceti has `TauCeti.torusKnot p q h` for coprime integers, with `TauCeti.mirror_torusKnot` and `TauCeti.reverse_torusKnot` (`TauCeti/KnotTheory/TorusKnot.lean`), and the HOMFLY polynomial of braid closures `TauCeti.MarkovBraid.homfly` with `homfly_skein` and `TauCeti.KnotTheory.homflySpecialization` (`TauCeti/KnotTheory/Homfly/`). GeometricTopology on main owns the rest: §4.11 defines `T(p, q)`, proves it is the closure of `(σ₁ ⋯ σ_{p−1})^q`, and defines satellites with a pattern in a marked solid torus and the preferred longitude; §4.6 owns the HOMFLY polynomial of oriented links; §4.8.1 owns coloured cabling and coloured polynomials. The README mentions none of them.

The smallest change: in 2.3 define the `(m, n)` cable as the GeometricTopology §4.11 satellite whose pattern is the torus knot in the solid torus, saying for each source which longitude is used (Morton–Samuelson Definition 7.1 uses the framing longitude, Samuelson Definition 5.1 the zero-framed one); state each comparison as an equality about `TauCeti.torusKnot` or that satellite; cite §4.6 for the uncoloured polynomial; and add GeometricTopology to the Needs line of 2.3 and to the ownership section.

## R02 (P2) — The comparison with the type-A quantum-group invariant is not stated as a theorem, the source cited for it does not prove it, and the input it rests on has no owner

This is the statement the title promises, and as written it cannot be proved from the listed inputs. 2.3 (lines 160–165) says to "compare the resulting reduced invariant with the type-A quantum-group invariant" and that "Cherednik §2.1 and Proposition 2.3 establish the type-A torus comparison".

Cherednik's Proposition 2.3 is the formula (2.8) for `JD_{r,s}` at `k_ν ∈ {0, 1}`, for any root system; it does not mention quantum groups. The coincidence is obtained in the paragraph after it by identifying (2.8) with a formula for the quantum-group invariant of a torus knot taken from two other papers (in his numbering, formula (5.4) of [St] and Theorem 5.1 of [LZ]), and the text says the details are not discussed. So the comparison needs a closed formula for the Reshetikhin–Turaev invariant of a torus knot coloured by `V_λ`. That formula is not a target here, DiagrammaticCoherence §§7–8 and GenericQuantumGroupTensorCategories §§1.1–1.2 do not state it, and a search of every roadmap on main and at the open heads finds it nowhere. The other route named, through Morton–Samuelson, ends at the skein evaluation of a knot decorated by `Q_λ`; identifying that with the `U_q(sl_N)` invariant of `V_λ` at the matching value of `v` is again a theorem nobody states.

The smallest change: state the comparison in 2.3 as a target with its hypotheses (type `A_{N−1}`, the weight `b` and its partition, `k = 1`, the reduced normalization, equality up to a stated power of `q`), and add its input as a target with a locator in a primary source: either the torus-knot formula for the Reshetikhin–Turaev invariant, or the identification of the `Q_λ`-decorated HOMFLY skein evaluation with the `U_q(sl_N)` invariant of `V_λ`. Replace "establish" by what Proposition 2.3 gives.

## R03 (P2) — The integral Macdonald form `J_λ(q,t)` and the spherical subalgebra are said to be supplied, and neither named supplier states them

Sections 1.1, 1.2 and 2.1 build on both, so their Needs lines point at nothing. The Conventions (lines 17–20) say DoubleAffineHeckeAlgebras supplies the "symmetric corner" and that "MacdonaldPolynomials supplies P, integral J and stable symmetric functions"; 1.2 needs "supplied principal evaluation and integral Macdonald forms".

At its open head MacdonaldPolynomials defines an integral form only for Jack functions (`J_λ^(α) = c_λ(α) P_λ^(α)`, its §3.1); the `(q,t)` form and the theorem that its monomial coefficients are polynomials in `q, t` appear nowhere in it, nor in DoubleAffineHeckeAlgebras. The latter's README contains neither "spherical" nor "corner": its §2.2 proves that the finite Hecke symmetrizer projects onto symmetric Laurent polynomials, and defines no subalgebra `e·H·e`. Both are used here: the evaluation vector `v(u)` of Gorsky–Neguț (18) is a sum of `J_λ / (h_λ h′_λ)`, the integrality statements of Cherednik–Danilenko Theorems 4.3 and 5.1 are for the form `J_λ`, and the operators `P_(n,m)^(λ,N)` live in `e·H_N·e` (Gorsky–Neguț §2.4).

The smallest change: state both here. Define `J_λ = ∏_{s∈λ}(1 − q^{a(s)} t^{l(s)+1}) P_λ` in 1.2 and add its integrality as a target with a locator; define the spherical subalgebra in 1.1 from the supplier's symmetrizer, with the invertibility of `Σ_w t^{ℓ(w)}` it needs, and prove that the two elementary automorphisms preserve it. Correct the two sentences of the Conventions accordingly.

## R04 (P2) — The locators for the Hilbert-scheme representation, and for integrality and symmetries of iterated links, lead to statements whose proofs are in other works that the README does not cite

Someone who opens the cited places finds no proof to follow. 3.1 says to prove the geometric representation, its comparison with the Macdonald representation and the correspondence formula, with "Source: Gorsky–Neguț §4.1–4.4, Theorems 4.1–4.2 and (31)–(37)".

In that text Theorem 4.1 is quoted from Feigin–Tsymbaliuk and Schiffmann–Vasserot ([20], [60]), Theorem 4.2 from Haiman and Okounkov–Pandharipande ([42], [59]), and (33), (34) and (37) are introduced as results of Neguț's paper on moduli of flags of sheaves ([54]); none is proved there. The same holds in 1.1 for the independence statement (Gorsky–Neguț Definition 2.5 refers to [14], [61]) and in 2.1 for the elliptic Hall isomorphism behind §3.3–3.4 ([61]). In 1.2, Cherednik–Danilenko's proof of Theorem 4.2 follows "Theorem 1.2 from [Ch3]" and "Theorem 2.1 [ChD]" and takes lift independence from the former; Theorem 4.3 is stated with the details of its proof omitted; Theorem 5.1 has a sketch only (§5.2).

The smallest change: add the primary sources to the references and give each of these targets a locator in the work that proves it: Schiffmann–Vasserot (both papers), Feigin–Tsymbaliuk, Haiman, Neguț for Layer 3 and 2.1; Cherednik's *DAHA-Jones polynomials of torus knots* (arXiv:1406.3959) and Cherednik–Danilenko's *DAHA and iterated torus knots* (arXiv:1408.4348) for 1.2. The Gorsky–Neguț and Cherednik–Danilenko locators can stay as the place where the statements are assembled.

## R05 (P2) — `primitive_completion` is a special case of Mathlib's `IsCoprime.exists_SL2_col`

The target asks an implementer for a result the pinned Mathlib has. `IsCoprime.exists_SL2_col` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`) states that for coprime `a b` in a commutative ring and a column `j` there is `g : SL(2, R)` with `g 0 j = a` and `g 1 j = b`. In a scratch copy the target closes with `obtain ⟨g, h0, h1⟩ := h.exists_SL2_col 0` followed by `exact ⟨g, g.det_coe, by simp [firstColumn, h0, h1]⟩`.

The smallest change: delete the declaration and cite the Mathlib lemma in 1.1 (it also gives the second-column form that Gorsky–Neguț and Samuelson use, with `j = 1`).

## C01 — The two remaining Lean targets are not headline theorems, and the module docstring does not name the headline theorems that cannot be stated

`same_column_stabilizer` is arithmetic on a `2 × 2` integer matrix and `stable_specializations_unique` is `Polynomial.eq_of_infinite_eval_eq` applied to the image of `{n | n₀ ≤ n}` under an injective map (four lines in a scratch copy); neither mentions an object the roadmap constructs. If they are kept as the sanity checks behind lift independence and uniqueness of the stable polynomial, say so in their docstrings; otherwise they belong in the README as Checks. The docstring lists missing constructions but not the theorems: name them (the torus-knot comparison at `t = q`, the two specializations of Morton–Samuelson Theorem 7.4, Samuelson Theorem 5.8, the tableau formula of Gorsky–Neguț Theorem 1.1) with the carrier each lacks at the pins.

## C02 — The display of 2.1 defines a scalar by the same symbol as the operator

In 2.1 (line 95) `P_(n,m)^(λ,N)=ev_N(P_(n,m)^(λ,N)·1)` has one symbol on both sides, so read literally it says an operator equals its own evaluation. Give the scalar its own name, for example `P_(n,m)^(λ,N)(q,t) = ev_N(P_(n,m)^(λ,N)·1)` with the left side declared an element of `K`.

## C03 — 2.3 does not carry over the hypotheses of Morton–Samuelson Theorem 7.4 or say that its cable is not Samuelson's

Theorem 7.4 is for sequences with `m_i, n_i` coprime and `m_i > 0`, for the "algebraic" cable of Definition 7.1 (the longitude given by the framing, the cable framed parallel to the torus; Remark 7.2 says this is not the usual topological cable), with `λ` of at most `N` parts in the second specialization. Samuelson's Theorem 5.8 is for the zero-framed topological cable of his Definition 5.1. 2.3 speaks of "primitive slopes" and "a specified longitude/framing convention" for both. State the two conventions and the condition `m_i > 0` where each theorem is invoked.

## C04 — The description's list of suppliers omits two that the README cites directly

The description names DoubleAffineHeckeAlgebras, GenericQuantumGroupTensorCategories, DiagrammaticCoherence, SchemeAndStackFoundations §4.14 and SchemeKTheoryOperations. The README also consumes MacdonaldPolynomials (Conventions, 2.1, 3.2) and SchurWeyl's stable ring (2.1) by name. Add a sentence: "MacdonaldPolynomials supplies the stable `P` basis and SchurWeyl §§7.5–7.9 the stable ring."

## N01 — Process and authorship narrative in the README

The last paragraph ("extending the original **sol 6.1** roadmap campaign", "Follow-up drafting is AI-assisted") and "The hard open suppliers are" (line 244) describe how and when the text was produced; the README should read the same a year from now. The description is the place for provenance.

## N02 — Most targets are written as tasks without the statement to be proved

For example 1.2 asks for "regularity of the relevant normalized specializations" and 3.1 for "the representation and its comparison with the completed Macdonald representation". An opening overview that states the two to four headline theorems with their hypotheses, and one sentence of statement per target, would let a reader check each against its locator.

## N03 — The reference to Cherednik's paper gives no arXiv version

The other four references are pinned to a version; arXiv:1111.6195 is not (the locators agree with v10).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 completion (`primitive_completion`) | `(1,0)`, `(0,1)`, `(2,3)`, `(0,0)` | `I`; `[[0,−1],[1,0]]`; `[[2,1],[3,2]]` det 1; `(0,0)` not coprime, excluded | true; equals Mathlib lemma | R05 |
| 1.1 stabilizer (`same_column_stabilizer`) | `M=[[2,1],[3,2]]`, `N=[[2,3],[3,5]]` | `z = M₁₁N₀₁ − M₀₁N₁₁ = 6 − 5 = 1`; `M·[[1,1],[0,1]] = N` | true, `z` unique | C01 |
| Conventions: column conversion | `M·[[0,1],[−1,0]]` | new columns `(−col₂, col₁)`; det unchanged | true | none |
| 1.1 stabilizer fixes the colour | Cherednik (1.18): `τ₊ ↦ [[1,1],[0,1]]` fixes `X`; Gorsky–Neguț (13), Samuelson Lemma 5.6: `τ₋` fixes `Y`, stabilizes `(0,1)ᵀ` | first column ↔ `X`-colour, second ↔ `Y`-colour | consistent | none |
| 1.2 `JD` formula, Cherednik (2.1) | `(r,s)=(1,0)`, `γ = 1` | `ev(P_b)/P_b(q^(−ρ_k)) = 1`, the reduced unknot value of the Checks | agrees | none |
| 1.2 Cherednik–Danilenko symmetries | Theorem 4.3(ii),(iii) read | `r = 1` reduction, transposition only for empty second graph, parity condition on (4.31), exchange under (4.32) | as README says | R04 (proofs) |
| 2.1 `a = −u`, `N = m+1` | Cherednik–Danilenko (5.37) `a = −t^(m+1)` for `A_m`; Morton–Samuelson Remark 7.5 | `−t^(m+1) = −t^N` | agrees | none |
| 2.1 stable uniqueness (`stable_specializations_unique`) | `t` a root of unity; `t` transcendental | finitely many points: `f − g = ∏(X − t^n)` separates; infinitely many: equal | true; hypothesis needed | C01 |
| 2.2 commutator, Morton–Samuelson (3.1) | `x=(1,0), y=(0,1)`; `y = −x` | `(s − s⁻¹)P_(1,1)`; coefficient `s⁰ − s⁰ = 0`, value of `P_0` irrelevant | agrees | none |
| 2.2 `w_x`, Theorem 5.6 | `[w_(1,0), w_(0,k)]` with `q = s⁻²` from Corollary 5.5 | `{1}{|k|}(−sign k)u_(1,k) = {k}_s w_(1,k)` | agrees with (3.2) | none |
| 2.3 Samuelson Remark 4.3, Theorem 5.8 | `n = 1, 2` in the unknot value | `1`; `−(q² + q⁻²)`, the bracket value of a circle | agrees; `t_Cher = q_Cher` | none |
| 2.3 Morton–Samuelson Theorem 7.4 | (7.1), (7.2) read | `q=t=s⁻², u=v²`; `u=t^N`; hypotheses `m_i>0`, algebraic cable | README drops hypotheses | C03 |
| 2.3 quantum-group comparison | Cherednik Proposition 2.3 and the text after it | formula (2.8) only; coincidence by outside formulas, details omitted | not established as cited | R02 |
| 3.1 Gorsky–Neguț Theorems 4.1–4.2, (33)–(37) | each read at its locator | all quoted from [20], [60], [42], [59], [54] | no proof at locator | R04 |
| 3.2 `Λ(u)`, (39), (40), Theorem 1.1 | (32), (39)–(41) read | `Λ(z)=Σ(−z)^i[Λ^i T]`; `P̃ = (−q)^(−n|λ|) P(u,q,t⁻¹)` | agrees | none |
| Headline: torus-knot and cable comparisons | knot side searched at the pin and on main | `TauCeti.torusKnot`, `TauCeti.MarkovBraid.homfly`; GeometricTopology §§4.6, 4.8.1, 4.11 | uncited | R01 |
| Supplier claims of the Conventions | DoubleAffineHeckeAlgebras and MacdonaldPolynomials heads read | no spherical subalgebra; `J` only for Jack | two claims fail | R03 |

- Downstream use: DAHA–Jones polynomial of `T(r,s)` at `t = q` equals the reduced `U_q(sl_N)` invariant, 6 clauses: DAHA and `P_λ` → DoubleAffineHeckeAlgebras §§1.1–2.2; `τ±` and `γ̃` → 1.1; evaluation → supplier §3.1; torus knot → none named (R01); Reshetikhin–Turaev invariant → DiagrammaticCoherence §8.2 with GenericQuantumGroupTensorCategories §1.2; the comparison → none (R02).
- Downstream use: Morton–Samuelson Theorem 7.4, 5 clauses: skein algebra and module → 2.2; elliptic Hall algebra → 2.2; `J^E` → 2.3 with 2.1; iterated cable as a link → none named (R01); finite-rank evaluation with `J_λ` → none (R03).
- Downstream use: Gorsky–Neguț Theorem 1.1, 5 clauses: stable superpolynomial → 2.1; spherical operators → none (R03); Hilbert scheme and equivariant K-theory → 3.1; geometric action and fixed-point basis → 3.1, proofs uncited (R04); tableau sum → 3.2.
- Source locators checked against the text: 31, in 5 sources (Cherednik 4, Gorsky–Neguț 13, Morton–Samuelson 7, Samuelson 5, Cherednik–Danilenko 5 with (4.31), (4.32), (4.35)); all present where cited.
- Library declarations opened at the pin: `IsCoprime.exists_SL2_col` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`), `Polynomial.eq_of_infinite_eval_eq` (`Mathlib/Algebra/Polynomial/Roots.lean`), `TauCeti.torusKnot` (`TauCeti/KnotTheory/TorusKnot.lean`), `TauCeti.MarkovBraid.homfly` (`TauCeti/KnotTheory/Homfly/Existence.lean`), `TauCeti.KnotTheory.homflySpecialization` (`TauCeti/KnotTheory/Homfly/Specialization.lean`).
- Cross-roadmap citations resolved: 9 (DoubleAffineHeckeAlgebras §§1.1–1.2, 2.2, 3.1; MacdonaldPolynomials; SchurWeyl §§7.5–7.9; DiagrammaticCoherence §§7–8; GenericQuantumGroupTensorCategories §§1.1–1.2; TensorProductAlgebrasAndKnotHomology Layers 8–9; SchemeAndStackFoundations §4.14; SchemeKTheoryOperations; EllipticKTheory); sections exist, two claims about their content fail (R03).
- Dependency check: `depcheck: 48 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else; no `set_option`, no sorried data. Signature pass: 5 declarations, no section variables in the file, none lost.
- One-tactic probe: `simp` does not close `primitive_completion`, nor `simp_all`/`aesop` `same_column_stabilizer`; `primitive_completion` closes from one Mathlib lemma (R05); `stable_specializations_unique` in four lines from one Mathlib lemma (C01).
- Overlap check: read MacdonaldPolynomials, DoubleAffineHeckeAlgebras, AffineHeckePolynomialRepresentations, FiniteGelfandPairsAndZonalPolynomials, EquivariantGlNLinkHomology, DiagrammaticCoherence, and GeometricTopology; torus knots, satellites, HOMFLY and coloured Jones polynomials are shared with GeometricTopology (owner: GeometricTopology §§4.6, 4.8.1, 4.11, on main); the torus skein algebra, elliptic Hall algebra, `SL₂(ℤ)` action and Hilbert-scheme K-theory are stated nowhere else (owner: this roadmap).
- Source independence: 31 passages compared with 5 sources, none shared (longest common run 6 words, in 3.1); largest share Gorsky–Neguț, about 20 of 54 locators; contents compared with Gorsky–Neguț §§2–6: independent (1.2, 2.2, 2.3 come from other sources; the order 2.1 → 3.1 → 3.2 is forced by the Needs lines of 3.1 and 3.2).
- Research link: The headline targets are Cherednik's DAHA–Jones construction (arXiv 2011), its stabilization and Hilbert-scheme formula by Gorsky–Neguț (arXiv 2013), and the skein and cabling comparisons of Morton–Samuelson (arXiv 2014), Samuelson (arXiv 2014) and Cherednik–Danilenko (arXiv 2015); rests on the README's references and the five texts read.

## Not verifiable

- The two papers behind Cherednik's coincidence statement ([St], [LZ] in his numbering) were not opened; R02 relies only on what Cherednik's text says of them.
- The primary sources named in R04 were not opened; the finding is that the cited texts refer to them, which was read.

## Source issues

- none

## For the human reviewers

- **Scope.** The README states almost no theorem in full (see N02) and ends with a paragraph on its drafting ("sol 6.1 roadmap campaign", AI-assisted); the description says no local Lean compilation was run by the author. Whether that provenance text belongs in the folder is yours to decide.
