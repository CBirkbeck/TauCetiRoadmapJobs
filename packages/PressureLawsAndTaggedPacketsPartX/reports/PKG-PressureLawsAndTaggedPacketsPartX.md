# PKG-PressureLawsAndTaggedPacketsPartX

This report covers the package of the accepted design (REV-DESIGN-PressureLawsAndTaggedPacketsPartX~5, accepted with no finding and one note, N01). The package adds four files: `README.md` (the accepted design written out, with the changes listed below), `Suggested.lean`, `metadata.toml` and `additions.json` (`{"additions": []}`). It also updates `sources.toml`. The plan's `gaps` list is empty, so the package writes no supplier addition, and `design/plan.json` is unchanged.

## Headline theorems

| Headline | README | Lean | Status at the pins |
| --- | --- | --- | --- |
| The digit supply in a focus mode: for every chip system 𝒞, every number field K, every H > 0 and every σ : K → ℂ, the focus mode at σ digitizes at (H, charge(H, 4#𝒞)) | 3.9(e), (f′) | `digitizes_focus` | stated |
| The digit supply in the wide mode: the same at (H, charge(H, 4·(#𝒞)^(n_K))) | 3.9(e), (f′) | `digitizes_wide` | stated |
| DigitSupply, for every number field: for every H ≥ 1 some D ≥ 1 serves every focus mode, and the wide mode digitizes at some D′ ≥ 1 | 3.9(f) | `digitSupply` | stated |
| The layout supply: for every A ≥ 1, Layouts holds with C = 10⁶A² | 3.10(f) | none | not statable. It needs designs with their messages, sensors, centres, goals and target, `Good` and the Hartley cubes `Cube` (PressureLawsAndTaggedPackets §§1.10, 2.9 and 2.10), and the thirteen clauses of validity of a layout (PressureLawsAndTaggedPacketsPartV §4.8(c)). Stating these would be a long encoding of two other READMEs. |
| The gate step: Transmission (4.11(a)); the gate step from its premises (4.11(b)); the gate step with C = 10⁶A² (4.11(c)), and with C = 10⁶·e^(2·10⁶) for the grid (4.11(c′)) | 4.11 | none | not statable. It needs setups, desks, `Laws` and `Engines` (PressureLawsAndTaggedPackets §§1.9, 2.5 and 2.10), the prism statement (PressureLawsAndTaggedPacketsPartIII §3.7), the layer structures of Local (PressureLawsAndTaggedPacketsPartIII §4.10) and scenes with tripods (PressureLawsAndTaggedPacketsPartV §2.3). |
| Tests read the world: Paid(d, x) holds iff every coordinate hits at depth d on every label; a map is frozen for hue(𝔇) iff it is quiet | 1.3(d), 1.4(d) | none | not statable. It needs worlds with `Hit` and `Quiet` and the ring of two-sided ghost sequences (PressureLawsAndTaggedPackets §§1.4–1.5), radios and germ stages with ports, points and hues (PressureLawsAndTaggedPacketsPartV §§2.3, 2.5 and 3.6), and layer structures (PressureLawsAndTaggedPacketsPartIII §4.10). |
| The console supply (2.7(g)); the seed gate (2.8(a)); the perturbation gate (2.8(b)) | Layer 2 | none | not statable. Besides the carriers above, they need desks, stations, steps and consoles (PressureLawsAndTaggedPacketsPartV §§3.6–3.7). |

The module docstring of `Suggested.lean` names each statement that is not statable and what it lacks. No weakened substitute is stated in its place.

**Definitions the stated headlines need.** All six have real bodies on native carriers:
- `charge`, the cost of digits;
- `IsChipSystem`, a predicate on a map `ℝ → ℂ → 𝒞`;
- `Mode`, an inductive type with the constructors wide and focus(σ) for σ : K →+* ℂ;
- `Mode.Admissible`: `IsIntegral ℤ x` in the wide mode, and some `2^k·x` integral in a focus mode;
- `Mode.active`: `Set.univ`, or `{σ}`;
- `Digitizes`: finitely many `Bool` bits, admissible coefficients and nonnegative costs, with the three conditions.

`Mode`, `Mode.Admissible`, `Mode.active` and `Digitizes` transcribe PressureLawsAndTaggedPacketsPartV §4.8(b) clause by clause. That roadmap's `Suggested.lean` declares nothing, and no roadmap's Lean file imports another's. The README says so in its paragraph "In `Suggested.lean`" of 3.9, and the docstring says it too. The same practice is used where a consumer restates a supplier's predicate (LogVolumesOfLabelledMatricesAndTheirModelsPartII, for lattice systems at a place). No declaration reuses the fully qualified name of a declaration in another roadmap.

## What changed from the design

- **3.9.** A paragraph "*In `Suggested.lean`.*" names the Lean declarations and says how each corresponds to (a), (e), (f′) and (f). For (f), the Lean form `digitSupply` drops the Galois and totally complex hypotheses of DigitSupply, as the filed §9(f) says may be done. No statement of 3.9 changed.
- **3.10(a), route.** Dirichlet's unit theorem now carries a classical citation beside the Mathlib name: Neukirch99 Chapter I, (7.3), for "the logarithms of the units form a full lattice in the hyperplane Σ y = 0". This applies the rule that a fact the machine-written source did not originate is cited to the classical literature. OAI26RHE gives this locator itself, on p. 525 (OAI26RHE line 26801: "[Neu, I.(6.3), I.(7.3)]"), for the same fact. The book is paywalled, so the entry is `uncertified` and is cited by that locator only.
- **References.** Neukirch99 is added. The OAI26lib entry now lists every folder and file that the locator lines name.
- **`sources.toml`.** Note N01 is applied: the OAI26lib locator now names exactly the files the README locates, and the Test/Console that no locator cites is dropped. Neukirch99 was recorded by the sources service.
- Nothing else changed. All statements, Checks, worked examples, ids, `*Needs:*` lines, Dependencies paragraphs and statuses are the accepted design's.

**What the README could not support:** nothing. **Notions moved down from later roadmaps:** none. Every supplier is earlier in the merge order. Part XII (merge-order line 63) precedes this roadmap (line 586) and is named only as a consumer, in prose.

## Duplication sweep and ownership

The sweep went object by object. It searched main and the heads of the open roadmap pull requests with `roadmaps grep`, and the pinned Mathlib and Tau Ceti with grep.

- **Chip systems, buckets, the digit supply and the layout supply.** Searches for "chip system", "signed binary cell" and "layout supply" have no match on main or in any open head. Searches for "digitizes at" find only PressureLawsAndTaggedPacketsPartV (the definitions and DigitSupply, which are stated there and proved here), Part VI (fuel), Part VII and Part IX. Neither pinned library has a chip system, `Digitizes` or a digit expansion with costs.
- **Read depths and gauges.** "read depth" also occurs in LogVolumesOfLabelledMatricesAndTheirModelsPartII, about lattice systems at a place, and in Part XII, as the depth of a sensor. Both are unrelated objects. Paid signals are owned by this roadmap.
- **Isodiametric inequality.** It is owned by Isoperimetry Layer 2 on main and by Tau Ceti `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two` (TauCeti/MeasureTheory/Measure/Lebesgue/Isodiametric.lean:82, whose only hypothesis on the set is `Bornology.IsBounded`). It is cited, not restated.
- **Finite interpolation and separation on a forward world.** These are PressureLawsAndTaggedPacketsPartXI §1.2(d)(ii)–(iii), checked at its head 820666f. Part XI ties (ii) to Tau Ceti's `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints`. 1.1(d)(ii) uses Part XI's statement in its route, which spells out the argument. It does not restate it as a target.
- **Mathlib inputs,** checked at the pin:
  - `IsCompact.finite_cover_balls`: an alias, Topology/MetricSpace/Pseudo/Basic.lean:261;
  - `NumberField.Embeddings.card`: NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61, `Fintype.card (K →+* A) = finrank ℚ K` for algebraically closed A of characteristic 0;
  - `NumberField.Embeddings.pow_eq_one_of_norm_le_one`: same file, :124;
  - `NumberField.Units.dirichletUnitTheorem.exists_unit`: NumberTheory/NumberField/Units/DirichletTheorem.lean:294, a unit with `Real.log (w u) < 0` at every infinite place w ≠ w₁;
  - `Ideal.absNorm_span_natCast`: RingTheory/Ideal/Norm/AbsNorm.lean:516;
  - `IsLocalization.mem_map_algebraMap_iff`: RingTheory/Localization/Ideal.lean:64;
  - `Real.add_one_le_exp`: Analysis/Complex/Exponential.lean:659;
  - `NumberField.RingOfIntegers.basis`: NumberTheory/NumberField/Basic.lean:338.

**Removals:** none. The design already cited every object that exists elsewhere, and the sweep found no further one. The six claims of PressureLawsAndTaggedPacketsPartV §§3.6–3.7, ConsoleSupply and Transmission are stated by Part V and proved here, as Part V's Scope assigns ("to PressureLawsAndTaggedPacketsPartX: the proofs of DigitSupply, Layouts and Transmission, and the proofs through the calculus on one stage of the claims of 3.6 and 3.7 whose routes are outlines here"). They are not duplicates.

**Ownership against open pull requests.** It was checked by object through the search of the open heads above, and by reading the family's open roadmaps (Parts I, III, IV, V, VI, VII, IX, XI and XII) at their heads. The overlaps report lists no open pull request that changes this roadmap or drops an id it cites.

## Supplier citations

Every cross-roadmap citation on a `*Needs:*` line was resolved by the section check against the heads of the open pull requests that add each supplier. Those heads are unchanged since REV-DESIGN~5, which checked each cited section for what is used:

| Roadmap | Head |
| --- | --- |
| PressureLawsAndTaggedPackets | #7656 at 4300cfd |
| PressureLawsAndTaggedPacketsPartIII | #8415 at bc161b8 |
| PressureLawsAndTaggedPacketsPartIV | #8422 at 80c867c |
| PressureLawsAndTaggedPacketsPartV | #8425 at aa68aba |
| PressureLawsAndTaggedPacketsPartVI | #8419 at 513bead |
| PressureLawsAndTaggedPacketsPartVII | #8434 at 5d7b690 |
| PressureLawsAndTaggedPacketsPartIX | #8339 at 43f7e75 |
| PressureLawsAndTaggedPacketsPartXI | #8338 at 820666f |

I re-read the following at those heads this round:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.9 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b): modes, admissibility, active embeddings, Digits, Digitizes, DigitSupply; the Lean transcription follows it clause by clause |
| 3.10 | PressureLawsAndTaggedPackets §2.12 | yes | yes | "r_F ≥ 1 is the radius of the" chosen tiling, inside the sup-ball |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §4.8 | yes | yes | (c) the tilings of x ↦ (har_σ(x))_σ on O_K, of volume abs(d_K)^(1/2), in ℝ^(Arch K) with the sup norm |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes | (d)(ii) finite interpolation over a field; (d)(iii) separation on a forward world |
| 2.8, 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | heading "Fuel; one cut and the binary selector on signals of given width" |
| 2.8, 4.11 | PressureLawsAndTaggedPacketsPartVII §4.11 | yes | yes | heading "Integral signals and prefix fuel" |
| 4.11 | PressureLawsAndTaggedPacketsPartIX §2.6 | yes | yes | heading "The width potential and the reserve" |
| 1.2, 2.8, 4.11 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9 and 4.10 | yes | yes | headings Witt prisms; the prism statement holds; branch kernels, the tag rule and WAPI; layer structures and Local |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.9 | yes | yes | (a) GateStep and GateStepAll; (b) the gate step from its premises and Transmission; (c) the composition |

## Adversarial pass

The table covers the statements written or changed in this package, and the Checks of the sections touched, recomputed.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `charge` (3.9(e)) | H = 1, N = 324; H = 1, N = 26244; H = 10⁶, N = 324 | 1945; 157465; 324000972000649 (Python, exact integers) | agrees with the README's Checks and with 4.11(c′) | none |
| `IsChipSystem` (3.9(a)) | the grid of 3.9(a′); the 25-bucket grid; the wrong variant without the bounds abs(x), abs(y) ≤ e^w | grid pieces have diameter ≤ √2/4 = 0.353553 < e⁻¹ = 0.367879; 0.24 + 0.24i and −0.24 − 0.24i share a coarse bucket at distance 0.678823 > e⁻¹; without the bounds no finite 𝒞 qualifies, since infinitely many points at mutual distance > e^(w−1) would share a bucket | the definition admits the grid and refuses the coarse grid. The bounds are essential: the variant without them would make `digitizes_*` vacuous | none |
| `IsChipSystem` with empty 𝒞 | 𝒞 = ∅ | no map ℝ → ℂ → ∅ exists (ℝ is nonempty), so a bucket map forces 𝒞 nonempty; 3.9(a″) gives #𝒞 ≥ 30 (4e² = 29.556224) | no junk instance | none |
| `Mode.Admissible`, `Mode.active` | K = ℚ: 3/4 and 1/3 in focus and wide | 3/4: 2²·(3/4) = 3 is integral, so admissible in focus, not in wide (3/4 is not integral); 1/3: no 2^k/3 is integral, so admissible in neither; active is `Set.univ` (wide) and `{σ}` (focus σ) | matches the Check of PressureLawsAndTaggedPacketsPartV §4.8(b) | none |
| `Digitizes` | S = ∅; the wrong variant requiring every admissible x with the bound | S = ∅: n = 0, sums 0 ≤ 1 and 0 ≤ e^(D+w), and the representation is vacuous. Every x: in focus mode over ℚ the dyadic rationals in [−1, 1] are infinitely many, while n bits give at most 2^n sums, so no (H, D) would work | the finiteness of S is essential, as in Part V's Check "The empty vocabulary" | none |
| `digitizes_focus`, `digitizes_wide` (3.9(e), (f′)) | H = 1, N = 324; H = 0.01, N = 4; route identities | κ(i, j) = N(H + 2) + i/(H + 1): (H + 1)κ − i = 1944 = charge(1, 324) − 1 at i = 0, 1, 2; Σ e^(−κ) ≤ N(H + 2)e^(−N(H+2)): 972·e^(−972) ≈ 0 ≤ 1, and at H = 0.01, N = 4 it is 0.002591 ≤ 1; geometric bound (d) at h = 0.1, 0.5, 1, 3: 1.000045 ≤ 1.1, 1.156518 ≤ 1.5, 1.581977 ≤ 2, 3.527726 ≤ 4; exponent identity w − i + Hκ = D + w − κ − 1 | true for every H > 0, as stated. #(K →+* ℂ) = finrank ℚ K (`NumberField.Embeddings.card`) gives the wide count 4·#𝒞^(n_K) | none |
| `digitizes_*`: context | `#check @` on each declaration in one scratch file | elaborated types: `IsChipSystem bucket → ∀ {K} [Field K] [NumberField K] {H}, 0 < H → ∀ σ, Digitizes (Mode.focus σ) H (charge H (4 * Fintype.card 𝒞))` and the wide analogue with `4 * Fintype.card 𝒞 ^ Module.finrank ℚ K`; no `variable` is used, so every binder is in each signature | as in the README | none |
| `digitSupply` (3.9(f)) | H = 1 with the grid; generality against Part V | D = charge(1, 324) = 1945 ≥ 1; D′ = charge(1, 4·81^(n_K)) ≥ 1; quantifies over every number field in `Type`, which implies DigitSupply (asked there only of Galois totally complex fields) | true, given a chip system (3.9(a), (a′)) | none |
| 3.9, paragraph "In `Suggested.lean`" | each claim against the Lean file | the names, the hypotheses H > 0 and H ≥ 1, the constants and the dropped Galois and totally complex hypotheses match the elaborated types above | consistent | written |
| 3.10(a), route with Neukirch99 | K = ℚ; K = ℚ(√2) | ℚ: one infinite place, no σ off it, u = 2^(j+1). ℚ(√2): e = √2 − 1 has abs(e) = 0.414214 < 1 at one real place and abs(σe) = 2.414214 at the other, the product being 1 = abs(N(e)), so abs(e)_v ≥ 1 at v as the norm route says | the cited fact (a full lattice of logarithms of units) gives such an e; the route is unchanged | citation added |
| 4.11(c′) and its Check | grid, #𝒞 = 81 | C₀ = 324000973000649; log₁₀(10⁴⁰C₀) = 54.510546 < 10⁶/ln 10 = 434294.481903, so A = e^(10⁶) and C = 10⁶·e^(2·10⁶) | true | none |
| 2.7(f), split bound at g = 1, t = 0 | as in the Check | cost = 0.000503018 ≤ δ(8g + 2) + 4e^(−7g) = 0.003647528 ≤ e^(−1) | true | none |

## Elaboration

`lake env lean packages/PressureLawsAndTaggedPacketsPartX/Suggested.lean`, run from the content checkout, gives exactly **3** warnings `declaration uses 'sorry'`, at lines 106 (`digitizes_focus`), 115 (`digitizes_wide`) and 125 (`digitSupply`). There is no other message.

`#min_imports` replaced `Mathlib.Analysis.SpecialFunctions.Exp` with `Mathlib.Analysis.Complex.Exponential`. The header is now `module`, then `import Mathlib.Analysis.Complex.Exponential` and `import Mathlib.NumberTheory.NumberField.Basic`. After that change the file elaborates with the same three warnings and nothing else. A scratch copy checked the types with `#check @` on all nine declarations, compared them with the README (the table above, nothing changed), and proved `charge 1 324 = 1945` by `norm_num`. That check is not in the file. The file has no `set_option`, no sorry'd data and no `True` placeholder.

## Dependency check

```
depcheck: 123 roadmaps, 566 edges, 0 problem(s)
```

That is the run on the final README. An earlier run on the README copied from the design gave `124 roadmaps, 570 edges, 0 problem(s)`: the counts drift as the index of open heads refreshes. There is no UPWARD, CYCLE or `moved:` line. The roadmap is at line 586 of the merge order, after Part IX (585) and after all of its suppliers.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); PressureLawsAndTaggedPacketsPartVII (#8434 at 5d7b690); PressureLawsAndTaggedPacketsPartIX (#8339 at 43f7e75); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
sections: 0 finding(s) against 1eaf83df7f8b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Full gate

The gate ran on a scratch clone of content at 1eaf83d, with the folder copied in and no additions to apply:

```
gate PressureLawsAndTaggedPacketsPartX: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

`roadmaps resolve` on the package README reports no citation and no Lean name found nowhere. The content checkout is unchanged (`git status --short` is empty).

## Sources

- OAI26RHE and OAI26lib keep their keys. The OAI26lib locator now lists every file the README locates (N01).
- Neukirch99 (J. Neukirch, *Algebraic Number Theory*, Springer 1999) was added through the sources service: the DOI is paywalled, so the entry is `uncertified` and cited by the locator OAI26RHE gives for the same fact (Chapter I, (7.3)).
- No text is missing, and `needs-references.toml` was not written.
- **Statements new with the source collection.** OAI26RHE and OAI26lib remain the texts the roadmap was written from. I take the following to be new with them:
  - chip systems and the digit supply with its constant;
  - the layout supply and its outline;
  - channels, tags, read depths and paid signals on a radio;
  - decoders, routing, seeds, chords and purchases;
  - reports, the gates on desks, and the gate step with its constant.

  The classical inputs are cited to Mathlib, to Tau Ceti and to Neukirch99: Dirichlet's unit theorem, Kronecker's theorem, finite covers of compact sets, the norm of n·O_K, the isodiametric inequality and the ideal correspondence of a localisation.

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| §1 | 1.1 | reworded, as in the design: the rings are renamed 𝕎, 𝔹, 𝒬, with ε → emb, P → Π and C → E. "Part VI §1(a)" is followed to PressureLawsAndTaggedPacketsPartV §2.3(f), where that text now stands. The package changes nothing. |
| §2 | 1.2 | reworded, as in the design (Part I ids mapped to §§1.4, 1.5, 1.9, 2.1, 2.2). The package changes nothing. |
| §3 | 1.3 | reworded, as in the design (t → θ, c_i → coord_i). The package changes nothing. |
| §4 | 1.4 | reworded, as in the design (ϖ → π, d → 𝔇). The last law of (b) is in the filed membership form. The package changes nothing. |
| §5 | 1.5 | reworded, as in the design (σ → λ in (c), d → Θ). The package changes nothing. |
| §6 | 1.6 | reworded, as in the design (σ → λ, u → t′). The package changes nothing. |
| §7 | 2.7(a)–(c) | reworded, as in the design. The package changes nothing. |
| §8 | 2.8 | reworded, as in the design. The package changes nothing. |
| §9 | 3.9 | reworded, as in the design. (f) is stated as filed. The package adds the Lean statements `digitizes_focus`, `digitizes_wide` (for (e) and (f′)) and `digitSupply` (for (f), every number field, the Galois and totally complex hypotheses not used, as filed). |
| §10 | 3.10 | reworded, as in the design. (f) is stated for every admissible H, of which the library's chosen H is one. The package adds Neukirch99 to the route of (a). The filed comparisons with GlobalFields §§3.3, 3.5, IrreducibilityCriteriaAndPrimeDivisors §2.1 and GeometryOfNumbersAndQuadraticArithmetic §4.4 stay in the Comparison paragraph. |
| §11 | 4.11 | reworded, as in the design. (a), (b) and (c) are as filed, and (c′) is added. The filed bound #𝒞 ≥ 30, with Isoperimetry Layer 2, stands in 3.9(a″). The package changes nothing. |

- **End goal.** The Summary opens with the filed end goals: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, reached through PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartXII.
- **Part XI's use of the seed gate.** The filed "Why it matters" says Part XI uses the seed gate through SeedGate. That is not carried as a downstream consumer. Part XI precedes this roadmap in the merge order, and its README uses seed gates only through the class SeedGate of PressureLawsAndTaggedPackets §2.9. This roadmap's Scope says that instances of SeedGate come from 2.8(a).
- No row reads `corrected:`: no repair changed a filed statement.

## Beyond the filed text

- **From the design:**
  - 1.1(a′), 1.1(d), 1.3(b′) and the clauses at every prime of 1.4;
  - 2.7(d)–(g);
  - 3.9(a′), (a″) and (f′);
  - 3.10(a′), (b′), (d′) and (e′);
  - 4.11(c′), and the Checks.
- **Added in this package:**
  - `Suggested.lean`, with its six definitions and three theorems;
  - the paragraph "In `Suggested.lean`" of 3.9;
  - the citation Neukirch99 Chapter I, (7.3) in the route of 3.10(a).

## Doubts about the filed text

- **The filed statuses.** They say "proved in the collection's Lean development" at the files named. I did not reopen OAI26lib this round. REV-DESIGN~5 read nine of the files at commit 25d68c0 and found no `sorry`, and the earlier design rounds read the rest. The statuses stay as filed.
- **The Neukirch locator.** Neukirch99 is cited unread. OAI26RHE gives "I.(6.3), I.(7.3)" together for its sentence on units and generators. I cite (7.3) alone, for the lattice of logarithms of units, which is the part used in 3.10(a).

## For the worker and the human reviewers

- **Licence.** The roadmap restates, statement by statement, a formal library under Apache-2.0 (openai/math, lean/), and keeps its predicate names Channel, Tagged, Paid, Decoder, Localized, Routed, Seeded, Chord, Gift and Funded.
- **The Lean file transcribes Part V's definitions.** It restates in Lean the digit definitions that PressureLawsAndTaggedPacketsPartV §4.8(b) states in its README, so that the digit supply can be stated at the pins. Part V's own `Suggested.lean` states nothing.
