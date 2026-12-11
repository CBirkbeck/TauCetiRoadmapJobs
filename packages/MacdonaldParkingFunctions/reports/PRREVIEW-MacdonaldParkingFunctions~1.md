# Review of MacdonaldParkingFunctions (pull request #5348 at b76c168)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings, all P2. The headline identity `nabla_CM C_α^CM(1)=D_α` never says in which order the creation operators of a composition are applied, nor what `D_α` is, and the two orders give different symmetric functions already at α=(1,2); the theorem that expresses characteristic functions as words in `d_±` (Carlsson–Mellit Theorem 4.4 and Corollary 4.6) is used but owned by no section; the q,t-symmetry of Layer 3 rests on a transpose symmetry of the modified basis that nothing states; and that q,t-symmetry, which is statable on the file's own carrier, is absent from `Suggested.lean`. There are four small corrections and three format notes; the Garsia–Haiman–Tesler and Macdonald locators could not be read, and one licence question is left to the human reviewers.

## R01 (P2) — The headline identity does not fix the order of the creation operators in `C_α^CM`, and `D_α` is never defined; the two orders differ at α=(1,2)

Layer 3 states `nabla_CM C_α^CM(1)=D_α(X;q,t)` (line 241), but the README defines only the single operators `C_r^CM` (line 46) and uses `D_α` from §2.2 on without saying it is the sum of `t^area q^dinv X^w` over paths with touch composition α. An implementer has to choose between `C_α=C_(α_1)∘…∘C_(α_l)` (the last part applied to 1 first) and the reverse, and the theorem is true for one and false for the other. Haglund–Morse–Zabrocki warn that their B and C families are applied in opposite orders (p. 8, HMZ line 352).

Computed with the README's own definitions at n=3. The path with area sequence (0,0,1) has touch composition (1,2) and gives `D_(1,2)=t s_(2,1)+qt s_(1,1,1)`; the path (0,1,0) has touch composition (2,1) and gives `D_(2,1)=qt s_(2,1)+q²t s_(1,1,1)`. With u=q⁻¹, `C_1^CM C_2^CM(1)=u² s_(2,1)+u³ s_(3)` and `C_2^CM C_1^CM(1)=u s_(2,1)+u² s_(3)`; applying `nabla_CM` (checked at q=2, t=3 in the modified basis of degree 3) sends the first to `D_(1,2)` and the second to `D_(2,1)`. So the convention that makes the theorem true is `C_α=C_(α_1)⋯C_(α_l)` with touch parts read from the lower left; the reverse fails at α=(1,2). The n=2 Check of lines 262–264 cannot see this, since (1,1) and (2) are palindromes.

Smallest change: in Layer 3 (or Conventions) add one sentence defining `C_α^CM=C_(α_1)^CM∘⋯∘C_(α_l)^CM` and one defining `D_α` as the sum over Dyck paths with touch composition α, read from the lower left, of `t^area Σ_w q^dinv X^w`; and add the pair `D_(1,2)`, `D_(2,1)` above as a Check, which separates the two orders.

## R02 (P2) — The theorem that turns a characteristic function into a word in `d_+`, `d_-` is used by §2.2 but no section states it, and where it is cited it precedes the operators

§2.2 proves `D_α=d_-^k N_α` (line 185). That step is Carlsson–Mellit Theorem 4.4 (`χ(π)=d_(ε_1)⋯d_(ε_2n)(1)`, equivalently `χ_(k+1)(Eπ)=d_+χ_k(π)` and `χ_(k−1)(Nπ)=d_-χ_k(π)`, their (4.6)) together with Corollary 4.6 for `χ(π,0)` and the swapping Proposition 4.8; it occupies their §§4.2–4.5 and is the main work of that part. In the README it appears only as "the partial-path proof leading to it" (line 187–188) and in the Sources line of §1.2 (line 135). §1.2 cannot own it: its `*Needs:*` is §1.1 only, while the statement needs `d_±` of §2.1, and §2.1 in turn needs §1.2. An implementer of §2.2 therefore has no target to cite, and one of §1.2 is sent to operators that do not exist yet.

Smallest change: state the theorem as a target of its own after the operators (at the end of §2.1 or the start of §2.2): the normalised partial characteristic function `χ_k(π)∈V_k` of (4.5), the two intertwining identities (4.6) with the label-swap rule of Proposition 4.8, and the corner rule of Corollary 4.6, with `*Needs:* §§1.2, 2.1`; and drop "Theorem 4.4 and Corollary 4.6" from the Sources line of §1.2.

## R03 (P2) — The q,t-symmetry of Layer 3 rests on a transpose symmetry of the modified basis that no target or supplier states

Layer 3 says to prove symmetry in q,t "using the modified-Macdonald transpose/parameter symmetry and e_n" (lines 255–256). That symmetry, `Htilde_μ[X;q,t]=Htilde_(μ')[X;t,q]`, is not among the Conventions (which only prove that the `Htilde_μ` form a basis), and neither supplier has it: MacdonaldPolynomials §2.1 gives `ω_(q,t)P_λ(q,t)=Q_(λ')(t,q)` for P and Q, and its ownership section puts the modified functions outside that roadmap; DoubleAffineHeckeAlgebras §3.2 gives `b_λ` as a hook product. Passing from these to the modified basis needs the integral-form duality with both hook normalisations and the plethystic change of alphabet, which is a statement with a proof, and Layer 3 has no `*Needs:*` line at all. (The identity itself is right in degree 2: `Htilde_(2)(q,t)=s_(2)+q s_(1,1)=Htilde_(1,1)(t,q)`.)

Smallest change: add to the Conventions, after the basis statement, the target `Htilde_μ[X;q,t]=Htilde_(μ')[X;t,q]` with `*Needs:* MacdonaldPolynomials §2.1, DoubleAffineHeckeAlgebras §3.2`, and give Layer 3 a `*Needs:*` line (§§2.2, 2.3, that target, and Haglund–Morse–Zabrocki Proposition 5.2).

## R04 (P2) — The q,t-symmetry of the parking polynomial is statable on the file's own carrier and is not in `Suggested.lean`

The file is the roadmap's acceptance test, yet none of its three theorems needs Layers 2–3: symmetry in the X variables is the elementary two-letter argument of §1.2, and the other two are values at n=1,2. The module docstring says the shuffle theorem needs carriers that are not at the pins, which is correct for `nabla_0 e_n` (a name search of the pinned Tau Ceti and Mathlib finds no Macdonald P or modified basis). But the consequence Layer 3 names, that the total parking sum is symmetric in q and t, needs no such carrier, and it is the one statement on `parkingPolynomial` that is only known through the shuffle theorem. It elaborates against the file as it stands (only the `sorry` warning):

```lean
theorem parkingPolynomial_qt_symm (n m : ℕ) :
    MvPolynomial.map (MvPolynomial.rename (Equiv.swap (0 : Fin 2) 1) :
      Coefficients →ₐ[ℤ] Coefficients).toRingHom (parkingPolynomial n m) =
      parkingPolynomial n m := by
  sorry
```

Smallest change: add this theorem (with a docstring citing Layer 3) and name it in §1.1's sentence on the native declarations.

## C01 — `parkingPolynomial_one` and `parkingPolynomial_two` compute two small values

They evaluate the definition at n=1 and n=2 (I recomputed both: `Σ X_i`, and `Σ X_i² + (1+q+t) Σ_(i<j) X_i X_j`, which agrees with the README's `D_(1,1)+D_(2)`), so as targets they ask an implementer for nothing beyond unfolding a finite sum; the n=2 value is already a README Check. If they are kept as sanity checks of the label and attack conventions, say so in their docstrings; the n=1 docstring's claim that it "detects the extra sign in CM v3 (2.2)" is about the operator side, which the theorem does not mention.

## C02 — The Pieri rule and Hall norm consumed from DoubleAffineHeckeAlgebras §3.2 live over `ℚ(q,v)` with `t=v²`, not over `F=ℚ(q,t)`

The foundations table and the `*Needs:*` of §2.3 cite that section as if it were stated over F. Its Conventions base-change the P-functions along `ℚ(q,t)→ℚ(q,v)`. The coefficients `ψ'_(λ/μ)` and `b_λ` lie in `ℚ(q,t)` and the base change is injective, so the formulas descend; one clause saying so in the foundations paragraph (line 23) would close the mismatch.

## C03 — The `*Needs:*` line of §2.3 omits §2.2, although the section's statement `N(y^α)=q^(|α|−k)N_α` is about the `N_α` of §2.2

Add §2.2 to line 231. (I checked the scalar: applying the antilinear N to the recursion for `y^α` with `d_+^*` reproduces (4.17) exactly when the factor is `q^(|α|−k)`.)

## C04 — §1.1 plans the North/East-word model of a Dyck path without naming Mathlib's `DyckWord`

"Prove the reconstruction bijection with North/East words" (line 60–61) reads as a new carrier. Mathlib has `DyckWord` in `Mathlib/Combinatorics/Enumerative/DyckWord.lean` (lists of `U`/`D` steps with the prefix condition, `semilength`, the Catalan count). Say that the bijection is from area sequences of length n to `DyckWord` of semilength n, so the adapter is the only new object.

## N01 — Process narrative in the README and the module docstring

"was checked in the supplied second-edition textbook" (line 228), the whole read-limits paragraph (lines 387–406: "in this follow-up", "no current OD/CI success is claimed for this draft"), the credit to a drafting tool and "does not mislabel its runtime model" (lines 408–410), and "No OD/CI success is claimed" in the Lean docstring describe how the text was produced, not the mathematics; the last also contradicts the description's statement that the build passed.

## N02 — Six declarations of `Suggested.lean` have no docstring

`Coefficients`, `ParkingPoly`, `q`, `t`, `area`, `wordDinv`.

## N03 — Missing spaces in locators

"Propositions3.4–3.5", "Proposition4.2 (p.9)", "Theorem5.2", "arXivmath/0409538v1" and the like, throughout §§1.2–2.3 and the references.

## Questions for the author

- §2.3 quotes Garsia–Haiman–Tesler Theorem 2.1 as "each homogeneous P of degree n>0 has P=D₁* A+e₁B" with denominators bounded by `M^(n−1)`, and cites (I.7)–(I.8), (1.10), Propositions 1.4–1.5 and Theorem 4.2. Is the sign and normalisation of their `D₁`, `D₁*` the one of Carlsson–Mellit p. 37 (`D_1=−d_-d_+^*`), or does the "signed conversion" also change these two operators? I could not read the paper (below).
- Macdonald, Ch. VI, p. 362, Example 2 is cited for "the final normalized Schur coefficient": which coefficient of which function is meant, and where in §2.3 is it used?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 area sequence, attacks, dinv, word condition (CM §2.2, pp. 4–5) | n=0,1,2; m=0; Lean vs README vs CM | CM p. 4 Dinv = README pairs = Lean `attack`; n=0 gives 1; m=0, n>0 gives 0 | agree | none |
| 1.1/Lean `parkingPolynomial` at n=2 | paths (0,0), (0,1) | `m_2+(1+q)m_11` and `t m_11`; total `m_2+(1+q+t)m_11 = s_2+(q+t)s_11` | matches Lean and the Check | C01 |
| 1.2 two-letter recurrence with `q^(b−a−1)` | k=2, R={(1,2)}; k=3, R full, (a,b)=(1,3) | k=2: `(q−1)x₁x₂`, exponent 0; k=3: `(q−1)q x₁x₂(x₁+x₂)`, exponent 1 | README right, CM p. 11 display lacks the factor | none (source issue) |
| 1.2 corner recursion (3.6), zero weight = parking condition | read at CM (3.4)–(3.7), p. 13–14 | new corners get weight 1; `D_α=Σ t^bounce χ(π,0)` | agree | none |
| 1.2 super-alphabet inputs | HHL Prop. 4.2 p. 9, Lemma 5.1 p. 11; HHLRU Prop. 2.4.2, Cor. 2.4.3 p. 6 | statements at the locators are the superization of Gessel expansions and the sign-reversing involution | supported | none |
| 2.1 `d_-` on `y_k^r`; grading G=2D+k | CM (4.2), Remark 4.3, p. 23 display | `−h_(r+1)[−X]`; `d_±`: +1, `y_i`: +2, `T_i`: 0 | agree | none |
| 2.1 creation matrix at q=1 | `B_r F` at q=1 | `(−1)^r e_r F`; matrix against `e_λ` is diagonal with signs | nonzero determinant | none |
| 2.1 `B₀C_m=qC_mB₀` only for m>0 | HMZ Prop. 3.5, p. 10 | hypothesis m+n>0; CM p. 35 uses m>0 | agree | none |
| 2.2 recursion (4.17), `D_α=d_-^k N_α` (CM Thm 4.11, pp. 24–25) | size of recursive inputs | `|αβ|=|aα|−1` | terminates; Theorem 4.4 unowned | R02 |
| 2.3 `(d_+^*−d_+)e₁` on V₀ | k=0 in (4.1), (6.2) | `e₁+(q−1)t y₁ − e₁−(q−1)y₁ = (q−1)(t−1)y₁`; on 1: 0 | README right; two-sided ideal would contain it via `e₁=d_-d_+` | none (source issue) |
| 2.3 `N(y^α)=q^(|α|−k)N_α` | N applied to Prop. 6.6 recursion | exponent `|α|+a−1−l(α)` both sides | agree with CM Thm 7.4(ii) | C03 |
| Layer 3 compositional identity | n=1; n=2 both α; n=3, α=(1,2),(2,1) | n=1: `h₁`; n=2: `s_2+q s_11`, `t s_11`; n=3: `t s_21+qt s_111`, `qt s_21+q²t s_111` | true for `C_(α_1)⋯C_(α_l)`, false reversed | R01 |
| Layer 3 `Σ_α C_α^HMZ(1)=e_n` | n=2 | `h₁²−(1−1/q)h₂−h₂/q=e₂` | agree with HMZ Prop. 5.2 | none |
| Layer 3 sign remark on CM (2.2) | n=1 | `nabla_CM C_1^CM(1)=h₁`; (2.2) would give `−h₁` | README right | none (source issue) |
| Conventions `F[−X]=(−1)^n ω` | `p_λ` | `(−1)^l(λ)` vs `(−1)^n(−1)^(n−l(λ))` | equal | none |
| Layer 3 q,t-symmetry | degree 2 | `Htilde_(2)(q,t)=Htilde_(1,1)(t,q)` | true, unowned | R03, R04 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Foundations | RepresentationTheory/SchurWeyl §7.5 | yes, main | yes: `Λ_R`, Schur, e/h/p, Hall form, ω | |
| Foundations | SymmetricFunctions §§1.1, 1.4 | yes, main | yes: monomial basis, completion | |
| Foundations | SymmetricFunctions §§4.3–4.5 | yes, main | yes: plethysm, monomial substitutions, `Ω[g]` | |
| Foundations | SymmetricFunctions §§5.1–5.3 | yes, main | yes: QSym, fundamental basis, Gessel | |
| Foundations | MacdonaldPolynomials §§1.2, 2.1–2.2 | yes, main | yes: stable P, Cauchy, `ω_(q,t)`, skew | over `ℚ(q,t)` |
| Foundations, 2.3 | DoubleAffineHeckeAlgebras §3.2 | yes, main | yes: Pieri `ψ'`, `b_λ` | over `ℚ(q,v)`, C02 |
| 1.2 | SymmetricFunctions §§2.2, 5.1, 5.3 | yes, main | yes: skew Schur, Gessel expansion | |
| 1.2 | SchurWeyl §7.5 | yes, main | yes: both Pieri rules in Λ | |
| Checks and boundaries | SchemeAndStackFoundations §4.14 | yes, main | yes: Hilbert/Quot for projective X over Noetherian S | not consumed by Layers 1–3 |

- Source locators read at the text: Carlsson–Mellit 27 (§2.2, §2.4, Props 2.2–2.4, Remark 2.3, (2.2), (3.2), (3.4), (3.6), Props 3.2–3.7, (4.1)–(4.2), Thm 4.4, Cor 4.6, (4.17), Thm 4.11, Def 5.1, Thm 5.2, Lemmas 5.3–5.6, p. 30, (6.2)–(6.3), Thm 6.1, Remark 7.2, Thms 7.3–7.5, p. 38); HMZ 4; HHL 3; HHLRU 3; Haiman 2001 3; Haiman 2002 6 read and 12 located; Gordon–Stafford 3.
- Library declarations opened: Mathlib `DyckWord` (`Mathlib/Combinatorics/Enumerative/DyckWord.lean`); name search for Macdonald functions in the pinned Tau Ceti and Mathlib (citations in comments only).
- Cross-roadmap citations resolved on main: 9 (table above); DAHAQuantumInvariants read for ownership.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of the file's declarations in a probe copy: three `sorry` warnings only; `#check` of the three theorems matches the README; none of `simp`, `rfl` closes any of them.
- Downstream use: compositional shuffle `nabla_CM C_α^CM(1)=D_α`, 5 clauses: Λ over F → SchurWeyl §7.5; `nabla_CM` → Conventions (modified basis, MacdonaldPolynomials §1.2); `C_r^CM` → Conventions, SymmetricFunctions §§4.3–4.5; `C_α` for a composition → no provider (R01); `D_α` → §1.1 statistics, sum not defined (R01).
- Downstream use: ordinary shuffle `nabla_0 e_n=Σ t^area q^dinv X^w`, 3 clauses: `nabla_0` → Conventions; `e_n` → SchurWeyl §7.5; parking sum → §1.1 and `parkingPolynomial`. Not statable in Lean at the pins (no modified basis); its q,t-symmetry is (R04).
- Overlap check: read MacdonaldPolynomials, DAHAQuantumInvariants, FiniteGelfandPairsAndZonalPolynomials; nothing shared (MacdonaldPolynomials leaves the modified functions outside itself; DAHAQuantumInvariants leaves parking and shuffle comparisons to a separate owner). No other roadmap on main or open states parking functions, the modified basis or nabla.
- Source independence: 12 passages compared with 4 sources (Carlsson–Mellit, HMZ, HHL, HHLRU), none shared; largest share Carlsson–Mellit, about 30 of 72 source mentions; contents compared with Carlsson–Mellit: independent (§1.2 merges its §2.4, §3 and §4.2; §2.1 merges §4 and §5 and precedes the recursion of its §4.6; the order of Layers 1–3 is forced by the `*Needs:*` lines). Garsia–Haiman–Tesler and Macdonald could not be read.
- Research link: The roadmap's endpoint is the compositional shuffle theorem of Carlsson–Mellit (2018), conjectured by Haglund–Morse–Zabrocki (2012), and the shuffle formula of Haglund–Haiman–Loehr–Remmel–Ulyanov (2005) for the diagonal coinvariant character computed by Haiman (2002); rests on the README and on Carlsson–Mellit §1.

## Not verifiable

- Garsia–Haiman–Tesler, SLC B42m: (I.7)–(I.8), (1.10), Propositions 1.4–1.5, Theorem 2.1 (pp. 21–22), Theorem 1.2, §4 (pp. 40–43), Theorem 4.2. The sources service refuses the journal's host as not an author's page, and a search by title resolves only to a paywalled page.
- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Ch. VI, p. 362, Example 2: no legal copy readable here.
- Haiman 2002, the twelve §5 items (Theorems 5.1, 5.6, 5.11, Corollaries 5.2, 5.7–5.9, Propositions 5.3–5.5, 5.10, Lemma 5.13, Proposition 3.3): located at their numbers; the README's descriptions of their proofs were not compared line by line.

## Source issues

- **Misprint** in Carlsson–Mellit (arXiv:1508.06239v3) at equation (2.2), p. 6: the source says the compositional conjecture carries a factor (−1)^n in front of ∇C_α(1); it should be without that factor, as in (1.2) and Theorem 7.5 under the paper's signed ∇ and C; affects nothing.
- **Misprint** in Carlsson–Mellit (arXiv:1508.06239v3) at the proof of Proposition 3.2, last display, p. 11: the source says the difference χ(R,k)−χ(R′,k) equals (q−1)x₁x₂ times the smaller function; it should carry the further factor q^(b−a−1) found in the line before; affects nothing.
- **Misprint** in Carlsson–Mellit (arXiv:1508.06239v3) at Example 3.9, p. 15: the source says the path with transformed touch composition (1,2) gives D with index (2,1); it should be index (1,2), matching ∇C₁C₂(1); affects nothing.
- **Error** in Carlsson–Mellit (arXiv:1508.06239v3) at Theorem 7.3, p. 36: the source says the kernel is I·e₀ for the ideal I generated by the differences d₊*d₊^m − d₊^(m+1); it should be the left ideal (left submodule of Ãe₀), since the two-sided ideal contains (d₊*−d₊)d₋d₊, which acts as (q−1)(t−1)y₁; affects a stated result.

## For the human reviewers

- Licence: Garsia–Haiman–Tesler is cited from the Séminaire Lotharingien de Combinatoire site (README line 359); the sources service could not classify that host, so the text was not read and its locators are unchecked.
- Not tested: the README says Macdonald Ch. VI, p. 362, Example 2 "was checked in the supplied textbook" (line 228); no legal copy was available to this review.
- Credit: the README's authorship paragraph (lines 408–410) names a drafting tool beside the author; whether that line stays is for the project to decide.
