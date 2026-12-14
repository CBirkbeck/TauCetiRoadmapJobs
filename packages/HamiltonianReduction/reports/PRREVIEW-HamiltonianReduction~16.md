# Review of HamiltonianReduction (pull request #4352 at 36aec1b)
Folder: `TauCetiRoadmap/SymplecticGeometry/HamiltonianReduction/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `22651bd`: two `*Needs:*` lines (§R3.0e and §R3.2) now cite Orbifolds as "§1.4, Layer 2, §4.2" instead of "O1.4, O2, O4.2". The change arrives with the merge of `main`, where the two lines read the same, and the three cited places exist in Orbifolds and state what is used; against the merge base the folder is still a pure rename of "moment map" to "momentum map". Accepted with no finding and no small correction; two format notes, neither blocking. Whether the project adopts "momentum map" while the library's declarations keep `MomentMap` is left to the human reviewers.

## N01 — After the rename the words "moment map" occur nowhere in the prose, while the cited sources and every library name use them

Cannas da Silva (Definition 22.1), Meinrenken (§7) and Bates–Lerman say "moment map", and the Tau Ceti declarations the README names are `IsMomentMap`, `momentCocycle`, `momentDefect`. A reader who comes from those texts or searches the README for the term finds only identifiers and the four kept anchors. One clause in Conventions 1 (line 75) would connect them, for example "A momentum map (also called a moment map; Tau Ceti's `SmoothTwoForm.IsMomentMap`) satisfies …". Offered, not required.

## N02 — Orbifolds is now cited in two numberings

The two `*Needs:*` lines (1529 and 1653) use Orbifolds' own numbering, "§1.4, Layer 2, §4.2", while the prose of §R3.0e (lines 1508, 1512, 1519, 1548), the layer's Dependencies (1673), the consumers list (2048) and the scope list (2111) still write "O1.4", "O2", "O2.4", "O4.2", "O7". Both resolve, since Orbifolds keeps a table from the former labels to its sections, and the mixture is `main`'s text, not this rename's; one form throughout would spare the reader the lookup.

## Previous findings

- none: the previous report (of `22651bd`) had no finding and no small correction. Its one format note, N01, is unchanged at this head (Conventions 1, line 75: "A momentum map satisfies `d⟨μ, ξ⟩ = ι_(ξ_M) ω`") and is written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Folder since `22651bd` | diff of the folder; the same two lines on `main` | 2 insertions, 2 deletions, both `*Needs:*` lines; `main` has the identical text (its lines 1523, 1647) | change comes from the merge | none |
| Folder against the merge base `e8d110d` | word-level diff recomputed | 76 × moment→momentum, 7 × moment-map→momentum map, 2 × Moment→Momentum, 1 × (moment→(momentum, 4 anchor lines; `Suggested.lean` no diff | pure rename | none |
| §R3.0e Check cited by the changed `*Needs:*`: weights `(p, q)` on `ℂ²`, `c < 0` | point `(z₁, 0)`: `λ^p = 1`; point `(0, z₂)`: `λ^q = 1`; generic point, `gcd(p, q) = 1`; weights `(2, 2)` | stabilizers `ℤ/p`, `ℤ/q`, trivial; Orbifolds §1.4's Check gives `ℤ/a` at `(1, 0)`, `ℤ/b` at `(0, 1)`; `(2, 2)`: generic `ℤ/2`, kept by retained arrows | the two roadmaps agree | none |
| §R3.2 Check under the changed `*Needs:*`: weights `(1, −1)`, `μ = −½(\|z₁\|² − \|z₂\|²)`, level 0 | invariant `w = z₁z₂` on `\|z₁\| = \|z₂\|` | `w` takes every value in `ℂ` once per orbit; `w = 0` only at the fixed origin; strata `{0}`, `ℂ ∖ {0}` | true | none |
| Layer record, merge base vs head | ids R1, R1a, R2, R2a, R3, R4, R5 | 7 of 7 present; R1's title changes one word, old anchor kept | record kept | none |

The rows of the previous review for untouched statements stand as in the previous review, of `22651bd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R3.0e | Orbifolds §1.4 | yes, "1.4 Presentations of locally free proper actions" | yes: slice presentation of a proper locally free action, Morita bibundle to `G ⋉ M`, independence up to refinement, group elements retained | names HamiltonianReduction R3 as its user; formerly O1.4 by Orbifolds' own table |
| §R3.0e | Orbifolds Layer 2 | yes, "Layer 2: Retained-arrow charts, averaging and effective reduction" | yes: linear charts keeping all isotropy arrows, also when they act trivially (§2.1–§2.3) | formerly O2 |
| §R3.0e | Orbifolds §4.2 | yes, "4.2 Invariant forms" | yes: forms with `s^*ω = t^*ω`, exterior derivative, Morita descent | formerly O4.2 |
| §R3.0e | SmoothBundlesConnections §B1.0, §B1.4 | yes, both headings | yes: fibre products; slices and quotients | citation unchanged |
| §R3.0e | LieGroupoidsPoisson §§G0.0, G3.4, G3.5 | yes, all three headings | yes: groupoids, restriction, bibundles and Morita equivalence | citation unchanged |
| §R3.2 | Orbifolds §1.4 | yes | yes, as above | used through §R3.0e |
| §R3.2 | Orbifolds Layer 2 | yes | yes, as above | used through §R3.0e |

- Source locators checked against the text: 0 new; the changed lines carry no source locator.
- Sampled targets ("This roadmap owns", "Already in the library", "Owned elsewhere and consumed here", "Not claimed"): none falls in the two changed lines.
- Cross-roadmap citations resolved: 8 (the table above), at this head; Orbifolds' README is changed by this pull request only in the rename, and its sections 1.4, 4.2 and Layer 2 are as on `main`.
- Library declarations: none in the changed text beyond the two names already on those lines, unchanged.
- Dependency check: `depcheck: 24 roadmaps, 104 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: two `sorry` warnings only (lines 56 and 74); the file has no diff against the merge base, so the one-tactic probe was not rerun.
- Pull request text: title and description agree with this folder's change at this head (a revision of a roadmap on main, rename only, four headings renamed with anchors kept, no section, headline theorem, declaration or supplier removed or added; 0 occurrences of "momentum-map"; 604 lines over 100 columns against 588 at the merge base; all 26 changed lines of the three changed Lean files of the pull request lie outside this folder). The change of the two `*Needs:*` lines is `main`'s, not the pull request's, so the description owes it no sentence.
- Changes outside the pull request's own folders: none (the diff against `main`, excluding its roadmap folders and the family index, is empty).
- Overlap check: read ConvexityToric, SymplecticGeometry (family index), GeometricQuantization; nothing shared (the change moves no ownership; no open pull request changes this roadmap or drops an id it cites, and this pull request drops no id).

Source independence: changed passages only; 0 passages compared, the two changed lines being lists of section numbers with no prose (the earlier review compared 2 passages with 2 sources, CannasDaSilva2001 and Meinrenken2024, none shared); largest share Meinrenken2024, 11 of 52 source mentions; contents not compared (no layer added, removed or reordered).

Research link: Marsden–Weinstein–Meyer reduction, the Marle–Guillemin–Sternberg normal form, Banyaga's flux sequence (1978), Bott's Morse theory of orbits (1956), Bates–Lerman singular reduction (1997) and Huebschmann's local models of flat-connection moduli (1995–96) over Atiyah–Bott's surface gauge theory; rests on the README's sources and References.

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for HTML anchor tags flagged the four `<a id="…"></a>` lines, each of which stands directly before a heading whose words this change alters and keeps that heading's old link anchor, as a renamed heading is asked to do.

## Source issues

- none

## For the human reviewers

- **Terminology.** The prose now says "momentum map" throughout while the Tau Ceti declarations stay `IsMomentMap`, `momentCocycle`, `CotangentBundle.momentMap`; the README's cited sources (Cannas da Silva, Meinrenken, Bates–Lerman) say "moment map", Ortega–Ratiu "momentum map". Which term the project uses is yours to decide.
