# Review of MotivesAndAlgebraicCycles (pull request #8864 at f01f9a3)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 4 lines changed in §7.28 since `7eb372a`, and of the pull request's title and description. Both small corrections of the previous review are repaired as proposed: the first Check now states what §7.28 concludes for `Y = Spec k`, and the `*Needs:*` line names the pinned Tau Ceti theorem giving `H²(Ẑ, finite) = 0`. I recomputed the Check, opened the theorem at the pin, and ran the dependency check, the section check and the elaboration. There are no findings; one small correction (the description's count of files) and two format notes carried from the previous review remain, none blocking. Nothing is left for a human to decide.

## C01 — The description says the diff changes five files outside the new roadmap's folder; it changes six

A reader who checks the description's validation line against the diff finds a file it does not account for. The sentence is "outside the roadmap's folder the diff changes only the supplier additions named above (five files)". The head changes those five (the READMEs of GaloisActionOnEtaleCohomology, MotivesAndAlgebraicCycles, NeronModelsAndSemistableAbelianVarieties and SchemeAndStackFoundations, and the latter's `Suggested.lean`) and also adds `goals/fingerprint-changes/GaloisActionOnEtaleCohomology-587d8633.toml`, the record of the fingerprint changes (22 entries, all `editorial`).

A text that would be right: "outside the roadmap's folder the diff changes only the supplier additions named above (five files) and adds their fingerprint-change record, `goals/fingerprint-changes/GaloisActionOnEtaleCohomology-587d8633.toml`". For this folder the description is otherwise borne out: one new section, §7.28, at the end of Layer 7, cited from DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1, and nothing else changed.

## N01 — In the hypothesis of §7.28 (line 1927) the tensor product on the target would read better as `ℚ_ℓ ⊗_(ℤ_ℓ) lim_n H²(Y, μ_(ℓⁿ))`. Read over `ℤ`, the target is infinite-dimensional already for `ℙ¹` and the hypothesis almost never holds; the statement stays true but says little. The `E × E` Check (dimension `4`) fixes the `ℤ_ℓ` reading.

## N02 — None of the roadmap's lists records §7.28: `## Exact supplier contracts` names SchemeAndStackFoundations §§2.1–2.2, 2.9–2.11 and 2.17 but not §2.15, and EtaleCohomologyFoundations without §F.3; the Layer 7 Dependencies paragraph and `## Downstream consumers` (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1 uses §7.28) do not mention it. A sentence in each would let a reader find it.

## Previous findings

The previous report (of `7eb372a`) had no finding (no R-numbered remark). Its small corrections and format notes:

- C01 — repaired: "the conclusion is that `Br(k)[ℓ^∞]` is finite; here it is `0`, each `Br(k)[ℓⁿ]` being a quotient of `H²(k, μ_(ℓⁿ)) = 0`" (first Check of §7.28, line 1944).
- C02 — repaired: the `*Needs:*` line of §7.28 (line 1940) now ends "Tau Ceti `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion`".
- N01 — not repaired: the hypothesis still reads `ℚ_ℓ ⊗ lim_n H²(Y, μ_(ℓⁿ))` (line 1927); N01 above.
- N02 — not repaired: §7.28 is still named in none of the roadmap's lists; N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.28, first Check (changed): `Y = Spec k` | `Pic`, `H²(k, μ_(ℓⁿ))`, Kummer sequence | `Pic(Spec k) = 0`; `H²(k, μ_(ℓⁿ)) = H²(Ẑ, μ_(ℓⁿ)(k̄)) = 0`, so limit `0`; `0 → 0` onto; `Br(k)[ℓⁿ]` quotient of `0` | true; equals what §7.28 concludes (finite, here `0`) | none |
| §7.28, `*Needs:*` (changed): `H²(Ẑ, finite) = 0` | pinned theorem against the use `E₂^{2,0} = H²(Ẑ, H⁰(Y_k̄, μ_(ℓⁿ)))` | theorem: discrete torsion `zHat`-module `M` ⇒ `H²` subsingleton; `H⁰(Y_k̄, μ_(ℓⁿ))` finite, killed by `ℓⁿ`, discrete | covers the use | none |
| §7.28 statement (unchanged, cited by the changed lines) | `Y = Spec k`; `ℙ¹_k` | `Spec k`: `M = N = 0`, `T_ℓ = 0`, `Br[ℓ^∞] = 0`; `ℙ¹`: `M = N = ℤ_ℓ`, `T_ℓ = 0` | consistent with both Checks | N01 (which ⊗) |

The rows for the untouched statements stand as in the previous review, of `7eb372a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.28 | SchemeAndStackFoundations §2.11 | yes, on `main` (heading "2.11 Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforward") | yes: the Kummer sequence for `n` invertible and `0 → Pic/n → H²(μ_n) → H²(𝔾_m)[n] → 0` | unchanged since `7eb372a` |
| §7.28 | SchemeAndStackFoundations §2.15 | yes, on `main` (heading "2.15 Étale cohomology: Gabber, fields, limits, Hochschild–Serre") | yes: Hochschild–Serre, with the continuous form for profinite coverings | the vanishing of `H²(Ẑ, finite)` now comes from the pinned theorem |
| §7.28 | EtaleCohomologyFoundations §F.3 | yes, on `main` | yes: finiteness of `Hⁱ` for proper `X` over a separably closed field, finite coefficients of invertible order | unchanged since `7eb372a` |

- Source locators checked against the text: none in the changed lines (§7.28 cites no source); the seeded sample has no target in changed or affected text.
- Library declarations opened at the pin: 1, `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion` in `TauCeti/Topology/Algebra/Group/Profinite/ZHat/CohomologicalDimension.lean` (namespace `TauCeti.zHat`; hypotheses: discrete topology, continuous action, `IsAddTorsion M`).
- Cross-roadmap citations resolved: 3 of 3 on `main`; the consumer's citations of §7.28 (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1 and its lists) read at this head.
- Automatic checks: all passed. Dependency check: `depcheck: 164 roadmaps, 891 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9b8bfb474af4 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean` (not changed by the pull request): `sorry` warnings only, at lines 88, 102, 118 and 141.
- Record: against the merge base the folder has 28 lines added, none removed; no layer or item removed or retitled; no unit of the folder changes fingerprint. `metadata.toml` has `core = true`. Outside the five folders the pull request owns, only its fingerprint-change record changes.
- Overlaps: the two other open pull requests that change this folder merge cleanly with this one; no cited id is dropped by an open pull request; the ids shared with other adders are in SchemeAndStackFoundations, not here.
- Pull request text: title and description read against the head; one sentence is out of date (C01); the supplier-addition paragraph is right for this folder.
- Filed text: none found.

Overlap check: read MotivicEtaleKTheory, SchemeKTheoryOperations, EtaleDualityAndPerverseSheaves; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only; 2 passages (the first Check of §7.28 and its `*Needs:*` line) compared with the docstring of the pinned theorem and with the routes of DivisorClassesOnSurfacesOverFiniteFields §2.2 and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1: own wording. §7.28 cites no source, so there is no largest share. Arrangement not compared: no layer added, removed or reordered.

Research link: §7.28 is the `ℓ`-adic half of Tate's equivalence between the Tate conjecture for divisors and finiteness of the Brauer group (Tate 1966, Theorem 5.2, as DivisorClassesOnSurfacesOverFiniteFields §2.2 cites it), stated for proper Y; it feeds DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1, toward finiteness of Ш over function fields. Basis: those READMEs.

Scope: mainstream mathematics — §7.28 is the ℓ-adic half of Tate, Séminaire Bourbaki exp. 306 (1966), Theorem 5.2, read on Numdam; Layer 7 rests on refereed sources such as Benoist–Wittenberg I (Invent. Math. 222, 2020) and Deligne–Milne (LNM 900, Springer 1982), venues read from the texts; no cited work is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
