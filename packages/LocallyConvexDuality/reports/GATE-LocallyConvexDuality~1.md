# GATE-LocallyConvexDuality~1: answers to the review of draft pull request (head ac2dfef)

Two comments, both by kim-em (2026-11-30T00:55:16Z and 2026-11-30T13:04:00Z). The first makes
seven distinct points (F01, F02 with its two questions to the reviewers, F05, N02, the §2.8
question); the second makes one. Repairs are in commit `ca6f84b` on the pull request branch
(not pushed), touching `TauCetiRoadmap/LocallyConvexDuality/README.md` only.

## H01 (kim-em) — answered

The claim holds at the pins: no theorem of `TauCetiRoadmap/LocallyConvexDuality/Suggested.lean`
lacks the group-topology hypothesis it needs. A mechanical scan of the elaborated types of all 86
declarations finds no theorem with a `TopologicalSpace` carrier and no `IsTopologicalAddGroup` or
`IsUniformAddGroup` for it. The 20 binders the signature tool flags as possibly dropped are of two
kinds. Most are carrier instances of definitions (`SemireflexiveSpace`, `ReflexiveSpace`,
`DFSpace`, `IsFinalLocallyConvex`, `directSumTopology`, `IsInductiveSequence`, `IsRegular`,
`stepTopologyOn`, the §6.3–6.5 predicates, `quotientBonding`), which by the Conventions do not
include them. The rest are false positives: the binder is present as
`(uniformity E).IsCountablyGenerated` in `exists_isCompact_image_eq_of_quotient` and
`exists_isVonNBounded_image_of_quotient`, or it is shadowed by the declaration's own `𝕜`/`E` in
`isCompact_polar_of_mem_nhds` and `UltrabornologicalSpace.of_bornologicalSpace`.
`Suggested.lean` is unchanged, so no new `#check` file was needed; I compared each elaborated type
with its README statement (table below).

## H02 (kim-em) — applied differently

Every Tau Ceti declaration the README cites exists at 2fd255d under the cited namespace, but one
of them cannot do what the §4.1 route asks of it. `TauCeti.isOpenMap_of_closure_image_mem_nhds`
(`TauCeti/Topology/Algebra/OpenMapping/Complete.lean`, line 116) assumes
`[NonarchimedeanAddGroup M]`. A real or complex topological vector space with a basis of open
subgroups at zero is indiscrete: an open subgroup absorbs every `x`, and then `x = n • (x / n)`
lies in it. So that declaration never applies to a nonzero F-space.

The repair, README line 1057, changes the end of the §4.1 route from "`TauCeti.isOpenMap_of_closure_image_mem_nhds` concludes" to "successive small lifts in the complete source remove the closure, the step that the route of SpectralManifolds §3.2 also takes". It adds one sentence saying why the Tau Ceti declaration does not apply. The declaration is dropped from the §4.1 *Needs:* line (Mathlib `CompleteSpace` added there) and from the "From Tau Ceti" contract (line 1570). That contract now names `TauCeti.closure_image_mem_nhds_zero_of_tendsto_zero` with its file (`OpenMapping/Basic.lean`) and states what it gives: for an additive equivariant surjection onto a Baire space, the closure of the image of a neighbourhood of zero is a neighbourhood of zero (Basic.lean, line 157). The other cited declarations apply as used:

- `StrongDual.bipolar_eq_closedAbsConvexHull` takes `[Module ℝ E] [IsScalarTower ℝ 𝕜 E] [LocallyConvexSpace ℝ E]`, as §0.1 says.
- `TauCeti.NormedSpace.isBounded_iff_forall_dual_isBounded` is stated for `SeminormedAddCommGroup`, so the §0.4 route through `(E, p)` typechecks.
- `TauCeti.CompletedProjectiveTensorProduct`, `TauCeti.InjectiveTensor`, `TauCeti.CompletedInjectiveTensor` and `TauCeti.NuclearOperator` exist under `TauCeti`.

## H03 (kim-em) — answered

The README stays as it is. Both pins are unchanged: `lake-manifest.json` still has Tau Ceti 2fd255d and Mathlib 1b1ccf4. At 2fd255d, `TauCeti/Analysis/LocallyConvex/` holds only `Bipolar`, `Bounded`, `Multilinear`, `Path`, `Polar`, `Separation`, `WithSeminorms`, `LatticeGauge/` and `WeakDual/`. There is no `FinalTopology.lean`, `Barrelled.lean` or `Montel.lean`, and the pin's `DoubleDual.lean` files are the normed-space (`TauCeti/Analysis/Normed/Module/DoubleDual.lean`), categorical and bundle ones. So §§2.3, 2.7 and 3.1 restate nothing the pinned library has, and a roadmap is checked against its pins, not against Tau Ceti main.

When the pin moves past those files, the house rule decides; no request is needed. While this roadmap is not on main, a target the pinned Tau Ceti proves is deleted and cited by exact name in Scope and ownership and the supplier contracts. Once it is on main, the item stays and names the declarations on an *In Tau Ceti:* line.

## H04 (kim-em) — applied differently

A target that needs a later layer is a gap under the repository's "No gaps" rule, so the forward reference is repaired. It is repaired without moving §3.1 into Layer 1 and without renumbering anything. §1.6's proofs use only the seminorm condition: for each class the defining seminorm property of `F` follows from that of the `E i`, because `p ∘ f i` inherits lower semicontinuity, boundedness on bounded sets, or continuity on Banach maps. So §1.6 now states the condition itself.

- README line 499, old: "Let `F` carry the final locally convex topology of a family of linear maps `f i : E i → F` (§3.1)."
- New: "Let `F` be a locally convex space and `f i : E i →ₗ[𝕜] F` linear maps from topological vector spaces such that every `f i` is continuous and a seminorm `p` on `F` is continuous as soon as every `p ∘ f i` is; that is, `F` carries the final locally convex topology of the `f i`."
- For a quotient, the condition is the universal property of the quotient topology, so no §3.1 result is needed there either.
- §1.6 *Needs:* "§§1.1–1.4, 3.1" → "§§1.1–1.4" (line 525).
- Build guide, line 83: "Layers 0 to 4 are built in order, except that §3.1 needs no earlier layer and §1.6 uses it." → "Layers 0 to 4 are built in order."
- §3.1 now says that its predicate is "the hypothesis of §1.6" (line 801).

A scan of every *Needs:* line finds no other reference to a later section.

## H05 (kim-em) — answered

The statement and the route of §6.5 agree, and I checked both directions, so nothing changes.

Write `π` for the map `Π₀ L n → Π₀ X n → Π₀ Q n` (the direct sum of the inclusions and quotient maps), and recall that the lc direct sum of subspaces carries the subspace topology.

From an acyclic quotient sequence to a limit subspace, without acyclicity of `(X n)`:
1. Let `p` be a seminorm on `L` with every `p ∘ (L n → L)` continuous. Extend `p ∘ Σ` from `Π₀ L n` to a continuous seminorm `P` on `Π₀ X n`.
2. If `Σ x ∈ L`, then `π x = σ_Q y` for some `y`. Lift `y` with control through the open map `π`, and bound the lift by acyclicity of `(Q n)`. This gives `p (Σ x) ≤ P x + 2 r (π x)` for a continuous seminorm `r`.
3. The quotient of `P + 2 r ∘ π` by the range of `σ_X` is a continuous seminorm on `E` that dominates `p` on `L`.

From a limit subspace to an acyclic quotient sequence, with acyclicity of `(X n)`:
1. Given `z = σ_Q y`, lift `z` to a small `w`. Then `Σ w ∈ L`, and the limit-subspace property gives a small `l ∈ Π₀ L n` with the same sum.
2. Acyclicity of `(X n)` makes `w − l = σ_X x'` with `x'` small, and injectivity of `σ_Q` gives `π x' = y`.

So acyclicity of `(X n)` is used only in the second direction, as §6.5 says.

## H06 (kim-em) — answered

The only roadmaps on main that name LocallyConvexDuality are AutomorphicSpectralTheoryPartII, BanachSpaceTheory and NoncommutativeGeometry. BanachSpaceTheory and NoncommutativeGeometry mention it only in their consumer lists. AutomorphicSpectralTheoryPartII cites it in the §2.15 route, its *Needs:* lines, its scope and its "From TauCetiRoadmap.LocallyConvexDuality" contract. That contract takes from §5.1 the embedding into bilinear forms on the weak duals for complete `E`, `F`, and from §5.2 Grothendieck's theorem for spaces nuclear in the sense of AutomorphicSpectralTheory §0.11. All of these citations are by section, never by Lean name.

A grep of every declaration name of `Suggested.lean` over `TauCetiRoadmap/` on main hits only unrelated declarations: `IsAcyclic` in the graph roadmaps and `IsRegular` in commutative algebra. §5.1 (last bullet) and §5.2 still state what AutomorphicSpectralTheoryPartII consumes, and this round does not touch Layer 5.

## H07 (kim-em) — applied

Both halves are Grothendieck's. I read them in a legal full text: the Russian translation, *Matematika* 2:3 (1958), 81–128, open on mathnet.ru. Locators (the line numbers are those of the worker's extraction of that translation, cited under the existing key `grothendieck1954`):

- § 1, no. 2, Corollaire 2 of Théorème 4: a (DF)-space containing a dense sequence is quasi-barrelled (line 583).
- § 1, no. 2, Théorème 5: a (DF)-space all of whose bounded subsets are metrizable is quasi-barrelled (line 586). Its proof uses Théorème 3 and Corollaire 1 of Théorème 4.
- Definition 1 (line 257), with its dual form (line 276), is the README's `DFSpace`.
- Théorème 7 (line 669) is the §2.8 statement on distinguished Fréchet spaces.

README line 772 now reads "… is quasi-barrelled (Grothendieck 1954, § 1, Corollaire 2 of Théorème 4 and Théorème 5);". The References entry adds the translation (line 1637), since the numbering checked is the translation's.

Two items for the board's `sources.toml`, which this job does not edit:
- The `grothendieck1954` entry records only the mathnet landing page, which has no text, with `cited_for = ["4.1"]`, a section that does not cite the work.
- The full text is at https://www.mathnet.ru/php/getFT.phtml?jrnid=mat&paperid=54&what=fullt&option_lang=eng (fetched through the sources service). The entry would need locator "§ 1, Théorème 5" and `cited_for` "2.8".

## H08 (kim-em) — answered

Both corrections are in `ac2dfef` and both are right.

- README §1.1 route (lines 344–346): `{x | gauge T x ≤ r} = r • T` for `r > 0`, and `{x | gauge T x ≤ 0} = ⋂_{r > 0} r • T`. This is true for a closed absolutely convex absorbent `T`: if `x / s ∈ T` for all `s > r`, closedness gives `x / r ∈ T`.
- `Suggested.lean` line 551: `{E : Type u} {F : Type*}`. With this, `isOpenMap_of_surjective_of_isLFSpace` takes its two LF-spaces in separate universes. That is true via §4.4, since the steps of `F` lie in `F`'s universe, and it elaborates.

## Adversarial pass (statements added or changed, and the H01 sample)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.6 permanence under the seminorm condition | empty family on `𝕜^(ℕ)` (finest lc); empty family on `𝕜²`; `mkQ : c₀ → c₀ ⧸ M`; `id : (ℓ², ‖·‖) → (ℓ², σ)` | condition = "every seminorm continuous", true on `𝕜^(ℕ)` and `𝕜²`, so all four classes hold; quotient: condition = universal property, `c₀ ⧸ M` Banach hence barrelled; `id`: `p = ‖·‖` has `p ∘ id` continuous and `p` not weakly continuous, so the condition fails, consistent with `(ℓ², σ)` not barrelled (§1.2 Check) | holds; negative control excluded by the hypothesis | restated without §3.1 |
| §1.6 ultrabornological case across universes | Banach `X'` in the universe of `E i`, `F` in another | `f i ∘ T' : X' → F` factors through `X' ⧸ ker`, which injects into `F` and is transported to `F`'s universe | holds | none |
| §4.1 route: "basis of open subgroups at zero ⇒ indiscrete" over `ℝ`, `ℂ` | `ℝ` usual; `ℝ` indiscrete; `ℚ_p` (not `RCLike`) | `ℝ`: an open subgroup contains `(−ε, ε)`, hence `ℝ`, so `(−1, 1)` contains none, no basis; indiscrete: `{ℝ}` is a basis; `ℚ_p`: the balls `pⁿℤ_p` are a basis | true; the lemma is nonarchimedean only | route repaired |
| §4.1 Check "functional on an F-space is zero or open" | `0`; nonzero `f` | range `{0}` meagre in `𝕜`; range `𝕜` not meagre, so open | holds | none |
| Contract for `TauCeti.closure_image_mem_nhds_zero_of_tendsto_zero` | its signature (Basic.lean, line 157) | `[BaireSpace N]`, `f` surjective, `MulActionHomClass`, `AddMonoidHomClass`, `u n → 0` units, `U ∈ 𝓝 0` gives `closure (f '' U) ∈ 𝓝 0` | matches | contract states it |
| §2.8 separable or metrizable-bounded (DF) ⇒ quasi-barrelled | `𝕜^(ℕ)`; `(ℓ¹, σ(ℓ¹, c₀))`; strong dual of the Köthe–Grothendieck `λ¹(A)` | `𝕜^(ℕ)`: (DF), separable, barrelled; `(ℓ¹, σ)`: separable and not quasi-barrelled, and not (DF): `U_k = {max_{j≤k} \|x_j\| ≤ 1}` are weak neighbourhoods, `⋂ U_k = {‖x‖_∞ ≤ 1}` absorbs the `ℓ¹` ball and contains no finite-codimensional subspace; `λ¹(A)′_b`: (DF) and not quasi-barrelled, so non-separable with non-metrizable bounded sets, as Grothendieck's remark after Théorème 5 (line 591) requires | consistent | locator added |
| §6.5 Palamodov criterion (H05) | `L = E`; `L = 0`; both directions in general | `L = E`: `Q n = 0`, acyclic, limit subspace; `L = 0`: `Q n = X n`, both sides "X acyclic"; general: seminorm argument above | holds; acyclicity of `(X n)` used in one direction only | none |
| `IsFinalLocallyConvex.continuous_iff` (H01 sample) | empty family on `ℝ` pulled back by `\|·\|` (the F01 instance) | carrier is not a topological group, so the instance is excluded by `[IsTopologicalAddGroup E]` | holds | none |
| `DFSpace.firstCountableTopology_strongDual` (H01 sample: no local convexity) | (DF) TVS `E` | the polars `W(B_n, 1/k)` form a countable basis, since every bounded set lies in some `B_n` | holds | none |
| `BornologicalSpace.of_firstCountableTopology` (H01 sample) | first countable TVS, seminorm bounded on bounded sets but discontinuous | pick `y_n ∈ (1/n) V_n` with `p y_n ≥ ε`; `n y_n → 0` is bounded and `p (n y_n) ≥ n ε` | contradiction, so it holds | none |

Ownership: the repairs add no construction, carrier or theorem; they restate a hypothesis, repair a proof route and a supplier contract, and add a locator. No ownership question arises. `overlaps.md` lists no open pull request that changes this roadmap; the closest open roadmap is BanachSpaceTheory (0.10), whose scope Layer 5 already cites.

## Build

`lake build TauCetiRoadmap.LocallyConvexDuality.Suggested` (at `ca6f84b`; `Suggested.lean` unchanged): `Build completed successfully (18239 jobs).` There are 54 `declaration uses 'sorry'` warnings and the notice that `import Mathlib` "is designed for use with the module system; consider adding `module`". Nothing else.

## Gate

```
gate LocallyConvexDuality: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 FAIL
  depcheck: NOT IN ORDER: LocallyConvexDuality (insert it after its last supplier)
```

Dependency check (`gate --depcheck … --movable --pr 3281`):

```
NOT IN ORDER: LocallyConvexDuality (insert it after its last supplier)
depcheck: 51 roadmaps, 230 edges, 1 problem(s)
```

There is no UPWARD and no CYCLE line. The single problem is that LocallyConvexDuality is absent from `ORDER.txt`, which is why the gate reports FAIL. The same check run on the README at `ac2dfef` gives the identical output, so it predates this round. Every supplier the README names is on main: SpectralManifolds, LocallyAnalyticDistributions, NoncommutativeGeometry, BanachSpaceTheory, AutomorphicSpectralTheory and Hyperfunctions. The roadmap goes into the merge order after the last of them.
