# Review of SchemeAndStackFoundations (pull request #9893 at 0c284aa)
**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines of §2.27 changed since `17cf8a3`, and of the pull request's title and description. The two repairs hold: §2.27 now names both forms of the Godement resolution and says the statements hold for each, which they do, and the Check on a one-point space is over `ℤ` with the signed and unsigned differentials computed, which are right. Accepted with no finding and one small correction, not blocking: a clause of the description's Validation paragraph is false of this pull request. One question for the author is carried over. Nothing is left for a human to decide.

## C01 — The description's Validation paragraph says that the diff has no path outside the roadmap folder, and it has three

The Validation paragraph ends by saying that the diff outside the roadmap's folder has 0 paths. Against `main` the pull request changes, besides `TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/`, the files `TauCetiRoadmap/SchemeAndStackFoundations/README.md` (90 lines added: §2.27 at the end of Layer 2), `TauCetiRoadmap/DeligneWeightsAndPurity/README.md` and the fingerprint-change record `goals/fingerprint-changes/DeligneWeightsAndPurity-8303bb71.toml`. A reader who trusts the clause does not look for them, although the paragraph on supplier additions two paragraphs above names the two supplier folders. The clause would be true as: "outside the roadmap's folder the diff changes only the supplier additions named above and the fingerprint-change record of DeligneWeightsAndPurity (three files)".

## Questions for the author

- Carried over, on text this round did not change. On the Zariski site `γ_n(F)` is "the isomorphism induced by any map over `F` from `G^•(F)` into an injective resolution" (§2.27, first paragraph), which leaves implicit the identification of `H^n(Γ(X, I^•))` with Mathlib's `Sheaf.H F n`, an `Ext` group whose connecting map is a Yoneda product. Is that identification meant to be the one that carries the snake connecting map to `Sheaf.H`'s exactly, not up to `(−1)^n`? An isomorphism of `δ`-functors that is the identity in degree `0` exists and is unique, so the statement is safe if `γ_n` is defined as that one; I did not compute the sign of the naive identification against Mathlib's convention.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

The previous report (of `17cf8a3`) has no finding (no R-numbered point). Its four small corrections:

- C01 (the id §2.27 is added by three other open pull requests) — not repaired: deferred (D01).
- C02 (the étale half cites a section this README lacks) — not repaired: deferred (D02).
- C03 — repaired: "in either of its two forms (the statements below hold for each): the cosimplicial complex … or the iterated-cokernel resolution of §2.5"; the Tau Ceti sentence of the route now says "and the iterated-cokernel form".
- C04 — repaired: "On a one-point space with coefficients `ℤ` … the differentials are `0, id, 0, id, …`; the sum of the cofaces without signs would give multiplication by `2, 3, 4, …` and `H⁰ = 0`."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.27, two forms of `G^•(F)`, "the statements below hold for each" | one-point space, `F = ℤ` | cosimplicial: terms `ℤ, ℤ, ℤ, …`, `d = 0, id, 0, …`, `H⁰ = ℤ`, `H^{>0} = 0`; cokernel form: `ℤ, 0, 0, …`, same cohomology | holds | none |
| "Its terms are `G` of sheaves" | both forms | cosimplicial `G^{n+1}(F) = G(G^n F)`; cokernel form `G(coker)`: both of the shape `G(−)`, so flasque (Zariski) or acyclic (étale) | holds | none |
| Exactness of `F ↦ G^•(F)` in the cokernel form | `0 → ℤ → ℤ → ℤ/2 → 0` on a point | `G = id`, cokernel of the unit `0`; in general `F → G(F)` injective and `G` exact, so the cokernel functor is exact by the nine lemma | holds | none |
| Pullback map "at each stage", cokernel form | `f = id`; open `U ⊂ X` | projection commutes with units, `f^{-1}` exact, so it passes to cokernels and to `G` of them; `f = id` gives the identity | holds | none |
| Étale `γ_n` for both forms | the étale Godement section at the RankGapsOnThickCrosses head (§2.28 there) | its *etaleGodement_cohomology* states the δ-isomorphism for `Γ(X, G^{•+1}(F))` and "the same holds for the iterated-cokernel form" | both forms covered | none |
| Check 1 (degree 0, cosimplicial form) | `Spec 𝔽_p`, étale, `F = ℤ` | `Γ(G(ℤ)) = ∏_P ℤ`; equaliser of the two cofaces `ℤ = Sheaf.H ℤ 0` | true | none |
| Check 2 (one point, `ℤ`) | degrees 0 to 3 | out of degree `n` there are `n + 2` cofaces, all `id`: signed sum `0, 1, 0, 1`; unsigned `2, 3, 4, 5`; signed `H⁰ = ℤ`, `H¹ = 0`, `H² = ℤ/ℤ = 0`; unsigned `H⁰ = ker(×2) = 0` | true, sees signs | none |
| Route, Tau Ceti sentence | `TauCeti.Topology.rightDerivedΓIsoGodement` | its target is the homology of sections of `godementResolution (ModuleCat R) X`, the iterated-cokernel resolution | as now stated | none |

The rows of the previous review for the statements this change does not touch stand as in the previous review, of `17cf8a3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.27 | this roadmap §2.5 | yes | yes: the Godement sheaf of the cokernel of the previous map, Tau Ceti's `godementResolution`, flasque terms | no other roadmap is cited by the changed lines |
| 2.27 | this roadmap, the section on Godement cochains on the small étale site | at the RankGapsOnThickCrosses head, §2.28 | yes: both forms, acyclic terms, δ-isomorphism, point systems | D02 |

- Changed passages: 25 lines in three hunks of §2.27 (the definition of `G^•(F)`, one sentence of the route, Checks 1 and 2), read in full with the section around them; no section, target, source or locator added.
- Library declarations opened at the pins: 3 (Tau Ceti `TauCeti.Topology.godementResolution`, `TauCeti.Topology.rightDerivedΓIsoGodement` in `Topology/Sheaves/Cohomology/Godement/Basic.lean`, `TauCeti.Topology.moduleCohomologyForgetComparison` in `Topology/Sheaves/Cohomology/Forget.lean`).
- Cross-roadmap citations resolved: the eight citations of `SchemeAndStackFoundations §2.27` in FunctionFieldLeadingTermsPartIV still meet a section of that id and subject.
- Automatic checks, rerun: `depcheck: 170 roadmaps, 1204 edges, 0 problem(s)`; `sections: 0 finding(s) against 10d011f5fe4c`; `lake env lean` on `Suggested.lean` (unchanged by the pull request): exit 0, 66 warnings, all `declaration uses sorry`.
- Changes outside the folder: the two other roadmap folders of the pull request and the fingerprint-change record; nothing else.
- Seeded sample: none of the 15 sampled targets lies in the changed lines or is cited by them.
- Fingerprints: no unit of this folder changes fingerprint against `main`.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII (the list by results is empty), and by object TopologicalSheafCohomology and the étale Godement section at the RankGapsOnThickCrosses head; nothing shared; the comparison with `Sheaf.H`, its naturality and its δ- and pullback-compatibility are owned here.

Source independence: changed passages only: 3 passages (the two forms of the resolution, Checks 1 and 2) compared with 1 source (Stacks, Section 20.30 (0FKR)), none shared; largest share: none, the change has no source locator; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: §2.27 serves FunctionFieldLeadingTermsPartIV 5.12 (c) and (h), which carry `Ш` and Lie-bundle cohomology computed on Godement cochains to Mathlib's `Sheaf.H`, toward the Birch–Swinnerton-Dyer formula over global function fields via Kato and Trihan's theorem; this rests on the consumer's README.

Scope: mainstream mathematics — the foundations this roadmap builds on include EGA IV (Publ. Math. IHÉS 28, 1966; venue verified from the masthead of the Numdam copy). The comparison of a canonical flasque (Godement) resolution with derived-functor cohomology as δ-functors, and pullback by universality, are Grothendieck, Tôhoku Math. J. (2) 9 (1957); the venue was verified at the Project Euclid landing page of its DOI. No statement rests on a manuscript of the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The sign with which the naive identification of `H^n(Γ(X, I^•))` with `Ext^n(ℤ_X, F)` meets Mathlib's `H.δ`: not computed (see the question).

## Source issues

- none

## For the human reviewers

- none
