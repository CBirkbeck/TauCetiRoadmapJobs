# FIX-RT-InterpolationAtRetainedPlaces~2: repair of red-team round 2

This round settles the two red-team reviews of `packages/InterpolationAtRetainedPlaces` at head 1499469 (passes a and b). Both accept the roadmap and raise no finding (no R or F item).

What they raise:
- pass a: four small corrections (C01–C04) and two format notes (N01–N02);
- pass b: two small corrections (C01–C02) and two format notes (N01–N02).

Every item is checked against the cited sources and applied. One part of 2b/N02 needs nothing now (its section says why). No mathematical statement changes. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, `additions/` and `design/plan.json` are unchanged.

## RT-InterpolationAtRetainedPlaces~2a/C01 (small correction) — applied

Confirmed: OAI26lib Probe/Value.lean has `limit` (OAI26lib file line 81). It assumes coupons at every mesh and prism with r − err·c, and its bound #(L × B)·k·(log p·h) − r has no (1 + err) and no μ. That is the passage to the limit, which 5.22 does not state. The Locators line of 5.22 now reads "(Value, Mesh.Coupon, Mesh.price)".

## RT-InterpolationAtRetainedPlaces~2a/C02 (small correction) — applied

Confirmed: RestrictionSpacesOfStationsPartIV §2.7 (open head) defines x, y ∈ T as forking when both are clean with coprime images in F. "Words with other meanings" has a new item *fork*:
- 3.14's family A : Gal → K^(L×L);
- the forks of RestrictionSpacesOfStationsPartIV §2.7, cited in 5.17, which are pairs of clean elements with coprime images in F.

## RT-InterpolationAtRetainedPlaces~2a/C03 (small correction) — applied

Confirmed:
- 4.15 uses ℝˢ (HyperfiniteLengthCategories §2.4, board design).
- 6.21 uses ★ (§2.5 (e)), "moderate at G" (HyperfiniteLengthCategoriesPartII §1.2(d)) and res (§2.6(b)).

The Dependencies changed as follows:
- 4.15: HyperfiniteLengthCategories §§2.4, 4.9–4.11.
- 6.21: HyperfiniteLengthCategories §§2.4, 2.5, 4.9–4.12 and HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 4.12.

The HyperfiniteLengthCategories contract gains §2.4 (ℝˢ) and §2.5 (★); the scope list follows.

## RT-InterpolationAtRetainedPlaces~2a/C04 (small correction) — applied

Neither OAI26lib Mail/Dispatch.lean nor Mail/Bundle.lean uses a fork or a focus. They use `prod_B`, `B_dvd` and `clean_B` (RestrictionSpacesOfStationsPartIV §3.10), and that section rests on §2.7. The filed citation "RSS-IV §§5–7" is kept. In the route of 5.17:
- (a) now names c_X = Π_σ β_X(σ) with each factor clean (§3.10);
- a new bullet says that §2.7 enters only through §3.10 and that no focus is used.

## RT-InterpolationAtRetainedPlaces~2a/N01 (format note) — applied

5.16, after the definition of Value: "In waves, extend and Value, L is any finite set of lanes; 5.18(b) and 5.19 take them on the lanes Gal × L."

## RT-InterpolationAtRetainedPlaces~2a/N02 (format note) — applied

- The Summary now reads "the performance that InterpolationAtRetainedPlacesPartV is to prove … on the stage data, racks and cold slots that InterpolationAtRetainedPlacesPartII to InterpolationAtRetainedPlacesPartIV are to build".
- The Boundaries say "are to apply", "is to prove", "is to prove them … to carry … to apply".
- The same pattern is repaired for GlobalAndLocalRegistersPartV, which is only a board triage: "to be constructed in" (Boundaries) and "that GlobalAndLocalRegistersPartV is to define" (comparison in 6.21).

## RT-InterpolationAtRetainedPlaces~2b/C01 (small correction) — applied

Confirmed:
- Sale.lean (Masked), Bundle.lean (`Letter.label`, `Letter.duo`) and Salvo.lean use `Track.act`.
- RestrictionSpacesOfStationsPartII §1.3(a) reads non-integral entries as 0.

Changes:
- A new item *act* says that act on wires is the act of 1.4 and that act on O_K^L is the act of that section (used in 3.14, 5.17(d), 5.18(b) and in Masked of 5.19).
- RestrictionSpacesOfStationsPartII §1.3 is added to the *Needs:* lines and the Dependencies of 5.17 and 5.18.
- The contract now reads "(…, 5.17–5.19)".

## RT-InterpolationAtRetainedPlaces~2b/C02 (small correction) — applied

Changes:
- 2.5: *Needs:* PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2.
- 1.1: PressureLawsAndTaggedPacketsPartXI §1.2, used by its point-model Check (that section's Checks: every map vanishes over the point model).
- 5.22: PressureLawsAndTaggedPacketsPartIV §1.1, whose (o) and (a) the "Zero digits" Check uses.

The Dependencies and the contracts follow. A script scan of every section found no other supplier section cited in a body and missing from its line, apart from the four suppliers the Conventions keep off the lines.

## RT-InterpolationAtRetainedPlaces~2b/N01 (format note) — applied

Both homonyms are confirmed at the open heads:
- ActivationOfProjectedProducts §3.8 defines Discount(v, X, Y, φ);
- ArithmeticTensorProductFormulaPartVII §2.4 defines a mark as a proposition with statistics.

The homonym list names both.

## RT-InterpolationAtRetainedPlaces~2b/N02 (format note) — applied, the second half needs no change now

The Conventions now cite "HyperfiniteLengthCategories §§2.4, 2.5 and 4.9–4.12 and its Conventions" and "HyperfiniteLengthCategoriesPartII §§1.2, 2.6 and 2.7 and its Conventions".

The note's second half is conditional on those roadmaps having a readable head. HyperfiniteLengthCategories (all three) and SimultaneousArithmeticRealization are still board designs only: `roadmaps resolve` finds them on neither main nor an open head. So the four *Needs:* lines keep the stated convention.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| *act* (Conventions) | over ℚ, one lane: A = (1/2), x = 2; A = (3), x = 2; on wires A(id) = 1/2, v(id) = 2 | act(A)x = 0 but A·x = 1; act(3)·2 = 6 = A·x; wire act = 1 | the two readings differ exactly off the integral matrices, as stated | new item |
| *fork* (Conventions) | 3.14's A = (1/2); RestrictionSpacesOfStationsPartIV pairs (β(i), 1), (β(i), β(i)) | the first is a family of matrices; (β(i), 1) forks (focus 1); (β(i), β(i)) does not (that section's Check) | distinct objects | new item |
| 5.16 Value on any finite lane set | k_D = 0 on I = Gal × L; K = ℚ (Gal × L ≅ L) | T^I is the only submodule containing (1, U^d)^I, length 0, so Value iff ρ ≤ 0 for every I; for ℚ the two lane sets agree | consistent with the Check of 5.16 and with 5.18(b), 5.19 | clause added |
| 5.17 route (a): c_X = Π_σ β_X(σ) | K = ℚ; m = 0; K quadratic Galois | c_X = β_X(id) = X_j^m; Π_σ 1 = 1 = X_j^0; c_X = β(j, σ₁)^m·β(j, σ₂)^m = X_j^m (RestrictionSpacesOfStationsPartIV §3.10) | agrees with both Checks of 5.17 | sentence added |
| 5.17 fork bullet | branch powers B_σ, B_τ, σ ≠ τ | §3.10 gives B_σ forks every Π_(τ∈s) B_τ with σ ∉ s; s = {τ} gives the pairwise forks | true | bullet added |
| 5.22 Locators | `price` against `limit` | `price`: #(L×B)·k_D·(h·log p·(1 + err) + μ) − r; `limit`: #(L×B)·k·(log p·h) − r with r − err·c at every mesh | only `price` is 5.22 | `Mesh.limit` dropped |
| new *Needs:* entries (1.1, 2.5, 5.17, 5.18, 5.22) and Dependencies (4.15, 6.21) | each cited section at its head or board design | PLTP-XI §1.2 Check: every map vanishes on point models; PLTP-V §1.2(b): ent prod = sum; PLTP-IV §1.1(o), (a): 0 ≤ T, Q monotone; RSS-II §1.3(a): act; HLC §2.4: αˢ; §2.5(e): ★; HLC-II §1.2(d): moderate; §2.6(b): res | each states what is used; no edge between roadmaps is new | lines extended |
| Summary and Boundaries tense | the five Parts, GlobalAndLocalRegistersPartV | `ls board/packages`: Parts II–V and GLR-V have no accepted text | "is to" matches the Downstream consumers | reworded |

The Checks of 3.14, 5.16, 5.17, 5.18 and 5.22 were recomputed against the changed text, and none changes. Two examples: the twist 2p₂ − p₁ with flare ≈ 12.693147 and e^(flare − 4) ≈ 5961.9; and the depth sum 0.720167 ≤ 0.752897.

## Supplier citations added this round

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | yes | Checks: over the point model every map vanishes |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | ent of decks; (b) ent prod = sum |
| 4.15 | HyperfiniteLengthCategories §2.4 | yes, board design | yes | (c) internal types, αˢ |
| 5.17 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | (a) coeff and act, act = A·x for integral A |
| 5.18 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | (a) as above |
| 5.22 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | (o) order on tests, (a) monotonicity of Q |
| 6.21 | HyperfiniteLengthCategories §2.4 | yes, board design | yes | internal types |
| 6.21 | HyperfiniteLengthCategories §2.5 | yes, board design | yes | (e) the quotation ★ |
| 6.21 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | yes | (d) moderate at G |
| 6.21 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | R_G, val, res |

## Checks

- `Suggested.lean` is unchanged. `lake env lean packages/InterpolationAtRetainedPlaces/Suggested.lean` exits 0 with only two warnings, "declaration uses `sorry`", at lines 57 and 70.
- `#check @` was run on all four declarations in one scratch copy:
  - `side : ℝ → ℕ`;
  - `log_card_le_mul_log_side` keeps `[Fintype I] [Fintype α] [Nonempty α]`, `Function.Injective f` and the distance bound;
  - `chunk : ℕ → ℝ → ℤ → ZMod (side (b − log m))`;
  - `eq_of_chunk_eq_of_modEq` keeps `0 < m`, the distance, the chunk and the congruence hypotheses.

  Each matches its README statement, and nothing changed.
- Dependency check: `depcheck: 160 roadmaps, 865 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line.
- Section check:
  - it read the citations against the open heads of PressureLawsAndTaggedPackets, its Parts III, IV, V and XI, RestrictionSpacesOfStations, its Parts II, IV and V, SimultaneousArithmeticRealizationPartII, SimultaneousFeasibilityOfPrices and GlobalAndLocalRegisters;
  - result: `sections: 0 finding(s) against ba42e0f26c35 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- `roadmaps resolve` gives the same six leads as before: HyperfiniteLengthCategories (all three Parts, board designs), SimultaneousArithmeticRealization, HyperfiniteLengthCategoriesPartV and GlobalAndLocalRegistersPartV. None is on main or an open head. The two new homonym citations resolve.

## For the maintainer

- No Lean name, section id or heading changed, so no other roadmap's citation is affected.
- The settled 1a/F01 (6.20(b)–(d) on SimultaneousArithmeticRealization) is untouched and stays with the human reviewers.
- Ownership against open pull requests was checked for the new citations only (homonyms by object), not again for the whole roadmap.

## Beyond the filed text

- The Conventions items *fork* and *act*, and two homonyms.
- The 5.16 clause on lane sets.
- Two route sentences in 5.17.
- *Needs:* entries:
  - PressureLawsAndTaggedPacketsPartXI §1.2 (1.1);
  - PressureLawsAndTaggedPacketsPartV §1.2 (2.5);
  - RestrictionSpacesOfStationsPartII §1.3 (5.17, 5.18);
  - PressureLawsAndTaggedPacketsPartIV §1.1 (5.22, not a filed section);
  - HyperfiniteLengthCategories §§2.4, 2.5 and HyperfiniteLengthCategoriesPartII §§1.2, 2.6 (4.15, 6.21 Dependencies).

## Filed text

| filed section | here | disposition |
| --- | --- | --- |
| Scope paragraph | Summary, Boundaries | reworded: Parts II–V and GlobalAndLocalRegistersPartV in the future tense; citations as filed |
| Notation paragraph | Conventions | same; *fork*, *act* and two homonyms added; hyperfinite citations signed |
| §1 | 1.1 | same; *Needs:* line gains PressureLawsAndTaggedPacketsPartXI §1.2 (filed citations kept) |
| §5 | 2.5 | same; *Needs:* line gains PressureLawsAndTaggedPacketsPartV §1.2 |
| §15 | 4.15 | same; Dependencies gain HyperfiniteLengthCategories §2.4 |
| §16 | 5.16 | same; clause on lane sets added |
| §17 | 5.17 | same; filed RestrictionSpacesOfStationsPartIV §§1.5, 2.6, 2.7 kept; *Needs:* gains RestrictionSpacesOfStationsPartII §1.3; two route sentences |
| §18 | 5.18 | same; *Needs:* gains RestrictionSpacesOfStationsPartII §1.3 |
| §21 | 6.21 | same; Dependencies gain HyperfiniteLengthCategories §§2.4, 2.5 and HyperfiniteLengthCategoriesPartII §§1.2, 2.6; comparison reworded |

No row reads `corrected:`. This round departs from no filed statement.
