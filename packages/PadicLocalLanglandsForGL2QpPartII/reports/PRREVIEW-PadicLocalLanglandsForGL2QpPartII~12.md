# Review of PadicLocalLanglandsForGL2QpPartII (pull request #4856 at 86a2d65)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 8 lines changed since `a4f39ad`, all in §3.4. The previous finding is repaired: §3.4 now requires that the odd prime s divide ℓ+1 exactly once, and with that hypothesis the choice of the character at ℓ and the Check that supports it hold as written; I recomputed both, and the negative control ℓ = 17, s = 3 that the Check now carries. One small correction on untouched text (line-number locators), no format note, none blocking; the hypothesis at p = 2 remains a question for the human reviewers.

## C01 — Untouched text: README, throughout: source locators given as line numbers of a text extraction

Carried from the previous review, unchanged by this head: 74 locators of the form "line N" or "lines N–M" remain, for example "DLB17 lines 104–106" in Conventions and "DLB17 lines 2773–2781" in §7.3. A reader holding the published papers cannot find a place by these; where a numbered statement stands beside the line number, the line number can be dropped. For a separate pull request.

## Previous findings

- R01 — repaired: "ℓ+1 has an odd prime factor s ≠ p dividing it exactly once" (§3.4, line 476); the Check (line 488) derives the criterion from it and records ℓ = 17, s = 3 as the case it excludes.
- C01 — not repaired: 74 line-number locators remain in untouched text; written again as C01 above.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| §3.4, hypothesis on s | s odd, s ∥ ℓ+1 | s ∤ ℓ−1, s ∥ ℓ²−1 | s ∣ ℓ+1 and s ∣ ℓ−1 give s ∣ 2; v_s(ℓ²−1) = v_s(ℓ+1) + 0 = 1 | holds |
| §3.4, character of order s on units of order s | 𝔽_(ℓ²)^× cyclic of order n = ℓ²−1, θ = χ^(kn/s), x = g^(n/s) | determined by restriction | θ(x) = exp(2πi·k·(n/s)/s); s ∤ n/s, so ≠ 1 for s ∤ k: restriction injective | holds |
| §3.4, choice of ξ′ at ℓ | ψ = ξ_ℓ/(ξ_ℓ∘c), θ over the s−1 characters of order s | at most one choice trivial on units of order s | ratio is ψθ²; on the Sylow s-subgroup ψ_sθ² = 1 has at most one solution θ (s odd); s−1 ≥ 2 | holds |
| §3.4, named primes | (ℓ, s, p): (5, 3, p ≠ 3, 5), (2, 3, 5), (19, 5, 3) | s ∥ ℓ+1, s ≠ p, ℓ ≠ p | 6 = 2·3; 3; 20 = 2²·5; ℓ²−1 = 24, 3, 360 with s² = 9, 9, 25 dividing none | holds |
| §3.4, negative control | ℓ = 17, s = 3, 𝔽₂₈₉^× of order 288 = 2⁵·3² | both θ of order 3 trivial on units of order 3 | θ = χ^96, χ^192 = (χ^32)³, (χ^64)³; on x of order 3, η³(x) = η(x³) = 1 | as stated; excluded since 9 ∣ 18 |
| §3.4, θ/(θ∘c) | θ of order s ∣ ℓ+1; θ of order 2, ℓ odd | θ² of order s; trivial | θ^(1−ℓ) = θ^(2−(ℓ+1)) = θ²; ℓ−1 even gives θ^(1−ℓ) = 1 | holds |
| §3.4, consequence for r̄ | ξ′_ℓ/(ξ′_ℓ∘c) of order s on units of order s, s ≠ p | ξ′_ℓ not norm-invariant; λ̄/λ̄^c of order divisible by s on inertia at ℓ | a norm-invariant character has trivial ratio; reduction injective on roots of unity of order s prime to p | holds |

The rows of the previous review, of `a4f39ad`, for the statements this change does not touch stand as written there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | PadicLocalLanglandsForGL2Qp §4.4 | yes | yes: K-type of a supercuspidal inertial class | supplier unchanged since `a4f39ad` |
| 3.4 | CompletedCohomologyAndLocalGlobalCompatibility §§2.8, 6.4 | yes | yes: type-specialised modules with reduced Hecke algebra; one form from a CM character with p and ℓ inert | supplier unchanged since `a4f39ad` |
| 3.4 | GL2AutomorphicRepresentationsAndTransfer R16.1.8, R17.3, R17.5.16 | yes, at this head | yes: finite-order Hecke character with prescribed full local components; Jacquet–Langlands; CM character with prescribed component at 𝔭 and non-norm component at v | folder unchanged since `a4f39ad` |
| 3.4 | GlobalGaloisDeformations §§3.7, 5.1, 5.2, 5.7 | yes | yes: presentation over local rings; Taylor–Wiles data; residual hypotheses; existence for odd p | supplier unchanged since `a4f39ad` |
| 3.4 | LocalGaloisDeformationRings §§2.13, 3.4, 3.9, F.0.1, F.2.9 | yes | yes: ℓ ≠ p rings; fixed-type quotient; dimensions; completed products; fixed determinant | supplier unchanged since `a4f39ad` |
| 3.4 | DeformationAndDerivedPatchingAlgebra §§5.2–5.5 | yes | yes: patched module and depth equality | supplier unchanged since `a4f39ad` |

- Change read in full: 4 lines replaced in the README of the folder (the statement and the first two Checks of §3.4); no heading, layer, supplier citation or Lean line changes. No other passage of the folder, and no other roadmap, states the hypothesis on ℓ and s (searched for it in the folder and in CompletedCohomologyAndLocalGlobalCompatibility §6.4).
- Seeded sample: of its targets only §3.4 lies in the changed passages; the changed sentences carry no source locator (the route is in no cited source), so no locator was due.
- Cross-roadmap citations resolved: 6 rows above, 17 section ids found under their headings; none of the six supplier READMEs changed between `a4f39ad` and this head.
- Dependency check: `depcheck: 38 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/PadicLocalLanglandsForGL2QpPartII/Suggested.lean` exits 0 with no message; the file declares nothing, so the `#check` comparison and the one-tactic probe are empty.
- Changes outside the folder: against `main`, every changed file lies in the pull request's own roadmap folders; none elsewhere.
- Pull request's text: the paragraph on this folder (§1.7; the new §§4.15 and 3.4, "proved for odd p by patching … and assumed at p = 2"; R16.2.16; the *In Tau Ceti:* lines) agrees with this head; the added clause on s changes nothing it states.
- Overlaps: one other open pull request changes this folder (the marking of core roadmaps) and merges cleanly; no cited id is dropped or defined only by an open revision; the shared new ids are D01.

Overlap check: read PadicLocalLanglandsForGL2Qp, ProetaleCohomologyOfPAdicCurvesAndTowers, CompletedCohomologyAndLocalGlobalCompatibility; the change adds no object; nothing shared.

Source independence: changed passages only; 2 passages compared (the statement and the Checks of §3.4) with 2 sources (DLB17 Remarque 11.13, CDN20), none shared: the route and its arithmetic at ℓ are in no cited source; largest share DLB17, as in the earlier reviews; contents not compared (no layer added, removed or reordered).

Research link: §3.3 is the comparison of Dospinescu–Le Bras (2017, Théorème 1.2) without trivial central character, which Colmez–Dospinescu–Nizioł (2023, Proposition 5.7) use; the headline theorems are main results of Colmez–Dospinescu–Nizioł (2020, 2023). Rests on the README's References and the cached texts DLB17, CDN20 and CDN23.

## Not verifiable

- Khare–Wintenberger's own text for the local conditions of their §4.1.4 was not opened; the row for GlobalGaloisDeformations §5.7 rests on that roadmap as it states them (unchanged from the previous review).

## Source issues

- **Gap** in DLB17 at Remarque 11.13, printed p. 66: the source compares two filtration lines and concludes for every line by linearity in an Ext¹ group; it should fix three pairwise distinct lines, since two leave a diagonal ambiguity; affects the proof.

## For the human reviewers

- Scope: at p = 2 the README (Conventions, "The prime 2") assumes the existence of three forms with distinct period lines; §3.3(iii), the Banach multiplicities, the two-dimensional Galois-socle case and §7.3 are conditional on it there. Whether that meets "no good primes only" is yours to decide.
