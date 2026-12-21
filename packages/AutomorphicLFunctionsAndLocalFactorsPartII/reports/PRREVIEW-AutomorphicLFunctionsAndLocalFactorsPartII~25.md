# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 13 lines changed since `c72263e`. The previous review had no finding; its small correction (the CFK locator in §7.1) and two of its format notes (the *Needs:* line of §7.3, the doubled Checks label of §7.1) are applied, and the changes introduce no new problem. One format note on untouched text is carried, not blocking; nothing is left for a human to decide.

## N01 — Untouched text: unsigned ids and extraction line numbers

Carried from the previous review. The *Needs:* line of §10.8 (line 1791) still writes "AutomorphicLFunctionsAndLocalFactors AL.3.1.1 (…), AL.3.1.2 (…), AL.3.2.1 (…) and AL.3.3.2" without `§§`. The README cites sources by "CFK line N" and the like in about a hundred places; the theorem, equation and printed page beside each suffice. For a separate change.

## Previous findings

- C01 — repaired: §7.1 (line 1272) now ends "For the omission of the Schwartz function, see CFK, Appendix A, p. 43, first paragraph", which is where CFK states it (CFK line 1864).
- N01 — repaired: the *Needs:* line of §7.3 (line 1346) reads "§§7.1–7.2; AnalyticNumberTheoryPartII §5.3g …", matching the route's use of the convolution identity of §7.1.
- N02 — repaired: the two sentences are the first two bullets of the single `**Checks.**` list of §7.1 (lines 1274–1278).
- N03 — not repaired: untouched text (N01 above).

The previous review had no finding (R).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §7.1 Check `k=2, c=1` (moved into the list) | `g ∈ F×`, `x ∈ F` | `diag(g,1)u(x) = [[g,gx],[0,1]] = u(gx)diag(g,1)`; so `W(diag(g,1)u(x)) = ψ(gx)W(diag(g,1))` | agrees | none |
| §7.1 Check `Φ = 0` (moved into the list) | `Φ = 0` | `Φ̂⁻ = 0`, so `W_Φ(h) = ∫0·W(h u(X))dX = 0`; consistent with `W_Φ(e₁(g)) = Φ(g)W(e₁(g)) = 0` and the later Check "Φ=0 gives the zero integral" | agrees | none |
| §7.1 locator for dropping `Φ` | CFK p.43, first paragraph | printed page 43 (running head read); the paragraph derives the omission for `k>1` from `W(u(v)) = ψ(tr v₁)W(I)` | locator and content agree | none |
| §7.3 *Needs:* `§§7.1–7.2` | order of §§7.1, 7.2, 7.3 | §7.1 needs §§5.2, 5.6; §7.2 needs §§7.1, 5.4; §7.3 now needs §§7.1–7.2: no back edge, no cycle (section check: 0) | sound | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `c72263e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.1 | AnalyticNumberTheoryPartII §5.3g | yes | yes | Schwartz spaces, the self-dual measure and Fourier inversion; *Needs:* line unchanged |
| 7.1 | AutomorphicFormsOnReductiveGroups §2.7 | yes | yes | Casselman–Wallach globalization and Dixmier–Malliavin; unchanged |
| 7.1 | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.2, AL.2.1.3, AL.2.1.4, AL.3.2.1, AL.3.2.3 | yes | yes | Godement–Jacquet and Rankin–Selberg integrals and factors; unchanged |
| 7.3 | AnalyticNumberTheoryPartII §5.3g | yes | yes | the transform behind the convolution identity of §7.1 |
| 7.3 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.11 | yes | yes | §AL.3.2.3 "The Rankin–Selberg local L-factor" (heading present at this head); §AL.3.3.11 holomorphy of tempered factors; items unchanged |

- Source locators checked against the text: 1 (CFK Appendix A, p.43, first paragraph; CFK line 1864). No target of the seeded sample other than "7.3" and none of its statements lies in a changed passage; for §7.3 only the *Needs:* line changed, so its locator (CFK Theorem A.6) stands as previously reviewed.
- Library declarations opened: none (no Lean changed; `Suggested.lean` states no declaration).
- Cross-roadmap citations resolved: 5 rows above; AutomorphicLFunctionsAndLocalFactors at this head (the pull request also revises it), AnalyticNumberTheoryPartII and AutomorphicFormsOnReductiveGroups on `main`.
- Record against the merge base: 11 layers, none removed, retitled or added; no item removed by this change (the two Check sentences are kept as bullets).
- Dependency check: `depcheck: 65 roadmaps, 242 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean`: no output, no warning.
- Pull request text: the §7.1 bullet of the description agrees with this head; the changes since `c72263e` in this folder (a locator, a Checks list, a *Needs:* item) need no mention. The only change outside the roadmap folders is the pull request's own fingerprint record. `metadata.toml`: `core = true`.
- Filed text: none found.

Overlap check: read AutomorphicLFunctionsAndLocalFactors (at this head); the scopes of AutomorphicSpectralTheory and GanGrossPrasadUnitaryGroups were not read again, since the change adds no object; nothing shared. The other open revision of this folder merges cleanly with this head.

Source independence: changed passages only: 1 passage compared with 1 source (CFK Appendix A, p.43), none shared; largest share CFK, 146 of about 290 keyed locators; contents not compared (the diff adds, removes and reorders no layer).

Research link: the roadmap plans the doubling constructions of unitary standard L-functions (Eischen–Harris–Li–Skinner 2020) and the generalized doubling method giving weak functorial transfer of non-generic cuspidal representations to GL_N (Cai–Friedberg–Kaplan 2024); README summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's references give them: EHLS, Forum of Mathematics Pi 8 (2020); CFK22, Geom. Funct. Anal. 32 (2022); GK, J. Eur. Math. Soc. 25 (2023); CFK read as arXiv:1802.02637v5. Venues not re-verified at the publishers in this review of the change.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, because the head conflicts with the branch it merges into (the conflicts are in `TauCetiRoadmap/AutomorphicGaloisRepresentations/README.md` and `TauCetiRoadmap/ModularSymbolsPadicLFunctions/README.md`, not in this folder), so the kinds in the pull request's record were not checked against a merge.

## Source issues

- none

## For the human reviewers

- none
