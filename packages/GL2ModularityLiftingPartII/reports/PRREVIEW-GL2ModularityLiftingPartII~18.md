# Review of GL2ModularityLiftingPartII (pull request #4856 at cd43131)

**Verdict:** accepted

**Summary.** An incremental re-review of the one README line changed since `cb1d41f`, and of the pull request's title and description against this head. The rewritten last clause of the `gap:rational-minimal-conditions` contract now says what is wanted at the remaining primes, and what it says is true: it agrees with CG18 Definition 3.1 and with LocalGaloisDeformationRings §2.34, and the statement it asks for was checked on instances. The title and the description's sentences on this folder agree with the head. Accepted with no finding, no small correction and two format notes carried over from untouched text; nothing is left for a human to decide.

## N01 — Untouched text: the README carries 67 locators of the form "cg18 line N" (for example in the Conventions, line 28, and §5.2, line 839)

These are line numbers of a private text extraction that no reader can resolve. Each stands beside the theorem number and printed page, which suffice; the clauses could be dropped in a separate pull request.

## N02 — In the route of §5.2 (line 839), "rather than the stronger supplier statement" calls §3.5 stronger; it has the stronger hypothesis and is the weaker theorem

AutomorphyLiftingBeyondTaylorWiles §3.9 ends "When clause (ii) also holds this is §3.5". Wording such as "rather than §3.5, which also assumes clause (ii)" would say it.

## Previous findings

- The previous report (of `cb1d41f`) had no finding (no R01).
- Its C01 (the remaining part of `gap:rational-minimal-conditions` did not say what is wanted) — repaired: line 1320 now reads "Definition 3.1 imposes only the Teichmüller determinant, and the contract asks for the statement that every lift with that determinant has reduction injective on ρ(I_ℓ)". The repair keeps the case as "ρ̄|G_ℓ absolutely irreducible, nonvexing" rather than narrowing it to irreducible inertia, and adds a sentence saying exactly what §2.34 leaves open for reducible inertia; that is accurate (table below). No new problem.
- Its N01 ("cg18 line N" locators) — not repaired, untouched text: written again as N01.
- Its N02 ("the stronger supplier statement" in §5.2) — not repaired, untouched text: written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Contract sentence, line 1320: at a nonvexing ramified ℓ with ρ̄\|G_ℓ absolutely irreducible, CG18 Def. 3.1 imposes only the determinant | the four clauses of Def. 3.1 (cg18 lines 586–595) | (1) determinant; (2) primes outside Q ∪ S(ρ̄); (3) x ∈ T(ρ̄) only; (4) reducible ρ̄\|G_x only. Irreducible, nonvexing: (1) alone | holds | none |
| Same line: every lift with Teichmüller determinant has reduction injective on ρ(I_ℓ), inertia reducible | ρ̄\|I = ξ ⊕ ξ^ℓ; lift twists ξ by η of p-power order with η^(ℓ+1) = 1. p = 3, ℓ = 7; p = 5, ℓ = 3; vexing p = 3, ℓ = 5 | ℓ = 7: η³ = 1 and η⁸ = 1 give η = 1; ℓ = 3: gcd(5, 8) = 1, η = 1; ℓ = 5: η³ = 1, η⁶ = 1, η free (3 choices), so clause (3) is needed there | holds; vexing case excluded as stated | none |
| Same line, inertia absolutely irreducible | lift = (prime-to-p lift) ⊗ χ, χ of p-power order on inertia; p odd; p = 2 as wrong model | determinant fixed gives χ² = 1, so χ = 1 for p odd; for p = 2 a quadratic χ would survive (p ≥ 3 is standing) | holds | none |
| Same line: "§2.34 states injectivity as a deformation problem at every residue cardinality q, but not that the determinant forces it when q ≢ −1 mod p" | LocalGaloisDeformationRings §2.34, paragraph "Vexing primes", at this head | hypothesis: ρ̄ absolutely irreducible, ρ̄\|I_K reducible over k̄, no congruence on q; conclusion: minimal ramification = injectivity on ρ(I_K), a local deformation problem "with or without fixed determinant"; no forcing statement | agrees | none |
| Conventions, line 28 (cites the contract): "Local residual reducibility is tested over k̄" | k-irreducible but k̄-reducible ρ̄\|G_ℓ (image in a nonsplit torus) | counted reducible by the convention, so it falls under clause (4), not under the rewritten clause; the two descriptions of "the rest" agree | consistent | none |
| `minimal_weight_one_modularity`, `minimal_lift_finite_image` (unchanged; §7.1's *Needs:* line cites the contract) | elaboration at the pins | `Suggested.lean` unchanged since `cb1d41f`; `sorry` warnings at lines 142 and 180 only | holds | none |

The rows for untouched statements stand as in the previous review, of `cb1d41f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, LocalGaloisDeformationRings paragraph on `gap:rational-minimal-conditions` (line 1320) | LocalGaloisDeformationRings §2.34 | yes, on `main` and at this head (heading "2.34 Rank-two minimal conditions with Teichmüller determinant: invariant summands and vexing primes") | yes: invariant-summand condition = minimal ramification with Teichmüller determinant on every object of C_O; injectivity on inertia as a deformation problem for absolutely irreducible ρ̄ with reducible inertia | the README's account of what §2.34 does not state is also accurate |

- Changed passages: one README line (the last clause of one contract paragraph). Against its merge base (`cc01c42`) the pull request changes 26 lines of this README and no Lean file; no heading and no declaration is removed or added.
- Seeded sample: none of the fifteen targets lies in the changed line; §3.5 and §3.6 cite the contract in their *Needs:* lines and use it as the rewritten clause describes (minimal away-p conditions with Teichmüller determinant).
- Source locators checked against the text: 1 (CG18 Definition 3.1, pp. 310–311, all four clauses).
- Cross-roadmap citations resolved: LocalGaloisDeformationRings §2.34 (on `main`; that folder is not changed by this pull request). Its consumer sentence names this roadmap's conventions and §§3.5, 3.6 and 7.1, which are the places that cite it.
- Overlap check: read GL2ModularityLifting, SerreWeightAndLevelOptimisation, CompletedCohomologyAndLocalGlobalCompatibility, GSp4NonregularModularityLifting; nothing shared beyond what the previous review recorded (minimal conditions at ramified primes: LocalGaloisDeformationRings §2.34, with the remainder a declared contract on that roadmap). No cited id is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none; #4628 and #4629 do not conflict with it in this folder.
- Dependency check: `depcheck: 28 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is noted and is never a finding; the sixteen contracts inherited from `main` are unchanged in number. Elaboration of `Suggested.lean`: two `sorry` warnings only.
- Pull request text, read in full from the live body at this head: title "Close 96" = 89 citations + 7 consumer statements, as the bullets say; the table of new units has 82 units in 23 suppliers (counted), including §ALS.4.15, §R16.3.10 and §R16.3.11, which this README cites; the pull request changes 48 README files and seven `Suggested.lean` files and nothing else (counted from the diff against `main`). The sentences on this folder agree with the head: `gap:principal-local-selectors` stays declared with its added sentence (line 1346); the bullet on `gap:rational-minimal-conditions` describes the rewritten clause as it now reads; the #4867 bullet's four lines (§3.6 *Needs:*, Layer 3 and Layer 5 dependencies, Scope and ownership) each keep both edits.

Source independence: changed passages only; 1 changed passage compared with 1 source (CG18 Definition 3.1), none shared (the clause is the roadmap's own account of what the definition leaves over, in its own notation); largest share cg18, as in the previous reviews; contents not compared (no layer added, removed or reordered).

Research link: Layers 6–7 state the minimal weight-one R = T, modularity and finite-image theorems and the conditional Bianchi R = T of Calegari–Geraghty 2018 (CG18 Theorems 1.3–1.4 and corollaries); rests on the README summary and on CG18 §1, read in an earlier review.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
