# Review of MacdonaldParkingFunctions (pull request #5348 at 3abbc3d)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings, both P2, neither about a false theorem. The four findings of the previous review are repaired, and the recomputed n=3 values confirm the creation order and touch direction now fixed in the Conventions. What remains: the integral form `J_μ=c_μP_μ` is defined here although DAHAQuantumInvariants §1.2 on main defines the same object and declares it owned there; and every plethystic substitution treats q, t, z as line elements of `ℚ(q,t)[z^{±1}]`, while the cited plethysm sections apply only to a coefficient ring that already is a special λ-ring, a structure nothing gives `ℚ(q,t)`. There are three small corrections and two format notes; the Garsia–Haiman–Tesler and Macdonald locators could not be read, and a licence and a credit question are left to the human reviewers.

## R01 (P2) — The integral form `J_μ=c_μP_μ` is defined again here; DAHAQuantumInvariants §1.2 on main defines the same object and owns it

Two roadmaps would each introduce `J_μ`, and an implementer of either cannot tell which declaration the other means. The Conventions (lines 36–37) say "Define the rational-field integral normalization J_μ=c_μ(q,t)P_μ, where c_μ=∏_(s∈μ)(1−q^a(s)t^(l(s)+1))". DAHAQuantumInvariants §1.2 on main (its README, lines 131–134) has "Define the q,t integral Macdonald form J_λ(q,t)=h_λ(q,t)P_λ(q,t), h_λ=∏_(x∈λ)(1−q^a(x)t^(l(x)+1))" followed by "This is owned here", and its Conventions say that neither MacdonaldPolynomials nor DoubleAffineHeckeAlgebras owns the J form. The two hook products are the same; this README's foundations paragraph (lines 31–32) meanwhile says DAHAQuantumInvariants "is not an input to this theorem".

Smallest change: replace the definition by a citation, for instance "`J_μ` is the integral form of DAHAQuantumInvariants §1.2 (its `h_μ` is `c_μ`); only the definition and `c_μ≠0` are used here, not the integrality proved there", add that row to the foundations table, and narrow the sentence on lines 31–32 to the knot and geometric-operator comparisons. DAHAQuantumInvariants is on main and consumes nothing from this roadmap, so the edge is downward. Its §3.2 also speaks of a modified-Macdonald adapter without defining one; a clause saying that the basis `Htilde_μ` is owned here would settle that side as well.

## R02 (P2) — The plethystic substitutions need q, t and z to be line elements of the coefficient ring, and no cited section gives `ℚ(q,t)` that structure

`Htilde_μ`, `B_r^CM`, `C_r^CM`, `D₁`, `D₁*` and `barω` are all defined by brackets such as `F[X/(1−t⁻¹)]` and `F[X+(q⁻¹−1)/z]` (lines 39, 58, 169, 268–269), and the foundations table (line 17) gives SymmetricFunctions §§4.3–4.5 as their owner. Those sections define `f[g]` for f in Λ over A when A is a special λ-ring, with the coefficients of f passing through the bracket; §4.2 builds such a structure on monoid algebras `MonoidAlgebra A N` and on Λ over A, and §4.4 treats `X/(1−q)` only for `A=ℤ[q]` with values in `ℤ⟦q⟧`. Neither those sections, nor SchemeKTheoryOperations §6.2 on which they rest, nor MacdonaldPolynomials, nor this README equips the field `F=ℚ(q,t)`, or `F[z^{±1}]`, with the λ-structure in which `ψⁿ(q)=qⁿ`, `ψⁿ(t)=tⁿ`, `ψⁿ(z)=zⁿ`. The reading matters: with q, t as line elements `p_2[X/(1−t⁻¹)]=p_2/(1−t⁻²)`, with scalars passing through it is `p_2/(1−t⁻¹)`; the README's own Check `C₁^CM C₂^CM(1)=u²s_(2,1)+u³s_(3)` holds with `p_2 ↦ p_2+(q⁻²−1)z⁻²` (recomputed at q=2 and q=5/3) and fails with `(q⁻¹−1)z⁻²`.

Smallest change, either of two. Add to the Conventions one target: `F` and `F[z^{±1}]` carry the special λ-ring structure whose Adams operations fix ℚ and raise q, t, z to the n-th power (they are commuting injective ring endomorphisms of a ℚ-algebra; state and prove specialness), after which SymmetricFunctions §§4.3–4.5 apply as cited. Or say that every bracket in this roadmap is the F-algebra map of Λ_F defined on the power sums by the displayed rule (`p_k ↦ p_k/(1−t^(−k))`, `p_k ↦ p_k+(q^(−k)−1)z^(−k)`, `p_k ↦ −p_k`), using the rational power-sum presentation of SchurWeyl §7.5, and cite SymmetricFunctions only for `Exp` and the `h_n`, `e_n` identities. MacdonaldPolynomials §2.1 already takes the second route for `ω_(q,t)`.

## C01 — The `*Needs:*` line of §2.3 omits the supplier of "the supplied Macdonald eigenoperator"

§2.3 (lines 288–289) converts the finite Macdonald difference operator to a plethystic one "using the supplied Macdonald eigenoperator and hook normalization", but its `*Needs:*` (lines 302–303) lists only §§2.1, 2.2, the modified basis and DoubleAffineHeckeAlgebras §3.2. The operator and its joint eigenvalues are MacdonaldPolynomials §§1.1–1.2 (read on main: the `D_N^r`, their commutation, and the eigenfunction property of `P_λ`). Add that citation.

## C02 — The partial-path characteristic function has two homes

§1.2 opens (lines 111–112) with "Construct the characteristic functions of complete and partial paths from CM §3 and §4.2, with fixed initial labels for partial paths", and §2.1a (lines 207–208) then defines the restricted word sum `χ′_σ` of (4.3) again. Since §2.1a now owns the partial-path statements, §1.2 would read correctly with "complete paths" only, or §2.1a could say that it takes `χ′_σ` from §1.2 and adds the normalisation (4.5).

## C03 — The description says the Haiman comparison "remains in scope", and the README places it outside

The description has "The separate Haiman geometric comparison remains in scope." At this head the README treats it as a boundary: "None of these geometric targets is a prerequisite for Layers1–3", the reference list marks the first Haiman paper "geometric boundary only", and no layer states a geometric target. Text that would be right: "The Haiman geometric comparison is described as a boundary and is not a target of this roadmap." The description's remaining sentences agree with the head (four sorried theorems, the descent `ℚ(q,t)→ℚ(q,v)`, `DyckWord`, the n=3 checks).

## N01 — Missing spaces in locators and prose

"Hypothesis3.12", "Hypothesis6.2", "Corollaries5.7–5.9", "Conjecture3.1.2", "Layers1–3", "kills1", "degree0", "degree2", "degree1", "value on1".

## N02 — `e₁` in §2.3 stands for multiplication by `e_1[X]` beside the vertex idempotent `e₀`

In "`(d_+^*−d_+)e₁=(q−1)(t−1)y₁` on V₀" (line 252) a reader of `Atilde e₀` two lines above may take `e₁` for the idempotent of vertex 1; "applied to the symmetric function `e_1`" would remove the doubt. The docstring of `parkingPolynomial` in `Suggested.lean` would also be clearer if it said what is summed.

## Verified sound

Earlier findings at this head: R01 (order of `C_α`, definition of `D_α`) repaired, lines 67–75 and the n=3 Check, lines 342–349; R02 (Theorem 4.4, Corollary 4.6 unowned) repaired by §2.1a, lines 205–228, and the Sources line of §1.2; R03 (transpose symmetry) repaired, lines 45–50 and the `*Needs:*` of Layer 3; R04 repaired, `parkingPolynomial_qt_symm`; C01–C04 and N02 applied; N01 applied except the credit line (see the human reviewers); N03 partly (N01 above).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 area sequence, attack pairs, word condition (CM §2.2, pp. 4–5) | README vs Lean vs CM line 165–174; n=0; m=0 | same two ordered pair types and `w_j>w_j'`; n=0 sum 1; m=0, n=1 sum 0 | agree | none |
| 1.1 touch composition | n=3 all five paths | (0,0,1)→(1,2); (0,1,0)→(2,1); (0,1,1),(0,1,2)→(3); (0,0,0)→(1,1,1) | agrees with CM p. 5 | none |
| `parkingPolynomial_one`, `_two` | n=1, m=3; n=2, m=3 | `x0+x1+x2`; `m_2+(1+q+t)m_11` | match Lean | none |
| `parkingPolynomial_isSymmetric` | (n,m)=(3,3),(4,4),(5,3),(6,2) | every coefficient equal under sorting the monomial | true | none |
| `parkingPolynomial_qt_symm` | same four, and (0,2),(1,0) | 49, 494, 504, 189 terms, each invariant under q↔t | true | none |
| 1.2 two-letter recurrence with `q^(b−a−1)` | CM proof, lines 410–421 | text counts b−a−1 intermediate pairs; display has `(q−1)x₁x₂` only | README right | source issue |
| 1.2 corner identity (3.6) | words with `w_i>w_j`, `w_i≤w_j` | right side `(q·wt−1+q−q·wt)/(q−1)=1`; `(q·wt−1+1−wt)/(q−1)=wt` | holds | none |
| 1.2 super-alphabet inputs | HHL Prop. 4.2 (p. 9), Lemma 5.1 (pp. 11–12); HHLRU Prop. 2.4.2, Cor. 2.4.3 | superization of a quasisymmetric expansion; involution flips the last `u` attacking `v`, `p+inv` unchanged | supported | none |
| 2.1 `Δ`, `Δ*` numerators at u=v | `(q−1)uP+(u−qu)P` | 0 for both | divisible | none |
| 2.1 grading G=2D+k | `d_+`, `d_-`, `y_i`, `T_i` | +1 (k+1, D); +1 (k−1, D+1); +2; 0 | agree | none |
| 2.1 creation matrix at q=1 | `B_1(1)`, `B_2(1)` at q=1 | `−p_1=−e_1`; `(p_1²−p_2)/2=e_2` | signed identity | none |
| 2.1 `B₀C_m=qC_mB₀` only for m>0 | m=0,1,2 on 1, q=2 and 5/3 | m=0 fails; m=1,2 hold | agrees with HMZ Prop. 3.5 | none |
| 2.1 relations at vertices | CM Def. 5.1, Lemma 5.5 | `T_i d_-=d_-T_i` needs i≤k−2; `y_i d_-=d_-y_i` for i≤k−1 | agree | none |
| 2.1a (4.3), (4.5), (4.6), Prop. 4.8, Thm 4.4, Cor. 4.6 | CM lines 717–755, 794–797, 655–668 | normalisation `(q−1)^|π|χ′_σ[X/(q−1)]/(y₁⋯y_k)`; swap by `Δ_(z_m,z_(m+1))`; word applied rightmost first; corner `(q−1)⁻¹[d_-,d_+]` | README matches | C02 |
| 2.2 recursion (4.17), Thm 4.11 (pp. 24–25) | sizes | `|αβ|=|aα|−1`; `N_∅=1`, `N_(1,α)=d_+N_α` | terminates | none |
| 2.3 `(d_+^*−d_+)` on `e_1` | k=0 | `X+t(q−1)y₁−X−(q−1)y₁=(q−1)(t−1)y₁`; on 1: 0 | README right | N02, source issue |
| 2.3 left submodule J stable under the swap | `(d_+^*)^m e₀` mod J | `(d_+^*)²e₀≡d_+^*d_+e₀≡d_+²e₀`; swapped generator ≡ 0 | holds | none |
| 2.3 `N=nabla_CM∘barω`, `N(y^α)=q^(|α|−k)N_α` | `barω B_r barω` | `−q^(r−1)C_r`, so `C_α(1)=barω((−1)^k q^(|α|−k)B_α(1))` | agrees with CM Thm 7.4, 7.5 | none |
| 2.3 commutations | degree 0 | `nabla_CM e₁(1)=−e₁=D₁nabla_CM(1)`; `nabla_CM D₁*(1)=−e₁=−e₁nabla_CM(1)`; `barωD₁=D₁*barω` by substitution | agree with CM p. 38 | none |
| 2.3 one-row coefficient | μ=(2), (1,1) | products `1+qu`, `t+u`; `K_((2),μ)=1, t=t^n(μ)`; `[s_(n)]Htilde_μ=1` | consistent | locator not readable |
| Layer 3 compositional identity | n=3, all four α, q=2,t=3 and q=5/3,t=7 | `C₁C₂(1)=u²s_21+u³s_3`, `C₂C₁(1)=u s_21+u²s_3`; nabla gives `t s_21+qt s_111`, `qt s_21+q²t s_111`, `D_(3)`, `D_(1,1,1)` | true; reversed order false for (1,2), (2,1) | none |
| Layer 3 `Σ_α C_α(1)` | n=3 | `−s_111=(−1)³e_3` | agrees with HMZ Prop. 5.2 | none |
| Layer 3 sign remark on CM (2.2) | n=1 | `nabla_CM C₁(1)=h₁`; (2.2) gives `−h₁` | README right | source issue |
| Conventions `J_μ` | DAHAQuantumInvariants §1.2 | same hook product | duplicated | R01 |
| Conventions brackets | `p_2[X/(1−t⁻¹)]` | `p_2/(1−t⁻²)` vs `p_2/(1−t⁻¹)` | structure unowned | R02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Foundations | RepresentationTheory/SchurWeyl §7.5 | yes, main | yes: `Λ_R`, Schur, e/h/p, Hall form, ω, Pieri | |
| Foundations | SymmetricFunctions §§1.1, 1.4 | yes, main | yes | |
| Foundations | SymmetricFunctions §§4.3–4.5 | yes, main | only for a special λ-ring A | R02 |
| Foundations | SymmetricFunctions §§5.1–5.3 | yes, main | yes: QSym, fundamental basis, Gessel | |
| Foundations | MacdonaldPolynomials §§1.2, 2.1–2.2 | yes, main | yes: stable P over `ℚ(q,t)`, `ω_(q,t)P_λ=Q_(λ')`, skew | |
| Foundations, Conventions, 2.3 | DoubleAffineHeckeAlgebras §3.2 | yes, main | yes: `ψ'`, `b_λ`, over `ℚ(q,v)`; descent now stated | |
| Conventions | MacdonaldPolynomials §2.1 | yes, main | yes | |
| 1.2 | SymmetricFunctions §§2.2, 5.1, 5.3 | yes, main | yes | |
| 1.2 | SchurWeyl §7.5 | yes, main | yes | |
| 2.3 | (MacdonaldPolynomials §§1.1–1.2, in prose only) | yes, main | yes | C01 |
| Foundations | DAHAQuantumInvariants (ownership sentence) | yes, main | owns `J_λ` too | R01 |
| Checks and boundaries | SchemeAndStackFoundations §4.14 | yes, main | yes; not consumed by Layers 1–3 | |

- Source locators read at the text: Carlsson–Mellit 31 (§§2.1–2.4, (2.1)–(2.5), Props 2.2–2.4, Remark 2.3, §3, (3.2)–(3.7), Props 3.2–3.7, Examples 3.8–3.9, (4.1)–(4.6), Thm 4.4, Cor 4.6, Prop 4.8, (4.17), Thm 4.11, Def 5.1, Thm 5.2, Lemmas 5.3–5.6, p. 30, (6.2)–(6.3), Thm 6.1, Prop 6.6, Remark 7.2, Thms 7.3–7.5, pp. 37–38); HMZ 5; HHL 3; HHLRU 3; Haiman 2001 3; Haiman 2002 14 located, 5 read; Gordon–Stafford 3.
- Library declarations opened: Mathlib `DyckWord`, `DyckWord.semilength`, `card_dyckWord_semilength_eq_catalan` (`Mathlib/Combinatorics/Enumerative/DyckWord.lean`); the pinned Tau Ceti has no Macdonald, modified-basis or parking declaration (citations in docstrings only).
- Cross-roadmap citations resolved on main: 12 (table above).
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. `Suggested.lean` elaborates with four `sorry` warnings only; the elaborated types match the README; none of `simp`, `rfl`, `simp [parkingPolynomial]` closes any of the four theorems.
- Downstream use: compositional shuffle `nabla_CM C_α^CM(1)=D_α`, 5 clauses: Λ over F → SchurWeyl §7.5; `nabla_CM` → Conventions (`Htilde_μ` from MacdonaldPolynomials §1.2, `J_μ` see R01); bracket `F[X+(q⁻¹−1)/z]` → no provider over `ℚ(q,t)` (R02); `C_α` → Conventions, lines 67–69; `D_α` → Conventions, lines 69–72, with §1.1.
- Downstream use: ordinary shuffle `nabla_0 e_n=Σ t^area q^dinv X^w`, 3 clauses: `nabla_0` → Conventions; `e_n` → SchurWeyl §7.5; parking sum → §1.1 and `parkingPolynomial`. Not statable in Lean at the pins (no modified basis); its X-symmetry and q,t-symmetry are stated.
- Overlap check: read MacdonaldPolynomials, DAHAQuantumInvariants, FiniteGelfandPairsAndZonalPolynomials, SymmetricFunctions, DoubleAffineHeckeAlgebras; shared object `J_μ`, owner DAHAQuantumInvariants §1.2 (R01); the modified basis, nabla, parking carriers and the shuffle theorems are owned here only (MacdonaldPolynomials and DAHAQuantumInvariants both place them outside themselves).
- Source independence: 12 passages compared with 6 sources (Carlsson–Mellit, HMZ, HHL, HHLRU, Haiman 2002, Gordon–Stafford), none shared; largest share Carlsson–Mellit, 51 of 88 source mentions; contents compared with Carlsson–Mellit: independent (§1.2 merges its §2.4 and §3; §2.1 merges the operator definitions of §4 with §5 and precedes §2.1a, which is its §§4.2–4.5; the order 2.1a → 2.2 → 2.3 → Layer 3 is forced by the `*Needs:*` lines). Garsia–Haiman–Tesler and Macdonald could not be read.
- Research link: The endpoint is the compositional shuffle theorem of Carlsson–Mellit (2018), conjectured by Haglund–Morse–Zabrocki (2012), refining the shuffle formula of Haglund–Haiman–Loehr–Remmel–Ulyanov (2005) for the diagonal coinvariant character of Haiman (2002); rests on the README and on Carlsson–Mellit §§1–2.

## Not verifiable

- Garsia–Haiman–Tesler, SLC B42m: (I.7)–(I.8), (1.8)–(1.10), (1.12), Propositions 1.4–1.5, Theorem 1.2, Theorem 2.1 (pp. 21–22), §4 and Theorem 4.2 (pp. 40–43). The sources service does not classify the journal's host, so the text was not read; the README's `D₁`, `D₁*` and the two commutations were checked against Carlsson–Mellit pp. 37–38 instead.
- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Ch. VI, p. 362, Example 2: no legal copy readable here; the formula as the README states it was checked for n=2 only.
- Haiman 2002, §5: the items were located at their numbers and the codimension counts read (lines 1295–1298); the README's account of the proofs was not compared step by step.

## Source issues

- **Misprint** in Carlsson–Mellit (arXiv:1508.06239v3) at equation (2.2), p. 6: the source says the compositional conjecture has a factor (−1)^n in front of ∇C_α(1); it should be without that factor, as in Theorem 7.5 under the paper's signed ∇ and C; affects nothing.
- **Misprint** in Carlsson–Mellit (arXiv:1508.06239v3) at the proof of Proposition 3.2, last display, p. 11: the source says the difference of the two sums is (q−1)x₁x₂ times the smaller sum; it should carry the further factor q^(b−a−1) counted in the preceding lines; affects nothing.
- **Misprint** in Carlsson–Mellit (arXiv:1508.06239v3) at Example 3.9, p. 15: the source says the path with transformed touch composition (1,2) gives D with index (2,1); it should be index (1,2), which is what ∇C₁C₂(1) equals; affects nothing.
- **Error** in Carlsson–Mellit (arXiv:1508.06239v3) at Theorem 7.3, p. 36: the source says the kernel is I·e₀ for the ideal I generated by the differences d₊*d₊^m − d₊^(m+1); it should be the left submodule of Ãe₀ they generate, since a two-sided ideal contains (d₊*−d₊)d₋d₊, which acts as (q−1)(t−1)y₁; affects a stated result.

## For the human reviewers

- Licence: Garsia–Haiman–Tesler is cited from the Séminaire Lotharingien de Combinatoire site (README line 442); the sources service does not classify that host, so its locators in §2.3 are unchecked.
- Not tested: Macdonald, Ch. VI, p. 362, Example 2 (README lines 289–297) could not be read; the one-row coefficient was checked by computation for n=2 only.
- Credit: the README's authorship paragraph (lines 470–472) names a drafting tool beside the author; whether that line stays is for the project to decide.
