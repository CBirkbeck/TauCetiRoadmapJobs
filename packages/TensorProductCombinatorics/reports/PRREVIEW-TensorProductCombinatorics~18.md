# Review of TensorProductCombinatorics (pull request #5317 at 685601b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `5c5a00d`, and a check of the pull request's title and description against this head. The previous review had no findings; its two small corrections on the change are repaired correctly (§8.2 now names the semistandard evacuation of SchurWeyl §7.2, and the `Suggested.lean` docstring gives the right reason for leaving §2.7 unstated), and the title and description agree with the head. Accepted, with three small corrections and no format notes, none blocking: all three are the previous review's points on untouched text, which this change does not address. Nothing is left for a human to decide.

## C01 — Untouched text: the pinned Tau Ceti proves §2.3's four statements, but the README names none of the declarations and `Suggested.lean` restates the four with `sorry`

A reader cannot tell from the roadmap that its hive model of the Littlewood–Richardson rule is already in the library. At the pin, `TauCeti/Combinatorics/Hive/Multiplicity.lean` proves `TauCeti.Hive.schur_mul_eq_finsum_hiveCount`, `TauCeti.Hive.finrank_hom_eq_hiveCount`, `TauCeti.Hive.hiveCount_comm` and `TauCeti.Hive.finrank_invariants_eq_hiveCount`, the statements of §2.3's bullets; the README has no *In Tau Ceti:* line, and `TauCetiRoadmap/TensorProductCombinatorics/Suggested.lean` still states the four (lines 365–398). A separate change would give each completed item an *In Tau Ceti:* line naming its declarations and take the restatements the pin proves out of `Suggested.lean`.

## C02 — Untouched text: the last clause of the first Check of §7.2 gives the factor for the generator convention iH as 2π, but it is 1/(2π)

The clause is on line 1738 ("would scale the image by 2π and flip it"). A Hamiltonian is linear in its generator and iH = −(1/(2π))·(−2πiH), so if −2πiH for H = diag(1,0) has a Hamiltonian of range 1, as the Check says, that of iH has range 1/(2π), with the sign reversed. A separate change would read "would scale the image by 1/(2π) and flip it".

## C03 — Untouched text: §2.3 cites RootSystems Layer 5 for a type-A model in the sum-zero hyperplane of ℚ^(r+1), but RootSystems states no such model

An implementer of §2.3's root-coordinate map would look in RootSystems Layer 5 for the model to compare with and not find it. The sentence is on lines 778–779 ("its `A r` convention uses ℚ^(r+1)"), repeated in the RootSystems entry of the supplier contracts. As the previous review found, RootSystems Layer 5 is the base stabilizer, oriented diagrams and integral data, and type A appears only in its §3.2. A separate change could cite RootSystems §3.2 for type A and state GLₙ's sum-zero root model in §2.3 itself.

## Previous findings

- none: the previous report (of `5c5a00d`) had no findings. Its small corrections are accounted for here.
- C01 of that report — repaired: the docstring now reads "the overgroup carriers and the external representation are ClassicalGroups Layer 6A's, declared only in that roadmap's file, which this file cannot import".
- C02 of that report — repaired: §8.2 reads "prove its equality with the semistandard evacuation of SchurWeyl §7.2 on entries below n (rotation by 180°, complement i ↦ n−1−i, rectification)"; the contract entry names it too.
- C03 of that report — not repaired (untouched): carried as C01 above.
- C04 of that report — not repaired (untouched): carried as C02 above.
- C05 of that report — not repaired (untouched): carried as C03 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §8.2: Bender–Knuth composition equals SchurWeyl §7.2's semistandard evacuation on entries below n | n = 2, shapes (1), (2) | `s₁`: 0 ↔ 1; 00 ↦ 11, 01 ↦ 01. Rotate, complement i ↦ 1−i, rectify: same three values | holds; agrees with §8.2's second and third Checks | none |
| Same statement | n = 3, shape (2,1), T = 00/1 | `s₁(s₂s₁)`: 00/1 → 01/1 → 02/2 → 12/2. Evacuation: rotate to ·1/00, complement to ·1/22, two slides give 12/2; content (2,1,0) ↦ (0,1,2) | holds | none |
| §8.2 and contract entry: standard evacuation is the semistandard one on content (1ⁿ) (SchurWeyl §7.11, item 3) | T = 0 2 / 1, n = 3 | SchurWeyl §7.11's Check: rotate and complement to ·1/02, rectify to 0 1 / 2 = evac(0 2 / 1), as two slides give | holds | none |
| Contract entry: semistandard evacuation is a shape-preserving involution reversing the content (§7.2) | `Fin 2`, 0 0 / 1 | image 0 1 / 1, content (2,1) ↦ (1,2), as SchurWeyl §7.2's Check; applied twice returns 0 0 / 1 | holds | none |
| `Suggested.lean` docstring on §2.7 | ClassicalGroups `Suggested.lean`; pinned Tau Ceti | `DiagonalOvergroups.scalarDiagonal`, `determinantEqual`, `external` declared there; no such declaration in the pinned Tau Ceti | reason is true | none |
| §2.3 headlines restated with `sorry` (untouched) | n = 2, λ = μ = (1,0) | γ = (2,0), (1,1): hive count 1 each; 3 + 1 = 4 = 2·2; four theorems proved at the pin | holds; proved at the pin | C01 |
| §7.2, first Check (untouched) | generator −2πiH against iH | iH = −(1/2π)(−2πiH): range 1/(2π), flipped; text says 2π | factor inverted | C02 |
| §2.3 root model against RootSystems (untouched) | Layer 5 against the README's sentence | previous review: Layer 5 holds no sum-zero model; sentence unchanged at lines 778–779 | supplier does not state it | C03 |

The rows of the previous review for untouched statements stand as in that review, of `5c5a00d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.2 | SchurWeyl §7.1 | yes | yes | skew carrier, slides, rectification; unchanged citation |
| §8.2 | SchurWeyl §7.2 | yes | yes | semistandard evacuation on `Fin d`: rotate inside the bounding rectangle, complement i ↦ d−1−i, rectify; shape-preserving involution reversing content; standard evacuation |
| §8.2 | SchurWeyl §7.11 | yes | yes | item 3: on standard tableaux with n cells `evac_n` is the standard evacuation |
| §8.2 | ClassicalGroups Layer 6 | yes | yes | unchanged citation; Gelfand–Tsetlin bases |
| Supplier contracts, SchurWeyl §§7.2, 7.11 | SchurWeyl §§7.2, 7.11 | yes | yes | the added clause restates §7.2's definition and §7.11's item 3 |
| `Suggested.lean` docstring, §2.7 | ClassicalGroups Layer 6A | yes | yes | carriers and `external` declared in that roadmap's `Suggested.lean` |

- Change since `5c5a00d`: 18 lines (13 added, 5 removed) in `README.md` (§8.2, the SchurWeyl contract entry) and the module docstring of `Suggested.lean`; no heading, layer, item or Lean declaration added or removed. Against `main` the pull request changes nothing outside the seven folders it owns.
- Source locators checked: 1. The sampled §8.2 falls in the change; its evacuation rests on SchurWeyl §7.2's locator, Lenart, arXiv:math/0509200v6, §2.4, pp. 6–7, which gives the three steps (rotate, complement by the longest element, rectify by slides) at Lenart lines 280–294. The other sampled targets lie in untouched text.
- Library declarations opened at the pin: the four `TauCeti.Hive.*` theorems of `TauCeti/Combinatorics/Hive/Multiplicity.lean` (for C01); a search of the pinned Tau Ceti for the diagonal-overgroup carriers found none.
- Cross-roadmap citations resolved: the 6 rows above, against SchurWeyl at this head and ClassicalGroups (on `main`). No open pull request drops an id this roadmap cites, and this one drops none.
- Dependency check: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 22 `sorry` warnings, no error and no other warning. The worker's automatic checks all passed (one note of form on `import Mathlib`, not raised).
- Pull request text against the head: the title (11 = 6 citations + 5 closed against PDE); "6 gap declarations become ordinary citations" (five distinct tokens leave this folder, three on material `main` had, plus one in YangMillsConnectionsAndCaloricGauge); "README files (7)" and the two module docstrings; the SchurWeyl §§7.10, 7.11 row; the sentences on §8.2, the contract entry, the §2.7 docstring, the removed Downstream-consumers bullet and the Layer 6A entry; the generated `STATUS.md` left as found. None is contradicted and no change to this folder goes unstated. The description has no summary block.

Overlap check: read ClassicalGroups, SchubertGeometry, KacMoody. The diagonal overgroups and their restrictions belong to ClassicalGroups Layer 6A, which §2.7 cites: one owner. Semistandard evacuation belongs to SchurWeyl §7.2, which §8.2 now cites instead of building. SchubertGeometry and KacMoody share nothing the change touches. No open pull request conflicts with this one inside this folder.

Source independence: changed passages only; 3 passages (§8.2, the SchurWeyl contract entry, the docstring clause) compared with 1 source (Lenart, §2.4), none shared: the three-step parenthesis is forced by the definition. Largest share of locators: Henriques–Kamnitzer, 23 of about 90 mentions. Contents not compared: the change adds, removes and reorders no layer.

Research link: The roadmap builds the hive, honeycomb and puzzle models behind the saturation theorem (Knutson–Tao 1999), the facets of the Littlewood–Richardson cone and Fulton's conjecture (Knutson–Tao–Woodward 2004), the octahedron-recurrence proof of the rule (Knutson–Tao–Woodward 2004) and the crystal commutor (Henriques–Kamnitzer 2006). Rests on the README's summary and references.

## Not verifiable

- Fulton, *Young Tableaux*, §§9–10 (cited by §6.5) and chapters 1–3, §§5.1–5.3: no legal copy online; the README says so itself. Untouched by this change.

## Source issues

- none

## For the human reviewers

- none
