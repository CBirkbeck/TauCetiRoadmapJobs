# Review of RelativisticQuantumFieldTheory (pull request #3465 at 2b6f96b)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 7 lines changed since `af70586`, all of them citations of the two Osterwalder–Schrader papers in §7.1 and the References. The earlier format note is repaired (the first paper now has a References entry and stands on the `*Needs:*` line of §7.1), and the vague locator "OS II, §§I and V" is replaced by "§V, equation (5.1), p. 290". No finding, no small correction, one format note. Neither paper could be read from a legal host, so the new locators are consistent with each other but unchecked against the text; that is left to the human reviewers.

## N01 — The References entry for the first Osterwalder–Schrader paper has no manifest key

The new entry (`README.md` line 5599) is the only one of the cited works without a "(manifest key …)" clause, and the paper has no entry in the roadmap's source manifest, so its locators (§2, pp. 86–87; §3, p. 88) cannot be checked the way the others are. Registering the paper and naming its key in the entry would bring it in line. In the same passage, "pp86–88" at line 4389 would read "pp. 86–88" as on line 4400.

## Previous findings

- N01 (format note) — repaired: line 5599 "K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's functions*, Comm. Math. Phys. 31 (1973), 83–112: §2 … §3 (axiom E2, p. 88)"; line 4400 "Osterwalder–Schrader I §§2–3 (pp. 86–88)".
- Question (locator "OS II, §§I and V") — answered by a change: line 4389 now reads "restated in difference variables in [OS II, §V, equation (5.1), p. 290]"; still unchecked against the text (below).

The previous report had no finding (R) and no small correction (C).

## Verified sound

| # | Statement (changed or affected text) | Instances and computed values (each side) | Result |
|---|---|---|---|
| A1 | §7.1 ¶3: the ordered-domain condition "restated in difference variables" (OS II (5.1)) | `ξ_k=x_(k+1)−x_k`. `n=2`: `{0<t₁<t₂}` = `{t₁>0, ξ⁰=t₂−t₁>0}`. `n=1`: no difference variable, `{t₁>0}` both sides. `n=0`: `ℂ`. | agrees |
| A2 | §7.1 ¶3: `Θf_n⊗f_m` evaluated in difference variables stays in the positive-time-difference region | Times of `(θx_n,…,θx₁,y₁,…,y_m)`: `−t_n<⋯<−t₁<0<s₁<⋯<s_m`; consecutive differences `t_(k+1)−t_k>0`, `s₁+t₁>0`, `s_(j+1)−s_j>0`: all `n+m−1` positive. `n=m=1`: one difference `s₁+t₁>0`. | agrees |
| A3 | Locator arithmetic of the two links | OS I spans 83–112, link `#page=4` → printed `83+3=86` (cited pp. 86–88). OS II begins on 281, link `#page=10` → `281+9=290` (cited p. 290). Manifest puts §IV.1 at p. 287, before §V at 290. | consistent |
| A4 | The three places citing OS II (5.1) agree | Line 4389 "§V, equation (5.1), p. 290"; line 4400 "§IV.1 and §V, equation (5.1), p. 290"; line 5600 "§V, equation (5.1), p. 290 (E2 in difference variables)". No "§§I and V" remains. | agrees |

The rows for untouched statements stand as in the previous review, of `af70586`.

- Source locators: 3 added or changed (OS I §2 pp. 86–87 and §3 p. 88; OS II §V (5.1) p. 290), none readable (below). The seeded sample (§4.3, §4.8, §4.11, §5.6, §5.17, §6.6, §6.13, §6.19, §6.22, §6.36, §7.3, §7.7, §9.1, §9.13, §9.21) does not meet the changed passages (§7.1 ¶3, its `*Needs:*` line, two References entries). The README flags no locator as unverified.
- Library declarations: none cited by the changed lines; `Suggested.lean` is unchanged.
- Record: 12 layers at the merge base, 12 at the head; no heading, item or Lean declaration removed, retitled or added; 14 insertions and 3 deletions against the base; nothing changed outside the folder.
- Cross-roadmap citations: the changed lines add none; the tool's six unresolved Lean names (lines 5493 and 5495) are in untouched text naming external formalisations, as before.
- Automatic checks rerun at this head: every check 0, `OK`. Elaboration of `Suggested.lean`: 14 `declaration uses sorry` warnings, no other output; no Lean line changed, so the signatures and the one-tactic probe stand as before.
- Dependency check: `depcheck: 22 roadmaps, 107 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Pull request text against the head: "checked against OS I §§2–3, pp. 86–88, and OS II §V, equation (5.1), p. 290", "OS I is included in the References and §7.1 dependencies; the OS II formula is cited at each relevant location", "adds four paragraphs and two checks", "no Lean declarations change" all agree with the head (lines 4389, 4400, 5599, 5600); the title still describes the change.

Overlap check: read NoncompactQuantumSymmetry, QuantumFoundations, LocalVariationalFieldTheory (main) as in the previous review; nothing shared; the change adds no object and no cross-roadmap citation, no other open pull request changes this roadmap, and none drops an id it cites.

Source independence: changed passages only; 3 passages (one clause of §7.1, its `*Needs:*` line, two References entries) hold locators, bibliographic data and one five-word gloss, compared with 0 sources because the two Osterwalder–Schrader papers could not be read; largest share and contents not compared (no layer added, removed or reordered).

Research link: Layer 7 is the Osterwalder–Schrader reconstruction of a Wightman theory from Euclidean Green functions under the linear-growth condition (Osterwalder–Schrader 1973, 1975), which constructive field theory uses to pass from Euclidean limits to relativistic theories; rests on the README's references and the pull request's stated purpose, not on a text read this round.

## Not verifiable

- That OS I states its test spaces in §2 (pp. 86–87) and axiom E2 in §3 (p. 88), and that equation (5.1) of OS II, in §V on p. 290, is E2 in difference variables (lines 4389, 4400, 5599, 5600): Project Euclid returned a block page to the sources service and an empty page to a direct read for both papers, and both DOIs resolve only to the paywalled publisher. The page arithmetic of the links is consistent (row A3), which is not a check of the text.
- "The ordered-domain definition and E2 condition were checked against OS I §§2–3, pp. 86–88, and OS II §V, equation (5.1), p. 290" and "AI assistance: drafted and checked with OpenAI Codex (GPT-6)" in the description: nothing to check at the head.

## Source issues

- none

## For the human reviewers

- Licence: the manifest records `os75` as certified from Project Euclid, but the cached file is a failed fetch with no text of the paper; OS I (`README.md` lines 4389, 4400, 5599) has no manifest entry. The Osterwalder–Schrader locators of Layer 7 are unchecked against the text.
- Scope: as in earlier reviews, two much-cited sources are course notes: `borcherds-qft` and `unsw-qft` (unpublished, waived). The change cites only the two Osterwalder–Schrader papers.
- Not tested: the arrangement was not compared this round (no layer changed).
