# Review of Polylogarithms (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `6dc83a9` (0 lines), so this round read the pull request's title and description against the head. Every sentence they make about this folder holds: against `main` the folder differs by §3.9, one consumer sentence and one scope sentence; ZagierConjecturePolylogarithms still carries its token for §3.9, and the pull request that edits that README is still open. The counts the title and the opening bullets give (45 declarations, 35 units in 16 suppliers, 8 consumers, 24 README files and eight Lean files) agree with the head. There are no findings and no small corrections; two format notes are carried from the previous review, neither blocking, and nothing is left for a human to decide.

## N01 — §3.9's first Check relies on §3.4, which its *Needs:* line does not list

The Check identifies the case `k=1` with genericVectorConfig and `C_m(N)` of §3.4; the *Needs:* line (line 508) lists only Mathlib. "§3.4 (used by the Checks only)" would record the edge.

## N02 — The Mathlib declarations §3.9 introduces are absent from the supplier contracts

`MvPolynomial.funext`, `CochainComplex.isKProjective_of_projective`, `CochainComplex.IsKProjective.Qh_map_bijective`, `CategoryTheory.ProjectiveResolution` and `groupHomology` are not named under "From Mathlib and Tau Ceti" (line 1534). One sentence there would keep that list complete.

## Previous findings

The previous review (at `6dc83a9`) had no finding (no R item) and no small correction. Its format notes:

- N01 — not repaired: the *Needs:* line of §3.9 still lists Mathlib only; repeated above as N01.
- N02 — not repaired: the five Mathlib names are still absent from the supplier contracts; repeated above as N02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.9 decoratedFlagComplex_exact, the statement the description's new-units row and kept-token sentence cite | `𝔽₂`, `N=2`, `k=1` (negative control); `N=5`, `k=2`, equal first lines | 3 nonzero vectors; generic tuples = distinct entries; ranks `1, 3, 3·2=6, 3·2·1=6`, then 0; Euler characteristic `1−3+6−6=−2≠0`; `1+1≤5`, equal lines not direct | infinite field needed, as stated; Checks true | none |
| §3.9 against the contract ZagierConjecturePolylogarithms still declares (its supplier list, line 1128) | the contract's clauses: infinite `F`, `N≥1`, `1≤k≤N`, deletion differential, acyclicity, comparison map | §3.9: same quantifiers; exact in every degree; equivariant comparison map, unique up to equivariant chain homotopy | §3.9 states what the token asks for | none |
| Description: "35 new units in 16 supplier roadmaps" | the New-units table | `1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1=35` units, 16 rows | agrees | none |
| Description: "45 gap declarations become ordinary citations" and the title's 45 | the bullet's own split | `25+2+1+17=45` | agrees | none |
| Description: "README files (24) and eight Lean files"; "Citations in 8 consumer roadmaps" | files changed from the merge base `72435ad` to the head | 24 `README.md`, 8 `Suggested.lean`, 32 files in 24 folders, no other file; `24−16=8` | agrees | none |
| Description: "These 13 stay declared"; "seven keep their token here" | the table under "Declarations that are not closed"; the eight-declarations bullet | 13 rows, one `trilog-specialization-closure` on Polylogarithms (1 occurrence at this head in ZagierConjecturePolylogarithms); `4+2+1=7` | agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `6dc83a9`.

No section changed since `6dc83a9`, so there is no new supplier citation to tabulate; the table of the previous review stands:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.9 (unchanged) | no other roadmap; Mathlib only | — | — | its consumer sentence names ZagierConjecturePolylogarithms §§4.2–4.4, a downstream use, not a supplier |

- Source locators checked: none new; no passage changed, and no locator of the seeded sample falls in a changed passage.
- Library declarations opened at the pin: none; the change names none.
- Cross-roadmap citations resolved: the consumer sentence and the scope sentence name ZagierConjecturePolylogarithms §§4.2–4.4, read at this head (its README is unchanged by this pull request and carries `gap:decorated-flag-lengths` and `gap:trilog-specialization-closure` in its supplier list for Polylogarithms).
- Pull request text: title and description read at the live head `e68a414`, the part after the quoted cut included for the sentences on this folder ("Polylogarithms, Scope: the list of what the later weight-four roadmap owns now names the maps from the decorated flags of §3.9"; the shared-folders line naming #5417 and #2772). The description names the eighth Lean file, of AnticyclotomicLocalUnits, which the head's last commit changed. #4856 is open and edits `TauCetiRoadmap/ZagierConjecturePolylogarithms/README.md`, not this folder; #4811 merged on 2026-12-11; #5314 is open. All agree with the description.
- Record: against `main` the folder differs by §3.9, one consumer sentence and one scope sentence (27 lines of README: 26 insertions, 1 deletion); no layer, item or heading removed or retitled; `Suggested.lean` unchanged.
- Automatic checks: the worker's checks all passed. Dependency check output: `depcheck: 30 roadmaps, 135 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/Polylogarithms/Suggested.lean` gives 8 `sorry` warnings and nothing else.
- Overlaps: no id this README cites is dropped by an open pull request; #2772 and #5417 change this folder and merge cleanly with it. The shared new id SmoothRepresentationsOfLocalGroups §SR.5.4 is in another folder (the second to merge renumbers its addition and its citations), and the description says so.

Overlap check: read ZagierConjecturePolylogarithms, MotivicEtaleKTheory and BorelRegulators (all on main). Decorated flags with their generic complexes and comparison maps: owner Polylogarithms §3.9, ZagierConjecturePolylogarithms owning only the maps from them. The real regulator and its rational injectivity on `K₃`: owner BorelRegulators §2.3, cited by §2.6. Nothing has two owners.

Source independence: changed passages only; 0 passages compared with 0 sources, since no passage of the folder changed since `6dc83a9`; none shared. Largest share G95, 35 of 189 bracketed citations; arrangement not compared, since no layer is added, removed or reordered.

Research link: §3.9 states the generic decorated-flag complexes that Goncharov–Rudenko (2026, §7.1, Theorem 7.1) map to the Bigrassmannian in their proof of Zagier's conjecture on `ζ_F(4)`; the roadmap's headline is Goncharov's weight-three theorem ([G95]). Rests on the README summary and GR §7.1.

## Not verifiable

- none

Automatic checks set aside as false positives: run by hand on this multi-folder pull request, the check for changes outside the roadmap's folder reports the pull request's 23 other roadmap folders; they are the pull request's own, each with its own review, and nothing else outside the folder changed.

## Source issues

- none

## For the human reviewers

- none
