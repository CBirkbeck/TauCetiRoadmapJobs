# PORT-InterpolationAtRetainedPlaces

- **Branch:** `roadmap/interpolation-at-retained-places`, from main at 83b55e7.
- **Head commit:** 0befce8a2, "InterpolationAtRetainedPlaces: roadmap (README, Suggested.lean, metadata)". It adds `TauCetiRoadmap/InterpolationAtRetainedPlaces/{README.md,Suggested.lean,metadata.toml}` and changes nothing outside that folder.
- **Build:** `lake build TauCetiRoadmap.InterpolationAtRetainedPlaces.Suggested` printed `Build completed successfully (4020 jobs).` with 2 warnings. Both are "declaration uses `sorry`", at lines 57 and 70.
- **Gate:** `gate InterpolationAtRetainedPlaces: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

This roadmap serves three results that the source collection's formal proofs reach from named inputs:
- every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- the Tate–Shafarevich group of an abelian variety over a number field is finite (TateShafarevichFiniteness).

It reaches them through the headline of its five-part family: the performance that InterpolationAtRetainedPlacesPartV is to prove. That performance constructs interpolation data at all retained places from six named hypotheses, under PrismAPI and WAPI, on stage data, racks and cold slots that Parts II to IV are to build. This roadmap is Part I. It states, for a number field K and a setup of desks over K in the sense of PressureLawsAndTaggedPackets, the general tools those parts apply:
- marks, dyes and the hue of a stamp, which is the dye of maps tagged at its band and order;
- the dye mask;
- operations on packets that preserve marks and entropy;
- integer boxes and granules;
- swatches, wheels and twists from the packet estimates;
- radial views from wise restriction systems;
- hearing, lattice values and mesh coupons at a prism;
- rich palettes and product ores.

Its headline theorems are four, each with its hypotheses:
- **The entropy ceiling.** H_x(f) ≤ C·(max(0, w − n·Σ t_iℓ_i) + slush) for maps trimmed in kit coordinates and tagged by the hues of stamps with ordered bands.
- **The spin.** Under Grading and the packet estimates, there are wheels whose entropy per block is at least C·(u + v + D·w − m·ℓ_s − D·m·e^(−g)).
- **The discount.** For an atlas, a pen realising an integral message and a land containing the canonical and separated berths, reading m base-p digits of masked signals costs at most 2bn·m·log p·D²·#L minus allowances whose mean is the mean fee minus lint.
- **The dial.** For a wise restriction system and a live slot, the dial is a radial view whose rank at a notch is the dimension of the part below it.

None of the four is statable against the pinned Mathlib and Tau Ceti. `Suggested.lean` states two auxiliary bounds on the roadmap's own integer boxes and chunks, and its docstring names the headlines as not statable.

## Roadmaps this one depends on that are still pull requests

PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartXI, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIV, RestrictionSpacesOfStationsPartV, SimultaneousArithmeticRealizationPartII, SimultaneousFeasibilityOfPrices and GlobalAndLocalRegisters. All twelve come before this roadmap in the merge order.

Four further suppliers are neither on main nor in an open pull request. They exist only as board designs. They are named on the *Needs:* lines of 4.15, 6.20 and 6.21, with their sections in the layers' Dependencies, as the Conventions say:
- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII. They are in the merge order at lines 529, 527 and 530, before this roadmap.
- SimultaneousArithmeticRealization. It is not in the merge order. See Unresolved.

## What moved from the Lean to the README

Nothing moved. `Suggested.lean` is the package's file byte for byte. It contains the definitions `side` and `chunk`, and the theorems `log_card_le_mul_log_side` (2.7(b), first bound) and `eq_of_chunk_eq_of_modEq` (2.11(a)).

The import check:
- I appended `#min_imports` and built once.
- It printed "Imports are minimal." for the single header line `public import Mathlib.Analysis.SpecialFunctions.Log.Basic`.
- I removed the line and rebuilt.

The two theorems are auxiliary bounds, not headlines. They are not padding in the sense of the rule: neither is an API lemma that restates a definition, a degenerate case or a mirror of a Check. The accepted review judged the file to have "no padding", so I kept them as that decision stands.

**Signature check.** Before reverting the file, I built it once with `#check @` for all four declarations. The elaborated types are:
- `side : ℝ → ℕ`.
- `log_card_le_mul_log_side`: keeps `[Fintype I] [Fintype α] [Nonempty α]`, `Function.Injective f` and the bound `|f a i − f b i| < exp x`. Its conclusion is `log #α ≤ #I · log (side x)`.
- `chunk : ℕ → ℝ → ℤ → ZMod (side (b − log m))`.
- `eq_of_chunk_eq_of_modEq`: keeps `0 < m`, the distance, the chunk and the congruence hypotheses.

Each matches its README statement, and no binder was lost. Nothing changed.

## Supplier replacements and duplication removals

There were no supplier replacements and no deletions. Every library declaration the README cites exists at the pin:
- Mathlib `IsLocalization.exist_integer_multiples_of_finite` (RingTheory/Localization/Integer.lean)
- `exists_integral_multiples` (RingTheory/DedekindDomain/IntegralClosure.lean, root namespace)
- `Ideal.absNorm_mem` (RingTheory/Ideal/Norm/AbsNorm.lean)
- `IsGalois.card_aut_eq_finrank` (FieldTheory/Galois/Basic.lean)
- `NumberField.Embeddings.card` (NumberTheory/NumberField/InfinitePlace/Embeddings.lean)
- `Nat.le_ceil`, `Nat.ceil_lt_add_one` (Algebra/Order/Floor/Semiring.lean)
- `Real.log_le_sub_one_of_pos` (Analysis/SpecialFunctions/Log/Basic.lean)
- `Algebra.TensorProduct.basis` (RingTheory/TensorProduct/Free.lean)
- Lean core `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs` (Init/Data/Int/Order.lean of toolchain v4.37.0-rc1)

The library near-matches for the four Lean declarations are all weaker or unrelated statements (cardinality under injections, ceilings, `Int.div2`), so none is a match.

**Duplication sweep.** I searched by object on main and in all 543 open roadmap pull requests at their heads, reading the sibling checkouts directly where given. The terms were:
- mesh coupons and `Coupon(g`, wise restriction systems, the dye mask, crayons, masked caps;
- `Denom(A, d)`, `chunk(m, b`, the side ⌈e^x⌉;
- RichAt, sprigs, clasps, `Envelope(`, swatches, Posted, weaves, hearing, the product batch;
- `Discount(P`, finite subadditivity of the flow entropy, `orePi`.

What the sweep found:
- The only hits are citations of this roadmap by InterpolationAtRetainedPlacesPartII and InterpolationAtRetainedPlacesPartIII.
- PressureLawsAndTaggedPacketsPartXII mentions the library file Frost/Swatch.lean, and its loads, dyes and cubes are listed homonyms already.
- The "finite subadditivity" hits are Mathlib's measure subadditivity (PressureLawsAndTaggedPacketsPartXI contracts) and the entropy at a foot of ActivationOfProjectedProducts §4.11(c), cited by SimultaneousArithmeticRealizationPartV. Both are other objects.
- ObstructionToMixingPartII defines a condition Envelope(p, R, t) on frames, another object. I added it to the homonym list.

PressureLawsAndTaggedPacketsPartIV §3.7, at its open head, still uses meshes, panes, values and coupons only inside its route (steps 1–3). It states no coupon theorem, so 5.22 stays here with its sentence on where it belongs. `additions.json` records 5.22 as a section of this roadmap and adds nothing to other roadmaps.

Ownership against open pull requests was checked as above.

## Fixes made in the port

1. **Summary, discount headline (wrong).** The package's Summary stated a pointwise bound: cost at v ≤ 2bn·m·log p·D²·#L − fee(v) + lint. That is the witness ρ = fee − lint of the route, not the statement of 5.19. 5.19 asserts Discount(…, saving) for every saving ≤ mean fee − lint, which only gives some allowances ρ with mean ≥ saving. The Summary now states exactly that. Instance: D = 2, fee = (3, 1), lint = 0.5 gives saving 1.5. The allowances (1.5, 1.5) satisfy the theorem but not the pointwise bound at the first embedding, which would ask for 2.5.
2. **Summary, neighbours (form).** The package listed eleven suppliers. The Summary now names four neighbours, each with one clause:
   - the PressureLawsAndTaggedPackets family;
   - the RestrictionSpacesOfStations family;
   - SimultaneousFeasibilityOfPrices with GlobalAndLocalRegisters;
   - Parts II–V.

   The full list stays in the supplier contracts.
3. **Accepted review C01 (small correction), applied.** The route of 5.19 takes the divisibility at a lit chip from the library's Chip.tag_div, which conflicted with "a T1 route takes no step from the library". Three changes:
   - The 5.19 route and Status now read "T1 given the cited statements and the library's Chip.tag_div (RM/Price.lean)".
   - Chip.tag_div is added to its Locators line.
   - The Conventions sentence reads "A T1 route takes no step from the library other than one its status names (the status of 5.19 names one)".
4. **Accepted review C02.** This was already applied in the package before the port (F′, v′ in 5.22, and the note on P in 5.19). There was nothing to do.
5. **Accepted review question on 6.20(a).** The owned list of Scope and ownership now names the finiteness of codes of bounded volume of a grid with positive masses, a statement on the grids of SimultaneousFeasibilityOfPrices §1.1 alone. I checked that SimultaneousFeasibilityOfPrices at its head (b287ea0) defines codes and volumes but does not state the finiteness, and that nothing else does.
6. **Numbering convention (inaccurate).** The package said that the other parts and the roadmaps using this one cite its sections as §1–§21. At their heads, InterpolationAtRetainedPlacesPartII (#9347) and PartIII (#9349) cite X.Y ids, for example §5.19 and §3.13(a), as do the board packages of Parts IV and V. The bullet now says the §1–§21 numbering is the family's, and that the roadmaps using this one cite it by the ids of the table. The Downstream consumers intro follows.
7. **Homonym added.** ObstructionToMixingPartII's Envelope(p, R, t).

The Downstream consumers entries for Parts II and III were checked against their heads:
- Part II's Dependencies cite §§1.1, 1.3, 2.6, 2.7, 2.9, 2.10, 2.11, 3.12, 3.13, 5.19 and 6.20.
- Part III cites §§1.1, 1.3, 1.4, 2.6, 2.7, 2.9 and 6.21.

Both match the list. The supplier heads that moved since the accepted review are RestrictionSpacesOfStations (6d21986 → cbeab32, which changes only another roadmap's folder) and SimultaneousFeasibilityOfPrices (a3ca37f → b287ea0, which changes only its 1.21 and Scope). Neither touches a section cited here.

## Unresolved

- **SimultaneousArithmeticRealization** is cited by 6.20(b)–(d) (§§2.7, 2.8, 3.12, 3.13 and 3.15) and in the Boundaries. It is a board design only: it is not on main, not an open pull request and not in the merge order. The dependency check does not flag it because the *Needs:* line of 6.20 names it without ids. The red-team finding 1a/F01 on this was settled in the package as not actionable and left to the human reviewers. The port keeps the accepted design. The intake has to place SimultaneousArithmeticRealization before this roadmap.
- **The three HyperfiniteLengthCategories suppliers** have no readable head, so the section check cannot read their sections. The Conventions keep their ids in the Dependencies paragraphs.
- **`roadmaps resolve`** gives the same six leads as the package had:
  - those four roadmaps;
  - HyperfiniteLengthCategoriesPartV §1.2 and GlobalAndLocalRegistersPartV §6.16, both in the Boundaries prose. They are board texts and not suppliers.
- **Summary length.** The Summary runs to about 940 words, against the guide's "up to about 500 for a long one". The four headline theorems carry their real hypotheses, and the end goal with its chain takes the first two sentences. I did not cut further.

## Checks

Dependency check:

```text
depcheck: 164 roadmaps, 899 edges, 0 problem(s)
```

It has no UPWARD, CYCLE or moved line.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStations (#9131 at cbeab32); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); SimultaneousFeasibilityOfPrices (#8975 at b287ea0); GlobalAndLocalRegisters (#9167 at e7d3cee)
sections: 0 finding(s) against 83b55e7459fb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Adversarial pass

The values were recomputed with Python. The Lean statements were checked by elaborating them and by hand.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, discount headline | D = 2, fee = (3, 1), lint = 0.5 | saving ≤ 2 − 0.5 = 1.5; route witness ρ = (2.5, 0.5), mean 1.5; ρ = (1.5, 1.5) also has mean 1.5 | the old text asserted the bound at ρ = fee − lint, which is more than 5.19 states | restated as 5.19 states it |
| Summary, ceiling headline | one stamp ((1, 2), t = 1), n = 2, b = 1, w = 2, o = 1 | max term 2 − 2 log 2 = 0.613706; slush = 1 + 100 log 13 = 257.494936 | agrees with 2.9(b) and slush(n, b, #I, w, o) | none |
| Summary, spin headline | D = 2, #L = 1, m = 1, ℓ = log 2, g = 1, u = v = 0, w = 10 | 2·(20 − log 2 − 2e⁻¹) = 37.142188 | equals readiness 4 of 3.13 with bill(s, n, g, D) | none |
| Conventions, witness | band (1, 2), t = 1/2, n = 3 | ℓ = 0.693147, μ_b = 1/2, fine length 0.346574, m = ⌈1.5⌉ = 2 | true | none |
| Conventions, numbering | Part II and Part III heads; Part IV and V packages | they cite §5.19, §3.13(a), §2.6(a), §2.7(a) and so on; none cites §19 | the old sentence was false | reworded |
| Conventions, T1 sentence vs 5.19 | every library mention outside the Locators lines | 5.16 two T2 bullets, 5.22 steps 3–4 (T2), 5.19 Chip.tag_div | conflict at 5.19 | status, locators and sentence aligned |
| 1.1 marks | A = 0; the empty predicate; "f = 0" on point models | every map is 0; fails zero/vanish; vanish law forces every map 0 | Checks hold | none |
| 1.2 clearing | (1/2, 1/3) over ℚ by 6 and 12 | (3, 2) and (6, 4) = 2·(3, 2); d = 0 clears everything to 0 | Checks hold | none |
| 1.3 hue | n = 0; t = 0.3, 0.2 at n = 5 and 3; c = 0 | m = 0; ⌈1.5⌉ = 2 ≥ ⌈1⌉ = 1, and 1, 1; floor gives 1 < 1.5; the zero map is tagged at every order | Checks hold; c ≠ 0 needed | none |
| 1.4 dye mask | A = 1; A₁₂ = 1 only | maskMap = spray(v − u); row 1 of act(A)F is F(σ)(2) | Checks hold | none |
| 2.5 packets | slice by 0, by id | e_k = e − 0; e_k = e − H(σ_p) = e − e = 0 | true | none |
| 2.6 columns, sinks | I = ∅; diagonal deck; #I = 1; u = −1 | 0 ≤ 0; ent y ≤ 2 ent y, ent x/2 ≤ ent y; floor = H_x(f); Sink(x, M, −1) fails at J = ∅ | true with the "If Sink" scoping | none |
| 2.7 boxes | x = 0, 1, 2, 2.5, −10; X(1)² | side = 1, 3, 8, 13; log 13 = 2.564949; side(−10) = 1, 0 > −9; 2 log 3 = 2.197225 on both sides | true; x ≥ 0 needed; (b) sharp | none |
| `log_card_le_mul_log_side` | I = ∅; α = X(1)², x = 1 | #α = 1, 0 ≤ 0; 2.197225 = 2.197225 | true | none |
| 2.8 small decks | w = z = 3; cube at w = 1; I = ℕ | 2e³ = 40.171074 ≤ e⁴ = 54.598150; support {0, 1, 2}, log 3 = 1.098612 ≥ 1; {1} + {1} = {2} | true; + 1 needed when w = z | none |
| 2.9 ceiling | ℚ(i), stamps ((1, 1.5), 1/2), ((1.5, 2), 1), n = 4; I = ∅; bands (1, 1.6), (1.4, 2) | m = (2, 4), ℓ = 1.961659 = n Σ t_iℓ_i, breadth 6 ≤ 10; slush = 161.943791, then 257.494936; overlapping bands not separated | true | none |
| 2.10 masked cap | n = 2, ((1, 2), 1), b = u = v = o = 1 | v − n tℓ = −0.386294, max 0; mcap = 252.490665 | true | none |
| 2.11 granules | m = 3, b = 2: pairs (7, 1), (10, 1); w = g = 1/2; w = 3, g = 1 | side(2 − log 3) = ⌈2.463019⌉ = 3; chunks 2 ≠ 0; 3 ≡ 0 at distance 9 > 7.389056; 0.693147 ≤ 1.106531; log 21 = 3.044522 ≤ 3.367879 | true; distance hypothesis needed | none |
| `eq_of_chunk_eq_of_modEq` | the same pairs; m = 0 | ⌊i/m⌋ differ by less than e^(b − log m) ≤ side, so equal; at m = 0 congruence is equality | true (m > 0 carried as filed) | none |
| 3.12 swatches | ℚ(i), basis (1, i); #I = 3, #L = 2, height 12; w ≥ 10 | B = 0, r ≤ 20; Hartley radius 1 + 2 = 3, r ≤ 4; 12/3 = 4 = 2·(12/6); e^11 ≥ 10 | true | none |
| 3.13 wheels | w = 2.5; w = −1 | C log 13 = 2.564949·C ≥ 2.5·C; X(−1) = {0}, e_x = 0 ≥ −C | true | none |
| 3.14 twists | A = (1/2) over ℚ, cost 0; d = 1, 2 | flare = log 2 + 12 = 12.693147; twists in [−3, 3] ≤ e^(flare − 4) = 5961.92; at d = 1 the right side is the tag of 0 | true with Denom | none |
| 4.15 dial | slot ((1, 2), 1), notch 1.5; reversed convention at x ≤ s.a < s.b ≤ y | 0.405465 + 0.287682 = 0.693147; id ∘ 0 = 0 ≠ id | true; reversed convention excluded | none |
| 5.16 hearing | k_D = 0; μ = 0.1, e = 2, band (1, 1.5) | 𝔡 = R, Value iff ρ ≤ 0; t ≤ 0.133333 and t ≥ 0.2 | true | none |
| 5.17 posted tags | m = 0; K = ℚ | β = 1, g_X = F; c_X = X_j^m | true | none |
| 5.18 weaves | m = 0 | Θ = F^L, weave = T^I, both lengths 0 | true | none |
| 5.19 discount | D = 2, #L = m = b = n = 1, p = 2, err = μ_v = e⁻¹ | 9.056652 = 5.545177 + 3.511475 | true | Status and Locators per C01 |
| 5.22 price | p = 2, N = 10, h = 1, μ = 0.01; p = 3, N = 5, h = 2, μ = 0.3 | 0.720167 ≤ 0.752897, N·err = 0.717735 ≤ 0.742897; depths (9, 11, 13, 17, 20), 2.562739 ≤ 3.037151; a depth of 21 adds 0.024573 | true | none |
| 6.20 rich palettes | masses 1/2, 1/3, x = 1; a mass of 0; dyadic(0) | 8 codes (1 + 2 + 4 + 1), m = 6; infinitely many at mass 0; #Ω = 2 | true; positive masses needed | ownership clause |
| 6.21 product ores | I = ∅; two factors | count 0, cap 0, empty product of dimension 0; product law of a mill | true | none |

## Filed text

| filed section | here | disposition |
| --- | --- | --- |
| Scope paragraph | Summary; Scope and ownership, Boundaries | reworded, as in the package. The port rewrote the Summary's neighbours paragraph and the discount headline; the Boundaries citations are unchanged |
| Statuses (T1, T2) | Conventions, Sources and status | reworded: "a T1 route takes no step from the library other than one its status names" (accepted review C01). The filed status of every clause is unchanged |
| Notation, owned elsewhere | Conventions; Exact supplier contracts | reworded: the numbering bullet now says that §1–§21 is the family's numbering; one homonym added |
| §1 | 1.1 | reworded (package); unchanged by the port |
| §2 | 1.2 | reworded (package): LinearFormsInLogarithms §3.3 carried as Mathlib `IsLocalization.exist_integer_multiples_of_finite`; unchanged by the port |
| §3 | 1.3 | reworded (package); unchanged by the port |
| §4 | 1.4 | reworded (package); unchanged by the port |
| §5 | 2.5 | same |
| §6 | 2.6 | reworded (package): Sink(x, M, u) written as the hypothesis of the second and third sentences of (b); unchanged by the port |
| §7 | 2.7 | same; first bound of (b) also in Lean (`log_card_le_mul_log_side`) |
| §8 | 2.8 | same |
| §9 | 2.9 | same |
| §10 | 2.10 | reworded (package): cap written mcap |
| §11 | 2.11 | same; separation of (a) also in Lean (`eq_of_chunk_eq_of_modEq`) |
| §12 | 3.12 | reworded (package) |
| §13 | 3.13 | same |
| §14 | 3.14 | reworded (package): Denom(A, d) governs the equivalence of (b), as filed; LinearFormsInLogarithms §3.3 carried as Mathlib `exists_integral_multiples` and `Ideal.absNorm_mem` |
| §15 | 4.15 | same |
| §16 | 5.16 | reworded (package): palette → coef, Fits → Reach, flare → spot |
| §17 | 5.17 | reworded (package) |
| §18 | 5.18 | reworded (package): K₁ → Θ |
| §19 | 5.19 | same statement; the port changed the route's status label and the Locators line (Chip.tag_div, a library line the filed route also cites) |
| §20 | 6.20 | same statement; the port added the finiteness of (a) to the owned list of Scope and ownership |
| §21 | 6.21 | reworded (package): read → yield |
| Why it matters (end goal) | Summary, first two sentences | reworded: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, through InterpolationAtRetainedPlacesPartV and Parts II–IV. TateShafarevichFiniteness is on main; the other two are in the merge order |

No row reads `corrected:`: no report under the package's `reports/` corrected a filed statement. The port departs from no filed statement.

## Beyond the filed text

Added by this port:
- the Summary's restatement of the discount as an existence of allowances;
- the neighbours paragraph;
- the ownership clause for 6.20(a);
- the reworded numbering bullet;
- the homonym Envelope(p, R, t) of ObstructionToMixingPartII;
- the status wording of 5.19.

The package's own additions are carried unchanged: section 5.22, the primed clauses, the Checks and worked examples, the comparisons with the manuscripts, and the two Lean statements.

## Doubts about the filed text

The package's doubts are carried and still hold:
- §11(a): "m > 0" is not needed for the separation. At m = 0 the congruence is equality. It is carried as filed, in the README and in Lean.
- §2 and §14 cite LinearFormsInLogarithms §3.3, a roadmap this brief forbids as a supplier. They are carried as the Mathlib declarations that state the fact.
- The filed status "proved in the collection's Lean development" rests on the formal library at commit 25d68c0. The port did not reopen it.

No new doubt.


Pull request: #9373 (roadmap/interpolation-at-retained-places at 0befce8)
