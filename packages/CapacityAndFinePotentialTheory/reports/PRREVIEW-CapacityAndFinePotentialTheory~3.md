# Review of CapacityAndFinePotentialTheory (pull request #5420 at 90c5486)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `d2ef351`. The change adds two bullets to "Scope and ownership", naming RieszPotentialTheory and CoulombAndRieszGases as consumers; every clause of both was checked against those two roadmaps at this head and against §§1.1, 3.1–3.3, 5.1 and 8.2 here, and all hold, so the folder is accepted with no finding. There are two small corrections and two format notes, none blocking; three of the four concern untouched text and are for a separate pull request. Two facts are left for the human reviewers.

## C01 — Untouched text: most results carry a chapter or no locator (`README.md`, Layers 1–12)

A reader cannot check most statements against a source in minutes: the routes cite chapters only (for example "The route follows Armitage–Gardiner, Chapter 5" in §5.1, line 603, and "Adams–Hedberg, Chapter 2" in §8.2), §1.1 names no source at its statements, and §12.3 (lines 1519 and 1526) cites Gilbarg–Serrin and Miller without a theorem number. The pull request did not write these lines; a later pull request would give each statement its theorem number.

## C02 — Untouched text: a Check of §3.2 carries a Lean name (`README.md`, line 393)

The first Check of §3.2 reads "`cap(B̄(0, r)) = (n − 2)σ_{n−1}r^{n−2}` (`greenCapacity_closedBall`)". A Check is prose and names no Lean counterpart, and the theorem it names computes one value, so as a target it is a normalisation test. If it is kept as the test that pins `−ΔΦ = δ₀` with no further factor, its docstring could say so, and the name would move from the Check to a bullet of §3.2.

## N01 — "Robin-case" is not defined in this README

The new bullet on RieszPotentialTheory (line 1634) says "the Robin-case maximum principles". The term is defined only in RieszPotentialTheory's Conventions (`α ≤ 2`, of which that roadmap treats `0 < α < 2`); a reader of this README meets it cold. "the maximum and domination principles for `0 < α < 2`" would say the same without it.

## N02 — Untouched text: pull-request numbers, links and a library revision stand in the text

Twelve places cite "PR 3027", "PR 3343" or a pull-request link (lines 53, 105, 284, 1576, 1586, 1614, 1623, 1625, 1629, 1755, 1764, 1776), and six say "from revision `f98bd9c3c20` on" (lines 425, 444, 816, 833, 1641, 1743). A reader a year from now can use neither: cite the roadmap and its section, and state the Tau Ceti contract by declaration and file alone.

## Previous findings

The previous review (of an earlier pull request, at `80541af`) had no finding. Its three remarks lie in text this change does not touch or affect:

- C01 (chapter locators) — not repaired; untouched text, C01 above.
- C02 (the Lean name in the Check of §3.2) — not repaired: line 393 still reads "(`greenCapacity_closedBall`)"; untouched text, C02 above.
- N01 (pull-request numbers and a library revision) — not repaired; untouched text, N02 above.

## Citations of other roadmaps in the changed section

The changed section is "Scope and ownership"; it has no `*Needs:*` line and cites the two roadmaps as consumers, not as suppliers. Both are folders of this pull request and were read at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | RieszPotentialTheory, Layers 1–3 (`0 < α < n`, with `α = 2`) and Layer 4 | yes | yes | Conventions: Layers 1–3 for all `0 < α < n`; Layer 4 for `0 < α < 2`, `n ≥ 2`; its Scope gives `α = 2` to this roadmap |
| Scope and ownership | RieszPotentialTheory consuming §1.1 here | yes | yes | its §§4.1, 4.2 `*Needs:*` cite only §1.1 (`IsSuperharmonicOn`, `IsSubharmonicOn`, minimum principle) |
| Scope and ownership | RieszPotentialTheory comparing §§3.1–3.3, 5.1, 8.2 here | yes | yes | Checks of its §§2.1, 2.2 (§3.1), §3.1 (§3.2), §3.2 (§§3.3, 8.2); route of its §4.2 (§5.1) |
| Scope and ownership | CoulombAndRieszGases, the external-field problem for `−2 < s < d` | yes | yes | its Layer 1, kernel `\|x\|^{−s}/s`, `−log\|x\|` at `s = 0` |
| Scope and ownership | CoulombAndRieszGases consuming §§1.1, 5.1 here | yes | yes | `*Needs:*` of its §§1.1, 1.5, 1.6 (§1.1) and §1.2 (§5.1, non-existence at `s = d − 2`) |

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Riesz bullet: "restate in the bare normalization the Newtonian theory owned here" | `α = 2`, `n ≥ 3`; `n = 3`; ball `B̄(0, r)` | `Φ = \|x\|^{2−n}/((n−2)σ)`, so `I₂ = (n−2)σ·I_Φ`; bare `C₂(B̄) = r^{n−2}`, here `(n−2)σ r^{n−2}`; `n = 3`: `r` and `4πr` | same theory, constant `(n−2)σ` | none |
| Riesz bullet: `0 < α < n`, `α ≠ 2`; Layers 1–3 also at `α = 2` | `n = 2` (no `α = 2`); `n = 1`; `n ≥ 3` | Riesz Layers 1–3: `n ≥ 1`, all `0 < α < n`; Layer 4: `n ≥ 2`, `α < 2`; here `n ≥ 2`; `α = 2` needs `n ≥ 3` | agrees with both Scopes | none |
| Riesz bullet: "compares … 8.2" | constant of §8.2 against Landkof's | `A(n,α)/(2π)^α = π^{−n/2}Γ((n−α)/2)/(2^α Γ(α/2)) = c_{n,α}` of §8.2; `α = 2`: `1/((n−2)σ)` | equal | none |
| Riesz bullet: "consumes §1.1" | its first maximum principle | `M − U^μ_α` superharmonic off `supp μ`, `liminf ≥ 0` at `supp μ` and at infinity: hypotheses of §1.1's minimum principle on an unbounded set | covered | none |
| Coulomb bullet: kernels `\|x\|^{−s}/s`, `−log\|x\|`, `−2 < s < d` | `s = d − 2`, `d ≥ 3`; `d = 2`, `s = 0`; `s < 0` | `g = σ_{d−1}Φ`, `−Δg = σ_{d−1}δ₀`; `−log\|x\| = 2πΦ`, `σ₁ = 2π`; `s = −1`: `g = −\|x\|` | agrees with Conventions here | none |
| Coulomb bullet: "consumes §1.1 (… minimum principle)" | `u = h^μ + V`, `V` subharmonic, `Ω` unbounded, `d ≥ 2` | `M − u` superharmonic; boundary and infinity `liminf ≥ 0`; `d = 1` handled there by concavity, not by §1.1 | covered (`n ≥ 2`) | none |
| Coulomb bullet: "consumes … §5.1 (the domination principle)" | `s = d − 2`; `d = 2` | standing `0 < s < d` there gives `d ≥ 3`, `ℝ^d` Greenian; `v = c₀g/σ ≥ 0` superharmonic, `μ` of finite energy; `d = 2` (`ℝ²` not Greenian) does not occur | covered | none |
| Last Scope bullet (untouched, affected): "Riesz potential theory of order `α ≠ 2`" not part of this roadmap | against the new bullet | new bullet gives it to RieszPotentialTheory; no contradiction | consistent | none |

- Source locators checked against the text: 0; the changed passages carry none, and none of the sampled sections lies in or is affected by the change.
- Library declarations opened at the pin: 0 new; the change adds or alters no library claim.
- Cross-roadmap citations resolved: 5, in the table above, all at this head (RieszPotentialTheory: Conventions, §§2.1, 2.2, 3.1, 3.2, 4.1, 4.2, Scope, supplier contracts; CoulombAndRieszGases: §§1.1, 1.2, 1.5, 1.6, Scope, supplier contracts).
- Elaboration: `Suggested.lean` is unchanged from the merge base and elaborates with 40 `sorry` warnings and nothing else. No declaration was added or changed, so the signature comparison and the one-tactic probe of the earlier review stand.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the eight roadmap folders the pull request names as its own.
- Record: the README at the merge base and at this head have the same 12 layers, headings and items; the change is 8 inserted lines in "Scope and ownership".
- Automatic checks: one failed, on form (pull-request numbers in the README, all in untouched text; N02). A bare `import Mathlib` is noted and is not a remark.
- Description against this head: it says this folder gains "Scope bullets for what CoulombAndRieszGases consumes"; the second bullet (on RieszPotentialTheory) comes with the first commit, which the description says the pull request contains. No sentence is contradicted.

Overlap check: read RieszPotentialTheory, NewtonianPotentialAndKelvinTransform, PDE, ComplexHessianEquations; one object shared: the theory of the kernel `|x − y|^{2−n}` on `ℝⁿ`, `n ≥ 3` (energy, capacity, equilibrium measures), owner CapacityAndFinePotentialTheory; RieszPotentialTheory's Scope says so and has it only as the case `α = 2` of its general-order statements, in another normalization.

Source independence: changed passages only; 2 passages compared with 0 sources (the two bullets cite none and were compared with the two sibling READMEs they describe: no sentence shared); largest share Armitage–Gardiner, the plurality of the 21 chapter locators, not read (paywalled); the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Classical potential theory of Wiener (1924), Frostman (1935), Keldysh (1941), Martin (1941) and Choquet (1953–54), used in elliptic PDE by Littman–Stampacchia–Weinberger (1963), Stampacchia (1965), Hedberg (1972) and Grüter–Widman (1982); now consumed by roadmaps after Landkof (1972) and Serfaty (2024). Rests on the README's references.

## Not verifiable

- Landkof, *Foundations of Modern Potential Theory* (Springer, paywalled): not read; the attribution "(Landkof)" in the new bullet rests on RieszPotentialTheory's reference list, and whether Landkof uses the phrase "Robin case" was not checked.
- The source locators of the untouched layers were not read again: no sampled section lies in or is affected by the change.

## Source issues

- none

## For the human reviewers

- Untouched text of `TauCetiRoadmap/CapacityAndFinePotentialTheory/README.md` cites PDE §3.2a, §3.4a and ComplexComparisonPartII C7.7 (lines 89, 212, 285 and others), which exist only at the head of open pull request #3027, not on main.
- Not tested: Armitage–Gardiner, the source with the largest share of the locators, was not read (paywalled); wording and arrangement of the untouched layers were not compared with its text. The change itself cites no source.
