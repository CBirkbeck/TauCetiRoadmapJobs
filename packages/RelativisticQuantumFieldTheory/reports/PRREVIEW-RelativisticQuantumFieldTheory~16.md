# Review of RelativisticQuantumFieldTheory (pull request #3465 at 177b69f)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 4 lines changed since `2b6f96b`, both of them citation form in §7.1 and the References ("pp. 86–88" and a manifest key for the first Osterwalder–Schrader paper). No statement, locator or Lean declaration changed. No finding, no small correction, one format note: the key `os73` is named in the README but the source manifest has no such entry yet. As before, neither Osterwalder–Schrader paper could be read from a legal host, so their locators remain unchecked against the text; that is left to the human reviewers.

## N01 — The References entry names the manifest key `os73`, which the source manifest does not yet contain

The entry for the first Osterwalder–Schrader paper (`README.md` line 5599) now reads "(manifest key `os73`)", but the roadmap's source manifest has entries for `os75` only, so the key points at nothing until the paper is registered. The description says the registration is submitted separately and awaits its merge; the key becomes true when that entry exists under exactly this id, with the locators §2 (pp. 86–87) and §3 (p. 88).

## Previous findings

- N01 (format note) — partly repaired: line 5599 "Comm. Math. Phys. 31 (1973), 83–112 (manifest key `os73`): §2 (test spaces, pp. 86–87), §3 (axiom E2, p. 88)"; line 4389 "pp. 86–88". The manifest has no `os73` entry yet (N01 above).

The previous report had no finding (R) and no small correction (C).

## Verified sound

| # | Statement (changed or cited by the changed text) | Instances and computed values (each side) | Result |
|---|---|---|---|
| A1 | §7.1 ¶3 (line 4389): the ordered-domain positivity condition identified with E2 of OS I §§2–3, the sentence whose page citation changed | `n=0`: `f_0∈ℂ`, pairing `conj(f_0)f_0·S_0 ≥ 0`. `n=m=1`: times of `(θx₁,y₁)` are `−t₁<0<s₁`, distinct, so `Θf_1⊗f_1` is off the coincidence set. `n=2`: `{0<t₁<t₂}` reflected and reversed gives `−t₂<−t₁<0`. | agrees; statement unchanged |
| A2 | The three citations of OS I pages agree after the change | Line 4389 "§§2–3, pp. 86–88"; line 4400 "§§2–3 (pp. 86–88)"; line 5599 "§2 (pp. 86–87), §3 (p. 88)": union 86–88 in each. Link `#page=4` of an article starting at 83: `83+3=86`. | consistent |
| A3 | Manifest key `os73` (line 5599) | README: one occurrence of `os73`. Source manifest: entries matching `os73`: 0; matching `os75`: 1. | key not registered (N01) |

The rows for untouched statements stand as in the previous review, of `2b6f96b`.

- Source locators: none added or changed in substance (one page abbreviation, one manifest key). The seeded sample (§0.1, §1.4, §2.4, §4.2, §5.17, §6.11, §6.31, §6.34, §6.38, §7.1, §8.2, §9.16, §9.18, §9.19, §11.1) meets the change only in §7.1, where the changed text is the OS I page citation (not readable, below). The README flags no locator as unverified.
- Library declarations: none cited by the changed lines; `Suggested.lean` is unchanged since `2b6f96b`.
- Record: 12 layers at the merge base, 12 at the head; no heading, item or Lean declaration removed, retitled or added; 14 insertions and 3 deletions against the base; nothing changed outside the folder.
- Cross-roadmap citations: the changed lines add none; the tool's six unresolved Lean names (lines 5493 and 5495) are in untouched text naming external formalisations, as before.
- Automatic checks rerun at this head: every check 0, `OK`. Elaboration of `Suggested.lean`: 14 `declaration uses sorry` warnings, no other output; no Lean line changed, so the signatures and the one-tactic probe stand as before.
- Dependency check: `depcheck: 22 roadmaps, 107 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Pull request text against the head: "OS I is named by manifest key `os73`", "Registration in the shared manifest awaits that companion PR's merge", "checked against OS I §§2–3, pp. 86–88, and OS II §V, equation (5.1), p. 290", "adds four paragraphs and two checks", "no Lean declarations change" all agree with the head (lines 4389, 4400, 5599, 5600); the title still describes the change.

Overlap check: read NoncompactQuantumSymmetry, QuantumFoundations, LocalVariationalFieldTheory (main) as in the previous review; nothing shared; the change adds no object and no cross-roadmap citation, no other open pull request changes this roadmap, and none drops an id it cites.

Source independence: changed passages only; 2 passages (a page abbreviation in §7.1 and a manifest-key clause in one References entry) hold no prose, compared with 0 sources because the two Osterwalder–Schrader papers could not be read; largest share and contents not compared (no layer added, removed or reordered).

Research link: Layer 7 is the Osterwalder–Schrader reconstruction of a Wightman theory from Euclidean Green functions under the linear-growth condition (Osterwalder–Schrader 1973, 1975), which constructive field theory uses to pass from Euclidean limits to relativistic theories; rests on the README's references and the pull request's stated purpose, not on a text read this round.

## Not verifiable

- That OS I states its test spaces in §2 (pp. 86–87) and axiom E2 in §3 (p. 88), and that equation (5.1) of OS II, in §V on p. 290, is E2 in difference variables (lines 4389, 4400, 5599, 5600): OS I is not in the sources cache, and the cached text recorded for `os75` is still the publisher host's block page, not the paper. The page arithmetic of the link is consistent (row A2), which is not a check of the text.
- "The entry records the published locators with status `uncertified`" and the companion registration the description refers to: not part of this pull request; nothing to check at the head.

## Source issues

- none

## For the human reviewers

- Licence: the manifest records `os75` as certified from Project Euclid, but the cached file is a failed fetch with no text of the paper; `os73` (`README.md` line 5599) has no manifest entry yet. The Osterwalder–Schrader locators of Layer 7 are unchecked against the text.
- Scope: as in earlier reviews, two much-cited sources are course notes: `borcherds-qft` and `unsw-qft` (unpublished, waived). The change cites only the two Osterwalder–Schrader papers.
- Not tested: the arrangement was not compared this round (no layer changed).
