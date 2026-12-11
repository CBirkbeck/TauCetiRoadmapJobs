# Review of MacdonaldParkingFunctions (pull request #5348 at d5b1661)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. Both findings of the previous review are repaired: `J_μ` is now taken from DAHAQuantumInvariants §1.2, and every plethystic bracket is an explicit F-algebra map on the power-sum generators of SchurWeyl §7.5, whose table of images was recomputed row by row and reproduces `Htilde_(1,1)=s_(2)+t s_(1,1)` and `nabla_0 e_2=s_(2)+(q+t)s_(1,1)`. There are two small corrections and one format note, none blocking, and one question for the author. The Garsia–Haiman–Tesler and Macdonald locators still could not be read; a licence, an untested locator and a credit question are left to the human reviewers.

## C01 — SymmetricFunctions §2.1 does not hold the complete/elementary identities it is cited for

The foundations table (line 18) gives "Complete/elementary identities and degreewise exponential | SymmetricFunctions §§2.1,4.3–4.5". On main §2.1 is the Hall adjoint `f^⊥`, the commutation of `h_m^⊥` with `h_n`, and Bernstein operators; a reader who looks there for `Exp[zX]=Σ z^m h_m` or `Exp[−zX]=Σ(−z)^m e_m` finds neither. The identities are in §1.4 (`Ω=Σ h_n`, `Ω·Σ(−1)ⁿe_n=1`) and §4.5 (`Ω[−X]=Σ(−1)ⁿe_n`, `Ω[tX]` in degree n is `h_n tⁿ`); with brackets defined on power sums they also follow from SchurWeyl §7.5's `ω(p_r)=(−1)^(r−1)p_r`, `ω(e_r)=h_r`. Replace §2.1 by §1.4 in that row (or keep §2.1 and say which adjoint identity is used).

## C02 — The nonvanishing of `c_μ` is said to be consumed from DAHAQuantumInvariants §1.2, which does not state it

The same table (line 19) has "only the definition and generic nonzero factor are consumed". DAHAQuantumInvariants §1.2 defines `h_λ=∏(1−q^a t^(l+1))` and proves integrality of `J_λ`; it speaks of nonzero generic denominators only for `h′_λ`, and it works over `ℂ(q,t)` "initially", while this roadmap uses `F=ℚ(q,t)`. Nothing is at risk (each factor `1−q^a t^(l+1)` has `l+1≥1`, so it is a nonzero element of F, and `J_μ=c_μP_μ` makes sense with the `P_μ` of MacdonaldPolynomials over F), but the sentence would be right as "only the definition is consumed, read over F; `c_μ≠0` in F is proved here".

## N01 — `z^{±1}` is written with TeX braces outside a code span

Lines 55 and 76 (`F[z^{±1}]`, `Λ_F[y₁,…,y_l,z^{±1}]`); `z^(±1)` or a code span would match the rest of the text. The `t`-only inversion in `J_μ[…;q,t⁻¹]` could also be named beside the joint inversion `q↦q⁻¹,t↦t⁻¹` of line 84, since the definition of `Htilde_μ` uses the former.

## Questions for the author

- The Conventions (lines 88–89) say that GHT Introduction (I.1) and §1 (1.8) spell out the power-sum reading of brackets, while §2.3 (lines 317–319) cites (1.8)–(1.10) for the formulas of `D₁` and `D₁*`. Is (1.8) the plethystic convention or the first of the operator formulas? The text of GHT could not be read here, so neither locator was checked; Carlsson–Mellit §2.1 (p. 3) was read and does state the same convention, and could be cited beside it.

## Previous findings

- R01 — repaired: "Use J_μ of DAHAQuantumInvariants §1.2; its h_μ is written c_μ here. Only J_μ=c_μP_μ and c_μ≠0 over F are consumed" (lines 41–43); table row line 19; ownership of `Htilde` stated, lines 35–37. See C02.
- R02 — repaired: "Every bracket here is the unique F-algebra map defined by its displayed images of these generators; coefficients of the outer symmetric function are fixed. No λ-ring structure on F or F[z^{±1}] is assumed" (lines 52–55), with the table of lines 57–66.
- Earlier small corrections and format notes: C01 applied (`*Needs:*` of §2.3 now cites MacdonaldPolynomials §§1.1–1.2); C02 applied (§1.2 keeps complete paths, §2.1a the partial ones); C03 applied (the description now calls the Haiman comparison a boundary); N01 applied (no glued locator remains); N02 applied (`(d_+^*−d_+)(e_1[X])`, and the docstring of `parkingPolynomial` says what is summed).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Bracket table, `X/(1−t⁻¹)` and `Htilde_μ` | μ=(1), (1,1) | `(1−t⁻¹)p_1 ↦ p_1=s_1`; `t(1−t⁻¹)(1−t⁻²)e_2 ↦ ½[(t+1)p_1²−(t−1)p_2]=s_2+t s_11`; with `p_2/(1−t⁻¹)` instead: `(t+1)e_2`, wrong | table right, excludes the scalar reading | none |
| Bracket table, `X+M/z`, `X−Mtilde/z` | k general | `p_k[M]=1−q^k−t^k+q^k t^k=(1−q^k)(1−t^k)`; same with inverses | match | none |
| Bracket table, `X−(q−1)/z`, `X+(q⁻¹−1)/z`, `X/(q−1)` | q=1; k=2; CM line 123, 139–140, 748 | q=1: `B_r F=[z^r]F·Exp[−zX]=(−1)^r e_r F`, as §2.1 uses; `p_2 ↦ p_2+(q⁻²−1)z⁻²` is the value the n=3 Check needs; CM example `p_1p_2[X/(1−q)]=p_1p_2/((1−q)(1−q²))` | match | none |
| `−X`, `zX`, `−zX`, `Exp` identities | degree 2 | `h_2 ↦ (p_1²−p_2)/2=e_2=(−1)²e_2`; `h_m[zX]=z^m h_m`; `h_m[−zX]=(−z)^m e_m` | match | C01 (pointer) |
| Inverse substitution and nonzero denominators | k≥1 | `p_k ↦ (1−t^(−k))p_k` inverts `p_k/(1−t^(−k))`; `1−t^(−k)`, `q^k−1` nonzero in F | match | none |
| `J_μ=c_μP_μ` against DAHAQuantumInvariants §1.2 | μ=(1,1) | cells give `(1−t²)(1−t)` on both sides; `c_μ≠0` since `l+1≥1` | same object | C02 |
| `nabla_0` with the repaired basis | n=2 | `e_2=(Htilde_(2)−Htilde_(1,1))/(q−t)`; `(q Htilde_(2)−t Htilde_(1,1))/(q−t)=s_2+(q+t)s_11`, the README's Check | consistent | none |
| §2.3 `(d_+^*−d_+)(e_1[X])` | k=0 | `X+t(q−1)y₁−(X+(q−1)y₁)=(q−1)(t−1)y₁`; on 1: 0 | sentence right | none |
| §1.2 opening, §2.1a | CM lines 717, 748 | (4.3) restricted sum and (4.5) normalisation are in §2.1a only | single home | none |
| docstring of `parkingPolynomial` | body of the definition | `C(q^wordDinv·t^area)·∏X(w i)` over `DyckArea` and `wordParking` | agrees | none |

The rows of the previous review for the untouched statements stand as in that review, of `3abbc3d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Foundations, Conventions | RepresentationTheory/SchurWeyl §7.5 | yes, main | yes: for `[Algebra ℚ R]`, `MvPolynomial ℕ R ≃ Λ_R` with `X r ↦ p_(r+1)`, generator extensionality, weighted grading | |
| Foundations | SymmetricFunctions §§2.1, 4.3–4.5 | yes, main | §4.5 yes (`Ω[−X]`, `Ω[tX]`); §2.1 no | C01 |
| Foundations, Conventions | DAHAQuantumInvariants §1.2 | yes, main | definition of `J_λ`, `h_λ` yes; `h_λ≠0` not stated | C02 |
| Foundations | DAHAQuantumInvariants §3.2 | yes, main | yes: it names a modified-Macdonald adapter and defines no basis | |
| 1.2 | SymmetricFunctions §§2.2, 5.1, 5.3 | yes, main | yes: §2.2 skew Schur `s_(λ/μ)` with its tableau and monomial expansions; §5.1 QSym and `ι : Λ → QSym`; §5.3 Gessel's expansion `ι(s_(λ/μ)) = Σ_T F_(comp(T))` | |
| 1.2 | SchurWeyl §7.5 | yes, main | yes: stable `Λ_R`, its Schur basis, and both Pieri rules in Λ (each recovered from the other under `ω`) | |
| 2.3 | MacdonaldPolynomials §§1.1–1.2 | yes, main | yes: `D_N^r`, commutation, joint eigenfunctions | |
| 2.3 | DoubleAffineHeckeAlgebras §3.2 | yes, main | yes (unchanged) | |

- Source locators read at the text in the changed passages: Carlsson–Mellit §2.1 (p. 3, lines 113–146), (4.1)–(4.3), (4.5), (6.2); GHT not readable.
- Supplier sections opened on main: SchurWeyl §7.5; SymmetricFunctions §§1.4, 2.1, 2.2, 4.5, 5.1, 5.3; DAHAQuantumInvariants Conventions, §§1.2, 3.2; MacdonaldPolynomials §§1.1–1.2.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. DAHAQuantumInvariants is on main and does not cite this roadmap. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else; only one docstring changed, no statement.
- Automatic checks: one form hit (N01); the bare `import Mathlib` is noted and not raised.
- Pull-request text read against the head: no sentence contradicted; the J citation, the bracket convention, the §2.3 dependency and the boundary status of the Haiman comparison are all stated.
- Overlap check: read MacdonaldPolynomials, DAHAQuantumInvariants, FiniteGelfandPairsAndZonalPolynomials, SymmetricFunctions, DoubleAffineHeckeAlgebras; shared object `J_μ`, owner DAHAQuantumInvariants §1.2, now cited; `Htilde_μ`, nabla, the parking carriers and the shuffle theorems are owned here only.
- Source independence: changed passages only: 4 passages (the bracket paragraph and table, the opening of §1.2, the `e_1[X]` sentence of §2.3, the docstring) compared with 1 source (Carlsson–Mellit §2.1, §4.2, §6), none shared; largest share Carlsson–Mellit, as in the previous review; no layer added, removed or reordered, so the contents were not compared again. GHT could not be read.
- Research link: The endpoint is the compositional shuffle theorem of Carlsson–Mellit (2018), conjectured by Haglund–Morse–Zabrocki (2012), refining the shuffle formula of Haglund–Haiman–Loehr–Remmel–Ulyanov (2005) for the diagonal coinvariant character of Haiman (2002); rests on the README and on Carlsson–Mellit §§1–2.

## Not verifiable

- Garsia–Haiman–Tesler, SLC B42m: the new locators (I.1) and (1.8) for the power-sum reading of brackets, and, as before, (I.7)–(I.8), (1.8)–(1.10), (1.12), Propositions 1.4–1.5, Theorems 1.2, 2.1 and 4.2. The sources service does not classify the journal's host; the convention was checked against Carlsson–Mellit §2.1 instead.
- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Ch. VI, p. 362, Example 2: no legal copy readable here (untouched by this change).

## Source issues

- none

## For the human reviewers

- Licence: Garsia–Haiman–Tesler is cited from the Séminaire Lotharingien de Combinatoire site (README, Sources and credits); the sources service does not classify that host, so its locators, including the new (I.1) and (1.8), are unchecked.
- Not tested: Macdonald, Ch. VI, p. 362, Example 2 (README lines 339–346) could not be read; the one-row coefficient was checked by computation for n=2 only.
- Credit: the README's authorship paragraph (end of Sources and credits) names a drafting tool beside the author; whether that line stays is for the project to decide.
