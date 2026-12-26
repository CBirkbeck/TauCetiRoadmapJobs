# Review of ZeroDimensionalIdeals (pull request #8265 at 0391487)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 77 changed lines since `cf28db7`. The change is a supplier addition, §2.5 (monomial ideals of truncated polynomial rings), with its Lean statement; the folder is the same as at the head the previous review read. I recomputed the membership test, the annihilator formula and the free-module count on the examples of the Checks, in the zero ring and with no variables, re-ran the dependency check, the section check and the elaboration, and re-read the consumer's citations of §2.5 at this head. There is no finding, so the folder is accepted. One small correction and two format notes do not block: one Check does not separate the wrong test from the right one. One fact about §2.5's sources is left to the human reviewers.

## C01 — The Check "the opposite monomial, not the monomial" of 2.5 uses an element that the wrong test also places outside the ideal, so it does not tell the two tests apart

A reader takes the Check (lines 355–357) as the witness that excludes testing with the monomials `x^a` instead of the opposite monomials `x^(e − 1 − a)`, but `y` does not do that. For `e = (2, 2)` and `𝔞 = (x)` the set `N(𝔞)` is `{(0, 0), (0, 1)}`. The monomial test asks `1·f = 0` and `y·f = 0`, and it rejects `y` through `a = (0, 0)`, just as the correct test rejects it through the opposite monomial `x`. The element that separates the two tests is `x ∈ (x)`: the monomial test rejects it (`1·x ≠ 0`), while the opposite monomials `xy` and `x` both kill it. Adding "and `x ∈ (x)` fails the monomial test, since `1·x ≠ 0`, while `xy` and `x` kill it" would make the Check discriminate.

## N01 — Layer 2's Dependencies paragraph (lines 377–378) does not mention 2.5

A sentence "2.5 uses Mathlib only." appended at the end of that paragraph would say what the section's *Needs:* line already says. The rule for supplier additions allows such a sentence.

## N02 — Untouched text: `README.md`, the Summary's guide to Layer 2 (lines 39–40) and the ownership paragraph of Scope and ownership do not mention the monomial ideals of truncated polynomial rings

RankTestsAndBlockApproximationPartII names this roadmap as the owner of §2.5, but neither passage lists it among what Layer 2 proves or what the roadmap owns. A supplier addition may not edit these lines, so a clause in a separate pull request would record it.

## Previous findings

The previous review (at `7d47d0b`) had no finding. Of its remarks:

- Its C01 (the Check of 2.5 does not discriminate): not repaired; the Check still reads "the element `y` is killed by the monomial `y` of the exponent `(0, 1) ∈ N(𝔞)` but lies outside `𝔞`". Raised again as C01.
- Its C02 (the description omitted the new Lean declaration): repaired. The description now reads "with the signature of ZeroDimensionalIdeals §2.5, `monomialIdeal_mem_iff_and_annihilator`, added at the end of its `Suggested.lean`".
- Its N01 and N02: not taken up; raised again under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.5 membership test `f ∈ 𝔞 ⇔ x^(e−1−a) f = 0 ∀ a ∈ N(𝔞)` | `e = (2,2)`, `𝔞 = (x)`, `f = a+bx+cy+dxy` | `N = {00, 01}`, opposites `xy, x`; `x f = ax + cxy = 0` ⇔ `a = c = 0`; so test set `span{x, xy} = (x)` | holds | none |
| 2.5 annihilator `= span{x^(e−1−a) : a ∈ N}` | `e = (2,2)`, `𝔞 = (x)`, `(x, y)` | `(x)`: `gx = 0` ⇔ `g₀₀ = g₀₁ = 0`, `span{x, xy}` = formula. `(x,y)`: `K·xy` both ways | holds | none |
| 2.5 annihilator, general argument | any `e ≥ 1`, monomial `𝔞` | `x^b` kills `𝔞` ⇔ no box `c ∈ 𝔞` with `c ≤ e−1−b` ⇔ `x^(e−1−b) ∉ 𝔞` ⇔ `e−1−b ∈ N` | holds | none |
| 2.5 / Lean, junk exponent `e i = 0` | `e = (0, 2)` | `1 ∈ I`, `A = 0`; `N = ∅`; test `True ↔ True`; annihilator `⊤ = ⊥ = span ∅` | holds | none |
| 2.5 / Lean, no variables | `σ = ∅`, `S = ∅`, `S = {0}` | `A = K`; `S = ∅`: `N = {0}`, opposite `1`, `f = 0 ↔ f = 0`, annihilator `K = span{1}`; `S = {0}`: `N = ∅`, annihilator `0` | holds | none |
| 2.5 / Lean, generator outside the box | `e = (2,2)`, `S = {(2,0)}` | `mk(x²) = 0`, `𝔞 = 0`, `N` = box, annihilator `A_e` = span of four opposites | holds | none |
| 2.5 Check, three variables | `e = (2,2,2)`, `𝔞 = (x,y,z)`, `F = A_e²` | `N = {000}`; kernel of `·xyz` = 7 non-constant monomials; annihilator `K·xyz`; `dim F/𝔞F = 2 = 2·1` | holds | none |
| 2.5 Check, monomial generation needed | `e = (2,2)`, `𝔞 = (x − y)`, also characteristic 2 | `x(x−y) = −xy`, `y(x−y) = xy`; `g(x−y) = a(x−y) + (c−b)xy`, annihilator `span{x+y, xy}`, dim 2; monomial formula gives dim 3 | Check true | none |
| 2.5 Check, opposite vs monomial | `e = (2,2)`, `𝔞 = (x)`, `f = y`, `f = x` | monomial test on `y`: `1·y ≠ 0`, out (right answer); on `x`: `1·x ≠ 0`, out (wrong, `x ∈ 𝔞`) | `y` does not separate | C01 |
| 2.5 free-module bullet | `e = (2,2)`, `𝔞 = (x)`, `ρ = 2` | `dim F/𝔞F = 2·dim A/(x) = 2·2 = 4 = ρ·#N` | holds | none |
| 2.5 locality, `e i ≥ 1` | `e = (2,2)`; `e = (0,1)` | non-units `(x,y)`, dim 3, `(1+x)⁻¹ = 1 − x`; `e = (0,1)`: `A = 0`, not local | holds | none |
| Consumer use, RankTestsAndBlockApproximationPartII §2.4, `e = (m,B)` | `m = B = 2`, `κ = (1,0)`, `r = 1` | `I_κ = (t, x)`, `N = {(0,0)}`; `r·#N = 1 = r·Σκ̂ = 1·(1+0)`; test `xt·v = 0` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.5 | no roadmap (*Needs:* Mathlib only) | — | — | the consumer's citation of §2.5 is checked under Downstream use |

- Source locators: 0 in the changed text; §2.5 cites no source and derives its statement in its route from the Mathlib declarations on its *Needs:* line, as the rule for supplier additions allows. The seeded sample's other targets (1.1–5.3) lie in text the change neither touches nor affects, and were not re-verified.
- Library declarations opened at the pin: 4, all present: `MvPolynomial.mem_ideal_span_monomial_image` (`Mathlib/RingTheory/MvPolynomial/Ideal.lean`), `MvPolynomial.basisMonomials` (`Mathlib/RingTheory/MvPolynomial/Basic.lean`), `IsNilpotent.isUnit_add_left_of_commute` (`Mathlib/RingTheory/Nilpotent/Basic.lean`), `IsLocalRing.of_nonunits_add` (`Mathlib/RingTheory/LocalRing/Basic.lean`, `[Nontrivial R]`). The library near-matches list has no same-name hit; the duplication search of the previous review (no annihilator statement for monomial ideals in Mathlib or Tau Ceti) stands, the folder and the pins being the same.
- Downstream use: RankTestsAndBlockApproximationPartII §2.4, 5 clauses: `A_(m,B) = A_e`, `e = (m, B)`, `m, B ≥ 1` → ZeroDimensionalIdeals §2.5 setup; `I_κ`, `I′_n` generated by monomials → §2.5's `𝔞`; `J` free of rank `r` → RankTestsAndBlockApproximationPartII §2.3(a); `stair_κ(J) = I_κ·J` → its §2.1 and §2.4 route; the test and `dim F/𝔞F = ρ·#N(𝔞)` → §2.5 second bullet. Re-read at this head: the one line of the consumer changed since the previous review (its opening list, on what the formal library proves) asserts nothing of §2.5 beyond its title.
- Overlap check: read MultivariateSignDetermination, GroebnerEliminationAndBezout, ComprehensiveGroebnerSystemsAndCovers, GroebnerGeometry, ToricIdealsAndMarkovBases; nothing shared: none states annihilators of monomial ideals in `K[x]/(x_i^(e_i))`. The open revision of those roadmaps that also touches this folder merges cleanly with this head.
- Checks: dependency check `depcheck: 144 roadmaps, 717 edges, 0 problem(s)`, no UPWARD or CYCLE line; section check `sections: 0 finding(s) against cf28db735f91 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed, the supplier-gap check included. Nothing outside the pull request's three roadmap folders changes. `metadata.toml` has `core = true` and is untouched.
- Lean: `Suggested.lean` elaborates with `lake env lean`, 14 `sorry` warnings and nothing else. The elaborated type of `monomialIdeal_mem_iff_and_annihilator` keeps `[Fintype σ] [Field K]` and agrees with the README's generality (every `e`, every `S`). The file is byte-identical to the one the previous review probed with `simp` (goal left open), so the probe was not run again. No `set_option`, no sorry'd data.
- Record: 77 insertions and 0 deletions; no layer, heading, item or declaration of the merge base is removed or renumbered. The new id 2.5 follows 2.4 at the end of Layer 2. No unit's fingerprint changes.
- Filed text: none found.

Source independence: changed passages only; 5 passages compared (the §2.5 setup, statement, route and Checks, and the docstring of `monomialIdeal_mem_iff_and_annihilator`) with 1 source (Miller, arXiv math/9812095, §2, as read in the previous review), no wording shared. §2.5 cites no source, so there is no locator share. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap's Layers 2–5 are the eigenvalue and Stickelberger theorems, the trace-form count of real solutions and the shape lemma for zero-dimensional ideals: Cox (2020), Basu–Pollack–Roy (2006), Cox–D'Andrea (2023) and Sturmfels (2002), per the README's References. §2.5 is the Gorenstein duality of the monomial complete intersection, Miller (1998) Theorem 2.1, which RankTestsAndBlockApproximationPartII §2.4 uses. This rests on the README and Miller §2.

Scope: mainstream mathematics — commutative algebra. Cox–D'Andrea was accepted by Mathematics of Computation (arXiv v2 record, read). Sturmfels is CBMS 97 (DOI resolves to AMS). Basu–Pollack–Roy is Springer 2006 (DOI). The added §2.5 is the duality of `(X_i^(e_i))` that Miller, arXiv math/9812095, Theorem 2.1, states in colon form; it is not the author's own.

## Not verifiable

- Cox–Little–O'Shea, *Ideals, Varieties, and Algorithms*, Ch. 5 §3 Thm 6, and *Using Algebraic Geometry*, Prop. 2.7: untouched text; Springer books, not readable legally.
- Basu–Pollack–Roy (2006), Theorem 4.100, pp. 151–152 (the locator of §3.3): Springer, paywalled; untouched by this change.
- A refereed statement of §2.5 (for instance Peskine–Szpiro, Invent. Math. 1974, on double colons by a complete intersection): no legal copy was found in the previous review; not sought again.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- **Not tested.** §2.5 (`TauCetiRoadmap/ZeroDimensionalIdeals/README.md`, lines 309–366) cites no source, which supplier additions allow. The one text read that states it, Miller arXiv math/9812095 Theorem 2.1, has no journal reference on arXiv; no refereed statement was read.
