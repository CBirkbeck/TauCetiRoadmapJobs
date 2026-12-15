# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review of the 102 lines changed since `bdfdddf`, and a reading of the pull request's title and description against this head: accepted, with no finding. The change repairs the previous C02: §8.8 keeps its two statements and names the Tau Ceti declarations that prove them, and `Suggested.lean` no longer restates them; the named declarations exist at the pin and state what §8.8 states. Two small corrections (the three supplier gaps the roadmap has on `main`; one sentence of the description that leaves out the two removed definitions) and two format notes remain, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — Three supplier gaps that the roadmap has on `main` stay declared

The README still asks its suppliers for three statements instead of citing sections that state them: base change and Galois representations for division-algebra unitary groups (AutomorphicGaloisRepresentationsPartII, Layer AG2.2), the discrete local comparison (Layer AG2.7), and parts (b) and (c) of the stable trace identity for `Res_{F⁺/ℚ}U(V) × T` (EndoscopicTransferAndUnitaryTraceComparison §§8.21, 6.25). All three are on `main` already and this pull request does not introduce them, so they do not block. The repair, here or in a later pull request, is the same as for a new gap: state each as a new section at the end of the supplier's layer and cite it, or state it in this roadmap if it is special to it.

## C02 — The description's sentence on this folder does not say that the two definitions go too and that `Suggested.lean` now declares nothing

The description says: "In IgusaVarietiesAndTorsionConcentrationPartII, §8.8 names the Tau Ceti declarations that prove its two theorems, and `Suggested.lean` no longer restates them." Against `main` the file loses four declarations, not two: the theorems `infinite_setOf_isCompletelySplitStrongGenericPrime` and `infinite_setOf_isStrongGenericAt_degree_one`, and the definitions `IsStrongGenericAt` and `IsCompletelySplitStrongGenericPrime` they were stated on; the README's §§8.7–8.8, Scope and Mathlib contract now describe these two conditions in words. A reader who searches for the two predicates after the merge should learn from the description where they went.

A sentence that would be right: "`Suggested.lean` no longer restates them and drops its two predicates `IsStrongGenericAt` and `IsCompletelySplitStrongGenericPrime`, for which the README now uses Tau Ceti's `MonoidHom.IsStronglyGenericPrime` and `MonoidHom.IsCompletelySplitStronglyGenericPrime`; the file declares nothing." The rest of what the description says of this folder (§6.30 cited in §11.5 and in Scope, the sentence added to the contract on the stable trace identity, the conflict with #4629 and its order, 51 README files and twelve Lean files) agrees with this head.

## N01 — Locators give line numbers of a text extraction

Locators of the README carry line numbers of a text extraction that a reader of the published papers cannot resolve (55 for CS17 alone), among them two in the paragraph of §8.7 this change rewrites ("CS17 line 149", "CS17 line 4326") and "CS17 lines 4422–4434" in §8.8. Each already has its definition, remark or printed page beside it, so the line numbers can simply be dropped.

## N02 — The same supplier layer is cited in two forms

The *Needs:* line of §11.4 writes "AlgebraicModularFormsAndSerreWeights Layer 5, §5.10", while the route above it and the supplier contract keep "R15.5, §5.10". Both resolve; one form throughout would spare a reader the lookup.

## Previous findings

The previous report (at `bdfdddf`) had no finding; its remarks at this head:

- C01 — not repaired: the three `gap:` slugs remain (16 lines of the README name one); on `main` already, written again as C01.
- C02 — repaired: §8.8 ends "*In Tau Ceti:* `MonoidHom.IsCompletelySplitStronglyGenericPrime.infinite_setOf_isCompletelySplitStronglyGenericPrime` is (a) and `MonoidHom.IsStronglyGenericPrime.infinite_setOf_isStronglyGenericPrime_degree_one` is (b)"; `Suggested.lean` declares nothing.
- N01 — not repaired: the line numbers stay, also in the rewritten paragraph of §8.7; written again as N01.
- N02 — not repaired: line 526 "Layer 5, §5.10", lines 524 and 801 "R15.5, §5.10"; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §8.8(b) against `MonoidHom.IsStronglyGenericPrime.infinite_setOf_isStronglyGenericPrime_degree_one` | `n = 0, 1`; `n = 2`, `k = 𝔽₂`; `char k = 0`; residue count | `n ≤ 1`: no pair `i ≠ j`, both sides "`ℓ ∉ v`, inertia trivial". `𝔽₂`: `q ≡ 1`, order-3 element has ratio `ω ∉ {1}`. Char 0: `0 ∈ v`, predicate false. `absNorm v = #(𝓞 F/v)` | same statement; pinned form is over any field, vacuous in characteristic 0 |
| §8.8(a) against `MonoidHom.IsCompletelySplitStronglyGenericPrime.infinite_setOf_isCompletelySplitStronglyGenericPrime` | `F = ℚ`; `p = ℓ`; the removed definition | both: `p.Prime`, `ncard primesOver = finrank ℚ F`, strong genericity at each `v ∋ p`. `F = ℚ`: `1 = 1`. `p = ℓ`: excluded on both sides (`ℓ ∈ v`; pin: `¬ p ∣ ringChar k`) | same statement |
| §8.7, strong decomposed genericity against `MonoidHom.IsStronglyGenericPrime` and `isStronglyGenericPrime_iff` | eigenvalue condition; one Frobenius against all; roots `{1, 1}`, `q = 2` in `𝔽₃` | README: `α_i/α_j ∉ {1, q}`; pin: `α_i ≠ α_j ∧ α_i ≠ qα_j`, equal since `α_j ≠ 0` in `GL`. Two Frobenius differ by inertia, killed. `{1,1}`: `1/1 = 1`, fails both | the *In Tau Ceti:* line describes the pin correctly |
| The line of the description on §8.8 | declarations removed against `main` | description: two theorems; diff: two theorems and two definitions | C02 |

The rows for statements the change does not touch stand as in the previous review, of `bdfdddf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (the sentence on §8.7, reworded) | AutomorphicGaloisRepresentationsPartII AG2.7 «Strong local decomposed genericity» | yes: «Layer AG2.7», unit «AG2.7.8 Strong local decomposed genericity» on `main` | yes | citation unchanged; only this roadmap's own predicate is now named in words |
| §8.8 (*Needs:* line unchanged) | no other roadmap | n/a | n/a | Tau Ceti and Mathlib declarations only |

- Change read: 22 README lines (§§8.7, 8.8, Summary, Scope, the Mathlib contract) and 80 lines of `Suggested.lean`; no heading or layer added, removed or renamed; §8.8 keeps both statements.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 7, in `TauCeti/NumberTheory/GaloisRepresentation/Genericity/` (`StrongGenericPrimes.lean`, `DecomposedGeneric.lean`, `Basic.lean`) and `TauCeti/RingTheory/Polynomial/RootEnumeration.lean`: the two theorems, the two predicates, `MonoidHom.isStronglyGenericPrime_iff`, `MonoidHom.IsStronglyGenericAt`, `TauCeti.IsStronglyGenericEigenvalues`.
- Source locators checked: 1 of the seeded sample lies in a changed passage, §8.8: CS17 Remarks 6.3.2–6.3.3 on printed p. 758 (CS17 lines 4418–4434) state the two Chebotarev arguments as the README uses them. The other 14 targets are untouched.
- Cross-roadmap citations resolved: 1 (AG2.7, above).
- Dependency check: `depcheck: 32 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head (one note on the bare `import Mathlib`, not a remark). Elaboration: `lake env lean` on `Suggested.lean` gives no message; the file has no declaration, so there is no signature to compare and no one-tactic probe to run.
- Headlines: none of the Layer 9–11 headlines is statable at the pins (the module docstring names each and its missing carrier); the statable §8.8 is proved at the pin and, by the roadmap's record, not restated.
- Description against the head: 51 README files and 12 `Suggested.lean` files changed against `main`, as it says; no file outside `TauCetiRoadmap/`.

Overlap check: read IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicGaloisRepresentationsPartII; nothing shared anew. AG2.7.8 owns the local predicate for `p`-adic realizations and this roadmap's §8.7 the finite-realization form, as its Scope says and as before. No open pull request drops an id this README cites; #4629 conflicts with this README and the description orders the two; #5417 merges cleanly. The two ids that this pull request and another both add (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 with #3027, SmoothRepresentationsOfLocalGroups §SR.5.4 with #5277) are not cited by this README: the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 3 passages compared with 1 source (the rewritten definition of §8.7 with CS17 Definitions 1.9 and 6.2.1, §8.8(a) and (b) with CS17 Remarks 6.3.2 and 6.3.3), none shared; largest share of locators CS17, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties; §11.9 is the genericity input of Liu–Tian–Xiao–Zhang–Zhu 2022 for Rankin–Selberg motives. Rests on the README's references and on CS17 as read.

## Not verifiable

- The proof of [Shin-BCU] Proposition 1.4, cited by part (c) of the contract on the stable trace identity: not opened; that part is unchanged.
- The head of #4629 was not opened; that it conflicts with this README, and that #5417 does not, rests on the computed list of open pull requests that change this folder.
- The description's counts over the whole pull request (154 declarations, 106 units, 27 suppliers) concern other folders and were not checked here.

## Source issues

- **Misprint** in CS17 at Theorem 5.5.7, p. 747: the source says base change away from `p` is applied to the `S`-unramified Igusa class; it should be base change away from `S`, as the proof uses; affects nothing.

## For the human reviewers

- none
