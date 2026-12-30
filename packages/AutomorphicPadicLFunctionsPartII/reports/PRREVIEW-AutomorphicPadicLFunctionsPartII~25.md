# Review of AutomorphicPadicLFunctionsPartII (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 42 lines changed in the folder since `5ec944d`. All of them are in `PROGRESS.md` and `STATUS.md`, the progress record that the merge of `main` brought in; `README.md` and `Suggested.lean` are unchanged, and the pull request's own change of the folder is still the 24 lines of the README around §5.9. The supplier sections §5.9 cites state what it uses at this head, the description's entry for this roadmap agrees with the files, and the checks and the elaboration pass. There is no finding and no small correction; three format notes, none blocking. Nothing is left for a human to decide.

## N01 — Repeated entries in two Dependencies lines

The Layer 8 Dependencies (line 1262) list Mathlib `AbstractMeasure.dirac` twice and PadicMeasuresIwasawaAlgebras as three items (§1.2, §2.1, §3.1). The Layer 5 Dependencies (line 874) list both "GlobalNumberFields Layers 9–10" and "GlobalNumberFields Layers 2, 7 and 9". Each could be one entry.

## N02 — Untouched text: two locator slips in README §6.1 (line 884) and §7.3 (line 1057)

§7.3 cites "(5.5.9)–(5.5.11), pp.71–72"; all three equations are on printed p. 72. §6.1 cites "Propositions 5.4–5.6"; 5.5 is a Lemma: "Proposition 5.4, Lemma 5.5 and Proposition 5.6" would be exact. The pull request does not change these lines; this is for a separate pull request.

## N03 — The list of PeriodsAndSpecialValues sections in §5.9 carries no section sign

The *Needs:* line of §5.9 (line 865) and the Layer 5 Dependencies (line 874) write "PeriodsAndSpecialValues PS.0.4, PS.1.3 and PS.1.9". The three citations resolve today, and the prefix keeps them apart from this roadmap's own numbers; the house form for a list is `PeriodsAndSpecialValues §§PS.0.4, PS.1.3 and PS.1.9`, which a reader and the tools read the same way whatever is added later.

## Previous findings

The previous review (this pull request at `5ec944d`) had no finding and no small correction. Its remarks against this head:

- N01 (repeated Dependencies entries) — not repaired: lines 874 and 1262 unchanged. Carried as N01.
- N02 (two locator slips) — not repaired: lines 884 and 1057 unchanged. Carried as N02, in text the pull request does not change.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §3.4 residue of K⁰ at s = d, as the changed progress text cites it | ν = 0, w ∈ Λ*; polar integration on ℝ^(2d) | Sphere area 2π^d/Γ(d); ∫ r^(2d−1−2s) dr = 1/(2s−2d); residue π^d/(Γ(d)·vol Λ). `Suggested.lean` line 91 has π^d/(Γ(d)·∏h·covol) | Agree; none |
| §3.4 value K⁰(0), cited by the same text, against the functional equation | z ∈ Λ and z ∉ Λ | Residue of M⁰(Λ*; w, z; u) at u = d is 1/vol Λ* = vol Λ; in s = d − u it is −vol Λ; times e(⟨w,z⟩)/vol Λ gives −δ_(z∈Λ) e(⟨w,z⟩) | Agrees with the Epstein value −1 at w = z = 0; none |
| §5.9 (line 854): 0 is critical for Res_(L/ℚ)M(χ), against PS.1.9 and PS.1.3 at this head | α=4, β=0; α=1, β=0; the excluded α=0, β=1 | Types (−4,0): m∈{−3,…,0}, contains 0. Types (−1,0): m=0 only. Types (0,1): 0<m≤1 gives m=1, excludes 0; Conventions require α≥1 | Holds; hypothesis α≥1 needed and present; none |

The rows for the statements this round does not touch stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.9 | PeriodsAndSpecialValues PS.1.9 | yes, at this head | yes | text identical to `5ec944d`; Hodge types (μ(σ), μ(c∘σ)) and the Check with types (−4,0), (0,−4) |
| §5.9 | PeriodsAndSpecialValues PS.1.3 | yes | yes | since `5ec944d` only its own citations of AutomorphicLFunctionsAndLocalFactors were narrowed to sections; the criterion p<m≤q is unchanged |
| §5.9 | PeriodsAndSpecialValues PS.0.4 | yes | yes | text identical to `5ec944d` |
| §8.3 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on main | yes | text identical to `5ec944d` |

- Change since `5ec944d`: 42 lines, all in `PROGRESS.md` (9 added) and `STATUS.md` (17 added, 16 removed); both files are identical to `main`'s at this head, so they are not the pull request's text. `README.md` and `Suggested.lean`: 0 lines. The pull request's own change of the folder against the merge base `47be388` is 24 lines of `README.md` in 9 hunks; 0 occurrences of a gap token or a "must provide" contract in the README.
- Title and description against this head: the entry "AutomorphicPadicLFunctionsPartII and PeriodsAndSpecialValues" agrees with lines 13, 852–865 and the supplier contract; the closing count was recounted: 107 files changed against `main`, 91 READMEs, 15 `Suggested.lean` files and the one classification file; nothing changed outside roadmap folders besides that file. No section, headline or Lean declaration of this folder is removed, and no supplier is added or dropped.
- Record against the merge base: 9 layers, none removed, retitled or added.
- Seeded sample: no sampled target lies in a changed passage (the README did not change).
- Dependency check output: `depcheck: 168 roadmaps, 1173 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Section check output: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` with `lake env lean`: only the two `sorry` warnings (lines 67 and 91). Automatic checks: all passed. `metadata.toml`: `math.NT`, `core = true`.
- Overlaps: one other open pull request changes this roadmap and merges cleanly with this one; no cited id is dropped; the ids two pull requests both add are in AdicSpacesPartII and ReductiveGroups, which this roadmap does not cite.

Overlap check: read ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues, BeilinsonFlach; nothing shared. The first two consume this roadmap and BeilinsonFlach is disjoint; Hecke motives of algebraic Hecke characters are owned by PeriodsAndSpecialValues §PS.1.9 alone and cited here.

Filed text: none found.

Source independence: changed passages only; the changed passages are the generated progress record, which cites no source, so 0 passages were set beside a source; largest share KS-v4, 56 of 59 parenthesised source locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the main theorems of Kings–Sprang (arXiv v4, 2024; Annals of Mathematics 2025): integrality of critical Hecke L-values (Theorem 4.10) and their p-adic interpolation for p-ordinary CM types (Theorem 5.27). Rests on the README's references and on KS-v4 as read in an earlier review.

Scope: mainstream mathematics — number theory; headline targets are Kings–Sprang, Annals of Mathematics 202 (2025), 1–109 (journal reference read on the arXiv record); Katz's measure as in Hida–Tilouine, Ann. Sci. ENS 26 (1993) uses them; no cited author matches the pull request's author; builds on Mathlib's CM fields and measures.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the fingerprint report could not be made (the check failed or ran out of time), so the kinds the pull request's record gives for this folder's units, among them `strengthened` or `editorial` for §5.9, were not checked.
- The description's counts of sections and of fingerprint kinds for the whole pull request, and its entries for the other folders, were not checked; the title, the entry on this folder and the closing file count were.
- The progress record's links to library declarations (`PROGRESS.md`, `STATUS.md`) were not opened at the pin: the files are `main`'s and generated.
- The Hida–Tilouine venue is taken from the README's reference entry; its Numdam page was not opened this round.

## Source issues

- none

## For the human reviewers

- none
