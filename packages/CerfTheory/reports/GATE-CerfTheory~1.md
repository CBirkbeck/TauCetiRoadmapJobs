# GATE-CerfTheory~1: answers to the human review of `TauCetiRoadmap/CerfTheory/`

Head reviewed: `339903c`; repairs committed as `51b3a74` (not pushed). Points H01–H18 are the
remarks of CBirkbeck's AI review of `2a9c340`, in order. H19–H22 answer kim-em's reply, which says
that each of those remarks is fixed at `339903c`.

## H01 (CBirkbeck) — applied differently

The proposed `isOpen_and_dense_excellent_rel`, as committed at `339903c`, is false. In the openness
conjunct, `∀ᶠ g in 𝓝 f` elaborates with `g : W → ℝ` and the topology of pointwise convergence,
not with the weak Whitney topology. The repair `TauCetiRoadmap/CerfTheory/Suggested.lean` line 149
reads `∀ᶠ g : C^∞⟮𝓡∂ m, W; 𝓘(ℝ), ℝ⟯ in 𝓝 f`, and `#check @…` confirms that `𝓝 f` is now taken
in the space of smooth maps.

Counterexample to the committed form. Take `W = [0, 1]`, `V₀ = {0}`, `V₁ = {1}`, `U = ∅` and
`f₀ = f = x`. Any pointwise neighbourhood tests only a finite set S. Choose
`(c − r, c + r) ⊆ (0, 1) \ S` and put `g(x) = x − (x − c)·χ((x − c)/r)`, with χ a `[0, 1]`-valued
bump that equals 1 near 0 and has support in `(−1, 1)`. Then g agrees with x on S, takes values
between x and c, satisfies `g⁻¹(0) = {0}` and `g⁻¹(1) = {1}`, and has `g′ = 1` near the
boundary, so it is a triad function. But g is constant near c, so it is not Morse.

The corrected statement holds. The pinned `ContMDiffMap.manifoldWeakWhitneyTopology` tests
`iteratedFDerivWithin` on chart targets (`TauCeti/Geometry/Manifold/ContMDiffMap/Chart/Topology.lean`,
lines 55 and 72), so it controls derivatives up to `∂W`. A nearby triad function equal to `f₀` on
U then has exactly one nondegenerate critical point near each critical point of f, with nearby
values, and no other critical point.

## H02 (CBirkbeck) — applied

At `339903c`, §3.2a (README line 540) owns the ordered handle decomposition and the three single
moves, and `HomotopySpheres` no longer appears anywhere in the folder (`grep` finds nothing). The
handle-slide sentence of that repair said "pushed down along ξ", although ξ points upward
(Conventions 8). Lines 570–573 now read "carried by the flow of `−ξ_s` to a regular level below
`f(p)`, the attaching sphere of q at the end is the band sum of the one at the start with a
parallel copy of the attaching sphere of p".

Ownership. HomotopySpheres §1.2 on main plans the same objects (its README lines 265–286), but
HomotopySpheres is on the project's list of roadmaps never to be cited as suppliers. GeometricTopology,
on main and at the open revisions #3799 and #1791, excludes the handle calculus from its scope.
FourManifolds (main and #3793) owns only framed-link Kirby moves. So this roadmap is the only
admissible owner. The human reviewers should note that this duplicates HomotopySpheres §1.2.

## H03 (CBirkbeck) — applied

At `339903c`, Laudenbach's theorem (README line 895) assumes "orientation-preserving". The route
(lines 906–911) composes with the mirror `(θ, x) ↦ (θ, r(x))`, which reverses orientation, acts
trivially on `π₁` and extends over each `S¹ × D³`, and Checks for `k = 0` and `k = 1` stand at
lines 922 and 926. This matches Laudenbach–Poénaru §2, p. 342, where they compose with an
orientation-reversing F of the handlebody with `(F₁)_* = id` (LaudenbachPoenaru1972 lines 194–200).

## H04 (CBirkbeck) — applied

At `339903c`, `ρ_s` (README lines 717–722) is a smoothing of `max(r, s)` with `ρ_s ≥ r`,
`ρ_s(1) = 1`, `ρ_0 = id` and `ρ_1 ≡ 1`. Such a jointly smooth family exists:
`ρ = 1 − (1 − s)(1 − β(s, r)·r)`, with β nondecreasing in r, equal to 1 for `s ≤ s₀/2` and, for
`s ≥ s₀`, equal to 0 for `r ≤ c` and to 1 for `r ≥ 2c`, where `c ≤ s₀/4`. It is monotone in r, it
satisfies `ρ ≥ r`, and for `s ≥ s₀` it is constant on `[0, c]`.

## H05 (CBirkbeck) — applied

At `339903c`, §1.1 had kept the absolute statement as a bullet saying "cited, not proved, here".
That bullet is now deleted, since Scope and ownership already lists GaugeQuiltFieldTheory §3.1 for
it and §1.2 states the relative form. The §1.1 *Needs:* line (README line 166) no longer lists the
inputs of the route that moved to §1.2: GaugeQuiltFieldTheory §3.1, MorseTheory §1.3,
`TauCeti.isOpen_setOf_isMorseOn` and `ContMDiffMap.exists_isMorseOn_hasCompactSupport_sub_compl`.
It now names `TauCeti.IsMorse.finite_criticalPoints_inter`, which the Finiteness item uses.

## H06 (CBirkbeck) — applied

At `339903c`, §2.3 (line 345) and §2.5 (lines 417–420) say that the locator covers only the
absolute case and that the relative, fixed-end form is this roadmap's strengthening. On Numdam,
Chapter I §3 is printed on p. 24, treats a closed manifold or a triad, and its property 2° is
density in the `C⁰` topology on paths (Cerf1970 lines 672–675 and 728–751).

## H07 (CBirkbeck) — applied

At `339903c`, the §1.3 *Needs:* line (README line 260) lists "§2.4 (forward, for the clause on
generic paths in stacking only)".

## H08 (CBirkbeck) — applied

At `339903c`, §5.2 (README lines 828–831) identifies the complementary cap with `D³` by
stereographic projection from the north pole followed by a dilation. A closed cap about the south
pole maps to a round ball centred at 0, so the step is correct.

## H09 (CBirkbeck) — applied

At `339903c`, the §3.2 Check (README lines 533–536) says that the level between the two saddles is
two circles, with each zero-dimensional sphere having one point on each circle. Computed for the
upright torus: the inner circle through both saddles meets the middle level once on each circle.

## H10 (CBirkbeck) — applied

At `339903c`, the indefinite form (README lines 674–679) assumes W connected, `V₀, V₁ ≠ ∅` and
`m ≥ 2`, with no orientation. This matches Gay–Kirby arXiv v5, §4 data (1) and Theorem 4.5, where
`m ≥ 3` enters only the standardness clause (GayKirby2015 lines 786–788 and 921–926).

## H11 (CBirkbeck) — applied

At `339903c`, both docstrings are corrected. To close the same gap in the README, the parentheses
naming `isOpen_and_dense_excellent_rel` (line 195) and `exists_isGenericPath_mem_nhds` (line 414)
now say "stated over the half-space model `𝓡∂ m` with `I.boundary W = V₀ ∪ V₁`". This agrees with
both Lean signatures.

## H12 (CBirkbeck) — applied

At `339903c`, the summary (README line 51) says that FourManifolds §1.4's Kirby moves "do not
consume" the handle-move theorem. The GaugeQuiltFieldTheory contract (line 1039) cites the second
theorem "as the refinement keeping every level set connected".

## H13 (CBirkbeck) — applied

At `339903c`, §6.2 (README line 905) and the References (line 1073) cite §2, the proof of Theorem
A, with Lemmas 1–3, pp. 338–342. On Numdam, §2 runs from p. 338 to p. 342 and contains Lemmas 1–4,
with Lemma 4 an auxiliary step for Lemma 3 (LaudenbachPoenaru1972 lines 55–200).

## H14 (CBirkbeck) — applied

At `339903c`, the imports are `public import Mathlib` followed by five `TauCeti.*` modules. This is
the form used on main (for example `TauCetiRoadmap/MorseTheory/Suggested.lean`), and the gate
reports `imports=0 mathlib-subimports=0`.

## H15 (CBirkbeck) — applied

At `339903c`, the module docstring says "against the pinned Mathlib and Tau Ceti" (line 16) and
"not in the pinned Tau Ceti" (line 37). The pinned Tau Ceti has no handle attachment: no
declaration for it appears in the library tree.

## H16 (CBirkbeck) — applied

At `339903c`, §5.1 (README line 747) names `SphereTimesLine`.

## H17 (CBirkbeck) — answered

§3.3 is supported by three cited results:
- for paths of functions, Cerf 1970, Chapter I, §3.1, properties 1° and 2°, p. 24, which defers
  the proof to Cerf, *Γ₄ = 0*, pp. 29–35 (Cerf1970 line 743);
- for the moving spheres in a level, Chapter I, §4.1, pp. 27–28 (Cerf1970 lines 862–885);
- for the pairs `(f_t, ξ_t)`, Laudenbach, arXiv:1202.1130, §1.2, §2 and §1.5, Genericity II
  (Laudenbach2014 lines 63–74, 122–145 and 217).

The citation of Cerf's Chapter II was narrower than the text it describes. That chapter defines
descending sheets and elementary paths in §1, compares them in §2, and compares them with crossing
paths in §3 (Cerf1970 lines 1319–1324). Line 614 and the References (line 1056) now read
"Chapter II, §§1–3".

## H18 (CBirkbeck) — answered

Cerf, LNM 53, and Gompf–Stipsicz remain paywalled and are cited by locator alone. For the statement
of Cerf's theorem, §5.3 also cites the introduction of Laudenbach, arXiv:2306.12837v1, which
states it as "every orientation-preserving diffeomorphism of `S³` is isotopic to the identity"
(Laudenbach2023 lines 10–14).

## H19 (kim-em) — disputed

The reply says F01 was "fixed ... as proposed". The proposed Lean text is the false form described
in H01, and the corrected filter is at `TauCetiRoadmap/CerfTheory/Suggested.lean` line 149.

## H20 (kim-em) — applied differently

The §3.2a handle-slide sentence added for F02 described the push-down as "along ξ", against the
upward convention. It now says "carried by the flow of `−ξ_s`" (README line 570). Milnor's page
locators for Theorems 3.13, 4.1, 5.4 and 7.6 could not be checked: the book has no legal open
copy.

## H21 (kim-em) — applied differently

The reply's answer to the §3.3 question cites "Chapter II, §2" for crossing paths and descending
discs. That comparison spans §§1–3 of Chapter II (see H17), and the README now cites §§1–3.

## H22 (kim-em) — answered

The remaining claims of the reply hold at `339903c`:
- F03, F04, C02–C09 and N01–N03 are as described in H03–H16;
- C01 is applied, and its leftover pointer bullet is removed in H05;
- `HomotopySpheres` appears nowhere in the folder;
- the Laudenbach–Poénaru locator matches Numdam.

## Signature check

`#check @TauCetiRoadmap.CerfTheory.<name>` was elaborated once for all 11 declarations, appended
temporarily to `Suggested.lean` and then removed. One elaborated type changed: the openness
conjunct of `isOpen_and_dense_excellent_rel` now quantifies over the space of smooth maps (H01).

`IsTriadFunction` elaborates without `[IsManifold (𝓡∂ m) ∞ W]`. That is harmless: neither
`ContMDiff` nor `TauCeti.criticalPoints` needs the instance, and both theorems that use the
predicate carry it.

The other ten types are unchanged from those recorded before the repair, and each agrees with its
README statement as now worded (H11).

## Adversarial pass on the statements changed here

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| openness conjunct, committed form (pointwise filter) | `W=[0,1]`, `V₀={0}`, `V₁={1}`, `U=∅`, `f=x` | g as in H01: `g=x` on S, `g≡c` near c, `g⁻¹(0)={0}`, `g⁻¹(1)={1}` | false | filter typed over `C^∞` |
| openness conjunct, corrected | the same f; any g with `‖g′−1‖<1/2` | `g′>0`, no critical point, so excellent | true | — |
| openness, `U` with `closure U = W` | the space is `{f₀}` | `f₀` has no critical point, so it is excellent | true | — |
| openness, `V₀=∅`, `V₁={0,1}` on `[0,1]` | `f=1−2x(1−x)` | one minimum at 1/2, value 1/2, `f″=4`; a `C²`-close g has one nondegenerate minimum | true | — |
| density conjunct | `W=∅`; the two copies of `[−1,1]` in the §1.1 Check | vacuous; one bump separates the repeated critical values | true | — |
| `ρ_s` family (§4.2) | the construction of H04 at `s=0`, `s≤s₀/2`, `s≥s₀`, `s=1` | `ρ=r`; `ρ(s,0)=s<1/2`; `ρ` constant on `[0,c]`; `ρ≡1` | consistent | — |
| handle slide (§3.2a) | the upright torus; two λ-handles | after the slide, the row of q in the incidence matrix gains `±` the row of p | consistent with Milnor Theorem 7.6 as cited by Laudenbach2014 line 142 | wording fixed (direction of the flow) |
| Laudenbach's theorem, `k=0` and `k=1` | the reflection of `S³`; the mirror of `S¹×S²` | determinants −1 and 1; the action on `π₁=ℤ` is the identity; orientation is reversed | the orientation hypothesis is needed | — |
| Cerf Chapter II locator | Chapter II, §§1, 2 and 3 | §2 compares elementary paths with sheets; §3 compares crossing paths with them | §2 alone was too narrow | §§1–3 |
| §1.1 *Needs:* line | the items of §1.1 | none uses persistence or `isOpen_setOf_isMorseOn` after the route moved | the line listed inputs no item used | trimmed |

## Ownership and sources

- **Ownership against open pull requests.** Checked by object with `roadmaps grep` for handle
  slides, ordered handle decompositions and the handle-move theorem. Owners found:
  - HomotopySpheres §1.2 on main (a barred supplier, see H02);
  - FourManifolds §1.4, framed-link moves only;
  - SkeinLasagnaModules (#3777) and AnnularKhovanovHomology (#3778), which consume framed-link
    handle slides.

  GaugeQuiltFieldTheory §3.1 on main owns the absolute one-parameter theorem, and this roadmap
  cites it.
- **Sources read.** All five came from legal open repositories through the sources service:
  Numdam for Cerf 1970 and Laudenbach–Poénaru 1972, arXiv for Laudenbach 2014 (v4), Gay–Kirby
  (v5) and Laudenbach 2023 (v1). No text is missing, so no `needs-references.toml` was written.
  The roadmap has no `sources.toml`, and this job may not create one.

## Build

`lake build TauCetiRoadmap.CerfTheory.Suggested`: `Build completed successfully (18608 jobs).`
The only warnings are `declaration uses 'sorry'` at lines 144, 164, 191, 203 and 210.

## Gate

`gate CerfTheory: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 FAIL`

The single failure is `depcheck: NOT IN ORDER: CerfTheory (insert it after its last supplier)`.
The roadmap is at the design stage and not yet in the merge order, which is not a defect.

## Dependency check

```
NOT IN ORDER: CerfTheory (insert it after its last supplier)
depcheck: 50 roadmaps, 247 edges, 1 problem(s)
```

No UPWARD or CYCLE line.
