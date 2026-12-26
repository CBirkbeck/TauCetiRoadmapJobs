# Review of AutomorphismsOfTheAffinePlane (pull request #7280 at e177323)
**Verdict:** accepted

**Summary.** An incremental re-review of the 60 lines changed since `4ba3c23`. All 60 are the two generated files `STATUS.md` and `PROGRESS.md`, which the merge of `main` brought into the folder and which are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged since the previous review, and the pull request's own change to the folder is still the 12 lines of §§2.1, 4.2, 4.3 and References. No finding, no small correction and no format note; the verdict is accepted. A human still decides on the sources that could not be read legally (Freudenburg, Kambayashi, Makar-Limanov's notes, Serre's books).

## Previous findings

The previous report had no finding (R), no small correction and no format note; there is nothing to account for.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §4.2, semilinear vector spaces (its *Needs* line is the pull request's; the merged status file cites it) | `K = V = ℚ(i)`, `G = ℤ/2`, `θ = 1/2`, cocycle `c(σ) = i` | cocycle: `c(σ) + σ c(σ) = i − i = 0`; `v = σ(θ) c(σ) = i/2`; `v − σ • v = i/2 + i/2 = i = c(σ)`; `V^G = ℚ`, `K ⊗ ℚ` of `ℚ`-dimension 2 = `dim V` | holds | none |
| §1.1, automorphisms of `R[x]` over a domain (cited by the merged status file) | `R = ℤ/4`, `x ↦ x + 2x²` | `(x + 2x²)² = x²` mod 4, so the map composed with itself is `x + 2x² + 2x² = x`: a non-affine automorphism; `ℤ/4` is not reduced, hence excluded | hypothesis needed and present; agrees with the README's Check on `k[ε]/(ε²)` | none |
| §4.3, length on `U = U₁ *_C U₂` against `r` of §2.3 (the pull request's text) | word `a₁ t₁ a₂` with `aᵢ ∈ Aff₂ ∖ B`, `t₁ ∈ J ∖ B` | length of §4.3: 3 letters; `r` of §2.3: 1 triangular letter; element of `C`: 0 and 0 | the two differ, as the sentence says | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `4ba3c23`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | AnabelianGeometryAndNonabelianChabauty §0.1 | yes (`main`) | yes | unchanged since the previous review; resolved again by the section check at this head |

- Source locators checked against the text: 0 new; the change since `4ba3c23` adds no locator.
- Library declarations opened at the pin: 2. `TauCeti.GaloisDescent.liftBaseChange_invariants_bijective` (`TauCeti/RepresentationTheory/GaloisDescent/Discrete.lean`) states bijectivity of `L ⊗ V^G → V` for a smooth semilinear representation; `TauCeti.GaloisDescent.span_invariants_eq_top` (`TauCeti/RepresentationTheory/GaloisDescent/Span.lean`) exists. Both as the *Needs* line of §4.2 cites them.
- Cross-roadmap citations resolved: none found nowhere; the table above has the one of a changed section.
- Record: against the merge base the folder's own text changes by 12 lines in §§2.1, 4.2, 4.3 and References; no heading, layer, item or Lean declaration is removed, added or restated; `metadata.toml` has `core = true`. `STATUS.md` and `PROGRESS.md` do not differ from `main`.
- Fingerprint changes: §§2.1, 4.2 and 4.3 are recorded as editorial and read so (a reworded remark, one added *Needs* entry, a definition of length inside a route; no statement changes).
- Dependency check: `depcheck: 141 roadmaps, 697 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`. The other automatic checks passed; no change outside the pull request's own folders and its record file.
- Elaboration of `Suggested.lean`: 9 warnings, all `declaration uses sorry`; the file is unchanged since `4ba3c23`.
- The pull request's text: the title, the row for this roadmap (from #7212, 0 blocking, 5 small) and "Lean files change in docstrings only, except six" (this folder's Lean file is untouched) agree with this head; no change to this folder is left unstated.

Overlap check: read LocallyNilpotentDerivationsAndExponentialMaps, the only roadmap of the three closest-roadmap lists; exponential maps on the plane (§5.3) and cancellation (§5.5) are its and are cited here, the automorphism group, the amalgam and forms of the plane are this roadmap's; nothing shared.

Source independence: changed passages only: the change since `4ba3c23` adds no passage of the roadmap's own (two generated files from `main`), 0 passages compared with 0 sources; largest share Freudenburg 2017, about 8 of 29 locators, not readable; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 2–4 are the structure theorem of Jung (1942) and van der Kulk (1953) and Kambayashi's theorem (1975), which Dutta, Gupta and Lahiri (2020) state as Theorem 2.8 and extend to `𝔸²`-forms over one-dimensional Noetherian domains; README and dgl2020.

Scope: mainstream mathematics — the change adds no section or target; the one source it adds, Serre's *Cohomologie galoisienne* (Springer, Lecture Notes in Mathematics 5, 1994, by its DOI record), restores a citation a review asked for. Kambayashi, J. Algebra 35 (1975), and Dutta–Gupta–Lahiri, Nagoya Math. J. 239 (2020), verified earlier from their DOI records.

## Filed text

Filed text: none found.

## Not verifiable

- Serre, *Cohomologie galoisienne*, Chapter III, §1 (§4.4): paywalled, cited by locator without the text.
- Kambayashi 1975 (§2 Theorem 1; §4 Lemma 2 and Theorem 3), the source of §§4.2–4.4: paywalled, cited by locator without the text.
- Makar-Limanov's lecture notes, §3 and Lemma 9 (§2.1), Freudenburg 2017 (Theorems 4.5 and 5.2) and Serre, *Corps locaux*, Chapter X (§4.2): no legal copy read.

## Source issues

- none

## For the human reviewers

- Not tested: Freudenburg 2017, the source with the largest share of the locators, and Kambayashi 1975, Makar-Limanov's notes and Serre's *Cohomologie galoisienne*, cited in §§2.1, 4.3 and 4.4, could not be read; their wording was not compared.
