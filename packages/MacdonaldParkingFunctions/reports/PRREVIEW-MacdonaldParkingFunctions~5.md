# Review of MacdonaldParkingFunctions (pull request #5348 at d1d1a5c)

**Verdict:** accepted

**Summary.** Accepted: no finding. The previous review had no finding either; its two small corrections and its format note are all applied, and the repairs are right: SymmetricFunctions §1.4 does hold the complete/elementary generating identities, DAHAQuantumInvariants §1.2 is now cited for the definition of `J_μ` only, and the nonvanishing of the hook factor is proved here by a correct argument. There is one format note, not blocking. The Garsia–Haiman–Tesler locators, including the two new printed pages, still could not be read; that, a licence question and a credit question are left to the human reviewers.

## N01 — After the inserted sentence, "It" in the Conventions no longer has a single antecedent

In the paragraph on extending the maps (lines 86–88), the new sentence on the t-only inversion now stands between "The coefficient inversion q↦q⁻¹,t↦t⁻¹ is a separate semilinear operation" and "It does not change the rule that a bracket fixes the outer F coefficients". The statement is true of both inversions, so nothing is wrong; "Neither changes the rule …" would say so.

## Previous findings

- R (none) — the previous review, of `d5b1661`, carried no finding.
- C01 — repaired: "Complete/elementary identities and degreewise exponential | SymmetricFunctions §§1.4,4.3–4.5" (line 18); §1.4 on main has `Ω=Σ h_n`, `Ω·Σ(−1)ⁿe_n=1`, `H(t)E(−t)=1`.
- C02 — repaired: "only the definition is consumed, read over F; the hook factor is proved nonzero here" (line 19); "Prove c_μ≠0 in F here: each factor 1−q^a t^(l+1) is nonzero because l+1≥1" (lines 43–45).
- N01 — repaired: `F[z^(±1)]` and `Λ_F[y₁,…,y_l,z^(±1)]` (lines 57, 78); "the t-only inversion in J_μ[⋯;q,t⁻¹] fixes q and is distinct from it" (line 87). See N01 above for the pronoun.
- Question on GHT (1.8) — answered in the text: "GHT §1 (1.8), printed p. 9, instead defines D_k and D_k*" (lines 93–94), consistent with §2.3's use of (1.8)–(1.10) for `D₁`, `D₁*`; the locator itself stays unread (below).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `c_μ≠0` in F (lines 43–45) | μ=(2), (1,1); a=0, l=0 | (2): `(1−qt)(1−t)`; (1,1): `(1−t²)(1−t)`; smallest factor `1−t`, monomial `q^a t^(l+1)≠1` as `l+1≥1` | nonzero in `ℚ(q,t)`; argument right | none |
| `J_μ=c_μP_μ` against DAHAQuantumInvariants §1.2 | supplier text on main | `J_λ=h_λP_λ`, `h_λ=∏(1−q^a t^(l+1))` on both sides | same object, definition only | none |
| t-only inversion in `Htilde_μ` (line 87) | μ=(2) | `J_(2)=½(1−t²)(1−q)p_2+½(1+q)(1−t)²p_1²`; t-only: `½(1−q)p_2+½(1+q)p_1²=s_2+q s_11`; joint inversion would give `s_2+q⁻¹s_11` | t-only is the right reading; the sentence separates them | none |
| `Exp[±zX]` identities cited to SymmetricFunctions §1.4 | degree 2 | §1.4 Check: `h_2=(p_1²+p_2)/2`, `e_2=(p_1²−p_2)/2`; `p_k↦−z^k p_k` sends `h_2` to `z²e_2=(−z)²e_2` | match | none |
| `F[z^(±1)]`, `Λ_F[y,z^(±1)]` | notation only | same rings as before | unchanged | none |
| docstring of `Suggested.lean` | the 14 declarations | no bracket or inversion occurs in any signature; only finite word sums | sentence true | none |

The rows of the previous review for the untouched statements stand as in that review, of `d5b1661`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Foundations, Conventions | SymmetricFunctions §§1.4, 4.3–4.5 | yes, main; §§1.4, 4.5 also at the head of the open revision of that roadmap | yes: §1.4 `Ω=Σh_n`, `Ω·Σ(−1)ⁿe_n=1`, power-sum closed forms; §4.5 `Ω[−X]`, `Ω[tX]` | C01 of the previous review repaired |
| Foundations, Conventions | DAHAQuantumInvariants §1.2 | yes, main; also at the head of its open revision | yes: `J_λ=h_λP_λ` and `h_λ`; nothing else is now attributed to it | C02 of the previous review repaired |

- Source locators read at the text: Carlsson–Mellit §2.1, printed p. 3 (CarlssonMellit lines 113–133): power-sum definition of brackets over `Q(q,t)`, the example with `X/(1−q)`, and `Htilde_μ=t^n(μ)J_μ[X/(1−t⁻¹);q,t⁻¹]` with t alone inverted. GHT not readable.
- Seeded sample (§§1.1, 1.2, 2.1, 2.1a, 2.2, 2.3): none of these sections is touched by the change; nothing to check again.
- Supplier sections opened on main: SymmetricFunctions §§1.4, 4.5; DAHAQuantumInvariants Conventions and §1.2.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else; only the module docstring changed, no statement.
- Automatic checks: every check passed; the bare `import Mathlib` is noted and not raised.
- Pull-request text read against the head: no sentence contradicted; the three repairs and the two GHT page locators are stated as the head has them.
- Overlap check: read MacdonaldPolynomials, DAHAQuantumInvariants, FiniteGelfandPairsAndZonalPolynomials, SymmetricFunctions, DoubleAffineHeckeAlgebras; shared object `J_μ`, owner DAHAQuantumInvariants §1.2, cited; `Htilde_μ`, nabla, the parking carriers and the shuffle theorems are owned here only.
- Source independence: changed passages only: 4 passages (the hook-factor sentences, the inversion sentence, the locator sentences of lines 91–94, the docstring) compared with 1 source (Carlsson–Mellit §2.1), none shared; largest share Carlsson–Mellit, as in the previous review; no layer added, removed or reordered, so the contents were not compared again. GHT could not be read.
- Research link: The endpoint is the compositional shuffle theorem of Carlsson–Mellit (2018), conjectured by Haglund–Morse–Zabrocki (2012), refining the shuffle formula of Haglund–Haiman–Loehr–Remmel–Ulyanov (2005) for the diagonal coinvariant character of Haiman (2002); rests on the README and on Carlsson–Mellit §§1–2.

## Not verifiable

- Garsia–Haiman–Tesler, SLC B42m: the new printed pages (pp. 1–2 for (I.1), p. 9 for (1.8)) and what (I.1) and (1.8) state, and, as before, (I.7)–(I.8), (1.10), (1.12), Propositions 1.4–1.5, Theorems 1.2, 2.1 and 4.2. The sources service does not classify the journal's host and finds otherwise only a paywalled copy; the bracket convention was checked against Carlsson–Mellit §2.1, which the README now cites beside it.
- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Ch. VI, p. 362, Example 2: no legal copy readable here (untouched by this change).

## Source issues

- none

## For the human reviewers

- Licence: Garsia–Haiman–Tesler is cited from the Séminaire Lotharingien de Combinatoire site (README, Sources and credits); the sources service does not classify that host, so its locators, including the new printed pp. 1–2 and p. 9, are unchecked.
- Not tested: Macdonald, Ch. VI, p. 362, Example 2 (README lines 344–351) could not be read; the one-row coefficient was checked by computation for n=2 only.
- Credit: the README's authorship paragraph (end of Sources and credits) names a drafting tool beside the author; whether that line stays is for the project to decide.
