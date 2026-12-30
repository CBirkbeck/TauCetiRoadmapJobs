# Review of QuantumFoundations (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** Accepted: since the accepted review of `5ec944d` the folder changed only in its generated `STATUS.md` and `PROGRESS.md`, brought in by a merge of `main`; `README.md` and `Suggested.lean` are identical, and the pull request's own change against the base is still the three citation lines of §§9.1 and 9.8. There are no findings, small corrections or format notes. The fingerprint classifications could not be verified; nothing new is left for a human to decide.

## Previous findings

- None: the review of `5ec944d` had no findings, small corrections or format notes. The citations it reopened stand: §9.1 needs "NoncompactQuantumSymmetry M3.1, M3.2", and the §9.8 Check cites the mass cocycle "of NoncompactQuantumSymmetry M3.3".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §9.8 Check, mass-cocycle comparison citing NoncompactQuantumSymmetry M3.3 | R₂=I, v₂=(2,0,0), a₁=(3,0,0), t₁=σ₁=5; v₂=0 | M3.3: τ(g₂,g₁)=v₂·R₂a₁+(t₁/2)·4=6+10=16; README: c_f=−6−5·4/2=−16=−τ. v₂=0 gives 0 on both sides. | Sign and argument order agree with the supplier's formula at this head | None |

The diff changes no statement; the rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 | NoncompactQuantumSymmetry M3.1 | yes, heading `### M3.1 Euclidean groups and their genuine representations` | yes: covering-circle angle φ=2θ, helicity n/2, central character (−1)^n | same pull request; supplier README unchanged since `5ec944d` |
| §9.1 | NoncompactQuantumSymmetry M3.2 | yes, heading `### M3.2 The spatially localized Euclidean model` | yes: localized model `L²(ℝ³;V_j)`, radial measure r²dr, little-group characters | same pull request |
| §9.8 | NoncompactQuantumSymmetry M3.3 | yes, heading `### M3.3 Galilei multiplication, multipliers and the Bargmann extension` | yes: group law, `τ(g₁,g₂)=v₁·R₁a₂+(t₂/2)|v₁|²`, central extension | same pull request |

- Diff verified: 41 changed lines since `5ec944d`, all in `STATUS.md` (34) and `PROGRESS.md` (7), both generated and identical to `main`'s; `README.md` and `Suggested.lean`: 0 lines. Against the merge base `47be388` the folder changes by 3 README lines (the citations above); 0 headings, targets, sources or Lean declarations added or removed.
- The Tau Ceti pin moved since `5ec944d` (the manifest's `TauCeti` revision changed with the merge of `main`), so the elaboration was repeated: `lake env lean` on `Suggested.lean` exits 0 with six `declaration uses sorry` warnings and nothing else.
- Supplier citations reopened: 3 (table above); the supplier's README is unchanged since `5ec944d`. Source locators: 0 needed, since no seeded-sample target lies in a changed passage. Library declarations: 0 newly opened.
- Pull request text: "In the other changed READMEs only citations change, or names and numbers that belong to one" describes this folder's change; "NoncompactQuantumSymmetry: 6 → 5 (M3.1–M3.5)" matches the five M3 headings at this head. The merge-order line for this roadmap names the one other open revision of it, which merges cleanly with this head. No contradiction and no unstated change.
- Changes outside the listed roadmap folders: only the pull request's own fingerprint-change record.
- Automatic checks at this head: all passed, including the targeted build and the supplier-gap check. Dependency check, run again: `depcheck: 169 roadmaps, 1169 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- `metadata.toml`: topic `math.MP`, no `core` key, as a mathematical-physics roadmap should have it.
- Filed text: none found.

Overlap check: read UnboundedOperators, VonNeumannAlgebras, RelativisticQuantumFieldTheory as in the review of `5ec944d`; nothing shared: this change adds no construction, and NoncompactQuantumSymmetry M3.1–M3.3 remain the owners of the three cited constructions.

Source independence: changed passages only; 0 passages of prose changed since `5ec944d` (the changed files are generated), 0 source comparisons needed; no layer added, removed or reordered, so the earlier arrangement assessment stands.

Research link: the end theorems are the Hilbertization and state-space characterizations of Kakutani–Mackey (1944), Alfsen–Shultz (1978, 1998), Iochum–Shultz (1983) and Connes (1974), and the ray-symmetry theorems of Uhlhorn (1963) and Gehér; rests on the README's summary and References.

Scope: mainstream mathematics — this revision only corrects supplier citations in §§9.1 and 9.8; it adds no section, target, source or personal mathematics. The scope test for a correction therefore passes without reopening the established roadmap.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the fingerprint report could not be made for this head, so the kinds given in the pull request's record file were neither checked nor inferred.
- Alfsen–Shultz 1978 and 1998, Iochum–Shultz 1983, Davies–Lewis 1970, Łuczak–Podsędkowska 2015 and Gudder–Boyce 1970 are cited by locator without a readable text; no changed passage depends on them.
- The description's section counts and classifications for the other folders belong to their own reviews and were not reproduced here.

## Source issues

- none

## For the human reviewers

- none
