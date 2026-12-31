# Review of AlgebraicGromovWittenTheory (pull request #1998 at 834165d)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 1 line changed since `f646504` found no false statement and no unsound dependency. The only change adds `core = true` to `metadata.toml`, which is right for a roadmap in algebraic geometry; the README and `Suggested.lean` are unchanged. There is no finding, no small correction and no format note; two licence facts are left for the human reviewers.

## Previous findings

The previous review, of `f646504`, raised no finding (no R-numbered point), no small correction and no format note, so there is nothing to account for.

## Verified sound

| Statement | Instances | Roadmap side | Independent value | Result |
|---|---|---|---|---|
| `metadata.toml`: `topic = "math.AG"`, `core = true` (changed) | what the roadmap builds: stable-map stacks, virtual classes, quantum cohomology of a smooth projective variety | core, key written after the topic | algebraic geometry is in the core areas (geometry); the key is never `core = false` | correct |
| §4.3 virtual dimension `(1-g)(d-3) + n + c₁(T_X)·β` (untouched; the statement the roadmap's classification rests on) | point target `d = 0, β = 0`; `ℙ¹`, `g = 0, n = 3`, line; `ℙ²`, `g = 0, n = 0`, line | `3g-3+n`; `1·(-2) + 3 + 2 = 3`; `1·(-1) + 0 + 3 = 2` | `dim Mbar_{g,n} = 3g-3+n`; degree-one maps with 3 markings are `(ℙ¹)³`, dimension 3; lines in `ℙ²` form the dual plane, dimension 2 | agree |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `f646504`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed) | no other roadmap | — | — | the diff changes no section of the README, so no supplier citation is added or changed |

- Source locators checked against the text: none anew; the diff touches no locator. Venues read for the scope line from the arXiv records of four headline sources (below).
- Library declarations: none touched by the change.
- Cross-roadmap citations: none in the changed line; none resolved anew.
- Automatic checks: all passed at this head, the targeted build included. Dependency check output: `depcheck: 165 roadmaps, 1144 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check output: `sections: 0 finding(s)`. Nothing changes outside the folder against the merge base.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicGromovWittenTheory/Suggested.lean` exits 0 with no output. The file is unchanged: one import, one docstring, no declaration, so the `#check` comparison and the one-tactic probe have nothing to act on; no `set_option`, no sorry'd data.
- Pull-request text: title and prose agree with this head (a new roadmap; the change adds no supplier, removes no section and no declaration). No correction.
- Overlap check: read GromovWittenTheory, VirtualFundamentalClassPartII, StableReduction; nothing shared. No open pull request changes this roadmap or drops an id it cites; ownership is as in the previous review.
- Filed text: none found.

Source independence: changed passages only; 0 passages of prose changed (one metadata key), so none to compare; largest share iritani-2008, 10 of 51 locators as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are the virtual class of Behrend 1997 and Behrend–Fantechi 1997, the axioms, splitting and WDVV of Kontsevich–Manin 1994 and Behrend–Manin 1996, the descendant comparison of Kontsevich–Manin 1998, and the quantum `D`-module of Iritani 2008 used for mirror theorems; rests on the README's References and the texts read.

Scope: mainstream mathematics — algebraic geometry; headlines in Kontsevich–Manin, Comm. Math. Phys. 164 (1994); Behrend, Invent. Math. 127 (1997); Iritani, Topology 47 (2008), read from arXiv records (journal reference or Springer DOI); Behrend–Manin, Duke Math. J. 85 (1996), as the README gives it. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fulton, *Intersection Theory*: not open access; cited in References without a locator.
- Dubrovin 1996 and Behrend–Fantechi 1997: cited in References without a locator in the layers, so nothing to check.
- The venue of Behrend–Manin 1996: its arXiv record shows no journal reference, and the publisher's page was not read.

## Source issues

- none

## For the human reviewers

- **Licence.** `kock-psi-notes` is an unpublished set of notes read from its author's page (README §§6.1, 6.2, 6.5); each statement it supports is also cited to Kontsevich–Manin 1994 or 1998.
- **Licence.** The pull-request description discloses that the roadmap and its text were drafted with OpenAI Codex under the author's direction.
