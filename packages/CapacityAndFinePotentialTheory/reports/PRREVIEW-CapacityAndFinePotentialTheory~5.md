# Review of CapacityAndFinePotentialTheory (pull request #5420 at 27a7651)

**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `90c5486`: the "Scope and ownership" bullet on RieszPotentialTheory now says "for `0 < α < 2`, the maximum and domination principles" in place of "the Robin-case maximum principles". The new wording was checked against RieszPotentialTheory at this head (Conventions, Layer 4, Scope, supplier contracts) and is exact; it repairs the earlier format note and introduces no problem, so the folder is accepted with no finding. There are three small corrections and one format note, none blocking; three of the four concern untouched text. Two facts are left for the human reviewers.

## C01 — The description's "please review only the second commit" no longer matches the branch

A reader who follows the description reviews one commit of four and misses the two repair commits. The description says the pull request "also contains its commit, so please review only the second commit"; this head has four commits over `main`: the RieszPotentialTheory commit, the CoulombAndRieszGases commit, and one repair commit for each. The repair of RieszPotentialTheory is what changes this folder (the bullet above). Text that would be right: "it also contains that pull request's commits (the first and the fourth); please review the second and third".

## C02 — Untouched text: most results carry a chapter or no locator (`README.md`, Layers 1–12)

A reader cannot check most statements against a source in minutes: the routes cite chapters only (for example "The route follows Armitage–Gardiner, Chapter 5" in §5.1, line 603, and "Adams–Hedberg, Chapter 2" in §8.2, line 996), §1.1 names no source at its statements, and §12.3 (lines 1519 and 1526) cites Gilbarg–Serrin and Miller without a theorem number. This pull request did not write these lines; a later one would give each statement its theorem number.

## C03 — Untouched text: a Check of §3.2 carries a Lean name (`README.md`, line 393)

The first Check of §3.2 reads "`cap(B̄(0, r)) = (n − 2)σ_{n−1}r^{n−2}` (`greenCapacity_closedBall`)". A Check is prose and names no Lean counterpart, and the theorem it names computes one value, so as a target it is a normalisation test. If it is kept as the test that pins `−ΔΦ = δ₀` with no further factor, its docstring could say so, and the name would move from the Check to a bullet of §3.2.

## N01 — Untouched text: pull-request numbers, links and a library revision stand in the text

Twelve places cite "PR 3027", "PR 3343" or a pull-request link (lines 53, 105, 284, 1576, 1586, 1614, 1623, 1625, 1629, 1756, 1765, 1777), and six say "from revision `f98bd9c3c20` on" (lines 425, 444, 816, 833, 1642, 1744). A reader a year from now can use neither: cite the roadmap and its section, and state the Tau Ceti contract by declaration and file alone.

## Previous findings

The previous review (at `90c5486`) had no finding (no R-numbered remark). Its four remarks:

- C01 (chapter locators) — not repaired: "The route follows Armitage–Gardiner, Chapter 5" (line 603); untouched text, C02 above.
- C02 (the Lean name in the Check of §3.2) — not repaired: line 393 still reads "(`greenCapacity_closedBall`)"; untouched text, C03 above.
- N01 ("Robin-case" undefined here) — repaired: "energy, capacity, equilibrium measures and, for `0 < α < 2`, the maximum and domination principles" (lines 1634–1635). The repair introduces no new problem.
- N02 (pull-request numbers and a library revision) — not repaired: "added by [PR 3027]" (line 1756); untouched text, N01 above.

## Citations of other roadmaps in the changed section

The changed section is "Scope and ownership"; it has no `*Needs:*` line and names RieszPotentialTheory as a consumer, not a supplier. That roadmap is a folder of this pull request and was read at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | RieszPotentialTheory: energy, capacity, equilibrium measures for `0 < α < n` (Layers 1–3) | yes | yes | its Conventions: Layers 1–3 for `n ≥ 1`, all `0 < α < n`; its Scope lists the same objects, "except where `α = 2`" |
| Scope and ownership | RieszPotentialTheory: maximum and domination principles for `0 < α < 2` (Layer 4) | yes | yes | Layer 4 header: `n ≥ 2`, `0 < α < 2`; §4.1 first maximum principle, §4.2 domination and second maximum principle; its Scope uses the same words |
| Scope and ownership | RieszPotentialTheory consuming §1.1 here | yes | yes | `*Needs:*` of its §§4.1, 4.2 and its supplier contracts: §1.1 only (`IsSuperharmonicOn`, `IsSubharmonicOn`, minimum principle) |
| Scope and ownership | RieszPotentialTheory comparing §§3.1–3.3, 5.1, 8.2 here | yes | yes | its supplier contracts: "For comparison": §5.1; "For Checks": §§3.1, 3.2, 3.3, 8.2 |

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Riesz bullet: "for `0 < α < 2`, the maximum and domination principles" | `n = 5`, `μ` uniform on `S(0,1)`: `α = 3` (outside range), `α = 2` (boundary) | `α = 3`: `U(0) = 1`, on `S`: `(1/2)∫(1+t)dt / (4/3) = 3/4 < 1`, principle fails. `α = 2`: on `S`: `(8√2/3)/(2√2)/(4/3) = 1 = U(0)` | range `α < 2` (with `α = 2` owned here) is the right one | none |
| Riesz bullet: "domination principles" owned there, against §5.1's domination principle here | `α = 2`, `n ≥ 3`, `Ω = ℝⁿ`; `0 < α < 2` | here: `v ≥ 0` superharmonic, `μ` of finite energy, kernel `Φ`; there: α-superharmonic `f`, `U^μ_α < ∞` μ-a.e., `hα2 : α < 2` in its Lean signature | disjoint ranges, one owner each | none |
| Riesz bullet: "`0 < α < n`, `α ≠ 2`, energy, capacity, equilibrium measures" (unchanged clause, reread) | `n = 1`, `n = 2`, `n ≥ 3` | there Layers 1–3: `n ≥ 1`; `α = 2 < n` only for `n ≥ 3`, where bare `C₂(B̄(0,r)) = r^{n−2}` against `(n−2)σ_{n−1}r^{n−2}` here | agrees with both Scopes | none |
| Last Scope bullet (untouched, cited by the change): "Riesz potential theory of order `α ≠ 2` (`α`-superharmonic functions)" outside this roadmap | against the reworded bullet | reworded bullet gives `α ≠ 2` to RieszPotentialTheory, whose §4.2 defines α-superharmonic functions for `0 < α < 2` | consistent | none |

The rows for the untouched statements stand as in the previous review, of `90c5486`.

- Source locators checked against the text: 0; the changed passage carries none, and no section of the seeded sample (§§1.2, 1.3, 2.1, 2.2, 4.1, 4.4, 5.2, 8.1, 8.2, 9.1, 10.2, 10.3, 11.1, 12.2, 12.3) lies in or is affected by the change.
- Library declarations opened at the pin: 0 new; the change alters no library claim.
- Cross-roadmap citations resolved: 4, in the table above, all at this head; the CoulombAndRieszGases bullet (unchanged) was reread against that README's `*Needs:*` lines (§1.1 in its §§1.1, 1.5, 1.6; §5.1 in its §1.2) and still holds.
- Elaboration: `Suggested.lean` is unchanged since `90c5486` and since the merge base; it elaborates with 40 `sorry` warnings and nothing else. No declaration was added or changed, so the signature comparison and the one-tactic probe of the earlier reviews stand.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the eight roadmap folders named as its own.
- Record: the README at the merge base and at this head have the same 12 layers, headings and items; the folder's change against the base is 9 inserted lines in "Scope and ownership".
- Automatic checks: one failed, on form (pull-request numbers in the README, all in untouched text; N01). A bare `import Mathlib` is noted and is not a remark.
- Description against this head: C01; its line on this folder ("Scope bullets for what CoulombAndRieszGases consumes") still holds, and the RieszPotentialTheory bullet comes with that roadmap's commits, which the description says the pull request contains.

Overlap check: read RieszPotentialTheory, NewtonianPotentialAndKelvinTransform, PDE, ComplexHessianEquations; one object shared: the theory of the kernel `|x − y|^{2−n}` on `ℝⁿ`, `n ≥ 3` (energy, capacity, equilibrium measures, domination principle), owner CapacityAndFinePotentialTheory; RieszPotentialTheory's Scope says so, has Layers 1–3 at `α = 2` only as a specialization in another normalization, and restricts Layer 4 to `α < 2`.

Source independence: changed passages only; 1 passage compared with 0 sources (the reworded bullet cites none and was compared with RieszPotentialTheory's Scope, which it describes: a list of standard names, no sentence shared); largest share Armitage–Gardiner, the plurality of the chapter locators, not read (paywalled); the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Classical potential theory of Wiener (1924), Frostman (1935), Keldysh (1941), Martin (1941) and Choquet (1953–54), used in elliptic PDE by Littman–Stampacchia–Weinberger (1963), Stampacchia (1965), Hedberg (1972) and Grüter–Widman (1982); now consumed by roadmaps after Landkof (1972) and Serfaty (2024). Rests on the README's references.

## Not verifiable

- Landkof, *Foundations of Modern Potential Theory* (Springer, paywalled): not read; the attribution "(Landkof)" in the bullet and the theorem numbers RieszPotentialTheory gives for its Layer 4 rest on that roadmap's own text.
- The source locators of the untouched layers were not read again: no sampled section lies in or is affected by the change.
- The head of pull request #5419 was not available to read; what it does to this README was not compared line by line (see the last section).

## Source issues

- none

## For the human reviewers

- Untouched text of `TauCetiRoadmap/CapacityAndFinePotentialTheory/README.md` cites PDE §3.2a, §3.4a and ComplexComparisonPartII C7.7 (lines 89, 212, 285 and others), which exist only at the head of open pull request #3027, not on main.
- Not tested: Armitage–Gardiner, the source with the largest share of the locators, was not read (paywalled); wording and arrangement of the untouched layers were not compared with its text. The change itself cites no source.
- Pull requests #5419 and #5420 conflict in `TauCetiRoadmap/CapacityAndFinePotentialTheory/README.md` (adjacent Scope bullets). The description states the order (#5419 first, whose commits this branch contains); #5420 is then rebased.
