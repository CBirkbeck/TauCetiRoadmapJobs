# Review of AdelicImagesAndModularCurves (pull request #5337 at 1edf8c5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. The change removes one sentence from `## Downstream consumers` ("KatoEulerSystems uses 4.3, …") and starts a new paragraph at the next sentence; it was checked against KatoEulerSystems at this head, which no longer lists 4.3 among the needs of any section and derives the case over `ℚ` in its own §4.7, so the removal is true. No statement, layer, id or Lean declaration changes; there is no finding. One small correction on untouched text (four supplier gaps already on `main`), no format note, nothing for a human to decide.

## C01 — Untouched text: four supplier gaps stand in `README.md` (6.8, 7.2, the scope section and the supplier contracts) as they do on `main`

The README names `gap:x1-16-rational-points`, `gap:x1-18-rational-points`, `gap:nebentypus-rank-zero` (first at 6.8, lines 2336–2387) and `gap:abelian-surface-open-image` (7.2, line 2591; scope section, line 2743). Each is a statement a reader cannot find proved or stated anywhere: the roadmap says a supplier is to state it. This pull request did not write them and is not asked to repair them. For a separate pull request: state each in its supplier as a new section at the end of the layer whose subject it is (the two rational-point statements in EffectiveDiophantineMethods, the abelian-surface large-image statement in ArithmeticGaloisRepresentations Layer 7, the rank-zero statement for newforms with character where 6.8 assigns it) and cite those sections; or state a gap here when it is special to this roadmap.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Removed sentence: "KatoEulerSystems uses 4.3" | KatoEulerSystems `README.md` at this head, every occurrence of this roadmap's name | 1 occurrence (line 3162), a pointer in its scope text; 0 in `*Needs:*` lines; its §4.7 uses its §4.1 and the Weil pairing | removal true | none |
| 4.3 (the statement the removed sentence cited): `ρ_{E,ℓ^∞}(G_K) = GL₂(ℤ_ℓ)` for almost all `ℓ`, `E` without geometric CM | README 4.3 against `exists_surjective_tateModuleGaloisRepresentation`; base field | README: number field `K`; Lean: `[NumberField F]`, `¬ W.HasGeometricCM`, `∃ N, ∀ ℓ > N` surjective; same generality | agrees; untouched | none |
| 2.2 (cited by the kept consumer sentence): closed `H ≤ SL₂(ℤ_ℓ)` onto `SL₂(𝔽_ℓ)`, `ℓ ≥ 5`, is everything | all lifts `x = u(1+ℓY)` of `u` to `SL₂(ℤ/ℓ²)`, `ℓ = 3, 5, 7`; formula `x^ℓ = 1 + ℓ(1 + c·y₂₁)N` | `ℓ=3`: `c=1`, 27 lifts, 0 mismatches, 9 of order 3; `ℓ=5`: `c=10`, 125 lifts, 0 of order 5; `ℓ=7`: `c=35`, 343 lifts, 0 of order 7 | formula and the `ℓ ≥ 5` bound hold; `ℓ = 3` fails as 2.2 says | none |
| Kept sentence: "ModularIwasawaMainConjectures uses 2.2's lifting theorem … in its §3.6" | that roadmap's `README.md` at this head | §3.6 heading present (line 1121); its `*Needs:*` (line 1139) lists this roadmap's §2.2 for closed subgroups, `p ≥ 5` | true | none |
| Record: layers and items of the README at the merge base | headings and Lean declarations at `66d1f26` against the head | 8 layers before, 8 after; 0 headings removed or added; 0 declarations removed, added or restated | record kept | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (kept sentence) | ModularIwasawaMainConjectures §3.6 | yes, in this pull request's head | yes: it applies 2.2 to the closed commutator of the image, `p ≥ 5` | a consumer, not a supplier; no edge from this roadmap |
| Downstream consumers (removed sentence) | KatoEulerSystems (no section) | yes | n/a: the citation is removed, and KatoEulerSystems no longer consumes 4.3 | this README no longer names KatoEulerSystems |

- Source locators checked against the text: 0; no sampled target falls in the changed passage, and the diff adds no locator.
- Library declarations opened: 0 new; the two Lean statements read are `eq_top_of_isClosed_of_map_eq_top` and `exists_surjective_tateModuleGaloisRepresentation` in `TauCetiRoadmap/AdelicImagesAndModularCurves/Suggested.lean` (unchanged).
- Cross-roadmap citations resolved: 2 (the two rows above), both at this head.
- Dependency check: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `Suggested.lean`: no error; 25 `sorry` warnings and nothing else. The automatic checks all passed; their one note (a bare `import Mathlib`) is not raised.
- Changes outside the folder: none beyond the eight folders the pull request owns.
- Pull request text: the description states this change ("Kato §4.7 deduces the almost-all-primes elliptic image statement from the modular image theorem in §4.1 and the Weil pairing, removing its dependency on AdelicImagesAndModularCurves"); the head agrees.
- Other open pull requests changing this roadmap (#4629, #5417): both merge cleanly with this head; no id dropped on either side.

Overlap check: read CanonicalModelsAndGonality, NoncongruenceModularForms, BianchiModularForms; nothing shared (CanonicalModelsAndGonality supplies gonality, models and isolation and leaves modular curves here; NoncongruenceModularForms leaves the open subgroups of `GL₂(Ẑ)` here; BianchiModularForms does not name this roadmap). The change moves no ownership.

Downstream use: not rerun; this is a review of a change that alters no statement, target or supplier.

Source independence: changed passages only; 1 passage compared (the consumer paragraph, which removes text and adds none), 0 sources involved, none shared; the arrangement was not compared because the diff adds, removes and reorders no layer.

Research link: the roadmap states Serre's open image theorem (Serre 1972), Mazur's and Kenku's isogeny theorems (Mazur 1977) and the classification of `ℓ`-adic images over `ℚ` (Rouse–Sutherland–Zureick-Brown 2021; Zywina 2022) with the modular curves `X_H` behind the LMFDB's tables; from the README's summary and source list.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
