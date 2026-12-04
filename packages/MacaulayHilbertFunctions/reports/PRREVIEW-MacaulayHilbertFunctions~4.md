# Review of MacaulayHilbertFunctions (pull request #3528 at c2f0765)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the example closing Layer 3) is repaired, and so are its small correction and its format note; the three changed passages were recomputed and are true. There are no findings, no small corrections and no format notes. The humans who approve still have a licence point and three unread sources to weigh.

## Previous findings

- R01 — repaired: the example now reads "it grows maximally from degree four on (`0^⟨j⟩ = 0`), but not from degree three to four (`2^⟨3⟩ = 2 > 0`), and its Gotzmann list is empty"; recomputed below.
- C01 — repaired: Convention 3 now ends "It is defined for every ideal; every theorem about it assumes homogeneity", which is what the five theorems of Layer 3 do.
- N01 — repaired: the route of 3.4 now says "choose one such minor `F` that is not identically zero, and every `c` with `F(c) ≠ 0` gives such a form".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 3 example (changed) | `k[x,y,z]/(x³, xy, y⁴, yz, z²)`, degrees 0 to 5 | surviving monomials: `1`; `x,y,z`; `x²,xz,y²`; `x²z,y³`; none. `2 = C(3,3)+C(2,2)`, so `2^⟨3⟩ = C(4,4)+C(3,3) = 2 > 0 = H(4)`; `0^⟨j⟩ = 0 = H(j+1)` for `j ≥ 4` | true as now written; agrees with 3.2 and the Check of 3.3 | none |
| Convention 3 (changed) | the five theorems of `Suggested.lean` that mention `hilbertFunction` | 3.1, 3.2, 3.4, 3.5 carry `hI : I.IsHomogeneous …`; 3.3 has it inside the existential; no generation hypothesis anywhere in the folder | true | none |
| 3.4 route, the general-form step (changed) | rank `r` of the matrix of multiplication by `ℓ`, entries linear in `c`; `(xy(x+y))` over `𝔽₂` from the Check | rank `= r` iff some `r × r` minor is nonzero at `c`; a minor nonzero at one `c` is a nonzero polynomial `F`; `{F ≠ 0}` lies in the maximal-rank set | true; matches Convention 8 and the Lean `∃ F ≠ 0` | none |
| 3.4 `exists_hilbertFunction_sup_linearForm_le` (cited by the changed route) | signature at this head | `[Infinite k]`, `hI`, `1 ≤ d`, `∃ F ≠ 0, ∀ c, eval c F ≠ 0 → …`: unchanged from the head the previous review read | consistent with the route | none |

The rows for the untouched statements stand as in the previous review, of `94396b9`.

- Source locators checked against the text: 1 in the changed passages (Blancafort, the set `U_R(d, V)` of the proof of Theorem 2.2: it is the set of forms of maximal length, its complement cut out by the minors of maximal size; Blancafort lines 277–307), as cited.
- Library declarations opened at the pin: none new; the diff names none.
- Cross-roadmap citations: the diff adds none; the five of the previous review are untouched.
- Overlap check: read ToricIdealsAndMarkovBases, GroebnerGeometry, ZeroDimensionalIdeals (as in the previous review; the diff changes no ownership); the Hilbert function of a graded module is GroebnerGeometry's (§4.9), cited in Scope; nothing else shared.
- Dependency check output: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (8 theorems); the file is unchanged since `94396b9`, so the signature comparison and the one-tactic probe of the previous review stand.
- The automatic checks all passed on this head.
- The title and description were read against this head: no sentence is contradicted, and the three changed sentences are not something the description describes.

Source independence: changed passages only; 3 passages compared with 1 source (Blancafort, proof of Theorem 2.2), none shared; no layer added, removed or reordered, so the arrangement was not compared again (largest shares Güntürkün and Blancafort, about 9 and 8 of about 47 locators; independent, as in the previous review). Mermin–Peeva, Mermin's thesis and Gasharov could not be read.

Research link: Gotzmann's theorems give the embedding of the Hilbert scheme into two Grassmannians (Haiman–Sturmfels 2002, §4); Green's theorem gives Eakin–Sathaye-type results on reductions (Caviglia 2021); Macaulay's and Clements–Lindström's theorems are the known cases behind the Eisenbud–Green–Harris conjecture (Güntürkün 2021). Rests on the README's Summary and those texts.

## Not verifiable

- Mermin–Peeva (cited for 2.1, 2.2, 3.1), Mermin's thesis (2.1) and Gasharov (1.1, 3.4): not read in the previous reviews (paywalled, the author's page not answering, an unclassified publisher host) and not tried again, since no changed passage cites them. The statements were checked there by enumeration.
- Ownership against open pull requests was checked through the overlap listing of their heads, not by reading each.

## Source issues

- none

## For the human reviewers

- **Licence.** `macaulayCoeffs` uses the same greedy `Nat.findGreatest` rule as atlas-lean's `Nat.macaulayPow` (`MathlibExt/Combinatorics/Enumerative/MacaulayPow.lean`, header "All rights reserved" as read in an earlier round); shapes differ. The README credits it under Scope.
- **Not tested.** Mermin–Peeva, Mermin's thesis and Gasharov (13 of about 47 locators, all of those of 2.1 and 2.2) could not be read; wording and arrangement were not compared with them. Blancafort and Güntürkün, the largest shares, were read.
