# PORT-PressureLawsAndTaggedPacketsPartV

- Branch: `roadmap/pressure-laws-and-tagged-packets-part-v`
- Head commit: `89e6608` ("PressureLawsAndTaggedPacketsPartV: roadmap (README, Suggested.lean, metadata)"), on top of `e5779e5` (the worker's supplier addition EntropyAndSourceCoding §1.4)
- Files: `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed in my commit.

## Build

`lake build TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV.Suggested`:

    ✔ [1505/1506] Built TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV.Suggested (1.4s)
    Build completed successfully (1506 jobs).

Warnings: 0. The file declares nothing (none of the three headlines can be stated at the pins), so there is no `sorry` warning either.

`#check @` signature comparison: not applicable. The file has no declaration, so there is nothing to elaborate or compare. Its binders and `variable`s are unchanged from the package: there are none.

## Gate

    gate PressureLawsAndTaggedPacketsPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Dependency check:

    depcheck: 108 roadmaps, 495 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 3406cbf); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

This roadmap serves three results that the source collection's formal assemblies reach from named inputs:
- every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- the Tate–Shafarevich group of an abelian variety over a number field is finite (TateShafarevichFiniteness).

All three rest on the packet estimates of the PressureLawsAndTaggedPackets family. PressureLawsAndTaggedPacketsPartXI and PressureLawsAndTaggedPacketsPartXII reach those estimates through the *engines* of PressureLawsAndTaggedPackets: its seed gates and perturbation designs.

This fifth part states the *gate step*, which produces the engines. The prism statement of PressureLawsAndTaggedPacketsPartIII, layer structures at 2 (Local) and two premises stated here, the supply of digits and the supply of layouts, give a constant C ≥ 1. Every setup satisfying the pressure laws over a number field Galois over ℚ, on a scene with a tripods datum on seven axes, then has engines with constant C. The gate step is a named statement proved in the collection's Lean development, by composing two further named statements, Transmission and ConsoleSupply.

To get there the roadmap builds three things:
- **Decks of a flow.** These are the flow's counterpart of the laws of random variables. Layer 1 gives their independent sums, their rank and entropy, and data processing. It proves the Ruzsa inequality `ent(x) + ent(φ(z) + b) ≤ ent(x + z) + ent(b − φ(x))` for decks over abelian groups and a homomorphism φ, with its form for a joint deck, and treats the doubling defect and fusion.
- **Stages.** A stage is a commutative algebra over a field with an action of a scene, slices and high cuts along the lines of a tripods datum. On stages sit watches and games with additive budgets, and the germ stage along an ultrafilter is a model of a stage.
- **Realisation on desks.** Radios, stations, costed steps, barriers and consoles carry the calculus onto desks, ending in ConsoleSupply.

None of the three headline theorems can be stated against the pinned Mathlib and Tau Ceti, which have no flows, scenes or setups. `Suggested.lean` therefore states nothing, and its docstring says what each headline lacks.

## Roadmaps this one depends on that are still pull requests

These are named on `*Needs:*` lines:
- PressureLawsAndTaggedPackets
- PressureLawsAndTaggedPacketsPartIII
- PressureLawsAndTaggedPacketsPartIV
- PressureLawsAndTaggedPacketsPartXI
- ArithmeticTensorProductFormulaPartX

All five are earlier in the merge order, and the section check reads each at the head listed above.

Named only in prose (Summary, Conventions, comparisons, Scope, Downstream consumers), with no needs edge:
- ZerosOfEllipticLFunctions, RankAndOrderOfVanishing (§4.1) and PressureLawsAndTaggedPacketsPartXII (§0.8(a)), all earlier in the merge order;
- MetricUltraproductsOfNormedRings;
- PressureLawsAndTaggedPacketsPartVI and PressureLawsAndTaggedPacketsPartIX, which are consumers.

PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartX are named only in Scope and ownership and in the orientation outline of 4.9. They own what this roadmap leaves out; they are not suppliers. None of them has a roadmap pull request.

EntropyAndSourceCoding §1.4 is cited only in comparisons. It is the supplier addition already on this branch (commit `e5779e5`).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form: no declaration, and a docstring naming each of the three headlines (1.2(e), 2.5(c), 4.9(b)) with the carriers it lacks. I made one edit to it: the germ-stage bullet now says that Tau Ceti has the algebra structure on germs (`Filter.Germ.algebra`) and that neither library has scenes. The header stays `module` / `import Mathlib.Order.Filter.Germ.Basic`, a module that exists at the pin. Elaboration is clean.

I re-checked statability by searching the pinned Tau Ceti by object. The only `Stage` structures are private helpers in unrelated files (ModCat flatness, model theory, CW towers, descriptive set theory, Polish spaces). The only `Flow` structures are network and electrical flows. There is no `Scene`, `Deck`, `Desk`, `Setup`, `Radio`, `Console` or `Tripods`.

## Supplier replacements and duplication removals

- **Tau Ceti `Filter.Germ.algebra` replaces a restatement.** This is `TauCeti/Order/Filter/Germ.lean` at pin `f98bd9c`: `instance algebra : Algebra R (Germ l A)`, with `algebraMap_eq` giving `r ↦` the constant germ of `algebraMap R A r`.
  - The package's 2.5(a) built the K-algebra structure on A* by hand ("made a K-algebra through the constant germs A → A*"). Its Mathlib contract said that Mathlib gives no algebra instance, which is true of Mathlib alone.
  - 2.5(a) now cites the Tau Ceti instance. Its algebra map is the same map (k ↦ the constant germ of the image of k in A).
  - The 2.5 `*Needs:*` line gains "Tau Ceti `Filter.Germ.algebra`".
  - `## Exact supplier contracts` gains `### From Tau Ceti`, and the Mathlib bullet says the algebra structure is Tau Ceti's.
  - Scope and ownership records it under "It leaves" as already in the library.
- **Duplication sweep, by object, against main and the open roadmap pull requests** (`roadmaps grep` at the heads and on main):
  - DigitSupply, GateStep, ConsoleSupply, live games, the germ stage, the entropy Ruzsa inequality, doubling defect/constant and `Filter.Germ`.
  - GateStep and ConsoleSupply: no match anywhere.
  - DigitSupply and live games: only PressureLawsAndTaggedPacketsPartVI and PressureLawsAndTaggedPacketsPartIX, consumers that cite this roadmap's 2.4 and 4.8.
  - "germ stage" on main: only Hyperfunctions, where "Banach germ stage" is an unrelated phrase.
  - Doubling constants on main and at heads: sets and measures (AlmostPeriodicityAndBohrSets, RealVariableHarmonicAnalysis, ECM, Varifolds). No deck entropy.
  - `Filter.Germ` users (MetricUltraproductsOfNormedRings, ContinuousRankLatticesAndFiltrations and others): none states a stage or the algebraic ultrapower of an algebra with operators.
  - Entropy Ruzsa: PressureLawsAndTaggedPacketsPartXI §3.8(a) and PressureLawsAndTaggedPacketsPartXII §0.8(a) state it for combine, that is, two one-desk decks at start 0. This roadmap keeps the general 1.2(e) and 1.2(g) (all decks, a homomorphism, a further deck), and its Scope says so in one paragraph, as in the package. Part XI §3.8(a) also describes decks in prose but says "no statement here uses decks", so it does not own them.
  - No other removal.
- **Observation, not acted on.** PressureLawsAndTaggedPacketsPartXI §0.15 and PressureLawsAndTaggedPacketsPartIV §1.1 both carry the consequences of the flow laws. That is between those two roadmaps. This one cites Part IV §1.1, as filed.

## Review remarks applied (REV-PKG-PressureLawsAndTaggedPacketsPartV~2, accepted)

- **N01 (Łoś/Keisler): applied in both places.**
  - The Locators of 2.5 now read "first-order ultraproducts are the subject of SaturationAndQuantifierElimination §0.4, which states Keisler's saturation theorem for them and takes Łoś's theorem from Mathlib".
  - "Compared only" in Scope now reads "SaturationAndQuantifierElimination §0.4 (Keisler's saturation theorem for first-order ultraproducts; Łoś's theorem is Mathlib's)".
  - Checked on main: §0.4 is "Ultraproducts", stating Keisler's theorem and naming Łoś's theorem as Mathlib's `Ultraproduct.sentence_realize`.
- **C02 (Part XII §0.8(a)):** already applied in the package by the red-team repair. It is present in Scope.
- **C01 (two additions to EntropyAndSourceCoding take §1.4):** unresolved, see below.

## Other fixes from the reviewer's re-read

- **Scope and ownership, "It leaves", PressureLawsAndTaggedPackets.** The list named §§1.4–1.9, 2.1–2.5, 2.9 and 2.10. The layers also use §1.1 (scenes, frames, cells) and §1.3 (signal models), and §1.4 was not described in words. The bullet now reads "scenes, frames and cells, signal models, the lifted projections e^W, flows, …" with §§1.1, 1.3–1.9, 2.1–2.5, 2.9 and 2.10.
- **Summary.**
  - Dropped the ownership sentence "The calculus on one stage and at the prime 2 and the proofs of the named statements are later parts." The brief keeps ownership bookkeeping out of the Summary, and Scope says the same.
  - The neighbours sentence now reads "Mathlib and Tau Ceti germs and ultrafilters".
  - The Summary is 554 words before the cut and about 530 after. It is a long roadmap, and every remaining sentence carries the end goal, the headlines with hypotheses, the neighbours or the layer guide, so I cut nothing more.
- Nothing a mathematician would flag as false, vacuous or unsourced remained after the adversarial pass below.

## Unresolved

- **EntropyAndSourceCoding §1.4 is added twice.** The open pull request carrying EntropyProfilesAndGaussianModels (#7099) adds its own §1.4 to Layer 1 of EntropyAndSourceCoding, and this branch adds "Entropy of products of independent labels in groups" as §1.4. The second to merge renumbers its addition and its citations. Here those citations are the comparison sentence after 1.2's needs line, the Comparison paragraph of 1.2, the Scope paragraph on the Shannon counterparts, the "Compared only" line, the contract under `### From TauCetiRoadmap.EntropyAndSourceCoding`, and the Tao10 note in `sources.toml`.
- **N04 of the first package review is not done.** It asks for two lines in EntropyAndSourceCoding: a References entry for Tao10 (cited by the added unit) and a Downstream-consumers line for this roadmap. The port edits no other roadmap's folder, so I did not add them. They are lines the addition rule allows in the supplier's lists, for the worker to add when it applies the addition. I did not check whether that README has such lists.
- **Proofs left to PressureLawsAndTaggedPacketsPartX.** The proofs of DigitSupply, Layouts and Transmission, and the T1 proofs of the T2 outlines of 3.6 and 3.7, are left to Part X, which has no roadmap text yet. The statements are all here.

## Citations checked (at the heads named, or on main)

| section | cites | found | states what is used? |
| --- | --- | --- | --- |
| 1.1, 1.2 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8 | head 4300cfd (`### 1.6`, `### 1.7`, `### 1.8 The flow laws`) | yes |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | head 3406cbf (`### 1.1 Consequences of the flow laws`) | yes |
| 2.3 | PressureLawsAndTaggedPackets §§1.1, 1.3 | head 4300cfd | yes |
| 2.3 | ArithmeticTensorProductFormulaPartX §4.3 | head 23f50cc (`### 4.3 Tripods data`) | yes |
| 2.5 | Tau Ceti `Filter.Germ.algebra` | pin f98bd9c, `TauCeti/Order/Filter/Germ.lean` | yes (pointwise R-algebra on germs along any filter) |
| 3.6 | PressureLawsAndTaggedPackets §§1.4, 1.5, 1.7, 1.9, 2.2, 2.9 | head 4300cfd | yes |
| 3.6 | PressureLawsAndTaggedPacketsPartXI §1.2 (d)(ii), (d)(iii) | head 820666f: "(ii) Finite interpolation. Let k be a field, α a finite set and M a k-subalgebra …"; "(iii) Separation. For a forward world w on a finite α …" | yes |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.3, 2.4 | head 4300cfd | yes |
| 4.8 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.9, 2.10; PressureLawsAndTaggedPacketsPartIII §4.10 | heads 4300cfd, bc161b8 (`### 4.10 Layer structures and Local`) | yes |
| 4.9 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.10; PressureLawsAndTaggedPacketsPartIII §§3.7, 4.10 | heads 4300cfd, bc161b8 (`### 3.7 Witt prisms`, `### 3.8 The prism statement holds`) | yes |
| Conventions (prose) | RankAndOrderOfVanishing §4.1; PressureLawsAndTaggedPackets §§2.11, 5.8 | head 12317da ("For real σ, let P(σ) be the statement …"); 4300cfd (§5.8 "Under WAPI …", and WAPI is the conjunction of the world rules and the tag rule, its 2.1) | yes |
| Scope (prose) | PressureLawsAndTaggedPacketsPartXI §3.8(a); PressureLawsAndTaggedPacketsPartXII §0.8(a) | heads 820666f, 496b84b: both state `H_y(Y) + combine(x, X, z, Z) ≤ combine(x, X, y, Y) + combine(y, −Y, z, Z)` | yes |
| 2.5, Scope (prose) | SaturationAndQuantifierElimination §0.4; AlmostPeriodicityAndBohrSets §3.1 | main ("### 0.4 Ultraproducts"; "### 3.1 Ruzsa calculus for measures") | yes |
| Summary | TateShafarevichFiniteness; ZerosOfEllipticLFunctions | main; head a88d793 | names only |

Every backticked Mathlib name was checked at pin `9a422c5`:
- `isLocalizedModule_iff_isBaseChange`: BaseChange.lean:55.
- `IsIntegralClosure.isLocalization`: DedekindDomain/IntegralClosure.lean:63.
- `Ultrafilter.of`, `Ultrafilter.of_le`, `Ultrafilter.eventually_or`: Ultrafilter/Defs.lean:305, :308, :164.
- `Filter.Germ.const_inj` (`[NeBot l]`) and `Filter.Germ.LiftPred`: Germ/Basic.lean:274, :297.
- `NumberField.IsTotallyComplex`: TotallyRealComplex.lean:219.
- `IsLocalizedModule.eq_zero_iff`: LocalizedModule/Basic.lean:1132.
- `NumberField.RingOfIntegers.basis`: NumberField/Basic.lean:338.
- `AddMonoidHom.coprod`: `to_additive` of `MonoidHom.coprod`, Group/Prod.lean:472.

Every cited file path exists.

## Ownership against open work

I checked by object with `roadmaps grep` over main and every open roadmap pull request head, including the 110 sibling checkouts listed for this job. This roadmap is the owner of decks, stages, watches, games, the germ stage, radios, stations, steps, barriers, consoles, Digits, Layouts, GateStep, Transmission and ConsoleSupply. No other roadmap states them, and the consumers in the family (Parts VI, IX, XI and XII) cite this roadmap for them. No declaration of `Suggested.lean` carries a name from another roadmap, since it has none.

Overlaps (`scratch/overlaps.md`): no open pull request changes this roadmap or drops an id it cites. The one item is the double §1.4 above.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 support well defined under dropping | c′ with Ω_c′ nonempty, and the hypothetical empty Ω_c′ | range(f ∘ pr₁) on Ω_c × Ω_c′ = range f when Ω_c′ ≠ ∅; with Ω_c′ = ∅ it would be ∅. Desks have nonempty symbol sets, so it is never ∅ | true | none |
| 1.1 Check, independent copies | x over ℤ with support {0, 1} | {0, 1} + {0, −1} = {−1, 0, 1} ≠ {0} = support(0) | true: a monoid, not a group | none |
| 1.1 Check, prod against diagonal | same x | #support(prod(x, x)) = 4; diagonal: 2 | true | none |
| 1.1(c) map(x, 0) | any x | push(x, const 0) = point(0) by (b) | true | none |
| 1.2(c) monotonicity rank(x, t) ≤ rank(x + z′, t) | z = map(z′, inl) in the triangular law with u = 0 | map(x, inl) + map(z′, inl) = map(x + z′, inl); rank(map(·, inl), t ∘ pr₁) = rank(·, t) | follows | none |
| 1.2(c) second data-processing form | b = 0, φ = id | 0 + y + x = y + x; with rank(x, t) ≤ rank(x + y, t) | follows | none |
| 1.2(d) n·x | n = 0, 1 | ent(0) = 0 ≤ 0; ent(x) ≤ ent(x) | true | none |
| 1.2(e) headline, degenerate | φ = 0, b = 0; x = 0, φ = id | φ = 0: ent(x) ≤ ent(x + z), so δ ≥ 0. x = 0: ent(z + b) ≤ ent(z) + ent(b), so ent(x + x) ≤ 2ent(x) and δ ≤ ent. The Summary's "hence δ ∈ [0, ent(x)]" follows from (e) alone | true | none |
| 1.2(e) Shannon analogue | B = 0, φ = id; ℤ/2 fair bits X, Z, B independent | H(X) + H(Z) ≤ H(X + Z) + H(X): 2 log 2 ≤ log 2 + log 2 | true (equality) | none |
| 1.2(f) ent(x + flip x) | z = x, w = flip x in the corollary | ent(x) + ent(x + flip x) ≤ ent(x + x) + ent(flip x + flip x) = 2ent(x + x), so ≤ ent(x) + 2δ | true | none |
| 1.2(f) excess | coordinates of prod(x, x) + map(x, Δ), Δ(a) = (a, −a) | (x₁ + x₃, x₂ − x₃): x + x and x + flip x; (ent + δ) + (ent + 2δ) − 2ent = 3δ | true | none |
| 1.2 Check, point decks | x = point(a) | prod + map(Δ) = point(2a, 0); ent = 0 = 3δ(point a) | true | none |
| 1.2 Check, diagonal over ℤ/2 | ent(x) > 0 | push(x, a ↦ 2a) = point(0); "defect" = −ent(x) < 0 | the wrong model is excluded by δ ≥ 0 | none |
| 2.3(b), (f)(i) point action | c = 1, −1, 0 | cut = id, 0; at c = 0: cut_n(0) + cut_(−n)(0) = 0 + 0 ≠ id | true; c ≠ 0 needed | none |
| 2.3(e) Ge/Le, point action | nonzero x | under ceiling (n, c) ⟺ c ≥ 0; Ge(r) needs −r ≥ 0 and Le(r) needs r ≥ 0, so rate 0 only | true | none |
| 2.3(e) Mark monotone | a ≤ b | −b ≤ −a gives cap(n, −b) ⊆ cap(n, −a) | true | none |
| 2.3(f)(iii) horizontal normals | frames F, G | site(±h_G) = (±1, G(0)) = (±1, 0), for every G | equivalent | none |
| 2.3(f)(iv) tilt flip | t = 2 | site(tilt_(−l)(2)) = (2, ray(i, s)) = site(−tilt_l(−2)); against −tilt_l(2): (−2, ray(i, s)) | sign as stated | none |
| 2.4(c) pair rule | c = 0 | 2e^(−1) = 0.7358 ≤ 1 | true | none |
| 2.4(c) batch | n = 3, a = 2, b = 0.9 | e^1.1 = 3.0042 ≥ 3; 3e^(−2) = 0.40601 ≤ e^(−0.9) = 0.40657 | true | none |
| 2.4(c) Win bind | scopes | V ⊆ sees(t′) ⊆ sees(t), so the implication applies | true | none |
| 2.4 Check, sizes | g = 1 | e^32 = 7.896·10^13; size 0: z ∈ {−1, 0, 1} | true | none |
| 2.5(a) algebra map against Tau Ceti | k ∈ K | `Filter.Germ.algebraMap_eq`: germ of (fun _ ↦ algebraMap K A k), the constant germ of k's image, the package's map | same structure | cite Tau Ceti |
| 2.5(a) choice lemma | x_i a counterexample where one exists | at 𝒰-most i, p_i(x_i) holds, so no counterexample exists there | true | none |
| 2.5(c) high(l, t) + high(−l, −t) | offsets ±ε | cut_n(ε) + cut_(−n)(−ε) = id; with equal signs in the point action, id + id = 2·id | true; opposite signs needed | none |
| 2.5(c) ceiling of high cuts | d > 0, ε ≤ d; sign − | {< d} ∩ {< ε} = {< ε}; −ε < d always | true | none |
| 2.5 Check, principal ultrafilter | i₀ = (t₀, ε₀), c ∉ t₀ | {i ≥ (t₀ ∪ {c}, ε₀)} ∌ i₀ | not finer than atTop | none |
| 3.6(a)(ii) localisation route | R = O_K, S = image of ℤ ∖ 0, A = K | K = S⁻¹O_K (`IsIntegralClosure.isLocalization` with ℤ ⊆ ℚ, K/ℚ algebraic); M → K ⊗_(O_K) M is localisation (`isLocalizedModule_iff_isBaseChange`); kernel = S-torsion = ℤ-torsion = 0 | true | none |
| 3.6 Check, torsion | ℤ/2 for W(A_w) | (ℤ/2)^(n_K) ≠ 0 maps to K ⊗ ℤ/2 = 0 | injectivity fails without torsion-freeness | none |
| 3.6(a)(iii) constants | x = c | tune(c) = c·ε(signal(Σ_a δ_a)) = c·1 | true | none |
| 3.6(a)(v) tune(1) on a hue | point (i, r), r > 0 | s_i(1) fixed by cut_h(r/2) and cut_(−h)(−r/2); composite e_({q₁ < r/2} ∩ {q₁ > r/2}) = e_∅ = 0 | true | none |
| 3.6 Check, step costs | Step(x, x, id, c) | c ≥ e_x − e_x = 0 | true | none |
| 3.7 fees | t = 0, ±1, −10 | 0.5, 0.85355, 0.14645, 0.0024814 ≤ 0.1; fee(t) + fee(−t) = 1 | true | none |
| 3.7(b) fee slope | fee′(t) | (1/2)(t² + 1)^(−3/2) ≤ 1/2 | true | none |
| 3.7(b) compact cost | g = 1 | #Pad(e) = 5 ≤ 3e; e^(−32)(1 + 2) ≤ e^(−1) since 3 ≤ e^31 | true | none |
| 3.7 Check, split cost | g = 1, t = 0 | price(e^8) = log 5961 = 8.692994; price(e + e^8) = log 5967 = 8.694000; cost ≈ 0.000503; bound 10e^(−32) + 4e^(−7) = 0.003648; e^(−1) = 0.367879 | true | none |
| 3.7(d) one play | N = ∅; N ≠ ∅ | cost 0 with Step(x, x, id, 0); 0.9·#N·c < #N·c for c > 0 | true | none |
| 4.8 Check, admissibility | 3/4, 1/3 in ℚ | 4·(3/4) = 3 ∈ ℤ; 1/3 · 2^n ∉ ℤ | true | none |
| 4.8 Check, binary digits | H = 1, 2; w = 0; k = 35 | κ₀ = 1.22795, D = 3.14904; κ₀ = 1.83820, D = 5.5975; at w = 0 the family {1, −2} has sum e^(Hκ₀)(2 + √2), half the bound; deficit 4.828·2^(−k/2) < 2.7·10^(−5) first at k = 35 | true | none |
| 4.8 Check, Supplies | Supplies(…, b, 1, b), w = 1 | a_b < a_b fails | true | none |
| 4.8 Check, tint | L = 4, m = 4, 2 | (1, 1, 1, 1); (1, 1, ϖ, ϖ) | true | none |
| 4.9(a) GateStepAll gives GateStep | Galois F | specialisation; Engines does not depend on T | true | none |
| 4.9 Check, F = ℚ | K with κ : K → ℚ | K ≅ ℚ, not totally complex, so Engines(P, C) holds vacuously | true | none |
| 4.9(b) status | OAI26lib Sharp/Gates.lean at 25d68c0 (fetched) | `theorem gates [PrismAPI] (layers : Local) (digits : DigitSupply) (layouts : Layouts) : GateStep`, proof from `Console.supply` and `transmission` | filed status borne out as text | none |

## Filed text

| Filed section | In the roadmap | Result |
| --- | --- | --- |
| Scope, analytic input, statuses, owned elsewhere, notation | Summary, Conventions, Scope and ownership | reworded, as in the package. The citations follow the filed ones to the ids the suppliers have now (Part I §§1–5, 8, 9, 16 → PressureLawsAndTaggedPackets 1.1–1.9, 2.1–2.5, 2.9–2.11, 5.8; Part III §§7, 8, 10 → 3.7, 3.8, 4.10; Part IV §1 → 1.1; ArithmeticTensorProductFormulaPartX §12(b) → 4.3; RankAndOrderOfVanishing §5 → §4.1). The filed "SaturationAndQuantifierElimination §0.4" comparison is now worded as that section states it (N01) |
| §1 | 1.1 | same |
| §2 | 1.2 | same, (a)–(f), with (g) added beside (e), which follows from it. The route of (a)–(b): corrected: RT-PressureLawsAndTaggedPacketsPartV~2b/C02 (filed "Part IV §1(a)–(c), (f)", now "(a)–(d) and (f)" with the growth bound) |
| §2, the addition to EntropyAndSourceCoding | EntropyAndSourceCoding §1.4 (on this branch, commit `e5779e5`) | moved: to the end of Layer 1 as 1.4 |
| §3 | 2.3 | same, on any set J of axes (seven from Layer 3 on) |
| §4 | 2.4 | same |
| §5 | 2.5 | same. The K-algebra structure of A* is now cited from Tau Ceti `Filter.Germ.algebra`, the same structure the filed text describes ("a commutative K-algebra with the constant germs A → A*") |
| §6 | 3.6 | same, with (a)(v)–(vii) and the upgrade of (c) at the filed statuses |
| §7 | 3.7 | same; (a) wording "wall" defined; (e) ConsoleSupply T2 as filed |
| §8 | 4.8 | same |
| §9 | 4.9 | same: (a), (b) with the filed status, and the outline kept. GateStepAll and (c) are added. "Manuscript and differences", the imports sentence: corrected: REV-PKG-PressureLawsAndTaggedPacketsPartV/C01 (the clause on Fees.lean and the exception of MNP.lean with its import of Price/Defs.lean) |
| Why it matters (end goal) | Summary, first two sentences; the draft pull request body | reworded |
| Known sources | References, `sources.toml` | same |

## Beyond the filed text

Added in this port:
- The citation of Tau Ceti `Filter.Germ.algebra` in 2.5(a), its `*Needs:*` line, `### From Tau Ceti` and Scope.
- The fuller list of PressureLawsAndTaggedPackets sections in Scope's "It leaves".

Carried from the package, all accepted:
- 1.2(g);
- 2.3(f);
- the Mark form at every rate in 3.7(a);
- the codomain of the split's second barrier map;
- GateStepAll and 4.9(c);
- the Checks;
- the Comparison section;
- the contract with PressureLawsAndTaggedPacketsPartXI §1.2;
- the Scope sentence on PressureLawsAndTaggedPacketsPartXII §0.8(a).

## Doubts about the filed text

None. For the filed status of §9(b) ("proved in the collection's Lean development"), I opened Sharp/Gates.lean at commit 25d68c0: `gates` has the filed hypotheses and conclusion, and it composes `transmission` with `Console.supply`. The status stays as filed. I did not open Transmission.lean or Realize/Console.lean in this port; earlier rounds read them as text. Nothing in the library was built.

## Untrusted text

Nothing suspicious in the reports, reviews or files read.


Pull request: #8425 (roadmap/pressure-laws-and-tagged-packets-part-v at 89e6608)
