# PORT-RestrictionSpacesOfStationsPartII

- **Branch:** `roadmap/restriction-spaces-of-stations-part-ii`, from main at 5a5aba8.
- **Head commit:** 8a7fff1e5 `RestrictionSpacesOfStationsPartII: roadmap (README, Suggested.lean, metadata)`.
- **Folder:** `TauCetiRoadmap/RestrictionSpacesOfStationsPartII/` (`README.md`, `Suggested.lean`, `metadata.toml`). Nothing outside the folder changed. `additions.json` lists one addition, 4.21, whose supplier is this roadmap itself, so no other roadmap's folder is touched.

## Checks

**Build.** `lake build TauCetiRoadmap.RestrictionSpacesOfStationsPartII.Suggested` ends with

    Build completed successfully (5414 jobs).

There is 1 warning, the only one: `Suggested.lean:61:8: declaration uses 'sorry'` (`IsTensorLiftAt.norm_le_one`).

**Push gate:**

    gate RestrictionSpacesOfStationsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f)

**Dependency check** (`gate --depcheck … --movable`):

    depcheck: 153 roadmaps, 794 edges, 0 problem(s)

It shows no UPWARD, CYCLE or `moved:` line.

**Section check** (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f)
    sections: 0 finding(s) against 5a5aba878d49 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Elaborated signatures.** I appended `#check @` lines for the three declarations to `Suggested.lean`, built the module with the command above, read the output, and then restored the file byte for byte (a `diff` against the package's file is empty). The output:

    tensorLiftGenerators : (p : ℕ) → [Fact (Nat.Prime p)] → (K : Type u_1) → [inst : Field K] → Set (Gal(K/ℚ) → K)
    IsTensorLiftAt : (p : ℕ) → [Fact (Nat.Prime p)] → {K : Type u_1} → [inst : Field K] → (Gal(K/ℚ) → K) → Prop
    @IsTensorLiftAt.norm_le_one : ∀ {p : ℕ} [inst : Fact (Nat.Prime p)] {K : Type u_1} [inst_1 : Field K] {f : Gal(K/ℚ) → K},
      IsTensorLiftAt p f → ∀ (σ : Gal(K/ℚ)) (v : K →+* ℂ_[p]), ‖v (f σ)‖ ≤ 1

All three keep `[Fact (Nat.Prime p)]` and `[Field K]`. `norm_le_one` quantifies over every σ and every ring map `v : K →+* ℂ_[p]`, as README 4.21(a) says ("K a field, p a prime, every σ ∈ Gal(K/ℚ), every ring map v : K → ℂ_p"). No binder was lost and nothing changed.

**Citations lead list** (`citations.md`): 3 leads, HyperfiniteLengthCategoriesPartII §1.4, HyperfiniteLengthCategoriesPartIII §3.14 and HyperfiniteLengthCategories §2.5. Each is "no roadmap on main or in an open pull request". The three roadmaps are accepted designs on the board (`packages/<name>/design/`), earlier than this roadmap in the merge order, and nothing else. So these leads are not broken citations. The section check reads their unsigned ids without a finding (see Unresolved).

## Draft pull request body

The source collection's formal assemblies reach three results from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Each assembly uses, in one step, the family's headline, which RestrictionSpacesOfStationsPartVI proves under the prism statement of PressureLawsAndTaggedPacketsPartIII: for every fair boat, some printing of its sheets gives hoisted plates that satisfy the nine pages and the gauge law and carry an air satisfying the air page. This roadmap, Part II of RestrictionSpacesOfStations, states those plates and their laws.

Over station parameters (RestrictionSpacesOfStations), it builds the following.
- Widths and live slots.
- Matrices and branch and local families over the station field, with their sizes divided by n.
- Coordinates in a kit.
- Motors, which give the cold sections, the double-bar hot sections and their windows.
- Crops of free bars, lattice modes and notches.
- The printing of twenty-seven operations.
- The nine pages (98 clauses) with the price page, and trials and factories.
- Tails, tensor units and universal orders at the station, and the gauge law.
- Plus slots and the air with its page.
- Drips, mounts and wraps.

The pages are hypotheses: the roadmaps that build plates prove them. What this part proves follows from definitions, single pages, or its two suppliers RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartIV. Its headline theorems are the following.
- Crops of free bars are free bars.
- Wraps inside free bars of length at least 2B give free bars of length B.
- The dimension facts in a factory.
- Tensor lifts at p are integral at every embedding into ℂ_p, and tensor units are closed under products.

`Suggested.lean` states the last of these, for every field K. The crops, wraps and factories need length categories at a scale, rolling actions and station parameters, which neither the pinned Mathlib nor the pinned Tau Ceti has.

## Roadmaps this one depends on that are still pull requests

- **Open pull requests:** RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIV and PressureLawsAndTaggedPacketsPartIII.
- **Board designs only, with no pull request yet:** HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII. All three are earlier in the merge order.

No citation uses an id that only an open revision defines, and the overlap report lists no open pull request that changes this roadmap or drops an id it cites.

## What moved from the Lean to the README

Nothing moved. The package's `Suggested.lean` already met the Lean form. It has the following.
- A module docstring that names the not-statable headlines (crops 1.5, wraps 5.20, factories 3.16(b)) and the carriers each lacks.
- Two definitions with real bodies on native carriers: `tensorLiftGenerators`, a `Set` of maps `Gal(K/ℚ) → K`, and `IsTensorLiftAt`, membership in every subring containing it.
- One sorried headline, `IsTensorLiftAt.norm_le_one`.

It has no sorried data, no `set_option`, no example, and only Mathlib imports (`Mathlib.Analysis.Normed.Field.Instances`, `Mathlib.NumberTheory.Padics.Complex`). The file is byte-identical to the package's.

## Supplier replacements and duplication removals

None. The duplication sweep was by object, over main (`TauCetiRoadmap/`, `Completed/`) and the 155 open roadmap heads listed in `open-pull-requests.md`. I searched for tensor lifts and tensor units, free bars, crops, drips and wraps, pages, notches, universal orders and printings.
- **This family's other roadmaps.** Hits are only in RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartIV, RestrictionSpacesOfStationsPartV and RestrictionSpacesOfStationsPartVI. They cite this roadmap's sections (for example RestrictionSpacesOfStationsPartIII cites "RestrictionSpacesOfStationsPartII §1.4(b)" for the crop projection), or, in the case of RestrictionSpacesOfStationsPartIV §0.23, state the definitions that this roadmap cites.
- **Other roadmaps.** The remaining hits are other notions with the same words: `tensorLift` of coalgebras in BordismFormalGroups, and the monoidal unit in MathematicalQuantumTheoryDictionary.
- **Lean names.** No roadmap's `Suggested.lean` declares tensor lifts at a prime. This roadmap's declarations live in its own namespace.
- **Pinned libraries.** Mathlib and Tau Ceti state neither 4.21(a) nor (b). The library leads (`library-matches.md`) return no hits.

**Ownership.** This roadmap owns the plates, the pages, tails, the gauge law, the air, wraps, and section 4.21. Section 4.21 belongs beside RestrictionSpacesOfStationsPartIV §0.23, which is still a pull request, so by the addition rule it is stated here and says where it belongs. Ownership against open pull requests was checked through the open heads listed in the brief.

## Changes made in the port

1. **Opening overview.**
   - The paragraph of neighbours now names five: RestrictionSpacesOfStations, the HyperfiniteLengthCategories roadmaps, RestrictionSpacesOfStationsPartIV, RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStationsPartVI.
   - PressureLawsAndTaggedPacketsPartIII (Frobenius, diffLog) is left to the supplier contracts; it is still named in the Summary's second sentence for the prism statement. RestrictionSpacesOfStationsPartV is left to Downstream consumers.
   - "which the later parts prove for their plates" became "which the roadmaps that build plates prove for their own plates". This is more accurate: RestrictionSpacesOfStationsPartVI and the InterpolationAtRetainedPlaces and RestrictionToSynchronizedIntervals roadmaps prove pages, not only later Parts of this family.
   - The tensor-lift headline bullet was tightened, with no change of statement.
   - The first two sentences, the end goal and the chain, are unchanged.
2. **One treatment of Check-only sections (review note REV-PKG~3/N02).**
   - The *Needs:* lines of 3.9, 3.11, 3.12, 3.14, 3.15 and 3.16 listed sections that only their Checks use, while 4.17 and 5.19 kept such sections off their lines. I took them off, so that each *Needs:* line lists what its statement and route use. The removed sections:
     - 3.8, from 3.9 and 3.14;
     - 3.10, from 3.11;
     - 3.11, from 3.12, 3.14 and 3.15;
     - RestrictionSpacesOfStations §§5.18 and 5.19, from 3.16.
   - I checked each statement and route against the removed id. For example, 3.15(12) uses "coherent", defined in 3.10, so 3.10 stays on its line; and 3.16(a) uses the rate of RestrictionSpacesOfStations §5.17, which stays.
   - The Dependencies of Layer 3 repeat the new lines and keep their sentences naming what the Checks alone use. The Conventions sentence on *Needs:* lines now says this.
   - No in-layer edge removed here crosses a layer, so the forced order of the layers is unchanged. Both checks stay clean, with 794 edges.
3. **Notation clash (fix found on the final read).**
   - 4.18(a) and two of its Checks wrote R for an arbitrary commutative ring, while the Conventions fix R = R_G, the residue field at G. The ring is now S, as in RestrictionSpacesOfStationsPartIV §0.23, which 4.18(a) recalls; S′ in the universal-case Check.
   - The statement is unchanged, since only a bound letter was renamed.

The other remarks of the accepted review and of the red-team rounds were already applied in the package:
- C01: `IsTensorUnitAt.mul` deleted.
- C02: the 4.21 wording.
- N03: about `sources.toml`, which is not part of the folder.

## Unresolved

- **Unsigned ids of the HyperfiniteLengthCategories roadmaps.** On the *Needs:* lines and in the Dependencies, the ids of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are written with the roadmap's name and no `§` (for example `HyperfiniteLengthCategoriesPartII 1.1`).
  - The reason: the three roadmaps are board designs with no pull request, so the section check cannot resolve a signed id, and it would report one as UNRESOLVED.
  - RestrictionSpacesOfStations at its open head uses the same form.
  - The package's repair (FIX-PKG~3) showed, in a clone holding the designs, that the content repository's reader takes these ids as edges to those roadmaps: 65 edges, none read as this roadmap's own.
  - Still, the brief's house form is the signed one. When those roadmaps reach a pull request or main, the ids should be signed and the Conventions sentence on the unsigned form dropped (review notes REV-PKG~3/N01 and RT~2b/N02).
- **Length of the opening overview.** It is about 627 words (lines 3–15), above the brief's "about 500 for a long one". The roadmap has 21 sections, four headline theorems with full hypotheses, a three-roadmap end goal and five neighbours. I kept each of these and trimmed only the neighbours paragraph and one bullet.

## Supplier citations checked

Each heading was opened at the head or design named. Each row's "states what is used" was read at the clause level by the package's reviews (REV-PKG~3, FIX-RT~2). This port re-read the following:
- RestrictionSpacesOfStationsPartIV §0.23 in full;
- the Conventions of PressureLawsAndTaggedPacketsPartIII, for Frobenius at v, Frob_v and diffLog(K, p) = v_p(disc K)·log p/n_K, and its §3.6(a);
- the headings of RestrictionSpacesOfStationsPartVI §§1.2, 1.4 and 5.31.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §§1.6, 1.7 | yes, #9131 at 6d21986 (lines 180, 211) | yes | slots and their order; station parameters, 1 ≺_v(u) bar (c) |
| 1.2 | RestrictionSpacesOfStations §§1.1, 1.2, 1.5, 1.7 | yes, 6d21986 | yes | rowHt, clearing prices, station fields, n > 0 |
| 1.2 | PressureLawsAndTaggedPacketsPartIII Conventions, §3.6 | yes, #8415 at 2c122f3 (lines 34, 292) | yes | Frobenius at v, Frob_v, diffLog; existence for Galois K, (a) |
| 1.3 | RestrictionSpacesOfStations §§1.1, 1.4, 1.5, 1.7, 1.20, 1.21 | yes, 6d21986 (1.20 at line 237, 1.21 at 255) | yes | kits and bounds (a); row-sum size; basis against conjugates |
| 1.4 | RestrictionSpacesOfStations §§1.7, 2.8, 2.9, 2.10, 5.17, 5.18 | yes, 6d21986 | yes | rolls, free bars, quotients (d), gauges (a)–(b), red_p(⊥) = ⊥ |
| 1.5 | RestrictionSpacesOfStations §§2.8, 2.9, 2.10 | yes, 6d21986 | yes | Im_a free of length B − a (2.9(a)); quotient by an image (2.10(f)) |
| 1.6 | RestrictionSpacesOfStationsPartIV §0.23 | yes, #9137 at b1f4b7f (line 56) | yes | lattice modes (shape ∈ {0, 1, 2}, shift ∈ ℤ) |
| 1.6 | RestrictionSpacesOfStations §§1.6, 1.7 | yes, 6d21986 | yes | slot order, ord |
| 2.7 | RestrictionSpacesOfStations §§1.5, 1.6, 3.11 | yes, 6d21986 (3.11 at line 401) | yes | embeddings at p; slots; radial views |
| 3.8–3.15 | RestrictionSpacesOfStations §§1.6, 1.7, 2.8, 2.9, 3.11, 5.17 | yes, 6d21986 | yes | as listed per section |
| 3.10 | PressureLawsAndTaggedPacketsPartIII Conventions | yes, 2c122f3 | yes | diffLog for sepBill |
| 3.16 | RestrictionSpacesOfStations §5.17 | yes, 6d21986 (line 579) | yes | rate δ of a gauge |
| 4.18 | RestrictionSpacesOfStationsPartIV §0.23 | yes, b1f4b7f | yes | T_p(K), tensor lifts and units, universal orders, (a) |
| 4.21 | RestrictionSpacesOfStationsPartIV §0.23 | yes, b1f4b7f | yes | the definitions, and (a), the tensor lifts as a subring |
| 5.19, 5.20 | RestrictionSpacesOfStations §§1.6, 2.8, 2.9, 2.10, 5.17 | yes, 6d21986 | yes | rolls, free bars (a), (d), quotients |
| all | HyperfiniteLengthCategories 2.4–4.9, HyperfiniteLengthCategoriesPartII 1.1–4.12, HyperfiniteLengthCategoriesPartIII 1.2–4.15 | board designs only | yes, per FIX-PKG~3's line-by-line table | no pull request yet (Unresolved) |

**Mathlib at the pin.**
- `Subring.closure` and `Subring.mem_closure`: `Mathlib/Algebra/Ring/Subring/Basic.lean` 484 and 487.
- `PadicComplex`: `Mathlib/NumberTheory/Padics/Complex.lean` 141. `PadicComplex.isNonarchimedean` at 206, and `CharZero ℂ_[p]` at 248.
- `norm_mul`: `Mathlib/Analysis/Normed/Ring/Basic.lean`, about line 774, under `NormMulClass`.
- `Matrix.diagonal`: `Mathlib/Data/Matrix/Diagonal.lean` 51.
- `Int.castRingHom`: `Mathlib/Data/Int/Cast/Lemmas.lean` 84.
- In `Mathlib/Algebra/Order/Floor/Semiring.lean`: `Nat.le_ceil` 179, `Nat.ceil_mono` 182, `Nat.ceil_natCast` 216, and `Nat.ceil_lt_add_one` 357. The last has the hypothesis 0 ≤ a, which the README's route of 1.2(d) respects (x ≥ 0).
- `Module.Basis.equivFun`: `Mathlib/LinearAlgebra/Basis/Defs.lean` 221, inside `namespace Module`.

## Adversarial mathematics pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) live; width; loft a width iff roomy | slot band (1, 2), t = 1; t = 2·slotCap; loft with d = bigger and with d = basic | b = 2, 1/a = 1, t = 1 ≤ slotCap, so live; 2·slotCap > slotCap, so not live; loft = v(mid(basic, bigger)) is moderate at bigger; 1 ≺_v(basic) loft, so not moderate at basic | true | none |
| 1.1(c) μ_s < floorWide | live s | μ = t·log(b/a) ≤ t·log 2 ≤ 0.6932·t < t ≤ slotCap, and 1 ≺_slotCap floorWide | true | none |
| 1.2(c) three sizes of a prime | powMat(p, 1) = p·1 | rowHt = log p; ht = home(p)/n = logSize(p) = fare(p, 1) = log p/n | true | none |
| 1.2(c) price ≤ ht on OK only | scalar(1/2) | ht = log⁺(1/2)/n = 0. Every b clearing it has b/2 integral and nonzero, so |N(b)| ≥ 2^[K:ℚ] and max_σ |σb| ≥ 2. b = 2 attains log 2, so price = log 2/n > 0 | the Check is true; the hypothesis is needed | none |
| 1.2(c) ht(A + A′) ≤ max + 1/n | sums of rows | log(x + y) ≤ log(2·max) = log max + 0.693 ≤ log max + 1, divided by n | true | none |
| 1.2(c) home(m)/n ≤ logSize(m) | m = 0, m = 1, m = p^e | 0 = 0 (log 0 = 0); 0 = 0; e·log p/n = fare(p, e) | equality | none |
| 1.2(d) step and fare | x = log p/(2n); x = −1; x = 0 | ⌈1/2⌉ = 1, fare = log p/n ∈ [x, x + log p/n]; ⌈−n/log p⌉₊ = 0, fare 0 ≥ −1; step 0, fare 0. A floor would give 0 < x at x = log p/(2n) | true | none |
| 1.3(b) | ℚ(i), kit (1, i), cost 0, x = 1 + i | surcharge = log 2 + 1 = 1.6931; |σx| = 1.4142 ≤ e^1.6931 = 5.437; w = log √2 = 0.3466 bounds the coordinates by e^2.0397 = 7.69 ≥ 1. Third bound: |σ((Ax)_r)| ≤ e^(rowHt A)·e^(s + w), then +s | true | none |
| 1.3(a) act | ℚ, A = (1/2) | coeff(1/2) = 0, so act(A)x = 0 ≠ x/2 for x ≠ 0 | true for integral A only, as stated | none |
| 1.4(c) window | (ℤ/p⁴)^m, ρ_t = p^t, B = 2 | dim V₂ = 4m = 2B·m; film = pV₂ ≅ (ℤ/p³)^m, dim 3m = (3B/2)m; Im_B(film) = p³V₂, dim m = (B/2)m; Vy ≅ (ℤ/p²)^m, dim 2m = B·m | true | none |
| 1.4(c) Vy = crop(V₂, B/2, B) | a = B/2, b = B | a + b = 3B/2 ≤ 2B, so 1.5(b) applies | true | none |
| 1.5(b) | X = (ℤ/p³)², a = 1, b = 2; X = ℤ/p³, a = b = 2 | pX/p³X ≅ (ℤ/p²)², length 2 = b, mass 2; p²X ≅ ℤ/p, length 1 ≠ 2 when a + b = 4 > 3 | true; hypothesis needed | none |
| 1.5(c) | x ↦ px, ℤ/p² → ℤ/p³, b = 1; b ≥ B; b < 0 | injective (px ≡ 0 mod p³ gives x ≡ 0 mod p²), but 1 ↦ p ≡ 0 mod p; Im_b = 0 gives f itself; Im_b = everything gives 0 → 0 | equal lengths needed; degenerate b fine | none |
| 1.6(b) twists, flags | twist(twist(sep, 3), −3); flag(twist(ratio, 5)), flag(twist(canon, 5)) | (1, 0) = sep; load(3) + load(−3) = 3/n − 3/n = 0; 0; 1 | true | none |
| 1.6(c) notch | standard n = 4, band (1, 2), t = 1, i = 2 and i = 0 | ord(s) = 4; thickness min(1, 2/4) = 1/2 and ord 2 = min(4, 2); thickness 1/4 and ord 1 = min(4, 1). A min(s.t, i/n) form gives thickness 0 at i = 0 | true | none |
| 1.6(c) res μ_(notch(s, 0)) = 0 | station n | μ ≤ log 2/n = 0.6931/n, tiny at G | true | none |
| 2.7 count | the seven groups | 3 + 4 + 4 + 3 + 6 + 5 + 2 = 27; 26 legality fields (no field for permit) | true | none |
| 2.7 pairing | bands (1, 2), (2, 4), p = 2, k = 1; band (3, 6) | t.a = 2 = 2¹·1, t.b = 4 = 2¹·2; 3 ≠ 2 | true | none |
| 3.8(9) | m = 1; dimension count | logSize(1) = 0, so x ≈ 0, res x = 0, dim V(x) = 0; unit·(res x + res y) = unit·res w | true | none |
| 3.9(2) | I empty; I a point; x = −1 without the width hypothesis | 0 = unit·min(res x, 0), as res x ≥ 0; at x = μ_s, rank = unit·res μ_s = dim X(s); 1·min(−1, 0) = −1 ≠ 0 | the hypothesis is needed | none |
| 3.10 consistency | integral permit, clauses (4), (9), (7), (10)–(12) | p^(sm − sm″)·AA′ = (p^(sm′ − sm″)A)(p^(sm − sm′)A′); p^(−e)·p^e = 1; the exponents shift m − shift m′ ≥ 0, sepBill ≥ 0, ratioBill ≥ 0 | consistent | none |
| 3.10 sepBill | ℚ(i), disc −4, p = 2 and p ∤ 2 | diff(2) = v₂(−4)·log 2/2 = log 2, ⌈1⌉ = 1, sepBill = 2·ord(s); diff = 0, sepBill = 0 | true | none |
| 3.11(21)–(23) sign | twist(canon, e), e ≥ 0 | cost = −unit·res(fare·ν). The range is B·unit·res μ − unit·res(fare·ν) ∈ [0, B·unit·res μ], as ν ≤ μ/a (1 − a/b ≤ log(b/a); at a = 1, b = 2: 0.5 ≤ 0.693) and fare/a is moderate at d while bar is not | true; the opposite sign breaks it | none |
| 3.11(19)–(20) | e = 0, ratio mode, h = 0 | flag = 0, powY = changeY(m, m) = id by (12); Im_0(Y) = Y ≤ Y both ways | true | none |
| 3.12(6)/(7) | p ≠ q; p = q with m = twist(canon, −j) | cost 0, c = 0: (3B/2)·M; cost = +unit·res(fare(q, j)ν) = c: (3B/2)·M = dim Im_(B/2)(Y₂) = (2B − B/2)·M | agree | none |
| 3.12(4)–(5) poured dimension | T ≥ Im_B(Y₂), Y₂ free 2B, mass M | Ker_B = Im_B, of dimension BM ⊆ T; dim Im_B(T) = dim T − BM; dim Y = BM, matching 3.11(1) | agree | none |
| 3.13(b) booked | A = vert 1; menu {2, 3} | htB = ht(natMat N) = log N/n = logSize(N), with equality; N = 6^booking and logSize ∈ [floorWide·1.7918, floorWide·1.7918 + 1.7918/n) | true | none |
| 3.14(6), (11) | b = a and b = a·p; x = s.t·log p, b = s.b ≤ 2s.a ≤ p·s.a | mass 0 and unit·res x = dim V(x); mass unit·res(s.t·ℓ_s) = unit·res μ_s = dim Y(s, p, canon)/B | agree with 1.4(c), 3.8(2) and 3.11(1) | none |
| 3.15(3) | bands (1, 2), (2, 4), t = 1, p = 2, k = 1 | ν_t = 1/2 − 1/4 = 0.25 = 2⁻¹(1 − 1/2); dim = unit·res(0.6931/4) = 0.1733·unit | true | none |
| 3.15(6)–(7) | same | c₂ = 0 ≤ 0.1733 ≤ c₁·μ_s = (2·0.6931/2)·0.6931 = 0.4805; in general 1 − t.a/t.b ≤ ℓ ≤ t.b/t.a − 1 (0.5 ≤ 0.693 ≤ 1) | consistent | none |
| 3.16 count | the nine classes | 9 + 13 + 12 + 23 + 14 + 1 + 1 + 13 + 12 = 98 | true | none |
| 3.16 non-vacuity | unit = 0, plain liner ⊥, every object zero | every clause 0 = 0·(…), or a map between zero objects; dim V(1) = 0 ≠ 1 = res 1 | pages alone do not force dimensions; factory (b) needs unit = 1 | none |
| 3.16(b) | factory, width x | dim v(x) = dim V(x) (den = ⊥) = 1·res x; V₂ free 2B with mass res x by 1.4(c) | true | none |
| 4.17(a)–(c), Check | i = 0, i ≥ ord(s) | notch(s, 0) is live with res μ = 0, so Y(notch) has dimension 0 and the tail is Y(s); notch(s, i) = s, so the tail is ker id = ⊥ | true | none |
| 4.18(a) universal order | k = (1, 0); k = (2, 1, 0); h = 2 for the first | entries ξ − 1 ∈ I and (ξ − 1)² ∈ I²; in S = ℤ[x, x⁻¹] at I = (x − 1), x − 1 ∉ (x − 1)² | true | ring renamed R → S (notation clash with R_G) |
| 4.18(c) quantifiers | U before ∀ A, A′, h, i | U depends on f, label, k only, as filed | as filed | none |
| 4.21(a) | K = ℚ, p = 3: 3 and 1/3; K = 𝔽₃ (no ring map into ℂ_3); K = ℚ(i), p = 2: (1, 0) | |3|₃ = 0.3333 ≤ 1, a lift; |1/3|₃ = 3 > 1, not a lift; vacuous, and 0 is a "unit"; (1, 0) is not a lift although both its values are integral (RestrictionSpacesOfStationsPartIV §0.23, Checks), which is consistent since (a) is only a necessary condition | true; the converse is false and is not claimed | none |
| 4.21(b) | K = ℚ, p = 3: 2·5 = 10; 2·3 = 6 | |10|₃ = 1, a unit; |6|₃ = 0.3333, not a unit (needs both factors units) | true | none |
| 4.21 Lean context | `[Field K]` only; `K ≃ₐ[ℚ] K` | elaborates; for char p fields, ℚ acts by the field's `qsmul`, so the AlgEquivs are the ring automorphisms, as the README says | generality agrees with the README ("every field") | none |
| 5.19(a) plus slot | band (1/bar, 2/bar), t = 1 | 1/a = bar ≤ bar²; b = 2/bar ≤ 1 < slotCap; t = 1 < loft; bar is not moderate at d, so bar > slotCap and the slot is not live | true | none |
| 5.19(b) onMiddle(⊥) | U = ⊥ | red₂(p, den) = den₂(p), hull ⊥, image ⊥ | true | none |
| 5.20(b) | ℤ/p⁴, B = 2, S = pX | Im_2 X = p²X ≤ S; ker π = p³X = Im_2 S; drip ≅ ℤ/p², length 2, mass 1 | true | none |
| 5.20(c) | ℤ/p³, B = 1 (B′ = 3 ≥ 2); ℤ/p², B = 2 (B′ = 2 < 4) | drip ≅ ℤ/p, length 1, mass 1; S = 0 is a wrap but drip = 0 ≠ a bar of dimension 2 | true; the hypothesis 2B ≤ B′ is needed | none |
| 5.20(c) route | depth at t ∈ [0, B] | Ker_t X = Im_(B′−t) X ≤ Im_B X ≤ S, as B′ − t ≥ B; dim ρ_t(π D) = dim D − tm − (dim D − Bm) = (B − t)m | route closes | none |

## Filed text

The filed text (board issue 41561) has twenty numbered sections.

| filed section | here | status |
| --- | --- | --- |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded. The comparison filed as an addition to LinearFormsInLogarithms §3.2 follows that text to RestrictionSpacesOfStations §§1.20–1.21, where the board placed it. LinearFormsInLogarithms is on the brief's list of roadmaps never cited as suppliers, and the README names it only in prose, as "the roadmap on linear forms in logarithms" |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded; checked clause by clause this round, same hypotheses |
| §6 | 1.6 | cited: RestrictionSpacesOfStationsPartIV §0.23 for the lattice mode, the same pair (shape ∈ {0, 1, 2}, shift ∈ ℤ). Modes, twists, flags, validity and notches are stated here |
| §7 | 2.7 | reworded |
| §8 | 3.8 | reworded |
| §9 | 3.9 | reworded; the *Needs:* line no longer lists 3.8, which only its Checks use (statement unchanged) |
| §10 | 3.10 | reworded |
| §11 | 3.11 | reworded; the *Needs:* line no longer lists 3.10, which only a Check uses |
| §12 | 3.12 | reworded; the spare exponent is written j; the *Needs:* line no longer lists 3.11, which only a Check uses |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded; the *Needs:* line no longer lists 3.8 and 3.11, which only Checks use |
| §15 | 3.15 | reworded; the *Needs:* line no longer lists 3.11, which only a Check uses |
| §16 | 3.16 | reworded; checked clause by clause this round. The *Needs:* line no longer lists RestrictionSpacesOfStations §§5.18–5.19, which only a Check uses |
| §17 | 4.17 | reworded |
| §18 | 4.18 | (a) cited: RestrictionSpacesOfStationsPartIV §0.23(a). It states the filed definitions and the closure of tensor lifts under 1 and products; it writes S for the ring and requires S in the lowest universe, with an argument that the universe does not matter. (b), (c) reworded, with the quantifier order as filed. This port renames the ring R → S in the recalled definition, a bound letter, to avoid the clash with R = R_G |
| §19 | 5.19 | reworded |
| §20 | 5.20(a), (b) | reworded; the filed statement at length 2B stays a target beside 5.20(c), which is said to imply it |

The statuses are as filed: definitions, or T1, with "proved in the collection's Lean development" where the filed text says so. Filed citations are carried. Citations of the family's Parts I and VI by § follow the board's ids (for example Part VI §4 becomes RestrictionSpacesOfStationsPartVI §1.4, and §31 becomes §5.31). No report under `reports/` has a `corrected:` row.

The end goal of the filed "Why it matters for the library" opens the Summary, in the README's own words. It names ZerosOfEllipticLFunctions (open PR), RankAndOrderOfVanishing (open PR) and TateShafarevichFiniteness (on main). The chain runs through RestrictionSpacesOfStationsPartVI and the prism statement of PressureLawsAndTaggedPacketsPartIII.

## Beyond the filed text

- Section 4.21 (tensor lifts are integral; tensor units are closed under products).
- Clause 5.20(c) (wraps inside bars of length at least 2B).
- The Checks, worked examples, supplier contracts and the `Suggested.lean` statement of 4.21(a).
- From this port:
  - the trimmed neighbours paragraph of the Summary;
  - the uniform treatment of Check-only uses on the *Needs:* lines;
  - the letter S for the ring in 4.18(a).

## Doubts about the filed text

- **"Proved in the collection's Lean development."** The filed statuses rest on OAI26lib (openai/math at 25d68c0), which was not built. The first package review checked the cited files textually and found no `sorry`, `axiom` or `native_decide`. I did not reopen the repository; the statuses stay as filed.
- **The end goal.** The filed text speaks of the source collection's formal proofs of three results: the zeros of elliptic L-functions on Re s = 1, rank equal to the analytic order of vanishing, and finiteness of Ш, all for machine-written, unrefereed manuscripts. The Summary repeats it as "reached from named inputs", as filed. TateShafarevichFiniteness on main states finiteness only through a period-bound predicate, which agrees with "from named inputs".

## Untrusted text

Nothing in the filed text, the package reports, the reviews, or the supplier READMEs and designs read here asks for anything outside this job.


Pull request: #9230 (roadmap/restriction-spaces-of-stations-part-ii at 8a7fff1)
