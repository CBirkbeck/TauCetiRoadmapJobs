# Review of NoncommutativeRationalAndAlgebraicSeries (pull request #6060 at abb8baf)

**Verdict:** needs changes

**Summary.** Changes are needed: one statement of `Suggested.lean` is false (the bracketing bijection of §1.2 fails at `n = 0`, `m = 1` because of a natural-number subtraction), and one sentence of the README overclaims that Stanley's rational languages differ from regular languages "over fields" when over a finite field they coincide. There are two small corrections and two format notes, none blocking. Stanley's EC2, which carries almost every locator, could not be read legally, so no EC2 locator was checked against the text; that, the arrangement by sections of EC2 Chapter 6, and the reuse of Axiom's statements are left to the human reviewers.

## R01 (P1) — The bracketing bijection of `Suggested.lean` is false for `n = 0`, `m = 1`

`bijOn_bracketing_sTrees` (`Suggested.lean`, line 155) is quantified over all `n m : ℕ` and writes the number of opening parentheses as `n - m` in `ℕ`. At `n = 0`, `m = 1` the subtraction is `0`, so the target set contains the word `x` (an `S`-bracketing with one letter `x` and no parenthesis), while `sTrees S 0 1` is empty because every plane tree has at least one vertex. A bijection from the empty set onto a nonempty set does not exist, so the statement an implementer is asked to prove is false for every `S`. The README statement in §1.2 is correct, since there `n − m = −1` is an integer and no word has `−1` parentheses.

I confirmed it by elaboration against the file at this head; the following closes with no error and no `sorry`:

```lean
example (S : Set ℕ) :
    ¬ Set.BijOn PlaneTree.bracketing (PlaneTree.sTrees S 0 1)
      {w | IsSBracketing S w ∧ w.count .x = 1 ∧ w.count .lp = 0 - 1} := by
  intro h
  obtain ⟨t, ht, -⟩ := h.surjOn (show [Bracket.x] ∈ _ from ⟨.letter, by decide, by decide⟩)
  have := t.size_pos
  have h2 : t.size = 0 := ht.2.1
  omega
```

The smallest repair is to write the condition without subtraction, `w.count .lp + m = n`. The other subtractions in the file are guarded: `diagPaths` uses `m - 1` only under `hm : 1 ≤ m` in `bijOn_codeToDiagPath`, and `regionSides D c - 1` is applied to a number that is at least `2`.

## R02 (P2) — "False over fields" overclaims: over a finite field Stanley's rational languages are exactly the regular languages, and nothing in the README separates algebraic supports from context-free languages

The scope section says (line 852) that "the identification of Stanley's rational and algebraic languages with regular and context-free languages … is false over fields (§3.6, Checks)", and the Conventions (line 81) call the two pairs of notions "different notions (§3.6, Checks)". A reader takes from this that the notions differ over every field and that the Checks show it for both pairs. Neither holds.

For rational languages: the Check of §3.6 is over `ℚ` and is correct there. Over a finite field `K` and a finite alphabet, a rational series is recognizable (§3.6), `⟨f, w⟩ = λ μ(w) γ` on a finite state type `σ`; the row vectors `λ μ(w)` lie in the finite set `K^σ`, so the automaton with states `K^σ`, start `λ`, transitions `v ↦ v μ(x)` and accepting states `{v : v γ ≠ 0}` is a DFA for the support. With the README's own converse (every regular language is a rational support), `Language.IsRationalSupport K L ↔ L.IsRegular` for finite `K` and finite alphabet. The same happens to the README's example in characteristic `p`: the support of `∑ (|w|_a − |w|_b) w` is `{w : |w|_a ≢ |w|_b mod p}`, which is regular.

For algebraic languages: the only witness offered, `{w : |w|_a ≠ |w|_b}`, is context-free, so no Check, target or citation in the README shows an algebraic support that is not context-free.

Smallest change: say "false over `ℚ`" (or "in characteristic `0`") for the rational half, add the finite-field coincidence as a Check of §3.6 (it is the natural negative control for `IsRationalSupport`), and for the algebraic half either give a witness with its locator or say only that the two definitions are different and their comparison is not treated.

## C01 — The dissection bijection is stated only for `1 ∉ S`, narrower than the proposition it cites

The Conventions (line 95) say that the source's dissections for `1 ∈ S` contain two-sided regions "which this roadmap does not model", and §1.4, the summary and `card_sDissections` are restricted to `S ⊆ {2, 3, …}`, while items (i)–(v) of the same proposition are stated for every `S`. The restricted statement is true (I checked the hexagon example and the counts `1, 3, 11, 45, 197` and `1, 3, 12, 55`), so nothing stated is wrong; but a reader of "Scope and ownership" finds the case neither owned nor listed under "Outside this roadmap". Either add it there in one sentence, or state the general case with a carrier that allows repeated chords (a multiset of chords including sides).

## C02 — The Hankel criterion of §3.5 has no locator, and the one given for its book source is marked unverified

§3.5 attributes the criterion to "(Fliess)" and its source line gives the article's title only; the References entry for Berstel–Reutenauer carries a hidden comment saying that the chapter numbers for Schützenberger's theorem and the Hankel criterion are unverified. This is the one result of the roadmap that EC2 does not state, so it is the one a reader most needs a locator for. I could not read either text (see "Not verifiable"), so I cannot supply the numbers; please give the theorem number in Fliess's article or in Berstel–Reutenauer from a copy you have read, and remove the comment.

## N01 — A Check names its Lean counterpart, and three layer titles differ between the two files

The second Check of §3.6 (line 527) names `isRationalSupport_and_not_isRegular` "in `Suggested.lean`"; Checks are prose and do not point at declarations. The section comments of `Suggested.lean` read "plane `S`-trees and Catalan families", "noncommutative series" and "algebraic noncommutative series" where the README has "plane S-trees and their relatives", "series in noncommuting variables" and "algebraic series".

## N02 — References: a bullet about EC1 pages and a hidden comment

The References bullet beginning "Page numbers for EC1 refer to the author's version" describes a book this README never cites by page; and the `<!-- UNVERIFIED … -->` comment is process text that the rendered page hides (see C02).

## Questions for the author

- The description says that EC2 was not available and that EC2 citations rest on Axiom's labels, yet the README gives EC2 page numbers (pp. 167, 170, 196, 197, 207, 209, 211) and says what the book assumes ("Stanley works over a field", "Stanley assumes it for every `u`", "there for `K` algebraically closed of characteristic `0`; the proof uses neither", the supports of his ring `K(x)((x_1, …, x_k))`). Were these read in the book? I could not read EC2, so I could only compare them with the docstrings of the Axiom files at commit 21382f1, with which the theorem numbers and pages agree. If they were not read, say in the References that the EC2 locators are those of Axiom's labels.
- §5.1 cites the ring of multivariate Laurent series at "p. 167", while the Axiom file for Proposition 6.1.12 gives p. 168 for the proposition and says only that it is stated there "for an arbitrary field". Which of "arbitrary field" and "algebraically closed of characteristic `0`" is the book's hypothesis? What stopped me: the text.

## Verified sound

Adversarial table (values computed by hand unless marked "Lean").

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Łukasiewicz coding, paths below the diagonal | `S={2}`, `n=5`; `S={1,2}`; `S={3}`, `n=7`; `n=m=1`; `m=0` | words `[2,2,0,0,0]`, `[2,0,2,0,0]` → paths ending `(2,2)`; Motzkin `1,1,2,4,9,21`; `3=C(7,2)/7`; `[0]↦[]`; `m=0`: path set nonempty, excluded by `hm` | true | none |
| 1.2 Bracketings (README) | `S={2}`, 3 and 4 letters; `(x)`; `()` | `((xx)x)`,`(x(xx))`; 5; `{1}`-bracketing only; never | true | none |
| 1.2 `bijOn_bracketing_sTrees` (Lean) | `n=0`, `m=1` | source `∅`; target `{[x]}` since `0-1=0` in `ℕ`; refuted in Lean, exit 0 | false | R01 |
| 1.3 `u = tx + x P_S(u)`; `v = t + P_S(v)` | `S={2}`; `S=ℕ≥1`, `x⁴`; `S=ℕ≥2`; `S=∅` | Catalan; `t+3t²+t³`; `1,1,3,11,45,197`; `v=t` | true | none |
| 1.4 Dissections | hexagon `D={(0,2),(0,4)}`; `N=3,4`; quadrangulations | regions `{0,4,5}`,`{0,2,3,4}`,`{0,1,2}`; `2+3+2=7=6−1+2`; `smallSchroder 2=1`, `3=3`; `1,3,12,55` | true | C01 |
| 1.4 Schröder route | `w=2v` | `w²−(1+t)w+2t=0`: `w₁=2,w₂=2,w₃=6`; `t(1+L)` substituted gives `t[tL+tL²+1−L]=0`; `L=1,2,6` | true | none |
| 2.1 Walk series | `{(1,0),(0,1)}`; plus `(1,1)`; `{1,2}`; `{0,(1,0)}`; `S=∅` | `C(m+n,m)`; `1,3,13,63`; `1,1,2,3,5,8`; infinite at `(0,0)`; `G=1` | true | none |
| 3.1 Units, geometric series | `(1−x_a)⁻¹(1−x_b)⁻¹` at `ba`; `2+x_a` over `ℤ` | `0` versus `1` in the other order; not a unit | true | none |
| 3.2 Polynomials, supports, Hadamard | `x_ax_b−x_bx_a`; `2•ofLanguage` over `ℤ`, `ZMod 2`; `L⊓M` | coefficients `1,−1`; support `L`, `∅`; `(0 or 1)·(0 or 1)` | true | none |
| 3.3 Abelianization | commutator; `(1−x_a−x_b)⁻¹`; non-unit `f` | `0`; `C(i+j,i)`; both sides `0` (same constant coefficient) | true | none |
| 3.4 Rational series | infinite alphabet `∑xᵢ`; inverse of non-unit; one letter | infinitely many letters; `0`; `P/Q`, `Q(0)≠0` | true | none |
| 3.5 Recognizable, Hankel | `∑|w|_a w`; `aⁿbⁿ`; infinite alphabet `∑cᵢxᵢ` | `(1,2)` entry of `[[1,k],[0,1]]` is `k`; quotient by `aᵏ` is `δ` at `bᵏ`; span of dimension 2 | true | C02 |
| 3.6 Schützenberger's theorem | row series system; `∑xᵢ` infinite alphabet; `∑(|w|_a−|w|_b)w` | `A(1−∑μ(x)x)=1`; `λIγ=0`, `λμ(xᵢ)γ=1`, longer `0`; support `{|w|_a≠|w|_b}` | true | none |
| Scope sentence on rational and regular languages | `K=𝔽_p`, finite alphabet | states `K^σ` finite; DFA for the support; char `p` example support is a congruence condition | overclaim | R02 |
| 4.1 Proper systems | `z=x+z²`; Dyck system; `z=z`; `z=1+xz` | Catalan; `a(1+z)b(1+z)`; every proper series; constant term `1≠0` | true | none |
| 4.2 Closure | product `z=ap_g+bp_f+z_fz_g`; inverse `z=p_g+p_gz` | both right sides have no constant or linear `z` term | true | none |
| 4.3 Identity language | one generator; two generators | `C(2n,n)`; `1,4,28,232,2092` | true | none |
| 4.4 Jacobian criterion | `Y²−2`; `f=0`; `Yᵖ−s` | `2√2≠0`; Jacobian `0`, `π` transcendental; Jacobian `0`, root inseparable | true | none |
| 4.5 Abelianization of algebraic | `z=x+z²`; identity language | `Y²−Y+x`; `(1−4xy)Y²−1`; Jacobian has constant coefficient `1` | true | none |
| 4.6 Rational ⊙ algebraic | `x*y* ⊙ Δ` | `{xⁿyⁿ}` | true | none |
| 5.1 Specialization at one | `(1−tx)⁻¹`; `(1−x)⁻¹`; cancel `(x−1)ᵏ` | `(1−t)⁻¹`; not summable; domain, so some `Pᵢ(1)≠0` | true | none |
| 5.2 Laurent specialization | left multiplication by `v` | `[g](vS)=[red(v)⁻¹g]S` | true | none |
| 5.3 Noncommutative diagonals | `(1−t(x+y))⁻¹`, `u=1` | `∑C(2n,n)t²ⁿ`, root of `(1−4t²)Y²−1` | true | none |
| 5.4 Powers and diagonals | `x+x⁻¹`; `Fin 2`; `F=(1−s−t)⁻¹`; `P` with identity term | `∑C(2m,m)t²ᵐ`; `1,0,4,0,28`; `∑C(2n,n)Xⁿ`; constant coefficient `1−tc` is a unit of `K(t)` | true | none |

Citations of other roadmaps.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | BienaymeGaltonWatsonTrees §1.1 | yes | yes | sizes, addresses, numbers of children |
| 1.1 | BienaymeGaltonWatsonTrees §1.2 | yes | yes | equivalence with labelled trees at `Unit` |
| 1.1 | BienaymeGaltonWatsonTrees §2.1 | yes | yes | `degrees`, `IsForestCode`, decoder in the target |
| 1.3 | FormalLagrangeInversion §4.1 | yes | yes | `lagrangeSolution`, existence and uniqueness for every `φ` |
| 1.3 | FormalLagrangeInversion §5.2 | yes | yes | tree expansion with weights `[X^deg] φ` |
| 1.3 | BienaymeGaltonWatsonTrees §1.1 | yes | yes | root decomposition |
| 1.1, 1.2, 1.3 (Checks) | FormalLagrangeInversion §7.1, BienaymeGaltonWatsonTrees §2.6 | yes | yes | `fussCatalan 3 j = 1,3,12,55`; `catalan (n−1)` |
| 1.4 | SymbolicMethodAndCombinatorialClasses §6.1 | yes | yes | `IsDiagonal`, `Crosses` identical in its Lean file |
| 2.1 | HadamardProductsAndDFiniteSeries §2.3 | yes | yes | `Q ≠ 0`, `Q F = P`, any `σ` |
| 3.4 | HadamardProductsAndDFiniteSeries §2.3 | yes | yes | same |
| 3.4 | ClassicalArithmeticCompletion §2.26 | yes | yes | `Q(0) ≠ 0`, `f Q = P`, over a field |
| 5.4 | HadamardProductsAndDFiniteSeries §1.2 | yes | yes | diagonal for finite `σ` |
| 5.4 | HadamardProductsAndDFiniteSeries §2.3 | yes | yes | normal form, finite `σ` |
| 3.2, 2.1 (Checks) | HadamardProductsAndDFiniteSeries §§1.1, 4.2 | yes | yes | Delannoy Check is in §4.2 |
| contracts | FreeProbability §5.4 | yes | yes | word series; carrier taken from Tau Ceti |

- Source locators checked against the text: 0 of 66 EC2 locators (text unreadable); 19 distinct EC2 numbers and pages compared with the docstrings of 20 Axiom files at commit 21382f1, all agreeing.
- Library declarations opened at the pin: `Nat.largeSchroder_succ`, `Nat.smallSchroder`, `Nat.two_mul_smallSchroder_succ` (Mathlib/Combinatorics/Enumerative/Schroder.lean 63, 79, 90); `Algebra.PreSubmersivePresentation.naive`, `jacobiMatrix_naive`, `comp_jacobian_eq_jacobian_smul_jacobian` (Mathlib/RingTheory/Extension/Presentation/Submersive.lean 484, 493, 381); `Algebra.Etale.iff_exists_algEquiv_prod` (Mathlib/RingTheory/Etale/Field.lean 271); the étale instance for relative dimension 0 (Mathlib/RingTheory/Smooth/StandardSmoothCotangent.lean 348); `IsFractionRing.isAlgebraic_iff` (Mathlib/RingTheory/Localization/Integral.lean 150); `TauCeti.WordSeries` files (Basic, Filtration, PowerSeries); `TauCeti.PlaneTree` files (Basic, Address).
- Cross-roadmap citations resolved: 15 rows above, all at this pull request's head; the six supplier folders are also on main.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no error, 50 `sorry` warnings.
- One-tactic probe: each of the 50 theorems tried with `rfl`, `simp`, `simp` with the definitions unfolded, `ext; simp`, `infer_instance`; none closed.
- Duplication by object: no word-series Hadamard product, abelianization, recognizable series, Łukasiewicz coding or dissection in the pinned Tau Ceti or Mathlib; no other roadmap, on main or open, states Schützenberger's theorem for series, proper algebraic systems, noncommutative diagonals, polygon dissections or the elementwise Jacobian criterion. The Dyck language of ContextFreeNormalFormsAndRepresentations (one-sided cancellation) is a different object from the free-group identity language.
- Downstream use: Theorem 6.7.1 (README summary and §5.3), 6 clauses: rational `S` → §3.4; coefficients `K(t)` → Mathlib `RatFunc`; letters `x_a, y_a` and reduction → §4.3 `toFreeGroup`; summability and sum → §5.2 with Mathlib `HahnSeries.SummableFamily`; finite `A` → hypothesis; algebraic over `K(t)` → Mathlib `IsAlgebraic` with `RatFunc.liftAlgebra`. Stated in Lean as `isAlgebraic_of_hasLaurentCoeff`, elaborates.
- Downstream use: Schützenberger's theorem (README summary and §3.6), 4 clauses: commutative ring → hypothesis; finite alphabet → `[Finite ι]`; rational → §3.4; recognizable → §3.5. Stated in Lean as `isRational_iff_isRecognizable`, elaborates. The README has no "Downstream consumers" section; HadamardProductsAndDFiniteSeries names this roadmap as its consumer, and no roadmap consumes this one yet.

Overlap check: read HadamardProductsAndDFiniteSeries, FormalLagrangeInversion, BienaymeGaltonWatsonTrees, TransferMatrixMethod, ContextFreeNormalFormsAndRepresentations; nothing shared (HadamardProductsAndDFiniteSeries's scope hands series in noncommuting variables, plane `S`-trees, walks with a set of steps and Proposition 6.1.12 to this roadmap; this roadmap cites the others' objects).

Source independence: 6 passages compared with 1 source (the Axiom docstrings: Lemma 6.5.6, the specialization route, the walk statements, the infinite-alphabet statement, the region definition, the route of Theorem 6.7.1), at most 7 consecutive words shared, none copied; largest share EC2, 66 of 71 locators; EC2's text and contents page could not be read, so wording and arrangement were not compared with it; by the README's own locators Layers 1–5 use §§6.2, 6.3, 6.5, 6.6, 6.7 in that order, with different scope in Layers 2 (one proposition), 3 (adds the Hankel criterion) and 5 (adds Proposition 6.1.12), and the order 3 → 4 → 5 is forced by the needs of §§4.2, 4.6 and 5.3.

Research link: the headline targets are Schützenberger's theorem (Schützenberger 1961), the Hankel criterion (Fliess 1974) and the algebraicity of noncommutative diagonals (Stanley 1999, Theorem 6.7.1), within the theory of Berstel–Reutenauer 2011; this rests on the README's references, not on a text I read.

## Not verifiable

- Every EC2 locator (66 occurrences: Propositions 6.1.12, 6.2.1, 6.2.2, 6.2.4, 6.3.7, Lemma 6.5.6, Theorem 6.5.7, Definitions 6.5.2, 6.5.3, 6.6.1, 6.6.4, Proposition 6.6.3, Example 6.6.8, Lemma 6.6.9, Theorem 6.6.10, Proposition 6.6.12, Theorem 6.7.1, Corollary 6.7.2 and the pages), including all fifteen sampled targets: the sources service finds no legal copy of EC2 (the publisher's page is the only hit), and it is not on the author's page. Numbers and pages agree with the Axiom docstrings.
- The README's statements about what EC2 assumes (field coefficients, summability for every `u`, the hypotheses of Proposition 6.1.12, two-sided regions for `1 ∈ S`): same reason.
- Schützenberger 1961: the DOI resolves only to a paywalled page.
- Berstel–Reutenauer, Chapters 1–2 (the locator the README marks unverified): two addresses on an author's page tried, one not found, one with a certificate error.
- Fliess 1974: no locator given and no copy looked for beyond the citation.

## Source issues

- none

## For the human reviewers

- Not tested: EC2 carries 66 of the README's 71 source locators and could not be read; wording, arrangement and every locator are unchecked against it. The description says the author did not have it either.
- Scope: by the README's own locators, Layers 1–5 take EC2 §§6.2, 6.3, 6.5, 6.6, 6.7 in order; no needs line of Layers 3–5 cites Layer 1 or 2, so those two layers belong here only through the chapter.
- Licence: `isRational_of_linear_system` and `linear_system_unique` share name, binder names and statement shape with Axiom's `NoncommutativeSeries/Schutzenberger.lean`, and the body of `Polygon.regionSides` matches `Tree/Dissection/Basic.lean` (AxiomMath/EnumerativeCombinatorics, Apache-2.0, cited in the References).
