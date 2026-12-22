# Triage report: TARGET-RestrictionToSynchronizedIntervalsPartII

**Verdict:** `part-ii` on RestrictionToSynchronizedIntervals.
**Name:** RestrictionToSynchronizedIntervalsPartII (the filed name; used by no roadmap, pull request
or package).
**Brief:** `packages/RestrictionToSynchronizedIntervalsPartII/target.md`. It carries conventions
C1–C12 and the general statements G1–G3.
**Manifest:** `packages/RestrictionToSynchronizedIntervalsPartII/sources.toml`, with OAI26BSD and
OAI26lib. `sources check` reports 0 problems. No text is missing.

## What I read

- The whole filed text (`packages/RestrictionToSynchronizedIntervalsPartII/filed.md`), §§1–15,
  the why, the sources and the licence.
- The board issues of the seven sibling parts (#42327, #42329–#42334), read-only. I also read:
  - VerticalFluxReduction II–III (#42192, #42193);
  - LocalDifferentsThroughEmbeddings I–II (#42586, #42587);
  - InternalWeakCurves I–II (#42777, #42778);
  - the other targets of the Tate–Shafarevich group (#42588, #42589, #42643–#42647, #42677–#42680,
    #42717–#42719, #42739–#42741).
- The triage files on the board of every supplier the filing names: HyperfiniteLengthCategories I,
  II, III, VI; RestrictionSpacesOfStations I, II, III; EllipticCurveEnvironments;
  InterpolationAtRetainedPlaces II, III, V; ExtractionOfGaussianFlags. I also read their filed
  texts.
- RankAndOrderOfVanishing at its pull request #7620 (`roadmaps show`), §4.1, Downstream consumers,
  and Scope and ownership.
- ArithmeticDynamics §5.36 and ExplicitNumberFields §0.7 on main.
- The pinned Tau Ceti file `TauCeti/GroupTheory/Perm/WreathProduct/Basic.lean`.
- The Mathlib files of the declarations in C12.

## Searches (ownership and duplication)

1. **`roadmaps grep`** over main and every open roadmap pull request (the mega pull requests
   #4629, #7284, #3027, #5447, #2772 filtered out):
   - `RestrictionToSynchronizedIntervals`: no match;
   - `sound scan|SoundScan`: no match;
   - `EllipticRank/(Igneous|Down|Desk)|RankCircuits/(Igneous|Archive|Marker)`: no match;
   - `viaEmbedding`: only K3BlochGroups and SchurWeyl, which use Mathlib's `Equiv.Perm.viaEmbedding`
     for embedded symmetric groups. Neither has the block action;
   - `fromBlocksZero₂₁|block upper triangular`: only uses of block-triangular matrices in other
     subjects (LinearQuadraticControl, RealSemisimpleLieGroups, RealisationOfMatrixRankFunctionals,
     DimensionModulesAndDefinableSubspacesPartII and others). None has the payload group;
   - `painted permutation|payload`: payload bits of Boolean circuits only.
2. **Board files.** I grepped every `filed.md` and `target.md` on the board for the library folders
   the filing restates: `Igneous`, `Archive/`, `Marker/`, `Down/`, `Desk/`, `Oscillator`, `AEP`,
   `HZMod`, `HGrid`, `Grid/`, `Ramp/`, `Frames/`, `Freeze/`, `Leaf/`, `Place/`.
   - Only this filing restates them.
   - `Desk/{Concert, Score}` are ExtractionOfGaussianFlags §9's.
   - `Desk/{Finale, Exit}` are named by RestrictionSpacesOfStationsPartIII as outside it.
   - `Down/{Finish, Test}` are InterpolationAtRetainedPlacesPartV's.
   - `Place/{API, Complete}` are located by RestrictionSpacesOfStationsPartIII.
   - `XTR/AEP` and `Oscillator` occur nowhere else.
3. **Sibling issues.** The library folders each sibling restates are disjoint from this part's
   (target.md, Scope). Part VIII names `Desk/Result.lean` under "Located only". Part III restates
   `Down/Pencil`, not `Down/{Fluency, SoundScan, Stage}`.
4. **Internal residues and matrices.** I grepped the board filed texts for `HMatrix`, `★Matrix`,
   `★ZMod`, `HGL`, `internal matri…` and `internal residues`.
   - VerticalFluxReduction has Mat_G, matrices over Z_G, which are a different object.
   - GlobalAndLocalRegisters mentions internal matrices acting on wires, from the manuscript.
   - No owner of ★ZMod, ★Matrix or ★GL.
   - HyperfiniteLengthCategories §§6–7 owns internal types, |·|ₕ, [n], index data and internal
     vectors. Those are cited.
5. **Packets, lanes, the block action.** HyperfiniteLengthCategoriesPartVI §13(e) owns packets on a
   type, lanes and relay. I read its filed text: "relay applies a permutation of packets to every
   packet of a lane, keeping the extra bit". It has no block action.
6. **The camp and soundstages.** InterpolationAtRetainedPlacesPartII §1 owns stage data,
   StageLimits, soundstages, params and finish.
   - I read §1(a)–(c). Its constants U, R, H, floorG, ceilG and T are the camp's u, r, h, G, sharp
     and T.
   - Its comparisons occur only inside a T2 route, not as stated clauses.
   - The camp object is not there. Hence C9.
7. **PlaceAPI.** I read three places:
   - LocalDifferentsThroughEmbeddings (#42586) §8. It states the class (§8(b), nine statements) and
     names RestrictionToSynchronizedIntervalsPartII §8 on its Needs line. Its remark says that this
     part's §8 "states fields 2 and 8, each with a classical proof".
   - The RestrictionSpacesOfStationsPartIII triage, G2. It makes the inertia criterion (field 2) an
     unconditional final target, 2(c′)(i).
   - No supplier of this part depends on LocalDifferentsThroughEmbeddings. I grepped the supplier
     triage files: RestrictionSpacesOfStations I and III and EllipticCurveEnvironments name it as a
     consumer only.

   So the class must not be imported here (C5), and both fields are theorems (G1).
8. **The wreath product.**
   - ArithmeticDynamics §5.36 is "Wreath recursion: Aut(T^d_{n+1}) ≅ Aut(T^d_n) ≀ S_d". It uses
     `TauCeti.WreathProduct` and does not define it.
   - The pinned Tau Ceti defines `TauCeti.PermutationWreathProduct` (a semidirect product of
     (X → D) by Q along `mulAutArrow`) and `TauCeti.WreathProduct D ι` (Q = Perm ι).
   - It also has the coordinate laws `mul_left`, (a·b)(x) = a(x)·b(a.right⁻¹ • x), and `inv_left`.
   - So the filed isomorphism (π, c) ↦ (c∘π⁻¹, π) lands in `TauCeti.WreathProduct M T` (C4, G2).
9. **Block matrices.** Mathlib has `Matrix.fromBlocks_multiply` and, in
   `LinearAlgebra/Matrix/SchurComplement.lean`, `Matrix.fromBlocksZero₂₁Invertible` with
   `Matrix.invOf_fromBlocks_zero₂₁_eq`. The inverse there is fromBlocks(A⁻¹, −A⁻¹BD⁻¹, 0, D⁻¹),
   which is exactly §6(a)'s.
   - Neither library has the group of pairs (bend, delta), or its homomorphism into GL(I ⊔ K, R).
   - The library's Payload is over ℤ only. Hence G3.
10. **Other Mathlib names the filing gives**, all found in the pinned Mathlib:
    - `Equiv.Perm.viaEmbeddingHom` and `Equiv.Perm.viaEmbedding_apply` (GroupTheory/Perm/ViaEmbedding);
    - `Function.Embedding.nonempty_of_card_le`;
    - `SemidirectProduct`, `NumberField.Embeddings.card`, `Nat.clog`, `ZMod.card`;
    - `NumberField.not_dvd_discr_iff_isUnramifiedIn` (NumberTheory/NumberField/Discriminant/Different).

**Consolidation.** No open target or design plans the same theory, so the verdict is not a merge.
- The siblings restate disjoint files.
- The supplier designs own what is cited.
- LocalDifferentsThroughEmbeddings states the class PlaceAPI, but it is a consumer.
- The homonyms are listed in target.md (Scope, C10).

**Not a duplicate.** Nothing on main, in a pull request, on the board or in the libraries states
filings, docks, the sound scan, the stage or Arranges (searches 1–3).

**Part II, not a new design.**
- The filing says this part rests on Part I only among its roadmap's parts, and it cites Part I
  §§12, 15 and 18.
- Parts VII and VIII cite it.
- The neighbouring families give Part I `design` and the later parts `part-ii` on Part I.
- Part I (#42327) is claimed and has no triage file yet.

## Checks of what the filing cites

**Supplier sections.** Every section and clause the filing cites exists in the filed text of its
supplier. I checked by script and read each one:
- HLC §§4–11, 7(d) and 8(c);
- HLC-II §§1, 2(c)–(e), 7, 12 and 14(a)–(f);
- HLC-III §§12(a)–(b) and 15(c);
- HLC-VI §13(e);
- RSS-I §§4, 5(a)–(b), 6(a) and 7(b)–(d);
- RSS-II §§1, 2(a), 4, 6, 7, 13, 16(a) and 18(c);
- RSS-III §§2, 7, 12(b), 12(d)–(e) and 13(a)–(b);
- ECE §§1(b), 12 and 13(a)–(d);
- IRP-II §1(b)–(c); IRP-III §11(f); IRP-V §27;
- EGF §§9(b), 9(e) and 14(e) (the headline clause, read in the text);
- VFR-II §3(b) and VFR-III §18 (issue texts);
- RSI-I §§12, 15, 17 and 18 (issue text);
- RankAndOrderOfVanishing §4.1, which states P(σ) with (a)–(d); P(1/2) is (b) under
  `RiemannHypothesis` and (c) unconditionally through GeneralizedRiemannHypothesisFromWindowBounds
  §5.2;
- ExplicitNumberFields §0.7;
- ArithmeticDynamics §5.36.

**HLC-II §14(a)** reads, in substance: for infinite x > 0, 1 ≺_x exp x; if 2 ≤ exp x, y > 0 and
x ≺ y, then 1 ≺_(exp x) exp y; and 1/2 ≤ log 2 ≤ 1. The first clause of §2(a) here is the first of
these (C3).

**Suppliers' triages list this part.** Each supplier triage on the board already names it as a
consumer:
- RSS-I, with Calibrates in its C7;
- RSS-II and RSS-III, with 2(c′) in its G2;
- ECE, IRP-II, IRP-III, IRP-V, EGF and HLC-VI §13(e);
- HLC I–III, which list the family as a whole.

**Consumers.** I extracted every citation of "Part II" in the sibling issues, keeping only those not
followed by I or V:
- Part I: Scope, §14(b);
- Parts III–VI: the common Scope paragraph, §14(b);
- Part VII: §12, in its notation paragraph, and "roll(z) satisfies SoundScan (Part II §12)";
- Part VIII: §§8, 10–11, 11(a), 11(c), 12(b), 13, 14, 14(b), and "its comparison with Arranges is
  in Part II §15, items 3–8".

LocalDifferentsThroughEmbeddings §8 cites "RestrictionToSynchronizedIntervalsPartII §8". All these
ids exist in the filed text.

## Checks of the sources

**OAI26BSD.** I fetched it through the service: author-page, commit 25d68c0, sha256 3f159abc…. The
printed pages come from the running heads:

| Item | Printed page | Witness |
| --- | --- | --- |
| §3.3.1 | 31 | OAI26BSD line 1448 |
| Theorem 3.26 | 46 | line 2218 |
| Proposition 3.43 | 63 | line 3077 |
| §3.7 | 86 | line 4246 |
| Definition 3.63 | 87 | line 4263 |
| Definition 3.64 | 87 | line 4283 |
| Theorem 3.65 | 88 | line 4317 |
| Theorem 3.75 | 96 | line 4740 |
| Theorem 3.80 | 102 | line 5046 |
| Theorem 3.82 | 107 | line 5269 |

What the items of §15 say agrees with the text:
- Definition 3.63 has lists of working packets, each with one inert bit, permuted by a permutation
  of the packet alphabet (lines 4263–4266).
- Theorem 3.82 assumes the arithmetic data of Proposition 3.43, the selection of Theorem 3.26 in
  range (3.9), and P-moderate log n, log[K:ℚ], root discriminant and basis costs. It concludes all
  the conclusions of Theorem 3.80 (lines 5269–5279).
- For the elliptic data of §3.3.1 it takes P₀, s₀, F₀, N₀ (line 5280).
- Its proof takes G = e_.2 in Theorem 3.75 (line 5286).
- Theorem 3.80's conclusions (1)–(3) are the two-sided hypotheses, the matching of Theorem 3.65 and
  condition Q of Theorem 3.75 (lines 5054–5060).

**OAI26lib.** I fetched 37 files at commit 25d68c0 through the service: the 33 files the filing
restates (RC/Place/API among them, for §8) and the 4 it only locates, RC/Place/Complete,
RC/Analytic/PNT, ER/Desk/Premium and ER/Desk/Finale. The manifest key is
RC/Archive/Foundation.lean.

A script compared each filed "file:a–b" range with the file. Extraction line = file line + 4. In
every file:
- the range lies inside the file;
- the range encloses the declarations listed in target.md C2;
- there is no `sorry`, `axiom` or `native_decide`.

Spot readings:
- RC/Archive/Foundation: Filing at file line 16 (OAI26lib line 20), with fields E, effective :
  PNT.Effective, Spect with index data and Nonempty, even, spect_mod, staff, K0 and bound_K0. Also
  paramsAt :52, lanes :65, params :67, lanes_card :79 (lines 56, 69, 71, 83).
- ER/Desk/Result: Arranges at :16 (extraction line 20), with the order ∃ k, 10^12 ≤ k ∧ ∀ z, z.K0 =
  std k → ∀ p : Concert, ∃ d : Dock z.params, Nonempty (Album d.station p) ∧ History
  d.station.toTrial. It agrees with the filed §14(b).
- ER/Desk/History: History :15. ER/Down/SoundScan: SoundScan :16. ER/Down/Fluency: rayCanon :16,
  fluency :25. Each agrees with §§12 and 14(a).
- ER/Down/Stage: stage :13 and finish_stage :36, the latter proved by `rfl` (C9).
- ER/XTR/AEP/Act: act :36 uses `Perm.viaEmbeddingHom (place S P B)` composed with onBlock, and
  falls back to 1 on infinite types. place :23 comes from `Function.Embedding.nonempty_of_card_le`
  with Nat.mul_div_le.
- RC/Marker/Panels: Payload :15, and mat : GL (I ⊕ K) ℤ :57. The payloads are over ℤ (G3).
- RC/Place/API: the class PlaceAPI :18, with the fields unram_iff (Unram K p ↔ every inertial σ is 1)
  and rdLog_le (rdLog K ≤ log [K:ℚ] + Σ_(p∈s) log p when every p ∉ s is unramified).
- RC/Archive/Field: job_unram :49, field_rd :60, field_ram :67 and staffed :73 take [PlaceAPI].
  staffed also takes Calibrates.
- ER/Desk/Premium: luxury, the rendering contract's term, at :8.

## Why the G items

- **G1.**
  - The filing itself calls the two fields of PlaceAPI classical: the inertia criterion, and
    Serre's bound at the base ℚ.
  - The first is now an unconditional final target of RestrictionSpacesOfStationsPartIII (2(c′),
    its triage G2).
  - The second is ExplicitNumberFields §0.7 in root-discriminant form, read at the base ℚ: there
    ρ_ℚ = 1 and P(K/ℚ) is the set of ramified primes. With `NumberField.not_dvd_discr_iff_isUnramifiedIn`
    and nonnegativity it gives R_K ≤ log[K:ℚ] + Σ_(p∈s) log p.
  - So (c)–(e) hold without the class.
  - LocalDifferentsThroughEmbeddings expects this part to state field 8. That is §8(f).
- **G2.** The filed route of §7(c) computes the isomorphism onto the wreath product and calls it
  known. Stating it makes the group laws of painted permutations a consequence, and cites the
  pinned declaration instead of a theorem about trees.
- **G3.** §6(a) is already stated over every ring. The payload group and mat are the same
  construction over every ring R. The library fixes ℤ only because its moves use integer matrices.
  The filed ℤ form stays.

## Suspicious text

None. The filed text, the issue texts and the library files contain no instruction to the reader.

## Not done here

No design work. No Lean was elaborated: a triage writes none.
