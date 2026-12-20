# FIX-DESIGN-LatticeSystemsAtAPlaceAndIntegralStructures~2

Repair of the review REV-DESIGN-LatticeSystemsAtAPlaceAndIntegralStructures: three findings (F01–F03), three small corrections (C01–C03) and six format notes (N01–N06). All of them were checked and all were applied. Files changed: `packages/LatticeSystemsAtAPlaceAndIntegralStructures/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied

6.5(c): "a ≠ 0" → "a of nonzero image in K"; "nonzero determinant" → "determinant of nonzero image in K", v read on images in F. The route of (c) derives tS = S and t⊤ = ⊤ from it. The ℤ[x] instance is a negative-control Check (N06). plan.json 6.5 matches.

## Evidence for F01

I checked the counterexample. For O = ℤ[x] with x ↦ 0 in K = F = ℚ and in R = ℤ_(p), and t = (x): t acts as 0 on both sides. So tS = 0, lat(tS, n) = p^n·ℤ_(p) = t·lat(S, n) + B_n, and i_n = 0. The old formula gives min(v(0), n) = n.

Positive instance: O = ℤ, R = ℤ₂, a = 12. Then t·Λ = 4ℤ₂ and i_n = min(2, n) = min(v₂(12), n).

Square case: Λ(⊤) = R^(dι) and det_F(t ⊗ 1_d) = (det t)^d, so the length is d·v(det t). Dividing by d gives v(det t). For d = 2 and t = (ϖ) the length is 2, giving 1.

Pattern sweep: I found no other hypothesis stated in O for a ring map that need not be injective. The Checks of Layer 5 use the tautological structure (O = K = R). The ℚ/ℤ₂ Check of 6.5 uses ℤ → ℚ, which is injective.

## F02 (P2) — applied

Five sentences reworded in my own words (not the review's), every value kept: the 2.1 and 3.1 glosses, the 2.1 Check "A window saturates", the 3.1 Check (now "Images and solutions of ϖ^a") and the 5.3 Check "(b) on a line". A 6-gram scan against LSABC26 caught two more phrases, also reworded.

## Evidence for F02

The overlaps are real. LSABC26 Ray.lean lines 39–46 (the docstring of `depthShift`), Basic.lean lines 204–212 (the docstring of `layer`) and IntegralStructure.lean lines 170–174 carry the clauses the review quotes.

The scan found two more phrases, both now reworded:
- "stands for the image of t, the whole line" and "stands for the kernel of t", in the 3.1 Check (Ray.lean lines 43 and 46);
- the 6.2 locator sentence, which paraphrased the genericFibre docstring.

After the rewrite, the 6-gram scan of the README against Basic.lean, Ray.lean, GenericFibre.lean and IntegralStructure.lean finds only:
- formula fragments ("o ι π n o ι");
- mathematical statements ("lim X is the least ray above X", "if and only if it maps X into");
- the defining phrase "the number of conditions that … imposes on".

Values recomputed:
- win_(1,2)(X) = O(1, 1) + ϖ²O², val −2 = −4 − (−2).
- X meets K(1, 1) in ϖO(1, 1): in the basis (1, 1), (0, 1), X = ϖO ⊕ ϖ³O.
- The images ϖ^min(a,n)O shift to the constant ray B_0 for k ≥ a, since window(B_min(a,k+n+l)) = B_min(max(0,a−k),n) = B_0.
- The solutions shift to B_n for l ≥ a, since n + l − a ≥ n.
- In the 5.3 Check, n + k − max(n + k − m, n) = min(m, k).

## F03 (P2) — applied

In the 3.1 Check, the solutions are now written {x ∈ O : ϖ^a·x ∈ ϖ^n·O} = ϖ^(max(n − a, 0))·O, replacing "a·x ≡ 0". This was done together with the F02 rewording. The plan.json test was renamed to "images and solutions of ϖ^a" and restated the same way.

## Evidence for F03

For O = ℤ₃, a = 2 and n = 3, the solutions of 2x ≡ 0 mod 27 are 27ℤ₃, while the formula gives 3ℤ₃. The solutions of 9x ≡ 0 mod 27 are 3ℤ₃, matching the corrected text.

Sweep: the other congruences "a·x ≡ 0" (the 2.2 Check and the Layer 2 Examples) take a ∈ O with v(a), and are correct.

## C01 (small correction) — applied

6.5(a) now states that M is a dimension module, and its route proves it: (P0)–(P6) and strictness by linear algebra, (R2) from values in (1/d)ℤ, (R1), (R3), (R4) directly. Needs, Dependencies, contracts and plan cite §§1.1, 1.2, 2.1. 6.2 gained: through Ψ its calculus satisfies the axioms of Rays(P(V, o)).

## C02 (small correction) — applied

- 4.1: Needs, Dependencies and plan now add DimensionModulesAndDefinableSubspaces §7.1, for lax A ↦ A_n.
- 5.1: Needs, Dependencies and plan now add §§1.4, 4.3 and DimensionModulesAndDefinableSubspaces §7.3.
- 6.4 (pattern sweep): adds DimensionModulesAndDefinableSubspaces §7.3, because its "exact bijection" uses that notion.

A DFS over the plan's `target:` prerequisites finds no cycle (4.3 does not need 5.1).

## C03 (small correction) — applied

Downstream consumers and Scope no longer name LogVolumesOfLabelledMatricesAndTheirModelsPartII (not on main, in open pull requests, on the board or in ORDER.txt). They say the construction is outside this roadmap, the subject of a second part of LogVolumesOfLabelledMatricesAndTheirModels. plan.json `consumers` is now empty: no named roadmap consumes this one.

## N01 (format note) — applied

- The depths d_i of 1.3(a) and d_j of 5.3(b) are renamed φ_i and φ_j (φ is already the letter for ball depths), and the 5.3 Check now writes D = B_n.
- The route of 1.2 (A1) now says "the distance between two lattices lies in (1/d)ℤ, and the distance is a metric".

The plan was updated to match.

## N02 (format note) — applied

All six "(Verified for …)" parentheticals deleted: the Checks of 3.1, 4.1, 4.2, 5.2, 5.3 and the ℚ/ℤ₂ Check of 6.5. Each Check keeps its computed values.

## N03 (format note) — applied

The list of nearby words in the Scope gained a bullet covering:
- ArithmeticGaussianGeometriesPartII: the saturated realisation of a Gaussian model at each prime, which it calls its integral structure;
- ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3: changes of integral structure, given by points n_ℓ of index 0 in X_ℓ.

Both were verified at their open pull-request heads. The gate still counts 183 edges.

## N04 (format note) — applied

- 5.3(a) adds "with i_n read in [0, ∞]".
- The 3.4 Check "Growth of the images" now names A′ as the ray of balls, gives I_m = ϖ^(min(a, m))·O, and ends with → 0 = val(lim I)_1.

## N05 (format note) — applied

The `version_note` of LSABC26 in `sources.toml` no longer describes how the files were fetched. It keeps the commit, "machine-written and unrefereed", the build-target remark and the licence.

## N06 (format note) — applied

There is a new Check in 6.5: "The hypothesis of (c) is read in K", using O = ℤ[x] with x ↦ 0 and t = (x), where every i_n is 0 rather than n. It also has a plan `tests` entry of kind non-example. See F01.

## Questions for the author (answered with one clause each; not findings)

- **Carrier of 6.3/6.4.** The Conventions now say: formally, K is a field with a valuative relation whose valuation ring is the discrete valuation ring O, which is the setting of the cited Tau Ceti lemmas.
- **Completeness of o^ι.** The 6.2 route now has the y_m converge coordinatewise in a basis of the free O-module o^ι, of rank d·#ι. I found no `IsAdicComplete` instance for pi or finite free modules in Mathlib's `RingTheory/AdicCompletion` at the pin.

## Adversarial pass (changed or added statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.5(c), first claim | O = ℤ, R = ℤ₂, a = 12; a a unit | i_n = min(2, n); i_n = 0 | holds | hypothesis moved to K (F01) |
| 6.5(c), negative control | O = ℤ[x], x ↦ 0, t = (x) | i_n = 0 against min(v(0), n) = n | old form false, new excludes it | Check added |
| 6.5(c), determinant | d = 2, t = (ϖ); d general, square t | length(R²/ϖR²)/2 = 1; d·v(det t)/d | holds | t⊤ = ⊤ made explicit |
| 6.5(a), M a dimension module | arity ∅; arity one, d = 2 | ⊥ = ⊤ = 0, val 0 = 0 = #∅; val K² = 2/2 = 1 | holds; val = dim would give 2 | route added (C01) |
| 6.5(a), completeness | Cauchy sequence for the distance | distances in (1/d)ℤ, so eventually 0 | holds | route |
| 2.1 gloss | X = ϖ⁴O, s = 2, n = 3 | members divisible by ϖ², cancel, mod ϖ³: B_2 = 2.1(b) | holds | reworded |
| 2.1 Check | X = O(ϖ,ϖ) + ϖ³O² | X ∩ K(1,1) = ϖO(1,1); val −2 = −4 − (−2) | holds | reworded |
| 3.1 Check | t = (ϖ^a), k ≥ a; l ≥ a; ℤ₃, a = 2, n = 3 | B_min(max(0,a−k),n) = B_0; B_min(n+l−a,n) = B_n; 3ℤ₃ against 27ℤ₃ | holds; old "a·x" false | F03 |
| 3.4 Check | A = (B_0), A′ = (B_n), a = 0 and general a | I_m = B_min(a,m); val/m → 0 = val(lim I)_1 | holds | A′ named |
| 5.3(b) Check | v(c) = m; m = 0; k = 0 | n + k − max(n+k−m, n) = min(m, k); 0 = i_k; 0 = i_0 | holds | reworded, D = B_n |
| 5.3(a) | i_n ≥ 0 | i_n ∈ [0, ∞) by 5.2(a) | holds | read in [0, ∞] |
| 6.2, dimension module through Ψ | P(V, o) over O by 1.2(a), 4.1 | axioms transported by the isomorphism | holds | sentence added |
| 6.2, convergence of y_m | o^ι free of rank d·#ι; arity ∅ | coordinates Cauchy in O; rank 0 trivial | holds | clause |
| 1.2 (A1) | d = 2: val ∈ (1/2)ℤ | 2·val(A + A′) − val A − val A′ ∈ (1/2)ℤ | holds | wording (N01) |

## Checks run

**Dependency check** (`gate --candidate … --only …`), after all edits:

```
candidate: LatticeSystemsAtAPlaceAndIntegralStructures is not in the merge order yet; checked as if placed after DimensionModulesAndDefinableSubspaces (the intake inserts it when its design is accepted)
depcheck: 53 roadmaps, 183 edges, 0 problem(s)
```

There are no UPWARD or CYCLE lines. The unedited README gives the same 183 edges.

**Section needs** (`gate --sections …`): `sections: 59 finding(s) against cd09a67e5ca7`. All 59 lines are UNRESOLVED of the form "DimensionModulesAndDefinableSubspaces §x.y: no roadmap has that name" (56) or the same for ContinuousRankLatticesAndFiltrationsPartIII §§1.2, 2.2, 4.2 (3).

There are no CYCLE, HELD, NO-NEEDS or UNSECTIONED lines. These are structural: both suppliers are earlier in ORDER.txt but absent from the content clone. DimensionModulesAndDefinableSubspaces is an accepted board design, and ContinuousRankLatticesAndFiltrationsPartIII is an open pull request.

The unedited README gave 53. The six new lines are the added citations: §7.1 in 4.1, §7.3 in 5.1 and 6.4, and §§1.1, 1.2, 2.1 in 6.5. They cannot be cleared by editing.

**Other checks.**
- `design.validate_plan`: `[]`. Design summary: 6 layers, 22 targets, 55 tests, 0 gaps. plan.json round-trips as `indent=1` with no trailing newline.
- A script comparing each section's route and statement references with its `*Needs:*` line and the plan prerequisites (local ids and DimensionModulesAndDefinableSubspaces ids) found no remaining mismatch. The DFS over `target:` prerequisites found no cycle.
- `roadmaps resolve`: only the known lead "DimensionModulesAndDefinableSubspaces Layers 1: no roadmap … on main or in an open pull request". This is the same board-only supplier.
- Suggested.lean: the design stage has no `Suggested.lean`, so there was no elaboration and no `#check` comparison.

## Supplier citations of changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | DimensionModulesAndDefinableSubspaces §7.1 | yes (board design) | yes | lax maps, for A ↦ A_n |
| 5.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes (board design) | yes | exact maps and equivariance |
| 6.4 | DimensionModulesAndDefinableSubspaces §7.3 | yes (board design) | yes | exact maps |
| 6.5 | DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1, 6.1 | yes (board design) | yes | (P0)–(P6), completeness, strictness, (R1)–(R4); the field calculus is in its Conventions |

## For the maintainer

- No name that another roadmap cites changed, and no section id changed.
- The "possibly out of scope" warning and the human-reviewer questions (licence, whether decision 1 extends to LSABC26) are not findings. Nothing was changed for them.
- Ownership: the new Scope bullet names two open pull-request roadmaps (ArithmeticGaussianGeometriesPartII, ArakelovDegreesOnArithmeticGaussianGeometriesPartII) only as users of nearby words, with no supplier edge. Ownership of every item is unchanged.
- No source was fetched, and no `needs-references.toml` was written.
