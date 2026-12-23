# Review of ZeroDimensionalIdeals (pull request #8265 at 7d47d0b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 77 changed lines since `cf28db7`. The change is a supplier addition, §2.5 (monomial ideals of truncated polynomial rings), with its Lean statement. Its membership test, annihilator formula, quotient basis and free-module count are correct: I computed them on the examples of its Checks, in the zero ring and with no variables. Its Lean statement elaborates and agrees with the README in generality, and it states exactly what RankTestsAndBlockApproximationPartII §2.4 uses. Mathlib, Tau Ceti and the other roadmaps do not already state it. There is no finding, so the folder is accepted. Two small corrections and two format notes do not block: one Check does not separate the wrong test from the right one, and the description says nothing else in the folder changes. One fact about §2.5's sources is left to the human reviewers.

## C01 — The Check "the opposite monomial, not the monomial" of 2.5 uses an element that the wrong test also places outside the ideal, so it does not tell the two tests apart

A reader takes the Check (lines 355–357) as the witness that excludes testing with the monomials `x^a` instead of the opposite monomials `x^(e − 1 − a)`, but `y` does not do that. For `e = (2, 2)` and `𝔞 = (x)` the set `N(𝔞)` is `{(0, 0), (0, 1)}`. The monomial test asks `1·f = 0` and `y·f = 0`, and it rejects `y` through `a = (0, 0)`, just as the correct test rejects it through the opposite monomial `x`. The element that separates the two tests is `x ∈ (x)`: the monomial test rejects it (`1·x ≠ 0`), while the opposite monomials `xy` and `x` both kill it. For the annihilator, the monomial variant gives `span{1, y}` instead of `(x) = span{x, xy}`. Adding "and `x ∈ (x)` fails the monomial test, since `1·x ≠ 0`, while `xy` and `x` kill it" would make the Check discriminate.

## C02 — The description says that nothing but new README sections changes in ZeroDimensionalIdeals, but its `Suggested.lean` gains a declaration

The description reads: "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". For this folder the head also adds `monomialIdeal_mem_iff_and_annihilator` at the end of `TauCetiRoadmap/ZeroDimensionalIdeals/Suggested.lean`, for §2.5. A correct version would be: "new sections at the end of a layer (ZeroDimensionalIdeals §2.5 also gets its declaration `monomialIdeal_mem_iff_and_annihilator` at the end of that roadmap's `Suggested.lean`), cited from this roadmap; nothing else in those folders changes".

## N01 — Layer 2's Dependencies paragraph (lines 377–378) does not mention 2.5

A sentence "2.5 uses Mathlib only." appended at the end of that paragraph would say what the section's *Needs:* line already says. The rule for supplier additions allows such a sentence.

## N02 — Untouched text: `README.md`, the Summary's guide to Layer 2 (lines 39–40) and the ownership paragraph of Scope and ownership (lines 744–748) do not mention the monomial ideals of truncated polynomial rings

RankTestsAndBlockApproximationPartII names this roadmap as the owner of §2.5, but neither passage lists it among what Layer 2 proves or what the roadmap owns. A supplier addition may not edit these lines, so a clause in a separate pull request would record it.

## Previous findings

The previous review of this folder (at head `c9802d9` of an earlier pull request) had no finding. Its four remarks, all in text this pull request does not touch, are repaired at this head by text already on `main`:

- Its C01 (Cox's setting at 2.2 and 2.3): repaired. 2.2 now reads "Cox (2020), Theorem 1.1, p. 1 (statement only), works over any base field and takes the points and eigenvalues over its algebraic closure", and 2.3 says the same of Theorem 1.2.
- Its C02 (Cox's sign convention at 2.3): repaired. 2.3 now reads "Cox writes the formula for `det(m_f − X)`. See Conventions for the sign change".
- Its N01 (proof of Cox's Theorem 4.1 on p. 6 only): repaired in 3.1 ("statement and proof on p. 6") and in the References.
- Its N02 (locator of Sturmfels's degree-8 eliminant): repaired. The Check of 4.2 now gives "Sturmfels (2002), §2.1, p. 14".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.5 membership test `f ∈ 𝔞 ⇔ x^(e−1−a) f = 0 ∀ a ∈ N(𝔞)` | `e = (2,2)`, `𝔞 = (x)`; `f = x, y, xy` | `N = {00, 01}`, opposite monomials `xy, x`; `x`: `0, 0` → in; `y`: `0, xy ≠ 0` → out; `xy`: `0, 0` → in; `(x) = span{x, xy}` | holds | none |
| 2.5 annihilator `= span{x^(e−1−a) : a ∈ N}` | `e = (2,2)`, `𝔞 = (x)` and `(x, y)` | `(x)`: formula `span{xy, x}`; direct `xg = 0` ⇔ `g₀₀ = g₀₁ = 0` → `span{x, xy}`. `(x,y)`: `K·xy` both ways | holds | none |
| 2.5 / Lean, junk exponent `e i = 0` | `e = (0, 2)` | `X₀^0 = 1 ∈ I`, `A = 0`; `N = ∅` (`a 0 < 0` impossible); test `True ↔ True`; annihilator `⊤ = ⊥ = span ∅` | holds | none |
| 2.5 / Lean, no variables | `σ = ∅`, `S = ∅` and `S = {0}` | `A = K`, box `{0}`; `S = ∅`: `N = {0}`, opposite monomial `1`, test `f = 0 ↔ f = 0`, annihilator `K = span{1}`; `S = {0}`: `N = ∅`, annihilator `0` | holds | none |
| 2.5 / Lean, generator outside the box | `e = (2,2)`, `S = {(2,0)}` | `mk(x²) = 0`, `𝔞 = 0`, `N` = whole box, annihilator `A_e = span` of all four opposite monomials | holds | none |
| 2.5 Check, three variables | `e = (2,2,2)`, `𝔞 = (x,y,z)`, `F = A_e²` | `N = {000}`; kernel of `·xyz` = 7 non-constant monomials = `𝔞`, dim 7; annihilator `K·xyz`; `dim F/𝔞F = 2 = 2·1` | holds | none |
| 2.5 Check, monomial generation needed | `e = (2,2)`, `𝔞 = (x − y)` | `𝔞 = span{x−y, xy}`; `g(x−y) = a x − a y + (b−c)xy` → annihilator `span{x+y, xy}`, dim 2; monomial formula with `N = {00,10,01}` gives dim 3 | Check true | none |
| 2.5 Check, opposite vs monomial | `e = (2,2)`, `𝔞 = (x)`, `f = y` and `f = x` | wrong test on `y`: `1·y ≠ 0` → out (right); on `x`: `1·x ≠ 0` → out (wrong, `x ∈ 𝔞`) | `y` does not separate | C01 |
| 2.5 free-module bullet | `e = (2,2)`, `𝔞 = (x)`, `ρ = 2` | `𝔞F = 𝔞²`; `dim F/𝔞F = 2·dim A/(x) = 2·2 = 4 = ρ·#N` | holds | none |
| 2.5 locality, `e i ≥ 1` | `e = (2,2)`; `e = (0,1)` | non-units `(x,y)`, dim 3; `(1+x)⁻¹ = 1 − x`; `e = (0,1)`: `A = 0`, not local | holds | none |
| Consumer use, RankTestsAndBlockApproximationPartII §2.4 with `e = (m,B)` | `m = B = 2`, `κ = (1,0)`, `r = 1` | `I_κ = (t, x)`, `N = {(0,0)}`; `r·#N = 1 = r·Σκ̂ = 1·(1+0)`; test `xt·v = 0`, as its Check says | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.5 | no roadmap (*Needs:* Mathlib only) | — | — | the consumer's citation of §2.5 is checked under Downstream use |

- Source locators: §2.5 cites no source and derives its statement in its route from the Mathlib declarations on its *Needs:* line, as the rule for supplier additions allows. For the scope test I read Miller, arXiv math/9812095v1, §2, Theorem 2.1 with its proof (Mil98 lines 336–344): `(m^(a+1) : I^[a]) = I + m^(a+1)`, the colon form of the annihilator statement read through Alexander duality. I also read the arXiv record of Cox–D'Andrea (v2: "Accepted for publication at Mathematics of Computation"). The seeded sample's other targets (1.1–5.3) lie in text the change neither touches nor affects, and were not re-verified.
- Library declarations opened at the pin: 4, all present with the hypotheses the route uses: `MvPolynomial.mem_ideal_span_monomial_image` (`Mathlib/RingTheory/MvPolynomial/Ideal.lean`), `MvPolynomial.basisMonomials` (`Mathlib/RingTheory/MvPolynomial/Basic.lean`), `IsNilpotent.isUnit_add_left_of_commute` (`Mathlib/RingTheory/Nilpotent/Basic.lean`) and `IsLocalRing.of_nonunits_add` (`Mathlib/RingTheory/LocalRing/Basic.lean`, `[Nontrivial R]`). A search of the pinned Mathlib and Tau Ceti for annihilators of monomial ideals, socles and Gorenstein duality found no statement of §2.5. `MvPolynomial.restrictSupportIdeal` is the monomial ideal of an upper set and has no annihilator statement.
- Downstream use: RankTestsAndBlockApproximationPartII §2.4 (staircase and tail quotients and their opposite-monomial tests), 5 clauses: `A_(m,B) = A_e` with `e = (m, B)`, `m, B ≥ 1` → ZeroDimensionalIdeals §2.5 setup; `I_κ`, `I′_n` generated by monomials → §2.5's `𝔞`; `J` free of rank `r` → RankTestsAndBlockApproximationPartII §2.3(a); `stair_κ(J) = I_κ·J` → its §2.1 module structure and §2.4 route; the test and `dim F/𝔞F = ρ·#N(𝔞)` → §2.5 second bullet. The consumer's contract text (its README, Exact supplier contracts, From ZeroDimensionalIdeals) matches §2.5 clause for clause.
- Overlap check: read MultivariateSignDetermination, GroebnerEliminationAndBezout, ComprehensiveGroebnerSystemsAndCovers, MultivariateResultantsAndDiscriminants (open), CommutingMatricesAndSchursBound (open), and also MacaulayHilbertFunctions, GroebnerGeometry and JetSchemesAndArcSpaces for monomial ideals and truncated rings. Nothing is shared: no roadmap on main or open states annihilators of monomial ideals in `K[x]/(x_i^(e_i))`. MacaulayHilbertFunctions excludes complete intersections, and JetSchemesAndArcSpaces has one-variable truncated rings only. Ownership against the open pull requests was checked with the repository's search over their heads.
- Checks: dependency check `depcheck: 96 roadmaps, 414 edges, 0 problem(s)`, with no UPWARD or CYCLE line; section check `sections: 0 finding(s) against cf28db735f91 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed, the supplier-gap check included. Nothing outside the pull request's three roadmap folders changes.
- Lean: `Suggested.lean` elaborates with `lake env lean`, with 14 `sorry` warnings and nothing else. The elaborated type of `monomialIdeal_mem_iff_and_annihilator` keeps `[Fintype σ] [Field K]` and agrees with the README's generality (every `e`, every `S`). A one-tactic `simp` probe leaves the goal open, so the declaration is not padding. It is a whole declaration at the end of the file, uses no `set_option` and has no sorry'd data.
- Record: 77 insertions and 0 deletions, so no layer, heading, item or declaration of the merge base is removed or renumbered. The new id 2.5 follows 2.4 at the end of Layer 2. No unit's fingerprint changes.
- Filed text: none found.

Source independence: changed passages only; 5 passages compared (the §2.5 setup, statement, route and Checks, and the docstring of `monomialIdeal_mem_iff_and_annihilator`) with 1 source (Miller math/9812095, §2), no wording shared: Miller states the colon identity through Alexander duals, and §2.5 states it as a membership test and an annihilator in `A_e`. §2.5 cites no source, so there is no locator share. No layer is added, removed or reordered, so the arrangement was not compared again.

Research link: the roadmap's Layers 2–5 are the eigenvalue and Stickelberger theorems, the trace-form count of real solutions and the shape lemma for zero-dimensional ideals: Cox (2020), Basu–Pollack–Roy (2006), Cox–D'Andrea (2023) and Sturmfels (2002), per the README's References. §2.5 is the Gorenstein duality of the monomial complete intersection, Miller (1998) Theorem 2.1, which RankTestsAndBlockApproximationPartII §2.4 uses. This rests on the README and Mil98 §2.

Scope: mainstream mathematics — commutative algebra. Cox–D'Andrea was accepted by Mathematics of Computation (arXiv v2 record, read). Sturmfels is CBMS 97 (DOI resolves to AMS). Basu–Pollack–Roy is Springer 2006 (DOI). The added §2.5 is the duality of `(X_i^(e_i))` that Miller, arXiv math/9812095, Theorem 2.1, states in colon form; it is not the author's own.

## Not verifiable

- Cox–Little–O'Shea, *Ideals, Varieties, and Algorithms*, Ch. 5 §3 Thm 6, and *Using Algebraic Geometry*, Prop. 2.7: the README says they were not consulted. They are in untouched text, Springer books not in the cache.
- Basu–Pollack–Roy (2006), Theorem 4.100, pp. 151–152 (the locator of §3.3): Springer, paywalled; untouched by this change.
- Peskine–Szpiro, *Liaison des variétés algébriques I* (Invent. Math. 1974), the refereed source for double colons by a complete intersection: the sources service found no legal copy. Miller's preprint was read instead, for the scope test only.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- **Not tested.** §2.5 (`TauCetiRoadmap/ZeroDimensionalIdeals/README.md`, lines 309–366) cites no source, which supplier additions allow. The one text read that states it, Miller arXiv math/9812095 Theorem 2.1, has no journal reference on arXiv; no refereed statement was read.
