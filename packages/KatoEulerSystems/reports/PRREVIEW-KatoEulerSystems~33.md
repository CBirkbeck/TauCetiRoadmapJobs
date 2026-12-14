# Review of KatoEulerSystems (pull request #3027 at ff48142)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 56 changed lines since `0d4c554`. Accepted: the change is §4.1a (the splitting of Momose's algebra at ordinary places above `p ∤ N`), its entry in the Dependencies of Layer 4 and two References, and it has no defect. The statement was read against Brown–Ghate Theorem 3.3.1 and Ribet's Theorem 6, the commutant argument was recomputed, the three Checks were recomputed (one against the LMFDB), and the one cited supplier section states what is used. There is no finding and no small correction; one format note on untouched text is carried, and nothing is left for a human to decide.

## N01 — Untouched text: in "From EtaleCohomologyFoundations and Polylogarithms" (README line 3537), `ClassicalAlgebraic.finiteTrace` is in code font, but no declaration of that name exists at the pins.

EtaleCohomologyFoundations §0.8 gives it as a proposed name, so a reader who searches the libraries finds nothing. Writing it in prose ("the finite trace of EtaleCohomologyFoundations §0.8") would do; it is text of `main` and can go in a separate pull request.

## Previous findings

- The previous review (of `382c87f`) had no finding (no R item) and no small correction.
- N01 of the previous review — not repaired: "the trace `ClassicalAlgebraic.finiteTrace` of a finite locally free map on abelian étale sheaves" (now line 3537, untouched text of `main` that the change does not affect); carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1a statement against its source | Brown–Ghate Theorem 3.3.1, p. 1656 (BrownGhate2003 line 1245); Ribet Theorem 6, p. 274 (RibetParis1981 line 332) | source: `p ∤ N`, v a place of the inner-twist field with `v(a_p² ε(p)⁻¹) = 0`, then `X_v` a matrix algebra. README: `a_p` a λ-adic unit, λ over `λ₀`; then `λ₀(a_p² ε(p)⁻¹) = 0` | same hypothesis, same conclusion | none |
| 4.1a, the algebra X against B | Brown–Ghate 2.3.6 (p. 1629), 2.3.8 (p. 1630); Ribet 1985 §3, pp. 190–191 | 2.3.6: weight 2, endomorphism algebra ≅ X; 2.3.8: weight > 2, it contains X; Ribet 1985 line 242: quaternion algebra D with the Brauer class of X, commutant of X | as the README says | none |
| 4.1a route: division algebra excluded | `t = [F:F⁰] = 1, 2, 4`; `dim V_(λ₀) = 2t` | commutant C has dimension `(2t)²/4 = t²`; if `B_(λ₀)` is division, `C = M_(t/2)(B^op)`, simple module of dimension `(t/2)·4 = 2t`; `t = 1`: `t/2` not an integer, so no division case | every nonzero C-stable subspace is all of `V_(λ₀)` | none |
| 4.1a route: the element τ | `k = 2`, `k = 3`; `p = 2`, `p = 3` | `κ(H ∩ I_p)` open in `ℤ_p^×`, so infinite; `u^(k−1) = 1` has at most `k − 1` solutions per torsion class, so some `u^(k−1) ≠ 1`; eigenvalues 1 and `c = κ(τ)^(1−k)` on `V_λ`, `c ∈ ℤ_p^× ⊂ F⁰_(λ₀)` | `0 < dim ker(ρ(τ) − c) < 2t`: nonzero from the λ-summand, proper since 1 is an eigenvalue there | none |
| 4.1a route does not need ordinarity at the other λ′ over `λ₀` | summands `V_(λ′)`, λ′ ≠ λ | properness and nonvanishing both come from the λ-summand alone | sound as written | none |
| 4.1a Check 1 (Γ trivial) | `t = 1` | `B ⊂ M₂(F)` of dimension 4 over `F⁰ = F`, so `B = M₂(F)` (4.1) | true; a boundary case, consistent with the route | none |
| 4.1a Check 2, `S₃(38, χ₋₁₉)` | `p = 5`; LMFDB 38.3.b.a | `χ₋₁₉(5) = (−19/5) = (1/5) = 1`, so `a₅ ∈ ℚ` and `a₅² = −8` is impossible; LMFDB: `a₃ = 2√−2` (`a₃² = −8`), `a₅ = −1`, a 5-adic unit; source: ramified at 2 and ∞ (2 places, even) | true; the README's correction of the source is right | none |
| 4.1a Check 3, `S₂(57, χ₅₇)` | `p = 5` | `5 ∤ 57`; `a₅² = −5`, so `v₅(a₅) = 1/2 > 0`, not ordinary; source: ramified at 2 and 5 (even count), twists by `χ₋₃`, `χ₋₁₉`, `χ₅₇` (BrownGhate2003 line 1755) | true; it separates the statement from the one without the hypothesis | none |
| 4.1 (cited by 4.1a): `ρ_f(H) ⊂ B^×`, reduced norm | Ribet 1985 §3, p. 191 (line 253–258) | source: reduced norm is the `(k−1)`-th power of the cyclotomic character in its normalisation; README `κ̂^(1−k)` in the dual one; the route of 4.1a uses only `c ≠ 1` | either sign gives `c ≠ 1` | none |
| Dependencies of Layer 4 (line changed) | the added `5.1` | 4.1a is the only section of Layer 4 citing `AutomorphicGaloisRepresentations` §5.1; the supplier contracts already list "§§5.1–5.2" for `p ∤ N` | agrees | none |
| Headlines `ellipticCyclotomicFiniteGeneration`, `ellipticCharacterPoints_finite` | elaborated at this head | two `sorry` warnings (lines 52, 77), nothing else; binders `1 ≤ m`, `NeZero m`, `IsCyclotomicExtension {m} ℚ K`, `Differentiable ℂ F`, `F 1 ≠ 0` present | unchanged by the pull request | none |

Supplier citations of the changed passages:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1a | AutomorphicGaloisRepresentations §5.1 | yes, "Ordinary refinement and the fixed lattice", at this head and on `main` | yes: for a newform of weight `k ≥ 2`, `p ∤ N`, `a_p` a λ-adic unit, the filtration `0 → V⁺ → V → V⁻ → 0` with unramified quotient (unramified subrepresentation on the cohomological realisation) | the pull request changes three other lines of that README, not §5.1 |

- Source locators checked against the text: 8 (Brown–Ghate Theorems 2.3.6 p. 1629, 2.3.8 p. 1630, 3.3.1 p. 1656, Examples 4.3.2 and 4.3.4 p. 1674, the printed page read from each page's own head; Ribet 1981 Theorem 6 p. 274; Ribet 1985 §3 pp. 190–191, twice). Of the seeded sample only 4.1a meets the change; 4.1, which it rests on, was read against Ribet 1985.
- Library declarations: no pinned declaration is cited by the changed text; a search of the pinned Mathlib and Tau Ceti for Momose's algebra and inner twists finds none, so nothing is restated.
- Cross-roadmap citations resolved: 1 (the table above). Consumer side: BernoulliBoundsForClassGroupEigenspaces 13.1 cites §4.1a for the ordinary places above `p ∤ N`, which is what §4.1a states.
- Record against the merge base: 9 layer headings at the merge base and at the head, same ids and titles; §4.1a is the only new id; no line of `main`'s text is removed (the two deleted lines are the Dependencies line and a References line, both extended).
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; nothing shared (each cites this roadmap's sections and none states the splitting). No other roadmap, open or on `main`, states Brown–Ghate's theorem. The two open pull requests that also change this folder merge cleanly with this head, and the description's merge-order block names both.
- Dependency check: `depcheck: 24 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `declaration uses sorry` warnings, nothing else. The file is unchanged by the pull request, so the one-tactic probe and the `#check` comparison of the previous full review stand.
- Pull-request text: "KatoEulerSystems §4.1a in 13.1" and "its 14.1 of KatoEulerSystems §7.9" agree with the head; §4.1a is a theorem published in 2003 and stated with its source named, as part 1 of the description says of the added sections.

Source independence: changed passages only; 5 passages (the statement, the paragraph on X, the route, Checks 2 and 3) compared with 3 sources (BrownGhate2003, RibetParis1981, Ribet1985), none shared: the route is a commutant argument on the λ-adic representation, where the sources count slopes of a crystal or unit roots on a Tate module. Largest share Kato2004, as on `main` (roughly 73 of 106 locators); arrangement not compared, since no layer is added, removed or reordered.

Research link: §4.1a is the splitting theorem of Brown–Ghate (2003), and of Ribet (1981) in weight two, for the endomorphism algebra of a modular motive at ordinary places; with 4.1 (Momose 1981, Ribet 1985, Loeffler 2017) it gives the admissibility hypothesis of Kato (2004), Theorems 12.4 and 14.2. Rests on the README and the sources read.

## Not verifiable

- Ribet, Math. Ann. 253 (1980), Theorem 5.1, and Momose 1981, Theorem 4.1: not opened (settled as uncertified, or not in the manifest); the README cites them "as stated in Brown–Ghate, Theorem 2.3.6", and that statement was read.

## Source issues

- **Misprint** in BrownGhate2003 at Example 4.3.4, p. 1674: the source says the square of the fifth coefficient of the weight-three level-38 form is −8; it should be `a₅ = −1` (so `a₅² = 1`), −8 being `a₃²`; affects nothing.

## For the human reviewers

- none
