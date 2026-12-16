# Review of ReductiveGroups (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 79 lines changed since `cd24a3c`: the head merges main, and in this folder that changes only the generated progress records (`PROGRESS.md`, `STATUS.md`), which are main's own files line for line; `README.md` and `Suggested.lean` are unchanged, so every statement stands as reviewed. No finding. Accepted, with one small correction (two further open pull requests now conflict with this README and the description states no order for them) and one format note carried from the previous review, neither blocking. Nothing is left for a human to decide.

## C01 — Two further open pull requests conflict with this README, and the description states no order for them

Pull requests #6303 and #6682 each change `TauCetiRoadmap/ReductiveGroups/README.md`, and a trial merge of either head with this one conflicts in two places: in Layer 5, which they edit as main's single block while this pull request divides it into §§5.1–5.3, and in 9D.9's paragraph on the pinned theory. Both carry the same perfect-field corrections and *In Tau Ceti:* lines for §§5.2, 5.3 and 9D.9 that this pull request already makes (they also add the balanced-product text of Layer 7d, which does not conflict). The description lists the two only as "also changed by", and gives an order only for #2450, so a reader cannot tell which side rebases.

A sentence in the ReductiveGroups entry would settle it, for instance: "#6303 and #6682 make the same corrections to §§5.2, 5.3 and 9D.9 on main's undivided Layer 5; whichever merges after this pull request rebases on it and keeps the sectioned text."

## N01 — Layer 3's Dependencies do not list what §3.6 uses

The paragraph (after the Examples of Layer 3) enumerates the pinned inputs of the layer but not Cartier's theorem, the pinned centre and its base change, or the pinned irreducibility of a geometrically connected group, which §3.6 uses; a sentence at its end naming them would keep the list complete.

## Previous findings

The previous review, of `cd24a3c`, had no finding. Its small correction and its format note:

- C01 — repaired: the description's ReductiveGroups entry now says that #2450 adds a different 3A.8, where the two heads conflict, and that "whichever of the two merges second renumbers its 3A.8 and the citations of it", listing those citations.
- N01 — not repaired: Layer 3's Dependencies are unchanged. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.1 (cited by the changed status text): over a perfect field the radical of a reductive `G` is `(Z(G)_red)°`; semisimple iff it is trivial | `GLₙ`; `SLₙ` with `p ∣ n`; a torus `T`; `PGLₙ` | `GLₙ`: `Z = 𝔾_m`, `R = 𝔾_m`. `SLₙ`: `Z = μₙ`, `(Z_red)° = 1`, `R = 1`, semisimple. `T`: `R = T = Z`. `PGLₙ`: `Z = 1 = R` | holds on each; `μₙ` nonreduced for `p ∣ n` shows the reduction is needed | none |
| 5.1 (cited by the changed progress text): rational points of a unipotent group in characteristic `p` form a `p`-group | `𝔾_a(𝔽_q)`; `Uₙ(𝔽_p)`; `α_p(𝔽_p)`; trivial group | orders `q`, `p^(n(n−1)/2)`, `1`, `1`: all powers of `p`; `𝔾_m(𝔽_p)` has order `p − 1`, so the claim fails off unipotent groups | consistent with §5.1's central series with quotients in `𝔾_a` | none |

The rows of the previous review for the statements of the README and of `Suggested.lean` stand as in that review, of `cd24a3c`: the diff changes none of them.

- Changed files: `PROGRESS.md` (two appended progress entries) and `STATUS.md` (regenerated); both are identical to main's copies, and the folder's difference from main is `README.md` alone (151 insertions, 47 deletions, as at `cd24a3c`). The pull request's branch has moved on since this head; those later commits do not touch this folder.
- No changed section cites another roadmap, so there is no citation table; the seeded sample falls wholly in untouched text and stands as reviewed. The README flags no locator as unverified.
- Library at the pin: the status text reports the perfect-field form of the radical theorem; at the pinned Tau Ceti the reduced connected centre is declared (`Center/Connected.lean`, `Semisimple/Center/Finite.lean`) but that theorem is not under the reported name, and the README keeps the statement as a target of 6.1, which is consistent.
- Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems; nothing shared. No cited id is dropped by an open pull request and this one drops none. Trial merges: #2450, #6303 and #6682 conflict in this README (C01); #5417 and #6318 merge cleanly; #3027 and #6701 conflict only in other folders.
- Dependency check: `depcheck: 37 roadmaps, 150 edges, 0 problem(s)`, no UPWARD or CYCLE line. Automatic checks: all passed. `lake env lean` on `Suggested.lean`: 13 `sorry` warnings and nothing else, no `set_option`; the file is unchanged, so there was no new declaration for the one-tactic probe. Outside `TauCetiRoadmap/` the diff against main is empty.
- Description: its ReductiveGroups entry (5 → 3, §3.6, 3A.8 and its consumer, the *In Tau Ceti:* lines, the perfect-field corrections, §19.b, the 3A.8 clash with #2450) agrees with this head; the title still describes the change.

Source independence: changed passages only; 0 passages compared with 0 sources, since the diff adds no roadmap prose (generated progress records only); largest share milne, as in the previous review; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 5 is the structure theory of unipotent and solvable groups and the unipotent radical (Milne 2017, Chapters 6, 14, 16, 19), on which the README's Borel, parabolic and Levi layers and its consumers in automorphic forms and the Langlands programme rest; from the README and the Milne text read.

## Not verifiable

- Kohls, Linear Multilinear Algebra 59 (2011), cited in 6.3: recorded as uncertified, no legal copy; cited by its locator, not opened.

Automatic checks set aside as false positives: none in this round.

## Source issues

- **Error** in milne at Remark 12.56, p. 249: the source says a group in characteristic p is linearly reductive iff its identity component is a torus and p does not divide the index; it should say of multiplicative type, or restrict to smooth groups (`μ_p`); affects nothing.
- **Misprint** in milne at Corollary 14.9, p. 282: the proof cites 14.9 itself for coconnectedness of the coordinate ring of a unipotent group; it should cite Theorem 14.5; affects nothing.

## For the human reviewers

- none
