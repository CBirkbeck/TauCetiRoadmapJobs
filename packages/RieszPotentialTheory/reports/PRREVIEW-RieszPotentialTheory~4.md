# Review of RieszPotentialTheory (pull request #5419 at 432fa4e)

**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and the repairs introduce no new defect. The domination principle and the α-superharmonicity of potentials are now stated in `Suggested.lean` and were recomputed on instances, the closure properties of §4.2 carry the hypothesis that the result is not identically `∞`, and §3.2 no longer calls sets of inner capacity zero Lebesgue-null. There are three small corrections and no format note, none blocking; Landkof's text still could not be read, which a human should know.

## C01 — The title and the description still say "after Landkof"

The README's Summary now reads "with Landkof's *Foundations of Modern Potential Theory* as its main source", which is what the layers do. The pull request's title, "Add RieszPotentialTheory roadmap (after Landkof)", and the first sentence of its description, "… `0 < α < n`, after Landkof, *Foundations of Modern Potential Theory*", keep the earlier phrase, which a reader takes as "arranged as Landkof arranges it". "with Landkof as its main source" in both would match the README.

## C02 — "the facts are those that ProjectionsSlicesAndKakeya §1.1 states" covers four of the five lemmas

In "From Tau Ceti" (the entry on `TauCeti.energy` and `TauCeti.capacity`). ProjectionsSlicesAndKakeya §1.1 states the non-vanishing criterion, monotonicity, the energy bound `E_s(μ)/μ(K')²` for a normalised restriction, and the reduction to compact sets in the form "`capacity s A ≠ 0` gives a compact `K' ⊆ A` with `capacity s K' ≠ 0`". It does not state the equality `capacity s A = sup_{K ⊆ A compact} capacity s K` of `TauCeti.capacity_eq_iSup_isCompact`, which the Conventions use to identify `C_α` with Landkof's inner capacity. The equality is true and is on Tau Ceti's main branch (`TauCeti/MeasureTheory/Measure/RieszCapacity.lean`); it follows from the same restriction bound with `μ(K') → 1`. Say so: "…§1.1 states, except the equality with the supremum over compact subsets, which follows from its restriction bound by letting `μ(K') → 1`".

## C03 — The hypothesis `μ ≠ 0` of `isAlphaSuperharmonic_rieszPotential` is not needed

In the Potentials item of §4.2 and in the new Lean statement. The zero function satisfies all four fields of `IsAlphaSuperharmonic` (lower semicontinuous, finite somewhere, tail integral `0`, sweep inequality `0 ≤ 0`), and the closure item already treats constants `c ≥ 0` as α-superharmonic, so `U^0_α = 0` is α-superharmonic and the statement holds for `μ = 0` as well. The hypothesis may be dropped from both, or kept with a word saying it follows Landkof's convention.

## Questions for the author

- §1.1's monotone-limits item is still cited as "[L, Lemma 1.0], p. 63". Is the number right? Landkof could not be read.
- Does CoulombAndRieszGases need Layer 4 in dimension one (`0 < α < 1`)? Layer 4 assumes `n ≥ 2`; not checked beyond the consumer's Needs lines.

## Previous findings

- R01 — repaired: `IsAlphaSuperharmonic.rieszPotential_le` is declared with `hf`, `hfin`, `h` as in §4.2's item; `isAlphaSuperharmonic_rieszPotential` is added too; the docstring no longer lists either as unstated.
- R02 — repaired: "increasing limits and `f ∗ μ` for positive `μ`, provided the limit (respectively `f ∗ μ`) is not `≡ ∞`".
- R03 — repaired: "Sets of inner capacity zero have inner Lebesgue measure zero; Lebesgue-measurable ones are null."
- C01 — repaired: `rieszMutualEnergy_self` is marked "Sanity check of the two definitions, not a target" and is proved by `simp`.
- C02 — repaired: "This file is on Tau Ceti's main branch and newer than this repository's Tau Ceti pin, so `Suggested.lean` copies the definitions"; one clause of the new sentence is imprecise (C02 above).
- C03 — partly repaired: the Summary reads "with Landkof's … as its main source"; the title and the description keep "after Landkof" (C01 above).
- N01 — repaired: the module docstring lists the undeclared names as proposed names; the Tau Ceti lemmas carry `TauCeti.`.
- N02 — repaired: "Lemma 1.3 and Theorem 1.17 use the potentials of smooth functions of §1.2".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsAlphaSuperharmonic.rieszPotential_le` (§4.2 domination) | `μ=0`; `μ=δ₀`, `f=½|x|^{α−n}` without `hfin`; `n=5, α=3` sphere, `f=3/4`; `μ=γ_K`, `f=1` | `0 ≤ f`; `U(0)=∞ ≤ f(0)=∞` a.e. but `U > f` off `0`; `U(0)=1 > 3/4`; gives `U^γ ≤ 1`, as §4.1 | true; `hfin` and `α<2` needed and present; Lean equals README | none |
| `isAlphaSuperharmonic_rieszPotential` (§4.2 potentials) | `μ=δ₀`, `n=3, α=1`; `μ=0`; `μ` Lebesgue | tail `∫_{|x|>1}|x|⁻⁶dx=4π/3`; sweep: equality for `|x| ≥ r`, `½ ≤ ∞` at `0`; `0` satisfies all fields; `U≡∞` fails `exists_ne_top` | true; tempered needed; `μ ≠ 0` not needed | C03 |
| tail field for tempered `μ` | general `y` | `∫_{|x|>1}|x−y|^{α−n}|x|^{−n−α}dx ≲ (1+|y|)^{α−n}` (three regions: `|y|^{−n}`, `|y|^{α−n}`, `|y|^{−n}`) | integrable against tempered `μ` | none |
| §4.2 closure properties | `f_k=k`; `1∗μ`, `μ` infinite; `f∗0` | limits `≡∞` excluded by the new proviso; `f∗0=0` admissible; tail follows from sweep inequality at two finite points | true as amended | none |
| §3.2 null-set sentence | Bernstein set | every compact subset countable: inner capacity `0`, inner Lebesgue measure `0`, outer measure full, not measurable | true as amended | none |
| §3.2 capacitability route | `A` analytic; `A=E` | `C*(A)=sup_R C*(A∩B̄_R)=sup_R C(A∩B̄_R) ≤ C(A) ≤ C*(A)`; `C(B̄_R) ∝ R^{n−α} → ∞` | chain closes | none |
| `rieszMutualEnergy_self` | elaboration | closes with the `simp` call in the file | sanity check, marked as one | none |
| §2.1 remark on Serfaty | range of `s` | `d−2 ≤ s < d` is `0 < α ≤ 2` | "for `α ≤ 2`" right | none |

Rows for the untouched statements stand as in the previous review, of `1630cd8`.

Citations of other roadmaps in changed passages:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 (proof route) | CapacityAndFinePotentialTheory §3.3 | yes | yes: Choquet route for `α = 2` | comparison only |
| §4.2 | CapacityAndFinePotentialTheory §1.1 | yes | yes | unchanged use |
| Exact supplier contracts, From Tau Ceti | ProjectionsSlicesAndKakeya §1.1 | yes | four of five facts; the supremum equality is not stated there | C02 |

- Source locators checked against a text: Serfaty Lemma 2.1 (`Serfaty2024` lines 1057–1058, range `d−2 ≤ s < d`); through `DOSW2021` (arXiv:2104.03733), Landkof p. 139 for the mass form of capacity (line 135), p. 115 and Theorem 1.29 (lines 552, 646).
- Library declarations opened: `limsup_measure_le_of_tendsto_integral_compactlySupported` and `IsCompact.measure_le_of_tendsto_integral` in `TauCeti/MeasureTheory/Measure/Vague.lean` at the pin (the reworded "bounds for the masses of compact sets" is right); `RieszCapacity.lean` absent at the pin; on Tau Ceti main it declares `capacity_ne_zero_iff`, `capacity_eq_zero_iff`, `capacity_mono`, `energy_cond_le`, `capacity_eq_iSup_isCompact`.
- Names: the 31 full proposed names in the module docstring, and the five abbreviated closure names, all occur in the README.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: succeeds, 25 `sorry` warnings and nothing else. The two new theorems are not of one-tactic shape (decided by reading); their elaborated signatures agree with the README items.
- Automatic checks: all passed.
- Changes outside the folder: only `TauCetiRoadmap/CapacityAndFinePotentialTheory/README.md`, the pull request's own Scope bullet.

Overlap check: read CapacityAndFinePotentialTheory, NewtonianPotentialAndKelvinTransform, ProjectionsSlicesAndKakeya (main) and CoulombAndRieszGases (open, the consumer); owners as in the previous review (`capacity s`: ProjectionsSlicesAndKakeya §1.1; `α = 2` and `rieszKernel`: CapacityAndFinePotentialTheory; external fields: CoulombAndRieszGases); nothing else shared. The consumer's pull request is stacked on this one's earlier head `1630cd8` and so conflicts in CapacityAndFinePotentialTheory's README; the description states the order (the consumer builds on this pull request), so the consumer is rebased.

Source independence: changed passages only; 2 passages compared with 2 sources (Serfaty, Dragnev–Orive–Saff–Wielonsky), none shared; largest share Landkof, 83 of 87 locators, whose text and table of contents could not be read; no layer added, removed or reordered.

Research link: The energy principle, the ball's equilibrium measure and the domination principle are what Dragnev–Orive–Saff–Wielonsky (arXiv:2104.03733) and Serfaty, *Lectures on Coulomb and Riesz gases* (2024, Theorem 2.1) use for Riesz equilibrium problems with external fields; rests on the README's Downstream section and on both texts as read.

## Not verifiable

- Landkof, *Foundations of Modern Potential Theory*: paywalled, no legal copy found. The locators this change edits ("Theorem 2.3 and Remark, pp. 138–139" beyond p. 139; "Lemmas 2.7–2.8 and Corollary to Lemma 2.5, pp. 150–152"; "Lemma 1.3 and Theorem 1.17") were not checked against the text; the mathematics of the items was.
- The README's remark that Landkof, p. 401, has "superharmonic" for "subharmonic".

## Source issues

- none

## For the human reviewers

- **Not tested.** Landkof (83 of 87 locators) could not be read: neither its wording nor its table of contents was compared with the README; a handful of locators were confirmed through arXiv:2104.03733.
- **Pin.** `TauCetiRoadmap/RieszPotentialTheory/Suggested.lean` copies `energy` and `capacity` from a Tau Ceti file newer than the pinned revision; whether to bump the pin instead is yours to decide.
