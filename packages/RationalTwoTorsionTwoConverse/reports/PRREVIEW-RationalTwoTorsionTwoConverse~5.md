# Review of RationalTwoTorsionTwoConverse (pull request #3403 at 8f55bfc)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The finding of the previous round is repaired: the request to HalfIntegralWeightModularForms now takes the Waldspurger packet of π_F ⊗ χ₋₄, states the normalization of the packets in one clause, and §8.1 carries the pair (37a, t = 1) as a Check, whose values I recomputed. The format note is repaired as well (the additive character is now 𝐞). There are no small corrections and no format notes; scope, licence and the requests to roadmaps on main are left to the human reviewers.

## Previous findings

- R01 — repaired: "the Waldspurger packet of π_F ⊗ χ₋₄ relative to the additive character 𝐞" in the route of §8.1; in the request, "a cuspidal automorphic member of the packet of π relative to 𝐞 with a nonzero global 𝐞_t-Whittaker functional has L(1/2, π ⊗ χ_t) ≠ 0".
- N01 — repaired: the additive character is 𝐞 in the route of §8.1 and in the request; ψ there is only the Dirichlet character of the classical form.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| request for a packet member (changed) | F = 37a, t = 1; general t with π′ = π_F ⊗ χ₋₄; local packets at principal series, Steinberg, ∞ | a₂, a₃, a₅, a₃₇ = −2, −3, −2, −1; ε(F) = −1; ε(F ⊗ χ₋₄) = χ₋₄(−37)(−1) = +1; L(F ⊗ χ₋₄, 1) = 2.45139; L(1/2, π′ ⊗ χ_t) = L(F ⊗ χ₋ₜ, 1) | true for π′; hypothesis and normalization now agree | none |
| §8.1 route, existence step (changed) | σ = ±1, F of E^(−σ), t = D₀ | hypothesis L(F ⊗ χ_(−D₀), 1) = L(E^(σD₀), 1); π_F ⊗ χ₋₄ ↔ E^((−σ)(−1)) = E^(σ); coefficient at D tests E^(σ) ⊗ χ_D = E^(σD), as the statement's "a(D) ≠ 0 exactly when L(E^(σD), 1) ≠ 0" | sound | none |
| §8.1 new Check (37a, t = 1) | packet of π_F against packet of π_F ⊗ χ₋₄ | hypothesis at t = 1: 2.45139 ≠ 0; packet of π_F would need L(F, 1) ≠ 0, but ε(F) = −1 gives L(F, 1) = 0 | true, and it separates the two packets | none |
| pointer to HalfIntegralWeightModularForms §5.6 with k = 1 | §5.6 on main | the identity there compares a_g(t)² with L(F ⊗ χ_((−1)^k t), k); at k = 1 this is L(F ⊗ χ₋ₜ, 1) | sound | none |

The rows for the untouched statements stand as in the previous review, of `b0ef9b8`.

- Source locators checked against the text: OAI Proposition 7.1 and the opening of its proof (OAI lines 2605–2640, pp. 53–54); the positive index D tests the twist by χ_(−D) of E^(−σ), as the changed route has it. None of the fifteen sampled targets lies in a changed passage.
- Cross-roadmap citations resolved on main: HalfIntegralWeightModularForms §§4.5, 5.6; MetaplecticAutomorphicForms §7.49.
- Library declarations: none in the changed passages; `Suggested.lean` is unchanged since `b0ef9b8`.
- Dependency check: `depcheck: 51 roadmaps, 286 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. Elaboration of `Suggested.lean` at the pins: seven warnings, all `sorry`.
- Pull request text: the title and description still describe the head (a new roadmap, one open supplier, RankOneConverse); the change adds no supplier and removes nothing. No file changed outside the folder.
- Overlap check: read RankZeroOneBSDPartII, RankOneConverse, KatoEulerSystems, CMRankZeroConverse, HeegnerPointEulerSystems, ModularIwasawaMainConjecturesPartII; nothing shared (as at `b0ef9b8`; the change adds no object of this roadmap's own).
- Source independence: changed passages only; 3 passages compared with 1 source (OAI, p. 54), none shared (the packet normalization and the 37a Check are not in the source); largest share OAI, 98 of about 128 locators; the diff adds, removes or reorders no layer, so the arrangement stands as compared earlier: independent.
- Research link: §9.9 is Theorem 1.1 of OpenAI's preprint of 7 October 2026, a 2-converse to Gross–Zagier (1986) and Kolyvagin (1990), beside Burungale–Tian (2026) for CM curves; with Smith (2026) it gives Goldfeld's density statement for twist families with two-torsion. Rests on the README's references and OAI §1.

## Not verifiable

- Waldspurger 1981 (Théorème 1 and the conditions (H1), (H2), p. 378; Corollaire 2, pp. 483–484): no open copy. That Théorème 1 is "the classical form" of the request was not read in the original.
- Waldspurger 1991 (the normalization of the packets): no open copy; the normalization clause was checked against the restatement in Gan–Ichino (arXiv:1705.10106, §1) used in the previous round and against HalfIntegralWeightModularForms §5.6.
- Shimura 1973 (levels and characters of the twist, U(t) and V(t)): paywalled; those requests are unchanged.
- The proofs of the preprint: the review checks each statement against the preprint and the roadmap's own examples, not that the preprint's theorem is correct.

## Source issues

- none

## For the human reviewers

- **Scope.** The source of every target (98 of about 128 locators) is an unrefereed preprint dated 7 October 2026, signed "OpenAI" with no named author; I found no refereed statement of §9.9. Its proof is not checked here.
- **Licence.** The preprint was read from the `openai/math` GitHub repository at the commit the README links, treated as the author's own page; no licence for the text was looked up.
- **Suppliers.** The README asks roadmaps on main for ten statements they do not have (three from SelmerIwasawaCohomology, six from HalfIntegralWeightModularForms, one from PadicMeasuresIwasawaAlgebras); no plan file records them, so those roadmaps have not been told.
- **Not tested.** Waldspurger 1981 and 1991 and Shimura 1973, the sources of the six half-integral-weight requests, could not be read; the wording of those requests was not compared with them.
