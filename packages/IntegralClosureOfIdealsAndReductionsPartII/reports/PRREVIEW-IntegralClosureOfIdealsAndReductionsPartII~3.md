# Review of IntegralClosureOfIdealsAndReductionsPartII (pull request #4686 at d7565a9)

**Verdict:** accepted

**Summary.** Accepted, with no findings. This is an incremental re-review of the 14 lines changed since `740a0cb`: the route of 6.4 (c) now states the conic form of Carathéodory's theorem as a step to prove, with the hypothesis (nonzero vectors, hence `I` proper) that the errata's printed statement lacks, and the Mathlib lemma that did not give the step is no longer cited; both small corrections of the previous review are repaired. The title and description were read against this head and agree with it. There are no small corrections and one format note; the human reviewers have the same four facts to note as before.

## N01 — The description's summary says "The route follows Huneke and Swanson with their errata"

The README does not say it follows a source, and its layers are not that book's chapters (Layers 6, 8, 10 and 12 each draw on several chapters and the appendix). "The main source is Huneke and Swanson with their errata" would say what is meant.

## Previous findings

The previous review, of `740a0cb`, had no findings (no R-numbered remark). Its two small corrections:

- C01 — repaired: the route of 6.4 (c), line 379, now reads "A step to prove is the conic form of Carathéodory's theorem (HS Theorem A.2.1 in the errata's new version)"; `convexHull_eq_union` is gone from the *Needs:* line and from the Mathlib contract.
- C02 — repaired: the description's "Dependencies" paragraph now lists the base with its sections and the eight suppliers on main with theirs; the list agrees with the nine `### From TauCetiRoadmap.…` contracts of the README.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 6.4 (c) route: conic Carathéodory, coefficient sum not decreased | `(2,0),(1,1),(0,2)`, `a = 2/3` each; `(1,0),(2,0)`, `a = (0,1)`; `v₁ = 0`, `a₁ = 1` | relation `(1,−2,1)`, sum `0`: `b = (0,2,0)`, `2·(1,1) = (2,2)`, `Σb = 2 ≥ 2`; relation `(−2,1)`: `b = (2,0)`, `Σb = 2 ≥ 1`; zero vector: only `∅` independent, `0 < 1`, excluded by "nonzero" | holds as stated; "nonzero" needed | none |
| 6.4 (c) route: splitting off a generator | `d = 2`, `n = 2`, exponent `(2,2)` over `(X², XY, Y²)`; `s = 0` terms; `I = R` | `b = (0,2,0)`, coefficient `2 ≥ 1`, `(2,2) − (1,1) = (1,1) ≥ 1·(1,1)`, in `(I¹)‾`; `Σb = 0 ≥ n` forces `n = 0`; generator exponent `0`, excluded by "`I` proper", where the claim is trivial | holds | none |
| 6.4 (c) statement (HS Theorem 1.4.10) | `d = 1`; `d = 2`, `(X,Y)²` and `(X²,Y²)` | hypothesis empty, `(Xⁿ)` normal; first normal, second not closed (`XY`) | holds, as the Checks say | none |

The rows for the untouched statements stand as in the previous review, of `740a0cb`.

- Source locators read at the text for the changed passage: huneke-swanson-errata, the entry for p. 13 (new proof of Theorem 1.4.10, huneke-swanson-errata line 21) and the entry for p. 392 (new Theorem A.2.1 with its proof, huneke-swanson-errata line 484). The errata's proof of 1.4.10 uses exactly the step the README now states (at most `d` generators, coefficient sum at least `n`, one coefficient at least one). No seeded-sample target falls in the changed passage.
- Library declarations opened at the pin: `convexHull` is in `Mathlib/Analysis/Convex/Hull.lean`, as the contract now says; `convexHull_eq_union` (`Mathlib/Analysis/Convex/Caratheodory.lean`) is no longer named anywhere in the folder.
- Cross-references of the changed passage: §6.3 (c) and (a) of 6.4, both present and used as before; the *Needs:* line lists §6.3, `MvPolynomial`, `convexHull`, which is what the route uses besides the step to prove.
- Dependency check: `depcheck: 49 roadmaps, 217 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder. Automatic checks: all passed.
- Elaboration of `Suggested.lean` (unchanged since `740a0cb`): 18 `sorry` warnings and nothing else.
- Title and description against the head: the folder is added, not revised (2449 lines, 77 headings, 32 declarations); the Lean file has 18 theorems and 14 definitions, as the description says; the nine supplier roadmaps and their sections agree with the README's contracts; the base is named as an open pull request that merges first. No sentence is contradicted by the head, and the repair since `740a0cb` changes nothing the description states.

Overlap check: read IntegralClosureOfIdealsAndReductions (open head), DeformationAndDerivedPatchingAlgebra and its Part II, SchemeAndStackFoundations (on main), as in the previous review; the change adds no object. Shared objects and owners unchanged: closure of an ideal, reductions, fibre cone, analytic spread — the base; Hilbert–Samuel multiplicity, `R(X)`, formally unmixed rings — DeformationAndDerivedPatchingAlgebra §§3.11–3.13; the finite-type height inequality and the dimension of a Rees algebra — its Part II §K3.6; catenary, Japanese, Nagata, excellent rings — SchemeAndStackFoundations. This roadmap cites each and owns none. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 1 passage compared with 1 source (huneke-swanson-errata, the entries for pp. 13 and 392), none shared beyond the forced statement of the theorem, which the README words differently and with an added hypothesis; largest share huneke-swanson, about 147 of 172 locators; the arrangement was not compared again (no layer added, removed or reordered) and stands as independent.

Research link: the valuative criterion and Rees valuations (Layers 7, 12) underlie the normalized blow-ups of Temkin (2023, Lemma A.1.1, Corollary A.1.2) and Lipman's complete ideals (1969, §5); `v̄_I` is Lejeune-Jalabert–Teissier's order function (2008, §0.2); Layer 13 is Rees's and Böger's multiplicity criterion (Huneke–Swanson 2006, Ch. 11). Rests on the README's Scope and on those texts, read.

## Not verifiable

- Nothing in the changed passage. The items of the previous review stand: flenner-manaresi is uncertified; das-roy, kodiyalam-verma, illusie-temkin-viii, ma-schwede, ega-iii-1 and ega-iv-2 are outside the sample and were not opened; the open revisions of SchemeAndStackFoundations and DeformationAndDerivedPatchingAlgebra were not read.
- The description's account of how the package was produced (the number of review rounds) cannot be checked from the pull request.

Automatic checks set aside as false positives: the citation resolver lists five Lean names as found nowhere; three are theorems this roadmap's own `Suggested.lean` declares in the namespace of its Rees-valuation predicate, and two are the names SchemeAndStackFoundations §0.20 on main proposes for its theorems on complete local rings.

## Source issues

- **Error** in huneke-swanson-errata at the new Theorem A.2.1 (entry for p. 392): the source says the conclusion holds for any vectors with non-negative entries; it should be for nonzero such vectors, since `v₁ = 0`, `a₁ = 1` leaves only the empty independent subset, with sum `0 < 1`; affects a stated result.
- **Error** in huneke-swanson at Proposition 5.2.4, p. 102: the source says the closure of `R[It]` in its total ring of fractions is `⊕ (IⁿR̄)‾tⁿ` for every ring; it should be for domains (or reduced rings with finitely many minimal primes), since `k[ε]/(ε²)`, `I = 0` fails; affects a stated result.
- **Error** in huneke-swanson at Theorem 6.8.3 (3), Proposition 6.8.4 and the last sentence of Proposition 6.8.2, pp. 139–140: the source says rank-one discrete valuation rings alone test the closure over Noetherian rings; it should also admit the fields `κ(P)`, since `R = k`, `I = 0`, `r = 1` fails; affects a stated result.
- **Misprint** in huneke-swanson at Corollaries 8.3.9 and 8.4.3, pp. 165, 167: the source states `ht I ≤ ℓ(I) ≤ dim R` for every ideal; it should be for proper ideals, since the unit ideal of a field has `ℓ = 1 > 0`; affects a stated result.
- **Misprint** in huneke-swanson at Theorem 5.4.6 and Proposition 5.4.7, p. 109: the source states McAdam's and Burch's results for every ideal; it should be for proper ideals, since for `I = R`, `dim R = 1`, `ℓ = dim R` and no associated prime exists; affects a stated result.
- **Error** in huneke-swanson at Theorem 8.6.6, second paragraph, p. 173: the source says a reduction with reduction number `n` yields general `l`-generated reductions with reduction number at most `n`; it should assume an `l`-generated such reduction, since `(x, y)²`, `l = 2`, `n = 0` fails; affects a stated result.
- **Error** in huneke-swanson at Theorem 10.2.2 (1), p. 200: the source says every ideal of a Noetherian ring has Rees valuations; it should exclude ideals inside a prime both minimal and maximal, since the zero ideal of a field has none; affects a stated result.
- **Error** in huneke-swanson at Corollary 10.2.4, p. 202: the source says the asymptotic primes of every ideal are its Rees centres; it should assume `I` in no minimal prime, since `I = 0` in a domain gives `{0}` against a nonzero centre; affects a stated result.
- **Error** in huneke-swanson at Theorem 10.4.2, p. 209: the source says `ℓ(I_P) = dim R_P` makes any prime `P` a Rees centre; it should require `P ⊇ I`, since `I = (x)`, `P = (y)` in `k[x, y]` fails; affects a stated result.
- **Error** in huneke-swanson at Proposition 10.4.3, p. 209: the source gives `trdeg = dim R̂/q − 1` for Rees valuation rings of every ideal; it should assume `I` in no minimal prime, since a transcendental-arc valuation ring is a Rees valuation ring of `0`; affects a stated result.
- **Error** in huneke-swanson at Lemma B.4.6, p. 417: the source says `gr_m(R)` is equidimensional exactly when `R` is, for universally catenary `R`; only "`R` equidimensional implies `gr_m(R)` equidimensional" holds, since `k[x, y, z]_(x,y,z)/(yz, z² − x²z)` refutes the converse; affects a stated result.
- **Gap** in huneke-swanson at the proof of Lemma B.4.7, pp. 417–418: the case `Q = PR[X]` uses the false direction of Lemma B.4.6; it should go through universal catenarity of the complete local domain and Theorem B.5.1 (1) ⇒ (3); affects the proof.
- **Gap** in huneke-swanson at the proof of Theorem B.5.2, p. 419: the source writes every finite module over the completion as the completion of a finite `R_P`-module; this fails for `k[[x, y]]/(y − f(x))`, `f` transcendental, and the local flatness criterion should be used; affects the proof.

## For the human reviewers

- The base roadmap, IntegralClosureOfIdealsAndReductions, is another author's open pull request (#4514) and is not on main; every "base §" citation was resolved at that head, and this pull request cannot merge before it.
- The Huneke–Swanson text read is the operator-held copy of the authors' online version; its numbering exchanges 8.3.5 and 8.3.6 against the print, which the README's References state.
- huneke-swanson carries about 147 of 172 locators, and Layers 7, 9, 11, 12, 13 come in the order of its Chapters 6, 8, 9, 10, 11; the dependency lines force that order and the layer scopes differ (see Source independence).
- About a dozen Checks restate Huneke–Swanson's examples in the roadmap's own words with locators (Examples 2.3.3, 8.1.11, 8.3.4, 8.5.6, 10.4.6 among them); kodiyalam-verma is an unrefereed preprint cited only to place an item outside the roadmap.
