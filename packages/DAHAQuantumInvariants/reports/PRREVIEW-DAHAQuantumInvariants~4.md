# Review of DAHAQuantumInvariants (pull request #4845 at cc89670)

**Verdict:** needs changes

**Summary.** Changes are needed, but far fewer than before: this head repairs all five findings of the previous review, and the cabling exponents, the closed Reshetikhin–Turaev torus formula and the source locators recompute correctly. Three findings remain: the tableau sum displayed in headline 4 is not the superpolynomial (it is identically zero for `n ≥ 2` under the usual meaning of a standard tableau, and fails the unknot test under the reversed labelling); headline 3 attaches Samuelson's specialization `t = −q²` to the sign module, where it is false; and the cabling projection used by the coloured torus formula is attributed to a supplier that does not state it. There are one small correction and three format notes; one point is left for a human.

## R01 (P1) — The tableau sum displayed in headline 4 is not the superpolynomial: with standard tableaux every term vanishes for `n ≥ 2`, and with the labelling reversed it gives a non-trivial value for the unknot `T(2,1)`

Headline 4 is the end theorem of Layer 3, and an implementer who formalises the displayed right-hand side formalises a false identity. The headline (lines 70–80) sums over `T ∈ SYT(μ)` with `χ_i = q^a′ t^(−l′)` the weight of the box labelled `i`, the factor `(1−uχ_i)`, and the product `∏_(i<j) (χ_j−qχ_i)(tχ_j−χ_i) / ((χ_j−χ_i)(tχ_j−qχ_i))`.

In a standard tableau the box labelled 2 is adjacent to the box labelled 1. If it is to the right, `χ_2 = qχ_1` and `(χ_2−qχ_1) = 0`; if it is above, `χ_2 = χ_1/t` and `(tχ_2−χ_1) = 0`; no denominator vanishes for these two boxes. So every term is zero for `n ≥ 2`. In exact arithmetic at `(q,t,u) = (3,5,7)` the displayed sum is `18 = −q(1−u)` for `n = 1` and `0` for `(n,m) = (2,1), (2,3), (3,1), (3,2), (3,4)`; for `n = 4` the two tableaux of the `2×2` square have in addition a zero denominator `(tχ_4−qχ_1)`. Gorsky–Neguț fix the opposite labelling in §4.4 (labels decrease to the right and upwards, so `χ_1` belongs to the last box added), and with it no factor vanishes: `(tχ_j−qχ_i) = 0` would need box `j` diagonally above-right of box `i` and added earlier. The "formal-residue regularization" of the headline and of 3.2 (lines 384–388) is then not needed and describes nothing in the source's proof of Theorem 1.1, which substitutes (37) into (39) directly.

The reversed labelling alone does not make the display true. With it, the sum for `T(2,1)` divided by the sum for `T(1,1)` is `q(uqt + t − q)/t` (values `321/5, 513/5, 609/5` at `u = 7, 11, 13`), which is not a monomial although both knots are trivial, and the sums for `(2,3)` and `(3,2)` are not proportional. Replacing `(1−uχ_i)` by `(1−u/χ_i)` (the tautological bundle against its dual), with the reversed labelling and everything else as displayed, gives `P_(2,1) = −q·P_(1,1)`, `P_(3,1) = q²·P_(1,1)`, `P_(2,3) = −q⁻¹·P_(3,2)`, `P_(3,4) = −q⁻¹·P_(4,3)` exactly, and the trefoil divided by the unknot is `−q(q + 1/t − u)`, a three-term superpolynomial. The other placements of the fractions that the source's text allows (the consecutive factor inverted, the pair product inverted, `S` read in reverse, the power of `g̃_μ`) were tried with `(1−uχ_i)` and all fail the unknot test.

The smallest change: state the labelling in the headline (labels decrease along rows and columns, or equivalently index the boxes in the reverse of the order of addition); correct the `u`-factor, or derive the display again from (34)–(39) with the character of the tautological bundle written out; delete the two sentences on regularization and zero denominators, or say which denominator they refer to; and add the three identities above as Checks, since each of them separates the true formula from the two wrong ones.

## R02 (P2) — Headline 3 and 2.3 attach the specialization `t_Sam = −q_Sam²` to the sign module; Samuelson's Theorem 5.8 is for the standard polynomial representation, and for the sign module the Jones specialization is `t = 1`

The statement has two readings and one of them is false, so an implementer cannot tell which module to evaluate in. Headline 3 (lines 66–69) says "the spherical/sign-module evaluation at t_Sam=−q_Sam² equals the colored Jones evaluation"; 2.3 (lines 300–302) says to construct the "spherical/sign-module and modified Kauffman-skein model" and prove Theorem 5.8 at that value; the module docstring of `Suggested.lean` names "the sign-module/Kauffman carrier" as what Theorem 5.8 lacks.

In Samuelson's paper the polynomials `J_n(r,s;q,t)` of Definition 5.7 are built on the symmetrised standard polynomial representation twisted by the anti-automorphism `φ`, and Remark 5.2 says that this choice, at `t = −q²`, is made instead of the sign representation at `t = 1`. Theorem 4.9 gives the dictionary: the sign-module polynomial `J_(n,r,s)(q,t)` equals Cherednik's `P_(n,r,s)(q, t_c = −q²t⁻¹)`, and the coloured Jones polynomial is `P_(n,r,s)(q, −q²) = J_(n,r,s)(q, 1)`. So the sign-module evaluation at `t = −q²` is Cherednik's polynomial at `t_c = 1`, the `k = 0` point, and not the coloured Jones polynomial.

The smallest change: in headline 3 and in 2.3 say "the evaluation in the symmetrised polynomial representation at `t_Sam = −q_Sam²` (equivalently, by Samuelson's Theorem 4.9 and Lemma 4.12, in the sign module at `t = 1`)", and correct the docstring's parenthesis in the same way. The sign module and the Kauffman skein module remain the carriers of the proof.

## R03 (P2) — The cabling projection that the coloured torus formula rests on is attributed to GenericQuantumGroupTensorCategories §§1.1–1.2, which does not state it, and the roadmap that owns the Hecke side is not cited

The proof route of the closed formula in 2.3 cannot be followed from the listed inputs. The Needs line of 2.3 (lines 308–311) cites "GenericQuantumGroupTensorCategories §§1.1–1.2 for V_λ, quantum dimension, twist and the cabling projection". At its open head §1.1 transports the quasi-`R` operator and the braiding and §1.2 the pivot, twist, traces and quantum dimension; neither it nor the rest of that README mentions the Hecke algebra, the action of `H_n(q)` on `V^(⊗n)`, or idempotents cutting out `V_λ`. Lin–Zheng's Theorem 4.3 is exactly "Lemma 3.3 (cabling–projection rule), Theorem 4.1 (twist) and Proposition 4.2 (quantum dimension and the trace as a sum of Hecke characters)", and Lemmas 5.2–5.3 are computations with Hecke characters `ζ^λ` and minimal idempotents `p_λ`.

Most of the Hecke side has an owner on main that 2.3 does not cite: TypeAHeckeAlgebras §1.2 (split semisimplicity and Specht modules), §1.7 (characters) and §2.4 (the Jimbo representation of `H_n(q)` on tensor space, `TauCeti.TypeAHeckeAlgebra.jimbo`, and the weighted trace `TauCeti.KnotTheory.jimboWeightedTrace`). What nobody states is the bridge: that the Jimbo action is the braiding of the supplied `U_z(sl_N)`-module `V^(⊗n)`, that it generates the commutant, and that `p_λ V^(⊗n) ≅ V_λ` compatibly with braiding and twist.

The smallest change: remove "and the cabling projection" from what GenericQuantumGroupTensorCategories supplies; add TypeAHeckeAlgebras §§1.2, 1.7, 2.4 to the Needs line and the ownership section for the Hecke algebra, its characters and its action on tensor space; and state the bridge (quantum Schur–Weyl for `V^(⊗n)` and the cabling–projection rule, Lin–Zheng §3 Lemma 3.3 and §4 (4.6)–(4.11)) as an owned target of 2.3 with its convention comparison between the Jimbo `R`-matrix and the supplied braiding.

## C01 — The principal evaluation is attributed to MacdonaldPolynomials, which hands it to DoubleAffineHeckeAlgebras §3.2

The Conventions (lines 19–20) say "MacdonaldPolynomials supplies the stable monic P basis and principal evaluations", and 1.2 needs the "supplied principal evaluation" without a section. At its open head MacdonaldPolynomials says in its ownership paragraph that the closed principal evaluation and the hook norm products are owned downstream; the formula for `P_λ(1,t,…,t^(N−1))` and the Hall norm `H_λ` are DoubleAffineHeckeAlgebras §3.2. The Needs lines of 1.1 and 1.2 cite that roadmap's §§1.1–1.2, 2.2, 3.1 only. Write "DoubleAffineHeckeAlgebras §3.2 supplies the principal evaluation and the stable Hall norm" and add §3.2 to the Needs line of 1.2 (the denominator of `JD` and the vector `v(u)` of 2.1 both use it).

## N01 — Provenance text in the README

"Authorship: **Jin-Cheng Guu, sol 6.1, and the textbooks/papers credited above**" (line 488), "The hard open suppliers are" (line 426) and "No theorem proof or full geometric implementation is claimed by the roadmap" (lines 423–424) describe how and when the text was produced; the pull-request description already carries this.

## N02 — Two library names are written without their namespace

`homfly_skein` and `TauCeti.KnotTheory.homflySpecialization` are cited in the Conventions next to `TauCeti.MarkovBraid.homfly`; the first is `TauCeti.MarkovBraid.homfly_skein`.

## N03 — The explicit formulas would carry computed Checks

The section "Checks and boundaries" names what to test but computes nothing. Three values that separate right from wrong conventions: for `N = 2`, `λ = (1)`, `(r,s) = (2,3)` the closed formula of 2.3 gives `RT_red = Q + Q³ − Q⁴`; for the one-step cable `(m,n) = (1,0)`, `λ = (1)` the exponents are `A = B = −1`, which is `ev_H(s_(1)) = (vs)⁻¹ ev_E(s_(1))`; and the unknot identities of R01 for the tableau sum.

## Previous findings

- R01 (no link named, owners uncited) — repaired: 2.3 now reads "Define Cab_(m,n)(K) as the GeometricTopology §4.11 satellite with primitive pattern mλ₀+nM in its marked solid torus", compares with `TauCeti.torusKnot m n h`, and separates Morton–Samuelson's framed longitude from Samuelson's zero-framed one.
- R02 (quantum-group comparison unstated and unowned) — repaired as a statement: the closed formula and "JD_(r,s)(b;Q,Q)=Q^δ RT_red(T(r,s),V_λ;Q^(−1/2))" are targets with Lin–Zheng locators; one input of its proof is still misattributed (R03 above).
- R03 (`J_λ` and the spherical subalgebra said to be supplied) — repaired: 1.1 defines `e` and `eH_Ne` from the supplier's symmetrizer with `W_N(t) ≠ 0`; 1.2 defines `J_λ = h_λ P_λ` and owns its integrality (Knop, Theorems 6.1–6.2).
- R04 (locators into statements quoted without proof) — repaired: Schiffmann–Vasserot (both), Feigin–Tsymbaliuk, Neguț, Haiman (both), Cherednik 1406.3959 and Cherednik–Danilenko 1408.4348 are cited at the statements that prove each input.
- R05 (`primitive_completion` is a Mathlib lemma) — repaired: the declaration is gone and 1.1 consumes `IsCoprime.exists_SL2_col`.
- C01, C02, C03, C04, N03 — repaired. C05 — repaired (the sentence is gone from the description). N01 — partly (N01 above). N02 — largely repaired: a headline section and explicit formulas now exist.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Headline 4 / 3.2 tableau sum | `(q,t,u)=(3,5,7)`, `(n,m)=(1,1),(2,1),(2,3),(3,1),(3,2),(3,4),(4,1)`; both labellings; `u`-factor both ways | standard: `18`, then `0` for all `n≥2`; reversed: `T(2,1)/T(1,1)=321/5` (not monomial); reversed with `1−u/χ`: `−q`, `q²`, `−1/q` | false as displayed | R01 |
| Headline 3 (Samuelson 5.8) | Theorem 4.9, Remark 5.2, Definition 5.7 read | sign module at `t=−q²` equals `P(q,t_c=1)`; Jones is `P(q,t_c=−q²)=J(q,t=1)` | false under one reading | R02 |
| 2.3 closed RT formula | `N=2`, `λ=(1)`, `(r,s)=(2,3)`; exponent recomputed from twists | `c`: `s_(2)−s_(11)`; sum gives `Q+Q³−Q⁴`; exponent `srκ_λ/2+Ns(r−1)\|λ\|/2−sκ_μ/2r`, the `\|λ\|²/N` terms cancel | agrees with Lin–Zheng (5.1) at `t=Q`, `ν=Q^N` | none |
| 2.3 route of the RT formula | supplier §§1.1–1.2 read; search for Hecke action and idempotents | supplier: 0 mentions of Hecke or cabling; TypeAHeckeAlgebras §§1.2, 1.7, 2.4 on main hold them | input misattributed | R03 |
| Headline 1, `δ` | trefoil, `A₁`, `b=ω₁` | `RT_red=Q(1+Q²−Q³)`; a monomial multiple of a polynomial with constant term 1, so `δ` is well defined once both sides are nonzero | consistent | none |
| Headline 2 / 2.3 exponents `A`, `B` | operator factor from (7.7), (7.11); `ev` ratio per box; `(m,n)=(1,0)`, `λ=(1)` | per box `v·s^(a+l+1−a′−l′)`, product `(vs)^\|μ\|`; `A=Σn_i d_i−D`, `B=Σ(1−m_i)d_i−D`; unknot `A=B=−1` | README right, source's printed `v s^(−\|λ\|)` wrong | none |
| 2.3 normalization `𝒩_(x,y)` | `f ↦ x^i y^j f` | `a ↦ a+i`, `b ↦ b+j`, output unchanged; undefined at `f=0`, excluded in the text | invariant under monomials | none |
| 2.3 framed longitude | `λ_fr=λ₀+fM` | `mλ_fr+nM=mλ₀+(n+mf)M` | true | none |
| 2.2 commutator | `det(x,y)=0`, `y=−x` | coefficient `s⁰−s⁰=0`; value of `P_0` irrelevant | consistent with Morton–Samuelson Theorem 1 | none |
| 1.1 symmetrizer | `T_i²=(t−1)T_i+t`; sum over `w` split by length | `T_i·ΣT_w=t·ΣT_w`; `e²=W⁻¹Σt^ℓ(w)e=e`; `v⁻¹T_i` has roots `v,−v⁻¹` | true; `W_N(t)≠0` stated | none |
| 1.1 column conversion | `M·[[0,1],[−1,0]]` | new columns `(−col₂, col₁)` | first column becomes second | none |
| `same_column_stabilizer` | `M=[[2,1],[3,2]]`, `N=[[2,3],[3,5]]` by `decide`; general case | `z=1`; in general `a(d′−d)=c(b′−b)`, `gcd(a,c)=1` gives `z` | true; not closed by `simp`, `decide`, `omega` | none |
| `stable_specializations_unique` | `t=1`, `f=X`, `g=1` | all evaluations agree, `f≠g`: injectivity hypothesis needed | true; not closed by one tactic | none |
| 1.2 `h_λ`, `h′_λ`, `J_λ` | `λ=(1)` | `h=1−t`, `h′=1−q`; Knop 6.1 expands `J_λ` integrally in the basis 6.2 identifies with Hall–Littlewood | matches the text's account | none |
| Conventions: principal evaluation | both suppliers at their heads | MacdonaldPolynomials disclaims it; DoubleAffineHeckeAlgebras §3.2 states it | wrong pointer | C01 |
| 3.1 classical flag statement | Neguț Conjecture 3.3, Theorem 3.9, §3.10 read | 3.9 begins by assuming 3.3; §3.10 adopts the complexes as definition | README's conditional wording right | none |
| Samuelson conventions (2.3) | Remark 4.3; `n=1,2` | unknot `1`, `−(q²+q⁻²)`; `q_Cher^(1/2)=q_Sam²`, `t_Cher^(1/2)=t_Sam`, `b=n−1` | as stated | none |

Downstream use: headline 1 (reduced DAHA evaluation at `k=1` equals reduced RT invariant of `T(r,s)`), 7 clauses: torus knot → `TauCeti.torusKnot`, GeometricTopology §4.11; `V_λ`, twist, quantum dimension → GenericQuantumGroupTensorCategories §§1.1–1.2; RT evaluation and closure → DiagrammaticCoherence §§7–8; `JD_(r,s)` → 1.1–1.2 over DoubleAffineHeckeAlgebras §§1.1–1.2, 2.2, 3.1; evaluation denominator → DoubleAffineHeckeAlgebras §3.2 (C01); closed RT formula → 2.3; cabling projection → no provider (R03).
Downstream use: headline 4 (tableau formula), 5 clauses: geometric action → 3.1; matrix coefficient and `Λ(u)` → 3.2; stable evaluation → 2.1; tableau labelling → no provider (R01); `u`-factor → displayed, false (R01).

- Source locators checked against the text: about 60 in 14 sources (Gorsky–Neguț, Morton–Samuelson, Samuelson, Cherednik 1111.6195 and 1406.3959, Cherednik–Danilenko 1408.4348 and 1509.08351, Lin–Zheng, Knop, Schiffmann–Vasserot twice, Feigin–Tsymbaliuk, Neguț, Haiman twice by statement number only).
- Library declarations opened at the pin: `IsCoprime.exists_SL2_col` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`), `TauCeti.torusKnot` (`TauCeti/KnotTheory/TorusKnot.lean`), `TauCeti.MarkovBraid.homfly`, `TauCeti.MarkovBraid.homfly_skein` (`TauCeti/KnotTheory/Homfly/Existence.lean`), `TauCeti.KnotTheory.homflySpecialization` (`TauCeti/KnotTheory/Homfly/Specialization.lean`).
- Cross-roadmap citations resolved: DoubleAffineHeckeAlgebras §§1.1, 1.2, 2.2, 3.1, 3.2; GenericQuantumGroupTensorCategories §§1.1, 1.2; MacdonaldPolynomials §1.2 and ownership; TensorProductAlgebrasAndKnotHomology Layers 8–9 (open heads); SchurWeyl §§7.5–7.9, DiagrammaticCoherence §§7–8, GeometricTopology §§4.6, 4.8.1, 4.11, SchemeAndStackFoundations §4.14, TypeAHeckeAlgebras §§1.2, 1.7, 2.4 (main).
- Dependency check: `depcheck: 48 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else; no `set_option`, no sorried data; `#check @name` on both theorems, no section variables, nothing lost. No headline is statable at the pins (no DAHA, Macdonald or ribbon-category carrier in the pinned Tau Ceti) and the docstring names all four. No change outside the folder.
- Description: pins (Tau Ceti `2fd255d`, Mathlib `1b1ccf4`, Lean 4.36.0-rc2), head and file list agree with the repository; no sentence contradicted by the head.
- Overlap check: read MacdonaldPolynomials, DoubleAffineHeckeAlgebras, TanglesLongKnotsAndSatellites (layers and scope headings), GeometricTopology, DiagrammaticCoherence; torus knots, satellites and HOMFLY are GeometricTopology's (cited); the principal evaluation is DoubleAffineHeckeAlgebras §3.2 (C01); the spherical subalgebra, `J_λ(q,t)`, the torus skein algebra, the elliptic Hall comparison and the Hilbert-scheme action are stated nowhere else (owner: this roadmap).
- Source independence: about 24 passages compared with 12 sources, none shared; largest share Gorsky–Neguț, about 20 of about 95 locators; contents compared with Gorsky–Neguț (§§2–6): 1.1, 2.1 and Layer 3 draw on its §2.4, §3 and §4, while 1.2, 2.2, 2.3 have no counterpart there and its §§5–6 are excluded; the order is forced by the Needs lines of 2.1 and 3.1: independent.
- Research link: The headlines are Cherednik's DAHA–Jones construction (2011, 2014), its stabilization and tableau formula by Gorsky–Neguț (2013), the skein and cabling comparisons of Morton–Samuelson (2014) and Samuelson (2014), and the Lin–Zheng torus formula (2006); rests on the README's references and the texts read.

## Not verifiable

- The printed layout of the fractions in Gorsky–Neguț (1), (35), (37), (41) could not be rendered; they were read from the text layer, and for R01 each ambiguous placement was tried.
- Stevan (5.4), Okounkov–Pandharipande Theorem 4 and the two Haiman texts were located by number only; their statements were not compared in detail.
- The description's external elaboration receipt and its hashes refer to records outside the repository.

## Source issues

- **Misprint** in Morton–Samuelson (arXiv:1410.0859v2) at the proof of (7.10), printed p. 36: the source says the Hall evaluation of `s_λ` is `v s^(−|λ|)` times the skein evaluation; it should be `(vs)^(|λ|)` times it, as its own preceding line gives; affects nothing.
- **Error** in Gorsky–Neguț (arXiv:1304.3328v3) at Theorem 1.1, formula (1), printed p. 2 (and (39), (41), printed p. 15): the source says the summand has the factor `(1 − uχ_i)` over standard tableaux; it should carry the labelling of §4.4 and, by the unknot and `T(2,3) = T(3,2)` tests, `(1 − u/χ_i)`; affects a stated result.

## For the human reviewers

- **Licence.** `TauCetiRoadmap/DAHAQuantumInvariants/README.md` line 488 credits "sol 6.1" as an author beside a person; the description says no local Lean was run. Whether that credit stays in the folder is yours to decide.
