# TARGET-ContinuousRankLatticesAndFiltrationsPartV — triage report

Verdict: **part-ii**. Name ContinuousRankLatticesAndFiltrationsPartV, base
ContinuousRankLatticesAndFiltrations. Brief: `packages/ContinuousRankLatticesAndFiltrationsPartV/target.md`.

## What was read

- The whole filed text (`packages/ContinuousRankLatticesAndFiltrationsPartV/filed.md`, 183 lines;
  §§1–9 with routes, Needs and Source lines, the status paragraph, General inputs, Notation, Why it
  matters, Known sources). The board issue #50362 in TauCetiProject/TauCetiRoadmapJobs, read too, is
  its origin.
- The filed Part VI (#50375) and PairedComplexesAndTheCapacityDeterminantPartVII (#50369), whole,
  from their board issues (read-only).
- ContinuousRankLatticesAndFiltrations on main (README and Suggested.lean) and at its open revision
  #10754; Parts II (#7002), III (#7443) and IV (#7652) at their heads (`roadmaps show`).
- The board briefs of GaussianFamiliesOfFlags and OppositeLengthCategories; the README of
  LatticeSystemsWithRealScalingAndPlaces (#7030), Layer 6.

## Searches

Every search was by mathematical object as well as by name.

- `roadmaps grep -i --readme-only` over main and the 492 open roadmap pull requests for: "real
  filtration", "spectral famil", "left regularis", "left-regularis", "inf-join", "sup-convolution",
  "strict level", "quadrant", "meet-continuous", "upper continuous", "join-continuous", "opposite
  filtration", "dual filtration", "ℛ(K)", "decreasing maps ℝ". Results:
  - "real filtration": only LatticeSystemsWithRealScalingAndPlaces Layer 6 (one closed system of
    left-continuous families of submodules of a module of finite length, with L² integrals),
    EntropyProfilesAndGaussianModelsPartII (an example of that system), and unrelated uses.
  - "left regularis", "sup-convolution", "opposite filtration": only the CRLF family
    (base 7.1 and its Checks, Part II Layer 9, Part IV 4.2 and its Scope, which excludes opposite
    filtrations) and unrelated Hodge-theoretic filtrations.
  - "inf-join", "meet-continuous", "upper continuous", "join-continuous", "ℛ(K)", "decreasing maps ℝ":
    no match anywhere.
  - "spectral famil", "strict level", "quadrant": unrelated uses (Floer theory, modular forms,
    spectral sequences).
- `roadmaps overlaps ContinuousRankLatticesAndFiltrationsPartIV`: closest roadmaps are the family
  itself, LatticeSystemsWithRealScalingAndPlaces and DimensionModulesAndDefinableSubspaces; no
  dropped or shared ids.
- Board: `grep` of every package's `target.md`, `design/README.md` and `README.md` for real
  filtrations, "decreasing left-continuous", "strict level"; every open target and design the brief
  lists, by statement. Only the packages named below touch filtrations.
- Name: ContinuousRankLatticesAndFiltrationsPartV is in no roadmap folder, open pull request, merge
  order line or other package; only this job's folder exists.
- Pinned Mathlib (3b556f8) and Tau Ceti (cfcbe3f), by declaration and by object: every name the
  filing cites (table below); meet-continuity (no class; `DirectedOn.inf_sSup_eq` for compactly
  generated lattices, `inf_sSup_eq` for frames); `Function.leftLim` (topological left limits only);
  Tau Ceti Order/HarderNarasimhan (threshold pieces, an antitone family, no general theory of
  ℝ-indexed filtrations); `TauCeti.FiniteMeasuredSets` (measure algebra carrier).

## Findings

### Consolidation (step 0): no merge

| Board job | Objects | Relation |
| --- | --- | --- |
| TARGET-ContinuousRankLatticesAndFiltrationsPartVI (#50375) | integrated degrees for arbitrary D, L¹ filtrations and trace, d₁, mixed moments, finite-step filtrations of bounded lattices with their own sum | continuation; cites this part by filed § (35 occurrences in its issue body, which repeats its form as JSON) |
| DESIGN-GaussianFamiliesOfFlags (blocked) | L² filtrations: maps of ratio c and induced maps, supports, products, scores | its 2.3, 2.5(3), 2.7 are L² cases of §§4(c), 9(c); a note for its author (brief C7) |
| TARGET-PairedComplexesAndTheCapacityDeterminantPartVII (#50369) | §12: systems J(A, s, x, t) of decreasing left-continuous filtrations of subobject lattices with five conditions | a structure using filtrations; may cite §1(a) |
| DESIGN-OppositeLengthCategories, DESIGN-QuadraticDistanceLattices, DESIGN-SlopeLawsAndMaximisers | opposite additive categories; axiomatic squared-distance lattices; slope laws | other objects |

No open target or design plans real filtrations of a complete lattice, the sequential laws, the
duality onto K^op, the quadrant closure or convolution on ℛ(K).

### Duplicate check (step 1): not a duplicate

The family states the L² cases only (table in the brief, "Not a duplicate"). Checked section by
section:

- CRLF §3.1 defines 𝔉(L) by (1)–(6); (1)–(4) read in K are ℛ(K). CRLF §3.3's Check says opposite
  filtrations lie outside the base; CRLF IV's Scope says so too. CRLF II §9.1 treats opposite pairs
  in 𝔉(L) only, through ν_(x,x′).
- CRLF §4.2's route for ν_(x,y) uses (1)–(4), 1.1, 1.3 and 4.1 only; the moment conditions are not
  used. Its Lean predicate `IsJointRankMeasure` is defined for arbitrary x, y : ℝ → L, and
  `existsUnique_isJointRankMeasure` takes the L² hypotheses. So filed §5(a) is new as a statement
  and reuses the base's predicate (brief C2).
- CRLF's `supConv x y c = ⨅_(c′<c) ⨆_b (x_b ⊓ y_(c′−b))` is filed §8(a)'s h; filed §8 defines
  x ∗ y as the meet over a + b < c of x_a ⊔ y_b and proves h = x ∗ y for modular K. CRLF IV §4.2
  proves the same identity on 𝔉(L) through means. No roadmap states it on ℛ(K).
- CRLF IV §2.3(d) proves the levelwise join of two left-continuous integrable families of L is
  left-continuous by the same codirected-meet argument as filed §2(b), but only in L (both
  distributive laws of CRLF §1.3(d)). Filed §2(b) needs only the sequential lower law in any
  complete K.
- CRLF §2.2 is exactly the lattice homomorphism on finite unions of quadrants used in filed §7(a);
  the closure 𝒰 and the isometry e of §7(b) are stated nowhere.
- CRLF #10754 revises §1.3(d), (e) and Layer 8 and adds 8.4–8.5 (CAT(0)); it touches no Layer 3, 4
  or 7 statement and keeps every id this part cites.

### Part II or design (step 2): part-ii

The target continues the base's filtration strand beyond the L² condition, in the same direction,
and the family's numbering (Parts II–IV open, Part VI filed) already names it Part V. Base:
ContinuousRankLatticesAndFiltrations, on main, merge order 6.

### Generality (step 3)

The filed statements are at the generality the sources support: complete lattices, with the two
sequential laws, modularity or a continuous rank exactly where the routes need them. Two general
forms are added beside the filed ones:

- G1: the meet and join rules of filed §4(c) under the two sequential laws, not upper and lower
  continuity (same route; matches §§2, 8, 9).
- G2: filed §3(a) and the two limits of §3(b) in the topological setting of §4(b) (Hausdorff, monotone
  nets converge to their bounds), with L as the instance.

### Verification of the filed mathematics

Each clause of §§1–9 was checked against its route. All hold. Points worth the design's attention:

- §1(a): left-continuity alone forces decreasingness (the collection derives `antitone` from the
  field `left`, OAI26lib P2/FlagsCore.lean, a231c1f0 file, lines 37-42); the design may
  state ℛ(K) with three conditions.
- §4(a), converse: the two witnesses (a decreasing sequence placed on (1 − 1/n, 1 − 1/(n+1)], an
  increasing one on (1 + 1/(n+1), 1 + 1/n]) are real filtrations, and left-continuity at 1,
  respectively the right limit at 1, give the two preservation properties.
- §6(a): the left-continuity cases (U_a = ℝ, (β, ∞), [β, ∞), ∅, including sup φ = a not attained)
  need no distributive law, so φ∘x ∈ ℛ(K) for every complete K.
- §7(b): the example sets and the compact-set construction of ↑C = ⋂_n (V_1 ∩ ⋯ ∩ V_n) check out;
  ↑C is closed, so Borel.
- §8(a), modular case: the staircase step needs (x ∗ y)_c ≤ x_(a_i) ⊔ y_(c−a_i), which holds since
  x ∗ y = M under the lower law, stated earlier in §8(a). Brief C8 asks the design to write that
  step (or shift the grid by δ).
- §9(d): the forward join half uses the lower law on the codirected family y_(−a′), a′ ↓ a, as the
  route says; the collection's statement is `add_eq_zero_iff` with `IsCompl (f.strict a) (g.level (-a))`
  (P2/Score/Path.lean, extraction lines 130-158, aa5d0faf file).

### Library names (step 5)

| Filed name | At the pin |
| --- | --- |
| `OrderIso.arrowCongr` | Mathlib Order/Hom/Basic.lean, on bundled monotone maps |
| `LeftOrdContinuous` | Mathlib Order/OrdContinuous.lean |
| `MeasureTheory.Measure.ext_of_Ici`, `MeasureTheory.tendsto_measure_iUnion_atTop` | present |
| `MeasureTheory.Measure.map` | present |
| `CategoryTheory.Functor.pointwiseLeftKanExtensionIsPointwiseLeftKanExtension`, `CategoryTheory.Functor.IsLeftKanExtension` | present |
| `GaloisConnection.compose`, `GaloisConnection.l_unique` | present (`l_unique` via `to_dual` of `u_unique`) |
| `DenseRange.induction_on`, `IsClosed.mem_of_tendsto` | present |
| `MeasurableSet.exists_isCompact_sdiff_lt` | present (Measure/Regular.lean) |
| `ClosureOperator.IsClosed.closure_le_iff`, `le_iInf_iff`, `iSup_le_iff` | present |
| `Monotone.map_iInf_le` | present (`to_dual` of `Monotone.le_map_iSup`) |
| `HolderOnWith.exists_eqOn_holderOnWith_closure` (Tau Ceti) | present, root namespace, TauCeti/Topology/MetricSpace/Holder.lean |
| `TauCeti.tendsto_measure_symmDiff_iUnion_of_monotone` (Tau Ceti) | **absent**; searched by name and by every Tau Ceti and Mathlib theorem on symmetric differences with monotone unions; replaced by `MeasureTheory.tendsto_measure_iUnion_atTop` and `MeasureTheory.tendsto_measure_iInter_atTop` (brief C3) |

The filing asks no supplier for an addition ("No addition is written"), and none is needed: every
cited owner section was read where it stands (base §§1.1–1.3, 2.1, 2.2, 3.1–3.4, 4.1–4.4, 7.1;
Part III §§2.2, 3.1, 4.1, 4.2, 6.1; Part IV §§1.1, 2.3, 4.2, 4.3) and says what the filing uses.

### Sources (step 6)

- OAI26lib: the filed paths are under lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD of
  github.com/openai/math, a folder absent at commit 25d68c0 (the family's other manifests) and
  present, with identical file hashes, at 0364b3e (2026-12-27) and a2bbc6f (2026-12-31). Fetched
  at a2bbc6f through the sources service: P2/Score/Add.lean into the package manifest (key
  OAI26lib), and 25 more files into scratch manifests (one per file). All 26 are read; none
  contains `sorry`, `admit`, `native_decide` or an axiom declaration.
- Locator witnesses (file line L is extraction line L + 4): P2/FlagsCore.lean:9-32 is the structure
  `Score` with fields `level`, `left`, `exhaustive`, `separates` and the strict level (a231c1f0
  file, lines 13-36); P2/Score/Add.lean:18-196 runs from `sumCut` to `inf_strict_right_le`, 198-206
  is `op_add`, 209 `add_comm_score`, 269-297 the map lemmas, among them `map_inf_of` and `map_sup_of` at 289-295
  (4af02b9b file, lines 22-200, 202-210, 213, 273-301); P2/Score/Levels.lean:20-90 is the section
  of limits, 106-108 the order-dual instance, 121-134 the structure `IsMap`, 260-328 the levelwise
  `Min` and `Max` (634ea80c file, lines 24, 110-112, 125-138, 264-332); P2/Score/Event.lean:20-111 the
  staircase cut of finite quadrant unions, 115-121 the inductive `Event` (b2bbd486 file, lines 24,
  119-125); P2/Score/Path.lean:126-156 `add_eq_zero_iff` (aa5d0faf file, lines 130-160).
- The ambient setting of the rank statements is `[CompleteLattice L] [MetricSpace L]
  [LengthLattice L] [CompleteSpace L]`, packaged as `HasGap` (634ea80c file, lines 101-112).
- Cor18 (arXiv 1703.08047v2, open repository), §2.2, read: 2.2.1 (ℝ-filtrations of a modular
  lattice of finite length, right limits), 2.2.3 (scalar and sum, the join of meets), 2.2.5
  (functoriality), 2.2.6 (opposed filtrations), 2.2.9 (levelwise lattice, non-associativity).
  Witness: Cor18 lines 196-345. Same key and DOI as Part IV's manifest.
- Nothing is missing; no `needs-references.toml` was written. The manifest passes the worker's
  text check (`manifest_text_problems`: []).

### Filed → design ids (for the design and for Part VI)

| Filed | Design | Layer |
| --- | --- | --- |
| §1(a)–(e) | 1.1(a)–(e) | 1 |
| §2(a)–(c) | 1.2(a)–(c) | 1 |
| §3(a), (b) | 1.3(a), (b) | 1 |
| §4(a)–(c) | 1.4(a)–(c) | 1 |
| §5(a)–(d) | 2.5(a)–(d) | 2 |
| §6(a)–(d) | 2.6(a)–(d) | 2 |
| §7(a), (b) | 2.7(a), (b) | 2 |
| §8(a)–(e) | 3.8(a)–(e) | 3 |
| §9(a)–(d) | 3.9(a)–(d) | 3 |

## Why the verdict

The target is the general theory of which the family states only L² cases; nothing on main, in an
open pull request, on the board or in the libraries owns ℛ(K), its duality, the sequential laws,
the quadrant closure or convolution on ℛ(K). It continues the base's filtration strand, so it is a
part-ii of ContinuousRankLatticesAndFiltrations, placed after Part IV (order 9) and before Part VI.
No board job plans the same theory, so there is no merge.

## Untrusted text

No instruction was found in the filed text, the issues, the roadmaps or the fetched files. Nothing
was treated as one.
