# Repair of the design review of DeckDescentForLocalCohomology, round 2

One review (`REV-DESIGN-DeckDescentForLocalCohomology`): one finding (F01, P2), four small corrections
(C01–C04) and three format notes (N01–N03). The review's text calls its finding both F01 and R01; it is
settled once here as F01. Files changed: `packages/DeckDescentForLocalCohomology/design/README.md`,
`packages/DeckDescentForLocalCohomology/design/plan.json`, `packages/DeckDescentForLocalCohomology/sources.toml`.

## F01 (P2) — applied

Old → new. §5.1: "If `G` is compact, `J_F` is finite" → "If `G` is a compact topological group
(separately continuous multiplication suffices), `J_F` is finite", plus finiteness for compact `D`.
§5.3: "Then `J_F` is finite, `D` being a compact topological group (§5.1)". §5.4: new hypothesis "`J_F`
finite". §6.3 route: "`J_F` is finite by §5.1, `G` being compact". Two negative-control Checks.

Evidence that the finding is right. The filed text, its §5 (board issue 50363), says "Finiteness of
`J_F` is required in (c) and (d); it holds there if the topological group `G` is compact"; the design
dropped the hypothesis from (d) = §5.4, whose setting (§§2.3, 4.2) has no compactness, and whose notion
of goodness (§3.2) rests on cuts, defined in §3.1 only for finite `J`. Both counterexamples recomputed:

- `D = G = ℤ × Ẑ` (`ℤ` discrete), `ι = id`, `deg` the second projection, `F = 0 × Ẑ` (open, normal),
  `W = ℤ × ℤ` (so `w(W) = deg⁻¹(ℤ)`): `ker(deg) = ℤ × 0`, `K_F = (ℤ × 0) ∩ (0 × Ẑ) = 0`, and the image of
  `ker(deg)` in `G/F ≅ ℤ` is all of it, so `J_F ≅ ℤ`.
- `G₀ = ℤ` with open sets the sets missing `1` and the cofinite sets: a topology (unions and finite
  intersections checked), compact (an open set containing `1` is cofinite), `{0}` open of infinite
  index; translation by `−1` is not continuous (preimage of `{0}` is `{1}`, not open). With
  `D = G = G₀ × Ẑ` and `F = {0} × Ẑ`, `G` is compact and `J_F ≅ ℤ`. Mathlib
  `Subgroup.quotient_finite_of_isOpen` (Mathlib/Topology/Algebra/OpenSubgroup.lean:320) assumes
  `[SeparatelyContinuousMul G] [CompactSpace G]`, which this `G` lacks.

The repair follows the review's smallest change, with one addition: §5.1 also proves finiteness for a
compact topological group `D` (`ker(deg)` is closed in `D`, `deg` being continuous into the Hausdorff
`Ẑ`, hence compact; `K_F = ker(deg) ∩ ι⁻¹(F)` is open in it; `ker(deg)/K_F ≅ J_F` is the first isomorphism
theorem for `d ↦ ι(d)F` on `ker(deg)`), so that §5.3, which assumes `D` compact and not `G`, cites §5.1
for it instead of repeating the argument. §5.4's hypothesis is stated as the filed text states it
("finiteness of `J_F` is required"), with the pointer to §5.1 for when it holds.

Pattern: every use of `J_F` was read (README lines of §§1 Summary, 3 Examples, 5.1–5.4, 6.3). §5.2 needs
no finiteness (descent data in §3.1 are defined for any group `J`); the Summary and the Examples of
Layer 3 speak of the instances with compact `D` and `G`, where `J_F` is finite. §6.3's route now says
why the finiteness hypothesis of §5.4 holds there. `plan.json`: targets 5.1, 5.3, 5.4 restated
(hypothesis `J_F finite` on 5.4; `target:5.1` added to the prerequisites of 5.3 and 5.4; tests
`compact_topology_not_enough` and `infinite_inertia`).

## C01 (small correction) — applied

Old → new. *Needs:* of §5.4 gains §5.1; of §6.2 gains §4.1; of §6.3 gains §§2.5, 4.1 and 4.3. In §7.2
the sentence "As a consequence drawn here, when `deg` is onto, (S3) is also an instance of §7.1 …" leaves
the statement and becomes a paragraph "For comparison, and not used by the route: …" after the route.

Each addition was checked against the text: §5.4 uses the choices of §5.1; §6.2 uses `Y⁻¹ = 0` by §4.1;
§6.3 states (3) and (4) with §§2.5 and 4.3 and its route uses §4.1. The §7.2 sentence is kept as a
comparison rather than put on the needs line, so that §7.2 (and through it §§7.3 and 8.4) is not
scheduled behind ProfiniteCohomology §7.4 and PadicPeriodRings §0.1, which its route does not use.
The Dependencies paragraphs of Layers 5 and 6 and the `prerequisites` of plan targets 5.4, 6.2 and 6.3
follow; plan target 7.2 drops the sentence from its statement. §5.3 also gains §5.1 (F01).

## C02 (small correction) — applied

Old → new. §8.1 route: "the product is procyclic, so its subgroup of index `n` is `n` times the product"
→ the direct index count: `nA ⊆ U`, `nA = ∏ ℓ^(v_ℓ(n)) ℤ_ℓ`, `[A : nA] = ∏_(ℓ∈S, ℓ∣n) ℓ^(v_ℓ(n))` divides
`n` and is divisible by `n = [A : U]`, so `U = nA`.

The step needs no cyclicity: only the order of `A/nA`. Inputs named on the needs line and in the
contracts from Mathlib: `AddSubgroup.nsmul_index_mem` (the additive form of `Subgroup.pow_index_mem`,
Mathlib/GroupTheory/OrderOfElement.lean:1217), `PadicInt.unitCoeff_spec` (PadicIntegers.lean:433),
`PadicInt.ker_toZModPow` (RingHoms.lean:459), `ZMod.ringHom_surjective` (Data/ZMod/Basic.lean:1136);
`PadicInt.ideal_eq_span_pow_p`, which the filed text names for one prime, stays. Plan target 8.1's
prerequisites follow.

## C03 (small correction) — applied

Old → new. Summary: "as LeadingTermsOfLFunctionsOfAbelianVarieties states it" → "as the planned roadmap
… is to state it"; "carried out by LocalComparisonAndStableLengths, …" → "which the planned roadmaps … are
to carry out". Downstream consumers: each entry says "planned roadmap(s)" and "is to"; "the manuscript
S2" → "OAI26SAC2".

Verified: none of the four names is a folder of the content repository (main c36cd47), a line of the
merge order, a package on the board, or a line of the open roadmap pull requests' index. The filed
text names all four ("Parts of the family that use this one", and the end goal), so they stay. Plan
`consumers[].what` now begin "planned roadmap:".

## C04 (small correction) — applied

Old → new. `sources.toml`, entry Fust2022: `year = 2021` → `year = 2022`, the year of the journal
volume (Münster J. Math. 15 (2022)) and of the arXiv v2 read (21 January 2022), as the key and the
README's reference already have it.

## N01 (format note) — applied

Old → new. "The filed form" (§1.2, §7.2, §7.3(b), §8.4(b)), "the filed forms" (opening of Layer 7), "the
filed text records it as" (§6.4) and "a filed statement" (Conventions, Statuses) → "the case §1.3 uses",
"the form (with `G` also second countable) which the formal source states", "a consequence of §6.3", "a
form of the formal source".

Each replacement was checked: OAI26lib states the second-countable forms (theorems `sourceGood_disc`
and `sourceGood_laur`, cited in §§7.3 and 8.4, and the opening of Layer 7 already said the formal source
assumes second countability); the `S = K` case of §1.2 is the one §1.3 applies. Plan statements 1.2,
7.3.b and 8.4.b follow.

## N02 (format note) — applied

Old → new. The nonarchimedean local field of Layer 8 is `E` instead of `K` (the opening of Layer 8,
`D = Field.absoluteGaloisGroup E`; the third Check of §8.3; §8.4(b); the Examples of Layer 8), so that `K`
is only the acting group of Layer 1 and the subscript of `K_F`. The letter `E` was unused in the README.
Plan test and locator strings of 8.3, 8.4 and 8.4.b follow.

## N03 (format note) — applied

Old → new. §5.4 gains a **Checks.** list with the negative control `D = G = ℤ × Ẑ`, `ℤ` discrete,
`F = 0 × Ẑ`, `W = ℤ × ℤ`: `K_F = 0`, `J_F ≅ ℤ`, cuts and goodness undefined, `G` not compact. §5.1 gains the
second instance of the review (compact topology that is not a group topology) as its third Check.

## Supplier citations of the changed sections

Only §5.4 among the changed sections cites another roadmap; its citation is unchanged and names a
section the package adds (planned addition `coinduced-infinite-cyclic-quotient`).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | CohomologyOfGroups Layer 1 (its section on coinduced objects over an infinite cyclic quotient; expected §1.7) | Layer 1 "conjugation, quotient actions and permutation modules" on main (c36cd47), last unit §1.5; §1.7 is the planned addition, listed under Exact supplier contracts | yes, as planned: on the `J`-fixed part of a product over `Q` with `J` finite normal and `Q/J` infinite cyclic, `ρ(φ) − 1` is split epi with diagonal kernel, and the coset-representative projection is a cut | `J` finite is a hypothesis of the planned statement, which is why §5.4 now assumes `J_F` finite |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.1 finiteness, compact `G` | `G₀ × Ẑ` with the topology above; `Ẑ × ℤ/3`, `F = Ẑ × 0` | first: `G` compact, `J_F ≅ ℤ` (translation by `−1` discontinuous, so no group topology); second: `G/F ≅ ℤ/3`, `J_F ≅ ℤ/3` | holds once "topological group" is said | sentence restated, Check added |
| §5.1 finiteness, compact `D` | `D = Ẑ`, `deg = id`; `D = Ẑ × ℤ/3`; `D = ℤ × Ẑ` (not compact) | `ker(deg) = 0`, `J_F = 1`; `ker(deg) = 0 × ℤ/3`, `K_F = 0`, `J_F ≅ ℤ/3`; third: `ker(deg) = ℤ × 0` not compact, `J_F ≅ ℤ` | holds; hypothesis needed | added |
| §5.3 with `J_F` finite | `D = G = Ẑ` (trivial `J_F`); `D = G = Ẑ × ℤ/3` | cut = identity; `J_F ≅ ℤ/3`, three marked cosets, conjugate cuts disjoint | holds | clause added |
| §5.4 with `J_F` finite | `D = G = ℤ × Ẑ`, `F = 0 × Ẑ`, `W = ℤ × ℤ`; §6.3 worked example (`D = G = Ẑ`) | `K_F = 0`, `J_F ≅ ℤ`, no cut; worked example `J_F = 1`, `Q = ℤ`, shift with section `σ` | excluded by the hypothesis; example holds | hypothesis and Check added |
| §6.3 route | `D, G` compact topological groups | `J_F` finite by §5.1 (either clause), so §§5.3, 5.4 apply | holds | route sentence |
| §8.1 route | `S = {2, 3}`, index 6; `S = {2}`, index 4 and 3; `S = ∅`; `S` infinite | `A/6A ≅ ℤ/2 × ℤ/3`, order 6, `U = 2ℤ₂ × 3ℤ₃`; `A/4A ≅ ℤ/4`, `U = 4ℤ₂`; index 3 impossible (`[A : 3A] = 1` not divisible by 3); `A = 0`, `n = 1`; `∏ ℓℤ_ℓ` has index `∏ ℓ`, infinite | holds | route replaced |
| §7.2 without the §7.1 sentence | — | statement and route unchanged; the §7.1 comparison is kept as prose | holds | sentence moved |
| Layer 8 with `E` | §8.3 Check, §8.4(b), Examples | `E = ℚ_p`, `M = ℤ/ℓ`: `H¹(Cov_F) ≅ ℤ/ℓ`, unchanged | holds | letter only |

## Checks

Dependency check (`gate --candidate … --only DeckDescentForLocalCohomology`), after the edits:

```
candidate: DeckDescentForLocalCohomology is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1123 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections … --name DeckDescentForLocalCohomology`), after the edits:

```
sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failures were listed for this round. A design has no `Suggested.lean`, so no elaboration was run.

## Maintainer notes

- No name another roadmap cites changed. The section ids are unchanged; the planned additions
  (CohomologyOfGroups §§1.6, 1.7, SpectralSequencesAndConvergencePartII §1.6) and the `gaps` entries are
  unchanged.
- The review's question for the author (whether Layer 1 should say where it belongs, as §7.1 does) is
  no finding, and nothing was changed for it: the filed text calls Layer 1 a general result stated here,
  nearest roadmap ProfiniteCohomology §3.2.
- The four consumer roadmaps exist nowhere yet; the README now calls them planned.

## Beyond the filed text

- §5.1: finiteness of `J_F` when `D` (not only `G`) is a compact topological group, used by §5.3.
- Checks: the compact-topology counterexample in §5.1 and the infinite-inertia counterexample in §5.4.
- §8.1: the route by counting the index of `nA`, with the Mathlib inputs named.

## Doubts about the filed text

None. The filed hypothesis on `J_F` (its §5) is the one F01 restores.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 (cover cochains; relative cochains, homotopy along a retraction) | §1.2 | reworded (the `S = K` case is named as the case §1.3 uses; statement unchanged) |
| §5 (finite inertia quotient; (a) choices, (c) source, (d) target) | §§5.1, 5.3, 5.4 | same: the filed requirement "finiteness of `J_F` is required in (c) and (d); it holds if the topological group `G` is compact" is now carried by §5.4's hypothesis, §5.1's sentence and §5.3's clause (F01) |
| §7 (deck comparison theorem and its consequences) | §§6.3, 6.4 | reworded (route of §6.3 says why `J_F` is finite; status line of §6.4) |
| §8 (integral mode) | §§7.2, 7.3 | reworded (second-countable forms named as the formal source's; the §7.1 comparison moved out of §7.2's statement) |
| §9 (Laurent mode, with the general results on open subgroups and on inertia) | §§8.1, 8.3, 8.4 | reworded (route of §8.1; field letter `E`; §8.4(b) wording); statements unchanged |
| Why it matters for the library (end goal, family) | Summary, Downstream consumers | reworded: the end-goal roadmap and the family members are said to be planned |
