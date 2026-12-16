# Review of QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups (pull request #4856 at 1b22acf)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `bdfdddf` (0 lines), so this round read the pull request's title and description against the head. Accepted, with no findings: every sentence of the description about this roadmap agrees with the head, and the supplier sections it names exist and state what is used. Two small corrections (the description's paragraph on this roadmap accounts for eight of the twelve contracts the revision closes; ten contracts inherited from `main` remain) and one format note, none blocking. The human reviewers have one point: the published text of the main source could not be read, only its arXiv version.

## C01 — The description's paragraph on this roadmap accounts for eight of the twelve supplier contracts the revision closes

A reader of the paragraph "In QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups, gap orthogonal-multiplicity-one … Seven more of its contracts are closed" takes eight as the total and learns of three supplier sections this roadmap newly depends on only by finding them in the list of new units, which does not name their consumer. The README on `main` declares 22 contracts and the head 10. Besides the eight the paragraph names, four became citations of units this pull request adds: the bound on Langlands exponents of unitary representations is AutomorphicFormsOnReductiveGroups §2.17 (§2.4 Needs, line 400), the smooth kernel expansion and the restriction to `[H]` are AutomorphicSpectralTheory §§4.21 and 4.22 (§9.2 Needs, line 1306), and the polynomially weighted Ξ-integrability of unitary pairs is GanGrossPrasadUnitaryGroups §2.7a (§6.1 Needs).

A sentence at the end of that paragraph would settle it, for example: "Four others become citations of new units: AutomorphicFormsOnReductiveGroups §2.17, AutomorphicSpectralTheory §§4.21–4.22 and GanGrossPrasadUnitaryGroups §2.7a; ten stay declared, as on main."

## C02 — Ten supplier contracts inherited from `main` still ask other roadmaps for statements they do not state

Carried from the previous review; the folder is unchanged. They are Vogan's minimal K-type estimate (AutomorphicFormsOnReductiveGroups), the Hilbert–Mumford criterion and the free stable quotient bundle (AlgebraicModuliForArithmeticGeometry), and seven on GanGrossPrasadUnitaryGroups (orthogonal Ξ-integrability and its polynomially weighted form, the orthogonal local period form and period factorization, multiplicity one and semicontinuity for induced representations of orthogonal pairs, positivity of the relative character). A reader of §§2.4, 4.5, 5.2, 5.3, 6.1, 7.5, 7.7 and 9.1 finds inputs that no roadmap states. Each can be settled as the twelve were: state it in its supplier as a new section at the end of the layer the contract names and cite that section, or state it in this roadmap where it is special to it.

## N01 — Supplier sections are still cited under two numberings

Carried. Untouched lines keep the former labels M0, T4, N1.1, N2, N2.1, N2.3 and G2 (lines 460, 611, 883, 940, 1199, 1274, 1382, 1431, 1461, 1471), while the Needs lines cite "NoncompactQuantumSymmetry Layer 3", "ConvexityToric Layer 4", "NilpotentOrbits §1.1" and "GeometricMeasureTheory Layer 2". Both resolve; one numbering throughout would read more easily.

## Previous findings

- The previous review, of `bdfdddf`, had no findings (no R-numbered remark). Its two small corrections and its format note:
- C01 (ten inherited supplier contracts) — not repaired: the folder is unchanged; the same ten labels stand at this head; written again as C02 above.
- C02 (the scope paragraph is rewritten here and by #4352 with no order stated) — repaired: the description now says of the line both change "whichever merges second keeps both changes on that line. The same holds for the consumer's Scope and ownership paragraph."
- N01 (two numberings of supplier sections) — not repaired: the lines are unchanged; written again as N01 above.

## Verified sound

The folder's diff since `bdfdddf` is empty, so no section changed. Supplier citations that the description's sentences about this roadmap name, each opened at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.5, §9.1, Layer 4 and 9 Dependencies, Scope and ownership, supplier contract | TwistedAutomorphicDescents §1.4 | yes, "1.4 Multiplicity-free Bessel decomposition", its paragraph "Orthogonal local Bessel uniqueness"; on `main`, untouched by this pull request | yes: `dim Hom_R(π ⊗ σ, ψ_B) ≤ 1` for `j ≥ 0`, characteristic-zero local field, irreducible admissible π, σ | at j = 0, N is trivial and R = SO(W); the supplier's own declared contract concerns the reduction for j ≥ 1 only |
| §4.1, §4.3 | AutomorphicSpectralTheory §2.26 | yes, "2.26 Harish-Chandra's `Ξ` function and tempered matrix coefficients" | yes | as in the previous review |
| §4.2, §4.4, §5.10, §7.7 | AutomorphicSpectralTheory §2.27 | yes, "2.27 Harish-Chandra's Plancherel formula" | yes | as in the previous review |
| §9.2 | AutomorphicSpectralTheory §§4.21, 4.22 | yes, "4.21 Smooth kernels on compact quotients", "4.22 Restriction to closed orbits in compact quotients" | yes | not named for this roadmap in the description (C01) |
| §2.4 | AutomorphicFormsOnReductiveGroups §2.17 | yes, "2.17 Bounded Langlands exponents of unitary modules" | yes: real parts in the closed ball of radius `\|ρ₀\|` | not named for this roadmap in the description (C01) |
| §6.1 | GanGrossPrasadUnitaryGroups §2.7a | yes, "2.7a Polynomially weighted adjacent integrability" | yes | not named for this roadmap in the description (C01) |
| §7.5, Layer 7 Dependencies | GanGrossPrasadUnitaryGroups §3.11a | yes, "3.11a Bessel multiplicities of tempered inductions" | yes, for unitary pairs; the two contracts keep the orthogonal case | the description says so |

Adversarial table (the diff changes no statement; rows for statements the description's sentences cite):

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.5 orthogonal multiplicity one from TwistedAutomorphicDescents §1.4 at j = 0, applied to π and σ̄ | dim V = 2, dim W = 1; real SO(3) ⊃ SO(2), π of dimension 2l+1, σ = weight m | first: SO(W) trivial, π a character, Hom = ℂ, dim 1. Second: weights −l..l each once, so dim Hom = 1 if \|m\| ≤ l, else 0 | ≤ 1 in both | none |
| §2.4 exponent bound cited as AutomorphicFormsOnReductiveGroups §2.17 | SL₂(ℝ), ρ₀ = 1 | complementary series: Re ν = s ∈ (0,1) < 1; trivial representation: ν = ρ₀, norm 1, on the boundary | closed ball is right, open would be false | none |
| Count of contracts in the description | labels at the merge base and at the head | 22 at the merge base, 10 at the head, 12 closed; description's paragraph: 1 + 4 + 3 = 8 | four unnamed (C01) | small correction |

The rows for untouched statements stand as in the previous review, of `bdfdddf`.

- Pull request text: the five passages of the full description that name this roadmap were read against the head (the §2.7 closing sentence of GanGrossPrasadUnitaryGroups, line 410 there; the paragraph on its contracts; the two contracts that stay declared with a sentence on §3.11a; the conflict with #4352; the list of folders). Each agrees; one omission (C01). The title agrees. The revision removes no heading, layer or Lean declaration and adds one supplier, TwistedAutomorphicDescents, which the description states.
- Source locators checked this round: 0; all 15 seeded targets lie in untouched text.
- Cross-roadmap citations resolved at this head: 8 sections of 4 roadmaps (table above).
- Folder change since `bdfdddf`: 0 lines. Against the merge base: 108 lines, README only, 0 headings removed, 0 layers removed or retitled; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration with `lake env lean`: seven `declaration uses sorry` warnings, nothing else; no `set_option`. Probes not rerun: the Lean file is unchanged.

Overlap check: read AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII and AutomorphicFormsOnReductiveGroups (the closest lists), and TwistedAutomorphicDescents and GanGrossPrasadUnitaryGroups for the cited ids; nothing shared. No open pull request drops an id this README cites. #4352 conflicts with this pull request in this README and the description states how the two are kept; #5417 merges cleanly. The ids that two pull requests add to one supplier (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; the folder has none, so 0 passages compared this round. Largest share: nv21, 127 of the parenthesised locators, as in the previous review. Arrangement not compared: no layer added, removed or reordered. The published nv21 text and its table of contents could not be read.

Research link: the roadmap plans the microlocal calculus on unitary representations of Nelson and Venkatesh and their asymptotic formula for smoothly weighted Gan–Gross–Prasad periods (Acta Math. 226, 2021), resting on Rossmann's character formula (1978) and Ratner's theorems; from the README's summary and references and from nv21 §§9, 19 and 20 as read.

## Not verifiable

- nv21, published version: the cached publisher PDF yields no text; lemma numbers and printed pages were not compared with the arXiv version.
- Seeded sample: all 15 targets lie in text unchanged since the previous review and were not checked this round.

## Source issues

- none

## For the human reviewers

- **Not tested.** nv21 holds the largest share of the README's locators (127). Its published text could not be read; arXiv v3 was read at nine places over earlier rounds, so lemma numbers, printed pages and the table of contents were not compared.
