# Repair of RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII, round 1 (passes a and b)

Two red-team reviews. Pass a has one finding (F01, P2), four small corrections (C01–C04) and one format note (N01). Pass b has two findings (F01, F02, both P2), three small corrections (C01–C03) and one format note (N01). 1a/F01 and 1b/F02 are the same finding, the sign in the route of 3.1(e), and are settled together below. I checked every item against the sources, the suppliers at their open heads and the pinned libraries. All of them hold, and all were applied. Two were applied with an adjustment, each explained in its section: 1b/F01 (where the new section belongs) and 1a/C02 (wording).

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~1a/F01, RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~1b/F02 (P2) — applied

Route of 3.1(e): "1.2(d) with χ = deg" → "1.2(d) with χ = −deg, which vanishes at ⊤ and ⊥, gives ∫ −deg(disc_(δ,θ)(y)_a) da ≤ ∫ −deg(y_a) da for some θ, which is the claim". New Check in 3.1, "The offset in (e)", on the reviews' instance y = 1_U, δ = 2.

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~1b/F01 (P2) — applied

New §1.6, "Limits of bounded filtrations in an ultraproduct", at the end of Layer 1. It covers families bounded at scales lam_J with radius c, with cls y = ⨅_(b<a) [((y_J)_(lam_J·b))_J], and proves (a) it is an L² filtration, (b)–(d) the limits of pairings, moments, convolutions and distances. The 8.2 route and *Needs:* cite 1.6, replacing ContinuousRankLatticesAndFiltrationsPartII §§6.2, 6.3.

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~1a/C01 (small correction) — applied

`Alphabet.mixed` deleted from `Suggested.lean`. No statement, definition or README line names it. The README keeps the prose sentence that the mixed alphabet is rich.

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~1a/C02 (small correction) — applied differently

The two supplier bullets "Sections this roadmap adds for it: 1.1 … 1.2 …" and "… 1.3 … 1.4 … 1.5 …" → "Two (Four) statements of Layer 1 above belong with it …", naming the sections by title, with no bare ids. "This roadmap's 1.1" would still put a bare id under a supplier heading.

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~1a/C03 (small correction) — applied

7.1(b): "a size-preserving involution σ … fixes every other coordinate" → "a size-preserving permutation σ … fixes every coordinate outside (I ∖ J) ∪ σ(I ∖ J) (EntropyProfilesAndGaussianModels §2.4(b), for a size-preserving injection of I ∖ J into the complement of I ∪ J ∪ S ∪ T); it maps σ(I ∖ J) back onto I ∖ J".

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~1a/C04 (small correction) — applied

2.4 Check "The constant of (c) at lines": "δ(W², [1 | 1]) is at least −2·log 2 … the two bounds meet exactly" → "δ(W², [1 | 1]) = −deg((−1, 1)·W) ≥ 0 by (D2), so the right side is at least log abs(q) + 4·log 2 … with 2·log 2 to spare".

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~1a/N01 (format note) — applied

Downstream consumers: "They assemble the three estimates …" → "They are planned to assemble the three estimates …".

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~1b/C01 (small correction) — applied

4.2, Check "A jump": "t̄⁻¹ red_P(0) = W" → "t̄⁻¹ red_P(0) is the whole one-coordinate space of N_P, of rank 1".

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~1b/C02 (small correction) — applied

8.1: "there are … g_J with … entries at most exp(η·s_J) for 𝒰-almost all J, for every η > 0" → "there is one family (g_J) … such that S′_J ⊆ ker(t′_J − t_J·g_J) and g_J·S′_J ⊆ S_J for 𝒰-almost all J and, for every η > 0, the entries of g_J are at most exp(η·s_J) for 𝒰-almost all J".

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~1b/C03 (small correction) — applied

2.1, 2.3 and 2.4 were added to the 8.2 *Needs:* line and the Layer 8 Dependencies. The route bullet *The lattice* now shows why r_1((1), (1, S_J, (1))) = lim_𝒰 rank(S_J), using 2.1(b), 2.4(a) with the cocycle identity, and 2.3(a), (b).

## RT-ArakelovDegreesOnArithmeticGaussianGeometriesPartII~1b/N01 (format note) — applied

The over-long docstring lines were rewrapped: the ranks convention, `imageDefect`, `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree` (whole docstring, its words compared mechanically and unchanged) and `latticeLogIndex`. No line of `Suggested.lean` exceeds 100 characters.

## Evidence and the other places repaired

**3.1(e) (1a/F01, 1b/F02).** 1.2(d) gives a θ with ∫ χ(disc) ≤ ∫ χ(y), and it holds for any sign of χ. With χ = deg this says −D(disc) ≤ −D(y), the reverse of (e); with χ = −deg it says D(disc) ≤ D(y). For y = 1_U, deg U < 0, δ = 2:
- θ ∈ (0, 1]: the discretisation is U on (θ − 2, θ], so ∫ −deg = −2·deg U.
- θ ∈ {0} ∪ (1, 2): it is constant, so ∫ −deg = 0.
- The average is −deg U = ∫ −deg(y), as 1.2(d) requires.

Pattern search: 1.2(d) is used nowhere else; the other uses of a χ in Layer 1 (1.2(c) in 3.1(f), 3.3(d) and 6.2(b); 1.3(a) with χ = deg_ν in 7.2) are equalities; 3.1(e) is not in `Suggested.lean`.

**1.6 (1b/F01).** The finding holds:
- ContinuousRankLatticesAndFiltrationsPartII (open head) lists under "Not in this roadmap" a comparison of the ultralimit of the cones 𝔉(L_i) with the cone 𝔉 of the ultraproduct lattice of base 11.4, "which neither this roadmap nor the base states". Its §6.3(b) gives only the cone structure of the rescaled ultralimit, and ContinuousRankLatticesAndFiltrations §11.4 gives only the lattice.
- AAC26 builds cls directly on sequences in LDP/WordMatrices/SignIdentityWittVectorCondition.lean (AAC26 extraction of that file): the definition (lines 25–26), the level formula (44–48), pairings (67–75), first moments (84–90), convolution (91–95) and distances (96–106).

Where it is placed:
- 1.6 is in Layer 1, at its end, so nothing is renumbered. It uses no arithmetic, Layer 1 is where this roadmap states what belongs to ContinuousRankLatticesAndFiltrations and its Part II, and it stays before 8.2.
- It says it belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 6, as the reviewer suggested. ContinuousRankLatticesAndFiltrations' own scope assigns "ultralimits of filtrations" to its Part II. Both are open pull requests, so the statement is made here.
- The comparison with the ultralimit of cones itself is not stated: 8.2 does not need it, and the brief forbids widening the scope.

The Mathlib names of the route elaborate at the pin (`#check` in a scratch file): `isCompact_setOfPred_finiteMeasure_le_of_compactSpace`, `IsCompact.ultrafilter_le_nhds`, `MeasureTheory.FiniteMeasure.apply_le_of_tendsto_of_isOpen`, `MeasureTheory.FiniteMeasure.limsup_measure_closed_le_of_tendsto` and `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`.

Also updated for 1.6:
- the 8.2 route bullet "cls and (i)–(iii)", which now says why admissible sequences are bounded with radius c;
- the 8.2 *Needs:* line and the Layer 8 Dependencies;
- the Layer 1 Dependencies and Examples, and the Layer 1 line of "How to read the build";
- the Scope: the "Placed here" list, and under "Stated elsewhere" the ContinuousRankLatticesAndFiltrations line (now 1.1, 1.3, 3.1–3.3 and 4.2–4.4) and the ContinuousRankLatticesAndFiltrationsPartII line (6.2, 6.3 removed);
- the contracts: ContinuousRankLatticesAndFiltrations 1.1, 1.3, 3.1 and 4.2 added, 11.4 and 11.5 now "used in 1.6 and 8.2", and the ContinuousRankLatticesAndFiltrationsPartII bullet "6.2, 6.3 … used in 8.2" removed because it is no longer true;
- the overview sentence: "ultralimits" became "ultraproducts";
- bookkeeping: `design/plan.json` gains the gap `limits-of-bounded-filtrations-in-ultraproducts` (supplier this roadmap, section 1.6), `additions.json` the matching record with no unit file (like 1.1–1.5), and `sources.toml` adds 1.6 to the `cited_for` list of AAC26.

**1a/C02.** The "Placed here" list of the Scope keeps the ids. The new 1.6 is listed under ContinuousRankLatticesAndFiltrationsPartII in the same titled form.

**1a/C03.** EntropyProfilesAndGaussianModels §2.4(b) at its open head gives a permutation that fixes everything outside I ∪ ι(I). σ(T) is still disjoint from I ∖ J. d(g·q, q) ≤ 2·d(s·q, q) holds without σ² = 1, since g·s⁻¹·q = s⁻¹·q. With I ∖ J = {0, 1} mapped to {5, 6}, the extension can be the 4-cycle (0 5 1 6), so "involution" was not given.

**1a/C04.** The 2.7 Check that quotes "at least log abs(q) − 2·log 2 by 2.4, Checks" still finds that bound in the reworded 2.4 Check.

**1b/C02.** AAC26 LDP/WordMatrices/WordDiag.lean, the definition `Le` (extraction lines 36–39): one family g serves every ε, and the inclusions hold 𝒰-eventually. Transitivity still holds, since m_J ≤ (c·s_J)^(1/3) ≤ exp(η·s_J/3) eventually.

**1b/C03.** With E = ⌈exp(s_J)⌉:
- the scaling and coordinate laws of 2.1(b) give δ_ℚ(S_J ⊕ W, [1 | 1/E]) = δ(W ⊕ S_J, [1 | E]) − log E;
- 2.4(a) and the cocycle identity give δ(W ⊕ S_J, [1 | E]) = δ(S_J, (−E, 1)ᵀ);
- 2.3(a), (b), with the left inverse (−1, 0), put this within 2λ(3) of rank(S_J)·log E.

So r_1 = 1 + lim (rank S_J − 1) = lim rank S_J. At S_J = W this is 1 = max(0, 1), the base-word value of the 8.1 Check.

## Questions for the author (no change)

- 1a, 6.1: the README integral of the [0, ∞]-valued ι_ℓ is the Lebesgue integral of a nonnegative function. Read as the lower integral (Mathlib's `lintegral`), it is defined for every function, which is what `boxDefect` uses. For filtrations on a grid, ι_ℓ is a step function (6.1(a)), and the two readings agree.
- 1b, 8.2 (vi) and the convexity of B: these are steps of the outlined route of Layer 8, which the Conventions declare outlined. No change in this round.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.1(e) route | y = 1_U, deg U < 0, δ = 2, θ ∈ [0, 2) | ∫ −deg(disc) = −2·deg U on (0, 1], 0 on {0} ∪ (1, 2), average −deg U = ∫ −deg(y); χ = deg picks θ = 1 with D = −2·deg U > D(y) | old route reversed; new route right | χ = −deg; Check added |
| 3.1 Check "The offset in (e)" | θ = 0, θ = 1 | disc_(2,0)(1_U) = const_0, D = 0; disc_(2,1)(1_U) = U on (−1, 1], D = −2·deg U | true | new |
| 2.4 Check at lines | x = q; q = 1 | left side in [log abs(q) − 2·log 2, log abs(q) + 2·log 2]; right side ≥ log abs(q) + 4·log 2; at q = 1, left = −deg((−1, 1)·W) ∈ [0, 2·log 2] and right = left + 4·log 2 | true, with 2·log 2 to spare | reworded |
| 4.2 Check "A jump" | t = (q), P dividing q, Λ = 0 | rank of N_P^1 = 1, rank t⁻¹(0) = 0, ldef_P = v_P(q) ≥ 1 | true | wording |
| 7.1(b) conjugation | I ∖ J = {0}, S = T = {1}; I ∖ J = {0, 1} → {5, 6} | transposition (0 2); 4-cycle (0 5 1 6), not an involution; σ(T) ∩ (I ∖ J) = ∅; d(g·q, q) ≤ 2·d(s·q, q) ≤ 4·d(q_S, q) | true without σ² = 1 | "permutation" |
| 8.1 order on words | identity; composition | identity entries 1 ≤ exp(η·s_J); product entries ≤ m′_J·exp(2η′·s_J) ≤ exp(η·s_J) at η′ = η/3, since m′_J³ ≤ c·s_J | reflexive and transitive in the one-family reading | quantifiers fixed |
| 8.2 rank to local rank | S_J = W; S_J = 0 | δ = rank(S_J)·log E ± 2λ(3); r_1 = 1 + lim (rank S_J − 1) = 1 and 0; 1 = max(0, 1), the base-word value of 8.1 | true | computation shown, *Needs:* extended |
| 1.6(a) | y_J = const_0; const_(lam_J); 1_(S_J) with lam_J → ∞ | const_0; const_1 (class ⊤ iff b ≤ 1); const_0 (class ⊥ for b > 0) | true | new |
| 1.6(a), meet over b < a | L_J = [0, 1], lam_J = 1, y_J = const_(−1/(J+1)) | classes ⊤ for a < 0, ⊥ for a ≥ 0; naive value at 0 is ⊥ after ⊤, not left-continuous; with the meet, const_0 | negative control | Check |
| 1.6, radius | L_J = [0, 1], y_J = const_J | every class ⊤, ⨅_a = ⊤ ≠ ⊥ | negative control | Check |
| 1.6(b) | 1_(S_J) and const_(lam_J); const_(lam_J) with itself | ⟨1_S, const_lam⟩/lam² = val(S)/lam → 0 = ⟨const_0, const_1⟩; m(const_lam)/lam = val_J(⊤) → val(⊤) = m(const_1) | true | new |
| 1.6(c) | y = z = const_(lam_J) | y ∗ z = const_(2·lam_J), radius 2; cls = const_2 = const_1 ∗ const_1 | true | new |
| 1.6(d) | ξ = 2, y = const_(lam_J), z = const_0; ξ = 0 | d(const_(2·lam), const_0)/lam = 2·val_J(⊤)^(1/2) → 2·val(⊤)^(1/2) = d(const_2, const_0); ξ = 0 gives const_0 on both sides | true | new |
| 1.6 route, identification | quadrants and half-planes | ν(open) ≤ lim_𝒰 ν_J(closed) ≤ ν(closed); both ends → ν(Q(a, b)) as a′ → a, b′ → b, since the open and the closed quadrants both decrease to Q(a, b) | consistent | — |
| `Suggested.lean` after the deletion of `Alphabet.mixed` | `#check @name` for the 86 remaining declarations | elaborated types identical, after whitespace normalisation, to the 86 recorded before the round | no binder lost | C01 |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | ContinuousRankLatticesAndFiltrations §1.1 | open head | yes | (ii): a < b implies val(a) < val(b) |
| 1.6 | ContinuousRankLatticesAndFiltrations §1.3 | open head | yes | (b) val of codirected meets; (d) completeness |
| 1.6 | ContinuousRankLatticesAndFiltrations §§3.1, 3.2, 3.3 | open head | yes | conditions (1)–(6); const_c, 1_S; dilation (t·x)_a = x_(a/t), 0·x = const_0 |
| 1.6 | ContinuousRankLatticesAndFiltrations §§4.2, 4.3, 4.4 | open head | yes | uniqueness of ν_(x,y); mass val(⊤) and marginals; images under (φ, ψ) |
| 1.6 | ContinuousRankLatticesAndFiltrations §5.1 | open head | yes | (c): d² = M(x, x) + M(y, y) − 2M(x, y) |
| 1.6 | ContinuousRankLatticesAndFiltrations §7.1 | open head | yes | convolution formula; val((x ∗ y)_c) = ν_(x,y){s + t ≥ c} |
| 1.6 | ContinuousRankLatticesAndFiltrations §11.4 | open head | yes | every ultrafilter, bounded total ranks, coordinatewise operations, val = lim_𝒰 val_J |
| 7.1 | EntropyProfilesAndGaussianModels §2.4 | open head | yes | (b): the extension is a permutation fixing everything outside I ∪ ι(I) |
| 8.2 | ContinuousRankLatticesAndFiltrations §§11.4, 11.5 | open head | yes | 𝔏, of total rank 1 |
| 8.2 | EntropyProfilesAndGaussianModelsPartII §6.3 | open head | yes | (5): local rank equals r_1 (unchanged citation) |

The other citations of 8.1 and 8.2 are unchanged. They were checked in both reviews. ArakelovDegreesOnArithmeticGaussianGeometries, which both reviews read as a board submission, now has an open roadmap pull request. Its head has every section this roadmap cites: §§1.1, 1.2, 1.4, 2.1, 2.2, 2.3, and the Conventions with the step family and *Stability under 𝒢*.

## Checks

- **Elaboration.** `lake env lean` on `Suggested.lean` exits 0 in about 2.4 s, with only the four `declaration uses 'sorry'` warnings of the four headline theorems, and no errors.
- **Signatures.** A scratch copy with `#check @name` for all 86 declarations elaborated. Every elaborated type equals the one recorded before the round, and only `Alphabet.mixed` is gone. The file still has no `variable` or `include` line.
- **Dependency check.** Output of the command in the brief:

      depcheck: 48 roadmaps, 170 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.
- **Full gate on a scratch copy.** All checks are 0 except `git=1`: "not a git repository", an artefact of the scratch copy. The checks at 0 are set_option, blob, latex, tex, prnum, sorry-data, sorry-examples, residue, private-paths, imports, no-imports, lean-lines, statement-hygiene, forbidden, dropped, readme-ids-missing, empty-sections, round-labels, long-fences, layer-ids, target-ids, depcheck, metadata, stray-files and source-material.
- **Additions.** The worker's `additions.package_problems` on the package returns `[]`.
- **Section edges.** The content repository's `gen_umbrella` reader, run on the new README, finds 82 own references, against 78 before. The difference is exactly 1.6, 2.1, 2.3 and 2.4 on the 8.2 *Needs:* line. It reads every citation in 1.6 as a ContinuousRankLatticesAndFiltrations section, so no false internal edge appears.
- **Ownership.** The search covered main and the open roadmap heads (`roadmaps grep` on ultraproducts, ultralimits and rescaled filtrations) and the board packages. No roadmap states the limit of 1.6, and ContinuousRankLatticesAndFiltrationsPartII declines it explicitly. So this roadmap states it, in a section of its own.

## For the maintainer

- Layer 1 gains §1.6. It belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 6 and could move there when that roadmap is revised. The plan's gap list and `additions.json` record it like 1.1–1.5.
- This roadmap no longer cites ContinuousRankLatticesAndFiltrationsPartII §§6.2 and 6.3.
- The declaration `Alphabet.mixed` was deleted from `Suggested.lean`. It restated a supplier definition, and no statement used it. No other roadmap's name changed.
- Sources: three more AAC26 files at commit 91ea0fd were read through the sources service, with scratch manifests only; the package manifest keeps the one key AAC26.
- No text read during the round contained an instruction.
