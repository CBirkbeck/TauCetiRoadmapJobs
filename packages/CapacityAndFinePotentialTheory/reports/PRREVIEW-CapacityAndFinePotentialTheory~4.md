# Review of CapacityAndFinePotentialTheory (pull request #5419 at 1630cd8)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `d2ef351`. The change adds one bullet to "Scope and ownership", naming RieszPotentialTheory as the owner of the Riesz kernels of order `α ≠ 2` and as a consumer of §1.1; every clause of it was checked against RieszPotentialTheory at this head and against the Conventions and §§1.1, 3.1–3.3, 5.1 and 8.2 here, with the constants recomputed, and all hold, so the folder is accepted with no finding. There are two small corrections and two format notes, none blocking; three of the four concern untouched text and are for a separate pull request. Two facts are left for the human reviewers.

## C01 — Untouched text: most results carry a chapter or no locator (`README.md`, Layers 1–12)

A reader cannot check most statements against a source in minutes: the routes cite chapters only (for example "The route follows Armitage–Gardiner, Chapter 5" in §5.1, line 603, and "Adams–Hedberg, Chapter 2" in §8.2), and §1.1 names no source at its statements. This pull request did not write these lines; a later pull request would give each statement its theorem number.

## C02 — Untouched text: a Check of §3.2 carries a Lean name (`README.md`, line 393)

The first Check of §3.2 reads "`cap(B̄(0, r)) = (n − 2)σ_{n−1}r^{n−2}` (`greenCapacity_closedBall`)". A Check is prose and names no Lean counterpart, and the theorem it names computes one value, so as a target it is a normalisation test. If it is kept as the test that pins `−ΔΦ = δ₀` with no further factor, its docstring could say so, and the name would move from the Check to a bullet of §3.2.

## N01 — "Robin-case" is not defined in this README

The new bullet (line 1634) says "the Robin-case maximum principles". The term is defined only in RieszPotentialTheory's Conventions (`α ≤ 2`, of which that roadmap treats `0 < α < 2`); a reader of this README meets it cold, some lines after "the Robin constant" of line 1621, which is another object. "the maximum and domination principles for `0 < α < 2`" would say the same without it.

## N02 — Untouched text: pull-request numbers, links and a library revision stand in the text

Twelve places cite "PR 3027", "PR 3343", "PR 3488" or a pull-request link (lines 53, 105, 284, 1576, 1586, 1614, 1623, 1625, 1629, 1751, 1760, 1772), and six say "from revision `f98bd9c3c20` on" (lines 425, 444, 816, 833, 1637, 1739). A reader a year from now can use neither: cite the roadmap and its section, and state the Tau Ceti contract by declaration and file alone.

## Previous findings

The previous review (of another pull request carrying the same bullet, at `90c5486`) had no finding. Its four remarks at this head:

- C01 (chapter locators) — not repaired; untouched text, C01 above.
- C02 (the Lean name in the Check of §3.2) — not repaired: line 393 still reads "(`greenCapacity_closedBall`)"; untouched text, C02 above.
- N01 ("Robin-case" undefined here) — not repaired: line 1634 still reads "the Robin-case maximum principles"; in the changed text, N01 above.
- N02 (pull-request numbers and a library revision) — not repaired; untouched text, N02 above.

## Citations of other roadmaps in the changed section

The changed section is "Scope and ownership"; it has no `*Needs:*` line and cites RieszPotentialTheory as a consumer, not as a supplier. That roadmap is a folder of this pull request and was read at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | RieszPotentialTheory, Layers 1–3 (`0 < α < n`, with `α = 2`) and Layer 4 | yes | yes | its Conventions: Layers 1–3 for `n ≥ 1`, all `0 < α < n`; Layer 4 for `0 < α < 2`, `n ≥ 2`; its Scope gives `α = 2` to this roadmap |
| Scope and ownership | RieszPotentialTheory consuming §1.1 here | yes | yes | its §§4.1, 4.2 `*Needs:*` and its supplier contracts cite only §1.1 (`IsSuperharmonicOn`, `IsSubharmonicOn`, the minimum principle) |
| Scope and ownership | RieszPotentialTheory comparing §§3.1–3.3, 5.1, 8.2 here | yes | yes | Checks of its §§2.1, 2.2 (§3.1), §3.1 (§3.2), §3.2 (§§3.3, 8.2), §1.2 and Conventions (§8.2); route of its §4.2 (§5.1); it cites no other section of this roadmap |

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| New bullet: "restate in the bare normalization the Newtonian theory owned here" | `α = 2`, `n ≥ 3`; `n = 3`; ball `B̄(0, r)` | `Φ = \|x\|^{2−n}/((n−2)σ)`, so `I₂ = (n−2)σ·I_Φ`; bare `C₂(B̄) = r^{n−2}`, here `(n−2)σ r^{n−2}`; `n = 3`: `r` and `4πr` | same theory, constant `(n−2)σ` | none |
| New bullet: `0 < α < n`, `α ≠ 2`; Layers 1–3 also at `α = 2` | `n = 1`, `n = 2` (no `α = 2`); `n ≥ 3` | Riesz Layers 1–3: `n ≥ 1`, all `0 < α < n`; Layer 4: `n ≥ 2`, `α < 2`; here `n ≥ 2`; `α = 2 < n` needs `n ≥ 3` | agrees with both Scopes | none |
| New bullet: "compares … 3.2" (ball capacity for `α ≥ 2`) | Riesz §3.1 formula at `α = 2` | `√π Γ(n/2) R^{n−2}/(2⁰ Γ(n/2) Γ(1/2)) = R^{n−2}`; times `(n−2)σ` gives §3.2's Check | equal | none |
| New bullet: "compares … 8.2" | constant of §8.2 against Landkof's as Riesz quotes it; `α = 2`; `n = 3` ball | `A(n,α)/(2π)^α = π^{−n/2}Γ((n−α)/2)/(2^α Γ(α/2)) = c_{n,α}`; `c_{n,2} = Γ(n/2−1)/(4π^{n/2}) = 1/((n−2)σ)`; `Ṙ_{1,2}(B̄) = c⁻¹C₂ = 4πr` | equal | none |
| New bullet: "consumes §1.1" | Riesz first maximum principle, `Ω = E ∖ supp μ` unbounded, `n = 2` and `n ≥ 3` | `M − U^μ_α` superharmonic on `Ω` for `α ≤ 2`; `liminf ≥ 0` at `supp μ`; at infinity `→ M > 0`: hypotheses of §1.1's minimum principle on an unbounded set | covered | none |
| New bullet: "compares … 5.1" | `α = 2`, `n ≥ 3`, `Ω = ℝⁿ` | §5.1: `μ` of finite energy, `v ≥ 0` superharmonic, `v ≥ Gμ` `μ`-a.e.; Riesz §4.2 with `v = U^ν₂`: same after factor `(n−2)σ` on both sides | covered | none |
| Last Scope bullet (untouched, affected): "Riesz potential theory of order `α ≠ 2`" not part of this roadmap | against the new bullet | new bullet gives it to RieszPotentialTheory; no contradiction | consistent | none |

- Source locators checked against the text: 0; the changed passage carries none, the README flags none as unverified, and none of the sampled sections lies in or is affected by the change.
- Library declarations opened at the pin: 0 new; the change adds or alters no library claim.
- Cross-roadmap citations resolved: 3, in the table above, all at this head (RieszPotentialTheory: Summary, Conventions, §§1.2, 2.1, 2.2, 3.1, 3.2, 4.1, 4.2, Downstream consumers, Scope, supplier contracts).
- Elaboration: `Suggested.lean` is unchanged from the merge base and elaborates with 40 `sorry` warnings and nothing else. No declaration was added or changed, so the signature comparison and the one-tactic probe of the earlier reviews stand.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the two roadmap folders of the pull request.
- Record: the README at the merge base and at this head have the same 12 layers, headings and items; the change is 4 inserted lines in "Scope and ownership".
- Automatic checks: one failed, on form (pull-request numbers in the README, all in untouched text; N02). A bare `import Mathlib` is noted and is not a remark.
- Description against this head: "this PR adds the matching Scope bullet there" and "which owns the case `α = 2`" both hold; the two open suppliers of the untouched text are named in its dependency block. No sentence is contradicted and no change is left out.

Overlap check: read RieszPotentialTheory, NewtonianPotentialAndKelvinTransform, PDE, ComplexHessianEquations; one object shared: the theory of the kernel `|x − y|^{2−n}` on `ℝⁿ`, `n ≥ 3` (energy, capacity, equilibrium measures), owner CapacityAndFinePotentialTheory; RieszPotentialTheory's Scope says so and has it only as the case `α = 2` of its general-order statements, in another normalization. Two other open pull requests change this README (one marking core roadmaps, one adding a further Scope bullet on top of this one); both merge cleanly with this head.

Source independence: changed passages only; 1 passage compared with 0 sources (the bullet cites none and was compared with the sibling README it describes: no sentence shared); largest share Armitage–Gardiner, the plurality of the 18 chapter locators, not read (paywalled); the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Classical potential theory of Wiener (1924), Frostman (1935), Keldysh (1941), Martin (1941) and Choquet (1953–54), used in elliptic PDE by Littman–Stampacchia–Weinberger (1963), Stampacchia (1965), Hedberg (1972) and Grüter–Widman (1982); its general-order companion follows Landkof (1972). Rests on the README's references.

## Not verifiable

- Landkof, *Foundations of Modern Potential Theory* (Springer, paywalled): not read; the attribution "(Landkof)" in the new bullet rests on RieszPotentialTheory's reference list, and whether Landkof uses the phrase "Robin case" was not checked.
- The source locators of the untouched layers were not read again: no sampled section lies in or is affected by the change.

## Source issues

- none

## For the human reviewers

- Untouched text of `TauCetiRoadmap/CapacityAndFinePotentialTheory/README.md` cites PDE §3.2a, §3.4a and ComplexComparisonPartII C7.7 (lines 89, 212, 285 and others), which exist only at the head of open pull request #3027, not on main.
- Not tested: Armitage–Gardiner, the source with the largest share of the locators, was not read (paywalled); wording and arrangement of the untouched layers were not compared with its text. The change itself cites no source.
