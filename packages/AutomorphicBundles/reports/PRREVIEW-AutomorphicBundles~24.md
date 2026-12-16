# Review of AutomorphicBundles (pull request #6376 at 7263ed5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 13 lines changed since `503f28b`, all in the Checks of §0.11, together with the pull request's title and description read against this head. Both small corrections of the previous review are repaired: the degenerate Check now rests on the statement that an equivariant map of torsors is an isomorphism, and the non-example names the base `ℚ`, over which I recomputed the two values (`1 ≠ 4`). The description agrees with the head. No finding and no small correction, so the folder is accepted; three format notes are carried, none blocking, and nothing is left for the human reviewers.

## N01 — The supplier-contract row for SchemeAndStackFoundations does not name §1.1a, which 0.11 uses

The `*Needs:*` line of 0.11 cites SchemeAndStackFoundations §§1.1, 1.1a and 1.16; the row of that roadmap in `## Exact supplier contracts` (line 6038) lists §§1.1, 1.15–1.16, 1.22–1.23, 2.6, 2.18, 4.8–4.9. A sentence at the end of that row naming §1.1a (effective descent of affine morphisms, used by 0.11) would complete it.

## N02 — Untouched text: the page range of the Diamond locator in 12.20 runs one page long

In 12.20, line 5201 gives "pp.27–29" for Proposition 6.5.1, equation (6.1) and Remark 6.5.2 of [Diamond22]. The proposition is on p.27 and the remark ends on p.28; p.29 opens §6.6, which 12.20 does not use. The range is pp.27–28.

## N03 — Untouched text: AlgebraicModularFormsAndSerreWeights is cited in two forms

Some `*Needs:*` lines (for example lines 1764 and 3908) say "Layer 1" and "Layer 2" of that roadmap; others (for example lines 3637 and 4389) say "R15.1" and "R15.2". One form throughout would serve the reader better.

## What was checked

The automatic checks all passed on this head. My run of the dependency check printed `depcheck: 37 roadmaps, 165 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `Suggested.lean` is unchanged and elaborates with one warning, `sorry` at line 79. Since `503f28b` the folder changed in `README.md` only (7 insertions, 6 deletions), inside the first and third Checks of 0.11; no heading, statement, `*Needs:*` line or Lean declaration changed.

The title and description were read against this head. The sentence on this folder ("a new section, §0.11, at the end of its Layer 0, cited from this roadmap; nothing else in that folder changes") and the validation line ("outside the roadmap folder the diff changes only `TauCetiRoadmap/AutomorphicBundles/README.md`, where it adds §0.11") are true: against the base the folder gains 53 lines and loses none, one heading (0.11) is added, all 13 layers keep their ids and titles, and no Lean declaration changes. §0.11 is cited from 7.1, 7.2, 8.1 and the Dependencies and supplier list of HigherTeichmullerTheoryDictionary. Beyond the two roadmap folders the pull request changes nothing.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11, first Check | SchemeAndStackFoundations §1.15, *Torsor.hom_isIso* | yes (main) | yes | §1.15 lists it as "equivariant maps of torsors are isomorphisms", in the fpqc theory for `G` flat and affine, the setting of 0.11; italics mark a README-only name there, as that roadmap's conventions say |
| 0.11 | SchemeAndStackFoundations §§1.1, 1.1a, 1.16 | yes (main) | yes | unchanged lines; as in the review of `503f28b` |

## Previous findings

The previous report had no finding (R). Its other remarks:

- C01 — repaired: "`ι` identifies `P` with `P ×^G G`, being an equivariant map of right `G`-torsors (SchemeAndStackFoundations §1.15, *Torsor.hom_isIso*)".
- C02 — repaired: "the trivial torsor over `ℚ` and the weight-one `V′`"; over `ℚ`, 2 is a unit and `4 ≠ 1`.
- N01 — not repaired: the contracts row still lists "§§1.1, 1.15–1.16, 1.22–1.23, 2.6, 2.18, 4.8–4.9"; N01 above.
- N02 — not repaired: line 5201 still reads "pp.27–29"; N02 above.
- N03 — not repaired: both forms of citation remain; N03 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 0.11 first Check (changed) | `f = id`, `P` arbitrary; `P = G` trivial | `ι(tg) = [tg,1] = [t,g] = ι(t)·g`, equivariant; `P ×^G G` a torsor, so `ι` iso; for `P = G`: `[t,g] ↦ tg` inverse | holds; §1.15 states the fact used |
| 0.11 first Check, `c_f` | `f = id` | `[t,v] ↦ [[t,1],v]`, transported by `ι⁻¹` gives `[t,v]` | identity |
| 0.11 third Check (changed) | base `ℚ`, `g = 2`; representatives `(t,g′)`, `(2t, g′/2)` | `(tg, f(g)⁻¹g′) = (2t, g′/2)` same point; values `[t, g′⁻¹v]` and `[2t, 2g′⁻¹v] = [t, 4g′⁻¹v]`; `1 ≠ 4` in `ℚ` | not well defined, as claimed |
| 0.11 third Check, correct formula | same representatives, `[t, ρ′(g′)v]` | `[t, g′v]` and `[2t, (g′/2)v] = [t, g′v]` | equal: the witness separates the two formulas |

The rows for the untouched statements stand as in the previous review, of `503f28b`.

- Source locators checked against the text: none; the changed passages cite no source. The fifteen seeded targets lie in untouched text.
- Library declarations opened at the pins: none needed; the pinned Tau Ceti has no torsor declaration named `hom_isIso` (searched), consistent with the supplier marking it as a README-only name.
- Cross-roadmap citations resolved: SchemeAndStackFoundations §1.15 on `main` (1); the citations of §0.11 in HigherTeichmullerTheoryDictionary at this head.
- Automatic checks: all passed; dependency check 0 problems; elaboration of `Suggested.lean`: one `sorry` warning (line 79); the file is unchanged, so the signature comparison and the one-tactic probe were not repeated.

Overlap check: read ShimuraCompactifications, HodgeTateAndCanonicalSubgroups, PerfectoidShimuraVarieties; nothing shared (as in the review of `503f28b`; the change touches two Checks only). The two other open pull requests that change this folder merge cleanly with this one and add no id to Layer 0.

Source independence: changed passages only; the two changed Checks (2 passages) cite no source and were compared with SchemeAndStackFoundations §1.15: nothing shared beyond the name of the fact. Largest share of the locators: Milne90. Arrangement not compared: no layer added, removed or reordered.

Research link: 0.11 extends the associated-bundle functor behind Milne's automorphic vector bundles (Milne 1990, III), which the README uses for Mumford's proportionality (1977) and Diamond's Hilbert Hecke formulas (2022); HigherTeichmullerTheoryDictionary uses it for degrees and stability of twisted pairs. Rests on the README's summary and references, and on Milne90 and Diamond22 as read.

## Not verifiable

- The fifteen targets of the seeded sample (0.2, 0.9, 1.5, 2.6, 3.8, 5.6, 6.2, 9.2, 10.5, 10.6, 11.4, 11.7, 11.11, 12.6, 12.14) are untouched and unaffected by the change; they were not read at their locators in this incremental re-review.

## Source issues

- none

## For the human reviewers

- none
