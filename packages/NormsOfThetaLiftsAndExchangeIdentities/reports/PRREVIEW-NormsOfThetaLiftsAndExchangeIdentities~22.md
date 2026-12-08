# Review of NormsOfThetaLiftsAndExchangeIdentities (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/`
**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the 13 lines changed since `803f4cc`: the Petersson product as the inner product of `L²` is now cited from AdelicUnitaryGroupsAndAlgebraicModularForms §5.1, where it is stated, and 7.2 gains a paragraph *In standard terms* that reads the hook number of `μ⁻` as a product of hook lengths, with IntegralRepresentationsOfGeneralLinearGroups §1.1 (i), §2.2 (b) on its *Needs:* line. Both are true and the citations are downward. There are no findings; two small corrections (the new supplier is missing from the supplier contracts and from the description) and two format notes carried from the previous review, none blocking. The standing of the family's organising source is left to the human reviewers.

## C01 — The supplier contracts do not name IntegralRepresentationsOfGeneralLinearGroups, which 7.2 now needs

The *Needs:* line of 7.2 (lines 1787–1788) now lists "IntegralRepresentationsOfGeneralLinearGroups §1.1 (i), §2.2 (b) (the hook number and its bound)", and these are the only two mentions of that roadmap in the README: the section "Exact supplier contracts" (its subsection "From other roadmaps", lines 2234–2255) has no entry for it, so a reader who takes the list of suppliers from there misses one. Adding to that subsection "IntegralRepresentationsOfGeneralLinearGroups §1.1 (i), §2.2 (b) (the hook number `H(κ)` as the Fock norm of the highest weight vector, and its bound `H ≤ (L^L)^3` for `‖κ‖ ≤ L`)" would make the two places agree.

## C02 — The description does not say that this roadmap now takes the hook number from IntegralRepresentationsOfGeneralLinearGroups

The description's paragraph on this roadmap lists the suppliers it gains (IdelicReciprocityCountsAndCyclotomicClassGroups, MetaplecticAutomorphicForms, PadicFamilies §1.7, sections of WeilRepresentationsOnBanachSpacesOfData and SiegelWeilAndRallisFormulasOnUnitaryGroups) but not IntegralRepresentationsOfGeneralLinearGroups, which the README at the merge base does not cite at all and which the *Needs:* line of 7.2 now names. A sentence there would do: "The *Needs* line of 7.2 names IntegralRepresentationsOfGeneralLinearGroups §1.1 (i), §2.2 (b), a roadmap it did not cite before, for the hook number and its bound, and a paragraph *In standard terms* gives the hook number of `μ⁻` as a product of hook lengths."

## N01 — 2.1 (b) relies on the later section 2.2 (c) without saying that 2.1 does not use it

2.1 (b), line 392, says "By 2.2 (c), which proves that the parameter `0` fits `O_X`, `φ_X` is `[U(1)(Ô) : J_X]` times the theta lift of the constant function `1`". The *Needs:* line of 2.1 cannot list 2.2 without a cycle. 2.7 marks its own forward reference with "Statements (a)–(c) do not use this"; the same clause in 2.1 (b) would tell an implementer that 2.1 does not wait for 2.2.

## N02 — 8.2 (c) fixes the ideal exponent against the idelic one without a Check

That convention decides which CM type carries `α`. A Check would pin it: for `c(τ) = z = 2` the idelic exponents are `(4, 0)`, the ideal exponent is `−4` on the type and `0` on its conjugate, so `α = 4`, `β = 0`; reading the idelic exponent of IdelicReciprocityCountsAndCyclotomicClassGroups §8.5 (c) as the ideal exponent of AutomorphicPadicLFunctionsPartII §0.1 would leave the type empty and make `χ_p` non-critical.

## Previous findings

The previous report, of `803f4cc`, had no finding (no R-numbered point) and no small correction. Its format notes:

- N01 — not repaired: line 392 is unchanged; carried as N01.
- N02 — not repaired: 8.2 has no Check; carried as N02.

## Verified sound

| Statement | Instances | README side | Other side (supplier or computation) | Result |
|---|---|---|---|---|
| 7.2, *In standard terms*: `hk` is the product of the hook lengths of the diagrams of `μ⁻` | one row of length `k`; one column of height `2` | `hk` = squared Fock norm of the highest vector of `μ⁻` | row: `⟨y₁^k, y₁^k⟩_F = k!`, hooks `k·(k−1)⋯1 = k!`; column: `Δ₂ = y₁₁y₂₂ − y₁₂y₂₁`, norm `1 + 1 = 2`, hooks `2·1` | agree |
| 7.2, *In standard terms*: `μ⁻` has no column of height ≥ rank of `V°` | 3.2 (a) with `V° = I_m` | cites 7.1 (b), 3.2 (a) | 3.2 (a): `k⁻` has no column of height `h`, `#m ≤ h < #n`; 7.1 (b): the splitting is divided for `O_j(ϑ)`; so `μ⁻` is a weight for `m` in the sense of the supplier's §1.1 (heights `1 ≤ h < N_τ`) | supported |
| 7.2 (c) against its new *Needs:* entry | `‖κ‖ ≤ L` | `hk ≤ exp(x^{999})`; "(the hook number and its bound)" | supplier §1.1 (i): `H(κ) := ⟨v_κ, v_κ⟩_F ∈ ℤ`; §2.2 (b): `0 < H ≤ (L^L)^3`; §2.2 *In standard terms*: hook product over `τ`, "no statement of this roadmap uses the value" | the cited sections state what is used; "(c) does not use this value" is consistent |
| Class sums and Petersson products (Conventions, line 117): the Petersson product as the inner product of `L²` | supplier §5.1 and §8.1 (b) at this head | cites §5.1 | §5.1: on square-integrable functions the Petersson product is the inner product of `L²(Γ_V\G(s))` for the quotient measure; §8.1 is now an index pointing to 5.1 | citation at the owner; the three places (lines 117, 2196, 2248) agree |
| Direction of supply | supplier READMEs at this head | 7.2 needs IntegralRepresentationsOfGeneralLinearGroups §1.1, §2.2 | that README names this roadmap only as a consumer in its overview (line 72); §1.1 (i) and §2.2 (b) exist on main under the same ids | no cycle |

The rows for the statements the diff does not touch stand as in the previous review, of `803f4cc`.

Overlap check: read IntegralRepresentationsOfGeneralLinearGroups (§1.1, §2.2, its list of what it owns), AdelicUnitaryGroupsAndAlgebraicModularForms (§5.1, §8.1) and the ShortGRH index at this head. Shared object of the change: the hook number, owner IntegralRepresentationsOfGeneralLinearGroups §1.1 (i), cited here; the Petersson product, owner AdelicUnitaryGroupsAndAlgebraicModularForms §5.1, cited here; the other shared objects and owners are as in the previous review.

Source independence: changed passages only; 4 changed passages compared with 2 supplier sections (project texts), none shared beyond standard names; no literature locator is added by the diff; largest share Rallis1984b, 1 of 1 manifest locator (2.3, untouched); contents not compared, as no layer is added, removed or reordered.

Research link: 2.3 and 8.2 tie norms of theta lifts from `U(1)` to critical Hecke L-values (Rallis inner product formula: Rallis 1984, J.-S. Li 1992, T. Yang 1997); 8.2 (c) ties the route's algebraic part to Katz–Shimura algebraicity (Katz 1978; AutomorphicPadicLFunctionsPartII §5.8). Rests on the README.

- Cross-roadmap citations resolved at this head: AdelicUnitaryGroupsAndAlgebraicModularForms §5.1, §8.1; IntegralRepresentationsOfGeneralLinearGroups §1.1 (i), §2.2 (b) and the paragraph *In standard terms* of §2.2 (also present on main under the same ids).
- Seeded sample: none of its targets falls in the changed passages (7.2 is not among them; 7.3 to 7.5 are untouched); no flagged or changed source locator.
- Pull request text: the paragraph on this roadmap was read against the head; no sentence is contradicted; one change is left unstated (C02). Headings and Lean declarations: none removed or added.
- Changes outside the ShortGRH family folders: none. The index's changes since `803f4cc` do not concern this roadmap.
- Dependency check: `depcheck: 45 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head.
- Elaboration: `lake env lean` of `Suggested.lean` gives no message; the file declares nothing and is unchanged since `803f4cc`.

## Not verifiable

- The [ShortProof] declaration pointers (the external repository of the formal proof) were not opened; the change adds none.
- The column-height convention of the diagrams of a descent pair (heights below the rank of `V`) was read from ThetaLiftChainsAndTheSeesawIdentity's conventions, not from its §2.16 statement by statement.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap follows [ShortProof], a formal proof in a public repository that the family index presents as a route to RH for Dirichlet L-functions; it is not a refereed publication (README, References).
- The decisions recorded for this pull request (cocycles replaced by classes and Selmer groups; the list of 2026-12-07) name no section of this roadmap; the change since `803f4cc` touches nothing they cover.
