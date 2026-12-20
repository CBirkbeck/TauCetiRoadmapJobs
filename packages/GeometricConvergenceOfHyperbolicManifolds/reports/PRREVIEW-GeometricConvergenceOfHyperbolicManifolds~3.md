# Review of GeometricConvergenceOfHyperbolicManifolds (pull request #7235 at 2f9b270)
**Verdict:** needs changes

**Summary.** Changes are needed: six findings, all blocking.

- **False statement.** The Lean form of Jørgensen's compactness theorem is false as stated, because its volume bound may be `⊤`.
- **Wrong examples.** Two worked examples state wrong values: the collapsed limit in §3.2 and the limit set of the circle group.
- **`sorry` in definitions.** Two definitions carry `sorry` in their bodies. In both cases the proof already exists in a supplier or in the pinned Tau Ceti.
- **Unsupported citations.** GeometricTopology is cited for the form of the Margulis lemma, the thin-part decomposition and doubles, which the cited sections do not state.
- **Duplicated ownership.** Layer 1 and §2.1 restate material owned by RandomClosedSetsAndBooleanModels (on main), LatticesInLieGroups and GeometricallyFiniteKleinianGroups.

There are also nine small corrections and three format notes, none blocking. Nothing is left for a human to decide.

## R01 (P1) — `exists_tendsto_covolume` is false because its bound `V : ℝ≥0∞` may be `⊤`

The group form of Jørgensen's theorem (§6.2, `Suggested.lean` line 438) takes `{V : ℝ≥0∞}` with `hV : ∀ n, covolume … ≤ V`. With `V = ⊤` the volume hypothesis is vacuous. The theorem then claims that every sequence of torsion-free cofinite groups with a thick base point has a cofinite Chabauty limit with converging covolumes. I elaborated `exists_tendsto_covolume (V := ⊤) hε htf hcof (fun _ => le_top) hthick` against the file, and it is accepted.

Here is a counterexample. Let `Γ₀` be the figure-eight knot group, with `o` off every fixed point, and let `ε = min_{γ≠1} d(o, γo) > 0`. Let `Γ_n = ker(Γ₀ → H₁ = ℤ → ℤ/n)`. Each `Γ_n` is torsion free, of index `n` and covolume `n · 2.0298…`, and satisfies `hthick` with this `ε`. Every subsequence converges in the Chabauty topology to the fibre group `ker(Γ₀ → ℤ)`:

- it lies in every `Γ_n`;
- `Γ₀` is discrete, and an element with image `m ≠ 0` lies in `Γ_n` only when `n ∣ m`.

The fibre group has infinite covolume, so the conclusion `IsCofinite Γ` fails. The README asks for a real bound `vol(M_n) ≤ V`.

Fix: add `(hV' : V ≠ ⊤)`, or take `V : ℝ≥0`.

## R02 (P2) — Two worked examples state wrong values

**§3.2, the Check "Collapse" (lines 414–415).** It says the groups `⟨z ↦ z + 1/n⟩` give quotients converging to "the half-line of §3.1's Check, a pointed limit that is no hyperbolic manifold". The check of §1.3 (line 228) correctly says these groups converge to the *real* translations. The quotient metric of `ℍ³` by the real translations is the plane metric:

`inf_b cosh d((x+iy, t), (x′+b+iy′, t′)) = 1 + ((y−y′)² + (t−t′)²)/(2tt′)`

So the limit is `ℍ²`, a hyperbolic 2-manifold. Moreover, the space of §3.1's Check, `(0, ∞)` with `|log(t/s)|`, is a line, not a half-line. It is the quotient by *all* translations.

Fix: the quotients converge to `ℍ³/ℝ ≅ ℍ²`, which is not a 3-manifold.

**The limit set of the circle group (Conventions line 85; §1.3 Check lines 229–230).** Both say that the circle group of rotations about the axis over `0` has limit set all of `Ĉ`. With the limit set used here (accumulation points of an orbit in `Ĉ`), the orbits are the circles `|z| = r`, and the fixed points `0` and `∞` are accumulation points of none of them. So `Λ = Ĉ ∖ {0, ∞}`. The point being made, more than two points, still holds.

Fix: replace "all of `Ĉ`" by "`Ĉ ∖ {0, ∞}`".

## R03 (P2) — `traceSq` and the metric instance on `KleinianQuotient` have `sorry` in their bodies

`traceSq` (line 85) proves well-definedness by `sorry`. The `MetricSpace (KleinianQuotient Γ)` instance (lines 332–338) leaves the well-definedness of `dist` and all four metric axioms as `sorry`. Both are definitions that every later statement unfolds.

**`traceSq`.** The module docstring calls it copied verbatim from GeometricallyFiniteKleinianGroups. The `Suggested.lean` of that roadmap, at its head, proves the obligation in six lines, using `Matrix.SpecialLinearGroup.mem_center_iff` and `linear_combination`. Copy that proof.

**The metric.** The pinned Tau Ceti already builds this metric: `MulAction.orbitRel.Quotient.instPseudoMetricSpace` (`TauCeti/Topology/MetricSpace/Orbit/Quotient.lean`).

- It gives `dist ⟦x⟧ ⟦y⟧ = ⨅ g, dist x (g • y)` for any isometric action, with well-definedness, symmetry and the triangle inequality proved.
- It gives definiteness at a closed orbit (`dist_mk_mk_eq_zero_iff`).
- Tau Ceti's Möbius action carries `IsIsometricSMul PSL(2, ℂ) (UpperHalfSpace ℂ)` (`Mobius/Distance.lean`).

Fix: build `KleinianQuotient` on that pseudometric. Obtain definiteness from `dist_mk_mk_eq_zero_iff` and the closedness of the orbits of a closed subgroup acting properly, stated and proved as a theorem here, not left as an instance field.

## R04 (P2) — GeometricTopology §§7.3 and 1.1 are cited for statements they do not make

**The Margulis lemma.** §1.3 item 0 consumes it "in the form" `Δ⁰_ε(x)` abelian, `Δ_ε(x)` virtually abelian (Thurston, Lemma 5.10.1).

**The thick–thin decomposition.** §6.1 consumes it in the form: thick part compact, finitely many thin components, each a cusp or a Margulis tube (Thurston, Corollary 5.10.2 and Proposition 5.11.1).

Both forms are cited to GeometricTopology §7.3. That section says only "Prove the Margulis lemma for `ℍⁿ` and the thick–thin decomposition", in the form that a finite-volume manifold is the interior of a compact manifold with cusp ends. It states neither form, and no Margulis tube. The README records this itself (line 1066): "GeometricTopology §7.3 does not yet pin which form it proves; these are the forms this roadmap needs". That is a supplier gap.

**Doubles.** §5.3 cites GeometricTopology §1.1 for doubles (also the supplier contracts, line 1061). §1.1 is *Smooth collars*. The double `M ∪_id M` is in GeometricTopology §1.3.

Fix:

- Add Thurston's Lemma 5.10.1 form, as a new section at the end of GeometricTopology Layer 7 (`§7.5`, after §7.4) in this pull request, and cite it from §§1.3 and 6.1.
- Prove the finite-volume thick-part statement in §6.1 (Thurston's Proposition 5.11.1 is a short argument from the first bullet there).
- Delete the sentence at line 1066.
- Cite GeometricTopology §§1.1, 1.3 in §5.3.

## R05 (P2) — Layer 1 restates the Fell topology owned by RandomClosedSetsAndBooleanModels, and shares the space of closed subgroups with LatticesInLieGroups

**What main already states.** RandomClosedSetsAndBooleanModels, on main, owns the Fell topology in its §1.1:

- `fellTopology` on `Closeds E`;
- `tendsto_fell_iff`, Painlevé–Kuratowski convergence for locally compact `E`;
- `compactSpace_t2Space_secondCountable_fell`.

**What this roadmap restates.** §1.1 here (lines 134–150) restates these: the topology, compact and Hausdorff, second countable, and the Kuratowski criterion. `Suggested.lean` declares them again (`ChabautySpace`, `compactSpace_chabautySpace`, `t2Space_chabautySpace`, `tendsto_chabauty_iff`). Neither the supplier contracts nor any needs line names RandomClosedSetsAndBooleanModels.

**The overlap with LatticesInLieGroups.** The open roadmap LatticesInLieGroups (#7217, `TauCetiRoadmap/LatticesInLieGroups/README.md`, Layer 2) already cites RandomClosedSetsAndBooleanModels §1.1. It also states the rest of this roadmap's §§1.1–1.2:

- In its §2.1: compactness for every `X`, Hausdorffness for locally compact `X`, and the embedding `F ↦ F ∪ {∞}` into the Vietoris hyperspace of `OnePoint X`.
- In its §2.2: the Chabauty topology on Mathlib's `ClosedSubgroup G`, compact Hausdorff, with continuous conjugation. (Mathlib's `ClosedSubgroup`, in `Mathlib/Topology/Algebra/Group/ClosedSubgroup.lean`, is the type `ClosedSubgroups` redefines here.)
- In its §2.3: lower semicontinuity of covolume on uniformly discrete subgroups. With §1.3 item 3, this contains §3.5 here.

Fix:

- Cite RandomClosedSetsAndBooleanModels §1.1 for the topology, its compactness and the Kuratowski criterion, and drop those restatements, keeping a marked local copy of `fellTopology` if one is needed to state anything.
- Use Mathlib's `ClosedSubgroup`.
- Settle with LatticesInLieGroups which of the two open roadmaps owns the remaining items of §§1.1–1.2 and the semicontinuity, and have the other cite it.

## R06 (P2) — The topology on `Hom(G, PSL(2, ℂ))` and its closed embedding into `PSL(2, ℂ)^S` have two owners

§2.1 here (lines 254–258) states that for `G` generated by a finite tuple `S`, restriction to `S` is a homeomorphism onto a closed subset of `PSL(2, ℂ)^S`. `Suggested.lean` states it as `isClosedEmbedding_eval`, and the Scope (line 993) claims "the topology on `Hom(G, PSL(2, ℂ))`".

GeometricallyFiniteKleinianGroups (#7236, earlier in this pull request's merge chain) states the same theorem in its §9.3, with the same route. Its Scope says that roadmap "states the topology of pointwise convergence it uses on representation spaces (Conventions and §9.3)".

Fix: cite GeometricallyFiniteKleinianGroups §9.3 in §2.1 and in its needs line, and drop the restatement and `isClosedEmbedding_eval`. If §2.1 should not wait on that roadmap's stability theory (its §9.3 needs its §§3.4, 4.3, 5.1), the two roadmaps instead agree that one of them states the theorem in a section of its own.

## C01 — GeometricallyFiniteKleinianGroups and PositivityOfUniversalPairings are described as consumers of material they do not use

GeometricallyFiniteKleinianGroups is described as a consumer in three places:

- The Summary (lines 51–53) names it as a main consumer of "algebraic and geometric limits".
- Layer 2's Dependencies (line 364) says "Layer 2 supplies GeometricallyFiniteKleinianGroups' stability theory (through §§2.1–2.2)".
- The description lists it among "Its consumers".

At its head, that roadmap is a supplier here. Its scope says this roadmap owns limits, Jørgensen–Chuckrow and the thin part, "none of which this roadmap uses".

PositivityOfUniversalPairings cites only §§5.2–5.3. It does not cite "the geometric limits of orbifold fillings" (Summary line 53), nor "geometric limits of orbifold fillings … and volumes under filling" (description).

Fix: drop these claims, and take the consumer list from `## Downstream consumers`. As written, "§§2.1–2.2" after that roadmap's name on line 364 also reads as a citation of its sections.

## C02 — `Suggested.lean` states its targets against KleinianGroups' stand-ins rather than the Tau Ceti carriers that now exist

The pinned Tau Ceti has:

- `TauCeti.UpperHalfSpace.basePoint`, the point `(0, 1)` that `basePoint` redefines;
- `Subgroup.IsTorsionFreeKleinian` and `Subgroup.IsCofiniteKleinian` (`Hyperbolic/Kleinian/`);
- the Möbius action of `PSL(2, ℂ)` on `UpperHalfSpace ℂ` (`Mobius/Basic.lean`).

GeometricallyFiniteKleinianGroups states `translationLength` over that Möbius action. This file instead imports `TauCetiRoadmap.KleinianGroups.Suggested` and `TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.Suggested`, so its copy of `translationLength` is a different function, as its own docstring admits (lines 75–77).

Fix: state against the Tau Ceti declarations, and define `hyperbolicVolumes` and `limitSet` locally on them, marked with their owners. The roadmap imports then go, and so does §5.1's need for "One action on `ℍ³`".

## C03 — The module docstring's list of headlines that cannot be stated is partly wrong and incomplete

The docstring (lines 25–29) says Layer 4 is not stated because slopes are not in Tau Ceti. Tau Ceti has `TauCeti.Slope` and `TauCeti.DehnFilling` (`LowDimTopology/DehnSurgery/`), and GeometricTopologyPartII states its knot-complement surgery theorems with them. What is missing is the holonomy group of a filling and the orbifold fillings.

Two headlines of the Summary are absent from the file and from the list:

- §3.3, bi-Lipschitz convergence of balls (it needs a smooth structure on the regular part of `Q_Γ`);
- §5.4, convergence of length spectra.

Fix: name both, with what each lacks.

## C04 — The §3.5 Check "Strict inequality happens" gives two examples of equality

In both examples, `covol(Γ) = liminf covol(Γ_n)`:

- for the fillings, `vol(M) = lim covol(Γ_c)` by §4.4;
- for `Γ(m!) → {1}`, both sides are `∞`.

What they show is that the individual terms can lie on either side of the limit. Fix: retitle the Check to say that, or give an example in which `covol(Γ) < liminf covol(Γ_n)`.

## C05 — `realLengthCount_ne_top` has an unused hypothesis and a docstring that claims more

The torsion-free hypothesis `htf` is not needed: the count is at most that of `finite_loxodromicClasses`, which allows torsion. The docstring also claims that "every `ℓ_n` that is finite is attained", which the statement does not say.

Fix: drop `htf`, or say what it is for, and trim the docstring.

## C06 — The §4.3 Check "All filled coefficients must grow" applies §4.3 to an orbifold

The Check fills cusp 1 with any fixed coefficient `c₁` "in the range of §4.2" and invokes "§4.3 applied to" `M(c₁)`. When `n₁ ≥ 2`, `M(c₁)` is an orbifold, and §4.3 assumes a manifold.

Fix: take `c₁` primitive, or derive the limit from the deformation space directly.

## C07 — Volumes of manifold fillings are GeometricTopologyPartII §4.5's

The Scope (line 1009) leaves "the volumes of manifold fillings" to GeometricTopologyPartII. §4.4 restates them as the case `n_i = 1` of its second and third bullets.

`## Downstream consumers` also says that §§4.3–4.4 and 6.3 prove GeometricTopology 7.3's convergence-and-continuity sentence. GeometricTopology §7.3 says that sentence is proved in GeometricTopologyPartII.

Fix: say that the case `n_i = 1` is GeometricTopologyPartII §4.5, and that the geometric convergence is this roadmap's.

## C08 — Thurston's Proposition 9.1.6 is for Lie groups

§1.2 and the docstring of `compactSpace_closedSubgroups` cite Thurston's Proposition 9.1.6 for every locally compact Hausdorff group. Thurston states it for Lie groups.

Fix: cite Fell (1962) or Chabauty (1950) for the general case, or say "for Lie groups".

## C09 — `metadata.toml` lacks `core = true`

A `math.GT` roadmap is core, as KleinianGroups and GeometricTopology record. Add the line after the topic.

## N01 — Pull-request numbers and process words

- README lines 1071, 1090 and 1099 ("TauCetiRoadmap PR 3784/6314/7159"), and the `Suggested.lean` docstrings at lines 21–23, 42 and 69.
- "Until that roadmap is in Tau Ceti" (lines 111–112, 1083).
- "does not yet pin" (line 1066).

Cite the roadmaps by name only.

## N02 — `hyperbolicVolumes_orderIso` concludes `Nonempty (… ≃o …)`

Name it `nonempty_orderIso_hyperbolicVolumes`, or similar.

## N03 — `quotient_isFiniteVolumeHyperbolic` is backticked but declared nowhere

The supplier contracts (line 1049) put it in backticks, but KleinianGroups §5.2 gives it only as a proposed name. Write it in prose.

## Questions for the author

- Which statement of Jørgensen–Klein (1982) is Lemma (b) of §2.2, "loxodromic limits survive", and which result of Kapovich's Chapter 8 gives properness of the conjugation action in §2.3? I could not read either text: the journal and the book are paywalled.

<details><summary>What was checked</summary>

The dependency check found no upward supplier and no cycle. The section check's only lines were unresolved citations of four supplier roadmaps that are still open pull requests (see below). `Suggested.lean` elaborates with `sorry` warnings only. I elaborated a copy with `#check @` for every declaration and with the `V := ⊤` example of R01.

Not verifiable:

- Jørgensen (Amer. J. Math. 98, 1976), Chuckrow (Ann. of Math. 88, 1968) and Jørgensen–Klein (Quart. J. Math. 33, 1982): paywalled journal pages.
- Kapovich (Birkhäuser 2001), Benedetti–Petronio (Springer 1992), Canary–Epstein–Green (CUP 1987) and Marden (CUP 2016): no open copy.
- Cooper–Hodgson–Kerckhoff, Theorem 3.20: not fetched.
- Hodgson–Kerckhoff: the Project Euclid page gives no PDF.
- Jørgensen–Marden: the journal host is not in a known licence class.
- Gromov's Bourbaki exposé 546: no legal source found.

Automatic checks set aside as false positives: the section check's 29 unresolved citations, all of sections of GeometricallyFiniteKleinianGroups, GeometricTopologyPartII, LengthSpacesAndPointedLimitsDictionary and HomogeneousDynamicsOnHyperbolicManifolds. These roadmaps are new roadmaps still in open pull requests that this one declares as dependencies, and every cited section exists at their heads.

</details>

## Source issues

- **Gap** in CalegariFreedmanWalker2010 at Lemma 5.4 (proof) with the remark opening §5.3, printed pp. 29–32: the source says that the proof counts proper essential arcs as perpendicular geodesic arcs, and that the lemma applies directly to the cusped manifolds of Theorem 5.5. It should handle arcs crossing a transverse (annular) cusp, which have no geodesic representative and can be arbitrarily short. Affects the proof.

## For the human reviewers

- none

## Verified sound

Source independence: 14 passages compared with 2 sources (Thurston's notes, Calegari–Freedman–Walker), none shared beyond forced statements; the longest common run is 8 words, of a one-line fact in §6.3's Check (Thurston §6.6). The largest share is Thurston's notes, 28 of about 48 locators. Contents compared with Thurston's notes: independent. The layers draw on Ch. 9, then Ch. 5 §5.8, then Calegari–Freedman–Walker §5, then Ch. 5–6, in the order the needs lines force: Layers 1 → 2 → 3 → 4 → 6.

Research link: Layer 5 is the real length spectrum and the totally geodesic boundary analysis that Calegari–Freedman–Walker (J. Amer. Math. Soc. 2010, §5, Lemma 5.4) use for positivity of the universal pairing. Layer 6 is the Jørgensen–Thurston theory of volumes (Thurston 1980, §§5.12, 6.6). This rests on the README and on the source texts read.

Scope: mainstream mathematics — hyperbolic 3-manifolds and Kleinian groups (math.GT). Headlines in Thurston's notes (Princeton 1980, SLMath edition, read); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010) (DOI resolved, arXiv v3 read); Hodgson–Kerckhoff, J. Differential Geom. 48 (1998) and Jørgensen–Marden, Math. Scand. (DOI pages). None is the author's.

Step 0 evidence: the field is geometric topology. Sources carrying headlines: as above, plus Gromov (Séminaire Bourbaki 546) and Benedetti–Petronio (Springer), not verified. No cited work is by the pull request's author. Importance: Thurston's theory of geometric limits, the Jørgensen–Thurston theorem, and Calegari–Freedman–Walker's positivity. The lowest rung is Mathlib's Vietoris topology, `ClosedSubgroup` and `covolume`, and Tau Ceti's Kleinian groups: close to what is formalised.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 Chabauty/Fell topology | `ℝ`: `{n}`, `{0,n}` | `{n}→∅`, `{0,n}→{0}`; Hausdorff distances `∞`, `n` | holds | R05 (ownership) |
| §1.2 `range_le_of_tendsto` | `x∉L`, compact `C∋x` disjoint from `L` | eventually `H_n∩C=∅` but `ρ_n(g)∈C` | holds | none |
| §1.3 item 2 `discreteTopology_of_tendsto` | `⟨z+1/n⟩`, rotations `2π/n`, `h_nΓ(2+i)h_n⁻¹` | limits `ℝ` (fixes ∞), `SO(2)` (fixes {0,∞}), `ℂ`; `c·n→∞` for `c≠0` | holds | none |
| §1.3 commuting fixed sets | `g=kz`, `h=c/z` | commute iff `k²=1`; half-turns excluded | holds | none |
| §1.3 item 4 | `g_n=e^{1/n}ωz` | limit `{e^sω^j}` contains `z↦ωz`, order 3 | discrete hypothesis needed | none |
| Conventions: circle-group limit set | orbits `|z|=r` | `Λ=Ĉ∖{0,∞}` | false ("all of `Ĉ`") | R02 |
| §2.1 `isClosedEmbedding_eval` | `k=0`; free `F_S` | point ↦ point; `Hom=PSL^S` | holds | R06 (ownership) |
| §2.2 lemma (a) | elliptic order `m≤6` | `|tr²−4|=4sin²(πj/m)≥1`, `=1` at `m=6` | holds | none |
| §2.2 `isClosed_discreteFaithful` | `G=ℤ`, `diag(e^{1/n},e^{−1/n})` | limit trivial, not faithful | hypothesis needed | none |
| §2.3 Check | `z+1` conjugated by `diag(t,1/t)` | `z+t²→z` as `t→0` | holds | none |
| §2.4 Thurston's example | `nw_n=1/n+πi` | `ρ_n(n)→[[−1,−1],[0,−1]]`, `ρ_n(1)→z+πi` | holds (= Example 9.1.4) | none |
| §3.1 Checks | `⟨2z⟩`; all translations | `d(o,2o)=log 2`; `(0,∞)` with `|log t/s|` is a line | holds | none |
| §3.2 route | `x,y∈B̄(x₀,R)` | `d(x₀,hx₀)≤R+2R+R=4R` | holds | none |
| §3.2 Check "Collapse" | `ℍ³/ℝ` | `cosh d=1+(Δy²+Δt²)/(2tt′)`, i.e. `ℍ²` | false (not a half-line) | R02 |
| §3.4 `isCompact_setOf_displacement` | `⟨e^{1/n}z⟩` | `d(o,g_no)=1/n→0`; limit = dilations | bound needed; set closed | none |
| §3.5 `covolume_le_liminf` and Check | fillings; `Γ(m!)→{1}` | `vol M=lim`; `∞=∞` | inequality holds; "strict" unsupported | C04 |
| §4.1 Check | `(2,0)`, `(3/2)(1,0)` | angles `π`, `4π/3` | holds | none |
| §4.2 Checks | Borromean `(1,0)`; figure-eight `n(1,0)` | `L(p₂,q₂)#L(p₃,q₃)`; `n=2` spherical, `n=3` Euclidean | holds | none |
| §4.3 items 1–4 | Whitehead, `c₁` fixed | limit `M(c₁)≠M`; orbifold when `n₁≥2` | holds; Check cites §4.3 outside its hypothesis | C06 |
| §4.4 Schläfli monotonicity | `α=2π/n`, `∂V/∂α=−ℓ/2<0` | `V` increases in `n`, `<2.0298` | holds | C07 |
| §5.1 `finite_loxodromicClasses` | figure-eight fibre group | `t^jγt^{−j}` non-conjugate in `Γ′` | finite covolume needed; `IsCofinite` includes discreteness | none |
| §5.1 `translationLength_of_isPurelyHyperbolic` | `tr²=x>4` | `cosh(2arcosh(√x/2))=x/2−1` = GFKG's identity | agrees with GFKG §1.4 | none |
| §5.2 `sigma` order | `ℓ₁(M)≤1`, `ℓ₁(N)>2` | `toDual`: `σ(M)>σ(N)` | matches CFW Def 5.3, Warning | none |
| §5.2 Check, non-primitive | `θ=π` | `λ(γ²)=2ℓ+2πi≡2ℓ` | real | none |
| §5.3 item 3 | reflections in planes ⊥ axis at distance `L` | composite = translation `2L` | holds | none |
| §5.3 item 5 | height `t`, planes at distance `w` | `sinh d=w/t`; length in horoball `≥2log(T/h₀)` | holds | none |
| §5.3 Check | planes `Re z=0,1`, height `t` | `cosh d=1+1/(2t²)`, `d=2arsinh(1/(2t))→0` | holds | none |
| §5.4 item 3 | `P_i≅ℤ²`, kernel `⟨n(p,q)⟩` | `ℤ²/n(p,q)ℤ≅ℤ×ℤ/n` | holds | none |
| §6.1 tube ratio | radius `r`, length `ℓ` | `πℓsinh²r/(2πℓ sinh r cosh r)=½tanh r<½` | holds | none |
| §6.2 `exists_tendsto_covolume` | `V=⊤`, `ker(Γ₀→ℤ/n)` | covol `n·2.0298→∞`; limit fibre group, not cofinite | false | R01 |
| §6.3 item 6 `derivedSet_iterate…` | `k=0`; Whitehead cyclic `m`-cover | identity; `m+1` cusps | holds | none |
| §6.3 item 7 order type | Thurston `α·β` = copies of `β` | Thurston `α·ω^k` = Mathlib `ω^k·α` | holds | none |
| §6.3 Check, 2-fold covers | `H₁=ℤ²`, three covers | cusps 3, 3, 2; volume `7.3277` | holds (Thurston §6.6) | none |
| `traceSq` | `B=−A` | `tr(−A)²=tr(A)²` | true; `sorry` body | R03 |
| metric instance | closed `Γ` | 4 axioms true, proved in Tau Ceti | true; `sorry` body | R03 |
| §1.3/§6.1 consumed forms | GeometricTopology §7.3 text | states "Margulis lemma" and cusp ends only | not supplied | R04 |

Downstream use: `σ(AB) < max(σ(AA), σ(BB))` (PositivityOfUniversalPairings §9.1), 6 clauses: finite-volume `M=Q_Γ` → KleinianGroups §§1.1, 1.3; real closed geodesics ↔ purely hyperbolic classes → §5.1 and GFKG §1.4; finite multiplicity → `finite_loxodromicClasses`; lexicographic order → `sigma` (Mathlib `Pi.Lex`, `OrderDual`); doubles → §5.3 item 1; arc dichotomy → §5.3 items 2, 5, 6.

Downstream use: geometric convergence of orbifold fillings (§4.3; SurfaceSubgroups §0.12), 6 clauses: cusped `M`, core, `ρ₀` → GeometricTopologyPartII §§1.1, 1.4; filter → Conventions; `Γ_c` → §4.2 with GeometricTopologyPartII §§4.1–4.5; Chabauty → §1.2; pointed GH → §3.2 and LengthSpacesAndPointedLimitsDictionary §1.1; truncation embeddings → §3.3 and GeometricTopologyPartII §1.3.

Downstream use: structure of `hyperbolicVolumes` (§6.3; KleinianGroups §5.1), 5 clauses: the set → KleinianGroups §5.1; compactness input → §6.2 `exists_tendsto_covolume` (defective, R01); strict volume drop → §4.4 and Thurston 6.5.6; cusp count → `cuspCount` (Tau Ceti `IsParabolic`); ordinals → Mathlib `Ordinal.omega0`, `OrderIso`.

Overlap check: I read GeometricallyFiniteKleinianGroups, HyperbolizationOfHakenManifolds, TamenessAndTheCoveringTheorem, SurfaceSubgroupsOfHyperbolicThreeManifolds and GeometricTopologyPartII (open), and KleinianGroups, GeometricTopology and BallQuotientsAndComplexHyperbolicLattices (main). Object search added RandomClosedSetsAndBooleanModels (main) and LatticesInLieGroups (open). The objects shared, with their owners:

- Fell topology: RandomClosedSetsAndBooleanModels (R05).
- Closed-subgroup space and covolume semicontinuity: also LatticesInLieGroups (R05).
- `Hom`-space topology: also GFKG §9.3 (R06).
- Trace, translation length, limit set and elementary groups: GFKG, copied here with credit.
- Thin part: here; Tameness cites §6.1.
- Algebraic/geometric limits and orbifold fillings: here; Hyperbolization §0.3, SurfaceSubgroups §0.12 and VirtualProperties mark their restatements as belonging here.
- Volumes of manifold fillings: GeometricTopologyPartII §4.5 (C07).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | KleinianGroups §§0.1–0.2, 1.1 | yes | yes | action, proper discontinuity |
| §1.3 | GeometricTopology §7.3 | yes | no | Margulis form not stated (R04) |
| §1.3 | GFKG §§1.1, 1.3, 1.5, 2.3 | yes (#7236) | yes | commuting fixed sets in §1.3 |
| §1.3 | KleinianGroups §3.3 | yes | yes | `Γ(2+i)` torsion free |
| §2.2 | GFKG §§1.3, 1.5, 2.3 | yes | yes | Jørgensen: discrete, no finite orbit |
| §2.3 | GFKG §§1.3, 2.3 | yes | yes | |
| §2.4 | KleinianGroups §1.3 | yes | yes | index law |
| §3.1 | KleinianGroups §§0.4, 1.1, 5.2 | yes | yes | `quotient_isFiniteVolumeHyperbolic` is a proposed name (N03) |
| §3.1, §3.3 | GeometricTopology §7.1 | yes | yes | `ℍⁿ/Γ` |
| §3.2 | LengthSpacesAndPointedLimitsDictionary §§1.1, 1.3 | yes (#6314) | yes | definitions verbatim; uniqueness |
| §3.3, §4.1, §5.3 | RiemannianGeometry R4 | yes | yes | item 3: local isometry is a covering |
| §3.5 | KleinianGroups §§1.2–1.3, 2.1, 5.2 | yes | yes | Dirichlet at a free point |
| §4.1 | GeometricTopologyPartII §1.1 | yes (#3784) | yes | item 4 completeness |
| §4.1 | GeometricTopology §1.1 | yes | yes | collars |
| §4.2 | GeometricTopologyPartII §§1.5, 4.1–4.5 | yes | yes | (2,0) Check; coefficient map; Schläfli `t≥1` |
| §4.2, §6.2 | GeometricTopology §§5.2, 7.3 | yes | yes | Dehn filling; Mostow–Prasad |
| §4.3 | GeometricTopologyPartII §§1.3, 4.1–4.3 | yes | yes | Ehresmann–Thurston |
| §4.4 | GeometricTopologyPartII §§1.3, 4.1, 4.5 | yes | yes | |
| §4.4, §6.3 | GeometricTopology §7.3 | yes | yes | 2.0298; Mostow–Prasad |
| §5.1 | KleinianGroups §§0.1–0.2, 1.1–1.3 | yes | yes | |
| §5.1, §6.1 | GeometricTopology §§7.3, 7.3.1 | yes | partly | cusp metric yes; thin-part form no (R04) |
| §5.1 | GFKG §§1.1, 1.3–1.4 | yes | yes | |
| §5.1 | HomogeneousDynamics §1.5 | yes (#7159) | yes | lattices of `G₃` finitely generated |
| §5.1 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | eigenvalue form of Selberg, finitely generated subgroup of `GL_ι(F)`; covers `Γ̃ ≤ SL(2, ℂ)` |
| §5.3 | GeometricTopology §1.1 | yes | no | doubles are §1.3 (R04) |
| §5.3 | GeometricTopology §§7.1, 7.3.1 | yes | yes | |
| §5.3, §5.4 | GFKG §1.4 | yes | yes | closed geodesics ↔ classes |
| §6.1 | KleinianGroups §5.2 | yes | yes | |
| §6.3 | KleinianGroups §§5.1–5.2 | yes | yes | `hyperbolicVolumes` |
| §6.3 | GeometricTopologyPartII §§4.3–4.5 | yes | yes | |

- Source locators checked against the text: 22 in Thurston's notes, plus the example after 5.8.2 and the one closing §5.12; 6 in Calegari–Freedman–Walker (Definition 5.3, Warning, Lemma 5.4, (5.2.1)–(5.2.3), Theorem 5.5, opening of §5.3).
- Library declarations opened at the pins: Mathlib `ClosedSubgroup`, `TopologicalSpace.vietoris` and `CompactSpace (Set α)`. Tau Ceti `UpperHalfSpace.basePoint`, `Subgroup.IsTorsionFreeKleinian`, `Subgroup.IsCofiniteKleinian`, `IsIsometricSMul PSL(2, ℂ) (UpperHalfSpace ℂ)`, `MulAction.orbitRel.Quotient.instPseudoMetricSpace`, `dist_mk_mk_eq_zero_iff`, `TauCeti.Slope`, `TauCeti.DehnFilling`. There is no `IsVirtuallyAbelian` in Mathlib.
- Cross-roadmap citations resolved: 30 rows above, against main and the heads of #3784, #6314, #7159 and #7236.
- Automatic checks: the dependency check found 54 roadmaps, 184 edges, 0 problems. The section check gave 29 unresolved lines, all open-PR suppliers, set aside.
- Elaboration: `Suggested.lean` gives `sorry` warnings only. `#check @` of 51 declarations compared with the README; only `exists_tendsto_covolume` differs (R01).
