# Review of NoncommutativeRationalAndAlgebraicSeries (pull request #6060 at 4610b53)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are settled (the false bracketing bijection left this folder with the plane-tree material; the comparison of rational supports with regular languages is now stated correctly, with the finite-ring case as a target), and every statement, Check and route of the three layers survived recomputation. There are two small corrections and three format notes, none blocking. Stanley's EC2, Berstel–Reutenauer and Salomaa–Soittola could not be read, so their locators are unchecked; that, the correspondence of the three layers with EC2 §§6.5–6.7 and one signature shared with the Axiom formalization are left to the human reviewers.

## C01 — Three sentences need "nontrivial `R`" and do not say it

The Conventions promise that statements needing a nonzero coefficient say `[Nontrivial R]`, and the layer items do; three sentences elsewhere do not, and each fails over the zero ring, where every series is `0`. The Summary says that over a commutative ring `R` and every infinite alphabet the series of one-letter words is "recognizable and not rational" (over the zero ring it is `0`, which is rational). The Conventions say that "over a finite ring the rational supports over a finite alphabet are exactly the regular languages" (line 87; over the zero ring the only rational support is the empty language). The last Check of §2.4 (line 520) says that for infinite `A` the series `ofLanguage R Δ_A` "uses infinitely many letters, so it is not algebraic" (over the zero ring it is `0`). §1.7 and `isRecognizable_and_not_isRational_sum_X`, `Language.isRationalSupport_iff_isRegular` carry the hypothesis, so no stated result is affected. Add "nontrivial" in the three places.

## C02 — Two declarations of `Suggested.lean` ask an implementer for little or mirror a Check

`hadamard_ofLanguage` holds by unfolding: on a copy of the file, `ext x; simp [hadamard, ofLanguage, Language.mem_inf]` closes it with no error. `isRationalSupport_and_not_isRegular` (with its definition `unequalCounts`) is, by its own docstring, the second Check of §1.7 restated. Neither is wrong. If the first is kept as a sanity check of the two definitions, say so in its docstring; for the second, either name it in §1.7 as the target that separates rational supports from regular languages over `ℚ` (the Conventions already rely on that fact), or leave the statement to the Check.

## N01 — Four hidden comments in source lines

The source lines of §§1.5, 2.1, 2.3 and 2.6 (lines 262, 397, 473, 575) carry `<!-- UNVERIFIED … -->` comments on the theorem number of Fliess 1974 and on three section numbers of Salomaa–Soittola. The rendered page hides them, so a reader takes these locators as checked. Say in the References, in visible words, which locators were not read in the text, or drop the numbers and cite the chapter.

## N02 — Names that do not match between the two files

`WordSeries.algebraicSubalgebra` (§2.2) is in code font and is declared nowhere (the module docstring says so; the README does not). Nine names of `Suggested.lean` do not occur in the README: `exists_algHom_abelianize`, `leftQuotient`, `polyCoeff`, `unequalCounts`, `isRationalSupport_and_not_isRegular`, `diagonalTwo`, `diagonalLift`, `MvIsRational`, `SequencesIsRational`. Two Checks (§1.2, line 171; §1.7, line 365) name Lean declarations; Checks are prose.

## N03 — Three needs lines list a section only through another

§3.4 states its second item with the Laurent coefficient of §3.2, rationality of §1.4 and the polynomial embedding of §1.2, and lists `§§1.3, 3.3`; §2.7 uses the Hadamard product of §1.2 and lists `§§1.5, 1.7, 2.2`; §3.3 uses the abelianization of §1.3 and lists it only through §2.6. Each is reached through a listed section, so no order is wrong; listing them directly would let the statements be written before the routes are done.

## Questions for the author

- The README says what EC2 assumes in four places: Lemma 6.5.6 "over a field" in the form `1 + C` (§1.6), Proposition 6.6.12 "over a field and a finite alphabet" (§2.7), Proposition 6.1.12 under "algebraically closed of characteristic `0`" (§3.1), and summability "for every `u`" in Theorem 6.7.1 (§3.3). The description says EC2 was not read. Were these four read in the book by the colleague who supplied the second-edition pages? What stopped me: I could not read EC2; the Axiom docstrings agree only with "stated here for an arbitrary field" for Proposition 6.1.12.

## Verified sound

Previous findings. R01 (bracketing bijection false at `n = 0`, `m = 1`): the statement and all plane-tree material are no longer in this folder (they are in PlaneTreesAndDissections, reviewed separately); settled here. R02 ("false over fields"): repaired; Conventions now read "Over a finite ring the rational supports over a finite alphabet are exactly the regular languages, and over `ℚ` they are not (§1.7)", §1.7 states the finite-ring equivalence with its route and the `𝔽_p`, `𝔽_p(s)` Checks, and §2.2 says the algebraic comparison "is not treated over other coefficient rings". C01 (dissections for `1 ∈ S`): no longer in this folder. C02 (Hankel locator): partly; §1.5 now gives Berstel–Reutenauer Ch. 2 and Theorem II.1.5 of the 2006 text, the Fliess number is still marked unverified in a hidden comment (N01). N01 (Check naming a Lean counterpart, layer titles): titles now agree; two Checks still name declarations (N02). N02 (EC1 bullet, hidden comment): bullet gone; four hidden comments (N01).

Adversarial table (values computed by hand, or by a script over truncated word series where marked "script", or in Lean where marked).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Units, geometric series | `(1−x_a−x_b)⁻¹`; `(1−x_a)⁻¹(1−x_b)⁻¹` at `ba`; `2+x_a` over `ℤ`; non-unit `f` | all coefficients `1`; `0` versus `1` in the other order; constant `2` not a unit; `Ring.inverse = 0` | true | none |
| 1.2 Polynomials, supports, Hadamard | `x_ax_b−x_bx_a`; `2•ofLanguage` over `ℤ`, `ZMod 2`; zero ring; `L ⊓ M` | `1, −1`; support `L`, `∅`; `∅`; product of indicators; Lean: closes by `ext; simp` | true | C02 |
| 1.3 Abelianization | commutator; `(1−x_a−x_b)⁻¹`; non-unit `f`; fibre of content `(i,j)` | `0`; `C(i+j,i)`; both inverses `0` (same constant coefficient); `(i+j)!/(i!j!)` | true | none |
| 1.4 Rational series | infinite alphabet `∑xᵢ`; one letter; inverse of rational `F=P/Q` in `MvPowerSeries` | infinitely many letters; `P/Q`, `Q(0)≠0`; `Q/P` with `P≠0`, or `0` | true | none |
| 1.5 Recognizable, Hankel | `∑|w|_a w`; two-state NFA; `aⁿbⁿ`; constant `c` | `(1,2)` entry of `[[1,k],[0,1]]` is `k`; `λμ(aⁿ)γ = 2`; quotient by `aᵏ` at `bʲ` is `δ_jk`; one state, `μ=0`, `λ=c` | true | none |
| 1.6 Linear systems | `M=[[x_a,1],[1,x_b]]`, `d=(1, 3+x_a)`; `[[2]]` over `ℤ` | script: `B₁=(d₂−d₁x_b)(1−x_ax_b)⁻¹`, `B₂=d₁−B₁x_a` satisfy both equations to length 7; `2B=1` unsolvable | true | none |
| 1.7 Schützenberger | `A(1−N)=1`; infinite alphabet `∑xᵢ`; `∑(|w|_a−|w|_b)w` over `ℚ`, `𝔽_p`; `∑(s^{|w|_a}−s^{|w|_b})w` over `𝔽_p(s)`; zero ring | constant matrix `1`; `λγ=0`, `λμ(xᵢ)γ=1`, longer `0`; support `≠`, `≢ mod p`; `s^i=s^j ⇔ i=j`; only `∅` is a support | true | C01 |
| 2.1 Proper systems | `z=x+z²`; Dyck system; `z=z`; `z=1+xz` | script: `1,1,2,5,14,42,132`; sums `1,2,5,14,42`, max coefficient `1`; every proper series; constant term `1` | true | none |
| 2.3 Grammars, unambiguity | Dyck system; `z=x+z²` at `x³`; `z=x+xz` | coefficients `0/1`; `2`; all `1` on `x⁺` | true | none |
| 2.4 Identity language | one generator; two generators, the README's system with `5` unknowns; zero ring, infinite `A` | `C(2n,n)`; script: sums `4,28,232,2092` at lengths `2..8`, every coefficient `0/1`, all words reduce to `1`, brute force `1,4,28,232,2092`; series `0` | true | C01 |
| 2.5 Jacobian criterion | `Y²−2`; `f=0`, `α=π`; `Yᵖ−s` | `2√2≠0`; Jacobian `0`; Jacobian `0`, root inseparable | true | none |
| 2.6 Abelianization of algebraic | `z=x+z²`; identity language, one generator; Jacobian of a proper system | `Y²−Y+x`; `(1−4xy)Y²−1`; `det(δ_ij−∂p̄ᵢ/∂z_j)` has constant coefficient `1` | true | none |
| 2.7 Rational ⊙ algebraic | `(∑w)⊙g`; `x*y* ⊙ Δ`; matrix system | `g`; `{xⁿyⁿ}`; `s_i^(jk)(w)=μ(w)_jk r_i(w)` since `μ` multiplicative, system proper | true | none |
| 3.1 Specialization at one | `(1−tx)⁻¹`; `(1−x)⁻¹`; `∑C(2n,n)x₁ⁿx₂ⁿt²ⁿ`; cancel `(x₁−1)ᵏ` | `(1−t)⁻¹`; not summable; `(1−4t²)^(−1/2)`; domain, so some `Pᵢ(1)≠0` | true | none |
| 3.2 Laurent specialization | left multiplication by `v`; `(1−t(x+y))⁻¹`; `(1−xy)⁻¹` | `[g](vS)=[red(v)⁻¹g]S`; `∑C(2n,n)t²ⁿ`; coefficients all `1`, not summable | true | none |
| 3.3 Noncommutative diagonals (headline) | `(1−t(x+y))⁻¹`, `u=1`; blocks of a summable family | root of `(1−4t²)Y²−1`; finite blocks by content keep summability and sum | true | none |
| 3.4 Powers and diagonals | `x+x⁻¹`; `Fin 2`; `P` with identity term `c`; `P̃=1+s̃`, `Q̃=1−s̃−t̃−2t̃s̃` | `C(2m,m)`; `1,0,4,0,28,0,232,0,2092`; constant `1−tc` a unit of `K(t)`, coefficient at `w` in `t^⌈|w|/d⌉K⟦t⟧`; script: words with equal counts give `1,5,29,182,1193` = diagonal of `(1+s)/(1−s−t−2st)` | true | none |

Citations of other roadmaps (every section is new).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 (Check) | HadamardProductsAndDFiniteSeries §1.1 | yes | yes | Hadamard product of power series |
| 1.4 | HadamardProductsAndDFiniteSeries §2.3 | yes | yes | `Q ≠ 0`, `Q F = P`, any `σ`; the copy in `Suggested.lean` is identical |
| 1.4 | ClassicalArithmeticCompletion §2.26 | yes | yes | `Q(0) ≠ 0`, `f Q = P`; the copy is identical |
| 3.4 | HadamardProductsAndDFiniteSeries §1.2 | yes | yes | diagonal for finite `σ`; `diagonalTwo` is its case `Fin 2` |
| 3.4 (prose), Scope | HadamardProductsAndDFiniteSeries §4.2 | yes | yes | diagonal theorem over every field; not a need |
| Conventions, contracts | FreeProbability §5.4 | yes | yes | specifies the carrier that the pinned Tau Ceti provides |

- Source locators checked against the text: 6 (Berstel 1979, §II.3, Theorem 3.7, the two-sided Dyck language `D*_n`, Ber79 line 1331; Flajolet–Sedgewick §I.4 p. 49, Proposition I.2, Proposition I.3 p. 57, §I.5.4 p. 79, Proposition I.7 p. 80). EC2: 0 of 17 source-line citations; the numbers and pages of Proposition 6.1.12 (p. 168), §6.7 (p. 209), Lemma 6.6.9, Theorem 6.6.10 and Theorem 6.5.7 agree with the docstrings of the Axiom files at commit 21382f1.
- Library at the pin: `TauCeti/RingTheory/WordSeries/Basic.lean`, `Filtration.lean`, `PowerSeries.lean` read in full (no units, supports, Hadamard product, abelianization, rational or recognizable series there); the 52 `#check` lines of `Suggested.lean` elaborate, so every Mathlib and Tau Ceti name the README cites exists.
- Cross-roadmap citations resolved: 6 rows above, at this head and on main (the normal-form item of HadamardProductsAndDFiniteSeries §2.3 is added by this pull request).
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: no error, 49 `sorry` warnings, no `set_option`, no `sorry` in a definition. Signatures: the 79 elaborated types compared with the README; no binder lost, generality equal (ring for §1.1 and the first item of §1.6, commutative semiring for §§1.2, 1.3, 2.1–2.4, commutative ring elsewhere, field where the README says so).
- One-tactic probe: each of the 49 theorems tried with `rfl`, `simp`, `infer_instance`, `simp_all`, and `ext; simp` with the definitions unfolded; only `hadamard_ofLanguage` closed (C02).
- Downstream use: Schützenberger's theorem (Summary, §1.7), 4 clauses: commutative ring → hypothesis; finite alphabet → `[Finite ι]`; rational → §1.4; recognizable → §1.5. Stated as `isRational_iff_isRecognizable`.
- Downstream use: Theorem 6.7.1 (Summary, §3.3), 6 clauses: rational `S` → §1.4; coefficients `K(t)` → Mathlib `RatFunc`; letters and reduction → §2.4 `toFreeGroup`; summability and sum → §3.2 with Mathlib `HahnSeries.SummableFamily`; finite `A` → hypothesis; algebraic over `K(t)` → Mathlib `IsAlgebraic` with `RatFunc.liftAlgebra`. Stated as `isAlgebraic_of_hasLaurentCoeff`. The README has no list of consumers; HadamardProductsAndDFiniteSeries names this roadmap as its consumer and no roadmap consumes this one.

Overlap check: read HadamardProductsAndDFiniteSeries, TransferMatrixMethod, GrowthOfGroups; nothing shared (HadamardProductsAndDFiniteSeries hands series in noncommuting variables and Proposition 6.1.12 to this roadmap and keeps the diagonal theorem; TransferMatrixMethod's `wordSeries` is a one-variable generating function of a set of words; GrowthOfGroups §3.2 is the one-variable growth series of a regular language). No other roadmap, on main or open, states Schützenberger's theorem for series, proper algebraic systems, noncommutative diagonals or the elementwise Jacobian criterion.

Source independence: 8 passages compared with 3 sources (Berstel 1979 Theorem 3.7 against the system of §2.4, which is a different, unambiguous system; Flajolet–Sedgewick Propositions I.3 and I.7 against §§1.5, 2.3; the Axiom docstrings for Theorem 6.7.1, Proposition 6.1.12, Lemma 6.6.9 and Theorem 6.5.7 against the routes of §§3.3, 3.1, 2.5, 1.7), at most 7 consecutive words shared, none copied; largest share EC2, 17 of 39 source-line citations outside the Axiom pointers; EC2's text and contents page could not be read, so wording and arrangement were not compared with it; by the README's own locators Layers 1, 2, 3 use §§6.5, 6.6, 6.7 in that order, with other scope in Layer 1 (unit-matrix systems over rings, deterministic automata, the Hankel criterion, finite-ring supports), Layer 2 (§2.3 on grammars) and Layer 3 (Proposition 6.1.12), and the order is forced by the needs of §§2.2, 2.7 and 3.3.

Research link: the headline targets are Schützenberger's theorem (Schützenberger 1961), the Hankel criterion (Fliess 1974), the Chomsky–Schützenberger theory of algebraic series (1963) and the algebraicity of noncommutative diagonals (Haiman 1993; Stanley 1999, Theorem 6.7.1), within Berstel–Reutenauer 2011; this rests on the README's references, not on a text I read.

Scope: mainstream mathematics — headline targets are stated in Stanley, Enumerative Combinatorics 2 (Cambridge University Press, 1999) and Berstel–Reutenauer (Cambridge University Press, 2011; publisher confirmed on Berstel's own page), Schützenberger, Information and Control 4 (1961; DOI resolves to the publisher). No cited author or repository owner matches the pull request's author. Lowest rung: Tau Ceti's `WordSeries`.

## Not verifiable

- Every EC2 locator (17 source-line citations and the pages), including the first locator of all fifteen sampled targets, and the README's statements about what EC2 assumes: the sources service finds no legal copy of EC2.
- Berstel–Reutenauer, the 2011 book and the 2006 electronic text (Theorems 1.7.1, 3.2.10; I.4.1, I.5.3, I.6.1, II.1.5, Proposition III.2.4, Example III.3.1): the author's page for the book links no text; three addresses tried, none found.
- Salomaa–Soittola (Chapters II and IV, and the three section numbers the README marks unverified), Fliess 1974 (Theorem 2.1.1, marked unverified), Chomsky–Schützenberger 1963: no legal copy found.
- Schützenberger 1961: the DOI resolves only to a paywalled page.
- Haiman 1993: the file found on the author's page is another paper; Melczer's manuscript: the fetch from the author's page timed out twice.

Automatic checks set aside as false positives: a process-word scanner matched the word `xxx` (three letters `x`, the word whose derivation trees a Check of §2.3 counts); the check for changes outside the roadmap folders flagged the pull request's file of fingerprint classifications, which the repository requires for its changes to existing roadmaps and which does not concern this folder.

## Source issues

- none

## For the human reviewers

- Not tested: EC2 carries the first locator of every section (17 of 39 source-line citations) and could not be read; wording, arrangement and locators are unchecked against it. The description says the author did not read it either.
- Scope: by the README's own locators, Layers 1, 2, 3 correspond to EC2 §§6.5, 6.6, 6.7 in order, each with added material (§§1.5–1.7 beyond Stanley, §2.3, §3.1); the order is forced by the needs lines.
- Licence: `isSeparable_of_aeval_eq_zero_of_det_ne_zero` shares its name, binder names and statement shape with `NoncommutativeSeries/Jacobian.lean` of AxiomMath/EnumerativeCombinatorics (Apache-2.0, commit 21382f1, credited in Provenance); `isRational_iff_isRecognizable` and `isAlgebraic_abelianize` share their names.
