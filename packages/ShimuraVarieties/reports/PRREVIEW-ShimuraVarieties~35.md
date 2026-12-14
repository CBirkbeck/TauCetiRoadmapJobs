# Review of ShimuraVarieties (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of 39 changed lines since `382c87f`. All of them lie in the two generated progress files of the folder (`PROGRESS.md`, `STATUS.md`) and come from the merge of `main` into the branch, where they are identical to `main`; `README.md` and `Suggested.lean` did not change, so no statement changed. Against `main` the folder still differs only in the *Needs:* line of §7.3, as the description says. Accepted: no finding, no small correction, three format notes carried from the previous review, none blocking; nothing is left for a human to decide.

## N01 — The link line under §7.3 does not link §7.5, which the *Needs:* line names

The "This uses" line after the Checks of §7.3 (line 2238) lists §7.2, §P.1, ReductiveGroups Layer 7 and §6.7, but not [7.5 Marked conjugated Shimura datum](#75-marked-conjugated-shimura-datum), which the *Needs:* line at line 2227 names. Adding the link would bring the two into line.

## N02 — §7.3 names a section printed after it

§7.3 needs §7.5, while §7.5 needs only §§P.1, P.3, 6.3, 7.0a, 7.0b and 7.1, so the order is sound; but a reader who builds Layer 7 in the printed order meets the `A₁` comparison before the datum it is stated with. A clause in §7.3 would help, for example "the comparison is stated with the conjugated datum of §7.5, which does not depend on this section". No section needs to move.

## N03 — One citation in the short form is left in §P.4

The "This uses" sentence that closes the examples of §P.4 (line 162) still reads "AdelicAlgebraicGroups AA.1 and §5.2"; AdelicAlgebraicGroups has no unit called AA.1, so the reader cannot look it up. "AdelicAlgebraicGroups Layer 1 and §5.2" matches the other citations of that roadmap (the line is the same on `main`).

## Previous findings

- The previous review (at `382c87f`) raised no finding. Its three format notes are not taken up at this head (the README is unchanged) and are kept above as N01–N03; they do not block.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §P.1 Check, cited by the changed progress text: every rational torus with an algebraic `S`-map gives a singleton datum, trivial `h` permitted | `T = G_m`, `h` trivial; `T = Res_{ℚ(i)/ℚ} G_m`, `h(z) = z` | `T(ℝ)` commutative: class `{h}`. `Ad∘h` trivial: only type `(0,0)`, SV1 holds. `T^ad = 1`: SV2 and SV3 hold vacuously | agrees with §P.1 and with the progress text's description of the torus datum | — |
| §P.3, cited by the changed progress text: `E(D)` is the fixed field of the stabilizer of the cocharacter class | Siegel datum; Gaussian torus with `μ = e_1` | Siegel class of `μ` is Galois-stable: `ℚ`. Torus: stabilizer of `e_1` in `{1, c}` is trivial: `ℚ(i)` | agrees with the Check of §P.3 (line 89) | — |
| §7.3 *Needs:* names §7.5 (the pull request's own change against `main`) | closure of §7.5's *Needs:* | {P.1, P.3, 6.3, 7.0a, 7.0b, 7.1}; §7.3 absent; §7.4 needs §7.3 only | no cycle; unchanged since `382c87f` | — |
| Description: "ShimuraVarieties §7.3 (adds its §7.5)"; "PELModuli and ShimuraVarieties are changed in these lines only" | folder diff against `main` at this head | one hunk, 3 insertions and 3 deletions, at the *Needs:* line of §7.3; `Suggested.lean`, `PROGRESS.md`, `STATUS.md` identical to `main` | true | — |

The rows for untouched statements stand as in the previous review, of `382c87f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.3 | ReductiveGroups Layer 7 (structure theory) | yes | yes: roots of `(G,T)`, the rank-one subgroups and the root datum with Galois action | the heading "Layer 7: structure theory" stands at this head, which also adds Layers 7h and 7i to that roadmap; as in the previous review |

- **Change read.** The diff since `382c87f` touches `PROGRESS.md` (7 lines added) and `STATUS.md` (19 added, 13 removed) only; both are generated on `main` and equal `main`'s copies at this head. `README.md` and `Suggested.lean`: zero lines changed since `382c87f`.
- **Record.** README at the merge base and at this head: same 9 layers, same headings, no item removed; `Suggested.lean` identical to the merge base.
- **Sources.** 0 locators read: no changed passage cites a source and no target of the seeded sample falls in a changed passage.
- **Library.** The changed progress text names `TauCeti.Shimura.PureDatum`, the target name of §P.1; the pinned Tau Ceti (`f98bd9c`) has no such declaration (its `Geometry/Shimura/ShimuraData/` holds only `Hilbert.lean`), so §P.1 owes no *In Tau Ceti:* line at this pin.
- **Cross-roadmap citations.** 1 resolved at this head (ReductiveGroups Layer 7).
- Overlap check: read ShimuraData, PerfectoidShimuraVarieties, ShimuraCompactifications; nothing shared (each cites ShimuraVarieties as its supplier for pure data, canonical models and boundary components and restates none of them; the change touches no statement). No id this README cites is dropped by an open pull request and this pull request drops none of its ids; the one other open pull request that changes this folder merges cleanly with this head.
- **Dependency check:** `depcheck: 29 roadmaps, 134 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- **Automatic checks:** all passed on this head, including the targeted build. **Elaboration:** `lake env lean` on `Suggested.lean`: 27 warnings, all `declaration uses sorry`, no error; no `set_option`. The file is unchanged, so the per-declaration `#check @` comparison was not repeated.
- **Outside the folder:** the 143 files the pull request changes against `main` all lie in roadmap folders or the family index that are the pull request's own. Downstream use: not repeated (incremental; no statement changed).
- Source independence: changed passages only; 0 passages of the README or the Lean file changed, so none was compared (the changed lines are generated progress text citing library declarations, no source); largest share milne-svi, about 90 of about 200 locators; contents not compared, since no layer is added, removed or reordered.
- Research link: Layer 7 is Milne's 1983 proof of Langlands's conjugation conjecture, giving canonical models for every Shimura datum; it rests on Milne–Shih 1982, Deligne's theorem on CM abelian varieties, and Borovoi's and Kazhdan's methods (README Layer 7; milne-1983a §§1, 4–7).

## Not verifiable

- The targets of the seeded sample (1.5, 2.4, 3.5c, 4.9b, 5.2, 5.6, 5.12, 6.6, 7.0c, 7.8, 8.4, 8.7, 8.17, 8.20, 8.21) lie outside the changed passages and were not read against their sources in this incremental re-review.
- Milne–Shih 1982 (untouched sentences of §§7.3 and 7.5) is not held and was not read. Platonov–Rapinchuk 1979 and 1994, Clozel 1986 and van den Dries–Miller 1994 are recorded as uncertified and were not read; the change cites none of them.
- The declarations the changed progress text links (the pure datum, the cocharacter class and its field of definition) are at a Tau Ceti commit later than the pin and were not opened; the text is generated on `main` and is not this pull request's.

## Source issues

- none

## For the human reviewers

- none
