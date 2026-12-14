# Review of PELModuli (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of 43 changed lines since `9b33c79`: all of them are in the two generated files `STATUS.md` and `PROGRESS.md`, which came in with the merge of main and are main's text byte for byte; the README and `Suggested.lean` are unchanged. Against main the folder still differs only by the M2.5 citation of SchemeAndStackFoundations §4.3, as the description says, and §4.3 states what M2.5 uses. No findings and no small corrections; two format notes in text this pull request did not write, and one fact about a reference link for the human reviewers.

## N01 — Untouched text: `ArtinLocalAlg` in M2.5 and M2.6 (lines 2050, 2073, 2087, 2095) is the pinned Tau Ceti's name, not one SchemeAndStackFoundations §4.2 uses

§4.2 calls the category `C_Λ`; the name is Tau Ceti's `TauCeti.Deformation.ArtinLocalAlg`, which realises it. Writing "§4.2's Artinian coefficient category `C_Λ` (Tau Ceti `TauCeti.Deformation.ArtinLocalAlg`)" at the first occurrence would let a reader find it. For a separate pull request.

## N02 — Untouched text: citations of ModularCurves keep the former labels beside the new numbers

In M0.9 the body says "ModularCurves §0E" (line 560) while its *Needs:* line uses the new number; likewise §7D in the Check of M2.5 and the M2 Dependencies (lines 2079, 2536) against §7.4 (line 2073), §9E in M6.5 and at line 3951 (line 3722), and §0E, §7D, §9E in the supplier contracts (lines 4088–4091). The former labels still resolve through the table of former labels in ModularCurves, so nothing is broken; one numbering throughout would read better. The same holds, more mildly, for "R11.1" in the bodies of M1.14 and M2.4 (lines 1889, 2030) beside "Layer 1" in their *Needs:* lines. For a separate pull request.

## Previous findings

- No finding was open in the previous report. Its format notes N01 and N02 are unchanged text and are written again above.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| M0.4, dual index of a symplectic O-lattice (cited by the new status text: "one exactly when self-dual", "rank four with dual index d²") | `O = ℤ`; plane with `⟨e, f⟩ = d`, `d = 1, 2`; rank four, weights `(1, d)`; zero lattice; `d = 0` | plane: `L^# = (1/d)L`, index `d²` = 1, 4; rank four: `1·d²`; zero lattice: 1; `d = 0`: degenerate, excluded by nondegeneracy after `⊗ ℚ` | index 1 iff `d = ±1` iff self-dual; agrees with the README's Checks and formula `(d_1⋯d_g)²` | none |
| M2.5 *Needs:* line, citing SchemeAndStackFoundations §4.3 (the one line this pull request changes in the folder) | the one-point functor on `ArtinLocalAlg k k`; a deformation functor with `H2` | one-point functor: tangent space `F(k[ε])` a point, dimension 0 (§4.3 Check: `H1`–`H4`, zero tangent space); `tangentSpace := F(k[ε])` with its `k`-structure under `H2` | §4.3 defines deformation functors and their tangent spaces, as the parenthesis says | none |

The rows for the untouched statements, the three headline theorems of `Suggested.lean` among them, stand as in the previous review, of `9b33c79`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| M2.5 | SchemeAndStackFoundations §4.3 | yes, on main, "Deformation functors and Schlessinger's conditions" (not changed by this pull request) | yes: predeformation and deformation functors, `H1`–`H4`, `RS`, the tangent space `F(k[ε])` and the differential of a natural transformation | the pull request's one change to this folder; no section changed since `9b33c79` |

- Diff since `9b33c79`: `STATUS.md` (36 lines) and `PROGRESS.md` (7 lines), both generated and both identical to main's; no README line and no Lean line changed. Against the merge base the folder differs by one README line (M2.5).
- The new status text read against the README: M0.4's Checks (zero lattice, plane, rank four with index `d²`), M0.15 and the range M0.16–M0.28 (the README's last section of Layer M0 is M0.28) agree with it. It describes a later Tau Ceti commit than the pin, which is what a generated status does; the README carries no claim about it.
- Cross-roadmap citations resolved: 1 (SchemeAndStackFoundations §§4.2–4.4, 4.6 headings and the text of §4.3 read on main).
- Automatic checks: all pass at `7a67de5` (one note about `import Mathlib`, not a remark). Dependency check output: `depcheck: 29 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PELModuli/Suggested.lean` gives three warnings, all `declaration uses sorry` (lines 62, 70, 80). The file is unchanged; the four elaborated signatures were compared with the README again and no binder is lost.
- Seeded sample: the six targets lie outside the changed passages; the README flags no locator as unverified; the changed lines carry no source locator.
- Record: no layer, heading or Lean declaration removed, added or retitled against the merge base. Changes of the pull request outside this folder all lie in the roadmap folders the pull request owns; none elsewhere.
- Overlaps: no id cited here is dropped by an open pull request, and this pull request drops none of this roadmap. One other open pull request changes this roadmap and merges cleanly with this one. Description: "PELModuli M2.5 (adds SchemeAndStackFoundations §4.3)" and "PELModuli and ShimuraVarieties are changed in these lines only" are exact for this folder at this head.

Overlap check: read AbelianSchemesAndArithmeticModuli, IgusaVarietiesAndTorsionConcentration, ShimuraCompactifications (on main; the open list repeats them); the changed text adds no object, and the deformation functors M2.5 cites have one owner, SchemeAndStackFoundations on main; nothing shared.

Source independence: changed passages only; 2 passages compared (the generated status and progress texts, which carry no source locator and cite only library declarations), none shared with a source; largest share Lan's thesis (Kottwitz next), not recounted; contents not compared, since the diff adds, removes or reorders no layer.

Research link: M2's representability and deformation theory of PEL moduli problems are those of Kottwitz (1992, §5) and Lan (2008/2013, Ch. 1–2), the integral models on which current work on unitary and Siegel Shimura varieties is built. Rests on the README's summary and References.

## Not verifiable

- None. The changed lines have no source locator, and the seeded targets lie outside the changed passages, so no source text was needed.

## Source issues

- none

## For the human reviewers

- **Licence (text not changed by this pull request).** README References, line 4295: the link for Kottwitz, J. Amer. Math. Soc. 5 (1992), points to a copy in another mathematician's course-reference folder on an IMJ-PRG host, neither the publisher's page nor the author's.
