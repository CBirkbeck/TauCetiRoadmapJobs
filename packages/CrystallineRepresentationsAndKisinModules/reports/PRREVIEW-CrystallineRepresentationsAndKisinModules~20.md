# Review of CrystallineRepresentationsAndKisinModules (pull request #3429 at 08d5774)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 3 lines changed since `b84efed`. The one earlier small correction is repaired: the route of 7.2 (e) now derives `PotentiallyMaxAdmissible` for `ρ'` from 3.2 (c) and only then potential crystallinity, using the finite rank of `T`. Two small corrections remain, neither blocking (one sentence of the description that the head now contradicts, and the part of 7.2 cited in the repaired sentence); the usual question about the unread formal source is left for a human.

## C01 — The description says the supplier's Frobenius-injectivity route is Caruso's; at this head it is Brinon's

The description reads "The supplier now cites Caruso’s radius-indexed Frobenius isomorphisms as the injectivity proof route." At this head, `TauCetiRoadmap/PadicPeriodRings/README.md` §4.1 (line 423) says "For Frobenius injectivity, follow Brinon, *On the injectivity of Frobenius on p-adic period rings*, Lemmas 1–3 and Proposition 1", and Caruso §3.2.2 is kept in its references only for the radius-indexed rings. This roadmap consumes that injectivity in 7.1 and 7.2 (a), so a reader of the description is sent to the wrong proof. A sentence that would be right: "The supplier proves Frobenius injectivity on `A_max` and `B_max` by Brinon's direct argument (Proc. AMS 2022, Lemmas 1–3 and Proposition 1), which covers every perfect residue field and `p = 2`."

## C02 — The repaired sentence of 7.2 (e) cites 7.2 (c) for `ρ'` before `ρ'` is known to be continuous; the part that needs no continuity is 7.2 (g)

In the route of 7.2 (e), line 1727, "hence is potentially crystalline by 7.2 (c), since `T` has finite rank" applies (c) to `ρ'` one sentence before the route proves that `ρ'` is continuous. Part (c) stands under the opening of 7.2, "Let `V` be a representation of `G_K`", and Layer 7 (line 1634) makes a representation a continuous action; part (g) states the same equivalence with "No finite `ℚ_p`-dimension, continuity or finite coefficient-field model is assumed" and, for the potential version, for `V` of finite dimension over `E = ℚ_p`. Nothing stated is affected: the argument of (c) (finitely many fixed elements span, all fixed by one `G_L`) does not use continuity, and the next step, 3.3 (b), needs only `PotentiallyMaxAdmissible`. The smallest change: cite "7.2 (g)" there, or move the clause after the continuity of `ρ'`.

## Previous findings

- C01 — repaired: route of 7.2 (e), "So `ρ = ρ'∘j`, and `ρ'` satisfies `PotentiallyMaxAdmissible` by 3.2 (c), hence is potentially crystalline by 7.2 (c), since `T` has finite rank." The part cited is C02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.2 (e), route: `ρ = ρ'∘j`, `ρ'` satisfies `PotentiallyMaxAdmissible` by 3.2 (c) | `ψ = j : Γ → G_{K_Γ}`, `j` onto, `ker j ≠ 1` | `j∘ψ = j` has open image; `j_*`(near `1` in `Γ`) = near `1` in `G_{K_Γ}`; 3.2 (c) filter clause gives the auxiliary condition for `ρ'` | true | none |
| 7.2 (e), route: "hence potentially crystalline …, since `T` has finite rank" | `T` free of rank `n` over `ℤ_p`; `T = 0`; `V` of infinite dimension | rank `n`: `n` fixed elements span, each fixed by an open subgroup, intersection contains one `G_L`; `T = 0`: trivially; infinite dimension: no common `L` forced, hence the hypothesis | true; hypothesis used | C02 (cite (g)) |
| 7.2 (e) statement (unchanged), against the new route | `ρ` trivial on `T = ℤ_p`; `ρ = χ^{-1}∘j` | trivial: `1⊗1` fixed, spans, `ρ' = 1` continuous; `χ^{-1}`: `t⊗1`-type unit period fixed, `ρ'` continuous, crystalline | consistent with route | none |
| 7.2 (b), sampled, source locator | `Caruso2019` Theorem 4.3.6, `μ = 1` | `Caruso2019` line 2663–2664: finite-dimensional `V` crystalline iff `B_μ`-admissible, `μ ≥ 1`; README adds the invariants comparison itself | supported | none |

Rows for untouched statements stand as in the previous review, of `b84efed`.

- Source locators checked against the text: 1 (`Caruso2019` line 2663, Theorem 4.3.6, p. 54); the changed lines cite no source locator.
- Library declarations opened: none; `Suggested.lean` is unchanged since `b84efed` and declares nothing.
- Cross-references resolved at this head: 3.2 (c) (README line 683), 7.2 (c) (line 1749), 7.2 (g), 3.3 (b), the Layer 7 convention (line 1634); PadicPeriodRings §4.1 Frobenius injectivity (line 423 of its README).
- Record: no layer or item added, removed or renumbered by the change.
- Pull request text: one sentence contradicted by the head (C01); the 3-line change is a proof-route sentence and needs no statement in the description.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no error, no warning. No change outside the pull request's own folders.
- Dependency check: `depcheck: 42 roadmaps, 352 edges, 0 problem(s)`.
- Overlap check: read SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory; `A_max`, `B_max⁺`, `B_max` and Frobenius injectivity are owned by PadicPeriodRings §4.1, the crystalline predicate and its scalar-extension theorem by PadicPeriodRings §4.3; this roadmap owns the presentations, the auxiliary admissibility predicates and their comparison (7.2). The other open pull request that changes this folder's `Suggested.lean` and the family index is named in the description with the order of rebasing.
- Source independence: 2 passages compared with 1 source (changed passages only), none shared; largest share ShortProof, 37 file locators, text not read; arrangement not compared (no layer added, removed or reordered).
- Research link: the README's purpose is the p-adic Hodge theory used by the formal proof [ShortProof], related in Layer 7 to Fontaine (1994), Colmez (1998) and Bloch–Kato (1990); the `B_max` criterion is Caruso (2019), Theorem 4.3.6. Rests on the README and `Caruso2019`.

## Not verifiable

- The files of [ShortProof] cited by the README: not read; the change alters none of those lines.
- The sampled sections 2.1, 3.1, 3.3, 3.4, 3.6, 4.1, 4.2, 5.4, 5.7, 5.8, 6.1, 6.2, 7.3, 7.4 are untouched by the change and were not re-reviewed (3.3 (b) and the Layer 7 convention were read for the changed sentence only).

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators is the repository [ShortProof] (37 file locators); its text was not read, so wording and arrangement were compared only with `Caruso2019`, on the changed passages.
