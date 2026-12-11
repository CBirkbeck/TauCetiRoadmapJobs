# Review of RieszPotentialTheory (pull request #5420 at 27a7651)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since the domination principle and the α-superharmonicity of potentials are now stated in `Suggested.lean` against `IsAlphaSuperharmonic`, and both statements survive the recomputation of their degenerate cases. The changed passages of the README (closure properties, null sets of inner capacity zero, the route of capacitability, the pointers into Tau Ceti) are correct. There are two small corrections and one format note, none blocking. Landkof's book still could not be read, so its locators, including the three this change moves, are left to the human reviewers.

## C01 — The hypothesis `μ ≠ 0` of `isAlphaSuperharmonic_rieszPotential` is not needed

The new statement (and §4.2's item "Potentials") asks for `μ ≠ 0`, so an implementer who wants the statement for a measure that may vanish has to split cases for nothing, and the same README item goes on to say that `U^ν_α + c` is α-superharmonic "for α-tempered `ν` and `c ≥ 0`" with no such condition. With the definition as declared, the zero function is α-superharmonic: on a copy of the file, `IsAlphaSuperharmonic α (fun _ ↦ 0)` is proved by `⟨lowerSemicontinuous_const, ⟨0, by simp⟩, by simp, by intro x r hr; simp⟩`, and the potential of the zero measure is the zero function. Dropping `(hμ : μ ≠ 0)` from the Lean statement and "`≠ 0`" from the README item would make the two sentences of §4.2 agree; if the hypothesis is kept because Landkof states it, nothing is false.

## C02 — The description's "please review only the second commit" no longer describes the branch

The description says that the pull request contains the commit of the pull request adding RieszPotentialTheory, "so please review only the second commit". The head now has four commits, and the fourth changes `TauCetiRoadmap/RieszPotentialTheory/` (the domination principle in `Suggested.lean`, the hypotheses of the closure properties, the locators). The folder at this head is identical to the one at the head of the pull request that adds this roadmap alone, so a sentence such as "the first and fourth commits are that pull request's; review the second and third here" would be right.

## N01 — "newer than the pin" will go out of date

Three places (Conventions, the Needs line of §3.1, "From Tau Ceti") say that `TauCeti/MeasureTheory/Measure/RieszCapacity.lean` is "on Tau Ceti's main branch and newer than this repository's Tau Ceti pin". That is true at this head and stops being true at the next pin bump; the "From Tau Ceti" entry alone could carry it.

## Questions for the author

- §3.2 still states `C*_α({U^ν ≥ m}) ≤ ‖ν‖²_α/m²` for signed `ν ∈ ℰ_α` with the outer capacity. For positive `ν` I can derive it (the sets `{U^ν > m'}`, `m' < m`, are open, and on an open set the outer capacity is the supremum over compact subsets, where the equilibrium measure gives the bound); for signed `ν` the level set is not sandwiched by open sets in this way. Is Lemma 2.7 stated for signed `ν` and outer capacity? The book could not be read.
- The finiteness q.e. of `U^ν` now cites "Corollary to Lemma 2.5", p. 150, in the docstring of `rieszPotential_lt_top_rieszQE`, and the README item cites pp. 150–152 for the three statements together. Is the corollary on p. 150 stated for the outer capacity (quasi-everywhere), as the Lean statement is, or for the inner one? The statement itself is true for positive measures by the argument above.
- §1.1 still cites "[L, Lemma 1.0], p. 63" for monotone limits of potentials. Is that the book's number?

## Previous findings

- R01 — repaired: `isAlphaSuperharmonic_rieszPotential` and `IsAlphaSuperharmonic.rieszPotential_le` are declared after `IsAlphaSuperharmonic`; the module docstring lists only the minorant principle and the closure properties of §4.2 as not declared.
- C01 (previous) — repaired: the Summary reads "with Landkof's *Foundations of Modern Potential Theory* as its main source".
- C02 (previous) — repaired: "From Tau Ceti" says the capacity file is newer than the pin and that the facts are those of ProjectionsSlicesAndKakeya §1.1; `Vague.lean` is described as "bounds for the masses of compact sets under vague convergence".
- C03 (previous) — repaired: `rieszMutualEnergy_self` is proved by `simp` and its docstring opens "Sanity check of the two definitions, not a target".
- C04 (previous) — repaired: the route ends `C*_α(A) = sup_R C*_α(A ∩ B̄(0, R)) = sup_R C_α(A ∩ B̄(0, R)) ≤ C_α(A)` by the increasing-sequences item.
- C05 (previous) — repaired: "Serfaty proves the same positivity for `α ≤ 2` by Gaussian mollification".
- N01 (previous) — repaired: the module docstring lists every proposed name that is not declared, by section.
- N02 (previous) — repaired: "Lemma 1.3 and Theorem 1.17".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `isAlphaSuperharmonic_rieszPotential` (§4.2) | `μ = 0`; tail of `U^μ` for tempered `μ`; mean inequality | `U⁰ = 0`, and `0` satisfies all four fields; `∫_{\|x\|>1}\|x−y\|^{α−n}\|x\|^{−n−α}dx ≍ (1+\|y\|)^{α−n}`; `ε∗U^μ ≤ U^μ` from `U^ε ≤ \|x\|^{α−n}` | true; `μ ≠ 0` unused | C01 |
| `IsAlphaSuperharmonic.rieszPotential_le` (§4.2) | `f = M` constant; `f = 0`; `f = U^ν`; `μ = δ₀`; `μ` not tempered | `f = M`: first maximum principle; `f = 0`: `U^μ ≤ 0` a.e. forces `μ = 0`; `δ₀`: `U(0) = ∞` excluded by finiteness a.e.; non-tempered: `U ≡ ∞`, so `μ = 0` | true as stated; agrees with §4.1 and the second maximum principle | none |
| §4.2 closure properties, "not `≡ ∞`" | increasing limit finite at one point `x₀` | `f(x₀) ≥ ∫ f(x₀+y) dε^{(r)}(y)` and density `≍ \|y\|^{−n−α}` at infinity give the tail integral finite | the added proviso suffices for the declared definition | none |
| `rieszMutualEnergy_self` | elaboration | closes by the `simp` call in the file; 25 `sorry` warnings = 24 − 1 + 2 | proved sanity check | none |
| `rieszPotential_lt_top_rieszQE` (docstring locator changed) | positive `μ` of finite energy | `{U^μ > m}` open, `C_α(K) ≤ ‖μ‖²/m²` for compact `K` inside, so `C*_α({U^μ = ∞}) ≤ ‖μ‖²/m² → 0` | true; locator unreadable | question |
| §3.2 "inner Lebesgue measure zero; Lebesgue-measurable ones are null" | compact `K ⊆ A` with `\|K\| > 0` | Lebesgue measure on `K` has energy `≤ \|K\| sup_x ∫_K \|x−y\|^{α−n}dy < ∞`, so `C_α(K) > 0` | agree | none |
| §3.2 route, unbounded analytic `A` | two distant balls; `A ∩ B̄(0,R)` | subadditivity alone fails (sum of capacities `> C_α` of union); `sup_R C_α(A ∩ B̄_R) ≤ C_α(A)` by monotonicity | new chain correct | none |

The rows for the untouched statements stand as in the previous review, of `90c5486`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 route | CapacityAndFinePotentialTheory §3.3 | yes | yes | capacitability of analytic sets by the Choquet capacity on a compact space, then exhaustion by compact sets |
| From Tau Ceti; Conventions | ProjectionsSlicesAndKakeya §1.1 | yes | yes | definition of `capacity s`, monotonicity, inner regularity, the null-set criterion |
| §4.2 route | CapacityAndFinePotentialTheory §§1.1, 5.1 | yes | yes | minimum principle; domination for `α = 2`, comparison only |

- Source locators checked against the text: 0 in Landkof; the changed locator "Theorem 2.3 and Remark, pp. 138–139" is corroborated by DOSW2022 line 135 (the supremum of masses with potential at most 1 on the support, cited to p. 139) and "Theorem 1.29, pp. 115–116" by DOSW2022 line 552.
- Library declarations opened at the pins: `TauCeti.rieszPotential` (through the elaboration of the probe), `lowerSemicontinuous_const`; the five `TauCeti.capacity…`/`energy_cond_le` names are absent from the pin, as the README now says.
- Cross-roadmap citations resolved in the changed passages: 3 of 3. CoulombAndRieszGases cites this roadmap's §4.2 for the domination principle, which is now declared.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the pull request's own folders.
- Elaboration of `Suggested.lean`: 25 `sorry` warnings and nothing else. Elaborated types of the two new statements and of `rieszMutualEnergy_self` compared with §4.2 and the Conventions: no binder lost, same generality (`2 ≤ n`, `0 < α < 2`, locally finite `μ`).
- One-tactic probe on a copy: `isAlphaSuperharmonic_rieszPotential` is closed by none of `simp`, `infer_instance`, `exact?` (other than by itself); the domination principle is not a candidate.
- The folder at this head is identical to the folder at the head of the open pull request that adds this roadmap alone (README and `Suggested.lean` compared byte for byte); the description states the order between the two.
- The automatic checks all pass at this head.

Overlap check: read CapacityAndFinePotentialTheory (as this pull request has it), NewtonianPotentialAndKelvinTransform, ProjectionsSlicesAndKakeya; the definition of `capacity s` → ProjectionsSlicesAndKakeya §1.1 (cited); the case `α = 2` and superharmonic functions → CapacityAndFinePotentialTheory (Checks and comparison only); the Kelvin transform of functions and the shell theorem → NewtonianPotentialAndKelvinTransform. The change moves no ownership.

Source independence: changed passages only; 2 passages compared with 1 source (Serfaty2024, Lemma 2.1; DOSW2022 as a proxy for two Landkof locators), none shared; largest share Landkof, 83 of 87 locators; its text and table of contents could not be read. The change adds, removes and reorders no layer.

Research link: §§2.1, 3.1 and 4.2 (energy principle, equilibrium measure of the ball, domination principle) are the inputs that Dragnev–Orive–Saff–Wielonsky (2022) and Serfaty's lectures (2024) take from Landkof for Riesz equilibrium problems with external fields; rests on the README's Downstream consumers and on the two texts read.

## Not verifiable

- The three locators this change moves in Landkof ("Theorem 2.3 and Remark", pp. 138–139; "Lemmas 2.7–2.8 and Corollary to Lemma 2.5", pp. 150–152; "(1.6.5)", p. 113, on the new Lean statement): the book resolves only to a paywalled publisher page and no copy is held; the first is corroborated by a quotation in an open paper.
- Every other locator into Landkof, as in the previous review.
- The reported conflict between this pull request and the one adding this roadmap alone lies in `TauCetiRoadmap/CapacityAndFinePotentialTheory/README.md`, outside this folder; the two heads were not trial-merged here.

## Source issues

- none

## For the human reviewers

- **Not tested.** Landkof (1972) carries 83 of the 87 locators and could not be read (paywalled publisher, no local copy): wording and arrangement were not compared with it, and no locator into it was checked against the text.
- **Scope.** The Summary names Landkof's monograph as the main source; whether one monograph as the source of nearly every main result is acceptable is yours to decide. Serfaty (arXiv:2407.21194) is cited twice.
