# FIX-RT-CrystalsAndSyntomicWindows~2

This round answers the two red-team passes of round 2:

- RT-CrystalsAndSyntomicWindows~2a: accepted. No finding. Small correction C01, format note N01.
- RT-CrystalsAndSyntomicWindows~2b: accepted. No finding. Small correction C01, format notes N01 and N02.

2a/C01 and 2b/C01 are the same remark, so one section settles both. 2a/N01 and 2b/N02 are also the same remark and share a section. Nothing was changed for the scope warnings, the "For the human reviewers" sections, the source issues or the questions to the author.

Files changed: `packages/CrystalsAndSyntomicWindows/README.md` (two sentences).

Files unchanged: `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and `additions/jouanolou-device.md`.

## RT-CrystalsAndSyntomicWindows~2a/C01, RT-CrystalsAndSyntomicWindows~2b/C01 (small correction) — applied

Change (Conventions, "Groups over a base"): "In 2.3 and 3.4 an *abelian scheme* over `Spec k` is one in the sense of AbelianDualityAndLiftingPartII §1.2(c) …" → "In 1.2(i), 1.2(j), 2.3 and 3.4 an *abelian scheme* over `Spec k` is …". The text of 1.2(i), "in particular an abelian scheme", stays as filed.

Evidence. The remark is right:
- Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianScheme` (pinned TauCeti, `AlgebraicGeometry/AbelianScheme/Basic.lean`, structure `AbelianScheme`) has the fields proper, smooth, geometrically connected fibres and a group object. Its docstring says no ample line bundle is part of the data.
- 2b's witness holds. Take an abelian surface over `ℂ` with Néron–Severi group `ℤ·[L]`, and a first-order deformation over `ℂ[ε]` along which `L` does not lift. The obstruction to lifting `L^m` is `m` times that of `L`, and it depends only on the class. So no line bundle with ample restriction lifts. The deformation is an abelian scheme over the affine `Spec ℂ[ε]` that is not quasi-projective.
- Under the projective meaning, which AbelianDualityAndLiftingPartII §1.2(c) fixes (good projective commutative groups, AbelianDualityAndLifting §1.1(a)), the sentence is true, and the route written there applies: an ample line bundle, then Jouanolou's device.

Why the Conventions and not 1.2(i). Filed §2(i) has the words "in particular an abelian scheme" and cites AbelianDualityAndLiftingPartII §2(c) for the universal vector extension. That section is now §1.2(c), whose abelian schemes are projective. So the convention says what the filed text meant, and no filed wording changes. 1.2(j) speaks of "the maps … of (i)", so it is named with it.

## RT-CrystalsAndSyntomicWindows~2b/N01 (format note) — applied

Change (Layer 3, `### Dependencies`): "…AbelianDualityAndLifting §3.5 (clauses (a) and (c)); its last Check also uses …" → "…(clauses (a) and (c)); its Comparison with 3.4 also uses 2.3(e), 2.3(h), 2.3(i) and AbelianDualityAndLiftingPartII §1.2 (its Comparison); its last Check also uses …". The *Needs:* line of 3.7 is unchanged.

Evidence. The paragraph "Comparison with 3.4" in 3.7 identifies the objects of 3.4 with those of 3.7. It uses four inputs:
- the Comparison of AbelianDualityAndLiftingPartII §1.2 (universal iff the map `u` of §A4.2 is an isomorphism; read at the package branch, 7e5f4c2);
- the lifts of 2.3(e) and the Comparison of 2.3(e);
- the maps `pc` and `ṽ` of 2.3(h) and 2.3(i).

The statement and route of 3.7 use none of them. They are therefore marked in the Dependencies as the Comparison's own inputs, the same way the inputs of the last Check are marked. All of them come earlier: Layer 2, and AbelianDualityAndLiftingPartII stands before this roadmap in ORDER.txt. The section check reports no cycle.

## RT-CrystalsAndSyntomicWindows~2a/N01, RT-CrystalsAndSyntomicWindows~2b/N02 (format note) — not actionable in this package: the shared id 4.27 is renumbered by whichever adder merges second, at its port

No edit. On main, SchemeAndStackFoundations Layer 4 ends at §4.26, so 4.27 is the next free id, and the worker's addition check requires the unit to carry it.

The overlap report lists the same id as added by:
- the open revision of SchemeAndStackFoundations;
- the packages DivisorClassesOnSurfacesOverFiniteFieldsPartII, ResolutionInPositiveCharacteristic, TwistedBundlesAndHermitianPencilsPartII and TwistedBundlesAndHermitianPencilsPartV.

Whichever of these merges second renumbers its unit and its citations. That depends on the merge order, not on anything this package can edit. The citation "SchemeAndStackFoundations §4.27" here is of this package's own unit (Jouanolou's device), so it creates no dependency on the revision. The overlap report's line "only an open revision defines" therefore does not apply to it.

## Pattern search

I searched the README for every occurrence of "abelian scheme" (lines 18, 21, 27, 71–75, 122, 654–655, 991, 1034, 1222–1282, 1338, 1384–1415, 1505, 1582–1583):
- Summary, lines 18–27: the first headline says "projective abelian scheme". The second is 3.7, with Tau Ceti's meaning, as the Conventions say.
- Line 122: the Acceptance-test convention names objects that are missing at the pins. It makes no claim about projectivity.
- 1.2(i), 1.2(j): now covered by the Conventions.
- 2.3(i), 3.4: already covered.
- 3.7 and its Checks: Tau Ceti's meaning, as stated.
- Scope and contracts: they cite the suppliers' own definitions.

No other sentence claims quasi-projectivity of an abelian scheme.

For the Comparison-only inputs, the other Comparison paragraphs are those of 1.1(h), 1.2 (opening, "used by no route"), 1.5, 2.3(e) and 3.4(d). Each cites only sections already on its needs line or Dependencies, or (1.1(h), 1.2, 3.4(d)) roadmaps named for comparison only, which are not inputs. Only 3.7's Comparison used results of this roadmap that its section did not list.

## Checks

- **Lean.** `lake env lean packages/CrystalsAndSyntomicWindows/Suggested.lean`, run from the content checkout, exited 0. Its only output: `Suggested.lean:58:8: warning: declaration uses 'sorry'`. The file is unchanged.
- **`#check @…`.** The file is unchanged, so I compared the elaborated types in the worker's `signatures.md` with README 1.5:
  - `boxIdeal`: `(R) [CommRing R] {I} [Fintype I] ℕ (I → I → R) → Ideal (MvPolynomial I R)`;
  - `BoxAlgebra`: the same binders, into `Type (max u_1 u_2)`;
  - `exists_basis_boxMonomials`: keeps `[CommRing R]`, `[Fintype I]` and `1 < p`, with the basis indexed by `I → Fin p`.

  No binder is lost, and nothing changed.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 162 roadmaps, 1081 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line.
- **Section check** (`gate --sections`):

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
  sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

## Adversarial pass (changed text)

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2(i) under the extended convention: a projective abelian scheme over `Spec k` is smooth and quasi-projective | `k = ℤ_5`, `A` the elliptic curve `y² = x³ + x` (good reduction at 5, `Δ = −64`); `k = 0`; Tau Ceti's meaning over `ℂ[ε]` | projective over affine gives an ample `O(1)`, hence quasi-projective; `Spec 0 = ∅`, every `s : 0 → R` has `R = 0`, every group of points is trivial and the maps are onto; the deformation of an abelian surface along which `L` does not lift has no ample line bundle | true under the projective meaning, false under Tau Ceti's, as both reviews say | C01 |
| 1.2(i), clause for `E` | `E` the total space of a universal vector extension of a projective `A` | the route lifts `q(x)` in `A` and corrects by a vector point, since `φ` is onto; it never asks `E` to be quasi-projective | unchanged | none |
| 1.2(j) under the extended convention | Check `X = 𝔾_m` over `ℤ`, pairs `(ℤ_5, (5))` and `(ℤ, (5))` | units of `𝔽_5` lift to `ℤ_5^×`; `2 ∈ 𝔽_5^×` has no lift in `{±1}`, which reduce to `1` and `4` | the Check is unchanged and still true | C01 |
| 3.7, Comparison with 3.4: the inputs it uses | `A` over `Spec k` projective, `s : k → R`; `g = 0` | universal `U` is `E(A)` with a basis of `ω_{A^∨}` (Comparison of AbelianDualityAndLiftingPartII §1.2); lifts of 2.3(e) are `E(h)`; `pc`, `ṽ` of 2.3(h), (i) are the maps of (a), (b) on `R`-points; `g = 0`: `E = A = Spec k`, `n = 0`, all groups `0` | the four inputs are what the paragraph uses; all are earlier than 3.7 | 2b/N01 |
| Layer 3 Dependencies: no new cycle | 3.7 → 2.3(e), 2.3(h), 2.3(i); 3.7 → AbelianDualityAndLiftingPartII §1.2 | Layer 2 comes before Layer 3; AbelianDualityAndLiftingPartII is at line 553 of ORDER.txt and this roadmap at 556 | section check 0, depcheck 0 | 2b/N01 |

## Citations of the changed sections

The table covers AbelianDualityAndLiftingPartII at its package branch (7e5f4c2) and main for the others.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (for 1.2(i), 1.2(j), 2.3, 3.4) | AbelianDualityAndLiftingPartII §1.2 (clause (c)) | yes | yes | universal vector extensions of good projective commutative groups |
| Conventions (for 1.2(i), 1.2(j), 2.3, 3.4) | AbelianDualityAndLifting §1.1 (clause (a)) | yes, at the head of its open pull request (clause (a3)) | yes | a good projective commutative group is a projective abelian scheme and conversely; projectivity over a general base is not asserted |
| 3.7 (Dependencies, Comparison only) | AbelianDualityAndLiftingPartII §1.2 (its Comparison) | yes, package branch line 282 | yes | `E` universal iff `u : ω_(A^∨) → Kⁿ` of §A4.2 is an isomorphism, and then `E(A) → E` is an isomorphism |

## For the maintainer

- **Ids and names.** No id or Lean name of this roadmap changed, and no heading changed.
- **Ownership.** No new construction was added, so ownership against open pull requests was not searched again.
- **Sources.** No source was cited or fetched. `sources.toml` is untouched, and `needs-references.toml` was not written.
- **SchemeAndStackFoundations §4.27.** It is claimed by the open revision of SchemeAndStackFoundations and by five board packages, this one included. The second to merge renumbers its addition and its citations.

## Beyond the filed text

- In the Conventions, the projective meaning of "abelian scheme" now also covers 1.2(i) and 1.2(j). This makes explicit the meaning filed §2(i) already takes from AbelianDualityAndLiftingPartII §2(c).
- In the Dependencies of Layer 3, the inputs of 3.7's Comparison with 3.4 are listed. 3.7 itself is beyond the filed text.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §2(i) | 1.2(i) | same. The wording "in particular an abelian scheme" is kept, and the Conventions now say that in 1.2(i) an abelian scheme is the projective one of AbelianDualityAndLiftingPartII §1.2(c) (filed §2(c)). |
