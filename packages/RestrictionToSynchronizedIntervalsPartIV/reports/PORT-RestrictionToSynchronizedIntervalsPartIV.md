# PORT-RestrictionToSynchronizedIntervalsPartIV

- Branch: `roadmap/restriction-to-synchronized-intervals-part-iv`
- Head commit: `2c081b8ca57681142d8ae5cebe16b0f175056eab` (`2c081b8`), one commit on `8c8c970`, message `RestrictionToSynchronizedIntervalsPartIV: roadmap (README, Suggested.lean, metadata)`; it adds `TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/{README.md,Suggested.lean,metadata.toml}` and nothing else.
- Build (`lake build TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartIV.Suggested`): `Build completed successfully (310 jobs).` Warnings: 0. There is no `sorry` warning because the file declares nothing (see below).
- Gate: `gate RestrictionToSynchronizedIntervalsPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

This roadmap serves three arithmetic results that the source collection's formal proofs reach from named inputs:
- every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness).

The first two apply the family's arrangement theorem and its closing statement, which RestrictionToSynchronizedIntervalsPartVIII proves. The finiteness proof assembles a variant from the family's lemmas. Part IV gives Part VIII the guard theorem and radix synchronization. By the guard theorem, an internally finite menu of endomorphisms of the unit section detects attuned cuts. Radix synchronization says that the spread of an attuned cut is synchronized with the marquee's digits.

It works with plain plates, a marquee and a subobject U of the unit section V(1), with the pages and the plus page as hypotheses, and proves four headline theorems:
- *Hearing at every width.* If U is full and a live slot s is heard at the port width, evaluation from s keeps the reach of U at every width. Vertical integral matrices of moderate height also keep the reach at the slot's fine length.
- *Branch stability.* Suppose a labelling of the Galois group fits k bits and the k bit matrices keep the slot's reach. Then every branch family of moderate price keeps it. The proof splits along the bits into forks and descends stability along them.
- *The guard theorem and radix synchronization.* For a rig, a cut of height zero kept by every guard map is attuned. The guard maps are built from paddles, notches and the voices of slot evaluations at the slots of a linear mesh. The zone of the spread of an attuned cut is radix-synchronized.
- *The probe law.* For a client quote and a cart, the height of the preimage of U^Ports under the tube is the cost of the cart at the zone of the spread of U.

Layer 3 supplies the slot meshes, peers and the transport of stability from a mesh to every plus slot. Layer 5 gives the size budgets under which the guard theorem applies and compares the family's named scales with the horizon.

`Suggested.lean` states nothing: none of the four headlines is statable at the pins. Internal types, length categories at a scale, plates, slots, marquees and cuts are all missing. The module docstring names each headline and what it lacks.

## Roadmaps this one depends on that are still pull requests

- ExtractionOfGaussianFlags
- InterpolationAtRetainedPlacesPartII
- InterpolationAtRetainedPlacesPartIII
- RestrictionSpacesOfStations
- RestrictionSpacesOfStationsPartII
- RestrictionSpacesOfStationsPartIII
- RestrictionToSynchronizedIntervals
- RestrictionToSynchronizedIntervalsPartIII

Five more suppliers are on neither main nor an open pull request. They are accepted board designs that come earlier in the merge order: HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, HyperfiniteLengthCategoriesPartV and VerticalFluxReduction. I resolved their cited ids against those designs (`design/README.md` of each board package):
- HyperfiniteLengthCategories §§2.5, 3.6, 4.9 and 4.11;
- HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7 and 5.14;
- HyperfiniteLengthCategoriesPartIII §§2.5, 2.8, 3.9, 3.12, 3.13, 3.14 and 4.16;
- HyperfiniteLengthCategoriesPartV §1.1;
- VerticalFluxReduction §1.1.

Every id exists there, with the subject this roadmap uses. HyperfiniteLengthCategoriesPartII §5.14 states the sequences Qbits, Q, Slack, SlackS and Cloud and the horizon exponent, which it writes L. HyperfiniteLengthCategoriesPartV §1.1(c) defines precision, ceiling, low scales and thin elements at the collection's triple.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form. It has:
- one module docstring that names the four headline theorems as not statable at the pins and, for each, the carriers it lacks;
- an empty namespace;
- no `set_option`, no sorry'd data and no declaration.

It is kept unchanged, including its header `import Mathlib.Logic.Function.Basic`. The file needs no Mathlib module, and an extra import is not a finding.

Mechanical `#check`: the file declares nothing, so there is no signature to compare. Instead I temporarily appended `#check @name` for the 17 library names that the README backticks and built the module once. The temporary imports were Mathlib.Algebra.Order.Floor.Semiring, Analysis.SpecialFunctions.Log.Basic, NumberTheory.NumberField.InfinitePlace.Embeddings, FieldTheory.Galois.Basic, Data.Nat.Log and Data.Fintype.EquivFin. All 17 names elaborated, with the hypotheses the README states:
- `Function.invFun` needs `[Nonempty α]`;
- `Function.leftInverse_invFun` needs `Injective f`;
- `Nat.floor_le` and `Nat.ceil_lt_add_one` need `0 ≤ a`; `Nat.lt_floor_add_one` and `Nat.le_ceil` hold for every a;
- `Real.log_le_sub_one_of_pos` needs `0 < x`, `Real.log_le_self` needs `0 ≤ x`, and `Real.log_nonneg` needs `1 ≤ x`;
- `NumberField.Embeddings.card` needs an algebraically closed field of characteristic zero;
- `IsGalois.card_aut_eq_finrank` gives `Nat.card Gal(E/F) = finrank F E`;
- `Nat.pow_log_le_self` needs `x ≠ 0`;
- `Fintype.equivFin` holds as stated;
- `Nat.mod_mod` holds as stated, and `Nat.mod_mod_of_dvd` needs `c ∣ b`;
- `Nat.testBit` holds as stated, and `Nat.testBit_eq_decide_div_mod_eq` reads `x.testBit i = decide (x / 2 ^ i % 2 = 1)`.

I then restored the file byte for byte before the build and the commit.

## README changes relative to the package

The package README was already in the target order:
- title, the `**Summary.**` overview and `## How to read the build`;
- Conventions, then Layers 1–5;
- What the manuscripts state, Downstream consumers, Scope and ownership, Exact supplier contracts and References.

So no reordering was needed. Changes:

1. **Review remark C04** (a pointer to a term that the cited section did not use). In the table of words with two meanings, the row for spill now points at "the noise bound for a pencil of maps, RestrictionToSynchronizedIntervalsPartIII §1.2(e)". At the head of that pull request (`e69420a`), clause (e) of §1.2 is the labelled *Noise* bound, so the citation now points at the clause that carries the word.
2. **Review note N01.** The Conventions bullet "Statuses and the collection's proofs" now says what the line "Classification: elementary, stated inline" records (2.4, 3.8 and 3.9): the section's mathematical core is elementary and is stated and proved in full here rather than cited.
3. **Review note N02.** The table of words with two meanings has a new row: a ribbon f : Gal → ℕˢ (2.4), not to be confused with ribbon(s, x, y, A) of InterpolationAtRetainedPlacesPartIV §5.20. I checked that section at its head: ribbon(s, x, y, A) there is the hull of pairzone(s, x, y, A) in V(x) × V(y). The mention is outside every `*Needs:*` line and supplier list, and the dependency check reports no edge for it.
4. **Summary, neighbours.** The paragraph placing the roadmap had six supplier roadmaps. It now names four groups: the two HyperfiniteLengthCategories parts, the two RestrictionSpacesOfStations parts, RestrictionToSynchronizedIntervalsPartIII, and the consumer RestrictionToSynchronizedIntervalsPartVIII with what it takes (Downstream consumers). The clause on pocket scales (RestrictionToSynchronizedIntervals) was dropped from the overview; that supplier is still listed under Exact supplier contracts and on the Needs line of 5.15.
5. **Summary, branch-stability bullet.** "the k bit matrices of f keep R_(μ_s)" now reads "the branch actions br(s, bit_f(j)) of the k bit matrices of f (j < k) keep R_(μ_s)". This is the hypothesis of 2.6 exactly, and the change adds no claim.

**Review remarks already applied in the package.** C02 (the standard values of the Checks of 4.11, 4.14 and 5.15 are marked as checks of the arithmetic), C03 (exactness of μ_s + cuff = ports) and the question on the fixed slot of 3.9(b) (now located at RankCircuits/Square/Stamp.lean) were already in the package text.

**Remark C01 is not applied.** It asks for the section sign on the citations of HyperfiniteLengthCategories and its Parts II, III and V and VerticalFluxReduction once those suppliers have pull requests. They still have none: `roadmaps show` reports "no roadmap … on main or in an open roadmap pull request" for each. The sibling RestrictionToSynchronizedIntervalsPartIII (open) uses the same unsigned form for them. RestrictionToSynchronizedIntervals and RestrictionToSynchronizedIntervalsPartIII now have pull requests and are already cited with the sign. The Conventions sentence describing the unsigned form is kept.

`metadata.toml` is copied from the package (`topic = "math.NT"`, `core = true`). The format matches the folders on main, for example TateShafarevichFiniteness. The roadmap is number theory, a core area.

## Supplier replacements and duplication removals

None needed. The supplier citations already pointed at the owners, and no statement restates a supplier's.

**Duplication sweep, by object.** I ran `roadmaps grep` over main and the heads of the open roadmap pull requests for:
- jingle, voice(s, …), evaluation leakage, spill(, heard, tuned, attuned;
- guard menu, guard trim, rig;
- slot mesh, mesh slot, Nodes(N), chair(r), peers;
- bit matrix, calm below, the allowance al(x, k, j), the winding lemma, the notch span;
- the graph mask MM(s, x, y, …), RadixSync and radix synchronization, probe law, cuff;
- SlackS and Cloud_1, the statements that SlackS_j is low and Cloud_1 thin.

The only matches on the same objects are the owners this roadmap cites:
- MM: RestrictionSpacesOfStationsPartII §3.13, which defines it;
- RadixSync: RestrictionSpacesOfStationsPartIII §2.10, which defines it;
- the downstream-consumer and scope entries of RestrictionToSynchronizedIntervalsPartIII naming this roadmap.

The other matches are different objects:
- cuff in a pants decomposition, GeometricTopology;
- the uses of MM in RestrictionSpacesOfStationsPartVI §1.2 (item 20) and §5.28 (reductions red₂(p, MM)) and in InterpolationAtRetainedPlacesPartIII §5.25 (item 5, a bound by pairzone). These consume MM and do not restate 3.7;
- spill(keep_i^I, Y) in VerticalFluxReductionPartII, another leakage;
- Slack and Cloud comparisons (S1)–(S3) in ExtractionOfGaussianFlagsPartIII, which concern other scales, not the four comparisons of 5.16.

**Board packages.** In the HyperfiniteLengthCategoriesPartV and HyperfiniteLengthCategoriesPartII designs, nothing states that SlackS_j is low or that Cloud_1 is thin. RestrictionToSynchronizedIntervalsPartV (open, later in the family) restates nothing of this roadmap. Ownership against open pull requests was checked through these searches at their heads.

**Overlaps file.** It lists no pull request that changes this roadmap, no dropped id and no shared addition. Its closest open roadmaps are RestrictionToSynchronizedIntervalsPartIII, RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlacesPartIV, RestrictionToSynchronizedIntervalsPartV and RestrictionSpacesOfStationsPartII. I compared their scope sections with this roadmap's Scope and ownership: each object has one owner, and RestrictionToSynchronizedIntervalsPartIII's scope says it does not treat hearing, branch stability, guards, radix synchronization or the probe law, "which RestrictionToSynchronizedIntervalsPartIV states".

**Supplier additions.** None: `additions.json` is `{"additions": []}` and the plan declares no gap. The README has no `gap:` token and no "must provide".

## Dependency check

```
depcheck: 175 roadmaps, 1036 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionToSynchronizedIntervalsPartIII (#9483 at e69420a); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da); RestrictionToSynchronizedIntervals (#9486 at 4b990e9)
sections: 0 finding(s) against 8c8c970794fa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The check does not read the unsigned citations of the five board-only suppliers (review remark C01). I resolved them by hand against the designs, as listed under the dependencies above.

## Supplier citations re-read at the current heads

RestrictionToSynchronizedIntervalsPartIII moved to `e69420a`, whose one new commit only changes its Part V consumer entry. At that head I re-read the sections this roadmap uses:
- §1.3(a) (scalars commute with maps) and §1.7(a), (d) (discrete mean value n·(F(i + 1) − F(i)) ≤ F(n) − F(0); the size of function types at a pocket scale);
- §2.11 (b_k, w_k, shots(k), steps(k), coins(k) and readiness);
- §3.12 (forks f = a + z∘b with child_i = a + i·b; samples(k) = 4k + 4; the descent (b));
- §3.13(a) and §4.15(a)–(b) (depth = ⌊log₂|coords|⌋, 8(depth + 1) paddles);
- §5.16 (marquee with roomy, W > 0, spread, dim spread U = W·dim U);
- §5.17(a)–(d) (cursor(1) = base, link = copair(vx(x, w, 1), vx(y, w, natMat(cursor x))), torsion-freeness);
- §5.18(a)–(d) (parcel, reach(U, 1) = U, full cuts and splice, ports = ⌈loft²⌉ + 2, rows, cues, ad, notches, the dial theorem).

Each states what 1.1–1.3, 2.5, 2.6, 4.11–4.14 and 5.15 use. RestrictionSpacesOfStations §§1.5–1.7 at `cbeab32` also say what the roadmap uses: the station field is Galois, Gal is nonempty, slots with ℓ = log(b/a) and 0 < ℓ < 1, and the settings with T⁴ ≺_v(sharp) n. So does RestrictionSpacesOfStationsPartII §§1.1, 1.2 and 1.4 at `c369113`: live slots, widths, d, and Pass(x, y, A) as x + ht A ≲ y with A OK. The headings of every other cited section exist at the heads listed by the section check.

## Adversarial pass

Values computed by me for this port. The package review's table covers the same statements; I recomputed each value rather than copying.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Convention: leakage D(U, V) = dim U − dim(U ⊓ V) | two distinct lines U, V in a plane over a field | D(U, V) = 1 − 0 = 1; D(U ⊔ V, V) = 2 − 1 = 1; D(V, U ⊔ V) = 1 − 1 = 0 | counts what leaves; the witness is right | none |
| Convention: bit_f(j) reads bit j | f(σ) = 5, j = 0, 1, 2, 3 | 5 mod 2 = 1 ≥ 1; 5 mod 4 = 1 < 2; 5 mod 8 = 5 ≥ 4; 5 mod 16 = 5 < 8 → 1, 0, 1, 0; ⌊5/2^j⌋ mod 2 = 1, 0, 1, 0 (`Nat.testBit`) | agrees with binary digits and Lean core | none |
| Convention: links put the first summand low | (x, y, w) = (1, x, x + 1) | link = copair(vx(1, x + 1, 1), vx(x, x + 1, natMat(cursor 1))), cursor(1) = base (RestrictionToSynchronizedIntervalsPartIII §5.17(a)–(b) at `e69420a`) | unit summand unshifted, width-x summand shifted by base | none |
| 1.1(a) live ⊂ plus; port margin | band (1, 2), t = 1; band (1/bar, 2/bar), t = 1; loft = 3 and 1/2 | first: 2, 1, 1 ≤ slotCap (slotCap > 2), and ≤ loft, bar²; second: 1/a = bar ≤ bar², b = 2/bar ≤ slotCap, t = 1 ≤ loft, but 1/a = bar > slotCap; loft² + 2 − (loft + 1) = 7 at 3 (11 vs 4), 0.75 at 1/2 (2.25 vs 1.5) | strict inclusion; margin (loft − 1/2)² + 3/4 > 0 | none |
| 1.1(b) jingles | i = 0 | natMat(base⁰) = natMat(1) = 1, so jingle(0) = vx(1, ports, 1) | unshifted component present | none |
| 1.1(c) listening | U = ⊥; U = V(1) under the section page | ⊥: rows keep ⊥, R_ports = ⊥, f(⊥) = ⊥ ≤ R_(μ_s); V(1): reaches are the whole sections, conclusion f(V(ports)) ≤ X(s) | holds at both extremes | none |
| 1.2(a) | A = vert(1); A = 0 | br(s, vert 1) = id, so R ≤ R; br(s, 0) = 0, so ⊥ ≤ R | consistent | none |
| 1.2(c) at x = ports | x = ports | the claim is ev(s, ports)(R_ports) ≤ R_(μ_s), the definition of heard | consistent with the definition | none |
| 1.2(d) identity D(φS ⊔ P, P) = D(φS, P) | φS, P distinct lines in a plane | left 2 − 1 = 1, right 1 − 0 = 1; mirror D′ = dim V − dim(U ⊓ V): 1 − 1 = 0 vs 1 − 0 = 1 | holds for D, fails for the mirror (the Check is right) | none |
| 1.3(a) x̂ = ⌊x⌋ + 1 and the mean value | x = 0; x = 2.5; leakages (0, 1, 0, 1) at x̂ = 3 | 0 < 1 ≤ 1; 2.5 < 3 ≤ 3.5; ⌈0⌉ = 0 gives no step; i = 0: 3·(0 − 1) = −3 ≤ −1; i = 1: 3·(1 − 0) = 3 > −1; i = 2: −3 ≤ −1 | mean value alone does not force spill(3) = 0; 1.2(d) does | none |
| 1.3(b) target width | ht A = 1/2 at target μ_s; A = natMat(cursor 1) | Pass(μ_s, μ_s, A) asks μ_s + 1/2 ≲ μ_s, false; ht natMat(base) ≤ logSize(base) =ₐ 1, moderate at d, so 1.3(b) contains 1.2(b) | evaluation at μ_s + ht A is needed; consistent with 1.2(b) | none |
| 2.4(a′) split | a beating at 2, j = 1, f(σ) = 6 and 5 | 6: 6 mod 4 = 2 ≥ 2, bit 1, a(0) + (a(2) − a(0)) = a(2) = a(6); 5: 5 mod 4 = 1 < 2, bit 0, half₀ = a(1) = a(5) | holds | none |
| 2.4(a′) beat needed | R = ℤ, a(i) = i, j = 1, f(σ) = 6 | right side 0 + 1·(2 − 0) = 2; left side 6 | fails without the beat at j + 1 (Check right) | none |
| 2.4(a′) centrality | 2 × 2 integer matrices | E₁₂E₂₁ = E₁₁, E₂₁E₁₂ = E₂₂ | a general family is not central; 0, 1 are | none |
| 2.4(c′) unpacking | Γ = {σ, τ}, f(σ) = 0, f(τ) = 3, k = 2; Γ empty; f(σ) = f(τ) | a(i) = A(invFun f (i mod 4)): a(0) = A_σ, a(3) = A_τ, a(1), a(2) values of A; read_f(a) = A; beats at 2; empty Γ: no a with values in an empty set; non-injective f: read_f(a)(σ) = read_f(a)(τ) | both hypotheses needed (Checks right) | none |
| 2.4(d) wind bound | B, C with ht B ≤ x, ht C ≤ x + 1/n | ht(B + natMat(i)C) ≤ max(x, logSize(i) + x + 1/n) + 1/n = x + logSize(i) + 2/n | matches the hypothesis x + logSize(i) + 1/n + 1/n ≤ y | none |
| 2.5(a) small scalars | i = 0, 1 | br(s, vert 0) = 0 = scalar(X(s), 0); br(s, vert 1) = id = scalar(X(s), 1) | consistent | none |
| 2.5(c) allowances | k = 3, j = 0..3; k = j = 0; i = 0 | 3/4, 1/2, 1/4, 0 added to x; al(x, 0, 1) = x − 1, step asks logSize(i) + 2/n ≤ 1; truncated difference would give al = x and ask ≤ 0, false since 2/n > 0; logSize(0) = 0 (log 0 = 0) | real difference is the right reading | none |
| 2.6 descent and fit | k = 2; Gal = {σ, τ}, f ≡ 0; ℚ(i), A = vert(scalar(1/2)), c = 2 | allowances h, h + 1/3, h + 2/3; f ≡ 0 gives every bit matrix 0 (0 < 2^j) and constant reads; c·A = vert(1), OkB of height 0 ≤ (log 2)/n + 1/n | fit needed; (b) covers non-integral cheap families | none |
| 3.7(b) MM at A = 0 | y = μ_s | ev(s, μ_s) = id, kernel ⊥, zone den of height 0, so height(MM(s, x, μ_s, 0)) = 0 | first coordinate is the one acted on | none |
| 3.7(c)–(d) | x = y; x = x′, y = y′ | the views agree trivially; MM(s, x, y, A) = MM(s, x, y, A) | degenerate cases consistent | none |
| 3.8(a′) | standard h ≥ 2, x = 1, y = 1 + ε (ε infinitesimal); x = ε, y = 2ε | log(1 + ε) ≈ ε and ε/(1 + ε) infinitesimal; second: log y − log x = log 2, 1/x − 1/y = 1/(2ε), 1/x = 1/ε not ≼ 1 | the hypothesis on 1/x is needed and excludes the second | none |
| 3.8(b) peers and meet | bands (1, 2), (1 + ε, 2), t = 1; bands (1, 1 + ε), (1 + 2ε, 1 + 3ε) | first: μ = log 2, ℓ moves by log(1 + ε) ≤ ε, meet (1 + ε, 2); second: max a = 1 + 2ε > 1 + ε = min b, and μ = log(1 + ε) is tiny | the lower bound on μ_s is what gives the meet | none |
| 3.9(a) rounding | N = 10, x = 0.37; x = N; N = 1, x = 0 and 1 | ⌊3.7⌋ = 3: 0.3 ≤ 0.37 ≤ 0.4; ⌈3.7⌉ = 4: 0.37 ≤ 0.4 ≤ 0.47; x = 10 gives i = 100 = N²; N = 1: i = 0 and 1 = N² | both roundings stay in Axis(N) = [N² + 1] | none |
| 3.9(c) inward rounding | band (1.05, 2.1); band (1, 1.95), t = 1, N = 10; band (1, 1 + 1/(2N)) | (1.1, 2.1) with 2.1 ≤ 2.2; rounding a down gives (1.0, 2.1) with 2.1 > 2.0; nodes (10, 19, 10) give (1.0, 1.9), t = 1.0 ≤ s; third: interval length 1/(2N) < spacing 1/N, μ ≤ 1/(2N) tiny, res μ = 0 | inward rounding right; residue zero rightly excluded | none |
| 3.9(d) | s band (1, 2), t = 1, plus; t′ band (1.2, 1.8), thickness 0.5 | t′.t = 0.5 ≤ 1 ≤ loft, 1/t′.a = 0.83 ≤ 1 ≤ bar², t′.b = 1.8 ≤ 2 ≤ slotCap | each bound only decreases | none |
| 3.10(a) | res μ_t < res μ_s, unit > 0 | dim X(t) = unit·res μ_t < unit·res μ_s = dim X(s) | surjective but not injective: equal residues needed | none |
| 3.10(b) | res μ_s = 0 | dim X(s) = unit·0 = 0, ⊥ = ⊤, every map keeps every subobject | tuned without the mesh | none |
| 4.11(a) count and nonemptiness | depth 2, k = 3, N = 1, ports = 11; k = 0 | 4·24·3·(1 + 1)³·11² = 96·3·8·121 = 278 784; at k = 0, [k] is empty and so is Sel(0, N) | 4.11(a) claims nonemptiness only of Ports, paddles and Nodes(N); a rig asks k > 0 | none |
| 4.11(c) pick | tags 0–3; s live / plus not live / not plus | 0: ad(e); 1: notch; 2: voice of ev or notch; 3: voice of br(s, bit_f(j))∘ev, voice of ev, notch | every selector picks a map V(1) → V(ports) | none |
| 4.12 guard theorem | U = ⊥, U = V(1); the dial at k | both kept by every endomorphism, zones den and v(1) of height 0, both full; logUnit(n) = ⌊n/log 2⌋ ≥ n ≥ 2 for n ≥ 3 and W ≥ 1 give 2^k ≥ 2, k ≥ 1 | agrees; k > 0 follows from the dial | none |
| 4.13 radix synchronization | U = ⊥; U = V(1) under the section page | mass 0 = dim ⊥, dim Z = 0 = res W·0; mass = unit, dim Z = W·unit = res W·mass | dimension clause of RadixSync holds | none |
| 4.14(a)–(b) | loft = 3, μ_s = log 2; U = ⊥ | ports = ⌈9⌉ + 2 = 11, cuff = 11 − 0.6931 = 10.307 ≥ 1; R_x = ⊥, hull (⊥ ⊓ v(x)) ⊔ den = den, height 0 | cuff a width; reaches of height 0 | none |
| 4.14(d) probe law | cart 0; U = V(1) under the section page | kernel (V(c.x)^Quota × ker ev(s, c.y)) × ⊥, cost = height of zone of ker ev(s, c.y), equal to height(MM(s, x, c.y, 0)) of 3.7(b); for V(1) both sides 0 | consistent with 3.7(b) | none |
| 5.15(a) | k = 0; k = 1 | log 0 = 0, log 1 = 0, moderate at every scale | junk value handled | none |
| 5.15(b) depth bound, winding, notch span | |L| = 3, dg = 2; dg = 4, k = 1 and 2; n = 10, E = 3 | depth ⌊log₂ 6⌋ = 2, 2·0.6931 = 1.386 ≤ log 6 = 1.792; log 4 = 1.386 ≤ 2 log 2 = 1.386, and k = 1 fails since 1.386 > 0.693; logUnit(10) = ⌊14.43⌋ = 14, 14·3 = 42 ≤ 2·10·3 = 60, log 60/log 2 = 5.907 so k = 6, 42 ≤ 64 | hold | none |
| 5.15(c) guard trim | same values as 4.11 | |Guards|ₕ = 4·8(depth + 1)·k·(N² + 1)³·ports² = 278 784 at the values of 4.11 | count agrees with 4.11's Check | none |
| 5.16 step (i) | y = 10, x = 5e¹⁰, C = 5 | e¹⁰ ≤ 25e¹⁰ and 5e¹⁰ ≤ 5e¹⁰; log x = 10 + 1.609 = 11.609 ∈ [5, 20] | holds | none |
| 5.16(a) | Λ = exp(c·log 2·Qbits_K), c = 57/100000 | (i) at x = log H, y = log Λ = c·log 2·Qbits_K gives l ~ Qbits_K; (i) at x = l, y = idx^(K+1)·log 2 with exp y = Qbits_K gives log l ~ idx^(K+1), so idx ≼ log l ≤ idx^(K+2) | log l ≼_idx 1 with exponent K + 2 standard | none |
| 5.16(b) | j = 0; Cloud_1 against precision | log Slack_0 = Qbits_K·log 2 ~ l > l/log log l = log precision, so precision < Slack_0 and SlackS_0 is not low; log Cloud_1 = Slack_1 ≫ Qbits_K ≥ log precision up to a constant | j > 0 needed; Cloud_1 thin only against ceiling = exp(precision) | none |

Context and generality: `Suggested.lean` has no declaration, so there is no `variable` block to audit. Every README statement carries its hypotheses (Pages, PlusPage, full, live or plus, marquee, rig) in its sentence or in the section's opening line.

## Anything unresolved

- Review remark C01 stays open while HyperfiniteLengthCategories, its Parts II, III and V, and VerticalFluxReduction have no pull request. Their citations on the `*Needs:*` lines and in the Dependencies are unsigned, so the section check does not read them. Once each supplier has a pull request, sign them and drop the Conventions sentence describing the unsigned form.
- The citation leads in `scratch/citations.md` (five citations of the board-only suppliers "found nowhere") are explained by the same fact. The ids exist in the accepted designs (above).

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Statement or topic, Scope paragraph | Summary; How to read the build; Conventions; Scope and ownership | reworded |
| Scope paragraph ("a cut of height zero kept by every map of a finite guard menu is attuned (§12)") | Summary; Layer 4 heading and opening; `Suggested.lean` docstring | corrected: RT-RestrictionToSynchronizedIntervalsPartIV~1b/F01 (filed "finite guard menu", now "internally finite menu") |
| Why it matters ("transport of stability from a finite mesh of slots") | How to read the build; Layer 3 opening | corrected: RT-RestrictionToSynchronizedIntervalsPartIV~1b/F01 (filed "finite mesh", now "internally finite mesh") |
| Statuses | Conventions ("Statuses and the collection's proofs"); each Status line | same |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded; the short ids follow the suppliers' heading ids (Conventions table) |
| Conventions | Conventions | reworded |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded (noise is spill) |
| §3 | 1.3 | reworded (N = ⌊x⌋ + 1 is x̂) |
| §4 | 2.4, with (a′) and (c′) | reworded (Gal(k) is Gal, the station field K) |
| §5 | 2.5 | reworded |
| §6 | 2.6 | same |
| §7 | 3.7 | reworded (res(s, t) is resX(s, t)) |
| §8 | 3.8, with (a′) | reworded (=ₐ_g read at v(g), as the filed route does) |
| §9 | 3.9 | reworded (n, Row, step and the row index k are N, Nodes, tick and l; the default slot is named) |
| §10 | 3.10 | reworded |
| §11 | 4.11 | reworded |
| §12 | 4.12 | same |
| §13 | 4.13 | same |
| §14 | 4.14 | same |
| §15 | 5.15 | reworded (W of the notch span is E) |
| §16 | 5.16 | reworded (K = 510000000 written out; L is Λ) |
| §17 (1)–(7) | What the manuscripts state, items 1–7 | moved, reworded (LaTeX line numbers replaced by printed pages) |
| Why it matters (end goal) | Summary, first two sentences; draft pull request body | reworded |

No filed statement is dropped, weakened or strengthened. This port changes no filed statement: its README edits are a Conventions row, a Conventions sentence, the neighbours paragraph of the Summary and a clarification of one Summary bullet. Citations of the filed text (Part I §12, Part III, RSS and HLC short numbers) follow the cited roadmaps to the heading ids they have now, through the Conventions table; no citation is re-pointed to another roadmap.

## Beyond the filed text

- As in the package:
  - the general clauses 2.4(a′), 2.4(c′) and 3.8(a′), each beside the filed clause it implies;
  - the layer titles, the Conventions tables, witnesses and junk values;
  - the Checks, Examples, Dependencies and Downstream consumers;
  - the remark in item (7) that the proof of OAI26TSF Theorem 18.10 uses B0 infinite;
  - the sentence of 1.1(a) and the clause of 3.9(d) reading the plus-slot condition for station parameters;
  - the Tau Ceti contract's mention of `TauCeti.CategoryTheory.Abelian.HaradaSai`.
- Added by this port:
  - the row distinguishing the ribbons of 2.4 from ribbon(s, x, y, A) of InterpolationAtRetainedPlacesPartIV §5.20;
  - the Conventions sentence on the Classification line;
  - the consumer clause on RestrictionToSynchronizedIntervalsPartVIII in the Summary, taken from Downstream consumers.

## Doubts about the filed text

None new. The package's notes stand and none changes a statement:
- the filed Needs of §14 names §13, which neither its statement nor its route uses (4.14's Needs omits it);
- the filed Needs of §15 omits §4 and §11 (5.15's adds 2.4 and 4.11);
- the rig's k > 0 follows from the dial (kept as filed, recorded in a Check of 4.12).

The named formal development (openai/math, lean/OAI/NumberTheory) was not built or reopened by this port. The filed status "proved in the collection's Lean development" stays as filed. The package review read the ten files as text and found every declaration named in the Locators.

## Notions moved down from later roadmaps

None.

## Suspicious text

None found in the package, the filed text, the reports or the supplier texts read.


Pull request: #9534 (roadmap/restriction-to-synchronized-intervals-part-iv at 2c081b8)
