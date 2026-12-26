# Review of DecoratedRadoGroups (pull request #8019 at e17330e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `d6212b7`. The change replaces the page citations of Koymans–Pagano by section, statement and display locators in 3.1, 4.5, 5.10, the Conventions, the reference entry and one docstring; each new locator was read in arXiv:2301.10342v1 and is right, no statement, `*Needs:*` line or Lean signature changes, and the `editorial` classification of the 41 moved fingerprints is correct. Accepted, with no finding and no small correction; one format note, not blocking, and one point for the human reviewers (the Math. Z. text could not be read).

## N01 — The docstring of `IsFreeOnAbelianization` ends its locator with a bare "4.5"

In `Suggested.lean`, line 390, the locator reads "(KP §4.1 before Prop. 4.5, 4.5)". The trailing "4.5" can be read as KP Prop. 4.5 again or as README 4.5; the README writes "[KP §4.1 before Prop. 4.5, Prop. 4.5]". The same words in the docstring would settle it.

## Previous findings

The previous review of this folder read it at a head of another pull request (#7666) and had no finding, so there is nothing to repair here. Its one format note concerned the Downstream consumers paragraph, which this change does not touch.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 3.1 (changed locator): KP lists the free pairs after (3.1) with "`v ≠ v₂(1)` if `f(w) = 1`"; correct condition is `f(w) ≥ 2` | `w` with `f(w) = 1` and with `f(w) = 2`, against KP Def. 3.1 | `f(w) = 1`: `λ(v₂(1), w) ∈ ℤ/2` unconstrained, 2 values; `f(w) = 2`: `λ ≡ log₂(1 + 4g(w)) mod 4`, 1 value | README's repaired condition is right; passage is in KP §3 directly after (3.1), between Thms. 3.8 and 3.9 (KP lines 613–615) | none |
| 4.5 (changed locator): definition of free on its abelianization, and KP Prop. 4.5 | `(ℤ/ℓ)²`; Heisenberg group of order `ℓ³`; KP §4.1 | `(ℤ/ℓ)²`: inflation is the identity on `H² ≅ ℤ/ℓ ≠ 0`, not free; Heisenberg: `[G,G]^∨ ≅ ℤ/ℓ → H²(G^ab) ≅ ℤ/ℓ` injective, so inflation is `0`, free | definition stands in KP §4.1 between the proof of Prop. 4.4 and Prop. 4.5 (KP lines 822–829); Prop. 4.5 as the README states it | none |
| 5.10 step 2 and its Check (changed locator): footnote 2 to the proof of Prop. 4.14 is in the Math. Z. version only | proof of KP Prop. 4.14 in arXiv v1 (KP lines 1082–1095) | arXiv v1: the proof has no footnote and says nothing of continuity beyond `Aut_top.gr.`; Math. Z.: not read | "not in arXiv v1" confirmed; the Math. Z. half is under Not verifiable | none |
| Conventions (changed): section and statement numbers locate every KP citation; unnumbered passages by the nearest numbered statement or display | the three unnumbered passages the README cites | after (3.1); before Prop. 4.5; in the proof of Prop. 4.14: each is found from its locator in arXiv v1 | convention is followed by every changed citation; no page citation of KP remains in either file | none |
| Reference entry (changed): §3 lists "Thm. 3.8, (3.1), Thm. 3.9" | order in KP §3 | Thm. 3.8 (line 596), (3.1) (line 613), Thm. 3.9 (line 650) | order and numbers agree | none |

- Source locators checked against the text: 5 (KP Def. 3.1; §3 after (3.1); §4.1 before Prop. 4.5; Prop. 4.5; Prop. 4.14 with its proof), all in arXiv:2301.10342v1. Of the seeded sample, 3.1, 4.5 and 5.10 fall in changed passages and were read; the other twelve lie in untouched text.
- Library declarations opened: none; the only Lean change is the docstring of `IsFreeOnAbelianization`, whose body and signature are as on `main`.
- Cross-roadmap citations resolved: the changed passages cite no other roadmap and no `*Needs:*` line or Dependencies paragraph changes, so no table of supplier citations is owed. The Conventions entry has the wording of TwoStepNilpotentGaloisGroups' entry at the head of its open pull request, as the description says.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 154 roadmaps, 796 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against d6212b789d01`. No supplier gap.
- Elaboration: `Suggested.lean` elaborates with exit code 0 and 20 `sorry` warnings, nothing else. No declaration is added, removed or restated, so the one-tactic probe and the `#check` comparison were not repeated.
- Record: the head has the same 5 layers and the same headings as the merge base. Fingerprints: 41 units move, all recorded `editorial` by one `[[roadmap]]` entry in `goals/fingerprint-changes/DecoratedRadoGroups-ed9cba20.toml`; the diff changes locators and the Conventions entry on numbering only, and no hypothesis, conclusion, result relied on or id, so `editorial` is right for each. Nothing else changes outside the folder. `metadata.toml`: `topic = "math.NT"`, `core = true`, unchanged.
- The pull request's text: its four bullets, the sentence on the remaining uses of "printed" (README 1.2, 1.4, 5.2 and one docstring) and "No statement, `*Needs:*` line, or Lean declaration changes" each agree with the head.
- Filed text: none found.

Overlap check: read TwoStepNilpotentGaloisGroups (open), RandomGraphs, ProfiniteProPGroups, InfinitaryLogic; the change adds no object; the undecorated Rado graph is RandomGraphs' and Tau Ceti's, decorated graphs and the groups on `(Ω, f, g)` are DecoratedRadoGroups', the arithmetic is TwoStepNilpotentGaloisGroups'; nothing shared. Two other open pull requests change this roadmap; both merge cleanly with this head.

Source independence: changed passages only: 3 passages compared with 1 source (KP §3 after (3.1), §4.1 before Prop. 4.5, proof of Prop. 4.14), none shared beyond the marked eleven-token quotation of the condition under repair in 3.1, which the mathematics forces; largest share KP, all but two of the locators; contents not compared (the change adds, removes and reorders no layer).
Research link: The headline targets are the group-theoretic half of Koymans–Pagano 2024, who use them to show that the maximal two-step nilpotent quotients of the absolute Galois groups of five imaginary quadratic fields are isomorphic, a negative result in the line of Neukirch–Uchida; rests on the README and on KP §1.
Scope: mainstream mathematics — Koymans–Pagano, Mathematische Zeitschrift 306 (2024), art. 31, Springer, states every headline target and central notion; venue verified from the Crossref record of DOI 10.1007/s00209-023-03424-1, text read as arXiv:2301.10342v1. The pull request's author matches neither author. Rado 1964 and Erdős–Rényi 1963 are background only.

## Filed text

Filed text: none found.

## Not verifiable

- The Math. Z. text of KP is behind a paywall and was not read. Two claims of the change rest on it: that its section, statement and display numbers agree with arXiv v1, and that its proof of Prop. 4.14 carries a footnote 2 on continuity. The arXiv half of each was checked.

## Source issues

- **Misprint** in KP at Def. 3.1 (arXiv:2301.10342v1): the source says decorated graphs at 2 are defined in the same way as Definition 3.1, a reference to itself; it should be Definition 2.1; affects nothing.
- **Error** in KP at §3, the sentence after display (3.1) (arXiv:2301.10342v1): the source says the pairs `(v, w)` of the product exclude `v = v₂(1)` when `f(w) = 1`; it should be when `f(w) ≥ 2`, since Def. 3.1 fixes `λ(v₂(1), w)` exactly then; affects nothing.

## For the human reviewers

- Not tested against the journal: KP's Math. Z. version (DOI 10.1007/s00209-023-03424-1) could not be read, so "the same numbering in both versions" and "footnote 2, Math. Z. only" (README Conventions, 5.10) rest on the author's reading of it.
