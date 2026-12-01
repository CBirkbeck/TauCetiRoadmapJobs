# Review of CommutativityTheoremsForRings (pull request #3401 at 34adfa1)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair is correct. The Summary and 3.2 now conclude "a field when `0 ≠ 1`", the route of 3.2 treats the one-element ring first, and the contract of `Finite.isDomain_to_isField` states nontriviality; the Lean file is unchanged and elaborates with `sorry` as its only warning. There is one small correction (the degree-one case of the monomial step in the route of 3.1) and no format note, neither blocking. The three Canadian Journal papers remain unread, which with three scope or licence facts is left to the human reviewers.

## C01 — The monomial step in the route of 3.1 is stated for every degree below `d₁ + d₂ + d₃`, but it has no meaning in degree one

In the route of 3.1 (lines 429–431), "every monomial of degree `i` below `d₁ + d₂ + d₃` lies in `M_(i−1) · M₁`" includes `i = 1`, where `M₀` is not defined, and the step "write `m₂ = s t`" is then used also when `d₂ = 1`. The source states the inclusion for `2 ≤ i ≤ d − 1` only (Ban25 lines 24261–24262) and itself passes over `d₂ = 1` (see Source issues). The result is unaffected: for `d₂ = 1` the middle monomial is in the nucleus, or equals `a` or `b` and so one of the two outer arguments, and the associator is `0` either way.

The smallest change: write "of degree `i` with `2 ≤ i < d₁ + d₂ + d₃`", and add a clause for `d₂ = 1` (for instance "if `d₂ = 1` then `m₂` is nuclear or equal to `m₁` or `m₃`, and the associator is `0`").

## Previous findings

- R01 — repaired: "associative and commutative, hence a field when `0 ≠ 1`. The one-element ring satisfies the hypotheses and is not a field; Banakh's rings have `0 ≠ 1`"; the route opens with the case `0 = 1`.
- C01 (small correction of the previous report) — repaired, with the degree-one case left open (C01 above): "every monomial of degree `i` below `d₁ + d₂ + d₃` lies in `M_(i−1) · M₁`, because associators of smaller total degree vanish".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.2 `artin_zorn` (README statement, Summary bullet) | one-element ring; `𝔽₂`; subring `A ∋ 0, 1` with `0 ≠ 1` | zero ring: hypotheses vacuous, associative and commutative, not a field, now excluded; `a x = 0`, `a ≠ 0` gives `x = 0`, so `A` a domain | holds; README equals source (Ban25 line 24033, 24283) and Lean concludes only associativity and commutativity | none |
| 3.1 `artin` (route step changed) | `i = 2`; `i = 3`; `i = 1`; `d₂ = 1` | `M₂ = M₁·M₁`; `s (x y) = (s x) y` since degrees sum to `3 < d`; `M₀` undefined; `m₂ ∈ {a, b}` repeats `m₁` or `m₃`, associator `0` | holds for `2 ≤ i < d`; theorem unaffected | C01 |
| Contract of `Finite.isDomain_to_isField` | zero ring; `𝔽₂` | declaration takes `[Finite D] [Ring D] [IsDomain D]`, concludes `IsField D`; zero ring is not `IsDomain` | contract as now worded matches the pin | none |

The rows of the other statements stand as in the previous review, of `4ccb6fa`.

- Source locators checked against the text: 4 (Ban25 line 24033, ring axioms with `0 ≠ 1`; lines 24227–24228, Theorem 30.3.1 on printed p. 483; lines 24261–24272, the claim and its use, printed p. 484; lines 24283–24295, Theorem 30.3.3, printed p. 484).
- Library declarations opened at the pin: `Finite.isDomain_to_isField` (`Mathlib/RingTheory/LittleWedderburn.lean`, line 176), `isCyclic_subgroup_units` (`Mathlib/RingTheory/IntegralDomain.lean`, line 150).
- Cross-roadmap citations resolved: 0 (none in the changed passages; the README names no supplier roadmap).
- Automatic checks at this head: all passed. Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Elaboration: `sorry` the only warning (11 declarations); the diff changes no Lean statement, so the signature comparison and the one-tactic probe stand as in the previous review.
- Pull request text read against this head: no sentence contradicted; the change (a restriction of the field conclusion in prose) removes nothing the description states.
- No file changed outside the folder.
- Overlap check: read SemisimpleAlgebras (main), SemisimpleAlgebras (open revision); nothing shared.

Source independence: changed passages only; 4 passages compared with 1 source (Ban25), none shared; largest share Ban25 and Herstein 1957, 7 of about 29 locators each; the diff adds, removes or reorders no layer, so the arrangement was not compared again; Herstein 1957, Herstein 1953 and Kaplansky 1951 could not be read.

Research link: Hazrat–Mahdavi-Hezavehi–Motiee (2013) and Bien–Dung (2013) build on Cartan–Brauer–Hua, Kaplansky's and Faith's theorems and Herstein's conjugates theorem; Bien–Dung generalise Faith's theorem toward Herstein's open conjecture on radical subnormal subgroups. Rests on the sources read (HMM13 §1 and §5, BD12 §1).

## Not verifiable

- Kaplansky 1951 (1.1, 1.3, 1.4, 2.1, the Example of Layer 2): not read in the previous review (publisher's host not classed as open); untouched by this change, not sought again.
- Herstein 1953 (2.2): same.
- Herstein 1957 (1.2, 2.3): same.
- The README's description of the two public Lean developments (atlas-lean, lean-pool): the repositories were not opened.

## Source issues

- **Gap** in Ban25 at the proof of Theorem 30.3.1, after Claim 30.3.2, printed p. 484: the source factors the middle monomial as a product with last factor of degree one, using a claim proved for degrees from two up; it should treat a middle monomial of degree one separately (nuclear, or equal to an outer argument); affects the proof.
- **Misprint** in Ban25 at the proof of Theorem 30.3.1, printed p. 484: the source normalises to the first and second monomials being `a` and `b`, and later writes the associator with the second monomial repeated; it should be the first and third monomials, and the associator of all three; affects nothing.
- **Misprint** in Ban25 at the opening of §30.3, printed p. 483: the source announces that every finite alternative ring is a field; it should say every finite alternative divisible ring, as Theorem 30.3.3 does; affects nothing.

## For the human reviewers

- **Not tested.** Herstein 1957 shares the largest count of locators (7 of about 29) and could not be read; nor could Kaplansky 1951 and Herstein 1953. Wording and theorem numbers of 1.1–1.4, 2.1–2.3 were not compared with them.
- **Licence.** The README's *Prior formalization* paragraph records that atlas-lean carries a notice restricting use for machine-learning models; the README says no statement is taken from it. The repository was not opened in this review.
- **Scope.** 3.1 and 3.2 cite only an arXiv preprint of a book (Ban25, version 16); the other sources are refereed papers of 1951–1957 and two arXiv papers of 2013.
