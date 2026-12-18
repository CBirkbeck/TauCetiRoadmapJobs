# Review of GeneralEllipticBoundaryProblems (pull request #7134 at 78f175a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `5cf9e1b`. The change deletes one bullet of `## Scope and ownership`, which gave the explicit point loads on the elastic half-space to HalfSpaceElasticityAndHertzContact, a roadmap that is neither on main nor in any open pull request; no statement, citation, `*Needs:*` line or Lean declaration changes, and nothing left in the folder refers to the deleted bullet. Accepted, with no finding and no small correction; two format notes on untouched text, carried over from the previous review, do not block. Nothing new is left for a human to decide beyond the standing note that the Agmon–Douglis–Nirenberg papers could not be read.

## N01 — Untouched text: two sentences of `README.md` (§5.3's route and the PseudoholomorphicCurveAnalysis contract) say what Tau Ceti proves "after the pin"

Lines 703 and 1435 read "The pinned Tau Ceti does not state this …; Tau Ceti proves it after the pin". The second half dates the text and becomes wrong at the next change of pin; the first half alone would do. This pull request did not write it; it is for a separate change.

## N02 — Untouched text: docstrings of `Suggested.lean` still point at "§1.1's Checks", "§5.3's Checks" and "§6.1's Checks"

The README names the Bitsadze, disc-kernel and parameter-ellipticity statements in the items of §1.1, §5.3 and §6.1, not in their Checks (module docstring lines 36–38 and the docstrings at lines 197–312). Pointing at the items would let a reader match each statement to its sentence. For a separate change.

## Previous findings

The previous review (of an earlier pull request, at `972f774`) had no finding. Its two format notes stand in untouched text and are N01 and N02 above. Its question on Wloka–Rowley–Lawruk, Chapters 9 and 11 (§5.1, line 587), concerns untouched text and is not asked again here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Deleted bullet: HalfSpaceElasticityAndHertzContact "owns the explicit point loads" | search of main, the open heads, the merge order, this head | name occurs only in the two READMEs on main that this pull request edits; no folder, no open pull request, no merge-order line | ownership was given to a roadmap that does not exist; deletion right | none |
| Deleted bullet: "Layer 2's half-space kernels are the general Poisson kernels and do not restate them" | search of this README for point loads, Kelvin, Boussinesq, Mindlin | 0 hits at the head; Layer 2 (§§2.1–2.2) states only general `K_{jh}` | nothing in the folder depended on the bullet | none |
| §2.2 Check (cited by the deleted bullet): Dirichlet kernel `P = 2t/(ω_d|x|^d)`, `∫ P = 1` | `d = 2`, `d = 3` | `d = 2`: `t/(π(x² + t²))`, integral `1`; `d = 3`: `(t/2π)·2π·∫ r dr/(r² + t²)^{3/2} = t·(1/t) = 1` | true | none |
| §2.2 Check: `−∂_t(2Φ) = P`; degrees `κ` | `d ≥ 3`, `d = 2` | `∂_tΦ = −t|x|^{−d}/ω_d`, so `−2∂_tΦ = 2t/(ω_d|x|^d)`; `d = 2`: `−2∂_t(−log|x|/2π) = t/(π|x|²)`; `κ = 0 − d + 1`, `1 − d + 1` | true | none |
| §2.1 Check: `K̂ = e^{−|ξ′|t}` (Dirichlet), `e^{−|ξ′|t}/|ξ′|` (Neumann) | scaling `(t/ρ, ρξ′)`; `−∂_t` at `t = 0` | exponent invariant; factors `ρ⁰`, `ρ^{−1}`; `−∂_t(e^{−|ξ′|t}/|ξ′|)` at `0` is `1` | true | none |
| Remaining Scope bullet on BoundaryIntegralEquationsAndBoundaryElements ("half-space Poisson kernels of Layer 2") | read beside Layer 2 after the deletion | still refers to §2.2's kernels, which stand | consistent | none |

- The diff: 3 lines deleted from `## Scope and ownership`, none added; no heading, layer, item, `*Needs:*` line or Lean declaration removed or changed; the 11 layers of the README at the merge base all stand with their titles.
- Supplier citations of changed sections: the change adds or alters no `*Needs:*` clause and no citation of another roadmap, so there is no row for the table `| section | cites | found | states what is used? | note |`.
- Seeded sample: none of the sampled targets (§§1.1–11.1) lies in or is affected by the changed passage; they were not checked again. Source locators checked against texts this round: 0.
- Dependency check: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. The other nine folders the pull request changes are its own; nothing else changes outside the folder.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and no error; 20 theorems and 22 `#check` lines, unchanged from the merge base (the file is not in the diff).
- Pull request's text: the row "the neighbour bullet on HalfSpaceElasticityAndHertzContact is removed" and the sentences "none was a supplier, a *Needs:* entry or a Lean declaration" and "No Lean file changes" agree with the head for this folder; the description's remark that this folder fails a form check on a section comment "in the same way before this change" is right (the comment above the `#check` block, untouched).

Overlap check: read EllipticSystemsAndElasticity (its Scope at this head, and its change in this pull request, which removes the same roadmap's name), EllipticProblemsOnNonsmoothDomains (its Scope and its citations of §§1.1, 1.2, 3.2, 4.2, 5.1, 5.2, 8.1, 8.2, 11.1, 11.2, all of which stand), PDE; nothing shared. The other open pull request that changes this roadmap, the one marking the core roadmaps, merges cleanly with this head.

Source independence: changed passages only; the diff adds no passage, so 0 passages compared with 0 sources; largest share Agmon–Douglis–Nirenberg 1964 with the 1959 paper, 15 of about 45 locators, contents not readable; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 1–5 are the estimates and Fredholm theory of Agmon–Douglis–Nirenberg (1959, 1964); Layer 6 is Agmon (1962) and Agranovich–Vishik (1964), the input to analytic semigroups; §9.2 is Cattabriga (1961), used in Navier–Stokes theory (Galdi 2011). Rests on the README's sources.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Agmon–Douglis–Nirenberg, Comm. Pure Appl. Math. 12 (1959) and 17 (1964); Agmon, same journal 15 (1962); Agranovich–Vishik, Russian Math. Surveys 19 (1964); all four venues verified in Crossref's records.

## Not verifiable

- Agmon–Douglis–Nirenberg 1959 and 1964, Agmon 1962: behind the publisher's paywall; not needed for the change, which touches no passage that cites them.

Automatic checks set aside as false positives: the section comment above the block of `#check` lines in `Suggested.lean` was read as a header with no declaration under it, though the lines under it pin library declarations; and the edits to the nine other roadmap folders of this pull request were read as changes outside the folder, though they are the pull request's own folders, each with its own review.

## Source issues

- none

## For the human reviewers

- **Not tested.** The two Agmon–Douglis–Nirenberg papers carry 15 of about 45 locators of `README.md` and could not be read; the change touches none of those passages, and wording and arrangement were not compared with them.
