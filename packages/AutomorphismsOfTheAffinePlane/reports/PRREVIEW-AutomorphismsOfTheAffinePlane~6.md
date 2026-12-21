# Review of AutomorphismsOfTheAffinePlane (pull request #7280 at 4ba3c23)
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `dea87c1`, together with a check of the pull request's title and description against this head. The change restores, in the route of §4.4, the citation of Serre, *Cohomologie galoisienne*, Chapter III, §1, for the general theory of forms, and adds the book to References; this repairs the one small correction of the previous review, and introduces no new problem. No finding, no small correction and no format note; the verdict is accepted. A human still decides on the sources that could not be read legally (Freudenburg, Kambayashi, Makar-Limanov's notes, Serre's books).

## Previous findings

The previous report had no finding (R); its one small correction is accounted for here.

- C01 — repaired: the route of §4.4 (line 506) again reads "by the general theory of forms (Serre, *Cohomologie galoisienne*, Chapter III, §1)", and References (line 665) has the 5th edition, Lecture Notes in Mathematics 5, Springer, 1994.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §4.4, plane (the route the restored citation sits in) | `ℂ/ℝ`, cocycle `c(σ) = (−x, y)` | twisted action fixes `i x`, `y`; fixed ring `ℝ[i x, y] ≅ ℝ[2]`; `u = (i x, y)`: `u⁻¹·σ•u = (−x, y)` | trivial form, as §4.3 and §4.4 say | none |
| §4.1 Classification (what the citation supports) | `A₀ = k × k`, `K/k` quadratic, `G = ℤ/2` | `U = ℤ/2` with trivial action; `H¹ = Hom(ℤ/2, ℤ/2)`, 2 classes; forms `k × k` and `K`, 2 classes | bijection holds | none |
| §4.4, separability Check against the statement | `k` of characteristic `p`, `a ∉ k^p`, `K = k(a^(1/p))` | `u = Y − a^(1/p) X`, `u^p = Y^p − a X^p = X`; `K ⊗ A = K[u]`; `K/k` purely inseparable, excluded by the hypothesis | consistent | none |

The rows of the previous review for the untouched statements stand as in that review, of `dea87c1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | LocallyNilpotentDerivationsAndExponentialMaps §5.5 | yes (this head, heading "5.5 Cancellation") | yes | cancellation over every field, used in a Check |

- Source locators checked against the text: 0 new; the restored locator (Serre, *Cohomologie galoisienne*, Chapter III, §1) is recorded as paywalled and cited by its locator alone; the README's text of §4.4 is now the one on `main` again.
- Library declarations opened at the pin: none new (the change touches no declaration name).
- Cross-roadmap citations resolved: 1 (table above).
- Record: against the merge base the folder changes by 12 lines in §§2.1, 4.2, 4.3 and References; no heading, layer, item or Lean declaration is removed, added or restated; `metadata.toml` has `core = true`.
- Fingerprint changes: §§2.1, 4.2 and 4.3 are recorded as editorial and read so; each changes a remark, a *Needs* entry or a route and no statement. §4.4 is as on `main` and needs no entry.
- Dependency check: `depcheck: 56 roadmaps, 191 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. The other automatic checks passed.
- Elaboration of `Suggested.lean`: 9 warnings, all `declaration uses sorry`; the file is unchanged since `dea87c1`.
- The pull request's text: the title, the row for this roadmap (from #7212, no blocking finding, small corrections only), "Lean files change in docstrings only, except four" (this folder's Lean file is untouched), "No section id and no `*Needs:*` id is renumbered" and the statement that source locators were not checked agree with this head; no change to this folder is left unstated.

Overlap check: read LocallyNilpotentDerivationsAndExponentialMaps, the only roadmap of the three closest-roadmap lists; exponential maps on the plane (§5.3) and cancellation (§5.5) are its and are cited here, the automorphism group, the amalgam and forms of the plane are this roadmap's; nothing shared.

Source independence: changed passages only: 2 passages (the clause of §4.4 and the References entry) compared with 0 readable sources, a bare citation with nothing to share; largest share Freudenburg 2017, about 8 of 29 locators, not readable; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 2–4 are the structure theorem of Jung (1942) and van der Kulk (1953) and Kambayashi's theorem (1975), which Dutta, Gupta and Lahiri (2020) state as Theorem 2.8 and extend to `𝔸²`-forms over one-dimensional Noetherian domains; README and dgl2020.

Scope: mainstream mathematics — the change adds no section or target; the one source it adds, Serre's *Cohomologie galoisienne* (Springer, Lecture Notes in Mathematics 5, 1994, by its DOI record), restores a citation a review asked for. Kambayashi, J. Algebra 35 (1975), and Dutta–Gupta–Lahiri, Nagoya Math. J. 239 (2020), verified earlier from their DOI records.

## Not verifiable

- Serre, *Cohomologie galoisienne*, Chapter III, §1 (restored in §4.4): paywalled, cited by locator without the text.
- Kambayashi 1975 (§2 Theorem 1; §4 Lemma 2 and Theorem 3), the source of §§4.2–4.4: paywalled, cited by locator without the text.
- Makar-Limanov's lecture notes, §3 and Lemma 9 (§2.1), Freudenburg 2017 (Theorems 4.5 and 5.2) and Serre, *Corps locaux*, Chapter X (§4.2): no legal copy read.

## Source issues

- none

## For the human reviewers

- Not tested: Freudenburg 2017, the source with the largest share of the locators, and Kambayashi 1975, Makar-Limanov's notes and Serre's *Cohomologie galoisienne*, cited in §§2.1, 4.3 and 4.4, could not be read; their wording was not compared.
