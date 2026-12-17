# FIX-RT-LatticeSystemsWithRealScalingAndPlaces~2

Both passes of red-team round 2 accept the roadmap and raise no finding (no F item). Between them they raise three small corrections and three format notes, and these overlap in three pairs. I verified each pair against the README, `Suggested.lean`, the pinned Tau Ceti, the source and the sibling roadmap ContinuousRankLatticesAndFiltrationsPartII, found all of them true, and applied all three. No statement became false, no section id changed, and no Lean name changed. One Lean signature was generalised, `exists_tendsto_sqBusemann`.

## RT-LatticeSystemsWithRealScalingAndPlaces~2a/C02, RT-LatticeSystemsWithRealScalingAndPlaces~2b/C01 (small correction) — applied

**Old → new.** 12.1 was stated for "a CAT(0) metric space". Now X is a pseudometric space for (a), for the value at γ(0) and the Lipschitz bound in (b), and for (d); concavity and (c) carry "If X is CAT(0)". The source line names the source's complete CAT(0) setting and this roadmap's share; a new Check refutes the CAT(0) clauses without CAT(0).

**Evidence that the wider statement holds.**
- The route of (a) uses only `TauCeti.tendsto_busemannApprox`, and (b) uses `TauCeti.lipschitzWith_busemann`. Both are stated under `variable {X Y : Type*} [PseudoMetricSpace X]` (Tau Ceti `Topology/MetricSpace/Busemann.lean`, line 34) for an isometric ray.
- For c > 0, ρ(t) = γ(t/c) is such a ray: d(ρ s, ρ t) = c·abs(s/c − t/c) = abs(s − t).
- For c = 0, the triangle inequality gives d(n, γ t) = d(n, γ 0).
- (d) is the substitution f′_t = λ·f_(λt).
- Concavity and (c) use `TauCeti.convexAlongGeodesics_dist_sq` and `TauCeti.IsGeodesicSegment.dist_sq_le`. Both are stated under `[PseudoMetricSpace X] [IsCATZeroSpace X]`, and the class itself is `class IsCATZeroSpace (X : Type*) [PseudoMetricSpace X]` (`CATZero.lean`, line 70). So "If X is CAT(0)" is meaningful on a pseudometric space.
- ContinuousRankLatticesAndFiltrationsPartII 3.1 (open head) states exactly this two-tier form. The parenthesis of the Boundaries paragraph now says both roadmaps state it, and 12.1 no longer cites a narrower form than its neighbour.

**The source line.**
- AAC26 CG/HstTendstoCoeAtTop.lean has `variable [IsCompleteCAT0 X]` at line 40 of the worker's extraction. Under it stand the convergence (line 80), inequality (c) (`distBound_127`, line 103), the Lipschitz bound (line 128) and the scaling (line 135).
- CG/IsCompleteCAT0.lean line 17 defines the class as extending `CompleteSpace X` with the midpoint inequality.
- The concavity is in CG/LeOfTendstoOfTendstoConstMul.lean, under the same class (its line 18), and is now cited as well.
- No cached AAC26 file mentions a Busemann function.
- New text: "(AAC26, CG/HstTendstoCoeAtTop.lean, and CG/LeOfTendstoOfTendstoConstMul.lean for the concavity, both for a complete CAT(0) space. The statement in a pseudometric space without completeness, the comparison with `TauCeti.busemann` and the route through the Tau Ceti Busemann approximants are this roadmap's. …)".
- Pass a's suggested wording also called inequality (c) this roadmap's. That part is wrong, since the source proves it (`distBound_127`), so (c) is not claimed.

**Lean.**
- `exists_tendsto_sqBusemann` now takes `[PseudoMetricSpace X]` and no instance of `IsCATZeroSpace`. Its last clause is `IsCATZeroSpace X → (concavity) ∧ (inequality (c))`, and its docstring was changed to match.
- The README's generality and the Lean signature's agree again. Lean covers (a)–(c), as the README's Lean line says.
- No consumer inside the file uses the theorem. `IsClosedSystem.integral_centred_mul_le_sqBusemann` restates its conclusions on X.

**New Check (negative control).** Take ℝ² with the max norm, which is not uniquely geodesic and so not CAT(0), and γ(t) = (t, 0).
- For t > abs(x) + abs(y), f_t(x, y) = x − x²/(2t), which tends to x. So (a), (d) and the first sentence of (b) hold.
- Along the geodesic segment s ↦ (−min(s, 1 − s), s), b_γ takes the values 0, −1/2, 0, so it is not concave.
- At n = (1, 1), (c) reads 1 ≤ 0.

**Pattern.**
- The Conventions sentence on the Lean file, which said "concavity and Lipschitz bound of 12.1(b) for an arbitrary CAT(0) space", now gives 12.1's generality.
- "Owned here" and the Boundaries parenthesis now say the same.
- The Tau Ceti supplier bullet for the Busemann declarations now says they hold "for an isometric ray in a pseudometric space".
- `sources.toml` now counts the other files of the README locators as 43, one more than before (now 44 distinct file names; version note 936 characters).
- No other section is stated more narrowly than a sibling that it claims to be the one to cite.

## RT-LatticeSystemsWithRealScalingAndPlaces~2a/C01, RT-LatticeSystemsWithRealScalingAndPlaces~2b/N02 (small correction) — applied

**Old → new.** Downstream consumers lose the paragraph "**Numbering used by the planned consumers.** …", its 42-row table translating "the numbering §§1–12 of the original statement of this roadmap's results", and the RealisationOfMatrixRankFunctionalsPartII bullet's last sentence pointing to that table. The three consumer bullets with their section lists stay.

**Evidence.**
- The left column explains itself only through two texts a reader of the roadmap repository cannot open: the filed statement, and the descriptions of two planned roadmaps. Neither planned roadmap is on main, in an open pull request or on the board under its name (`roadmaps grep`, board index). That makes the column a record of how the text was prepared, which the timeless-text rule excludes.
- Nothing in the README or `Suggested.lean` points to the table any more. A search for "table", "left column", "numbering", "original" and "filed" finds no remaining hit.
- Each planned consumer's sections are still listed in its bullet: RealisationOfMatrixRankFunctionalsPartII 3.1–3.3, 4.1–4.5, 5.1–5.4, 6.1, 8.1–8.2 and 10.1; EntropyProfilesAndGaussianModelsPartII Layers 3–5, 9.1–9.3 and 10.1.
- The filed-to-section map remains in the package's design report, `packages/LatticeSystemsWithRealScalingAndPlaces/reports/DESIGN-LatticeSystemsWithRealScalingAndPlaces.md`, in the table "Filed | Design". Whoever designs those consumers can translate from there.
- The deletion removes no section, scope statement, proposed name or credit, so rule 4a is kept.

## RT-LatticeSystemsWithRealScalingAndPlaces~2a/N01, RT-LatticeSystemsWithRealScalingAndPlaces~2b/N01 (format note) — applied

**Old → new.** The docstrings of `IsClosedSystem.scalingRate_sup_add_scalingRate_inf` and `IsClosedSystem.scalingRate_eq_add_scalingRate_inf_ker` said "README 5.2(c), (d): …" and now say "README 5.2(c): …".

**Evidence.** In README 5.2, part (c) holds monotonicity, modularity and rank–nullity, and part (d) is rate(scale_t S) = rate(S). Neither theorem states (d).

**Pattern.** The route of 5.4(a) had the same slip, "by modularity (5.2(c), (d)), rate(o^ι ∩ X) + …", and it now reads "by modularity (5.2(c))". The same sentence goes on to cite 5.2(d) for rate(X) = rate(S), which is correct and stays. A search of README and Lean for "5.2(c), (d)" finds no other occurrence.

## Checks run

- **Elaboration.** I ran `lake env lean` on `packages/LatticeSystemsWithRealScalingAndPlaces/Suggested.lean` from the content checkout. It exits 0 with 0 errors and 15 warnings "declaration uses `sorry`", one per theorem. Nothing needed building.
- **`#check @` on every declaration.** A scratch copy with `#check @name` for all 54 declarations elaborated with 0 errors. A script compared each elaborated type, with whitespace normalised, against the elaborated signatures recorded before this round. 53 are identical. The one that changed is `exists_tendsto_sqBusemann`:
  - it now takes `{X : Type u_1} [inst : PseudoMetricSpace X]`;
  - its last conjunct is `IsCATZeroSpace X → (∀ σ x x', IsGeodesicSegment σ x x' → ConcaveOn ℝ (Icc 0 1) (b ∘ σ)) ∧ ∀ n, dist n (γ 1) ^ 2 ≤ dist n (γ 0) ^ 2 + c ^ 2 - 2 * b n`;
  - it matches README 12.1(a)–(c) clause by clause, and no binder was lost.
- **Dependency check**, as prescribed:

      depcheck: 41 roadmaps, 141 edges, 0 problem(s)

  There is no UPWARD, CYCLE or moved line.
- **Full gate on a scratch copy** (README, Suggested.lean, metadata.toml):

      gate LatticeSystemsWithRealScalingAndPlaces: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

  `git=1` fails only because the scratch copy is not a git repository.
- **Supplier additions:** none are needed or made (`additions.json` stays `{"additions": []}`). There is no gap.
- **Sources:** no new work was cited. The added locator CG/LeOfTendstoOfTendstoConstMul.lean is a file of AAC26 at commit 91ea0fd, in the CAT0Geometry folder that the manifest's locator already names. It was read through the service and contains no sorry. Nothing was requested in `needs-references.toml`.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 12.1 | Tau Ceti `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann`, `TauCeti.busemann` | yes (pin) | yes | any pseudometric space, isometric ray (Busemann.lean lines 34, 106, 112) |
| 12.1 | Tau Ceti `TauCeti.convexAlongGeodesics_dist_sq`, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsCATZeroSpace` | yes (pin) | yes | `[PseudoMetricSpace X] [IsCATZeroSpace X]` (GeodesicConvex.lean 148, CATZero.lean 70, 101) |
| Boundaries with neighbours | ContinuousRankLatticesAndFiltrationsPartII 3.1 | yes (open head) | yes | (a), (b) for a pseudometric space, (c) for a CAT(0) metric space: the same two tiers; a neighbour, not a supplier |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 12.1(a), pseudometric | ℝ, γ(t) = ct; c = 0 on a pseudometric space with d(γ0, γt) = 0; max-norm ℝ², γ(t) = (t, 0) | cn − n²/(2t) → cn; −d(n, γ0)²/(2t) → 0 = b; x − x²/(2t) → x | holds | X widened |
| 12.1(b), value and Lipschitz | max-norm ℝ²; c = 0; tripod | b(0, 0) = 0, abs(x − x′) ≤ max(abs(x − x′), abs(y − y′)); b = 0 is 0-Lipschitz; b = ±distance to O, 1-Lipschitz | holds | X widened |
| 12.1(b), concavity, CAT(0) | tripod; max-norm ℝ², σ(s) = (−min(s, 1 − s), s) | kink at O, concave; σ is a geodesic segment (d(σs, σs′) = abs(s − s′)·1) and b∘σ = 0, −1/2, 0 is not concave | true under CAT(0), false without | CAT(0) kept; new Check |
| 12.1(c), CAT(0) | ℝ, γ(t) = ct; c = 0; max-norm ℝ², n = (1, 1) | (n − c)² = n² + c² − 2cn; d(n, γ1)² = d(n, γ0)²; 1 ≤ 1 + 1 − 2 = 0 false | true under CAT(0), false without | CAT(0) kept; new Check |
| 12.1(c), route at s = 1/t | σ(s) = γ(st) | (1/t)(c²t² − 2t f_t) − (1/t)(1 − 1/t)c²t² = c² − 2f_t | the bound (1 − 1/t)d(n, γ0)² + c² − 2f_t(n) | none |
| 12.1(d) | max-norm ℝ², ray (λt, 0); λ = 0 | λx = λ·b; constant ray, limit 0 = 0·b | holds | X widened |
| `exists_tendsto_sqBusemann` | c = 0 with only `PseudoMetricSpace`; c > 0, ρ(t) = γ(t/c) on `Ici 0` | b = 0, `LipschitzWith 0` of a constant; ρ an `Isometry` since edist = ofReal dist = abs(s − t) | true as typed | signature generalised |
| 12.3 and 13.5 (consumers of 12.1) | X of 3.4 | X is a complete CAT(0) metric space (2.2 for the shift lattice of 3.2(c)), so every clause of 12.1 they use still applies | unchanged | none |
| 5.4(a) route, modularity citation | S = K² to −1, ℓ to 0 (5.2 Check), X = scale_(−t) S | 2 + 0 = 1 + 1 from 5.2(c); rate(X) = rate(S) = 2 from 5.2(d) | citations now match the parts used | locator only |

Removing the table changes no statement. The docstring edits change no type.

## For the maintainer

- **Names.** No Lean name changed. No README section id or layer id changed.
- **Changed signature.** `exists_tendsto_sqBusemann` now holds in any pseudometric space, with its CAT(0) clauses as an implication. No other roadmap cites it.
- **Ownership against ContinuousRankLatticesAndFiltrationsPartII.** This was checked at that roadmap's open head; it is the only other plan of squared Busemann limits that `roadmaps grep` finds on main or in an open pull request. 12.1 now has the same generality as that roadmap's 3.1, so when it revises, it can cite 12.1 for all of 3.1. No other ownership changed.
- **The removed numbering table.** The filed-to-section map stays in `packages/LatticeSystemsWithRealScalingAndPlaces/reports/DESIGN-LatticeSystemsWithRealScalingAndPlaces.md`. Whoever designs RealisationOfMatrixRankFunctionalsPartII or EntropyProfilesAndGaussianModelsPartII, whose filed descriptions use that numbering, should translate from it.
- **Human questions.** The reviews' "For the human reviewers" sections (an unrefereed source, unsourced sections, planned consumers, licence, ownership) were left unchanged, as the brief requires.
