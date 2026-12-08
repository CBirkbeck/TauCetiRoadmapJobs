# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #4656 at 30a5c54)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `a7a9df2`: the Conventions now cite the crystalline comparison-map predicate at PadicPeriodRings §7.3 instead of §§7.1–7.4. The citation was resolved at this head: §7.3 defines the predicate, its potential form and its pull-back along a group over `G_K`, so both places of this README that cite it now agree and no statement changes. Accepted, with no finding, no small correction and no format note. One fact about the roadmap's goal source is left for the human reviewers; the change does not touch it.

## Previous findings

The previous report (of `a7a9df2`) had no finding. Its two non-blocking remarks:

- C01 — repaired: the description now reads "#3533 changes the ShortGRH consumers. Prefer landing this reorganisation first, then rebasing the overlapping PRs onto main and retaining its numbering".
- N01 — repaired: the Conventions read "PadicPeriodRings §7.3, pulled back along each local datum as in CrystallineRepresentationsAndKisinModules §3.1", as "Results taken from other roadmaps" already did.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: "crystalline" is the comparison-map predicate of PadicPeriodRings §7.3, pulled back as in CrystallineRepresentationsAndKisinModules §3.1; "potentially crystalline" over one finite extension | `V = 0`; `V = ℚ_p(1)`; trivial `V = ℚ̄_p`; `V = η` of finite order, ramified on inertia | `0 → 0` iso; `D_cris = K₀·t⁻¹⊗e`, `α` iso since `t` is a unit; `D_cris = K₀⊗ℚ̄_p`, `α` associativity iso; `D_cris(η) = 0`, `α` not iso, iso after a finite extension | §7.3 at the head defines exactly this, with no finite-dimension, continuity or coefficient-field hypothesis, and the potential form; §3.1 imports "PadicPeriodRings §7.3's predicate" | none |
| "Results taken from other roadmaps": the same predicate at PadicPeriodRings §7.3 (cited by the changed sentence's counterpart) | the same four | the same values; the two citations of the predicate in this README now name the same section | consistent | none |

The rows for untouched statements stand as in the previous review, of `a7a9df2`.

- Source locators checked against the text: 0; the changed passage carries none, and no sampled target lies in it or depends on it beyond 1.3 and 10.3, whose use of the predicate is as the previous review computed.
- Library declarations opened: 0; `Suggested.lean` is unchanged and declares nothing (its docstring names each headline as not statable).
- Cross-roadmap citations resolved at this head: 2 (PadicPeriodRings §7.3, "Comparison-isomorphism predicates, implications and coefficient independence"; CrystallineRepresentationsAndKisinModules §3.1, "Canonical crystalline predicates").
- Record against the merge base: no layer, heading or Lean declaration added, removed or retitled by the change.
- Automatic checks: all passed. Dependency check output: `depcheck: 45 roadmaps, 201 edges, 0 problem(s)` (no UPWARD or CYCLE line).
- Elaboration of `Suggested.lean`: no output, exit 0 (no declaration, hence no `sorry` warning and nothing for the `#check @name` comparison).
- Changes outside the folder: every file the pull request changes against `main` lies in a folder named as the pull request's own; the ShortGRH family index is unchanged.
- Pull request's text: title and description read against this head; nothing they say about this folder is contradicted (the folder's change is two repointed citations, covered by "updates the affected roadmap … citations").

Overlap check: read CongruencesOfTwistedThetaLifts, ShortGRH (the family index), BaseChangeAndGaloisRepresentationsForUnitaryGroups; nothing shared (the first consumes this roadmap; the third owns the standard-theory `r_{ℓ,ι}(π)` that Layer 10 cites; the crystalline predicate is owned by PadicPeriodRings §7.3 and only imported here).

Source independence: 1 passage compared (changed passages only) with 0 sources, none shared: it is a citation of another roadmap, with no source wording; largest share of locators and the comparison of contents not recomputed, since the change adds, removes or reorders no layer.

Research link: The roadmap constructs `ℓ`-adic Galois representations of eigenforms on definite unitary groups and compares them (Layer 10) with the standard theory of Clozel–Harris–Taylor (2008), Shin (2011), Chenevier–Harris (2013) and Barnet-Lamb–Gee–Geraghty–Taylor (2014); rests on the README's summary and reference list, not on a source read here.

## Not verifiable

- none (the changed passage cites no source text).

## Source issues

- none

## For the human reviewers

- Scope: the README's goal source `[ShortProof]` is a public Lean repository (its References, first entry) for a proof of the Riemann hypothesis for Dirichlet `L`-functions, not a refereed publication; this was already so on `main` and the change does not touch it.
