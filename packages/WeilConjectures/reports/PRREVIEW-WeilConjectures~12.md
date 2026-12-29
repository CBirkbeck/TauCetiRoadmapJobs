# Review of WeilConjectures (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `ff00df2`, with the pull request's title and description read against this head. The folder is byte-identical to the one the previous review accepted; its one change against `main` is still the sentence of the supplier contracts (README line 2030) that cites the genus-one zeta milestone as EllipticCurves §3.5, and that section exists at this head and states what the sentence attributes to it. The title and description agree with the head where they bear on this folder, and the description's counts were recomputed and hold. Accepted: no finding, no small correction, no format note, and nothing left for a human to decide.

## Previous findings

- none: the previous report (of `ff00df2`) was an acceptance with no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| README line 2030 → EllipticCurves §3.5 (ii), `t_{n+2} = a_q t_{n+1} − q t_n`, `t₀ = 2`, `t₁ = a_q` | `y² = x³ + x` over `𝔽₅` | affine points at `x = 0, 2, 3` (one each; `x = 1, 4` give non-squares 2, 3), plus ∞: 4; `a = 5 + 1 − 4 = 2`; `t₂ = 2·2 − 5·2 = −6` | recurrence value −6 |
| §3.5 (i), `#E(𝔽_{qⁿ}) = deg(1 − πⁿ)` | same curve, `n = 2` | `N₂ = 25 + 1 + 6 = 32`; independently `π = 1 + 2i`, `π² = −3 + 4i`, `N(1 − π²) = N(4 − 4i) = 32` | agree; `4 ∣ 32` |
| §3.5 (iii), Riemann hypothesis for the numerator | `1 − 2T + 5T²` | reciprocal roots `1 ± 2i`, modulus `√5`; roots of modulus `5^(−1/2)`; wrong start `t₀ = 0` gives `t₂ = 4`, `N₂ = 22`, not divisible by 4 | holds; `t₀ = 2` forced |

The rows of the previous review for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Exact supplier contracts, Tau Ceti paragraph (line 2030, the pull request's change) | EllipticCurves §3.5 | yes, at this head (`#### 3.5 The zeta function of E/𝔽_q`) | yes: count identity, trace sequence with `t₀ = 2`, `t₁ = a_q` and its recurrence, rationality, the functional equation of the rational function, the Riemann hypothesis | the section comes from this pull request's division of EllipticCurves Layer 3 into §§3.1–3.6 |

Overlap check: read CurvesOverFiniteFields, WeightsInEtaleCohomology, MotivicStructuresInModuliOfCurves; nothing shared. The one other open pull request that changes this roadmap's folder merges cleanly with this one; no id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; nothing in the folder changed since `ff00df2`, and the pull request's one changed sentence cites no source and restates no source's text, so 0 passages compared with 0 sources. Largest share: Deligne (Weil I, Weil II, SGA 4½), about 77 of about 150 locator mentions by a rough count. Arrangement not compared: no layer added, removed or reordered.

Research link: WC.7's headline is Deligne's theorem (Weil I, 1974; Weil II, 1980); WC.5's polynomial-count criteria are tools of Bergström–Faber–Payne (2024) for moduli of stable curves, consumed by MotivicStructuresInModuliOfCurves. Rests on the README's References and that consumer's README.

Scope: mainstream mathematics — algebraic geometry; headlines are Deligne, La conjecture de Weil I and II (Publ. Math. IHÉS 43, 1974, and 52, 1980) and SGA 4½ (Springer LNM 569, 1977); venues as the README's References give them with Numdam links, not re-fetched; no cited author matches the pull request's author; lowest rung meets Tau Ceti's point-count and elliptic zeta declarations.

- Change since `ff00df2`: none in the folder (`README.md`, `Suggested.lean`, `metadata.toml` with `core = true` all unchanged); `main` has not changed the folder since the merge base either, and a trial merge with `main` reports no conflict in it.
- Seeded sample: none of the fifteen targets lies in a changed passage or in text it affects, so no source locator was rechecked; the README flags no locator as unverified.
- Cross-roadmap citations resolved: EllipticCurves §3.5, at this head (its text and its *Needs:* line read; the EllipticCurves folder is unchanged since `ff00df2`).
- Pull request text, recomputed at this head: against `main` the change touches 91 `README.md` files, 15 `Suggested.lean` files and the one classification file, nothing else, as the last sentence of the description says; the classification file has 48 section entries, all `strengthened`, and 85 roadmap entries, all `editorial`, whose section counts sum to 2421, so 2469 sections in 86 roadmaps as stated (the 86th has only a section entry). "EllipticCurves: 3 → 6" matches §§3.1–3.6. The sentence "Citations elsewhere of a single section's title or object name that section" covers this folder's one change; the folder appears in no other entry and none is owed, since no heading, declaration, layer or supplier of it changes. The title describes the pull request as a whole.
- Automatic checks: all pass. Dependency check: `depcheck: 165 roadmaps, 1147 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean TauCetiRoadmap/WeilConjectures/Suggested.lean` gives six `declaration uses sorry` warnings (lines 70, 80, 94, 105, 122, 145) and nothing else.
- Filed text: none found.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the fingerprint report could not be made (the head conflicts with the branch it merges into), so the kinds given in the pull request's record file under `goals/fingerprint-changes/` were not checked. That file has no entry for this roadmap; the one changed sentence replaces a layer citation by a section citation and changes no statement.

## Source issues

- none

## For the human reviewers

- none
