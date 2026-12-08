# Review of NormsOfThetaLiftsAndExchangeIdentities (pull request #3533 at 73cfb5f)
Folder: `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/`
**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the 2 lines changed since `0773b4c`, together with the pull request's title and description as they stand now. The two lines add IntegralRepresentationsOfGeneralLinearGroups §1.1 (i), §2.2 (b) to the supplier contracts, which now agree with the *Needs:* line of 7.2 and with the supplier's own statements, and the description now states that supplier; both small corrections of the previous review are repaired. There are no findings and no small corrections; two format notes are carried, neither blocking. The standing of the family's organising source is left to the human reviewers.

## N01 — 2.1 (b) relies on the later section 2.2 (c) without saying that 2.1 does not use it

2.1 (b), line 392, says "By 2.2 (c), which proves that the parameter `0` fits `O_X`, `φ_X` is `[U(1)(Ô) : J_X]` times the theta lift of the constant function `1`". The *Needs:* line of 2.1 cannot list 2.2 without a cycle. 2.7 marks its own forward reference with "Statements (a)–(c) do not use this"; the same clause in 2.1 (b) would tell an implementer that 2.1 does not wait for 2.2.

## N02 — 8.2 (c) fixes the ideal exponent against the idelic one without a Check

That convention decides which CM type carries `α`. A Check would pin it: for `c(τ) = z = 2` the idelic exponents are `(4, 0)`, the ideal exponent is `−4` on the type and `0` on its conjugate, so `α = 4`, `β = 0`; reading the idelic exponent of IdelicReciprocityCountsAndCyclotomicClassGroups §8.5 (c) as the ideal exponent of AutomorphicPadicLFunctionsPartII §0.1 would leave the type empty and make `χ_p` non-critical.

## Previous findings

The previous report, of `0773b4c`, had no finding (no R-numbered point). Its small corrections and format notes:

- C01 — repaired: the subsection "From other roadmaps" of the supplier contracts (lines 2251–2252) now reads "IntegralRepresentationsOfGeneralLinearGroups §1.1 (i), §2.2 (b) (the hook number `H(κ)` as the Fock norm of the highest weight vector, and its bound `H ≤ (L^L)^3` for `‖κ‖ ≤ L`)".
- C02 — repaired: the description's paragraph on this roadmap now says that the *Needs* line of 7.2 names these sections, "a roadmap it did not cite before, and the supplier contracts name these sections", and describes the paragraph *In standard terms* of 7.2.
- N01 — not repaired: line 392 is unchanged; carried as N01.
- N02 — not repaired: 8.2 has no Check; carried as N02.

## Verified sound

| Statement | Instances | README side | Other side (supplier or computation) | Result |
|---|---|---|---|---|
| Supplier contracts, new entry: `H(κ)` is the Fock norm of the highest weight vector | supplier §1.1 (i) at this head | "the hook number `H(κ)` as the Fock norm of the highest weight vector" | §1.1 (i): `H(κ) := ⟨v_κ, v_κ⟩_F ∈ ℤ`, `⟨p, p′⟩_F = Σ_α α!·p_α·p′_α` | agree |
| Supplier contracts, new entry: `H ≤ (L^L)^3` for `‖κ‖ ≤ L` | `κ = 0`, `L = 0`; one row of `k` boxes, `L = k = 1, 2`; one column of height 2, `L = 2` | `H ≤ (L^L)^3` | supplier §2.2 (b), same words, `‖κ‖` = number of boxes; `κ = 0`: `H = ⟨1, 1⟩ = 1 ≤ (0^0)^3 = 1`; row: `k! = 1 ≤ 1`, `2 ≤ 64`; column: `1 + 1 = 2 ≤ 64` | agree; holds on each instance |
| 7.2 (c) with its *Needs:* line and the new contract entry | `‖μ⁻‖ ≤ L` | `hk ≤ exp(x^{999})`; *Needs:* "§1.1 (i), §2.2 (b) (the hook number and its bound)" | line 1788 and lines 2251–2252 name the same two sections; the README names the supplier in these and line 1784 only | the two places agree |
| Direction of supply | supplier README at this head | consumes IntegralRepresentationsOfGeneralLinearGroups §1.1, §2.2 | the supplier names this roadmap once, as a consumer in its overview (line 72); §2.2 *Needs:* is "1.1, 1.2, 2.1, 2.4 (a)" | no cycle |

The rows for the statements the diff does not touch stand as in the previous review, of `0773b4c`.

Overlap check: read IntegralRepresentationsOfGeneralLinearGroups (§1.1, §2.2 and its consumers), DeterminantsOfThetaLiftChains and ThetaLiftChainsAndTheSeesawIdentity as named by the changed passage and its section; shared object of the change: the hook number, owner IntegralRepresentationsOfGeneralLinearGroups §1.1 (i), cited here; the other shared objects and owners are as in the previous review.

Source independence: changed passages only; 1 changed passage compared with 2 supplier sections (project texts), nothing shared beyond the formula and standard names; no literature locator is added by the diff; largest share Rallis1984b, 1 of 1 manifest locator (2.3, untouched); contents not compared, as no layer is added, removed or reordered.

Research link: 2.3 and 8.2 tie norms of theta lifts from `U(1)` to critical Hecke L-values (Rallis inner product formula: Rallis 1984, J.-S. Li 1992, T. Yang 1997); 8.2 (c) ties the route's algebraic part to Katz–Shimura algebraicity (Katz 1978; AutomorphicPadicLFunctionsPartII §5.8). Rests on the README.

- Cross-roadmap citations resolved at this head: IntegralRepresentationsOfGeneralLinearGroups §1.1 (i), §2.2 (b) (statement, bound and the definition of `‖κ‖` read); the headings 1.1 and 1.2 of that README gained anchor lines since `0773b4c`, ids and subjects unchanged.
- Files changed outside the folder since `0773b4c` (nine, all in the family): read for what this roadmap cites; none changes a section this README cites. CongruencesOfTwistedThetaLifts' consumer bullet for this roadmap is unchanged. Changes outside the ShortGRH family folders: none.
- Seeded sample: none of its targets falls in the changed passage (the supplier contracts); no flagged or changed source locator.
- Pull request text: the title, the opening paragraphs and the paragraph on this roadmap were read against the head and against the folder's change from the merge base: the roadmaps the README names now and did not at the merge base (IdelicReciprocityCountsAndCyclotomicClassGroups, IntegralRepresentationsOfGeneralLinearGroups, MetaplecticAutomorphicForms as suppliers or cited sections; LengthBoundsInPadicFamilies §1.7a in prose only, with "no statement of this roadmap rests on it") match the description's account of suppliers; no heading, layer or Lean declaration is removed; no sentence is contradicted.
- Dependency check: `depcheck: 47 roadmaps, 201 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head.
- Elaboration: `lake env lean` of `Suggested.lean` gives no message; the file declares nothing and is unchanged since `0773b4c`.

## Not verifiable

- The [ShortProof] declaration pointers (the external repository of the formal proof) were not opened; the change adds none.
- The description is quoted to a cut; what follows the cut (after the paragraph on SecondMomentsOfPoincareSeries) was not read.

Automatic checks set aside as false positives: a rerun of the checks without the list of the pull request's own folders reports the sibling folders of the ShortGRH family as changes outside the roadmap folder; they are the pull request's own.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap follows [ShortProof], a formal proof in a public repository that the family index presents as a route to RH for Dirichlet L-functions; it is not a refereed publication (README, References).
- The decisions recorded for this pull request (cocycles replaced by classes and Selmer groups; the list of 2026-12-07) name no section of this roadmap; the change since `0773b4c` touches nothing they cover.
