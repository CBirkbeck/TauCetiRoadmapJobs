# Review of MetricUltraproductsOfNormedRings (pull request #7675 at 75a120d)

**Verdict:** accepted

**Summary.** Accepted: the 24 lines changed since `bab5dad` rebuild the ring structure `inftyRingOfMemℓp` against the current Mathlib pin without changing what it is, and the contracts sentence that describes the construction is true; `Suggested.lean` elaborates with its twelve `sorry` warnings only, and no statement changed. The one small correction of the previous review is repaired. There are no findings, three small corrections and no format notes. What is left to a human is unchanged: the weight of the unrefereed Lean development that alone carries Layer 4 and §6.5.

## C01 — The needs line of §2.1 still names `Subring`, which the construction no longer uses

In §2.1 the `*Needs:*` line (README line 436) lists Mathlib "`Memℓp`, `Memℓp.infty_mul`, `Subring`, `TwoSidedIdeal`". At this head `inftyRingOfMemℓp` is no longer the ring of a `Subring` of the pre-`lp` product: it is pulled back along the coercion to families by `Function.Injective.ring`, with `Memℓp.nsmul` and `Memℓp.zsmul` for the casts, as the Mathlib bullet of `## Exact supplier contracts` now says (lines 1603–1605). The two lists therefore disagree on what the ring structure rests on. The needs line would agree with the contracts as: "`Memℓp`, `Memℓp.infty_mul`, `Memℓp.nsmul`, `Memℓp.zsmul`, `Function.Injective.ring`, `TwoSidedIdeal`".

## C02 — The scope section points to ContinuousRankLatticesAndFiltrations §§11.4–11.5, which that roadmap does not have

In `## Scope and ownership` (README lines 1548–1549): "Ultraproducts of continuous rank lattices and of measured systems are ContinuousRankLatticesAndFiltrations §§11.4–11.5". ContinuousRankLatticesAndFiltrations is on `main`, and its Layer 11 there has the sections 11.1 (rank-preserving morphisms and actions) and 11.2 (lax morphisms) only; the word "ultraproduct" does not occur in its README. A reader who follows the pointer finds nothing. It is a pointer to a neighbouring object, not a supplier citation, and no statement here rests on it. Either drop the clause, keeping the one on ContinuousRankLatticesAndFiltrationsPartII §6.2 (rescaled ultralimits, present at the head of that open roadmap), or name the section that does state those ultraproducts if one exists.

## C03 — The description still treats LengthSpacesAndPointedLimitsDictionary as an open supplier

In the description's paragraph on dependencies: "Roadmaps on main are cited by name. Of the other roadmaps the README names, only LengthSpacesAndPointedLimitsDictionary, the supplier in the merge order, is a prerequisite". LengthSpacesAndPointedLimitsDictionary is now on `main` (its §1.7, "Ultralimits of pointed metric spaces", is there), so it is one of the roadmaps on main, and no roadmap outside main is a prerequisite; the sentence before it, "The open pull requests that must merge first are in the merge order below", now refers to none. The text would be right as: "Every prerequisite is on main (LengthSpacesAndPointedLimitsDictionary among them) and is cited by name and section. The other roadmaps the README names are consumers (…), the roadmaps that state the end goals, or owners of neighbouring objects named in the scope section; none is a prerequisite."

## Previous findings

The previous review, of `bab5dad`, had no finding (R); its one small correction is accounted for here.

- C01 — repaired: "Of the other roadmaps the README names, only LengthSpacesAndPointedLimitsDictionary … is a prerequisite; the rest are consumers …, the roadmaps that state the end goals, or owners of neighbouring objects named in the scope section." (Its clause on the one prerequisite is now out of date: C03.)

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| `inftyRingOfMemℓp` (new body): ring structure of `lp B ∞` with identity the family of identities | `‖1‖ = 1` at every index; zero rings; `B_n = ℝ` normed by `c_n|·|`, `sup c_n < ∞` | `NormOneClass`: the `example` against `lp.inftyRing` closes by `rfl` at this pin. Zero rings: `1 = 0`, norms `0`, bounded. `c_n|·|`: `‖(m : B_n)‖ = m·c_n ≤ m·sup c`, `f^0 = 1` bounded by `h1`, `f^(n+1) = f^n · f` bounded by `Memℓp.infty_mul` | same object as before; multiplication is `lp`'s own, so `nullIdeal B F` stays a two-sided ideal for it (`isUnit_mk_nullIdeal_iff` elaborates unchanged) |
| Contracts, Mathlib bullet: the structure is built from `Memℓp.infty_mul`, `Memℓp.nsmul`, `Memℓp.zsmul`, `Function.Injective.ring` along the coercion | the body of the definition; Mathlib at the pin | powers use `infty_mul`; `NatCast`/`IntCast` use `h1.nsmul n`, `h1.zsmul z`; the structure is `DFunLike.coe_injective.ring …`; all four names exist (`Analysis/Normed/Lp/lpSpace.lean`, `Algebra/Ring/InjSurj.lean`) | sentence true |
| `nullIdeal` (proof terms only): `‖(a*b) i‖ ≤ ‖a i‖‖b i‖` | `lp.infty_coeFn_mul` at the pin | deprecated alias of `FunLike.coe_mul` (since 2026-11-27); the proof now uses the latter; carrier and type unchanged | no change of statement |

The rows for the untouched statements stand as in the previous review, of `bab5dad`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (not a needs line; untouched) | ContinuousRankLatticesAndFiltrations §§11.4–11.5 | no: Layer 11 on main has 11.1 and 11.2 | — | C02; a neighbour pointer, nothing rests on it |
| §§3.7, 5.5 (untouched) | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, now on main | yes | as in the previous review |

- Changed passages read: 1 in the README (the Mathlib bullet of the supplier contracts), 2 in `Suggested.lean` (two proof terms of `nullIdeal`, the body of `inftyRingOfMemℓp`); no statement, signature, docstring, heading or `*Needs:*` line changed.
- Elaboration of `TauCetiRoadmap/MetricUltraproductsOfNormedRings/Suggested.lean` at this head: 12 warnings, all `declaration uses sorry`; no error; no `set_option`; the `rfl` example passes.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 159 roadmaps, 1120 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Library declarations opened at the pin: `Memℓp.nsmul`, `Memℓp.zsmul`, `lp.infty_coeFn_mul` (deprecated alias), `lp.inftyRing` (`Mathlib/Analysis/Normed/Lp/lpSpace.lean`), `Function.Injective.ring` (`Mathlib/Algebra/Ring/InjSurj.lean`).
- Outside the folder: no file changed against the merge base with `main`; `metadata.toml` has `core = true` with topic `math.FA`; no fingerprint of a unit on main changes.
- Pull request text: title, summary block and prose compared with this head; they agree with it except for the dependency sentences of C03.
- Source locators: none in the changed passages; the seeded sample does not fall in them.
- Filed text: none found.

Overlap check: read LengthSpacesAndPointedLimitsDictionary, ResolutionInPositiveCharacteristicPartV, MeasurableCardinalsAndUltrapowers, ContinuousRankLatticesAndFiltrations and ContinuousRankLatticesAndFiltrationsPartII; nothing shared. The change adds no object.

## Filed text

Filed text: none found.

## Not verifiable

- BBHU08: no legally readable copy; its four locators stay unchecked (untouched by this change).
- The description's sentence on AI assistance is a statement about the process that the files do not show.

## Source issues

- none

Source independence: changed passages only: 3 passages compared with 0 sources (they cite none; they name Mathlib declarations), none shared; the change adds, removes or reorders no layer, so the arrangement stands as compared before (largest share OAI26lib, 21 of 66 locators; contents independent).

Research link: Banach-space ultraproducts (Heinrich, J. reine angew. Math. 1980), continuous model theory (BBHU08; Farah–Hart–Sherman), ultraproducts of valued fields (Hils–Ludwig, J. Symb. Log. 2026). In the repository, PressureLawsAndTaggedPacketsPartIII §1.1 (open) cites nine sections here, and the planned parts of ResolutionInPositiveCharacteristic are to use Layers 3, 5 and 6.

Scope: in scope by a maintainers' decision — reduced products and metric ultraproducts are refereed mathematics (HEI80, HL22), but the unit criterion, spherical completeness, the embedding of §6.3, profile compactness and p-basis distortion are carried only by the unrefereed OpenAI `openai/math` development, which Decision 1 admits; the filter-level form of §5.5(a), beyond that development's ultrafilter form, is covered by the maintainer's decision on this pull request.

## For the human reviewers

- Layer 4 and §6.5 have no refereed source: only OAI26lib carries them. The mathematics was recomputed in an earlier review and is sound; whether Decision 1 is meant to cover whole layers is a maintainers' judgement.
- §5.5(a) for every countably incomplete proper filter is proved in no cited source; the route in the README was checked step by step in an earlier review and is complete.
- BBHU08 was not read; its four locators are unchecked.
