# Review of RouthHurwitzAndStablePolynomials (pull request #4688 at f0f1abc)

**Verdict:** needs changes

**Summary.** Changes are needed for one point of mathematics: the prose of 2.2 and its Check assert that the zero polynomial has no root on the imaginary axis, which contradicts the roadmap's own Conventions; one sentence repairs it. Every other statement, Check and route was recomputed (about 13,000 exact or numerical instances across the five layers, degenerate cases included) and none was found false. There are three small corrections and five format notes, none blocking. Eleven of the fifteen source locators point into Gantmacher's book and one into Meinsma's article, and neither text could be read from a legal copy; that, and two links to copies of uncertain status, are left to the human reviewers.

## R01 (P2) — The statement of 2.2 and its Check say that the zero polynomial has no root on the imaginary axis, while the Conventions say every number is a root of it.

An implementer who reads the prose cannot tell whether 2.2 is meant for `p = 0`, and a reader is told two incompatible things about the same polynomial. The statement of 2.2 (README line 199) has only the hypothesis `Δ_k ≠ 0` for `1 ≤ k ≤ n`; for `p = 0` the Conventions give `n = 0`, so the hypothesis is empty and the conclusion "`p` has no root on the imaginary axis" is claimed. The Check at line 217 confirms that this case is intended: "The zero polynomial satisfies it vacuously, and both sides are `0`." The Conventions (line 53) say "the zero polynomial, of which every number is a root", and they define the root counts as numbers of roots with multiplicity, which for `p = 0` is not `0` either. The Lean statement `rightRootCount_eq_signVariations` is true at `p = 0`, but only because Mathlib sets `(0 : ℂ[X]).roots = 0` (`Polynomial.roots_zero`, `Mathlib/Algebra/Polynomial/Roots.lean`): `imagAxisRoots 0 = 0` and `rightRootCount 0 = 0` are junk values, not the mathematical statement the prose makes.

The smallest change: add to the Conventions one sentence saying that the root multiset and the counts `rightRootCount`, `leftRootCount`, `imagAxisRoots` are those of Mathlib's `Polynomial.roots`, which is empty for the zero polynomial, and reword the Check of 2.2 to say that for `p = 0` the Lean statement holds by that convention although every number is a root. Alternatively state 2.2 in prose for `p ≠ 0` and say in the Check that the Lean form also covers `p = 0` by the convention.

## C01 — The Möbius transform of 4.1 is an instance of a definition that RealRootCountingAndIsolation, on main, already owns, and the roadmap does not say so.

RealRootCountingAndIsolation §5.1 defines `homographicTransform f α β γ δ = ∑ fᵢ (αX + β)ⁱ (γX + δ)ⁿ⁻ⁱ` over a commutative ring, and its Scope names this roadmap's §4.1 and states that `homographicTransform p 1 1 1 (-1)` over `ℝ` is the transform defined here, "the same sum term by term" (its README, lines 967–974; its `Suggested.lean`, docstring of `homographicTransform`). That roadmap reached main after this branch was cut, so the README here knows nothing of it: a reader of 4.1 or of the Scope section does not learn that the general object and its evaluation lemma (`eval_homographicTransform`) are stated elsewhere.

One sentence in 4.1 or in Scope would do, in the way 5.1 treats `IsHurwitz`: `mobiusTransform p` is `homographicTransform p 1 1 1 (-1)` of RealRootCountingAndIsolation §5.1, kept here as a definition with a real body because `Suggested.lean` cannot import another roadmap; and an entry under the supplier contracts if the route of 4.1 is to use the evaluation lemma.

## C02 — The `*Needs:*` lines of 1.3 and 5.1 omit the sections whose definitions their statements use.

The statement of 1.3 is about `routhReduce p`, defined in 1.2, but its `*Needs:*` line (line 160) lists only two Mathlib lemmas; the layer's Dependencies paragraph does say "1.3 is linear algebra over the definitions of 1.2". The statement of 5.1 is about `IsHurwitz`, which the section itself attributes to LinearSystemsAndControl §5.1, but its `*Needs:*` line (line 461) lists only 1.1, 2.1 and Mathlib; only 5.2 cites the supplier. Read by section, 1.3 then depends on nothing and 5.1 on no other roadmap, so both can be scheduled before what they are stated with (I read the section graph of the README with the content repository's reader: 1.3 has no edge, 5.1 has edges to 1.1 and 2.1 only). Add "1.2 (definitions)" to the first and "LinearSystemsAndControl §5.1 (definitions)" to the second.

## C03 — `metadata.toml` has no `core = true` line.

The file holds only `topic = "math.CA"`. What the roadmap builds is the location of polynomial roots from the coefficients (classical analysis and algebra), not a control-theoretic model: its only contact with control is the two matrix definitions it takes from LinearSystemsAndControl. By the content repository's rule under "Filing a roadmap" such a roadmap says `core = true` after its topic; without the key, workers that choose core roadmaps pass it over. If the author regards it as control theory, the key stays out; a maintainer can settle it.

## N01 — `LinearSystemsAndControl 5.1` on the `*Needs:*` line of 5.2 (line 484) and in the Dependencies of Layer 5 (line 495) is written without a section sign, in a roadmap that has its own 5.1. The edge is read correctly today; `LinearSystemsAndControl §5.1` is the form that stays safe.

## N02 — Six Mathlib declarations cited on `*Needs:*` lines are missing from "From Mathlib" (`Matrix.det_succ_row_zero`, `List.signVariations_cons_cons_of_ne_zero`, `Matrix.inv_def`, `RingHom.map_adjugate`, `RingHom.map_det`, `Matrix.exists_mulVec_eq_zero_iff`; all exist at the pin), and the `*Needs:*` line of 3.1 names "Mathlib's intermediate value theorem for polynomials" without a declaration.

## N03 — The Scope sentence "Tau Ceti's current main branch, past the pin, has common interlacing …" (line 520) dates the text. "Tau Ceti, in versions later than the pin, has …" says the same without "current"; at the pin neither `TauCeti.CommonlyInterlaced` nor `TauCeti.IsHermiteBiehler` exists, as the sentence implies.

## N04 — The References give a scan of Gantmacher's book at an archive and a copy of Meinsma's article on a university course page. The publisher's identifier for Meinsma (doi 10.1016/0167-6911(94)00089-E) would serve a reader without pointing at a copy whose status is unclear.

## N05 — 4.1 and 5.2 are marked "(Proved here.)" and carry no source locator; their routes are complete and were checked. The section comment `Layer 2: Hurwitz determinants` in `Suggested.lean` differs from the README's "Layer 2: the Routh–Hurwitz theorem".

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | LinearSystemsAndControl 5.1 | yes, on main: `### 5.1 Hurwitz and Schur stable matrices` | yes: `IsHurwitz`, `IsSchurStable` on `spectrum ℂ (A.map (algebraMap ℝ ℂ))`; the two `def` bodies in the two `Suggested.lean` files are identical | written without `§` (N01); 5.1 uses the same definitions without citing them (C02) |

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Stodola | `X²+1`; `−X−1`; constant `c>0`; `X²+3X+2` | `X²+1`: roots ±i, unstable; `−X−1`: root −1, coefficients −1,−1; `c`: coefficient `c>0`; roots −1,−2, coefficients 1,3,2 | holds; sign of `a₀` needed | none |
| 1.2 Routh step | 1,239 rational polynomials, degrees 1–6, 459 with imaginary-axis roots, 637 with `a₀a₁<0`; `X³+X²+X+1`; `X²+1` | degree drop, axis multiset, left and right counts equal on both sides in all 1,239; `q=X²+1`; `a₁=0` returns `p` | holds | none |
| 1.3 `Δ_(k+1)(p)=a₁Δ_k(q)` | 4,598 pairs `(p,k)`, exact rationals; `X³+2X²+3X+1` | 0 mismatches; `Δ=2,5,5`, `q=2X²+(5/2)X+1`, `Δ(q)=5/2,5/2` | holds | none |
| 2.1 criterion | 804 polynomials with `a₀>0`; degree 0; `X⁴+X³+X²+X+1` | stability by roots equals positivity of `Δ` in all; `Δ=1,0,−1,−1`, roots `0.31±0.95i` on the right | holds | none |
| 2.2 Routh's count | 741 polynomials with all `Δ_k≠0`, either sign of `a₀`; `X³−X²+2X+1`; `2X³+X²+X+1`; `p=0` | right count equals sign changes in all, axis empty; lists `1,−1,3,1` and `2,1,−1,1`, roots `0.70±1.44i`, `0.12±0.81i`; for `p=0` Lean gives `0=0` by `roots 0 = 0`, prose is false | holds for `p≠0` | R01 |
| 2.3 Orlando | 600 rational root tuples, `n=0..6`, repeated and zero roots; `n=0,1,2,3` by hand; the route's identity `Δₙ(F)=Δₙ₋₁(f)f(−w)` checked step by step | 0 mismatches; `n=3`: `Δ₂=−(z₁+z₂)(z₁+z₃)(z₂+z₃)`; `n=0`: `1=1` with `n−1=0` in `ℕ` | holds | none |
| 2.4 degrees 2–4 | derivation from 2.1; `a₂<0, a₃<0` variant; `(X²+X+1)²`; cyclotomic quartic | `a₃Δ₂=Δ₃+a₁²a₄`; dropping `a₂>0` admits `Δ₂<0`; `8<12`; `2>1` | holds; every condition needed | none |
| 3.1 positive pairs, two reductions | 3,000 pairs for each reduction (1,353 and 1,286 positive), `c` of both signs; `(X+2,3)`; `(1,0)`; `(1,1)`; `g=0` | both sides agree in all; `(1,1)` positive, `(1,0)` not; `g=0` gives `c=0`, both sides false | holds | none |
| 3.2 Hermite–Biehler | 3,000 polynomials of degree 1–7 (1,120 stable), both signs of `a₀`; `n=1`; `X²+1`; `X⁴+X³+X` | stability equals positive pair in all; `n=1`: both sides `a₀a₁>0`; `g=0` or too few roots of `h` | holds | none |
| 4.1 Möbius transfer | 2,500 real polynomials, degree 0–5, roots on the circle and at 1 included; `X−1/2`; `X+2`; `X−1`; `0` | both sides agree in all; transforms `X/2+3/2`, `3X−1`, `2`, `0` | holds; `p(1)≠0` needed | C01 |
| 4.2 Schur–Cohn | 2,485 complex polynomials, degree 1–5, roots at 0 and on the circle included; `X−1/2`; `X²+i/2`; iterated test | both sides agree in all; transforms `3/4` and `(3/4)X`; iterated test agrees except floating ties at `|z|=1` | holds | none |
| 5.1 matrix criterion | reduction to 2.1 and 1.1 through `charpoly`; empty matrix; `(a)`; rotation generator | `charpoly=1`, no condition; `Δ₁=−a`; `X²+1`, `Δ₁=0` | holds | C02 |
| 5.2 Cayley | eigenvector computation both ways; `(1/2)`, `(2)`, `(1)`; empty matrix | `(λ+1)/(λ−1)`; `(1−μ)Av=−(1+μ)v` forces `μ≠1`; `B=(−3)`, `(3)`; `det=1` | holds | N01 |
| Layer 4 example, real quadratic | 4,000 pairs `(b,c)` | transform `(1+b+c)X²+2(1−c)X+(1−b+c)`; disc stability equals `|c|<1, |b|<1+c` in all | holds | none |

- Downstream use: Routh–Hurwitz criterion (2.1; RobustStabilityOfPolynomialFamilies takes stability and Stodola from here), 4 clauses: real `p` → Mathlib `Polynomial`; `a₀>0` → `leadingCoeff`; stable → 1.1 `IsHurwitzStable`; `Δ_k>0` → 1.3 `hurwitzDeterminant`. Stated in `Suggested.lean`.
- Downstream use: Hermite–Biehler (3.2; RobustStabilityOfPolynomialFamilies takes positive pairs and this theorem), 4 clauses: degree ≥ 1 → `natDegree`; stable → 1.1; even and odd parts → Mathlib `Polynomial.contract`, `Polynomial.divX`; positive pair → 3.1 `IsPositivePair`. Stated in `Suggested.lean`.
- Downstream use: matrix criterion (5.1; LinearSystemsAndControl leaves Routh–Hurwitz tests out of its scope), 3 clauses: `IsHurwitz` → LinearSystemsAndControl §5.1 (copied body); characteristic polynomial → Mathlib `Matrix.charpoly`; `Δ_k>0` → 1.3. Stated in `Suggested.lean`.
- Source locators checked against the text: 3 of 15 (Holtz Theorem 1, Holtz2003 line 55; Holtz Theorem 4, Holtz2003 line 166; Ameur–Helmer–Tellander Lemma 3.2, AmeurHelmerTellander2020 line 536); 12 not verifiable (below).
- Library declarations opened at the pins: 23 of Mathlib (all those on `*Needs:*` lines and in "From Mathlib", `Polynomial.roots_zero`, `List.signVariations` with its definition read) and 5 of Tau Ceti (the four of "From Tau Ceti" and `Polynomial.cauchyIndex_univ_eq_permanencesMinusVariations_signedPsc`); all exist with the stated content. No declaration about Hurwitz or Schur stability, Routh, Orlando or Schur–Cohn exists in either pinned library.
- Cross-roadmap citations resolved: 1 supplier citation (table above); 4 scope statements about LinearSystemsAndControl (5.2, 5.4), LinearQuadraticControl, LyapunovStabilityOfODEs and LinearMultistepMethods read on main and found as described.
- Overlap check: read RobustStabilityOfPolynomialFamilies, MetzlerMatricesAndPositiveSystems, OscillationMatricesAndSmallVibrations, RealRootCountingAndIsolation, LinearSystemsAndControl; `IsHurwitz`/`IsSchurStable`: LinearSystemsAndControl; the homographic transform: RealRootCountingAndIsolation, with the instance of 4.1 here (C01); Hurwitz stability, positive pairs, Hermite–Biehler: this roadmap, cited by RobustStabilityOfPolynomialFamilies and by RealRootCountingAndIsolation.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 155 roadmaps, 801 edges, 0 problem(s)`. The section check is unavailable in this checkout; the content repository's script, run on a copy of main's tree with this folder added, printed `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG`.
- Elaboration: a copy of `Suggested.lean` with each `sorry` replaced by `first | rfl | simp` elaborates its 16 definitions and fails at exactly the 17 theorems, so none closes in one tactic; the 33 elaborated signatures were compared with the README, and no binder is lost (`IsHurwitz` and `IsSchurStable` keep `[Fintype n] [DecidableEq n]`).
- Pull request text: title and description read against the head; 17 theorems and 16 definitions as stated; no sentence contradicted.
- Filed text: none found.

Source independence: 6 passages compared with 2 sources (Holtz Theorems 1, 2 and 4; Ameur–Helmer–Tellander's Schur transform, Lemma 3.2 and Theorem 3.1), none shared; largest share Gantmacher, 11 of 15 locators; its text and contents could not be read, and by the README's own locators the sections run §13, §6, §6, §6, §7, §13, §14, §1: not that book's order.

Research link: The headline criteria are the classical theory that Holtz (2003) reproves and extends to total nonnegativity of the Hurwitz matrix, and the Schur–Cohn test is the tool Ameur, Helmer and Tellander (2021) use for quadrature domains; rests on the two sources read. RobustStabilityOfPolynomialFamilies (Kharitonov) builds on it.

Scope: mainstream mathematics — Gantmacher, The Theory of Matrices II (Chelsea, 1959) and Meinsma, Systems Control Lett. 25 (1995), both verified in Holtz's bibliography; Holtz, Linear Algebra Appl. 372 (2003), venue from its DOI record. No cited author is the pull request's author.

## Not verifiable

- Gantmacher, chapter XV (locators of 1.1, 1.3, 2.1, 2.2, 2.3, 2.4, 3.1, 3.2, 5.1 and Scope): the sources service found no legal copy; the archive scan the README links was not used.
- Meinsma, Theorem 2.1, pp. 237–238 (1.2): paywalled, cited by its locator alone.
- The "Prior formalization" and "Relation to PaperLib" paragraphs: the five external repositories were not opened, so the declaration names and the comparisons are unchecked.
- Holtz's journal pages 105–110: the arXiv text carries no journal pagination.

## Source issues

- none

## For the human reviewers

- Licence: the References link a scan of Gantmacher's 1959 book at an archive and a copy of Meinsma's 1995 article on a university course page (README lines 636 and 639); the status of both copies is unsettled.
- Licence: the README says the roadmap restates results that google-deepmind's `formal-papers` (PaperLib, Apache-2.0) has in Lean and that no declaration was copied; `IsHurwitzStable` shares PaperLib's name. The repository was not opened here.
- Not tested: Gantmacher's book carries 11 of the 15 locators; neither its text nor its table of contents was read, so wording and arrangement were not compared with it.
