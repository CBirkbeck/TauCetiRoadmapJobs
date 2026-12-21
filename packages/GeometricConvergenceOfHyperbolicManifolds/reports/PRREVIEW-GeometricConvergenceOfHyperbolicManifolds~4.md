# Review of GeometricConvergenceOfHyperbolicManifolds (pull request #7235 at 2f9b270)
**Verdict:** needs changes

**Summary.** Changes are needed: this head is the one the previous review read, so its six findings all stand, and each was checked again here. The mathematics first: the Lean form of Jørgensen's compactness theorem is false because its volume bound may be `⊤`, and two worked examples state wrong values (the collapsed limit of §3.2 and the limit set of the circle group); then two definitions with `sorry` in their bodies, GeometricTopology cited for forms it does not state, and two objects with a second owner. There are also nine small corrections and three format notes, none blocking, and nothing is left for a human to decide.

Earlier findings at this head: R01 not repaired (`{V : ℝ≥0∞}` at `Suggested.lean` line 438, no finiteness hypothesis); R02 not repaired (README lines 85, 229–230, 414–415 unchanged); R03 not repaired (lines 85–88 and 332–338 of `Suggested.lean`); R04 not repaired (README lines 199, 852, 1061, 1066); R05 not repaired (no mention of RandomClosedSetsAndBooleanModels anywhere in the folder); R06 not repaired (README lines 254–258, `isClosedEmbedding_eval`).

## R01 (P1) — `exists_tendsto_covolume` is false because its bound `V : ℝ≥0∞` may be `⊤`

The group form of Jørgensen's theorem (§6.2; `Suggested.lean` line 438) takes `{V : ℝ≥0∞}` and `hV : ∀ n, covolume … ≤ V`. With `V = ⊤` the hypothesis says nothing, and the theorem then asserts that every sequence of torsion-free cofinite groups with a thick base point subconverges to a cofinite group. The term `exists_tendsto_covolume (V := ⊤) hε htf hcof (fun _ => le_top) hthick` elaborates against the file.

A counterexample: let `Γ₀` be the figure-eight knot group, `ε = min_{γ ≠ 1} d(o, γo) > 0`, and `Γ_n = ker(Γ₀ → H₁(Γ₀) = ℤ → ℤ/n)`. Each `Γ_n` is torsion free of covolume `n · 2.0298…` and satisfies `hthick`. The fibre group `F = ker(Γ₀ → ℤ)` lies in every `Γ_n`; a convergent sequence `γ_{n_j} ∈ Γ_{n_j}` is eventually constant because `Γ₀` is discrete, and its value has image divisible by every large `n_j`, hence `0`. So `Γ_n → F`, of infinite index in `Γ₀` and infinite covolume, and `IsCofinite Γ` fails for the only possible limit. The README asks for a real bound `vol(M_n) ≤ V`.

The smallest change: add `(hV' : V ≠ ⊤)`, or take `V : ℝ≥0`.

## R02 (P2) — Two worked examples state wrong values

*The Check "Collapse" of §3.2 (lines 414–415)* says the groups `⟨z ↦ z + 1/n⟩` give quotients converging to "the half-line of §3.1's Check, a pointed limit that is no hyperbolic manifold". By §1.3's own Check these groups converge to the real translations, and for that group

    inf_b cosh d((x + iy, t), (x′ + b + iy′, t′)) = 1 + ((y − y′)² + (t − t′)²) / (2 t t′),

the metric of `ℍ²` in the coordinates `(y, t)`. The limit is `ℍ²`, a hyperbolic 2-manifold; the space of §3.1's Check, `(0, ∞)` with `|log(t/s)|`, is the quotient by all complex translations and is a line. Replace the sentence by: the quotients converge to `ℍ³/ℝ ≅ ℍ²`, which is not a 3-manifold.

*The circle group (Conventions line 85; §1.3 Check lines 229–230)* is said to have limit set "all of `Ĉ`". With the limit set used here, the points that are accumulation points of some orbit in `Ĉ` (the definition `Suggested.lean` copies), the orbits of the rotations about the axis over `0` are the circles `|z| = r` and the two fixed points, and neither `0` nor `∞` is an accumulation point of any of them. So `Λ = Ĉ ∖ {0, ∞}`. The point being made (more than two points, so not elementary in that sense) survives: replace "all of `Ĉ`" by "`Ĉ ∖ {0, ∞}`" in both places.

## R03 (P2) — `traceSq` and the metric instance on `KleinianQuotient` have `sorry` in their bodies

`traceSq` (line 85) discharges well-definedness by `sorry`, and the instance `MetricSpace (KleinianQuotient Γ)` (lines 332–338) leaves the well-definedness of `dist` and all four axioms as `sorry`. Every later statement about traces, purely hyperbolic elements, `σ` and pointed convergence of quotients unfolds one of the two, and the module docstring's "every definition has a real body" does not hold of them.

Both obligations are already proved elsewhere. GeometricallyFiniteKleinianGroups' `Suggested.lean`, at the head of #7236, proves the one for `traceSq` in a few lines (`Matrix.SpecialLinearGroup.mem_center_iff`, then `linear_combination`): copy that proof with the definition. The pinned Tau Ceti has `MulAction.orbitRel.Quotient.instPseudoMetricSpace` (`TauCeti/Topology/MetricSpace/Orbit/Quotient.lean`), the infimum pseudometric on the orbit space of an isometric action, with `dist_mk_mk_eq_zero_iff` giving definiteness at a closed orbit; the Möbius action carries `IsIsometricSMul PSL(2, ℂ) (UpperHalfSpace ℂ)`. Build `KleinianQuotient` on that pseudometric and state definiteness, from closed orbits of a closed subgroup acting properly, as a theorem.

## R04 (P2) — GeometricTopology §§7.3 and 1.1 are cited for statements they do not make

§1.3 item 0 consumes the Margulis lemma "from GeometricTopology §7.3 in the form" of Thurston's Lemma 5.10.1 (`Δ⁰_ε(x)` abelian, `Δ_ε(x)` virtually abelian), and §6.1 consumes the thick–thin decomposition from the same section in the form "thick part compact, finitely many thin components, each a cusp or a Margulis tube". GeometricTopology §7.3 on main says "Prove the Margulis lemma for `ℍⁿ` and the thick–thin decomposition", and what it states is that a finite-volume manifold is the interior of a compact manifold with cusp ends: neither quoted form, and no Margulis tube. The README says so itself at line 1066 ("GeometricTopology §7.3 does not yet pin which form it proves; these are the forms this roadmap needs"), which is a supplier gap in other words. An implementer of §§1.3, 3.4, 6.1 and 6.2 would wait on a statement no roadmap makes.

Separately, §5.3's needs line and the supplier contracts (line 1061) cite GeometricTopology §1.1 for doubles; §1.1 is "Smooth collars", and the double `M ∪_id M` is in §1.3.

The smallest change: add the Lemma 5.10.1 form as a new section at the end of GeometricTopology Layer 7 in this pull request and cite it from §§1.3 and 6.1; prove the finite-volume statement inside §6.1 (Thurston's Proposition 5.11.1 is a short packing argument from the first bullet there); delete the sentence at line 1066; cite GeometricTopology §§1.1 and 1.3 in §5.3.

## R05 (P2) — Layer 1 restates the Fell topology that RandomClosedSetsAndBooleanModels owns, and shares the space of closed subgroups with LatticesInLieGroups

RandomClosedSetsAndBooleanModels, on main, states in its §1.1 the Fell topology `fellTopology` on `Closeds E`, the Kuratowski criterion `tendsto_fell_iff` for locally compact `E`, and `compactSpace_t2Space_secondCountable_fell`. §1.1 here (lines 134–150) states the same topology, compactness, Hausdorffness, second countability and criterion, and `Suggested.lean` declares them again (`ChabautySpace`, `compactSpace_chabautySpace`, `t2Space_chabautySpace`, `tendsto_chabauty_iff`); no needs line or supplier contract names that roadmap, and the Scope claims "the Chabauty topology on closed sets and closed subgroups and its compactness".

The open roadmap LatticesInLieGroups (#7217) already cites RandomClosedSetsAndBooleanModels §1.1 and states the rest: in its §2.1 compactness for every `X`, Hausdorffness for locally compact `X` and the embedding `F ↦ F ∪ {∞}` into the Vietoris hyperspace of `OnePoint X`; in its §2.2 the Chabauty topology on Mathlib's `ClosedSubgroup G` (`Mathlib/Topology/Algebra/Group/ClosedSubgroup.lean`, the type `ClosedSubgroups` defines again here), compact Hausdorff with continuous conjugation; in its §2.3 lower semicontinuity of Haar covolume on uniformly discrete families, the general form of §3.5.

The smallest change: cite RandomClosedSetsAndBooleanModels §1.1 for the topology, its compactness and the criterion and drop those restatements (a marked local copy of the definition may stay if a statement needs it); use Mathlib's `ClosedSubgroup`; and settle with LatticesInLieGroups which of the two open roadmaps states the remaining items of §§1.1–1.2, the other citing it.

## R06 (P2) — The topology on `Hom(G, PSL(2, ℂ))` and its closed embedding into `PSL(2, ℂ)^S` have two owners

§2.1 (lines 254–258) proves that for `G` generated by a finite tuple `S`, restriction to `S` is a homeomorphism onto a closed subset of `PSL(2, ℂ)^S`; `Suggested.lean` has it as `isClosedEmbedding_eval`, and the Scope (line 993) claims "the topology on `Hom(G, PSL(2, ℂ))`". GeometricallyFiniteKleinianGroups (#7236, a supplier of this roadmap) proves the same theorem by the same route in its §9.3, and its Scope says that it "states the topology of pointwise convergence it uses on representation spaces (Conventions and §9.3)".

The smallest change: cite GeometricallyFiniteKleinianGroups §9.3 in §2.1 and on its needs line and drop the restatement and `isClosedEmbedding_eval`. If §2.1 should not stand behind that section's other needs (its §§3.4, 4.3, 5.1), the two roadmaps agree instead that one of them states the theorem in a section of its own.

## C01 — Two roadmaps are described as consumers of material they do not use

The Summary (lines 51–53) names GeometricallyFiniteKleinianGroups as a main consumer of "algebraic and geometric limits", Layer 2's Dependencies (line 364) says "Layer 2 supplies GeometricallyFiniteKleinianGroups' stability theory (through §§2.1–2.2)", and the description lists it under "Its consumers". At its head that roadmap is a supplier here, and its Scope says of this roadmap's limits and Jørgensen–Chuckrow: "none of which this roadmap uses". PositivityOfUniversalPairings cites only §§5.2 and 5.3, not "the geometric limits of orbifold fillings" (Summary) nor "volumes under filling" (description).

Take the consumer sentences from `## Downstream consumers`, in the README and in the description. The description's prose also names five suppliers; HomogeneousDynamicsOnHyperbolicManifolds, BallQuotientsAndComplexHyperbolicLattices, RiemannianGeometry and CoarseGeometryOfGroupsDictionary are missing from it.

## C02 — `Suggested.lean` is stated against KleinianGroups' `Suggested.lean`, not the Tau Ceti carriers that exist at the pin

The file imports `TauCetiRoadmap.KleinianGroups.Suggested` and `TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.Suggested`; an acceptance test imports the libraries, not another roadmap's module. The pinned Tau Ceti has `TauCeti.UpperHalfSpace.basePoint` (which `basePoint` defines again), `Subgroup.IsCofiniteKleinian` and the torsion-free Kleinian predicate (`Hyperbolic/Kleinian/`), and the Möbius action on `UpperHalfSpace ℂ`. GeometricallyFiniteKleinianGroups states `translationLength` over that action, so the copy here is a different function, as the docstring at lines 75–77 admits, and its `limitSet` is an inline definition there and a call to CoarseGeometryOfGroupsDictionary's here, so "copied verbatim" is not exact.

State against the Tau Ceti declarations and define `hyperbolicVolumes` and `limitSet` locally, marked with their owners. The two roadmap imports then go, and so does §5.1's bullet "One action on `ℍ³`".

## C03 — The docstring's list of headlines that are not stated is partly wrong and incomplete

It says (lines 25–29) that Layer 4 is absent because slopes are not in Tau Ceti. The pin has `TauCeti.Slope` and `TauCeti.DehnFilling` (`TauCeti/LowDimTopology/DehnSurgery/`); what is missing is the holonomy group of a filling and the orbifold fillings. Two headlines of the Summary are neither stated nor listed: bi-Lipschitz convergence of balls (§3.3, which needs a smooth structure on the regular part of `Q_Γ`) and convergence of length spectra (§5.4). Name both with what each lacks.

## C04 — The §3.5 Check "Strict inequality happens" gives two cases of equality

For the fillings, `vol(M) = lim covol(Γ_c)` by §4.4; for `Γ(m!) → {1}` both sides are `∞`. Both show that the individual terms may lie below or above the limit's covolume, not that `covol(Γ) < liminf covol(Γ_n)`. Retitle the Check to say that ("the terms may lie on either side of the limit's covolume"), or give an example in which the inequality is strict.

## C05 — `realLengthCount_ne_top` has an unused hypothesis and a docstring that says more

`htf` is not needed: a purely hyperbolic element has positive translation length, so the count is at most that of `finite_loxodromicClasses`, which allows torsion. The docstring's "every `ℓ_n` that is finite is attained" is not in the statement. Drop `htf` or say what it is for, and trim the docstring.

## C06 — The §4.3 Check "All filled coefficients must grow" applies §4.3 to an orbifold

It fills cusp 1 with any fixed `c₁` "in the range of §4.2" and invokes "§4.3 applied to" `M(c₁)`. When `n₁ ≥ 2`, `M(c₁)` is an orbifold, and §4.3 assumes a manifold `M`. Take `c₁` primitive.

## C07 — The volumes of manifold fillings are GeometricTopologyPartII §4.5's

The Scope (line 1009) leaves "the volumes of manifold fillings" to GeometricTopologyPartII, whose §4.5 proves the strict inequality and the convergence; §4.4's second and third bullets restate them as the case `n_i = 1`. `## Downstream consumers` says §§4.3–4.4 and 6.3 prove the convergence-and-continuity sentence of GeometricTopology 7.3, which that section assigns to GeometricTopology, Part II. Say that `n_i = 1` is GeometricTopologyPartII §4.5 and that the geometric convergence is what this roadmap adds.

## C08 — Thurston's Proposition 9.1.6 is for Lie groups

§1.2 and the docstring of `compactSpace_closedSubgroups` cite it for every locally compact Hausdorff group; the proposition reads "For any Lie group `G`", and its proof uses the tangent space at the identity. Cite Fell (1962) or Chabauty (1950) for the general case, or say "for Lie groups".

## C09 — `metadata.toml` lacks `core = true`

A `math.GT` roadmap on hyperbolic manifolds is core, as KleinianGroups and GeometricTopology record. Add the line after the topic.

## N01 — Pull-request numbers and process words

README lines 1071, 1090, 1099 ("TauCetiRoadmap PR 3784/6314/7159") and `Suggested.lean` lines 21–23, 42, 69; "Until that roadmap is in Tau Ceti" (lines 111–112, 1083); "does not yet pin" (line 1066). Cite the roadmaps by name.

## N02 — `hyperbolicVolumes_orderIso` concludes `Nonempty (… ≃o …)`

Name it `nonempty_orderIso_hyperbolicVolumes` or similar.

## N03 — `quotient_isFiniteVolumeHyperbolic` is in code font but declared nowhere

The supplier contracts (line 1049) backtick it; KleinianGroups §5.2 gives it only as a proposed name. Write it in prose.

## Questions for the author

- Which statement of Jørgensen–Klein (1982) is lemma (b) of §2.2, and which result of Kapovich's Chapter 8 gives properness of the conjugation action in §2.3? Neither text could be read (see below), so the two locators are unchecked.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 Chabauty topology | `ℝ`: `{n}`, `{0, n}`, `{1/n} ∩ {0}` | limits `∅`, `{0}`; intersections `∅ ↛ {0}` | holds | R05 (owner) |
| §1.2 `range_le_of_tendsto` | `x ∉ L`, compact `C ∋ x` off `L` | eventually `H_n ∩ C = ∅`, but `ρ_n(g) ∈ C` | holds | none |
| §1.2 Thurston 9.1.5–9.1.6 | source text | 9.1.5 as stated; 9.1.6 "for any Lie group" | locator narrower | C08 |
| §1.3 item 2 `discreteTopology_of_tendsto` | `⟨z + 1/n⟩`; rotations `2π/n`; `h_nΓ(2+i)h_n⁻¹` | limits fix `∞`; preserve `{0, ∞}`; all translations (`cn → ∞` for `c ≠ 0`) | holds | none |
| §1.3 commuting fixed sets | `g = kz`, `h = c/z` | commute iff `k = −1`: both half-turns | holds | none |
| §1.3 item 4 `torsionFree_of_tendsto` | `g_n = e^{1/n}ωz`; non-discrete `Γ_n` | limit has order-3 `ωz`, not discrete; discrete limit forces `Γ_n` eventually discrete | holds | none |
| circle-group limit set | orbits `|z| = r`, `{0}`, `{∞}` | `Λ = Ĉ ∖ {0, ∞}` | "all of `Ĉ`" false | R02 |
| §2.1 `isClosedEmbedding_eval` | `k = 0`; free group | point; `Hom = PSL^S` | holds | R06 (owner) |
| §2.2 lemma (a) | elliptic order `m ≤ 6`; order 7 | `4 sin²(π/m) ≥ 1`, `= 1` at `m = 6`; `0.753` at 7 | holds | none |
| §2.2 `isClosed_discreteFaithful` | `G = ℤ`, `diag(e^{1/n}, e^{−1/n})` | limit trivial, not faithful | hypothesis needed | none |
| §2.3 open locus, Check | pairs `{a_n, b_n}` collapsing; `z + 1` by `diag(t, 1/t)` | limit fixes a point; `z + t² → z` | holds | none |
| §2.4 Thurston's example | `n w_n = 1/n + πi` | `ρ_n(n) → [[−1, −1], [0, −1]]`, `ρ_n(1) → z + πi` | = Example 9.1.4 | none |
| §3.2 route | `x, y ∈ B̄(x₀, R)` | `d(x₀, hx₀) ≤ R + 2R + R = 4R` | holds | none |
| §3.2 Check "Collapse" | `ℍ³/ℝ` | `cosh d = 1 + (Δy² + Δt²)/(2tt′)`: `ℍ²` | false | R02 |
| §3.4 `isCompact_setOf_displacement` | `⟨e^{1/n}z⟩` | `d(o, g_n o) = 1/n → 0`, limit dilations | bound needed; set closed | none |
| §3.5 `covolume_le_liminf`, Check | fillings; `Γ(m!) → {1}` | `vol M = lim`; `∞ = ∞` | holds; "strict" unsupported | C04 |
| §4.1 Thurston 13.3.2 | source text | complete `(G, X)`-orbifolds are good, `D` a covering | supports | none |
| §4.2 Checks | figure-eight `n(1, 0)` | `n = 2` spherical, `n = 3` Euclidean | holds | none |
| §4.3, example closing §5.12 | Whitehead, `c₁` fixed | twist knots → Whitehead; limit `M(c₁) ≠ M` | holds; Check outside hypothesis | C06 |
| §4.4 Schläfli | `α = 2π/t`, `∂V/∂α = −ℓ/2 < 0` | `V` increases in `t`, below `2.0298…` | holds | C07 |
| §5.1 `finite_loxodromicClasses`; Check | fibre group; `tr ∈ ℤ[ω] ∩ ℝ` | `t^jγt^{−j}` not conjugate; `|tr| ≥ 3`, `2 arcosh(3/2) = 1.9248` | holds | none |
| §5.2 `sigma`, CFW Def. 5.3 and Warning | `ℓ₁(M) = 1`, `ℓ₁(N) > 2` | `toDual`: `σ(M) > σ(N)` | matches source | none |
| §5.3 items 3, 5; Check; Lemma 5.4 | planes `Re z = 0, 1` at height `t` | `cosh d = 1 + 1/(2t²)`, `d = 2 arsinh(1/(2t)) → 0`; `sinh d = w/t` | holds; gap in source | source issue |
| §5.4 item 3 | `ℤ²/n(p, q)ℤ` | `ℤ × ℤ/n` | holds | none |
| §6.1 tube ratio; 5.10.2, 5.11.1, 5.11.2a | radius `r`, length `ℓ` | `πℓ sinh² r / (2πℓ sinh r cosh r) = ½ tanh r < ½` | matches source | none |
| §6.2 `exists_tendsto_covolume`; 5.11.2, 5.12.1 | `V = ⊤`, `ker(Γ₀ → ℤ/n)` | covolumes `n · 2.0298 → ∞`; limit fibre group, not cofinite | Lean form false | R01 |
| §6.3 items 3–5; 6.5.6, 6.6.1, 6.6.2 | source text | closed, well ordered, finite-to-one as cited | supports | none |
| §6.3 item 6 `derivedSet_iterate…` | `k = 0`; Whitehead `m`-fold cover | identity; `m + 1` cusps | holds | none |
| §6.3 item 7 order type | Thurston's `α · β` = `α` copies of `β` | his `α · ω^k` is Mathlib's `ω^k · α` | holds | none |
| `traceSq`; metric instance | `B = −A`; closed `Γ` | `tr(−A)² = tr(A)²`; axioms proved in Tau Ceti | true, bodies `sorry` | R03 |
| §1.3, §6.1 consumed forms | GeometricTopology §7.3 text | "Margulis lemma" and cusp ends only | not supplied | R04 |

Downstream use: `σ(AB) < max(σ(AA), σ(BB))` (PositivityOfUniversalPairings, Calegari–Freedman–Walker Lemma 5.4), 6 clauses: finite-volume `M = Q_Γ` → KleinianGroups §§1.1, 1.3; real closed geodesics as classes → §5.1 and GeometricallyFiniteKleinianGroups §1.4; finite multiplicity → `finite_loxodromicClasses`; lexicographic order → `sigma` (Mathlib `Pi.Lex`, `OrderDual`); doubles → §5.3 item 1; arc dichotomy → §5.3 items 2, 5, 6.

Downstream use: geometric convergence of orbifold fillings (§4.3; SurfaceSubgroupsOfHyperbolicThreeManifolds), 6 clauses: cusped `M`, core, `ρ₀` → GeometricTopologyPartII §§1.1, 1.4; the filter → Conventions; `Γ_c` → §4.2 with GeometricTopologyPartII §§4.1–4.5; Chabauty convergence → §1.2 (owner open, R05); pointed convergence → §3.2 and LengthSpacesAndPointedLimitsDictionary §1.1; embeddings of truncations → §3.3 and GeometricTopologyPartII §1.3.

Downstream use: structure of `hyperbolicVolumes` (§6.3; KleinianGroups §5.1), 5 clauses: the set → KleinianGroups §5.1; compactness → §6.2 `exists_tendsto_covolume` (R01) with the Margulis forms of §6.1 (unsupplied, R04); strict drop → §4.4 and Thurston 6.5.6; cusp count → `cuspCount` (Tau Ceti `IsParabolic`); ordinals → Mathlib `Ordinal.omega0`, `OrderIso`.

Overlap check: read GeometricallyFiniteKleinianGroups, HyperbolizationOfHakenManifolds, TamenessAndTheCoveringTheorem, SurfaceSubgroupsOfHyperbolicThreeManifolds, GeometricTopologyPartII (open) and KleinianGroups, GeometricTopology, BallQuotientsAndComplexHyperbolicLattices (main); the third list is empty; a search by object added RandomClosedSetsAndBooleanModels (main) and LatticesInLieGroups (open). Shared: the Fell topology, owner RandomClosedSetsAndBooleanModels (R05); the space of closed subgroups and covolume semicontinuity, also LatticesInLieGroups (R05); the `Hom`-space topology, also GeometricallyFiniteKleinianGroups §9.3 (R06); trace, translation length, limit set, elementary groups, owner GeometricallyFiniteKleinianGroups, copied here with credit; the thin part, owner this roadmap (TamenessAndTheCoveringTheorem cites §6.1); volumes of manifold fillings, owner GeometricTopologyPartII §4.5 (C07).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | KleinianGroups §§0.1–0.2, 1.1 | yes | yes | action, proper discontinuity |
| §1.3 | GeometricTopology §7.3 | yes | no | Margulis form not stated (R04) |
| §1.3 | GeometricallyFiniteKleinianGroups §§1.1, 1.3, 1.5, 2.3 | yes (#7236) | yes | |
| §1.3 | KleinianGroups §3.3 | yes | yes | torsion in congruence subgroups |
| §2.2 | GeometricallyFiniteKleinianGroups §§1.3, 1.5, 2.3 | yes | yes | Jørgensen's inequality |
| §2.3 | GeometricallyFiniteKleinianGroups §§1.3, 2.3 | yes | yes | |
| §2.4 | KleinianGroups §1.3 | yes | yes | covolume and index |
| §3.1 | KleinianGroups §§0.4, 1.1, 5.2 | yes | yes | proposed name backticked (N03) |
| §3.1, §3.3 | GeometricTopology §7.1 | yes | yes | |
| §3.2 | LengthSpacesAndPointedLimitsDictionary §§1.1, 1.3 | yes (#6314) | yes | uniqueness of proper limits |
| §3.3, §4.1, §5.3 | RiemannianGeometry R4 | yes | yes | local isometry from complete is a covering |
| §3.5 | KleinianGroups §§1.2–1.3, 2.1, 5.2 | yes | yes | Dirichlet domains at a free point |
| §4.1 | GeometricTopologyPartII §1.1 | yes (#3784) | yes | |
| §4.1 | GeometricTopology §1.1 | yes | yes | collars |
| §4.2 | GeometricTopologyPartII §§1.5, 4.1–4.5 | yes | yes | Schläfli for `t ≥ 1` off finitely many slopes |
| §4.2, §6.2 | GeometricTopology §§5.2, 7.3 | yes | yes | Dehn filling; Mostow–Prasad |
| §4.3 | GeometricTopologyPartII §§1.3, 4.1–4.3 | yes | yes | |
| §4.4 | GeometricTopologyPartII §§1.3, 4.1, 4.5 | yes | yes | restated for `n_i = 1` (C07) |
| §4.4, §6.3 | GeometricTopology §7.3 | yes | yes | `2.0298…`; Mostow–Prasad |
| §5.1 | KleinianGroups §§0.1–0.2, 1.1–1.3 | yes | yes | |
| §5.1, §6.1 | GeometricTopology §§7.3, 7.3.1 | yes | partly | cusp metric yes; thin-part form no (R04) |
| §5.1 | GeometricallyFiniteKleinianGroups §§1.1, 1.3–1.4 | yes | yes | |
| §5.1 | HomogeneousDynamicsOnHyperbolicManifolds §1.5 | yes (#7159) | yes | lattices finitely generated |
| §5.1 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | eigenvalue form of Selberg's lemma |
| §5.3 | GeometricTopology §1.1 | yes | no | doubles are §1.3 (R04) |
| §5.3 | GeometricTopology §§7.1, 7.3.1 | yes | yes | |
| §5.3, §5.4 | GeometricallyFiniteKleinianGroups §1.4 | yes | yes | |
| §6.1 | KleinianGroups §5.2 | yes | yes | |
| §6.3 | KleinianGroups §§5.1–5.2 | yes | yes | `hyperbolicVolumes` |
| §6.3 | GeometricTopologyPartII §§4.3–4.5 | yes | yes | |

- Source locators checked against the text: 21 in Thurston's notes (5.8.2, 5.10.1, 5.10.2, 5.11.1, 5.11.2, 5.11.2a, 5.12.1 and its proof, the example closing §5.12, the tube computation of §5.11, 6.5.6, 6.6.1, 6.6.2, the ordinal paragraph of §6.6, 9.1.1–9.1.8, 13.3.2); 7 in Calegari–Freedman–Walker (Definition 5.3, the Warning, Lemma 5.4, (5.2.1)–(5.2.2), the opening of §5.3, Theorem 5.5, Lemma 5.7).
- Library declarations opened at the pins: Mathlib `ClosedSubgroup`; Tau Ceti `UpperHalfSpace.basePoint`, `Subgroup.IsCofiniteKleinian`, `IsIsometricSMul PSL(2, ℂ) (UpperHalfSpace ℂ)`, `MulAction.orbitRel.Quotient.instPseudoMetricSpace`, `dist_mk_mk_eq_zero_iff`, `Slope`, `DehnFilling`; no `IsVirtuallyAbelian` in either library.
- Cross-roadmap citations resolved: the 30 rows above, against main and the heads of #3784, #6314, #7159, #7236.
- Automatic checks run again: dependency check `60 roadmaps, 216 edges, 0 problem(s)`; section check `0 finding(s)`, the four open suppliers read at their heads.
- Elaboration: `Suggested.lean` gives `sorry` warnings only. A probe copy of the file with the `V := ⊤` term of R01 elaborates; one-tactic probes (`infer_instance`, `simp`) on `compactSpace_chabautySpace`, `t2Space_chabautySpace`, `t2Space_AH`, `sigma_map_conj`, `realLengthCount_ne_top`, `isClosed_hyperbolicVolumes` close none: no padding found.
- Second-copy and removed-item checks: the roadmap is new, main has no folder of this name, the change touches nothing outside the folder.

Source independence: 14 passages compared with 2 sources (Thurston's notes, Calegari–Freedman–Walker), none shared beyond forced statements (longest common run 9 words, the one-line fact on the Whitehead link's 2-fold covers in §6.3's Check); largest share Thurston's notes, 36 of about 66 source mentions in the layers; contents compared with Thurston's notes: independent (Layers 1–2 draw on Ch. 9, Layer 4 on Ch. 4–5, Layer 5 on another source, Layer 6 on §§5.10–5.12 and 6.6, in the order the needs lines 1 → 2 → 3 → 4 → 6 force).

Research link: Layer 5 is the real length spectrum and totally geodesic boundary analysis that Calegari–Freedman–Walker (2010, §5, Lemma 5.4) use for positivity of the universal pairing; Layer 6 is the Jørgensen–Thurston theory of volumes (Thurston 1980, §§5.12, 6.6). Rests on the README and on both texts as read.

Scope: mainstream mathematics — hyperbolic 3-manifolds and Kleinian groups (math.GT): Thurston's Princeton notes (1980; electronic edition read), Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010) (arXiv v3 read), Hodgson–Kerckhoff, J. Differential Geom. 48 (1998), Jørgensen–Marden, Math. Scand. 66 (1990) (venues from the bibliographic record, texts not read). None is the author's.

Step 0 evidence: the field is geometric topology; every headline is a theorem of the sources above; no cited manuscript or repository is by the pull request's author; the headlines serve the Jørgensen–Thurston theory of volumes and Calegari–Freedman–Walker's positivity theorem; the lowest rung is Mathlib's Vietoris topology, `ClosedSubgroup` and `covolume` and Tau Ceti's Kleinian groups, a short step above what is formalised.

## Not verifiable

- Jørgensen (Amer. J. Math. 98, 1976), Chuckrow (Ann. of Math. 88, 1968), Jørgensen–Klein (Quart. J. Math. Oxford 33, 1982): journal pages behind a paywall; §2.2's locators unchecked.
- Jørgensen–Marden (Math. Scand. 66, 1990), Hodgson–Kerckhoff (J. Differential Geom. 48, 1998), Cooper–Hodgson–Kerckhoff Theorem 3.20: not read; §2.4's second citation and §4.4's Schläfli locators unchecked.
- Kapovich (Birkhäuser 2001), Benedetti–Petronio (Springer 1992), Canary–Epstein–Green (CUP 1987), Marden (CUP 2016): no open copy; §§2.3 and 3.3 unchecked against them.
- Fell (Proc. Amer. Math. Soc. 13, 1962), Chabauty (1950), Gromov's Bourbaki exposé 546: not read.

## Source issues

- **Gap** in CalegariFreedmanWalker2010 at Lemma 5.4 (proof) with the opening of §5.3, printed pp. 29–31: the source says every short proper essential arc is a perpendicular geodesic arc whose double is a closed geodesic, and that the lemma applies as stated to cusped manifolds; it should treat arcs crossing a transverse cusp, which have no geodesic representative and are arbitrarily short; affects the proof.

## For the human reviewers

- none
