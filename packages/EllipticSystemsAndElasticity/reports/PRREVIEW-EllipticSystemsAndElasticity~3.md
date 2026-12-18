# Review of EllipticSystemsAndElasticity (pull request #7134 at 78f175a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `5cf9e1b`. Accepted: the change removes the two passages that name HalfSpaceElasticityAndHertzContact, a roadmap that is neither on `main` nor in an open pull request, and the sentence that replaces the first is true; no statement, target, `*Needs:*` line or Lean declaration changes, and the Lean file elaborates with `sorry` as its only warning. No finding and no small correction; two format notes on untouched text, neither blocking. One point on unread sources is left to the human reviewers.

## N01 — Untouched text: `Suggested.lean`, line 5, imports another roadmap's module

The header imports `TauCetiRoadmap.PDE.Suggested` for the Lipschitz-domain predicate and the space `W^{1,p}_Γ`. A roadmap's Lean file is meant to depend on Mathlib and Tau Ceti modules only. The pinned Tau Ceti has `Set.IsLipschitzDomain` (`TauCeti/Analysis/Sobolev/LipschitzDomain/Basic.lean`), which would serve for the predicate. For a separate pull request; this one changes no Lean file, as its description says.

## N02 — Untouched text: `README.md`, §4.4 and elsewhere, cites whole chapters

§4.4 cites "McLean, Chapter 10; Love, §§130–132" for Kelvin's identity; a theorem or equation number would let a reader find the statement. The same holds for the other chapter-level locators (Giaquinta–Martinazzi, Ciarlet, Nečas). For a separate pull request.

## Previous findings

The previous review (of the pull request that added the roadmap) had no finding and two format notes.

- N01 (import of PDE's module) — not repaired; untouched by this change (N01 above).
- N02 (chapter locators) — not repaired; untouched by this change (N02 above).
- Its R01 of the round before had been repaired by the sentence "For `d = 3`, `Γ e_j` is Kelvin's displacement of HalfSpaceElasticityAndHertzContact §1.2 for the force `e_j`" and a scope bullet. This change removes both. That is right: the pull request that proposed HalfSpaceElasticityAndHertzContact is closed, no roadmap on `main` or at an open head states Kelvin's solution, so §4.4 is its only owner and there is nothing left to cite.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.4, new sentence: at `d = 3`, `Γ e_j` is Kelvin's displacement for the point force `e_j` | `ω₃ = 4π`, `ν = λ/(2(λ+μ))` | README: `((λ+3μ)δ/r + (λ+μ)x_ix_j/r³)/(8πμ(λ+2μ))`; Kelvin: `((3−4ν)δ/r + x_ix_j/r³)/(16πμ(1−ν))`, with `3−4ν = (λ+3μ)/(λ+μ)`, `1−ν = (λ+2μ)/(2(λ+μ))`: equal | true | none |
| §4.4 Check, traction flux (cited by the changed paragraph's route) | `d = 3`, `λ = 2`, `μ = 1`, `j = 1`; `ν = 1/3` | traction `−((1−2ν)δ_i1 + 3n_in_1)/(8π(1−ν))`, component 1: `−(1 + 9n₁²)/(16π)`; integral `−(4π + 12π)/(16π) = −1` | agrees | none |
| §4.4, `d = 2` normalisation against `d ≥ 3` | `ω₂ = 2π` | `2μ(λ+2μ)ω₂ = 4πμ(λ+2μ)`, the README's `d = 2` denominator | agrees | none |
| `kelvin_fundamentalSolution` (Lean) against §4.4 | signature read | `2 ≤ card ι`, `mu ≠ 0`, `lam + 2 * mu ≠ 0`, smooth compactly supported `φ`; `∫ ∑ᵢ Γᵢⱼ (Lφ)ᵢ = −φ 0 j`: the README's identity | agrees | none |
| Scope section after the removal | every roadmap it still names | PDE, MixedAndNonconformingFiniteElements, PseudodifferentialOperators, RiemannianGeometry, StokesReciprocity, IncompressibleFluids, SobolevDifferentialForms, BanachSpaceTheory on `main`; ClassicalCalculusOfVariations at an open head, not consumed | consistent | none |

- Record: 10 layers at the merge base, 10 at the head; no heading, layer, item or Lean declaration removed, retitled or added.
- Changed passages: 2 (one sentence of §4.4 replaced, one scope bullet removed). The changed section's `*Needs:*` line cites §1.1 and Mathlib only, so there is no supplier citation of another roadmap to tabulate.
- Cross-roadmap search: HalfSpaceElasticityAndHertzContact is in no folder of `main` and at no open head; its only remaining mentions are in the text of `main` that this pull request removes. A search of every README on `main` and at the open heads for Kelvin's solution finds it in this roadmap alone.
- Source locators checked against the text: 0 (see Not verifiable).
- Dependency check: `depcheck: 44 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates; 36 `sorry` warnings, no error, nothing else.
- Changes outside the folder: only the nine other roadmap folders the pull request names as its own.
- The pull request's title and description agree with the head for this folder: the sentence of §4.4 is quoted as it stands, the scope bullet is removed, and the import the checks report is on `main` as well.

Overlap check: read GeneralEllipticBoundaryProblems, PDE, EllipticProblemsOnNonsmoothDomains; nothing shared (each cites this roadmap's sections and none states Kelvin's solution). The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 1 passage (the new sentence of §4.4, 16 words, a plain description) compared with 0 sources, since neither McLean nor Love could be read; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2, 3 and 10 are the divergence, pressure and Stokes results that Galdi (2011) and Amrouche–Girault (1994) use for steady Navier–Stokes theory; Layers 6–9 state the regularity theory of De Giorgi (1968), Meyers (1963) and Giaquinta–Martinazzi (2012). Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more. The headline targets are those of Giaquinta–Martinazzi (Edizioni della Normale, 2012), Galdi (Springer, 2011), McLean (Cambridge University Press, 2000) and Ciarlet (North-Holland, 1988); venues as the README lists them, not opened in this review.

## Not verifiable

- §4.4's locators, McLean Chapter 10 and Love §§130–132: no legal copy of either book was found (Love was asked of the sources service, which found none), so the sampled target "4.4 Kelvin's fundamental solution" was checked by computation only. The other sampled targets lie in text the change neither touches nor affects.

Automatic checks set aside as false positives: one name reported as found nowhere is the module name of PDE's Lean file, which the README's supplier contracts name as the import; it is not a declaration.

## Source issues

- none

## For the human reviewers

- **Not tested.** §4.4's two sources (McLean 2000, Chapter 10; Love 1927, §§130–132) could not be read; the one sentence this change adds to §4.4 was checked against the classical formula by computation, not against either text.
