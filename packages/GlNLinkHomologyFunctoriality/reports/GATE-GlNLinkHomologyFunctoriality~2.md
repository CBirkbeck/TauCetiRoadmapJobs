# GATE-GlNLinkHomologyFunctoriality~2: answers to the human review

Head reviewed: `6a76446`. Repairs are committed on top as `53837f0` ("GlNLinkHomologyFunctoriality: review
repairs (split separable §5.2 input, ETW normalization on simple resolutions, odd-summand check)"). Only
`TauCetiRoadmap/GlNLinkHomologyFunctoriality/README.md` changed; `Suggested.lean` is unchanged.

paulwedrich left two comments. The first only discloses how the review was prepared and makes no mathematical
point, so it is not numbered. The second, on the §4.2 `*Needs:*` line, makes four points (H01–H04).
ETW17 is Ehrig–Tubbenhauer–Wedrich arXiv:1703.06691v2 and MWW is Morrison–Walker–Wedrich arXiv:1907.12194v3.
Line numbers refer to the worker's extractions.

## H01 (paulwedrich) — applied

§4.2 used to cite all of EquivariantGlNLinkHomology §5.2. At that roadmap's head, §5.2 holds two things: the split separable splitting (ETW Lemmas 3.13–3.15) and Rose–Wedrich's tensor decomposition for repeated roots (their Theorem 65 and Proposition 68). Layers 4–5 need only the first. Lines 467–476 now read "By the split separable case of EquivariantGlNLinkHomology §5.2 …". They also say that Layers 4 and 5 use neither the repeated-root decomposition nor the split deformation theorem of its §5.3, and the `*Needs:*` line reads "EquivariantGlNLinkHomology §5.2 (the split separable case)". The supplier row for §§5.1–5.2 (line 1326) now ends "for split separable polynomials". This agrees with the source: ETW Lemmas 4.9–4.10 compute the scalars after specializing to distinct roots and restricting to a simple resolution (ETW17 lines 1901–1911).

## H02 (paulwedrich) — applied

A new paragraph in §4.3 (lines 488–498) fixes the normalization. The crossing complexes are those of §2.2, with the shifts of ETW Definition 3.3. That is the normalization under which first Reidemeister moves carry no shift (ETW Remark 3.8, ETW17 lines 1115–1118), and the favourite summand of every crossing complex lies in cochain degree `0`. The paragraph also says that the movie calculation of §5.4 uses this normalization only. The degree claim holds: in Definition 3.3 (ETW17 lines 1026–1066) the `k`-th term sits in degree `±k`. The favourite coloring has `A ⊇ B` (for `a ≥ b`), so `k = |B ∖ A| = 0`. The `*Needs:*` line is now "§§1.2, 2.2, 4.2", because the new paragraph uses both sections.

## H03 (paulwedrich) — applied differently

This roadmap has only one crossing normalization, so there is no fork-compatible version to transport. The supplier offers none either: EquivariantGlNLinkHomology §2.2 at its head defines only the complexes of ETW Definition 3.3. The Conventions of this README already exclude framed variants (line 128). The "fork-compatible normalization" is the alternative grading in ETW Remark 3.8, and §4.3 now names it as not used. The comparison that does exist is between ETW's Koszul convention (Convention 3.1, ETW17 lines 998–1005) and the one used here (§1.2), and §4.3 now says how it acts. That identification is `a ⊗ b ↦ (−1)^(|a||b|) a ⊗ b`. It is `+1` on simple resolutions, because every crossing factor there is in degree `0`. So restricting to simple resolutions gives the same map in both conventions, and the foams of ETW Lemmas 3.18–3.19 and the computations of Lemmas 4.12–4.20 transfer with no sign change.

## H04 (paulwedrich) — applied

§4.3 has a new Check, "*Odd summands*" (lines 505–510). Take the positive Hopf link at `N = 2` and color the two components `{λ₁}` and `{λ₂}`. Then both crossing factors are merge–split webs in cochain degree `1`, so renumbering the crossings acts on that summand by `(−1)^(1·1) = −1`, and so does the Koszul identification. On the simple resolution both act by `+1`. This tests the plausible wrong claim that reorderings act trivially on every summand. It is consistent with ETW17 lines 1002–1005: reorderings are the identity except on doubly-odd terms. It also matches the supplier's generalized Lee theorem, which puts the non-constant colorings of the positive Hopf link in degree `2·lk = 2`.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.2 uses only the split separable case | `N = 2`, `Σ = (1, −1)`, positive `(1, 1)` crossing; repeated root `P = x²` | `A = B`: smoothing, degree `1 − 1 = 0`; merge–split is zero because the thin edges `A`, `A` are not disjoint. `A ≠ B`: smoothing zero (it joins boundary points colored `A` and `B`), merge–split in degree `1 − 0 = 1`; 4 colored summands. At `P = x²` there is one color and no splitting, and Layer 4 never uses it | holds | added the restriction (H01) |
| Favourite summand in cochain degree `0` (ETW Def. 3.3) | `(1,1)`, `(2,1)`, `(1,2)` at `N = 2`; negative crossings | `(2,1)`: `A = {λ₁, λ₂} ⊇ B = {λ₁}`, `k = 0`. `(1,2)`: `|A ∖ B| = 0`, `k = 0`. A negative crossing has degree `−k = 0` | holds | stated (H02) |
| Koszul identification is `+1` on simple resolutions | degrees `(0,0)` and `(1,1)` | `(−1)^(0·0) = 1`; `(−1)^(1·1) = −1` | holds only on degree-0 factors, as stated | stated (H03) |
| Restriction to simple resolutions does not depend on the convention | any chain map `F` with `Φ` diagonal in the term decomposition | `(Φ F Φ⁻¹)` restricted to simple resolutions is `(+1)·F·(+1)` | holds | stated (H03) |
| Odd-summand Check | positive Hopf link, `N = 2` | crossing factors in degree `1` each, summand in total degree `2 = 2·lk`; swap sign `−1`; favourite summand degree `0`, sign `+1` | holds | added (H04) |
| Supplier row restricted to split separable | §4.1 applies EquivariantGlNLinkHomology §5.1 to `P_Σ` | `Δ_Σ` is a unit in `ℤ[1/Δ_Σ]`, so `P_Σ` is split separable | consistent | row narrowed |

Pattern search: §5.4 (lines 613–614, "Every reordering isomorphism is the identity on simple resolutions") and §7.8 (line 943, "θ is +1 there, since simple resolutions lie in cochain degree `0`") already depend on the degree-zero property that §4.3 now pins down. Both agree with it and are unchanged. §8.2 does not compute on simple resolutions, so I did not touch it.

## Lean, ownership, sources

- `Suggested.lean` is unchanged, so the README changes add no backticked name of this roadmap's own. I compared the elaborated types in `scratch/signatures.md` with the README statements in §8.1 and §9.3; all four match and none has lost a binder. No new `#check` file was run, because the Lean file did not change.
- No new object is introduced. The narrowed citation was checked against EquivariantGlNLinkHomology at its open head (§5.2, §2.2, Conventions 6). No notion moved between roadmaps.
- ETW17 and MWW were read from arXiv through the sources service. No text is missing, so `needs-references.toml` was not created. The manifest was not edited, since this job edits only the README and the Lean file.

## Build and gate

`lake build TauCetiRoadmap.GlNLinkHomologyFunctoriality.Suggested`: Build completed successfully (18704 jobs). The only warnings are the two expected `declaration uses 'sorry'` lines (lines 55 and 91) and the module-system notice for `import Mathlib`.

Gate summary line (after the commit):

    gate GlNLinkHomologyFunctoriality: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 FAIL
      depcheck: NOT IN ORDER: GlNLinkHomologyFunctoriality (insert it after its last supplier)

The only failure is NOT IN ORDER. The roadmap is at the design stage and not yet in the merge order, which the brief says is not a defect. The dependency check prints no UPWARD and no CYCLE line:

    NOT IN ORDER: GlNLinkHomologyFunctoriality (insert it after its last supplier)
    depcheck: 50 roadmaps, 247 edges, 1 problem(s)
