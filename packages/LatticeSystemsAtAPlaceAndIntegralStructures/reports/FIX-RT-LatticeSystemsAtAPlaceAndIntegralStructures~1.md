# Repair of RT-LatticeSystemsAtAPlaceAndIntegralStructures~1 (red team, round 1)

Both passes accept the roadmap and raise no finding (no P1 or P2). Pass a lists five small corrections (C01–C05) and two format notes (N01, N02). Pass b lists four small corrections (C01–C04) and one format note (N01). Two pairs overlap and are settled once each: a/C01 with b/C01, and a/C03 with b/C04. Every item is applied. Only `README.md` changes. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged. The two "For the human reviewers" sections and the scope warnings list no finding, so nothing was changed for them.

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~1a/C01, RT-LatticeSystemsAtAPlaceAndIntegralStructures~1b/C01 (small correction) — applied

Both passes are right. The four Tau Ceti descent lemmas take one K-linear map f with `IsBaseChange (Completion K) f`, but 6.3 uses them in every arity, on V^ι → V̂^ι. The pinned Mathlib has the missing step at `Mathlib/RingTheory/TensorProduct/IsBaseChangePi.lean:61`: `theorem finitePow (ι) [Finite ι] … (hf : IsBaseChange S f) : IsBaseChange S (f.compLeft ι)`.

Old → new: the first route bullet of 6.3 now continues "…, applied to the coordinatewise map V^ι → V̂^ι, which is again a base change since ι is finite (Mathlib `IsBaseChange.finitePow`)". The 6.3 *Needs:* line gains `IsBaseChange.finitePow`. The Mathlib contract line that names `LinearMap.compLeft` gains "`RingTheory/TensorProduct/IsBaseChangePi.lean`: `IsBaseChange.finitePow`, …, used in 6.3".

Pattern: 6.4 reaches the completion only through 6.3, and so does `bijOn_completionSubspace`, whose hypothesis is `hf : IsBaseChange (Completion K) f` on V itself. No other section applies the descent lemmas in arity ι. No statement changes.

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~1a/C02 (small correction) — applied

This is right. 6.1(c) and 6.5(d) used "an automorphism h of V with h(o) = o is a symmetry of P(V, o)", but only a Check of 1.4 said so. Of the two places the review offers, I chose 6.1(c). 1.4 is stated for every lattice system and does not need 1.2, so it stays general. 6.1 already needs 1.2 and 1.4.

Old → new:
- 6.1(c): "For a K-linear automorphism h of V with h(o) = o, a symmetry of P(V, o) (1.4, Checks), h·Ψ(W) = Ψ(hW)" → "A K-linear automorphism h of V with h(o) = o, acting on each coordinate of V^ι, is a symmetry of P(V, o) (1.4), and h·Ψ(W) = Ψ(hW)".
- Route (c): h keeps full lattices and commutes with matrices over O and with ϖ^s, so it commutes with tA + B and A ∩ t⁻¹B. val(hA) = idx(hA, h(o^ι))/d = val A by `Submodule.lengthIndex_map`, so h is exact.
- 6.1 *Needs:* and Dependencies gain DimensionModulesAndDefinableSubspaces 7.3 and Tau Ceti `Submodule.lengthIndex_map`. The contract lines for §§7.1–7.4 and for `LengthIndex.lean` add 6.1.
- 6.5(d) route: "… is a symmetry (1.4, Checks)" → "The action h of g on F^d is an F-linear automorphism with h(R^d) = R^d, hence a symmetry of P (6.1(c), for the discrete valuation ring R), and h·Ψ(F·S) = Ψ(h(F·S)) = Ψ(F·gS)".

The Check of 1.4 is kept as it was. `lengthIndex_map` was read at the pin (`TauCeti/Algebra/Module/Lattice/LengthIndex.lean:117`). It applies to any injective linear map, which h is.

Pattern: no other route or statement now cites a Check of this roadmap as its input. The remaining "…, Checks" citations either stand inside Checks (1.1, 5.1, 6.5) or cite a supplier's own Check (DimensionModulesAndDefinableSubspaces §6.1, Checks, in the set-up of 6.5). Both reviews verified that the latter states what 6.5 uses, so it stays.

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~1a/C03, RT-LatticeSystemsAtAPlaceAndIntegralStructures~1b/C04 (small correction) — applied

Both passes are right. I searched main and the open roadmap pull requests with `roadmaps grep` ("adelic model", "local height pairing|Rees lattice"), and also the board's packages and the merge order. No roadmap is a second part of this one, and none states the adelic model of lattice systems at a place.

Old → new, under "Outside this roadmap":
- "… (LSABC26, Place/Reduction.lean and Place/Pairing.lean) are the subject of a second part of this roadmap" → "… are outside this roadmap, and no roadmap states them; a second part of this roadmap is planned for them".
- "The adelic model, … is the subject of a later roadmap" → "… is outside this roadmap, and no roadmap states it; a later roadmap is planned for it".

Pass b offered a clause saying what the second part would rest on. I did not add it, because I could not check it without the two excluded source files.

Pattern: the first sentence of the same bullet named a part of LogVolumesOfLabelledMatricesAndTheirModels in the same way. That roadmap exists, so it is settled under b/C03 below.

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~1a/C04 (small correction) — applied

This is right as a matter of independence, though no words were copied. The glosses after the definitions of the window (2.1) and of the depth shift (3.1) kept the source's order: divisible members, factor cancelled, reduction, digits. Both now start from the lattice and the balls.

Old → new:
- 2.1: "…: the members of X that π^s divides, … contributes its next n digits." → "As π^(−s) commutes with ⊓ and ⊔ and carries the balls B_s and B_(s+n) to B_0 and B_n, this is π^(−s)((X ⊓ B_s) ⊔ B_(s+n)): the part of X inside the ball B_s, modulo the deeper ball B_(s+n), moved back to depth 0."
- 3.1: "…: it keeps the members of X_(k+n+l) … discarding the l digits beyond." → "As after the definition of windows in 2.1, this is π^(−k)((X_(k+n+l) ⊓ B_k) ⊔ B_(k+n)): the slice of the deeper member X_(k+n+l) between the balls B_k and B_(k+n), moved back to depth 0."

The identity follows from 1.1(a) and 1.3(a). It was recomputed on the Checks of 2.1 and 3.1 (adversarial pass below).

Pattern: the docstrings of `CalculusData.window` and `CalculusData.shiftDepth` give only the formulas, with no gloss, so the Lean file needs no change. A search of the README for "digit" and "base π" now finds nothing.

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~1a/C05 (small correction) — applied

This is right. On content main, RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices §4.0b defines idx(A, B) = length(A/D) − length(B/D). That README never names `lengthIndex`. The module docstring of `TauCeti/Algebra/Module/Lattice/LengthIndex.lean` does not mention that roadmap.

Old → new: "…; its carrier, Tau Ceti `Submodule.lengthIndex`, is the log volume of 1.2." → "…; the index it defines is the one Tau Ceti states as `Submodule.lengthIndex`, from which 1.2 takes its log volume."

The old wording also equated the index with the log volume, which is the index divided by d. The new wording avoids that.

Pattern: no other bullet of the scope section names a library declaration as another roadmap's carrier.

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~1b/C02 (small correction) — applied

This is right. Each phrase is under a dozen words and close to a source docstring, as the review quotes it.

Old → new:
- Check "The unit of the log volume" (1.1): "(A5) fixes the unit in which o/πo has length one." → "(A5) fixes the unit: val o − val π¹o = 1."
- Check "A congruence on the line" (2.2): ": a·x ≡ 0 modulo ϖ^e imposes e − min(v(a), e) conditions on O." → ". By (a), it is minus the log volume of the solutions of a·x ∈ ϖ^e·O in O, which form ϖ^(max(e − v(a), 0))·O for a ≠ 0 and O for a = 0."

The new 1.1 sentence also fixes a narrowness. For d = 2, o/π¹o = O²/ϖO² has length 2, while val o − val π¹o = 1 still holds. The old phrase was right only for d = 1.

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~1b/C03 (small correction) — applied

This is right. The consumer is LogVolumesOfLabelledMatricesAndTheirModelsPartII. It is in the merge order after this roadmap, and its design is accepted on the board. Its supplier contract in the design cites §§1.1, 1.3, 1.4, 2.1, 2.2, 3.1, 3.2 and 4.1–4.3. The latest text of its package adds §3.3 (13.4). It cites 1.2 only in a Check ("Lattices of every real value", 10.2). It mentions Layer 5 only in its scope prose, for a later part of its family. It does not cite §3.4.

Old → new:
- Downstream consumers: "… they are the subject of a second part of LogVolumesOfLabelledMatricesAndTheirModels, which uses 1.1, 1.3, 1.4, Layer 2, 3.1, 3.3, 3.4 and Layer 4." → "… they are stated in LogVolumesOfLabelledMatricesAndTheirModelsPartII, which uses §§1.1, 1.3, 1.4, 2.1, 2.2, 3.1–3.3 and 4.1–4.3 here, and the lattice system of 1.2 in a Check."
- Outside this roadmap: "The lattice system of a convex log volume is the subject of a second part of LogVolumesOfLabelledMatricesAndTheirModels." → "… is stated in LogVolumesOfLabelledMatricesAndTheirModelsPartII."

Neither line is a need. The depcheck shows no edge toward that later roadmap (below).

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~1a/N01 (format note) — applied

This is right. The contracts listed DimensionModulesAndDefinableSubspaces §1.3, but no *Needs:* line cited it. At the head of its open pull request, §1.3 proves that products exist, and §3.2(a) makes them unique. (A5) is stated on the power (π^s o)^ι, which needs both.

Old → new:
- The 1.1 *Needs:* line and the Layer 1 Dependencies gain "DimensionModulesAndDefinableSubspaces 1.3". This is the bare form of every other citation of that supplier on these lines (see the notes).
- The 1.1 Lean sentence: "(DimensionModulesAndDefinableSubspaces §3.2)" → "(DimensionModulesAndDefinableSubspaces §§1.3 and 3.2)".
- The §1.3 contract line ends "…, used in 1.1."

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~1a/N02 (format note) — applied

This is right in both places.

Old → new:
- Check of 5.1: "For P = P(K, O) of 1.2, t = (ϖ^a) …" → "For P = P(K, O) of 1.2, where O and K now denote a discrete valuation ring and its fraction field, and R = O, t = (ϖ^a) …".
- Check "ℤ_p" of 6.2: "the ray A of 6.1, Checks, is Ψ(ℚ_p·(1, α))" → "the ray with the generators of the ray of 6.1, Checks, A_n = ℤ_p·(1, α_n) + p^n·ℤ_p², is Ψ(ℚ_p·(1, α)), as α ≡ α_n modulo p^n."

Pattern: the Checks of 5.2–5.4 refer to "the tautological integral structure of 5.1, Checks", so the clause in 5.1 covers them too. The Check "ℤ_(p)" of 6.4 refers to the ray over ℤ_(p) itself, which is correct as written: K̂ = ℚ_p there.

## RT-LatticeSystemsAtAPlaceAndIntegralStructures~1b/N01 (format note) — applied

This is right. Old → new in the Check "Length, not cardinality" of 1.2: "are B_1, B_0 and one lattice for each line of k², infinitely many, with log volumes −2, −1 and 0" → "are B_1, one lattice for each line of k², infinitely many, and B_0, with log volumes −2, −1 and 0".

## Checks

**Elaboration.** `lake env lean packages/LatticeSystemsAtAPlaceAndIntegralStructures/Suggested.lean` was run from the content checkout. It exited 0 in about 2 s with 10 warnings, each "declaration uses `sorry`", at lines 281, 294, 316, 338, 382, 399, 423, 509, 539 and 598. No error. The file is byte-identical to the one reviewed.

**Signatures.** I put `#check @name` for all 36 declarations at the end of a scratch copy of `Suggested.lean` and elaborated it once (exit 0, 36 types). The printed types, compared with whitespace normalised, are identical to the 36 recorded signatures. No declaration lost a binder, and no README statement whose Lean counterpart exists changed its generality. 6.1(c), the one new target part, has no Lean declaration: it is not a headline, and the README carries it.

**Dependency check.**

```text
depcheck: 59 roadmaps, 209 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. The original README gives the same totals at the same moment, `59 roadmaps, 209 edges, 0 problem(s)`. An earlier run in this job gave 58/202 for both texts. So the totals follow the refresh of the open-pull-request index, not this repair. The reviews had 57/198.

**Section check.**

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Full gate on a scratch copy** (README, Suggested.lean and metadata.toml in a scratch tree). Every counter is 0 (set_option, latex, tex, residue, statement-hygiene, imports, …) except `git=1`. That one is "not a git repository", an artefact of the scratch tree. The gate notes that the section check is unavailable there; it was run separately above.

**The worker's own checks**, run locally with the worker's interpreter. The supplier heads come from the checkouts of their open pull requests (ContinuousRankLatticesAndFiltrations, its Part III, DimensionModulesAndDefinableSubspaces, LatticeSystemsWithRealScalingAndPlaces):
- `depgraph.sign_problems` returns `[]`;
- `additions.package_problems` returns `[]`;
- `board.file_problems` returns `[]` for README.md, Suggested.lean, metadata.toml, sources.toml and additions.json;
- `gates.manifest_text_problems` returns `[]`.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DimensionModulesAndDefinableSubspaces §1.3 | yes (head of its open pull request) | yes | some object S of arity ι has i_j ∈ hom(A_j, S) and p_j ∈ hom(S, A_j): existence of the power (π^s o)^ι of (A5); uniqueness is §3.2(a), already cited |
| 6.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | the definition of an exact map: equal differences of values and φ(A ∩ t⁻¹B) = φA ∩ t⁻¹φB, both verified for h in route (c) |
| 6.3 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | unchanged; (d) for the isomorphism of calculi |
| 6.5 | DimensionModulesAndDefinableSubspaces §§6.1 and 7.3 | yes | yes | unchanged; (d) now takes the symmetry from 6.1(c) of this roadmap |

## Adversarial pass on the changed statements

P(K, O) is the system of 1.2 with d = 1, V = K and o = O.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 gloss: win_(s,n)(X) = π^(−s)((X ⊓ B_s) ⊔ B_(s+n)) | s = 2, n = 3 with X = B_4, B_1, B_9; X = O(ϖ, ϖ) + ϖ³O² with (s, n) = (1, 2); s = 0; n = 0 | B_4 ⊔ B_5 = B_4 ↦ B_2; B_2 ⊔ B_5 = B_2 ↦ B_0; B_9 ⊔ B_5 = B_5 ↦ B_3 (all as 2.1(b)); X ⊓ B_1 = X, X ⊔ B_3 = X, π^(−1)X = O(1, 1) + ϖ²O² (as the Check); s = 0 gives (X ⊓ B_0) ⊔ B_n, the definition; n = 0 gives π^(−s)B_s = B_0 = (B_0 ⊓ π^(−s)X) ⊔ B_0 | holds | gloss rewritten |
| 3.1 gloss: (D_q X)_n = π^(−k)((X_(k+n+l) ⊓ B_k) ⊔ B_(k+n)) | X_n = O(ϖ, ϖ) + ϖ^n O², q = (1, 0), n = 1; balls X_n = B_n; q = (0, 0) | X_2 ⊓ B_1 = X_2, X_2 ⊔ B_2 = X_2, π^(−1) gives O(1, 1) + ϖO² (as the Check "Rays of lines"); (B_(k+n+l) ⊓ B_k) ⊔ B_(k+n) = B_(k+n) ↦ B_n (3.1(b)); (X_n ⊓ B_0) ⊔ B_n | holds | gloss rewritten |
| 1.1 Check: val o − val π¹o = 1 | P(K, O); 2·val; P(K², O²) | 0 − (−1) = 1; 0 − (−2) = 2, so (A5) fails as said; 0 − (−1) = 1, while length(O²/ϖO²) = 2 | holds for every d; the old phrase held only for d = 1 | reworded |
| 1.2 Check, order | k[[x]], arity two | B_1: −2; a line: −1; B_0: 0 | holds | reordered |
| 2.2 Check: cond = − val of the solutions | a = ϖ², e = 3; a = 1, e = 3; a = 0, e = 3; a = 1, e = −1 | solutions ϖO, val −1, cond 1 = 3 − 2; ϖ³O, −3, cond 3; O, 0, cond 0; ϖ^max(−2, 0)O = O, cond 0 = −1 − (−1) | holds, including e < 0 | reworded |
| 6.1(c): h with h(o) = o is a symmetry, h·Ψ(W) = Ψ(hW) | V = K², o = O², h the swap of coordinates; h = u·1 with u ∈ O^×; h = diag(ϖ, 1); h = ϖ·1 | val(O ⊕ ϖO) = val(ϖO ⊕ O) = −1/2, Ψ(K(1, 0)) ↦ Ψ(K(0, 1)); h fixes every lattice; h(o) = ϖO ⊕ O has val −1/2 ≠ 0, excluded by h(o) = o; ϖ·o ≠ o, which is π¹, not a symmetry (4.3, Checks) | holds; hypothesis h(o) = o needed | new target part |
| 6.5(d) through 6.1(c) | K = F = ℚ, d = 2, g = diag(1, 2), S = ℚ(1, 1); R = ℤ_(3); R = ℤ_(2) | g ∈ GL_2(ℤ_(3)); Λ(gS) = ℤ_(3)(1, 2) = g·Λ(S); for ℤ_(2), g(R²) = ℤ_(2) ⊕ 2ℤ_(2) has val −1/2 ≠ 0, so g is excluded by the hypothesis | holds | route rewritten |
| 6.3 route with `IsBaseChange.finitePow` | ι = ∅; #ι = 2 | 0 → 0 is a base change; (f, f) on V² → W² is a base change by `IsBaseChange.pi` | holds; arities are finite, as `[Finite ι]` asks | route and Needs extended |
| 6.2 Check ℤ_p | A_n = ℤ_p(1, α_n) + p^nℤ_p² | (1, α) − (1, α_n) ∈ p^nℤ_p²; ℚ_p(1, α) ∩ ℤ_p² = ℤ_p(1, α), as (1, α) is primitive; so A_n = Ψ(ℚ_p(1, α))_n | holds | clarified |
| 5.1 Check | a = 2, n = 1 and n = 3 | t·B_0 + B_n = ϖO, ϖ²O; index min(a, n) = 1, 2 | holds | letters clarified |

## Ownership and sources

6.1(c) is a statement about this roadmap's own system P(V, o), so it is owned here. No other roadmap states symmetries of P(V, o). No new source is cited and `sources.toml` is unchanged. I did not reopen LSABC26 for a/C04 and b/C02: the new sentences describe the objects through balls and formulas that the source's docstrings, as both reviews quote them, do not use.

## Notes for the maintainer

- The citations of DimensionModulesAndDefinableSubspaces on the *Needs:* lines and in the Dependencies paragraphs keep the bare form `DimensionModulesAndDefinableSubspaces 1.2`, which the previous repair round chose and explained. The one new citation (§1.3 in 1.1) uses the same form. The worker's `sign_problems` accepts it, and the section check gives 0. The signs can be restored once that supplier is on main.
- LogVolumesOfLabelledMatricesAndTheirModelsPartII still says, in its design (scope) and in the latest text of its package, that reduction modulo π^n and the local pairing belong to "the part of LatticeSystemsAtAPlaceAndIntegralStructures that its scope names". That remains true: the scope here now says a second part of this roadmap is planned for them. No name or section id that another roadmap cites has changed. 6.1 and 6.5 keep their ids. 6.1(c) keeps its identity h·Ψ(W) = Ψ(hW) and now also states that h is a symmetry.
- `Suggested.lean` is unchanged, so no Lean name changed.
