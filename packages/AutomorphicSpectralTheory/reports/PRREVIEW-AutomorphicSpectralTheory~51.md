# Review of AutomorphicSpectralTheory (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 87 lines changed since `7ae4c71`. All of them are in the generated `STATUS.md` and `PROGRESS.md`, which arrive with the merge of main and are identical to main's; `README.md` and `Suggested.lean` are unchanged. The supplier sections the README cites were resolved again at this head, since the merge changed several suppliers, and each still exists and states what is used. One format note remains from the previous review, not blocking; nothing is left for a human to decide.

## N01 — Seven supplier lists in untouched `*Needs:*` and Dependencies lines have no section sign

For example "SmoothRepresentationsOfLocalGroups SR.2 and SR.4" in the `*Needs:*` line of §1.15b, "ReductiveGroupsPartII RG2.0 and RG2.4" in the `*Needs:*` line of §1.10a and "ArithmeticLocallySymmetricSpaces ALS.F.1 and ALS.F.6". The second id of such a list is not certain to be read as the supplier's. Writing `§§` before each list (`SmoothRepresentationsOfLocalGroups §§SR.2 and SR.4`) settles it. None of these lines changed since the previous review.

## Previous findings

- N01 — not repaired: `README.md` is unchanged since `7ae4c71`, so the seven lists stand as they were. Written again as N01. (The previous report had no finding and no small correction.)

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §§0.37 and 2.25, eigen-equation of `g_s` and `G_{N,s}` (cited by the changed status text with both signs) | `y^s` under `Δ_GZ=y²(∂ₓ²+∂_y²)` and under `Δ=−Δ_GZ` | `Δ_GZ y^s = y²·s(s−1)y^(s−2) = s(s−1)y^s`; `Δ y^s = s(1−s)y^s`, as in §1.16's Check | README's `s(s−1)` (with `Δ_GZ`) and the status text's `s(1−s)`, `s(s−1)` agree by convention | none |
| §§1.25–1.26 `*Needs:*`: AutomorphicLFunctionsAndLocalFactors §§AL.1.2.1, AL.1.2.3 (supplier text changed by the merge) | finite place, `ν(ψ)=1`, unramified and ramified `ω` | self-dual `vol(O)=q^(−1/2)`, so `F(1_O)=q^(−1/2)1_(P^(−1))`; `ε=ω(ϖ)q^(1/2−s)`, equal to `χ(ϖ^ν)q^((1/2−s)ν)` at `ν=1`; `⟨z(s,ω),ω⁻¹1_(O×)⟩=vol(O×)=1` | supplier's standard vectors and measures still fix the normalization the citation uses | none |
| §6.9, orbital measure under rescaling (cited by the changed progress text) | subgroup measure `μ_H ↦ cμ_H`, `c>0` | quotient measure on `G/H` with `μ_G` fixed becomes `c⁻¹` times itself; `c=1` gives the identity | scaling by `c⁻¹` as stated | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `7ae4c71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§1.25, 1.26 | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.1, AL.1.2.3, AL.1.2.4 and AL.1.6.1 | yes | yes: standard-vector evaluations in the measures of AnalyticNumberTheoryPartII §5.3j, the complex `π⁻¹` Gaussian comparison, the epsilon comparison | AL.1.2.1 and AL.1.2.3 reworded on main; read again |
| §§1.25, 1.26 | AnalyticNumberTheoryPartII §§5.3g and 5.3h | yes | yes: local and adelic Fourier analysis over number fields | headings unchanged by the merge |
| §3.6c | AnalyticNumberTheoryPartI §0.29c | yes | yes: strict positivity of derivatives of the paired Hadamard product | unchanged |
| §§1.25, 1.26 | AnalyticNumberTheoryPartI §2.3a | yes | yes: Hecke continuation and functional equation | unchanged |

- Folder change since `7ae4c71`: `STATUS.md` and `PROGRESS.md` only (43 insertions, 44 deletions), both generated and byte-identical to main's; no line of `README.md` or `Suggested.lean` changed.
- Cross-roadmap citations resolved again at this head: all 36 section ids of AutomorphicLFunctionsAndLocalFactors that the README's changed lines cite (AL.0.1.13 to AL.R.4) each open exactly one heading; AnalyticNumberTheoryPartII §§5.3g, 5.3h and AnalyticNumberTheoryPartI §§0.29c, 2.3a found; AL.1.2.1, AL.1.2.3 and AL.1.2.4 read in full.
- Source locators checked against the text: none; the changed lines cite no source and no sampled target lies in them.
- Library declarations opened: none (no library name and no Lean declaration changed).
- Record check: no layer or item removed, retitled or renumbered; 0 headings and 0 Lean declarations changed against the merge base.
- Dependency check: `depcheck: 70 roadmaps, 267 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed.
- Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheory/Suggested.lean` (unchanged): two `sorry` warnings, nothing else.
- Pull request text against this head: the title and the two bullets that bear on this folder (section citations in place of layers; the Fourier suppliers) hold; the bullet added for the latest commit concerns other folders; the stated merge order covers the other open pull request that changes this README. Changes outside the folder: all in folders that are the pull request's own, and its fingerprint-change record.
- Filed text: none found.

Overlap check: read AutomorphicLFunctionsAndLocalFactors (the cited sections, AL.1.2.1–AL.1.2.4 in full), AnalyticNumberTheoryPartII §§5.3g–5.3h; AutomorphicSpectralTheoryPartII and EndoscopicTransferAndUnitaryTraceComparison not re-read, the change adding no object; nothing shared by the change.

Source independence: changed passages only: the 87 changed lines are generated status and progress text with no source locator; no source passage involved; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap plans Langlands' spectral decomposition and Arthur's trace formula (Arthur 1980, 2005), the residual spectrum of `GL(n)` (Mœglin–Waldspurger 1989) and the function-field counting applications (Yu, Chaudouard); from the README's sources and the title pages of Art80, Art05 and MW89.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources verified from their title pages: Mœglin–Waldspurger, Ann. Sci. É.N.S. (4) 22 (1989); Arthur, Compositio Math. 40 (1980); Arthur, Clay Mathematics Proceedings 4 (2005). No cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report could be made for this head, so the kinds given in the pull request's record file were not checked.
- Whether the title-form citations of the `*Needs:*` line of §3.6a are scheduled as edges: the line is unchanged, and the section check lists no edges.
- The fifteen sampled targets lie in text the change neither alters nor affects and were not checked in this review.

## Source issues

- none

## For the human reviewers

- none
