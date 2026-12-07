# Review of NormsOfThetaLiftsAndExchangeIdentities (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/`
**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the 23 lines changed since `619b15a`, together with the pull request's title and description. The change makes 6.1 (a) take the class group of `U(1)` of level `Q`, its finiteness and its characters from IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 (b), (d); the two definitions give the same group, the citation is downward, and the description now states the suppliers this roadmap gains. There are no findings and no small corrections; two format notes are carried from the previous review, neither blocking. The standing of the family's organising source is left to the human reviewers.

## N01 — 2.1 (b) relies on the later section 2.2 (c) without saying that 2.1 does not use it

2.1 (b), line 392, says "By 2.2 (c), which proves that the parameter `0` fits `O_X`, `φ_X` is `[U(1)(Ô) : J_X]` times the theta lift of the constant function `1`". The *Needs:* line of 2.1 cannot list 2.2 without a cycle. 2.7 marks its own forward reference with "Statements (a)–(c) do not use this" (line 664); the same clause in 2.1 (b) would tell an implementer that 2.1 does not wait for 2.2.

## N02 — 8.2 (c) fixes the ideal exponent against the idelic one without a Check

That convention decides which CM type carries `α`. A Check would pin it: for `c(τ) = z = 2` the idelic exponents are `(4, 0)`, the ideal exponent is `−4` on the type and `0` on its conjugate, so `α = 4`, `β = 0`; reading the idelic exponent of IdelicReciprocityCountsAndCyclotomicClassGroups §8.5 (c) as the ideal exponent of AutomorphicPadicLFunctionsPartII §0.1 would leave the type empty and make `χ_p` non-critical.

## Previous findings

The previous report, of `619b15a`, had no finding (no R-numbered point). Its small corrections and format notes:

- C01 — repaired: 6.1 (a), lines 1441–1446, now reads "the class group of level `S = Q` of IdelicReciprocityCountsAndCyclotomicClassGroups §7.1; it is a finite abelian group (§7.1 (b) there)"; the *Needs:* line, the scope list and the supplier contract name §7.1 (b), (d).
- C02 — repaired: the description now says 8.2 (c) rests on AutomorphicPadicLFunctionsPartII §0.1, §5.8 and IdelicReciprocityCountsAndCyclotomicClassGroups §7.5 (a), §8.5 (c), "a roadmap it did not cite before", and names §7.1 (b), (d), `MonoidAlgebra`, PadicFamilies §1.7 and MetaplecticAutomorphicForms §6.15.
- N01 — not repaired: line 392 is unchanged; carried as N01.
- N02 — not repaired: 8.2 has no Check; carried as N02.

## Verified sound

| Statement | Instances | README side | Other side (supplier or computation) | Result |
|---|---|---|---|---|
| 6.1 (a) `Cl_Q` is the class group of level `S = Q` | `Q = ∅`; `Q = {w}`, `w ≠ w̄` | `[U(1)]` modulo norm-one ideles integral at finite places, `≡ 1` on `Q`; archimedean part free | Idelic §7.1: `U(1)(𝔸_E)/(rational points · U(1)_S)`, `U(1)_S` integral finite part `≡ 1` on `S`, no archimedean condition | same quotient; `Q = ∅`: order divides `h_E` |
| 6.1 (a) finiteness | `S = Q` | "finite abelian group (§7.1 (b) there)" | §7.1 (b): the class group of level `S` is finite, any finite `S` | supported |
| 6.1 (a) tame characters factor through `Cl_Q` | `ϑ′ = (ξ, ψ, Q)`, also `ψ_w = 1` at some `w ∈ Q` | weight `0`, `ψ_w = 1` off `Q` (OneSided §3.4: triple with `ψ_w = 1` for `w ∉ Q`) | §7.1 (d): weight `0` and tame part trivial outside `S` exactly the characters of the class group; on `U(1)_Q`: `∏_{w∈Q} ψ_w(1) = 1` | factors; all characters of `Cl_Q` are reached |
| 6.1 (a) against SelmerBounds §2.3 | finite ideles | "writes the same group with finite ideles" | §2.3: finite `u`, `uū = 1`, modulo norm-one elements of `E^×` and units `≡ 1` on `Q`; archimedean factor of `U(1)_Q` is all of `U(1)(E ⊗ ℝ)`, so it drops | same group |
| Direction of supply | Idelic README at this head | 6.1, 8.2 need Idelic §7.1, §7.5, §8.5 | Idelic §7.1 *Needs:* 1.5, 2.4 (its own); no mention of this roadmap in its README | no cycle |

The rows for the statements the diff does not touch stand as in the previous review, of `619b15a`.

Overlap check: read DeterminantsOfThetaLiftChains, ThetaLiftChainsAndTheSeesawIdentity and the ShortGRH index at this head, and IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 and SelmerBoundsForAnticyclotomicTwists §2.3 for the changed passage. Shared object of the change: the class group of `U(1)` of level `Q`, owner IdelicReciprocityCountsAndCyclotomicClassGroups §7.1, now cited here; the other shared objects and owners are as in the previous review.

Source independence: changed passages only; 4 changed passages compared with 3 supplier sections (project texts), none shared beyond standard names; no literature locator is added by the diff; largest share Rallis1984b, 1 of 1 manifest locator (2.3, untouched); contents not compared, as no layer is added, removed or reordered.

Research link: 2.3 and 8.2 tie norms of theta lifts from `U(1)` to critical Hecke L-values (Rallis inner product formula: Rallis 1984, J.-S. Li 1992, T. Yang 1997); 8.2 (c) ties the route's algebraic part to Katz–Shimura algebraicity (Katz 1978; AutomorphicPadicLFunctionsPartII §5.8). Rests on the README.

- Cross-roadmap citations resolved at this head: IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 (b), (d) (unchanged since `619b15a`; that README's changes since are in its 5.2 and 11.3), OneSidedPrimeSumBoundsAndAdmissibleData §3.4, SelmerBoundsForAnticyclotomicTwists §2.3.
- The four places of the change (6.1 (a), its *Needs:* line, the scope list, the supplier contract) agree with each other on §7.1 (b), (d).
- Seeded sample: none of its targets falls in the changed passages (6.1 is not among them); no flagged or changed source locator.
- Pull request text: the paragraph on this roadmap was read against the head and against the README at the merge base (no citation there of IdelicReciprocityCountsAndCyclotomicClassGroups, MetaplecticAutomorphicForms, `MonoidAlgebra`, WeilRepresentationsOnBanachSpacesOfData §9.2 or SiegelWeilAndRallisFormulasOnUnitaryGroups §4.6; AutomorphicPadicLFunctionsPartII named without a dependency); no sentence is contradicted. Headings and Lean declarations: none removed or added, as the description says.
- Changes outside the ShortGRH family folders: none.
- Dependency check: `depcheck: 51 roadmaps, 249 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head.
- Elaboration: `lake env lean` of `Suggested.lean` gives no message; the file declares nothing and is unchanged since `619b15a`.

## Not verifiable

- The [ShortProof] declaration pointers (the external repository of the formal proof) were not opened; the change adds none.
- The description is cut in its section "Dependencies and the target list"; what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap follows [ShortProof], a formal proof in a public repository that the family index presents as a route to RH for Dirichlet L-functions; it is not a refereed publication (README, References).
