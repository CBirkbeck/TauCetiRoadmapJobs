# Review of CapacityAndFinePotentialTheory (pull request #5420 at e81d409)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `27a7651`, and this round read the pull request's title and description against this head. They describe the folder's change correctly: four lines in "Scope and ownership", a bullet for what CoulombAndRieszGases owns and consumes, which was checked against that roadmap at this head and is exact. The folder is accepted with no finding; two small corrections and one format note are carried from the previous review, all on text this pull request did not write, none blocking. One fact is left for the human reviewers.

## C01 — Untouched text: most results carry a chapter or no locator (`README.md`, Layers 1–12)

A reader cannot check most statements against a source in minutes: the routes cite chapters only (for example "The route follows Armitage–Gardiner, Chapter 5" in §5.1, line 603), and several sections name no theorem number at their statements. This pull request did not write these lines; a later one would give each statement its theorem number.

## C02 — Untouched text: a Check of §3.2 carries a Lean name (`README.md`, line 393)

The first Check of §3.2 reads "`cap(B̄(0, r)) = (n − 2)σ_{n−1}r^{n−2}` (`greenCapacity_closedBall`)". A Check is prose and names no Lean counterpart, and the theorem it names computes one value. If it is kept as the test that pins `−ΔΦ = δ₀` with no further factor, its docstring could say so, and the name would move from the Check to a bullet of §3.2.

## N01 — Untouched text: pull-request numbers, links and a library revision stand in the text

Twelve places cite "PR 3027", "PR 3343" or a pull-request link (lines 53, 105, 284, 1576, 1586, 1614, 1623, 1625, 1629, 1756, 1765, 1777), and six say "from revision `f98bd9c3c20` on". A reader a year from now can use neither: cite the roadmap and its section, and state the Tau Ceti contract by declaration and file alone.

## Previous findings

The previous review (at `27a7651`) had no finding (no R-numbered remark). Its four remarks:

- C01 (the description's "please review only the second commit") — repaired: the description now reads "Builds on #5419 (RieszPotentialTheory, merged), which it consumes"; RieszPotentialTheory is on main and the sentence is gone.
- C02 (chapter locators) — not repaired: "The route follows Armitage–Gardiner, Chapter 5" (line 603); untouched text, C01 above.
- C03 (the Lean name in the Check of §3.2) — not repaired: line 393 still reads "(`greenCapacity_closedBall`)"; untouched text, C02 above.
- N01 (pull-request numbers and a library revision) — not repaired: "added by [PR 3027]" (line 1756); untouched text, N01 above.

## The title and description against this head

- Title, "Add CoulombAndRieszGases roadmap and its supplier statements": the pull request adds that folder and changes six roadmaps on main, this one among them; correct.
- "**CapacityAndFinePotentialTheory** and **NewtonianPotentialAndKelvinTransform**: Scope bullets for what CoulombAndRieszGases consumes": against main this folder changes by 4 inserted lines, one bullet of "Scope and ownership" (lines 1638–1641); no heading, layer, item or Lean declaration is removed, added or renumbered. Correct and complete for this folder.
- "Builds on #5419 (RieszPotentialTheory, merged)": that roadmap is on main; this folder's bullet on it is main's text now and no part of this change.
- The description names every roadmap folder the pull request changes (seven), and the pull request changes nothing outside them. Its sentences on the other folders were spot-checked at this head (MarkovDiffusionOperators §§9.1, 9.2 and the three declaration names; RandomMatrices §5.4, `ginibreComplex_eigenvalue_density` and the locator (18.2.3); LargeDeviations §1.2; the LogConcaveFunctionalInequalities and NewtonianPotentialAndKelvinTransform bullets) and hold; each folder has its own review.

## Citations of other roadmaps in the changed section

The changed section is "Scope and ownership"; it has no `*Needs:*` line and names CoulombAndRieszGases, a folder of this pull request, as a consumer, not a supplier.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | CoulombAndRieszGases owns the equilibrium problem with an external field, kernels `|x|^{−s}/s` and `−log|x|`, `−2 < s < d` | yes | yes | its §1.2: "This roadmap **owns** the equilibrium problem with an external field in the whole range `−2 < s < d`"; kernel in its Conventions |
| Scope and ownership | CoulombAndRieszGases consuming §1.1 here (superharmonic functions, means, minimum principle) | yes | yes | its `*Needs:*` of §§1.1, 1.5, 1.6 and its supplier contracts: `IsSuperharmonicOn` and the minimum principle, on unbounded open sets too; §1.1 here states the principle with the condition at infinity, `n ≥ 2` |
| Scope and ownership | CoulombAndRieszGases consuming §5.1 here (domination principle) | yes | yes | its §1.2 non-existence, `s = d − 2` with `0 < s`, so `d ≥ 3`, where `ℝ^d` is Greenian and `G = Φ`; §5.1 here covers it |

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.1 domination principle, as the new bullet says CoulombAndRieszGases consumes it | `n = 3`, `Ω = ℝ³`, `μ` uniform probability on `S(0,1)`, `v = cΦ`; `c = 1`, `c = 1/2` | `4πΦμ = 1` on `|x| ≤ 1`, `1/|x|` outside; `c = 1`: `v = Φμ` on `S`, `4πv = 1/|x| ≥ 1` inside, equal outside; `c = 1/2`: `1/2 < 1` on `S`, hypothesis fails | holds; with `c₁ < 1` the consumer's conclusion `Φμ ≤ c₁Φ` at `|x| = R`, `1/R ≤ c₁/R`, is the contradiction it wants | none |
| §5.1 against the consumer's range | `d = 2`, `s = 0`; `d = 3`, `s = 1` | `ℝ²` not Greenian (§2.1), so §5.1 would not apply; the consumer's non-existence assumes `0 < s`, so `s = d − 2` forces `d ≥ 3` | use covered | none |
| §1.1 minimum principle on an unbounded set, as consumed | `n = 3`, `Ω = ℝ³ ∖ B̄(0,1)`, `s = 1 − 1/|x|`, and `s = 1/|x| − 1` (both harmonic) | first: boundary liminf `0`, at infinity `1 ≥ 0`, `s ≥ 0` ✓; second: boundary `0`, at infinity `−1 < 0`, and `s < 0` on `Ω`: the condition at infinity is needed and is stated | holds as stated | none |
| New bullet: "kernels `|x|^{−s}/s` and `−log|x|`, `−2 < s < d`" | `s = 0`; `s = d − 2`, `d = 3` | consumer: `g = −log|x|` at `s = 0`; `s = 1`: `g = 1/|x| = 4πΦ`, the Newtonian kernel owned here, with the external field owned there | consistent with both Scopes; one owner each | none |

The rows for the untouched statements stand as in the previous review, of `27a7651`.

- Source locators checked against the text: 0; the folder is unchanged since `27a7651`, the changed passage against main (the bullet) carries none, and no section of the seeded sample (§§1.2, 2.2, 3.3, 4.3, 5.1, 5.2, 5.3, 7.1, 8.2, 9.1, 10.1, 10.2, 10.3, 11.2, 12.1) is changed; the README flags no locator as unverified.
- Library declarations opened at the pin: 0 new; the change alters no library claim.
- Cross-roadmap citations resolved: 3, in the table above, all at this head (CoulombAndRieszGases `README.md`, its §§1.1, 1.2, 1.5, 1.6 `*Needs:*` lines, its Scope and its supplier contracts).
- Elaboration: `Suggested.lean` is unchanged since the merge base; it elaborates with 40 `sorry` warnings and nothing else. No declaration was added or changed, so the signature comparison and the one-tactic probe of the earlier reviews stand; no `set_option`, no `lemma`.
- Dependency check: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the seven roadmap folders named as its own.
- Record: the README at the merge base and at this head have the same 12 layers, headings and items; the folder's change against the base is 4 inserted lines in "Scope and ownership".
- Automatic checks: one failed, on form (pull-request numbers in the README, all in untouched text; N01). A bare `import Mathlib` is noted and is not a remark.
- Overlaps: one other open pull request changes this roadmap (#5417, marking the core roadmaps); the two heads merge cleanly. No id this README cites is dropped by an open pull request, and this pull request drops none.

Overlap check: read RieszPotentialTheory, NewtonianPotentialAndKelvinTransform, PDE, CoulombAndRieszGases; two objects shared: the theory of the kernel `|x − y|^{2−n}` on `ℝⁿ`, `n ≥ 3` (energy, capacity, equilibrium measures, domination principle), owner CapacityAndFinePotentialTheory, with RieszPotentialTheory restricting its Layer 4 to `α < 2`; and the equilibrium problem with an external field, owner CoulombAndRieszGases, which this roadmap does not state.

Source independence: changed passages only; 1 passage compared with 0 sources (the new bullet cites none and was compared with CoulombAndRieszGases' Scope, which it describes: a list of standard names, no sentence shared); largest share Armitage–Gardiner, the plurality of the chapter locators, not read (paywalled); the change adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Classical potential theory of Wiener (1924), Frostman (1935), Keldysh (1941), Martin (1941) and Choquet (1953–54), used in elliptic PDE by Littman–Stampacchia–Weinberger (1963), Stampacchia (1965), Hedberg (1972) and Grüter–Widman (1982); now consumed by roadmaps after Landkof (1972) and Serfaty (2024). Rests on the README's references.

## Not verifiable

- The source locators of the untouched layers were not read again: the folder is unchanged since the previous review and no sampled section is changed.
- Armitage–Gardiner, *Classical Potential Theory* (Springer, paywalled): not read.
- The description's sentences on Serfaty and Borodachov–Hardin–Saff (chapters, the range `−2 < s < d`) were compared with the CoulombAndRieszGases README only, not with the books.

## Source issues

- none

## For the human reviewers

- Untouched text of `TauCetiRoadmap/CapacityAndFinePotentialTheory/README.md` cites PDE §3.2a, §3.4a and ComplexComparisonPartII C7.7 (lines 89, 212, 285 and others), which exist only at the head of open pull request #3027, not on main.
- Not tested: Armitage–Gardiner, the source with the largest share of the locators, was not read (paywalled); wording and arrangement of the untouched layers were not compared with its text. The change itself cites no source.
