# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 45 lines changed since `7ae4c71`. All 45 are in the generated progress files, taken over from the main branch; the README and `Suggested.lean` are identical to the text already accepted. Three supplier roadmaps cited here changed the normalization of a multiplicative Haar measure in the meantime, and the statements this roadmap uses from them still hold. There is no finding and no small correction; one format note on untouched text is carried, not blocking, and nothing is left for a human to decide.

## N01 — Untouched text: unsigned ids and extraction line numbers

Carried from the previous review. The *Needs:* line of §10.8 (line 1791) still writes "AutomorphicLFunctionsAndLocalFactors AL.3.1.1 (…), AL.3.1.2 (…), AL.3.2.1 (…) and AL.3.3.2" without `§§`. The README also cites sources by "CFK line N" and the like on 87 lines, which a reader holding the paper cannot resolve; the theorem, equation or printed page beside each suffices. For a separate change.

## Previous findings

- N01 — not repaired: the *Needs:* line of §10.8 and the "line N" citations are untouched text (N01 above).

The previous review had no finding (R) and no small correction (C).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §4.3 injectivity and PBW freeness (cited by the changed progress text) | n=1; (m,a_χ,b_χ)=(3,2,0) and (1,0,0), so N=2m−a_χ−b_χ=4 and 2 | E₂₁E₁₂ᵏv=−k(N+k−1)E₁₂ᵏ⁻¹v: −4,−10,−18,−28 and −2,−6,−12,−20; never 0, so irreducible | agrees with the bound N≥2n=2 | none |
| §4.3, outside the range | n=1; (0,0,0), N=0 | k=1 coefficient 0: E₁₂v is singular, the module is reducible | the README's restriction to the range is needed | none |
| §4.2 generator J_χ killed by p⁻ | n=1; right translation by exp(tE₂₁) | j=d ↦ d; j′=(g⁻¹)₁₁ ↦ (g⁻¹)₁₁; both unchanged | agrees | none |
| §§2.2, 6.11, 9.5 use of Tate factors after the suppliers' measure change | conductor one, q=3, ω(ϖ)=0.7, s=0.4; vol(O×)=1 and 3^(−1/2) | ε as ratio of normalized integrals: 0.781286 for both; ω(ϖ)q^(1/2−s)=0.781286 | L, ε, γ independent of d×x | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `7ae4c71`.

No section of this roadmap changed since `7ae4c71`. The rows below are the citations whose supplier text changed, or whose supplier unit adjoins a change.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | yes | yes | unit-volume measure and test vector 1_O; the factor L(s,ω)=(1−tq^(−s))⁻¹ is unchanged |
| 6.11, 9.5 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes | yes | one check reworded; the functional equation and γ are unchanged |
| 7.1, 7.3 | AnalyticNumberTheoryPartII §5.3g | yes | yes | self-dual additive measure and inversion; the change is in §5.3j, not cited here |
| Layers 0, 3, 6, 9, 10 | AdelicAlgebraicGroups §§0.1–0.4 and 2.2–2.3 | yes | yes | §0.4 keeps its idele measure with vol(O_v×)=1 and now takes it from AnalyticNumberTheoryPartII §5.3j |

- Head against `7ae4c71`: README.md, Suggested.lean and metadata.toml have an empty diff; PROGRESS.md and STATUS.md are identical to the merge base `c1c913c`, so the pull request itself does not change them.
- Source locators checked against the text: 1 (CFK Appendix A, p.43, first paragraph; CFK line 1864). No target of the seeded sample lies in a changed passage.
- Library declarations opened: none (`Suggested.lean` states no declaration, and no README item changed).
- Cross-roadmap citations resolved: the 4 rows above. The changed unit of EndoscopicTransferAndUnitaryTraceComparison, §10.16, is not cited here; ReductiveGroups gains §7.6 and keeps the cited Layer 7 material.
- Record against the merge base: 11 layers, none removed, retitled or added.
- Dependency check: `depcheck: 73 roadmaps, 273 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean`: exit 0, no output. The head merges into main without conflict.
- Filed text: none found.

Pull request text: its two statements on this folder (the narrowed citations and §7.1) agree with the head, and the only change outside the roadmap folders is the pull request's own fingerprint record.

Overlap check: read the changed passages of AutomorphicLFunctionsAndLocalFactors at this head; the scopes of AutomorphicSpectralTheory and GanGrossPrasadUnitaryGroups were not read again, since the change adds no object; nothing shared. The conflict reported with the other open revision of this roadmap lies in another folder.

Source independence: changed passages only: the diff changes no roadmap prose, so no new passage was there to compare; the §7.1 locator passage was read again beside CFK p.43, none shared; largest share CFK, 150 of about 330 mentions of source keys; contents not compared (the diff adds, removes and reorders no layer).

Research link: the roadmap plans the doubling constructions of unitary standard L-functions (Eischen–Harris–Li–Skinner 2020) and the generalized doubling method giving weak functorial transfer of non-generic cuspidal representations to GL_N (Cai–Friedberg–Kaplan 2024); README summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's references give them: EHLS, Forum of Mathematics Pi 8 (2020); CFK22, Geom. Funct. Anal. 32 (2022); GK, J. Eur. Math. Soc. 25 (2023); CFK read as arXiv:1802.02637v5. Venues not re-verified at the publishers in this review of the change.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made (the check failed or ran out of time), so the kinds in the pull request's record were not checked.

## Source issues

- none

## For the human reviewers

- none
