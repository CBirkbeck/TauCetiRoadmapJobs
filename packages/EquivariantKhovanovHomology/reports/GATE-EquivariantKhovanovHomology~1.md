# GATE-EquivariantKhovanovHomology~1: answers to the review of 4dd166e

Commit `f1c32b5e` on the pull-request branch (not pushed): "EquivariantKhovanovHomology: review repairs
(mark slides, char-two s gap, cite split idempotents and slice-torus deduction)". Line numbers
below are those of `TauCetiRoadmap/EquivariantKhovanovHomology/README.md` at that commit.

Points are numbered in the order of the review comment by CBirkbeck (AI review
PRREVIEW-EquivariantKhovanovHomology~8): F01–F03 = H01–H03, C01–C03 = H04–H06, N01–N02 = H07–H08,
the question to the author = H09, the two notes for the human reviewers = H10–H11, the two source
issues = H12–H13.

## H01 (CBirkbeck) — applied

§3.4, connected-sum bullet (line 570): "its homotopy class is independent of the mark within a
component" → for a slide of the mark across one crossing, from arc `p` to arc `q`, the signed
reverse saddle is a homotopy with `X_p + X_q − h = dH + Hd` (because `Δ∘m` is multiplication by
`X⊗1 + 1⊗X − h` and `m∘Δ` by `2X − h`; KhovanovHomology §5.9 at `h = 0`), so the slide replaces
`X` by `h − X` up to homotopy. KhovanovHomology §5.9 is added to the *Needs:* line (579), the
Layer 3 dependencies (594) and the KhovanovHomology supplier contract (1169), and the positive-kink
counterexample is added as a Check (583).

Evidence: KhovanovHomology §5.9 on main (content `80a22d6`) states `X_p + X_q = dH + Hd` with a
Check that `X_p − X_q` is not null-homotopic unless `2 = 0`. The identity
`Δ∘m = (X⊗1 + 1⊗X − h)·` was recomputed on the four basis tensors of `A_{h,t}⊗A_{h,t}` (table
below). No consumer relies on the false clause: KhovanovArcAlgebras (open, head `59e09e5`) cites
§§1.1–1.5, 2.1 and 3.1 only.

## H02 (CBirkbeck) — applied

§7.1 (lines 860–875): the single citation "(Rasmussen, §3, Proposition 3.3, Lemma 3.5 and
Corollary 3.6, in Bar-Natan's theory)" → two route bullets. For `char F ≠ 2` the statements are
carried from Lee's theory by the filtered isomorphisms of the independence bullet, where they are
Rasmussen's Lemma 3.5, Corollaries 3.6–3.7 and Proposition 3.3 (resting on the jumps `0` and `4`).
For `char F = 2` the change of variable `X ↦ X + 1` gives a filtered involution `I` with `I − id`
of filtration degree `≥ 2` exchanging `[s_o]` and `[s_ō]`, which gives `s_max ≥ s_min + 2`, and
the action of `X` at a mark gives `s_max ≤ s_min + 2` (Lipshitz–Sarkar, Proposition 2.6, added to
the References, line 1233, in the numbering of arXiv:1206.3532v2).

Evidence: rasmussen2010 lines 266–293 (Lemma 3.5 rests on Lee's `Φ` raising `q` by `4`; Corollary
3.7 on the resulting splitting); mtv2007 line 202 (Proposition 3.1 assumes `char ≠ 2`) and lines
265–273 (Definition 4.1 takes the mean of `s_min` and `s_max`); lipshitzsarkar2014 lines 282–313
(Proposition 2.6, the involution `I(x₋) = x₋ + x₊` and the basepoint argument). The source is
already in the package's `sources.toml` as `lipshitzsarkar2014`, certified, cited for 7.1.

## H03 (CBirkbeck) — applied

§1.6 (lines 311–326): "prove: `e_α`, `e_β` are orthogonal idempotents …, `A_{h,t} ≅ R × R` (Mathlib's
`Ideal.quotientInfRingEquivPiQuotient`) …, `ε(e_α) = (α − β)⁻¹` …" → the idempotent relations, the
evaluation isomorphism and the traces are cited as the case `N = 2` of EquivariantGlNLinkHomology
§1.3 (recorded in its §1.4), transported through §1.1; what stays to prove here is
`Δ(e_α) = (α − β)·e_α⊗e_α`, `Δ(e_β) = (β − α)·e_β⊗e_β` and `m(e_α⊗e_β) = 0` on the `AdjoinRoot`
carrier, with their derivation from `Δ(e_α²) = (e_α⊗e_α)Δ(1)`. The *Needs:* line, the Layer 1
dependencies (357) and the supplier contract From EquivariantGlNLinkHomology now name §§1.3–1.4.
"The split separable case" in the two ownership lists (1029, 1076) becomes "the comultiplication of
the split idempotents", and the EquivariantGlNLinkHomology ownership bullet names its §§1.3–1.4.
`Ideal.quotientInfRingEquivPiQuotient` and "the Chinese remainder theorem" leave the Mathlib
contract and the Layer 1 dependencies, which had no other use for them.

Evidence: EquivariantGlNLinkHomology README at its head `c7ad760` (#3924), §1.3 "Split separable
case" (evaluation isomorphism, Lagrange idempotents, `x e_λ = λe_λ`, `ε(e_λ)`), its Check at
`N = 2`, and §1.4 (the rank-two idempotents and traces, "Nothing at `N = 2` is constructed
separately"). Its own Downstream consumers paragraph does not yet list §§1.3–1.4 among what this
roadmap consumes, which is its text to update. It does not cite this roadmap as a supplier, so no
cycle results.

## H04 (CBirkbeck) — disputed

Lee's arXiv:math/0210213v3 has a numbered Definition 4.1. It is at the end of §4.3.1 (printed
p. 17) and defines `H(D)` as the cohomology of `(C(D), Φ + d)` (lee2005 line 842). The subsection
heading "4.1. Definition (on chain level)" (line 698), where `Φ` alone is defined, is a different
thing. The README's "the differential `Φ + d` of Definition 4.1" (line 248) and the reference
entry (line 1227) are correct as written; no change.

## H05 (CBirkbeck) — applied

§5.2 (lines 667–676): "coloured so that the two arcs at every crossing receive different colours
by the checkerboard rule of §5.3" → each arc and circle of the oriented smoothing receives the
colour of the region on its right in the checkerboard colouring of the regions of `T` that gives
the region at the base point of `B` (the unbounded region, for a closed diagram) the colour `α`.
With that rule the two arcs at a crossing differ, and on a closed diagram it is §5.3's canonical
colouring. The citation adds §5, Proposition 1.3, also in the References (line 1216).

Evidence: barnatanmorrison2006 lines 53–55 (Proposition 1.3) and 354–373 (its proof: the colour on
the right of each oriented arc, outer or marked boundary region fixed). Agreement with §5.3 was
computed: the region to the right of a counterclockwise circle `c` is outside it and enclosed by
`nest(c)` circles of `S_o`, and that of a clockwise circle is inside it and enclosed by
`nest(c) + 1`. The smoothing merges only same-coloured opposite corners, so the right region has
the unbounded colour exactly when `nest(c) + ccw(c)` is odd, which is §5.3's rule for `α`.

## H06 (CBirkbeck) — applied

§7.5 (lines 969–983): the direct deduction of `g_s(T(p, q))` → prove `s^F(T(p, q)) = (p − 1)(q − 1)`
for coprime `p, q ≥ 1` (positive braid closures for `p, q ≥ 2`, the unknot when `p` or `q` is `1`
by GeometricTopology §4.11). With §§7.2 and 7.4, `s^F` then has the slice-torus bounds of
GlNLinkHomologyFunctoriality §9.3, and that section's deduction applied to `s^F` gives
`sliceGenus_torusKnot`. GlNLinkHomologyFunctoriality §9.3 is added to the *Needs:* line and to the
supplier contract (1204), and the ownership bullets (1089, 1100) say the deduction is §9.3's. The
positive-knot genus result `g_s = g = (n − O + 1)/2` stays, since §9.3 does not state it for `s^F`.
In `Suggested.lean` only the docstring of `sliceGenus_torusKnot` changes (line 104, naming the
route); its statement is unchanged.

The range `p, q ≥ 1` is required because `IsSliceTorusBound.torusKnot` quantifies over coprime
`p, q ≥ 1` (GlNLinkHomologyFunctoriality `Suggested.lean` at head `53837f0`, line 83). The
backticked name of that roadmap's theorem is not repeated in this README, whose Conventions 10
reserve unprefixed backticked names for this roadmap's own declarations.

## H07 (CBirkbeck) — applied

§7.1 *Needs:* (line 899): "§§5.3, 6.1, 6.4" → "§§1.3, 1.4, 2.6, 3.4, 5.3, 6.1, 6.4". These are the
change of variable, the rescaling and scalar twist, the complexes under both, and the action at a
mark used by the H02 route.

## H08 (CBirkbeck) — applied

Summary, line 23: "the homology of an `c`-component link" → "the homology of a `c`-component
link". The README has no other occurrence.

## H09 (CBirkbeck) — answered

The reversal is a choice of name and is harmless. The canonical colouring of §5.3 gives `c` the
colour `α` exactly when its right-hand region has the colour of the unbounded region, which is
Bar-Natan–Morrison's rule; §5.2 now states it (H05). Rasmussen §2.4 labels `c` by `a` when
`nest(c) + ccw(c)` is even, with `a = v₋ + v₊ = X + 1` (rasmussen2010 lines 170–194), a multiple of
the idempotent of the root `+1`. So with `α = 1` in Lee's theory the README's `s_o` is a unit
multiple of Rasmussen's `s_ō`.

Every statement about the generators is symmetric under `o ↔ ō`: the pair `{[s_o], [s_ō]}`, the
cochain degree `2·lk(E, L ∖ E) = 2·lk(L ∖ E, E)`, §7.1's degrees and §5.4's cobordism behaviour.
Rasmussen §2.4 is cited for the form of the rule, the parity of nesting plus rotation. No edit.

## H10 (CBirkbeck) — answered

Whether three proofs of the Milnor conjecture are wanted is the human reviewers' decision. After
H06 two of them share one deduction: §7.5 here and GlNLinkHomologyFunctoriality §9.3 both feed
slice-torus bounds into §9.3's statement, and CombinatorialHeegaardFloer §3.10 goes through `τ`.
What §7.5 adds is `s^F` over every field, including characteristic two, which no other roadmap
plans (GlNLinkHomologyFunctoriality §9.4 works over `ℂ` and leaves positive characteristic out).

## H11 (CBirkbeck) — answered

The README cites Rasmussen in the numbering of arXiv:math/0402131v1 (References entry), the text
that was read. The manifest records the published Invent. Math. text as paywalled with its
numbering unchecked (`rasmussen2010`, `version_note`). Every Rasmussen locator in the README is
therefore checkable against the cited version.

## H12 (CBirkbeck) — answered

Confirmed: khovanov2006frob line 117 has `(1 + cX)(1 − cX) = 0`, where `1` is meant. The README is
unaffected: the Check of §1.4 states `(1 − cX)(1 + cX) = 1`, true in `ℤ[c][X]/(X²)` since
`1 − c²X² = 1`, and its values `ε_y(1) = −c` and `Δ_y(1) = 1⊗X + X⊗1 + cX⊗X` agree with the
source's line 50. No change.

## H13 (CBirkbeck) — answered

Confirmed: mtv2007 lines 11–20 (erratum of 29 June 2012) withdraw the proofs of Proposition 3.2 and
Theorem 4.2. The README already says so. The paragraph after the §7.1 bullets claims no comparison
of `s^F` across characteristics, and the References entry for Mackaay–Turner–Vaz records the
erratum. §7.1 uses only their Proposition 3.1 (within one field, `char ≠ 2`), which the erratum
leaves standing. No change.

## Build and gate

`lake build TauCetiRoadmap.EquivariantKhovanovHomology.Suggested`: `Build completed successfully
(18980 jobs).` The warnings are `declaration uses 'sorry'` at lines 74, 89 and 107, plus the
notice that `Mathlib` is designed for the module system.

Gate (after the commit):

```
gate EquivariantKhovanovHomology: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 FAIL
  depcheck: NOT IN ORDER: EquivariantKhovanovHomology (insert it after its last supplier)
```

The only failing item is `NOT IN ORDER`. The roadmap is at the design stage and not yet in the
merge order, which the brief says is not a defect.

Dependency check (`gate --depcheck … --movable --pr 3774`) after the edits:

```
NOT IN ORDER: EquivariantKhovanovHomology (insert it after its last supplier)
depcheck: 49 roadmaps, 246 edges, 1 problem(s)
```

There is no UPWARD and no CYCLE line. `roadmaps resolve` on the edited README: no cross-roadmap
citation and no Lean name found nowhere.

## Signatures of Suggested.lean

The only change to `Suggested.lean` is the docstring of `sliceGenus_torusKnot`, so no elaborated
type changed. The brief allows no Lean command other than the module build, so no new `#check` file
was elaborated. The elaborated types in the job's signature listing (taken at `4dd166e`) were compared
with the README:

- `strandComponent : OrientedPDCode n → Fin n → Fin 4 → D.Component` and
  `twiceLinkingNumber : OrientedPDCode n → (D.Component → Bool) → ℤ` match Conventions 8.
- `card_le_rank_khovanovHomology` and `two_le_rank_khovanovHomology_zero` carry `[Field F]`, the
  planarity `hD` and, for the second, `componentCount ≠ 0`. They match §6.3 ("for every field `F`",
  Bar-Natan's constants being split separable over every field).
- `sliceGenus_torusKnot` carries `2 ≤ p`, `2 ≤ q` and `IsCoprime p q`, matching §7.5 and the summary.

None lost a binder.

## Ownership

No declaration was added to `Suggested.lean`. The two citations added point at existing owners,
read at their heads:

- EquivariantGlNLinkHomology §§1.3–1.4 for the split idempotents (#3924, head `c7ad760`, read with
  `roadmaps show`; it is not among the 43 sibling checkouts listed);
- GlNLinkHomologyFunctoriality §9.3 for the slice-torus deduction (head `53837f0`, the sibling
  checkout).

Both are already suppliers of this roadmap, and neither cites it back. The mark-slide homotopy is
KhovanovHomology §5.9 on main at `h = 0`. Its equivariant form stays here, as part of the transport
of KhovanovHomology Layer 5 that §3.4 already owned.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §3.4 `Δ∘m = (X⊗1 + 1⊗X − h)·` on `A⊗A` | basis `1⊗1`, `X⊗1`, `1⊗X`, `X⊗X`, general `h, t` | `1⊗1`: both `1⊗X + X⊗1 − h`; `X⊗1`: both `X⊗X + t`; `1⊗X`: both `X⊗X + t`; `X⊗X`: both `hX⊗X + t·1⊗X + tX⊗1` | holds | stated |
| §3.4 `m∘Δ = (2X − h)·` | `1`, `X` | `mΔ(1) = 2X − h`; `mΔ(X) = hX + 2t = X(2X − h)` (using `X² = hX + t`) | holds | stated |
| §3.4 slide gives `h − X` | `h = t = 0`; Bar-Natan over `F₂` | `X_q ≃ −X_p` (KhovanovHomology §5.9); `X_q ≃ 1 + X_p = 1 − X_p`, the involution `I` of H02 | consistent | none |
| §3.4 kink Check | positive kink, `H⁰ = ker m` free on `a, b` | `X_p·a = X²⊗1 − X⊗X = −b`; `X_q·a = X⊗X − 1⊗X² = b + h·a`; `(X_p − X_q)·a = −2b − h·a`, which is `−2X⊗X ≠ 0` over `ℤ` at `h = t = 0` and `0` over `F₂` at `h = t = 0` | old clause false over `ℤ`; agrees with KhovanovHomology §5.9 Check at `2 = 0` | Check added |
| §1.6 `Δ(e_α) = (α − β)e_α⊗e_α` | general; Bar-Natan `(1, 0)`; Lee `(0, 1)` over `ℤ[1/2]` | `(e_α⊗e_α)Δ(1) = (2α − h)e_α⊗e_α = (α − β)e_α⊗e_α`; `Δ(X) = X⊗X`; `Δ(1 − X) = −(1 − X)⊗(1 − X)`; `Δ((1 + X)/2) = (1 + X)⊗(1 + X)/2 = 2e_α⊗e_α` | holds | kept as own target |
| §1.6 `m(e_α⊗e_β) = 0` | general | `e_αe_β = (X − β)(X − α)/((α − β)(β − α))`, whose numerator is `X² − hX − t = 0` | holds | kept |
| §1.6 degenerate case | ordinary `α = β = 0` | `α − β = 0` not a unit; `A_{0,0}` local | excluded by hypothesis | none |
| §5.2 right-region rule = §5.3 rule | ccw unknot; cw unknot; ccw circle nested once | ccw: sum `0 + 1 = 1` odd, right region outside = unbounded colour `α`; cw: sum `0` even, right region inside, colour `β`; nested ccw: sum `1 + 1 = 2` even, right region enclosed by one circle, colour `β` | agree | rule stated |
| §5.2 alternation at a crossing | single crossing, two incoming strands | the regions to the right of the two incoming strands are adjacent corners of opposite checkerboard colour (barnatanmorrison2006 lines 363–365) | colours differ | stated |
| §7.1 char 2: `I` filtered, `I − id` raises degree by `≥ 2` | enhanced state with `k` factors `X` | `I` replaces each `X` by `X + 1`, and each replacement raises `q` by `2`; `I² = id` since `X + 2 = X` | holds | stated |
| §7.1 char 2 on the unknot | `H = A_{1,0}` over `F₂` | `z = X`, degree `−1 = s_min`; `I(z) − z = 1`, degree `+1 = s_min + 2`; `X·1 = X = e_α`, degree `−1 = s_max − 2` | `s_max = s_min + 2` | none |
| §7.1 char 2 on the trefoil | right-handed trefoil over `F₂[h]` (§6.4 Check) | free generators at `q = 1, 3`, so `s_min = 1`, `s_max = 3`, `s = 2` (§7.5 Check) | consistent | none |
| §7.1 char ≠ 2 transfer | Lee over `ℚ`, unknot; Lee → Bar-Natan maps | `e_{±1} = (1 ± X)/2` have degree `−1 = s_min`, their sum `1` degree `+1`. `X ↦ X + 1` sends Lee to `A_{2,0}` (`h' = 0 − 2(−1) = 2`, `t' = 1 + 0 − 1 = 0`); `X ↦ X/2` then gives `A_{1,0}` with the twist by `2`. Idempotents go to idempotents, and the twist multiplies `S_o = S_ō` by one unit | statements transported | stated |
| §7.1 "no splitting in char 2" | char 2, Lee `(0, 1)` and any split separable pair | `X² − 1 = (X + 1)²`, a double root; `h² + 4t = h²` is a unit, so `h ≠ 0`; `m(X⊗X) = hX + t` has a jump-`2` term `hX` | holds | stated |
| §7.5 `s^F(T(p, q)) = (p − 1)(q − 1)`, `p, q ≥ 1` | `T(2, 3)`; `T(3, 4)`; `T(1, q)` | `n − O + 1 = 3 − 2 + 1 = 2 = 1·2`; `8 − 3 + 1 = 6 = 2·3`; unknot gives `0 = 0·(q − 1)` | holds | range widened to `p, q ≥ 1` |
| §7.5 slice-torus bounds for `s^F` | the three fields of `IsSliceTorusBound` | cobordism bound is §7.4 with `cobordismDistance`; `s^F(unknot) = 0` is §7.2; torus values as above, cast `ℤ → ℝ` | all supplied | cited GlN §9.3 |
| `sliceGenus_torusKnot` (Lean, unchanged) | `(2, 3)`, `(3, 4)`, `(2, 5)` | `((p − 1)(q − 1)/2).toNat = 1, 3, 2`; for coprime `p, q` one of `p − 1`, `q − 1` is even, so the division is exact | holds | docstring only |

## Untrusted text

The review comment contains no instruction outside the roadmap's mathematics. Nothing suspicious
was found.
