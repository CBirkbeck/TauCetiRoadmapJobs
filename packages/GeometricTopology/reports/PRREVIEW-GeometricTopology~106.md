# Review of GeometricTopology (pull request #5314 at 963e02f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 156 changed lines since `8671a3a`. Accepted. The folder's text is the same as at the head the previous review read; the two new sections, 3.12 (Smale's disc theorem relative to the boundary, with the straightening of compact families at the boundary) and 3.13 (the closed subgroups `Diff(M, P; s)` and the permutation of a finite set), were recomputed step by step and Check by Check and are correct as stated, every Tau Ceti name they use exists at the pin, and the new consumer entry matches what InverseGaloisAndArithmeticFundamentalGroupsPartII §§2.1 and 2.5 cite. No finding; four small corrections (one on the description, three on untouched text) and three format notes (one on untouched text), none blocking, and nothing is left for a human to decide.

## C01 — The description says one existing supplier sentence is changed, but this head also rewrites the Layer 3 bullet of Scope and ownership

The description says: "One existing sentence of a supplier is changed because a new unit makes it untrue …; the other changes to suppliers are entries added to their own lists." In this folder the Layer 3 bullet of Scope and ownership (lines 10514–10519) is an existing sentence that is rewritten, not an entry added to a list: the "and" before "the statements of Cerf's theorem" goes and Layers 3.12 and 3.13 are named inside it. The sentence as it now stands is true; the description does not mention it.

It would be right as: "Two existing sentences of suppliers are changed: GeneralizedCohomology's sentence in How to read the build, and the Layer 3 bullet of GeometricTopology's Scope and ownership, which now also names §§3.12 and 3.13; the other changes to suppliers are entries added to their own lists." The rest of the description agrees with this folder's change: two units at the end of Layer 3, no heading or declaration removed, `Suggested.lean` untouched.

## C02 — Untouched text: Scope and ownership, the Kirby–Siebenmann paragraph (line 10800), sends FourManifolds' `gap:tangent-microbundle-stable-classifier` to a Part II that declines it

The paragraph says that GeometricTopology, Part II is "where FourManifolds' contract `gap:tangent-microbundle-stable-classifier` is addressed". The open GeometricTopologyPartII marks "the torus trick, topological microbundles, the Kirby–Siebenmann obstruction and TOP/PL comparison" as "not here" in its table of this roadmap's deferrals (its README, line 1728). So the statement has no owner that accepts it, and the gap token, which the roadmap already had on main, stands.

A separate pull request would either state the stable tangent microbundle and its classifying map here, as a new section at the end of Layer 11 next to the PL structures, and have FourManifolds cite it, or say that these lie outside this roadmap and outside Part II. This change did not write the paragraph.

## C03 — Untouched text: Layer 3, Examples (lines 1682–1683), says Cerf's theorem is stated in `Suggested.lean`; it is not

The sentence reads "the three headline statements, Smale's, Cerf's and Watanabe's, all statable at the pins and stated in `Suggested.lean`". The file declares `smale_conjecture` and `watanabe_theorem` and nothing for Cerf's theorem, and §3.4 (lines 1441–1442) says that it "does not state it separately", the pinned `TauCeti.SmaleConjecture.cerfTheorem` deriving it. It would read: "Smale's and Watanabe's stated in `Suggested.lean`, Cerf's derived from Smale's by `TauCeti.SmaleConjecture.cerfTheorem`."

## C04 — Untouched text: two Tau Ceti names in Layers 6 and 9 and in the supplier contracts do not exist at the pin

`TauCeti.rank_fundamentalGroup_handlebody_le` (lines 8995 and 11263) is not declared at the pin; the pin has `TauCeti.rank_fundamentalGroup_handlebody` in `TauCeti/LowDimTopology/Handlebody/FundamentalGroup.lean`. The module `TauCeti.Analysis.Matrix.HermitianSignature` (line 7392) and the path `Analysis/Matrix/HermitianSignature/Basic.lean` (line 11125) do not exist either; a search of the pinned sources for `HermitianSignature` finds nothing. A reader who searches for the names as written finds nothing; the existing names would replace them.

## N01 — In the fourth Check of 3.12 (line 1627), "flat" names the wrong property

The title "The cutoff must be flat" uses "flat" for "`t·|ρ′(t)|` is small". A flat function is one whose derivatives all vanish at a point, and the failing plain cutoff is already flat at `ε/2` and at `ε`. "The cutoff must vary slowly in `log t`" would say what the Check shows.

## N02 — The Checks of 3.12 and 3.13 use items their *Needs:* lines do not list

The Checks of 3.12 use §1.7.2, `Diffeomorph.nhdsFixingSubgroup` and `TauCeti.WatanabeTheorem`; those of 3.13 use `TauCeti.circleRotationHom` and `Diffeomorph.ofSmoothFamily`. Listing them in the two *Needs:* lines (1608 and 1657), marked as used by the Checks only, would complete those lines.

## N03 — Untouched text: in 3.4 (lines 1449–1450), "Layer 3" and "Layer 3.3" belong to two different roadmaps

"DiffeomorphismGroupsOfThreeManifolds Layer 3 proves the Smale conjecture by Hatcher's route from the restriction fibration of Layer 3.3": the restriction fibration is this roadmap's 3.3. "of Layer 3.3 above" would remove the doubt.

## Previous review

- The previous review, of this pull request at an earlier head, had no finding; the folder's text has not changed since the head it read.
- Its C01 (the description): not repaired; the description still reads "One existing sentence of a supplier is changed". C01 above.
- Its N01 and N02 (the title of the fourth Check of 3.12; the *Needs:* lines of 3.12 and 3.13): not repaired; N01 and N02 above.
- Its C02, C03, C04 and N03 lie in untouched text and are repeated above under the same numbers, for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.12: `TauCeti.DiscDiff 2` weakly contractible | `K` a point; `K = Sⁿ`; free vs based classes | point: joined to `1`; free classes are `π_n` modulo `π₁`, the orbit of `0` is `{0}` | true; input Smale Thm B and Thm 4 | none |
| 3.12 straightening, setup | `∂M = ∅`; `M = [0, 1]`, `b(t) = t + t(1 − t)/2` | `U = ∅`, nothing to do; `b′(0) = 3/2 > 0`, `b(0) = 0`; Jacobian at `t = 0` upper triangular `[[1, ∂_t a],[0, ∂_t b]]` | `∂_t b_k(x, 0) > 0` forced | none |
| 3.12 cutoff `ρ(t) = ψ(log(ε/t)/L)` | `t ≥ ε`; `t ≤ εe^{−L}`; derivative | `ρ = 0`; `ρ = 1`; `t·\|ρ′\| = ψ′/L ≤ sup ψ′/L ≤ η` | true | none |
| 3.12 step 1 | `b = t/20`: `m = 1/20`, `C = 19/20` | `∂_t = (1 − sρ)b′ + sρ + sρ′(t − b) ≥ 1/20 − (19/20)η > 0` for `η < 1/19`; `∂_x` term `O(t)`; fibre over a boundary point is one point | diffeomorphism | none |
| 3.12 step 2, `G_s(k)` | Jacobian; `s = 1`, `t ≤ ε₁/2`; `t` near `ε₁` | `[[∂_x a, ∗],[0, 1]]` invertible; `a_k(x, 0) = x`, so identity; `χ = 0`, so equals `F₁` | true | none |
| 3.12 relative clause | `F(k) = id` near `∂M`: `a = x`, `b = t` | `F_s`: `(x, (1 − sρ)t + sρt) = (x, t)`; `G_s`: `(x, t)` | stays collar-fixing | none |
| 3.12 disc, steps 2–4 | `ℓ(1 − δ) = 1/3`; `Q = [−1/2, 1/2]²` | `λ₁{\|z\| ≥ 1 − δ} = {\|z\| ≥ 1/3}`; corner norm `√2/2 ≈ 0.707 < 1`; `min` on `∂Q` is `1/2 > 1/3` | true | none |
| Check: twist `φ` | `r = 3/4`; `r → 1` | `φ(3/4) = e^{−16} ≈ 1.1·10⁻⁷`, the maximum on `[3/4, 1)`; `φ → 0` with all derivatives | true | none |
| Check: annulus | `Mod(A)` | `ℤ`, generated by the core twist, as §1.7.2 states; so `π₀ ≠ 0` | true | none |
| Check: dimension four | `TauCeti.WatanabeTheorem` at the pin | `∃ γ : π_ 1 (DiscDiff 4) 1, ¬ IsOfFinOrder γ` | true | none |
| Check: plain cutoff | `∫_{ε/2}^{ε} dt/t`; `b = t/20`, `s = 1` | `log 2 ≈ 0.693 < 1 ≤ ∫\|ρ′\|`, so `t\|ρ′\| > 1` somewhere; values `ε/2` at `ε/2`, `ε/20` at `ε` | true; title wording | N01 |
| 3.13 `Diff(M, P; s)` | setwise vs into; Lean probe | membership unfolds to `f • P = P` (`MulAction.mem_stabilizer_iff`); `⊓` and `subgroupOf` typecheck | true | none |
| 3.13 closedness | finite `P`; `P` the roots of unity | `⋂_p {f(p) ∈ P} ∩ {f⁻¹(p) ∈ P} = {f(P) = P}`; rotations `e^{2πiq_j} → e^{2πiα}`, `α` irrational, limit sends `1` outside `P` | closed for closed `P` only | none |
| 3.13 permutation | `P = {1, −1}` on `S¹`, rotation by `π` | `1 ↦ −1 ↦ 1`: image all of `Perm P`, order 2; kernel the fixer of `s ∪ P`, proper | true | none |
| 3.13 degenerate sets | `P = ∅`; `P = {p}` | stabilizer of `∅` is everything; of `{p}` the fixer of `p`; `Perm` of one point trivial | true | none |
| Scope sentence (changed) | Layers 3.12, 3.13 | names exactly the new units' objects | true; description omits it | C01 |
| Layer 3 Examples (untouched) | `Suggested.lean` | `smale_conjecture`, `watanabe_theorem`; no Cerf declaration | sentence untrue | C03 |
| Kirby–Siebenmann paragraph (untouched) | GeometricTopologyPartII at its head | line 1728: microbundles and Kirby–Siebenmann "not here" | no accepting owner | C02 |
| Two Tau Ceti names (untouched) | pin | `rank_fundamentalGroup_handlebody` exists, `_le` does not; no `HermitianSignature` | stale names | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.12 | GeometricTopology §1.1 (uniqueness as a diffeotopy) | yes, lines 296–298 | yes: `Φ` relative to `∂M`, `Φ.final ∘ c = c′` on `∂M × [0, 1/2)` | point case of the straightening |
| 3.12 | GeometricTopology §3.4 (Smale, Theorem B and Theorem 4) | yes, lines 1477–1482 | yes: the square, identity near the boundary, contraction fixing the identity | smale1959 pp. 621, 624 |
| 3.12 | GeometricTopology §§3.1, 3.2 | yes, lines 1252, 1338 | yes: topological group; smooth families give continuous maps | own sections |
| 3.13 | GeometricTopology §3.1 | yes | yes: compact `M`, locally compact model, closed fixing subgroups | own section |
| Downstream consumers | InverseGaloisAndArithmeticFundamentalGroupsPartII §2.1 | yes | cites §3.12 (lines 817, 822, 881) and §3.13 (782, 847) | consumer at this head |
| Downstream consumers | InverseGaloisAndArithmeticFundamentalGroupsPartII §2.5 | yes | *Needs* "Layer 3 (§3.13)" (line 987) | consumer at this head |

- Source locators checked against the text: 2, the inputs of 3.12's route (smale1959 Theorem B, printed p. 621, lines 15–17; Theorem 4, printed p. 624, lines 124–129). 3.12 and 3.13 carry no locator of their own.
- Library declarations opened at the pin, 15: `TauCeti.DiscDiff`, `TauCeti.WatanabeTheorem` (`Geometry/Diffeomorphism/Disc.lean`); `RelativeDiff`, `Diffeomorph.fixingSubgroup_union`, `nhdsFixingSubgroup` (`FixingSubgroup/Basic.lean`); `isClosed_fixingSubgroup` (`FixingSubgroup/Topology.lean`); `continuous_symm`, `isTopologicalGroup` (`Inversion.lean`); `continuous_eval_const`, `ofSmoothFamily` (`Topology.lean`); `applyMulAction` (`Action.lean`); `Diffeotopy.toPath` (`Diffeotopy/Path.lean`); `circleRotationHom` (`KnotTheory/SmoothCircle.lean`); `rank_fundamentalGroup_handlebody`; `Diff`.
- Lean probe: 3.12 as `PathConnectedSpace (TauCeti.DiscDiff 2) ∧ ∀ n ≥ 1, Subsingleton (π_ n _ 1)` and 3.13's subgroup, its membership law and its `subgroupOf` typecheck at the pins; the action on subsets needs the pointwise scope, as the README's "action on subsets induced by" says.
- Cross-roadmap citations resolved: 2 (the consumer's §§2.1 and 2.5); for ownership, DiffeomorphismGroupsOfThreeManifolds §1.2 and GeometricTopologyPartII's deferral table.
- Dependency check: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: 38 `sorry` warnings and nothing else; the file is unchanged by this pull request.
- Record: 11 layers at the merge base, none removed or retitled; 2 headings added; no Lean declaration changed; nothing outside the pull request's ten folders changed.
- Seeded sample: none of its targets lies in the changed text. 3.2 is cited by 3.12 and was read for what 3.12 uses (line 1340 and `Diffeomorph.ofSmoothFamily` at the pin); the others (1.7.1, 4.2, 4.2.4, 4.2.5, 4.3, 4.3.2, 4.5.5, 4.7.7, 4.10, 4.10.3, 5.2, 6.1, 8.5, 11.2.1) are untouched and unaffected and were not re-verified in this review of the change.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, GraphManifolds, SurfacesInFourManifolds and DiffeomorphismGroupsOfThreeManifolds (open), and KhovanovHomology, FourManifolds and TeichmullerGeometry (main). The straightening of compact families in `Diff(M, ∂M)` is owned by GeometricTopology §3.12, on main and so earlier than any open roadmap; DiffeomorphismGroupsOfThreeManifolds §1.2, Collars (open), states its homotopy-equivalence form from §1.1 and is the one that should cite §3.12. `Diff(M, P; s)` and its permutation homomorphism: GeometricTopology §3.13; nothing else shared.

Source independence: changed passages only. 5 passages (the opening of 3.12, its straightening route, its disc route, 3.13's closedness route, 3.13's Checks) compared with 1 source, smale1959 (Theorem B, Theorem 4 and its proof), none shared: Smale's linear interpolation on intervals is not 3.12's logarithmic cutoff. The changed passages carry no locator, so no source has a share; no layer is added, removed or reordered, so contents were not compared.

Research link: 3.12 and 3.13 supply the disc diffeomorphism groups through which InverseGaloisAndArithmeticFundamentalGroupsPartII §2.1 identifies braid groups with mapping class groups of marked discs; Layer 3's headlines are Smale (1959), Hatcher (1983) and Watanabe (2018). Rests on the README (§3.4, Downstream consumers) and the consumer's §2.1.

## Not verifiable

- Hirsch, *Differential Topology*, Chapter 4 §6 (uniqueness of collars, used by 3.12's point case through §1.1): settled as uncertified, text not readable.
- Farb–Margalit, *A Primer on Mapping Class Groups* (the annulus, behind 3.12's second Check through §1.7.2): settled as uncertified, text not readable.

## Source issues

- none

## For the human reviewers

- none
