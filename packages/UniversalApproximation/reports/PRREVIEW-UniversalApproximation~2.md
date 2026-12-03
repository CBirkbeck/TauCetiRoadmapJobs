# Review of UniversalApproximation (pull request #3507 at 9124049)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 384 changed lines since `4fb50d2`. Accepted: the new section 2.3 (ridge functions with prescribed directions), its four theorems, two corollaries, 22 Checks and four routes were recomputed, including the degenerate cases `E = {0}`, `Ω = ∅`, `Ω = {0}`, `m = 0` and `c = 0`, and nothing was found false; the criterion, the duality, the union and finite-set corollaries and the case of the plane were read in Lin and Pinkus (1993) and in Pinkus's 1999 survey, and the four new Lean statements elaborate and say what the README says. There are three small corrections and three format notes, none blocking; all three corrections and one note concern text this pull request did not write. Pinkus's 2015 book, the only source 2.3 gives locators into, could not be read, which is left to the human reviewers.

## C01 — Untouched text: three boundary bullets of "Scope and ownership" say that roadmaps now on main are "not on main"

In `TauCetiRoadmap/UniversalApproximation/README.md`, "Scope and ownership", lines 751, 754 and 757, RobustnessCertificates, PolynomialInterpolationAndBestApproximation and StatisticalLearningTheory are each described as "an open roadmap, not on main". All three folders are on main at the merge base of this pull request, so a reader is told the opposite of the present state. Dropping the parenthesis in each bullet is enough; the roadmap's name and what it treats carry the boundary. For a separate pull request.

## C02 — Untouched text: Pinkus, pp. 179–181, does not discuss a dependence on the dimension "through the constant"

In the citation that closes the statement of 4.5 (README lines 679–680) the survey is said to discuss Barron's result "and its dependence on the dimension through the constant". Those pages contain Makovoz's Theorems 6.12 and 6.13, a sketch of Barron's argument and the remark that his estimate had the form `C r^(−1/2)` (Pinkus1999 lines 1499–1502); the constant is not analysed. Smallest change: "Pinkus, pp. 179–181, sketches Barron's argument and records his rate `C r^(−1/2)`". For a separate pull request.

## C03 — Untouched text: "Downstream consumers" says a ReLU-expressivity roadmap "can copy" `ShallowNet`

The first bullet of "Downstream consumers" (README line 721) invites a second definition of an object this roadmap owns, and ReLUNetworkExpressivity, now on main, does not do that: it says it treats no density statement and builds its networks on Tau Ceti's perceptron. Smallest change: "can cite `ShallowNet` and `ShallowNet.eval` as" in place of "can copy … for". For a separate pull request.

## N01 — The new boundary bullet dates itself with "(on main)"

In "Scope and ownership" the new bullet reads "GenericDoublePointInterpolation (on main)"; the roadmap's name and the sentence on what it computes would do without the status, which is the kind of remark C01 shows going stale.

## N02 — Section 2.3 could give an open locator beside each one into the book

Every locator of 2.3 points into *Ridge Functions* (2015), which is not openly readable. The same statements are in Lin and Pinkus, *Fundamentality of ridge functions* (J. Approx. Theory 75, 1993), which is on Pinkus's own page: the criterion is Theorem 2.1 (pp. 297–299), the passage from degree `m` to lower degrees Proposition 3.1 (p. 299), the union Proposition 3.2 (pp. 299–300), finitely many directions Corollary 3.3 (p. 300), infinitely many lines in the plane the case `d = 1`, `n = 2` of Proposition 3.4 (p. 300), and the equivalence with arbitrary polynomials vanishing on `L(Ω)` Proposition 3.5 (pp. 300–301). Adding these would let a reader check 2.3 without the book.

## N03 — Untouched text: two Checks worded loosely

The first Check of 4.1 (README line 577) reports "300 random finite sets … to `10⁻⁹`", an experiment a reader cannot recompute; a computed instance (`G = {0, 1}`, `f = 1/2`, `k = 1`: mean `1/4 = (1/2 − 1/4)/1`) would do the same work. The first Check of 3.4 (line 516) says "networks are cubic polynomials" where 1.3 gives polynomials of degree at most `3`. For a separate pull request.

## Verified sound

Earlier review (of the pull request that added this roadmap): it had no finding. Its two small corrections and three format notes are in text this change does not touch and are not repaired; they are C01–C03 and N03 above (its note on "an open roadmap, not on main" is now a correction, the three roadmaps having merged).

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.3 `ridgeSpan` and its API | `Ω = ∅`; `Ω = {0}`; `Ω' = λΩ` with `λ = 0`; union | `{0}`; constants; `h(⟪0·a, x⟫) = h(0)`, a ridge function in direction `a`; span of a union is the sum | agrees; `L(∅) = ∅`, `L({0}) = {0}` | none |
| 2.3 `NoHomogeneousVanishingOn` and its API | `Ω = ∅` (`q = 1`); `E = {0}`; `Ω = {0}` in `ℝ` (`q = X₀`); `p(λa) = ∑ λʲ pⱼ(a)`; `q₁q₂` on a union | fails; holds iff `Ω ≠ ∅`; fails; all `pⱼ(a) = 0`; nonzero product vanishes | agrees with Lin–Pinkus Props 3.2, 3.5 | none |
| 2.3 first theorem (powers of linear forms) | `m = 0`, `Ω = ∅` and `Ω ≠ ∅`; `c = 0`, `m ≥ 1`; `E = {0}`; `Ω = {e₀, e₁, e₀+e₁}`, `m = 3`, `c = (1,2)` | `1 ∉ span ∅` and `q = 1` gives `1 ≠ 0`; both true; both true; `X₀X₁(X₀−X₁)(1,2) = −2 ≠ 0` | iff holds both ways; pairing `⟨q, ℓₐ^m⟩ = ∑ k! qₖ (m!/k!) aᵏ = m! q(a)` | none |
| 2.3 second theorem (ridge polynomials) | `m = 0`; `Ω = {0}`, `m ≥ 1`; `E = {0}`, `Ω = ∅`, `m ≥ 1`; six directions in `ℝ³`, `m = 2`; five directions | both sides say `Ω ≠ ∅`; span is constants and `X₀^m` vanishes: both fail; left fails, right holds (so `Nontrivial E` needed, and present in Lean); `aᵢᵢ = 0` then `aᵢⱼ = 0`; 5 conditions on 6 coefficients | agrees | none |
| 2.3 third theorem (Vostrecov–Kreines, headline) | `E = {0}` with `Ω = ∅`, `{0}`; `E = ℝ`; `Ω = {e₀, e₁}` in `ℝ²`; hyperplane sphere | not dense / fails; dense / holds; dense iff `Ω ∌` only `0`; corner functional `0` on `g(x₀)+h(x₁)`, `4` on `x₀x₁`, distance `1`; values at `0` and `v` equal, distance `1/2` | agrees with Lin–Pinkus Thm 2.1 and Pinkus1999 Thm 3.2; "only if" route: `q(∂)q = ∑ k! qₖ² > 0` | none |
| 2.3 fourth theorem (plane) | `Ω = ∅`; `Ω = {0}`; `k` lines; `Ω = {(1,k)}` | image empty, not dense; `X₁` vanishes at `0`; `X₁∏(aⱼ₁X₀ − aⱼ₀X₁)` of degree `k+1` vanishes at `λaⱼ`; a form of degree `m` has at most `m` zero lines | agrees with Lin–Pinkus Prop 3.4 (`d = 1`, `n = 2`) | none |
| 2.3 corollaries | union; finitely many lines in dimension `≥ 2`; dimension 1 | third theorem with the union property; product of linear forms and one more for `Ω ⊆ {0}`; one nonzero direction is dense, so "at least 2" is needed | agrees with Lin–Pinkus Prop 3.2, Cor 3.3 | none |
| 2.3 Checks (22) | each recomputed | `((x₀+x₁)² − x₀² − x₁²)/2 = x₀x₁`; binary forms of degree `m`: `m+1` coefficients, `m` conditions leave dimension 1, `m+1` leave 0; open cone contains a box | all true | none |
| 2.1 (cited by the change) | new sentence pointing to 2.3 | Pinkus1999 line 493: Theorem 3.2, p. 155, is the criterion for a set of directions | agrees | none |
| Summary, fifth headline | dimension 1; dimension 2 | finite `Ω ∋ a ≠ 0` dense in dimension 1, so "at least two" is needed and stated; infinitely many lines suffice | agrees with 2.3 | none |

- Source locators checked against the text: Pinkus1999 Theorem 3.2, p. 155 (line 493); Lin–Pinkus 1993 Theorem 2.1, Propositions 3.1, 3.2, 3.4, 3.5, Corollary 3.3 and its bibliography entries for Vostrecov–Kreines (Dokl. 140, 1961) and Logan–Shepp (lines 84–229, 565–573). The 17 locators into *Ridge Functions* were not read; the publisher's chapter pages (Ch. 1 pp. 1–11, Ch. 5 pp. 36–59, Ch. 6 pp. 60–76) contain every page cited.
- Library declarations opened at the pin: the 20 Mathlib names of the 2.3 contract, each in the file named (for example `MvPolynomial.funext_set`, `Mathlib/Algebra/MvPolynomial/Funext.lean` line 57; `Submodule.exists_dual_map_eq_bot_of_notMem`, `Mathlib/LinearAlgebra/Dual/Lemmas.lean` line 350; `MvPolynomial.IsHomogeneous.aeval`, `Mathlib/RingTheory/MvPolynomial/Homogeneous.lean` line 285; `Finset.sum_pow_eq_sum_piAntidiag`, `Mathlib/Data/Nat/Choose/Multinomial.lean` line 351; `Polynomial.card_roots'`, `Mathlib/Algebra/Polynomial/Roots.lean` line 78).
- Duplication by object: no ridge function, direction-set criterion or duality of powers of linear forms with forms vanishing at points in the pinned Mathlib or Tau Ceti, on main or at any open head. Record: no layer, item or heading of the README at the merge base is removed or renumbered; one heading (2.3) added.
- Cross-roadmap mentions resolved: GenericDoublePointInterpolation (main; its summary matches the new bullet); none is a supplier.
- Dependency check output: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `TauCetiRoadmap/UniversalApproximation/Suggested.lean`: eleven `sorry` warnings and the `#check` output, nothing else. The elaborated signatures of the six new declarations were compared with the README: no binder lost, same generality (`[Nontrivial E]` on the second theorem, `finrank = 2` on the fourth). One-tactic probe (`simp`, `rfl`, `simp` with the two definitions unfolded, `exact?`) on a copy: all four new theorems remain open.
- The pull request's title and description were read against the head: the counts (4 theorems, 2 definitions, 22 Checks, 11 `sorry`), the sections edited, the pins and the supplier list agree.
- The automatic checks all passed on this head; none set aside.

Overlap check: read ReLUNetworkExpressivity, RobustnessCertificates, Neuromanifolds, EchoStatesAndRandomFeatures, LinearAutoencodersAndPCA, EquivariantLayersAndConvolutionalNetworks, ParametricApproximationAndModelReduction, GenericDoublePointInterpolation; nothing shared (ridge functions with a direction set and their density criterion are stated here only).

Source independence: changed passages only; 7 passages compared with 2 sources (Pinkus1999, Lin–Pinkus 1993), none shared; largest share *Ridge Functions* (2015), 17 of 35 locators, whose text and table of contents could not be read; arrangement not compared (the change adds, removes and reorders no layer).

Research link: Section 2.3 is the density theorem of Vostrecov and Kreines (1961) in the form of Lin and Pinkus (1993), with the plane case of Logan and Shepp (1975); Layers 1–3 are Leshno, Lin, Pinkus and Schocken (1993), Layer 4 Barron (1993). Rests on Pinkus1999 lines 488–497 and Lin–Pinkus 1993, Theorem 2.1.

## Not verifiable

- Allan Pinkus, *Ridge Functions* (Cambridge University Press, 2015): the publisher's page is not open and the author's page links only to it. Unverified: the item numbers and pages of all 17 locators of 2.3 and of the scope paragraph (Kroó's theorem as Theorem 6.8, p. 67). Each statement was checked by its own route and, where it has one, against its counterpart in Lin–Pinkus 1993.
- Vostrecov and Kreines (1961) and Logan and Shepp (1975) were read only through Lin and Pinkus's report of them.

## Source issues

- none

## For the human reviewers

- Not tested: *Ridge Functions* (Pinkus, 2015) holds 17 of the README's 35 source locators, all in the new 2.3, and could not be read; its wording and table of contents were not compared with the roadmap.
- Scope: the description of the pull request asks whether 2.3 belongs in this roadmap or in a small separate one; the README's layer guide places it as the density question for ridge functions with restricted directions.
