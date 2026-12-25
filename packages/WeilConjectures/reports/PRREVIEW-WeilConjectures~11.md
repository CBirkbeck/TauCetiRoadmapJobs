# Review of WeilConjectures (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 55 lines changed since `84083f4`. All 55 came in with a merge of `main` (a progress entry, the regenerated status file and the line `core = true` in `metadata.toml`); the pull request's own change to this folder is still the one sentence of the supplier contracts (README line 2030) that cites the genus-one zeta milestone as EllipticCurves §3.5, and that section is unchanged at this head and states what the sentence attributes to it. Accepted: no finding, no small correction, no format note, and nothing left for a human to decide.

## Previous findings

- none: the previous report (of `84083f4`) was an acceptance with no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| README line 2030 → EllipticCurves §3.5 (ii), trace recurrence `t_{n+2} = a_q t_{n+1} − q t_n`, `t₀ = 2` | `y² = x³ − x` over `𝔽₇` | affine points 1+1+1+2+2 = 7 (x = 0, 1, 6; x = 4, 5), plus ∞ = 8; `a = 7 + 1 − 8 = 0`; `t₂ = 0·0 − 7·2 = −14` | recurrence value −14 |
| §3.5 (i), count identity `#E(𝔽_{qⁿ}) = deg(1 − πⁿ)` | same curve, `n = 2` | `N₂ = 49 + 1 − (−14) = 64`; independently `π² = −7`, `deg(1 − π²) = deg[8] = 64` | agree |
| §3.5 (iii) rationality and Riemann hypothesis | numerator `1 + 7T²` | roots `T = ± i/√7`, `|T| = 7^(−1/2)`; wrong start `t₀ = 0` would give `t₂ = 0`, `N₂ = 50 ≠ 64` | holds; the `t₀ = 2` convention is forced |
| §3.5 functional equation in `ℚ(T)` | `(1 + 7T²)/((1 − T)(1 − 7T))`, `T ↦ 1/(7T)` | numerator → `(7T² + 1)/(7T²)`; denominator → `(7T − 1)(T − 1)/(7T²)`; ratio unchanged | invariant |

The rows of the previous review for untouched statements stand as in the previous review, of `84083f4`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Exact supplier contracts, Tau Ceti paragraph (line 2030, the pull request's change) | EllipticCurves §3.5 | yes, at this head (`#### 3.5 The zeta function of E/𝔽_q`); unchanged since `84083f4` | yes: count identity, trace sequence with `t₀ = 2`, `t₁ = a_q` and its recurrence, rationality, the functional equation for the rational function, the Riemann hypothesis | the section is created by this pull request's division of EllipticCurves Layer 3 into §§3.1–3.6 |

Overlap check: read CurvesOverFiniteFields, WeightsInEtaleCohomology, MotivicStructuresInModuliOfCurves; nothing shared. The one other open pull request that changes this roadmap's folder merges cleanly with this one; no id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; the pull request's one changed sentence cites no source and restates no source's text, and the merged progress and status files are generated, so 0 passages compared with 0 sources. Largest share: Deligne (Weil I, Weil II, SGA 4½), about 77 of about 150 locator mentions by a rough count. Arrangement not compared: no layer added, removed or reordered.

Research link: WC.7's headline is Deligne's theorem (Weil I, 1974; Weil II, 1980); WC.5's polynomial-count criteria are tools of Bergström–Faber–Payne (2024) for moduli of stable curves, consumed by MotivicStructuresInModuliOfCurves. Rests on the README's References and that consumer's README.

Scope: mainstream mathematics — algebraic geometry; headlines are Deligne, La conjecture de Weil I and II (Publ. Math. IHÉS 43, 1974, and 52, 1980) and SGA 4½ (Springer LNM 569, 1977); venues as the README's References give them with Numdam links, not re-fetched; no cited author matches the pull request's author; lowest rung meets Tau Ceti's point-count and elliptic zeta declarations.

- Change since `84083f4`: `PROGRESS.md` (+7), `STATUS.md` (40 lines), `metadata.toml` (+`core = true`), all from `main`; `README.md` and `Suggested.lean` are byte-identical to those the previous review read. `core = true` is right for a `math.AG` roadmap in algebraic geometry.
- Seeded sample: none of the fifteen targets lies in a changed passage or in text it affects, so no source locator was rechecked; the README flags no locator as unverified.
- Library declarations confirmed at the Tau Ceti pin: the eleven of the paragraph ending at line 2030, in `TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Zeta.lean` and `…/Frobenius/PowTrace.lean`.
- Cross-roadmap citations resolved: EllipticCurves §3.5 (once) and Layer 3 (four times, layer citations that reach every section), at this head.
- Automatic checks: all pass. Dependency check: `depcheck: 129 roadmaps, 628 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean TauCetiRoadmap/WeilConjectures/Suggested.lean` gives six `declaration uses sorry` warnings (lines 70, 80, 94, 105, 122, 145) and nothing else.
- Pull request text: against `main` the pull request changes 91 READMEs, 15 `Suggested.lean` files and adds its classification file, as the description says; "EllipticCurves: 3 → 6" matches §§3.1–3.6; the sentence that citations of a single section's object now name that section covers this folder's one change. Nothing outside roadmap folders changes except that record file.
- Filed text: none found.

## Not verifiable

- The fingerprint changes: the fingerprint report could not be made, so the kinds given in the pull request's record file under `goals/fingerprint-changes/` were not checked. For this folder the one changed sentence replaces a layer citation by a section citation and changes no statement.

## Source issues

- none

## For the human reviewers

- none
