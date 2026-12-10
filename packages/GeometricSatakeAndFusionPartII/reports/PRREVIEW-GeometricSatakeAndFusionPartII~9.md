# Review of GeometricSatakeAndFusionPartII (pull request #4856 at 9a2c997)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `0eb9d1b`: two sentences of §7.9. Both repairs are correct: the last sentence of the statement now says that the open orbit is the geometric special fibre of the smooth open of §3.7, and the *Needs:* line now names GeometricSatakeAndFusion GS0 §0.37 and DiamondsAndVStacksPartII §D11.4, which exist and state what the route uses. The description now lists §7.9 among the new units. There is no finding. Three small corrections and two format notes, all on untouched text and carried from the previous review, are not blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README, `## Exact supplier contracts`: 42 declared supplier gaps remain

`main` already had these gaps before this pull request, which is not asked to close them. The README has 43 `gap:` labels, one of which is the placeholder `gap:name` in Conventions. The repair for each, in a separate pull request, is the one this pull request applies to ShimuraVarietiesPartII's `gap:local-models`: state the statement in the supplier as a new section at the end of the layer the contract names and cite it, or state it in this roadmap when it is special to it.

## C02 — Untouched text: `Suggested.lean`, module docstring (line 12): "no loop group" is false at the pinned Tau Ceti

A reader who checks the docstring's list of missing carriers will find a loop group in the library. The pinned Tau Ceti (`f98bd9c`) declares `TauCeti.HopfAlgebra.loopGroup`, the formal loop group functor of an affine group given by a Hopf algebra, in `TauCeti/Algebra/AlgebraicGroup/LoopGroup/Basic.lean`. Statability is unaffected, since every headline still needs a parahoric group scheme, an affine flag quotient or a Witt loop space. Replacing "no loop group" with "only the equal-characteristic formal loop group `TauCeti.HopfAlgebra.loopGroup`, with no Witt-vector or twisted loop group and no quotient by the positive loop group" makes the sentence true.

## C03 — Untouched text: README, "From Mathlib" and "From Tau Ceti" (lines 1123 and 1127): the stated pins are not the ones in the manifest

The paragraphs say "Use the pin 1b1ccf4…" and "Use the pin 2fd255d…", but `lake-manifest.json` pins Mathlib at `9a422c5` and Tau Ceti at `f98bd9c`. The file line numbers given after each declaration also drift with every commit. Dropping the hashes and the line numbers, and keeping each declaration's name and file, would make both paragraphs true at any pin.

## N01 — §7.9's route (line 1001) writes `t_μ` and "the Weyl orbit of μ", where the RG2.4.3 it cites writes `μ̄ ∈ X_*(T)_I` and `W₀·μ̄`; for ramified groups the image of the absolute orbit is larger (ramified U₃, μ = (1,0,0): it contains a torsion class). Writing `μ̄`, `W₀·μ̄` and "the image of `Adm(μ)` in `W_K\W̃/W_K`" would match the supplier. "p.43" and "p.49" lack the space used elsewhere.

## N02 — Untouched text: 117 lines of the README give locators by line number in a text extraction (for example "KZ line 952; AGLR line 2214" in §7.8). No reader can resolve these; the theorem numbers and printed pages beside them already locate the statements. §7.9 has none. This is for a separate pull request.

## Previous findings

The previous report (of `0eb9d1b`) had no finding (no R-numbered remark). Its small corrections and format notes:

- C01 (orbit against the `O_E`-scheme of §3.7) — repaired: "The open orbit of that maximal element is the geometric special fibre of the smooth open of §3.7."
- C02 (*Needs:* of §7.9 omits the special-fibre comparison) — repaired: the line now lists "GeometricSatakeAndFusion GS0, §0.37 “Bounded admissible affine flag loci”; DiamondsAndVStacksPartII §D11.4".
- C03 (description omits §7.9) — repaired: the "New units" table has the row "GeometricSatakeAndFusionPartII | §7.9"; its 23 rows agree with "23 supplier roadmaps".
- C04, C05, C06, N01, N02 — not repaired (untouched text; N01 untouched route sentence): written again above as C01, C02, C03, N01, N02.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §7.9 last sentence: open orbit = geometric special fibre of the §3.7 open | hyperspecial GL₂, μ=(1,0) | orbit of `t_μ`: `P¹_k̄`; §3.7 open: `P¹_(O_E)`, special fibre `P¹_k̄`; `Adm^K` has 1 class | equal | none |
| same | Iwahori GL₂, μ=(1,0) (not very special) | §3.7 fibre = union of 2 maximal orbits (two `A¹`), not one orbit | sentence correctly confined to very special level | none |
| same, degenerate | μ=0; rank-1 split torus, μ=1 | fibre `Spec k̄` = orbit = fibre of the open, both sides a point | equal | none |
| same, against §3.7 | §3.7 statement (line 501) | fibre of `M^(wn,∘)` = union of orbits of `[λ]`, λ∈W₀·μ; route of §7.9: all `t_λ` in 1 `W_K`-double coset | 1 orbit; consistent | none |
| §7.9 *Needs:* against its route | route inputs vs. line 1008 | route: §3.4, GS4 §4.17, "as in §7.8" (= D11.4 + GS0 §0.37), RG2.3.4, RG2.4.3; Needs: all 5 listed, plus §§3.1, 3.7, 7.6 | 0 missing | none |

The rows of the previous review for untouched statements stand as in that review, of `0eb9d1b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.9 | GeometricSatakeAndFusion GS0 §0.37 | yes, on `main` ("Bounded admissible affine flag loci"; untouched by this pull request) | yes: `A_(𝓚,μ)` as the closed reduced perfect union of Schubert strata labelled by the parahoric image of `Adm(μ)`, any parahoric, any dominant μ | |
| §7.9 | DiamondsAndVStacksPartII §D11.4 | yes, on `main` ("Formal schemes give kimberlites"; untouched) | yes: `𝔛^♢` is a kimberlite with specialization to `|(𝔛_red)^perf|`, the passage from `M^v` to the scheme of §7.6, used as in §7.8 | |
| §7.9 | GeometricSatakeAndFusion GS4 §4.17 | yes, on `main` | yes (unchanged citation; as in the previous review) | |
| §7.9 | ReductiveGroupsPartII RG2.3.4, RG2.4.3 | yes, at this head | yes (unchanged citations; as in the previous review) | notation, N01 |

- Changed passages checked: 2 (line 999, line 1008); no statement, Check, layer or heading added or removed; no Lean line changed.
- Source locators checked against the text: 0 new (the change adds none); no target of the seeded sample falls in the changed passages, and the README flags no locator as unverified. AGLR Definition 7.5/Lemma 7.6 as restated in §3.7 was reread for the first row.
- Cross-roadmap citations resolved: 5 (table above); the Layer 7 Dependencies and the supplier contracts already name GS0 §0.37 and §D11.4 (lines 1016, 1111, 1183).
- Library declarations opened at the pins: `TauCeti/Algebra/AlgebraicGroup/LoopGroup/Basic.lean` present at `f98bd9c`; `lake-manifest.json` pins `9a422c5` and `f98bd9c`.
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The automatic checks all passed; the files changed outside the folder are the pull request's own roadmap folders.
- Elaboration of `Suggested.lean` (`lake env lean`): exit 0, no output; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- The pull request's text: title and description read against this head; §7.9 is listed; no sentence contradicted for this folder.
- Overlap check: read DiamondsAndVStacksPartII, GeometricSatakeAndFusion and ShimuraVarietiesPartII (the sections cited); GS0 §0.37 owns the admissible locus and D11.4 the kimberlite of a formal scheme, both cited and not restated; nothing shared. No open pull request drops an id this README cites.
- Source independence: changed passages only; 2 passages compared with 2 sources (KZ p. 43 and §5.2.1; AGLR Definition 7.5 and Lemma 7.6), none shared; largest share KPZ, 88 of 431 source mentions as counted in the previous review; contents not compared again, since no layer is added, removed or reordered.
- Research link: §7.9 is the local integrality at very special level that Kisin–Zhou (2025, KZ Theorem 4.4.4 and §5.2.1) use for the ordinary locus and Kottwitz–Rapoport strata, following Pappas–Zhu (2013). Its generality at every p rests on the Gleason–Lourenço normality theorem (GL 2024) of §7.6. This rests on the README and on KZ and PZ, as read in the previous review.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
