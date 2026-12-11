# Review of CapacityAndFinePotentialTheory (pull request #5419 at 432fa4e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `1630cd8`: the Scope bullet on RieszPotentialTheory now reads "for `0 < α < 2`, the maximum and domination principles" in place of "the Robin-case maximum principles". The new wording was checked against RieszPotentialTheory at this head (its Layer 4, Scope and supplier contracts) and the range `α < 2` was recomputed on an instance; it is correct, the earlier format note about the undefined term is repaired, and there is no finding, so the folder is accepted. Two small corrections and one format note remain, all in text this pull request did not write and none blocking; two facts are left for the human reviewers.

## C01 — Untouched text: most results carry a chapter or no locator (`README.md`, Layers 1–12)

A reader cannot check most statements against a source in minutes: the routes cite chapters only (for example "The route follows Armitage–Gardiner, Chapter 5" in §5.1, line 603, and "Chapters 6 and 7" in Layer 6, line 760), and §1.1 names no source at its statements. This pull request did not write these lines; a later pull request would give each statement its theorem number.

## C02 — Untouched text: a Check of §3.2 carries a Lean name (`README.md`, line 393)

The first Check of §3.2 reads "`cap(B̄(0, r)) = (n − 2)σ_{n−1}r^{n−2}` (`greenCapacity_closedBall`)". A Check is prose and names no Lean counterpart, and the theorem it names computes one value, so as a target it is a normalisation test. If it is kept as the test that pins `−ΔΦ = δ₀` with no further factor, its docstring could say so, and the name would move from the Check to a bullet of §3.2.

## N01 — Untouched text: pull-request numbers, links and a library revision stand in the text

Twelve places cite "PR 3027", "PR 3343" or a pull-request link (lines 53, 105, 284, 1576, 1586, 1614, 1623, 1625, 1629, 1752, 1761, 1773), and six say "from revision `f98bd9c3c20` on" (lines 425, 444, 816, 833, 1638, 1740). A reader a year from now can use neither: cite the roadmap and its section, and state the Tau Ceti contract by declaration and file alone.

## Previous findings

The previous review, of `1630cd8`, had no finding (no R01). Its four remarks at this head:

- C01 (chapter locators) — not repaired: line 603 still reads "The route follows Armitage–Gardiner, Chapter 5"; untouched text, C01 above.
- C02 (the Lean name in the Check of §3.2) — not repaired: line 393 still reads "(`greenCapacity_closedBall`)"; untouched text, C02 above.
- N01 ("Robin-case" undefined here) — repaired: line 1634 now reads "and, for `0 < α < 2`, the maximum and domination principles"; the term no longer occurs in this README, and the repair introduced no problem.
- N02 (pull-request numbers and a library revision) — not repaired; untouched text, N01 above.

## Citations of other roadmaps in the changed section

The changed section is "Scope and ownership"; it has no `*Needs:*` line and cites RieszPotentialTheory as a consumer, not as a supplier. That roadmap is a folder of this pull request and was read at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | RieszPotentialTheory, Layer 4 (`0 < α < 2`: maximum and domination principles) | yes | yes | Layer 4 opens "`n ≥ 2` and `0 < α < 2`"; §4.1 first maximum principle, §4.2 domination principle and second maximum principle; its Scope uses the same words |
| Scope and ownership | RieszPotentialTheory, Layers 1–3 (`0 < α < n`, with `α = 2`) | yes | yes | its Scope: Layers 1–3 for every `α`, the case `α = 2` a specialization; `α = 2` owned here |
| Scope and ownership | RieszPotentialTheory consuming §1.1 here | yes | yes | its §§4.1, 4.2 `*Needs:*` and its supplier contracts cite §1.1 only (`IsSuperharmonicOn`, `IsSubharmonicOn`, the minimum principle) |
| Scope and ownership | RieszPotentialTheory comparing §§3.1–3.3, 5.1, 8.2 here | yes | yes | Checks of its §§2.1, 2.2 (§3.1), §3.1 (§3.2), §3.2 (§§3.3, 8.2), §1.2 and Conventions (§8.2); route of its §4.2 and its Scope (§5.1); no other section of this roadmap is cited |

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed bullet: "for `0 < α < 2`, the maximum and domination principles" owned by RieszPotentialTheory | the restriction tested at `α = 3`, `n = 5`, `μ` uniform on `S(0, 1)`; the case `α = 2`, `n ≥ 3` | `U^μ₃` on the sphere: `∫(1+t)/2 dt ÷ ∫(1−t²) dt = 1 ÷ 4/3 = 3/4`; at the centre `1 > 3/4`: principle fails for `α > 2`. `α = 2`: §5.1 here | range `α < 2` is the right one; `α = 2` stays here | none |
| Changed bullet against the Riesz Layer 4 it describes | `n = 1`; `n = 2`; `n ≥ 3` | Riesz Layer 4: `n ≥ 2`, `0 < α < 2`; this roadmap's standing `n ≥ 2`; `n = 2` gives `0 < α < 2 = n`, no `α = 2`; `n ≥ 3` excludes only `α = 2` | bullet agrees with both Scopes | none |
| Changed bullet: "consumes §1.1, and compares §§3.1–3.3, 5.1 and 8.2" (re-wrapped, same words) | every citation of this roadmap in the Riesz README at this head | sections cited: 1.1 (six times), 3.1, 3.2, 3.3, 5.1, 8.2; none else | list complete and exact | none |

The rows of the untouched statements stand as in the previous review, of `1630cd8`.

- Source locators checked against the text: 0; the changed passage carries none, the README flags none as unverified, and no sampled section lies in or is affected by the change.
- Library declarations opened at the pin: 0; the change adds or alters no library claim.
- Cross-roadmap citations resolved: 4, in the table above, all at this head (RieszPotentialTheory: Summary, Conventions, Layer 4, Downstream consumers, Scope, supplier contracts).
- Elaboration: `Suggested.lean` is unchanged from the merge base and elaborates with 40 `sorry` warnings and nothing else. No declaration was added or changed, so the signature comparison and the one-tactic probe of the earlier reviews stand.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the two roadmap folders of the pull request.
- Record: against the merge base the folder's change is 5 inserted lines in "Scope and ownership"; the 12 layers, their headings and items are unchanged.
- Automatic checks: one failed, on form (pull-request numbers in the README, all in untouched text; N01). A bare `import Mathlib` is noted and is not a remark.
- Description against this head: "It is the general-order companion of CapacityAndFinePotentialTheory, which owns the case `α = 2`; this PR adds the matching Scope bullet there" holds, and its Layer 4 line ("Robin case `α < 2`") agrees with the bullet's range; the two open suppliers of the untouched text are named in its dependency block. No sentence is contradicted and no change is left out.

Overlap check: read RieszPotentialTheory, NewtonianPotentialAndKelvinTransform, PDE, ComplexHessianEquations; one object shared: the theory of the kernel `|x − y|^{2−n}` on `ℝⁿ`, `n ≥ 3` (energy, capacity, equilibrium measures, domination), owner CapacityAndFinePotentialTheory; RieszPotentialTheory's Scope says so, has Layers 1–3 at `α = 2` only as a specialization in another normalization, and restricts Layer 4 to `α < 2`. Two other open pull requests change this README: the one marking core roadmaps merges cleanly with this head; the one adding CoulombAndRieszGases conflicts in this bullet's neighbourhood, and the order is stated on both sides (it is the follow-up that builds on this pull request and carries its commit), so it is rebased after this one merges.

Source independence: changed passages only; 1 passage compared with 0 sources (the bullet cites none and was compared with the sibling README's Scope it describes: the shared words are the eight of "for `0 < α < 2`, the maximum and domination principles", the author's own in both files); largest share Armitage–Gardiner, the plurality of the 18 chapter locators, not read (paywalled); the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Classical potential theory of Wiener (1924), Frostman (1935), Keldysh (1941), Martin (1941) and Choquet (1953–54), used in elliptic PDE by Littman–Stampacchia–Weinberger (1963), Stampacchia (1965), Hedberg (1972) and Grüter–Widman (1982); its general-order companion follows Landkof (1972). Rests on the README's references.

## Not verifiable

- Landkof, *Foundations of Modern Potential Theory* (Springer, paywalled): not read; the attribution "(Landkof)" in the bullet rests on RieszPotentialTheory's reference list.
- The source locators of the untouched layers were not read again: no sampled section lies in or is affected by the change.

## Source issues

- none

## For the human reviewers

- Untouched text of `TauCetiRoadmap/CapacityAndFinePotentialTheory/README.md` cites PDE §3.2a, §3.4a and ComplexComparisonPartII C7.7 (lines 89, 212, 285 and others), which exist only at the head of open pull request #3027, not on main.
- Not tested: Armitage–Gardiner, the source with the largest share of the locators, was not read (paywalled); wording and arrangement of the untouched layers were not compared with its text. The change itself cites no source.
