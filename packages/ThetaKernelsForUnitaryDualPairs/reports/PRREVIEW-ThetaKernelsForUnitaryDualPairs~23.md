# Review of ThetaKernelsForUnitaryDualPairs (pull request #7284 at c72263e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaKernelsForUnitaryDualPairs/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 11 lines changed since `5d4d636`. Both earlier findings are repaired: the Dependencies paragraphs of Layers 3 and 5 now name exactly the sections of AutomorphicLFunctionsAndLocalFactors that 3.47, 5.7c and 5.7e use, and the Layer 5 list carries `§§`. The three earlier small corrections are repaired as well (the supplier contract is complete, 3.47 now says where `L(s, ν_w ∘ det) = 1` comes from, and the description states the order with #3027). Three format notes and one carried question, none blocking; nothing is left for a human to decide.

## N01 — Untouched text: README 3.46a, *The form of the formal proof* (lines 484–485): the range "`ArchimedeanRallisFirst` to `ArchimedeanRallisFifth`" hides its third member

Carried. The third of the five is `ArchimedeanRallisUpDownLine`, so a search for "Third" finds nothing. Naming it in the range would do.

## N02 — Wording of the new sentence of 3.47 (lines 675–677)

"makes the zeta integral Laurent polynomial in `q^{−s}`" lacks its article ("a Laurent polynomial"), and "Godement–Jacquet’s" has a typographic apostrophe where the same line has the plain one.

## N03 — The clause after the first list of the supplier contract (line 2162) describes fewer sections than the list now holds

"Tate's local zeta integrals, their functional equation and the local `γ`-factors" now follows a list that also has the canonical archimedean factors (AL.1.4.2) and the global `ε` comparison (AL.1.6.1). Adding "the archimedean factors and the normalised-distribution `ε` comparison" would match it.

## Questions for the author

- Untouched text, 3.47 *Status* (carried): is the identification of `Θ`, `Θ′` with `α_w ∘ det_a × β_w ∘ det_{a′}` in Kudla–Sweet (1997) at a place where `E = F × F`? Harris–Kudla–Sweet (1996) describes that paper as treating `U(n, n)` for a quadratic field extension (HKS96 lines 33, 287–290). Kudla–Sweet has no readable copy, so I could not settle it.

## Previous findings

- R01 — repaired: Layer 3 (line 993) "AutomorphicLFunctionsAndLocalFactors §§AL.1.2.1, AL.1.2.3 and AL.2.1.2–AL.2.1.4"; Layer 5 (line 1773) "§§AL.1.2.1, AL.1.3.1, AL.1.3.2, AL.1.4.2 and AL.1.6.1". Both equal the union of their sections' needs.
- R02 — repaired: the Layer 5 list now opens with `§§` (line 1773).
- C01 — repaired: the contract (line 2162) lists §§AL.1.1.2, AL.1.2.1, AL.1.2.3, AL.1.3.1, AL.1.3.2, AL.1.4.2, AL.1.6.1 and §§AL.2.1.2–AL.2.1.4; its clause is N03.
- C02 — repaired: 3.47 (lines 675–677) derives `L(s, ν_w ∘ det) = ∏ L(s + (a−1)/2 − i, ν_w) = 1` from Godement–Jacquet's formula and §AL.1.2.3, then cites §§AL.2.1.2–AL.2.1.4 for the Laurent polynomial.
- C03 — repaired: the description's merge-order paragraph says this pull request lands before #3027.
- N01 — not repaired (untouched text): carried as N01.

## Verified sound

| Statement | Instances tried | Values computed (this side / other side) | Result |
|---|---|---|---|
| 3.47 route, `L(s, ν_w∘det) = ∏_{i=0}^{a−1} L(s+(a−1)/2−i, ν_w)` | `a = 1`; `a = 2`; control `ν = 1`, `a = 2` | `a=1`: `L(s, ν)`; `a=2`: `L(s+½, ν)L(s−½, ν)`; control: `ζ_w(s+½)ζ_w(s−½)`, the factor of the trivial representation of `GL₂` / the same | formula correct, shifts symmetric about `s` |
| 3.47 route, the product is `1` for ramified `ν_w`, §AL.1.2.3 | `ν_w` ramified, shifts `s ± ½` | each factor `L(s+t, ν_w) = L(s, ν_w|·|^t) = 1` (a twist of a ramified character is ramified) / AL.1.2.3: `L(s, ω) = 1` for ramified `ω` | match; unramified control gives a non-trivial product, so ramification is needed |
| 3.47 route, the zeta integral is a Laurent polynomial, §§AL.2.1.2–AL.2.1.4 | `P_π = 1` in AL.2.1.4's `Z·P_π(q^{−s})` Laurent polynomial | `Z(s, β, Φ)` itself a Laurent polynomial in `q^{−s}`, hence finitely many shells / AL.2.1.4 for irreducible admissible `π = ν_w∘det` | match |
| Layer 3 Dependencies against the needs of Layer 3 | ids of the supplier | paragraph: 1.2.1, 1.2.3, 2.1.2, 2.1.3, 2.1.4 / 3.47 needs line and route: 1.2.1, 1.2.3, 2.1.4; 2.1.2–2.1.4 | equal |
| Layer 5 Dependencies against the needs of Layer 5 | ids of the supplier | paragraph: 1.2.1, 1.3.1, 1.3.2, 1.4.2, 1.6.1 / 5.7c: 1.2.1, 1.3.2, 1.6.1; 5.7e: 1.3.2, 1.4.2; statements: 1.3.1 | equal |

The rows for the untouched statements stand as in the previous review, of `5d4d636`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.47 (route) | AutomorphicLFunctionsAndLocalFactors §AL.1.2.3 | yes, heading at the head | yes: `L(s, ω) = 1` for a ramified character of a nonarchimedean field, either characteristic | the product formula itself is Godement–Jacquet's, in the References |
| 3.47 (route) | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.2–AL.2.1.4 | yes, three headings | yes: the zeta integral, its convergence, and `Z·P_π` a Laurent polynomial for irreducible admissible `π` in every rank | |
| 3.47 | MetaplecticAutomorphicForms §§3.2a, 3.4, 3.14 | yes, three headings at the head | yes: 3.2a the split étale space `A ⊕ A∨` with its oscillator model and splitting characters; 3.4 the big theta module as coinvariants; 3.14 the type-II correspondence for `GL_m × GL_n` | needs line unchanged by the diff; 3.47 uses 3.4 for the trivial representation only |
| 3.47 | SmoothRepresentationsOfLocalGroups §SR.2.1 *l-sheaf-model*, §SR.2.2 *geometric-lemma*, §SR.3.1, *segment-representations* | yes, on main: the three headings and the three bold labels | yes: induced representations as sections of an l-sheaf on `H\G`; the geometric-lemma filtration; cuspidal support and finite length; `Z(Δ)`, `L(Δ)` and linked segments over ℂ | needs line unchanged by the diff |
| 3.47 | LocalFactorsOfTwistsAndTypes §4.1 (ii), (iv) | yes, heading at the head | yes: (ii) a product of `Z(Δ_i)` is irreducible iff the segments are pairwise unlinked; (iv) the Grothendieck ring is the commutative polynomial ring on segments | 3.47 is over a local field of characteristic zero, the range in which 4.1 offers (ii); needs line unchanged by the diff |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.1, AL.1.2.3 and AL.2.1.2–AL.2.1.4 | yes, all five | yes; the list equals what 3.47 uses | |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.1, AL.1.3.1, AL.1.3.2, AL.1.4.2 and AL.1.6.1 | yes, all five | yes: unramified value, `ε`/`γ`, rank-one functional equation, archimedean factors, global `ε` comparison, as 5.7c and 5.7e use them | |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors §§AL.1.1.2, AL.1.2.1, AL.1.2.3, AL.1.3.1, AL.1.3.2, AL.1.4.2, AL.1.6.1; §§AL.2.1.2–AL.2.1.4 | yes, all ten | yes | N03 |

- Supplier sections opened at the head this round: AL.1.2.3 and AL.2.1.4 read in full; the ten cited headings confirmed present (AL.1.1.2, AL.1.2.1, AL.1.2.3, AL.1.3.1, AL.1.3.2, AL.1.4.2, AL.1.6.1, AL.2.1.2, AL.2.1.3, AL.2.1.4).
- Cross-roadmap citations resolved: every citation of AutomorphicLFunctionsAndLocalFactors in the README (lines 676, 677, 702, 993, 1460, 1532, 1755, 1773, 2162) carries a sign of its own on each list.
- Dependency check: `depcheck: 55 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file declares nothing and is unchanged. The automatic checks all pass (they note the bare `import Mathlib`; no remark).
- Merge base against head: no layer, heading or Lean declaration removed, retitled or added. No change outside the folders the pull request owns.
- Fingerprints: the 23 units of this folder are recorded editorial and read so; the only own-text changes are the route sentence of 3.47 (a citation made explicit, no hypothesis or conclusion changed) and the two Dependencies paragraphs: editorial is right.
- Seeded sample: of the sampled targets only 3.47 lies in changed text; checked above. Source locators checked this round: 0 (the change adds no source locator).
- Title and description read against the head: nothing contradicted for this folder; the order with #3027 is stated.

Overlap check: read ThetaLiftsForDefiniteUnitaryGroups, MetaplecticAutomorphicForms, RowTowerAndRallisIdentities (their scope as in the previous review; the change moves no object and adds none); nothing shared beyond the citations in place. Open pull request #3027 also changes this folder; the description orders this pull request before it.

Source independence: changed passages only; 5 changed passages, four of them citations of another roadmap and one a sentence of the roadmap's own stating a formula, compared with 0 sources, none shared. Largest share of locators: the formal proof's Lean files. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 5–6 state, for unitary dual pairs, Weil's convergence criterion and the Siegel–Weil and Rallis inner product formulas in the convergent range (Weil 1965; Kudla–Rallis 1988; Ichino 2007; Gan–Qiu–Takeda 2014), inputs of the formal proof of the Riemann hypothesis for Dirichlet L-functions announced by Alpöge (2026). Rests on the README's References.

Scope: mainstream mathematics — the revision adds no section, target or source (five citation lines). Field: automorphic forms. Headlines: Harris–Kudla–Sweet, J. Amer. Math. Soc. 9 (1996); Rallis, Compositio Math. 51 (1984); Mínguez, Ann. Sci. ÉNS 41 (2008); Kudla–Rallis, J. reine angew. Math. 391 (1988), read on first pages; Gan–Qiu–Takeda as arXiv:1207.4709v3. No cited author is the pull request's.

## Not verifiable

- Godement–Jacquet 1972 (GJ72, settled as uncertified): the factor formula for a quotient of an induced representation, which 3.47 now names, was not read in the source; its value was computed above.
- Kudla–Sweet 1997 (3.47): no readable copy; the subject of the carried question.

## Source issues

- none

## For the human reviewers

- none
