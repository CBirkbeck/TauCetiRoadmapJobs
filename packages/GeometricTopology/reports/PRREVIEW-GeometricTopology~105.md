# Review of GeometricTopology (pull request #5314 at 1b86216)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 156 changed lines since `8671a3a`. Accepted. The two new sections are correct as stated, with every step and Check recomputed: 3.12 (Smale's disc theorem relative to the boundary, with the straightening of compact families at the boundary) and 3.13 (the closed subgroups `Diff(M, P; s)` and the permutation of a finite set). Every Tau Ceti name they use exists at the pin, and the new consumer entry matches what InverseGaloisAndArithmeticFundamentalGroupsPartII §§2.1 and 2.5 cite. The open DiffeomorphismGroupsOfThreeManifolds also states the straightening, in its homotopy-equivalence form (§1.2, Collars). GeometricTopology is on main, so that roadmap is the one that should cite 3.12, and nothing is asked here. Remarks: one small correction to the description and two format notes on the new text. Three small corrections and one format note concern untouched text and belong in a later pull request. None blocks, and nothing is left for a human to decide.

## C01 — The description says one existing supplier sentence is changed, but this head also rewrites the Layer 3 bullet of Scope and ownership

The description says: "One existing sentence of a supplier is changed because a new unit makes it untrue …; the other changes to suppliers are entries added to their own lists." In this folder the Layer 3 bullet of Scope and ownership (lines 10514–10519) is an existing sentence. It is rewritten, not extended by an entry: the "and" before "the statements of Cerf's theorem" is removed and Layers 3.12 and 3.13 are added inside it. Scope and ownership is not one of the supplier's lists of suppliers, consumers, references or dependencies. The sentence as it now stands is true.

The description would be right as: "Two existing sentences of suppliers are changed: GeneralizedCohomology's sentence in How to read the build, and the Layer 3 bullet of GeometricTopology's Scope and ownership, which now also names §§3.12 and 3.13; the other changes to suppliers are entries added to their own lists." The rest of the description agrees with this folder's change. The two new units sit at the end of Layer 3, and no heading or declaration is removed. The ids 3.5–3.11 that were skipped occur in this README only inside source locators (Hirsch, Chapter 9, Theorems 3.5–3.11, and others).

## C02 — Untouched text: Scope and ownership, the Kirby–Siebenmann paragraph (lines 10790–10800), sends FourManifolds' `gap:tangent-microbundle-stable-classifier` to a Part II that declines it

The paragraph says that Part II "builds the stable tangent microbundle, `BTOP` and `BPL` and owns the Kirby–Siebenmann theorem, and that is where FourManifolds' contract `gap:tangent-microbundle-stable-classifier` is addressed". The open GeometricTopologyPartII disagrees. Its table of GeometricTopology's deferrals (its README, line 1728) marks "the torus trick, topological microbundles, the Kirby–Siebenmann obstruction and TOP/PL comparison" as "not here". So the gap token stands in this README, and its statement has no owner that accepts it.

A separate pull request would either state the stable tangent microbundle and its classifying map here, as a new section at the end of Layer 11 next to the PL structures, and have FourManifolds cite it, or say that these lie outside this roadmap and outside Part II and are planned as a roadmap of their own. This change did not write that paragraph, and the remark does not block.

## C03 — Untouched text: Layer 3, Examples (line 1683), says Cerf's theorem is stated in `Suggested.lean`; it is not

The sentence reads "the three headline statements, Smale's, Cerf's and Watanabe's, all statable at the pins and stated in `Suggested.lean`". `Suggested.lean` declares `smale_conjecture` and `watanabe_theorem` and nothing for Cerf's theorem. §3.4 (lines 1440–1442) and the module docstring say that Cerf's theorem is not stated separately, because the pinned `TauCeti.SmaleConjecture.cerfTheorem` derives it. It would read: "Smale's and Watanabe's stated in `Suggested.lean`, Cerf's derived from Smale's by `TauCeti.SmaleConjecture.cerfTheorem`."

## C04 — Untouched text: two Tau Ceti names in Layers 6 and 9 and in the supplier contracts do not exist at the pin

`TauCeti.rank_fundamentalGroup_handlebody_le` (lines 8995 and 11263) is not declared at the pin. The pin has `TauCeti.rank_fundamentalGroup_handlebody`, which states that the rank equals `g`, in `TauCeti/LowDimTopology/Handlebody/FundamentalGroup.lean`. The module `TauCeti.Analysis.Matrix.HermitianSignature` (line 7392) and the path `Analysis/Matrix/HermitianSignature/Basic.lean` (line 11125) do not exist either. The signature files are in `TauCeti/Analysis/Matrix/Hermitian/Signature/`, with the module `TauCeti.Analysis.Matrix.Hermitian.Signature.Basic`. A reader who searches for the names as written finds nothing; the existing names would replace them.

## N01 — In the fourth Check of 3.12 (line 1627), "flat" names the wrong property

The title "The cutoff must be flat" uses "flat" for "`t·|ρ′(t)|` is small". A flat function is one whose derivatives all vanish, and the failing plain cutoff is already flat at `ε/2` and `ε`. A title such as "The cutoff must vary slowly in `log t`" would say what the Check shows.

## N02 — The Checks of 3.12 and 3.13 use items that their *Needs:* lines do not list

The Checks of 3.12 use §1.7.2, `Diffeomorph.nhdsFixingSubgroup` and `TauCeti.WatanabeTheorem`. Those of 3.13 use `TauCeti.circleRotationHom` and `Diffeomorph.ofSmoothFamily`. Listing them in the two *Needs:* lines, marked as used by the Checks only, would complete those lines.

## N03 — Untouched text: in 3.4 (lines 1449–1450), "Layer 3" and "Layer 3.3" belong to two different roadmaps

The sentence says "DiffeomorphismGroupsOfThreeManifolds Layer 3 proves the Smale conjecture by Hatcher's route from the restriction fibration of Layer 3.3". The restriction fibration is this roadmap's 3.3; that roadmap's §3.3 is something else. "of Layer 3.3 above" would remove the doubt. Carried over from the previous review.

## Previous review

- The previous review, of an earlier revision in another pull request, had no finding.
- Its C01 concerned that pull request's description and does not apply here.
- Its N01, on 3.4 lines 1449–1450, is not repaired. It lies in untouched text and is N03 above.
- Its question on 9.1.3 item 2 concerns untouched text and is not asked again here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.12: `TauCeti.DiscDiff 2` weakly contractible | `π₀`; `π_n`, `n = 1, 2`; based vs free classes | point: joined to `1`; `Sⁿ`: freely null-homotopic, and the `π₁`-orbit of `0` is `{0}`, so based-trivial | true; input Smale Thm B, Thm 4 (smale1959 l.15–17, 124–129) | none |
| 3.12 straightening, setup | `∂M = ∅`; `M = [0, 1]`, `b_k(t) = t + kt(1 − t)/2` | `∂M = ∅`: `U = ∅`, nothing to do; `∂_t b_k(0) = 1 + k/2 > 0`; Jacobian at `t = 0` `[[1, ∂_t a],[0, ∂_t b]]` | `∂_t b_k(x, 0) > 0` holds | none |
| 3.12 cutoff `ρ(t) = ψ(log(ε/t)/L)` | `t ≥ ε`, `t ≤ εe^{−L}`, `ρ′` | `ρ = 0` for `t ≥ ε`, `ρ = 1` for `t ≤ ε₁`; `t·\|ρ′\| = ψ′/L ≤ sup ψ′/L ≤ η` | true | none |
| 3.12 step 1, `∂_t` of `(1 − sρ)b + sρt` | symbolic; `b = t/20`: `m = 1/20`, `C = 19/20` | `(1 − sρ)b′ + sρ + sρ′(t − b) ≥ min(m, 1) − Cη > 0` for `η < 1/19`; then `L ≥ 19`, `ε₁ = εe^{−19} < ε/20` | true; one sheet: the fibre over a boundary point is that point | none |
| 3.12 step 2, `G_s(k)` | Jacobian `[[∂_x a, ∂_t a],[0, 1]]`; `τ = (1 − sχ)t` | invertible iff `∂_x a` is (inherited from `F₁`); `τ ≤ t ≤ ε₁`; `G₁ = id` for `t ≤ ε₁/2` | true | none |
| 3.12 relative clause (used by consumer §2.1) | `F(k) = id` for `t < δ`: `a = x`, `b = t` | `F_s: (x, (1 − sρ)t + sρt) = (x, t)`; `G_s: (a(x, τ), t) = (x, t)` | stays collar-fixing | none |
| 3.12 disc, steps 2–4 | `ℓ(1 − δ) = 1/3`; square `Q`; `∂Q` | `λ₁` carries `{1 − δ ≤ \|z\|}` onto `{1/3 ≤ \|z\|}`; corner norm `√2/2 ≈ 0.707 < 1`; `min_{∂Q} \|z\| = 1/2 > 1/3` | true; extension by `1` is continuous (`C^m` distance equals that on `Q`) | none |
| Check: twist `φ` | `r = 3/4`; `r → 1` | `φ(3/4) = e^{−16} ≈ 1.1·10⁻⁷`; `0 < φ ≤ e^{−16} < 2π` on `[3/4, 1)`; `φ(1) = 0`, flat | true | none |
| Check: annulus | `Tⁿ`; lift of the radial arc | endpoint invariant `n`, so `π₀ = ℤ`, as §1.7.2 states | true | none |
| Check: dimension four | Watanabe Thm 1.1 via §3.4 | `A₂ ≅ ℚ`, so `π₁(DiscDiff 4) ⊗ ℚ ≠ 0` | true | none |
| Check: plain cutoff | `∫_{ε/2}^{ε} dt/t`; `b = t/20`, `s = 1` | `log 2 ≈ 0.693 < 1`, so `t·\|ρ′\| > 1` somewhere; `B(ε/2) = ε/2 > B(ε) = ε/20` | true; title wording | N01 |
| 3.13 `Diff(M, P; s)` | setwise vs into; Lean probe | `stabilizer P = {f \| f '' P = P}` (`MulAction.mem_stabilizer_iff` elaborated); `⊓` with `fixingSubgroup s`; `subgroupOf` typechecks | true | none |
| 3.13 closedness | finite `P`; `P = μ_∞ ⊂ S¹` | `⋂{f(p) ∈ P} ∩ ⋂{f⁻¹(p) ∈ P} = {f(P) = P}`; injective on finite means onto; `e^{2πiq_j} → e^{2πiα} ∉ stab(μ_∞)` | closed iff argument holds; non-closed `P` fails | none |
| 3.13 permutation | `P = {1, −1}` on `S¹`, rotation by `π` | `1 ↦ −1`, `−1 ↦ 1`: image `Perm P ≅ ℤ/2`; kernel `= fix(s ∪ P)` (`fixingSubgroup_union`) | true; kernel proper | none |
| 3.13 degenerate sets | `P = ∅`, `P = {p}` | stab `∅` = all, giving `RelativeDiff s`; stab `{p}` = fix `p`, giving fix `(s ∪ {p})`; `Perm` of one point trivial | true | none |
| Downstream consumers entry | consumer §§2.1, 2.5 at this head | §2.1 cites §3.12 (lines 817, 822, 847, 881) and §3.13 (782, 847); §2.5 *Needs* §3.13 (987) | true | none |
| Scope sentence (changed) | layers 3.12, 3.13 | lists exactly the new units' objects | true; description omits the change | C01 |
| Layer 3 Examples (untouched) | `Suggested.lean` | no Cerf declaration; §3.4 lines 1440–1442 say it is not stated separately | false sentence | C03 |
| Kirby–Siebenmann paragraph (untouched) | GeometricTopologyPartII head | its line 1728: microbundles and KS "not here" | no accepting owner | C02 |
| Two Tau Ceti names (untouched) | pin | `rank_fundamentalGroup_handlebody` exists, `_le` does not; module `Hermitian.Signature.Basic` | stale names | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.12 | GeometricTopology §1.1 (uniqueness as a diffeotopy) | yes, line 296 | yes: `Φ` rel `∂M`, `Φ.final ∘ c = c′` on `∂M × [0, 1/2)` | point case of the straightening |
| 3.12 | GeometricTopology §3.4 (Smale, Thm B and Thm 4) | yes, lines 1477–1485 | yes: square, identity near boundary, contraction fixing `e` | smale1959 pp. 621, 624 |
| 3.12 | GeometricTopology §§3.1, 3.2 | yes | yes: topological group, `ofSmoothFamily` | own sections |
| 3.13 | GeometricTopology §3.1 | yes | yes: compact, locally compact model, closed fixing subgroups | own section |
| Downstream consumers | InverseGaloisAndArithmeticFundamentalGroupsPartII §2.1 | yes, line 772 | uses §3.12 for `π₀`, `π₁` and §3.13 for `Diff(D, P; ∂D)` | consumer, on main |
| Downstream consumers | InverseGaloisAndArithmeticFundamentalGroupsPartII §2.5 | yes, line 971 | *Needs* "Layer 3 (§3.13)" | consumer, on main |

- Source locators checked against the text: 2 (smale1959 Theorem B, printed p. 621, lines 15–17; Theorem 4, p. 624, lines 124–129), the inputs of 3.12's route. 3.12 and 3.13 carry no locator of their own.
- Library declarations opened at the pin, 15:
  - `Geometry/Diffeomorphism/Disc.lean`: `TauCeti.DiscDiff`, `TauCeti.WatanabeTheorem`.
  - `FixingSubgroup/Basic.lean`: `RelativeDiff`, `Diffeomorph.fixingSubgroup`, `fixingSubgroup_union`, `nhdsFixingSubgroup`.
  - `FixingSubgroup/Topology.lean`: `isClosed_fixingSubgroup`.
  - `Inversion.lean`: `continuous_symm`, `isTopologicalGroup`.
  - `Topology.lean`: `continuous_eval_const`, `ofSmoothFamily`.
  - `Evaluation.lean`: `continuousEval_weakWhitney`.
  - `Action.lean`: `applyMulAction`.
  - `Diffeotopy/Path.lean`: `Diffeotopy.toPath`.
  - `KnotTheory/SmoothCircle.lean`: `circleRotationHom`.
- Lean probe: 3.12 stated as `PathConnectedSpace (TauCeti.DiscDiff 2) ∧ ∀ n ≥ 1, Subsingleton (π_ n _ 1)`, and 3.13's subgroup and image law, both elaborate at the pins.
- Cross-roadmap citations resolved: 2 in the consumer; DiffeomorphismGroupsOfThreeManifolds §1.2, CerfTheory §5.2, TeichmullerGeometry §0.2 and GeometricTopologyPartII's deferral table, for ownership.
- Dependency check: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: 38 `sorry` warnings and nothing else. The file is unchanged by this pull request.
- Record: 11 layers at the merge base, none removed or retitled; 2 headings added; no Lean declaration changed; nothing outside the pull request's folders changed.
- Seeded sample: of its targets only 3.12 lies in the changed text and is checked above. The others (4.2.5, 4.4.7, 4.7.2, 4.7.4, 4.7.8, 4.10.5, 4.11, 4.11.3, 4.15, 5.3, 5.4.1, 6.2.1, 11.1, 11.2.1) are untouched and not re-verified in this review of the change.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, GraphManifolds, SurfacesInFourManifolds and DiffeomorphismGroupsOfThreeManifolds (open), and KhovanovHomology, FourManifolds, TeichmullerGeometry, CerfTheory, SurfaceGroupCharacterVarieties and MappingClassGroupsAndCanonicalRepresentations (main).
- The straightening of compact families in `Diff(M, ∂M)` is owned by GeometricTopology §3.12, on main and so earlier than any open roadmap. DiffeomorphismGroupsOfThreeManifolds §1.2, Collars (open), states its homotopy-equivalence form and should cite §3.12.
- CerfTheory §5.2's boundary straightening is the point case for `D³`, by the same route.
- `Diff(M, P; s)` and its permutation homomorphism: GeometricTopology §3.13. SurfaceGroupCharacterVarieties §2.3 and SurfaceBundlesAndMappingClassGroupsOfSpheres §1.1 work at the level of mapping classes of homeomorphisms, a different object.
- KhovanovHomology 7.2's collar straightening concerns embedded cobordisms, also a different object.

Source independence: changed passages only. 5 passages (the opening of 3.12, its straightening route, its disc route, 3.13's closedness route and 3.13's Checks) were compared with 1 source, smale1959 (Theorem 4 and its proof, pp. 621–624), and none is shared: Smale's straight-line homotopy `f(t)v + t(1 − v)` on intervals is not 3.12's logarithmic cutoff. The changed passages carry no locator, so no source has a share. No layer is added, removed or reordered, so the contents were not compared.

Research link: 3.12 and 3.13 supply the disc diffeomorphism groups through which InverseGaloisAndArithmeticFundamentalGroupsPartII §2.1 identifies the braid group with the mapping class group of the marked disc, for Ellenberg–Venkatesh–Westerland (2016) homological stability of Hurwitz spaces. The roadmap's headlines include Hatcher (1983), Watanabe (2018), Agol (2013) and Manolescu (2016). This line rests on the README and the consumer §2.1 (EVW16 §2.1).

## Not verifiable

- Hirsch, *Differential Topology*, Chapter 4 §6 (uniqueness of collars, used by 3.12's point case through §1.1): settled as uncertified, not readable.
- Farb–Margalit, Proposition 2.4 (the annulus, behind 3.12's second Check through §1.7.2): settled as uncertified, not readable.

## Source issues

- none

## For the human reviewers

- none
