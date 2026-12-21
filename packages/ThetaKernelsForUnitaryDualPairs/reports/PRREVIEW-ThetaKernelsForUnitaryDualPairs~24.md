# Review of ThetaKernelsForUnitaryDualPairs (pull request #7284 at 7ae4c71)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaKernelsForUnitaryDualPairs/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 6 lines changed since `c72263e`. The previous report had no finding; this head repairs two of its three format notes (the wording of the new sentence of 3.47, and the clause of the supplier contract, which now describes every section its list names) and introduces no new problem. One format note and one question are carried from untouched text, neither blocking; nothing is left for a human to decide.

## N01 — Untouched text: README 3.46a, *The form of the formal proof* (lines 484–485): the range "`ArchimedeanRallisFirst` to `ArchimedeanRallisFifth`" hides its third member

Carried. The third of the five is `ArchimedeanRallisUpDownLine`, so a search for "Third" finds nothing. Naming it in the range would do.

## Questions for the author

- Untouched text, 3.47 *Status* (carried): is the identification of `Θ`, `Θ′` with `α_w ∘ det_a × β_w ∘ det_{a′}` in Kudla–Sweet (1997) at a place where `E = F × F`? Harris–Kudla–Sweet (1996) describes that paper as treating `U(n, n)` for a quadratic field extension (HKS96 lines 33, 287–290). Kudla–Sweet has no readable copy, so I could not settle it.

## Previous findings

The previous report, of `c72263e`, had no finding (R); its format notes are accounted for here.

- N01 — not repaired (untouched text): 3.46a still reads "`…ArchimedeanRallisFirst` to `…ArchimedeanRallisFifth`" (lines 484–485); carried as N01.
- N02 — repaired: 3.47 (lines 675–677) now reads "Godement–Jacquet's induced-representation factor formula" with the plain apostrophe and "makes the zeta integral a Laurent polynomial in `q^{−s}`".
- N03 — repaired: the contract (line 2162) now reads "Tate's local zeta integrals, their functional equation, the local `γ`-factors, the canonical archimedean factors and the normalised-distribution `ε` comparison".

## Verified sound

| Statement | Instances tried | Values computed (this side / other side) | Result |
|---|---|---|---|
| 3.47 route (wording changed only): `L(s, ν_w∘det) = ∏_{i=0}^{a−1} L(s+(a−1)/2−i, ν_w) = 1` for ramified `ν_w`, then the zeta integral is a Laurent polynomial in `q^{−s}` | `a = 1`; `a = 2`; control `ν_w = 1`, `a = 2` | `a=1`: `L(s, ν) = 1`; `a=2`: `L(s+½, ν)L(s−½, ν) = 1·1`; control: `ζ_w(s+½)ζ_w(s−½) ≠ 1` / AL.1.2.3: `L(s, ω) = 1` for ramified `ω`; AL.2.1.4 with `P_π = 1` | match; the edit changes an article and an apostrophe, no mathematics |
| Supplier contract clause against the seven listed sections | titles of the supplier's headings at the head | clause: Tate zeta integrals, functional equation, `γ`-factors, canonical archimedean factors, normalised-distribution `ε` comparison / AL.1.4.2 "Canonical archimedean factors" (`Γ_R(s+t+a)`, `Γ_C(s+t+|κ|/2)`), AL.1.6.1 "The normalized-distribution epsilon comparison" (`ε(s,χ) = ∏_v ε_v`) | every listed section is described; uses at 5.7c (AL.1.6.1) and 5.7e (AL.1.4.2) agree |

The rows for the untouched statements stand as in the previous review, of `c72263e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.47 (route) | AutomorphicLFunctionsAndLocalFactors §AL.1.2.3 | yes, at the head | yes: `L(s, ω) = 1` for a ramified character | citation unchanged by the diff |
| 3.47 (route) | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.2–AL.2.1.4 | yes, three headings | yes: `Z·P_π` a Laurent polynomial for irreducible admissible `π` | citation unchanged by the diff |
| 3.47 | MetaplecticAutomorphicForms §§3.2a, 3.4, 3.14 | yes, three headings at the head | yes: 3.2a the split carrier `A ⊕ A∨`, isometry group `GL(A)` and the type-II matrix model with its characters; 3.4 the coinvariant quotient `Θ(π)`; 3.14 the type-II theta input for `GL_m × GL_n` | citation unchanged by the diff; §3.3, cited in the statement, is a need of §3.4 there |
| 3.47 | SmoothRepresentationsOfLocalGroups §SR.2.1 *l-sheaf-model*, §SR.2.2 *geometric-lemma*, §SR.3.1, *segment-representations* | yes, on main: the two headings SR.2.1 and SR.2.2 with those labelled units, the heading SR.3.1, and the labelled unit | yes: sections over `H\G` with the open–closed exact sequence; the filtration of `r_Q ∘ i_P`; cuspidal support and finite length; `Z(Δ)` and `L(Δ)` for a segment with unitary cuspidal `ρ` and real endpoints | citation unchanged by the diff |
| 3.47 | LocalFactorsOfTwistsAndTypes §4.1 (ii), (iv) | yes, at the head, clauses (ii) and (iv) of the one statement | yes: (ii) a product of `Z(Δ_i)` is irreducible iff the segments are pairwise unlinked; (iv) the Grothendieck ring is commutative, the polynomial ring on segments; both over every nonarchimedean local field | citation unchanged by the diff |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors §§AL.1.1.2, AL.1.2.1, AL.1.2.3, AL.1.3.1, AL.1.3.2, AL.1.4.2, AL.1.6.1; §§AL.2.1.2–AL.2.1.4 | yes, all ten | yes; AL.1.4.2 and AL.1.6.1 opened this round | the clause now names all of them |

- Supplier sections opened at the head this round: AL.1.4.2 and AL.1.6.1 (headings and statements); the list of ids in the contract is unchanged.
- Cross-roadmap citations resolved: the two changed passages cite only AutomorphicLFunctionsAndLocalFactors, with a sign on each list.
- Dependency check: `depcheck: 66 roadmaps, 243 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file declares nothing and is unchanged. The automatic checks all pass (they note the bare `import Mathlib`; no remark).
- Merge base against head: no layer, heading or Lean declaration removed, retitled or added. No change outside the folders the pull request owns and its fingerprint-change record.
- Seeded sample: of the sampled targets only 3.47 lies in changed text; checked above. Source locators checked this round: 0 (the change adds no source locator).
- Title and description read against the head: nothing contradicted for this folder (its change is the narrowing of the citations of AutomorphicLFunctionsAndLocalFactors, which the first bullet states); the order with #3027 is stated.
- Filed text: none found.

Overlap check: read ThetaLiftsForDefiniteUnitaryGroups, MetaplecticAutomorphicForms, RowTowerAndRallisIdentities (their scope as in the previous review; the change moves no object and adds none); nothing shared beyond the citations in place. Open pull request #3027 also changes this folder; the description orders this pull request before it.

Source independence: changed passages only; 2 changed passages (a wording repair in a route sentence of the roadmap's own, and a clause describing another roadmap's sections), compared with 0 sources, none shared. Largest share of locators: the formal proof's Lean files. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 5–6 state, for unitary dual pairs, Weil's convergence criterion and the Siegel–Weil and Rallis inner product formulas in the convergent range (Weil 1965; Kudla–Rallis 1988; Ichino 2007; Gan–Qiu–Takeda 2014), inputs of the formal proof of the Riemann hypothesis for Dirichlet L-functions announced by Alpöge (2026). Rests on the README's References.

Scope: mainstream mathematics — the revision adds no section, target or source (five citation lines). Field: automorphic forms. Headlines: Harris–Kudla–Sweet, J. Amer. Math. Soc. 9 (1996); Rallis, Compositio Math. 51 (1984); Mínguez, Ann. Sci. ÉNS 41 (2008); Kudla–Rallis, J. reine angew. Math. 391 (1988), read on first pages; Gan–Qiu–Takeda as arXiv:1207.4709v3. No cited author is the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint changes: the worker's fingerprint report could not be made, because the head conflicts with the branch it merges into and there is no merge to check; the kinds in the pull request's record were not checked.
- Godement–Jacquet 1972 (GJ72, settled as uncertified): the factor formula 3.47 names was not read in the source; its value was computed above.
- Kudla–Sweet 1997 (3.47): no readable copy; the subject of the carried question.

## Source issues

- none

## For the human reviewers

- none
