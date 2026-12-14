# Review of GeometricQuantization (pull request #4352 at 36aec1b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 94 lines changed since `ee83a0b`: accepted, with no finding. The change is a merge of `main`, which brings the new sections 3.5 and 6.12 (text moved out of 3.2 and 6.5) and layer-style supplier citations; the pull request reapplied its rename to the one new line that needed it, and against `main` the folder's diff is still the rename alone. The moved statements, their dependency lines and every changed supplier citation check out. Two small corrections, neither blocking: one carried over, on mathematics this rename did not write, and one on a supplier label in untouched text; there is no format note, and two points are left for a human (the terminology and one licence question).

## C01 — Mathematics the rename did not write: in the last Check of §3.2 (README lines 462–463) the test `exp(2πiμ)=1` is the criterion only at ℏ=1, which the bullet does not say

The pull request changed only the nouns of this bullet. Section 3.2 states the criterion as `λ(exp(tξ))=exp(it μ₀(ξ)/ℏ)`, so on a point orbit of Circle the condition is `exp(2πiμ/ℏ)=1`: at ℏ=1/2 the momentum 1/2 gives `exp(2πi)=1` and the character z, and does not fail. The two Checks before it say "With ℏ=1" or "and ℏ=1"; this one would read correctly with the same words, or with μ/ℏ in the exponent. It does not block this rename and is better made in a separate pull request.

## C02 — The dependency line of §5.3 (README line 916) cites "ComplexKahlerGeometry K7.2's flat complex torus", but K7.2 is not where that roadmap has complex tori

A reader who follows the label lands on the tautological bundles of projective space. In ComplexKahlerGeometry the units labelled K7.2 are §§7.2–7.5 (tautological bundles and the Fubini–Study form, projective cohomology, the incidence blowup, the rational quartic); complex tori are §7.6, in the same Layer 7 (K7). The line was not changed by this pull request and the supplier does state what §5.3 uses; citing "ComplexKahlerGeometry §7.6" or "K7's complex tori" would point at it. Better made in a separate pull request.

## Previous findings

- C01 (small correction) — not repaired, and not expected in this pull request: "momenta 0 and 1 give characters 1 and z, whereas momentum 1/2 fails exp(2πiμ)=1." Raised again as C01.

The previous report had no finding (R).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.5 (new): coroot periods `μ₀(ι(α∨))/ℏ` detect ordinary integrality; a central shift changes the §3.2 test only | SU(2) radius 1/2, ℏ=1; U(2) eigenvalues (a,b), shift by central c | SU(2): period 1, degree 1, integral. U(2): period (a−b)/ℏ before and after the shift; equivariant test a/ℏ, b/ℏ becomes (a+c)/ℏ, (b+c)/ℏ | holds | none |
| §6.12 (new): `m_n(λ)=Σ_B m_{n,B}(λ)`, each term a Riemann–Roch contribution of a component | doubled circle on ℂP¹ with O(n); free level; empty level | reduced space [point/μ₂], one component: index (1+1)/2=1 on even weights, (1−1)/2=0 on odd; multiplicities 1 and 0. Empty level: 0=0 | holds | none |
| §6.12 against Meinrenken Theorem 2.1 | regular value, torus | source: multiplicity equals the orbifold Riemann–Roch integral over the inertia orbifold of the reduced space, for large multiples, and with multiple 1 when the group is abelian | README's "sufficiently large n" is supported (weaker than the source in the torus case) | none |
| §3.2 last Check (touched by C01) | Circle point orbit, μ=0, 1, 1/2 at ℏ=1 and ℏ=1/2 | ℏ=1: exp(2πiμ)=1, 1, −1. ℏ=1/2: exp(2πiμ/ℏ)=1, 1, 1; μ=1/2 gives z | holds at ℏ=1 only | C01 |
| Dependency lines after the move | §3.2, §3.3, §3.4, §3.5; §6.5–§6.9, §6.12 | 3.5 needs 3.2 and 3.3; 3.4 needs 3.1–3.3 and 3.5; 3.2 no longer needs 3.3. 6.12 needs 6.5–6.8; 6.9 needs 6.5–6.8 and 6.12; 6.5 needs nothing after it | 0 cycles; `m_{n,B}` used in 6.9 only, defined in 6.12 | none |
| Rename complete at the merged head | every "moment" in README and `Suggested.lean` | 12 lines without "momentum": 11 name Tau Ceti declarations or the file `MomentMap.lean`, 1 is the kept anchor of 6.1; "momentum shift" in the new §3.5 | holds | none |

The rows for untouched statements stand as in the previous review, of `ee83a0b`.

Supplier citations of every `*Needs:*` line of the README, one row per section and cited roadmap, each resolved at this head (these folders are `main`'s text with the rename). Sections 3.5 and 6.12 cite no roadmap.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SmoothBundlesConnections Layers 2–5 and §§B6.3–B6.5 | yes | yes | associated bundles, connections, curvature, transport; B6.3 rank-one Chern–Weil, B6.4 flat circle bundles, B6.5 fixed-curvature torsor |
| 1.1 | CotangentLagrangian Layer 1 | yes | yes | intrinsic cotangent phase space, §§1.1–1.4 |
| 1.1 | DifferentialGeometry Layers 5–8 | yes | yes | integration and Stokes, de Rham complex, Mayer–Vietoris, de Rham theorem |
| 2.1 | DifferentialGeometry §1.4 | yes | yes | item 1.4, Cartan calculus |
| 2.1 | SmoothBundlesConnections Layers 3 and 4 | yes | yes | connections; curvature and gauge |
| 2.2 | SmoothBundlesConnections B2.2/B2.4 | yes | yes | Hilbert space of square-integrable sections; measures from smooth densities |
| 2.2 | ConvexityToric Layer 4 | yes | yes | §4.1 Liouville measure of `ω^n/n!` |
| 2.2 | SelfAdjointSpectralTheory SA-A21, SA-A22, SA-C39–SA-C42 | yes | yes | von Neumann criterion; difference-quotient generator comparison; graph cores and extension from a core |
| 2.2 | DifferentialGeometry Layers 3 and 5 | yes | yes | flows; integration and Stokes |
| 2.3 | HamiltonianReduction R1 | yes | yes | R1.3 momentum maps, R1.4 equivariance defect |
| 2.3 | LieGroups Layers 4–5 | yes | yes | Lie's third theorem and integration of homomorphisms; simply connected covers |
| 2.3 | SmoothBundlesConnections Layer 4 | yes | yes | B4.2: constant central gauge acts trivially on connections |
| 2.3 | DifferentialGeometry Layers 3–4 | yes | yes | flows; distributions and Frobenius |
| 3.1 | SmoothBundlesConnections B1.4/B2.1 | yes | yes | slices, quotients and homogeneous spaces; associated bundles |
| 3.1 | LieGroups Layers 0–5 | yes | yes | exponential, Ad, closed subgroups, Lie functor, covers |
| 3.1 | ComplexKahlerGeometry K3 | yes | yes | holomorphic functions on a compact connected complex manifold are constant |
| 3.2 | HamiltonianReduction R2 | yes | yes | R2.1–R2.2 coadjoint orbit and its KKS form; R2.3 real root data |
| 3.2 | LieGroups Layer 6 | yes | yes | maximal tori; §6.6 rank-one representatives |
| 3.2 | ConvexityToric Layer 1 | yes | yes | §1.1: Λ_Z, characters as (1/i)dχ, perfect pairing |
| 3.2 | SchubertGeometry S9.7 | yes | yes | §9.7 moment–Morse comparison with root-oriented cells |
| 3.3 | SchubertGeometry S9.1/S9.7 | yes | yes | §9.1 flag specializations; §9.7; its consumer line names this roadmap's §§3.3–3.4 |
| 3.3 | HamiltonianReduction R2/R2a | yes | yes | KKS form; R2a.2 root planes, R2a.4 CW model of the orbit |
| 3.3 | LieGroups Layers 6–8 | yes | yes | maximal tori, complexification, §8.3 two Borel conventions, minimal-parabolic ℙ¹ fibration |
| 3.3 | AlgebraicTopology Stages 4–6 | yes | yes | §4.3 cellular comparison at chain level; Stages 5–6 as numbered §§5.x, 6.x |
| 3.3 | ComplexKahlerGeometry K1/K2/K4/K5b.1/K6.1 | yes | yes | type calculus, Dolbeault, bundles and §4.5 Picard groups, §5.10 Dolbeault Hodge, §6.3 Kähler Hodge |
| 3.3 | ComplexComparisonPartII C0.3/C5.1/C5.4 | yes | yes | bundles and locally free modules; ordinary comparison; cycle integration and Chern normalisation |
| 3.4 | LieGroups Layers 5–8 | yes | yes | covers, compact root datum and rank-one representatives, complexification |
| 3.4 | ConvexityToric Layer 1 | yes | yes | restriction dual to inclusion; quotient lattices |
| 3.4 | HamiltonianReduction R2 | yes | yes | R2.6 model orbits |
| 4.1 | DifferentialGeometry §4.3 and §5.4 | yes | yes | items 4.3 local Frobenius and 5.4 homotopy operator |
| 4.1 | ComplexKahlerGeometry K1/K2/K4 | yes | yes | complex structures, Dolbeault calculus, holomorphic bundles |
| 4.2 | LieGroupoidsPoisson §G4.1 and §G4.2 | yes | yes | Poisson bivectors; Poisson maps and the symplectic case |
| 4.3 | SmoothBundlesConnections Layer 5 | yes | yes | B5.2 holonomy and flat connections |
| 4.3 | DifferentialGeometry Layer 4 | yes | yes | distributions, Frobenius and leaves |
| 4.3 | ComplexKahlerGeometry K4 | yes | yes | holomorphic and Hermitian bundles |
| 5.1 | DifferentialGeometry Layer 5 | yes | yes | integration |
| 5.1 | CotangentLagrangian Layer 1 | yes | yes | cotangent bundle and canonical forms |
| 5.1 | SmoothBundlesConnections Layer 2 | yes | yes | B2.2 square-integrable sections |
| 5.2 | ComplexKahlerGeometry K7.1–K7.2 | yes | yes | projective charts; tautological bundles and Fubini–Study form |
| 5.2 | LieGroups Layer 8 | yes | yes | Borel–Weil |
| 5.3 | ComplexKahlerGeometry K7.2 | yes | in Layer 7, under another unit | complex tori are §7.6 (K7); the units labelled K7.2 are the projective ones (C02) |
| 6.1 | ComplexKahlerGeometry K4/K5b.1 | yes | yes | bundles; compact Dolbeault Hodge theory |
| 6.1 | IndexTheory I8.4 | yes | yes | §8.4: `(g·s)(x)=g_E s(g⁻¹x)` |
| 6.1 | CompactGroups (character projections) | yes | yes | §5.5 isotypic decomposition, §6.4 isotypic projectors; cited without a section number |
| 6.2 | ComplexKahlerGeometry K4/K5b.1/K6.0/K7 | yes | yes | §6.1 local Kähler and curvature identities; Layer 7 examples |
| 6.2 | ComplexComparisonPartII C1.7–C1.9 | yes | yes | twisting sheaves, Serre's analytic theorems, coherent GAGA |
| 6.2 | IndexTheory I6/I7.3/I8.4 | yes | yes | cohomological formula; Dolbeault operator and Hirzebruch–Riemann–Roch; group actions |
| 6.3 | CompactGroups (circle Fourier, character projections) | yes | yes | circle block of model n is the line of `z⁻ⁿ`; cited without a section number |
| 6.3 | ConvexityToric Layer 1 | yes | yes | period lattice |
| 6.3a | ComplexKahlerGeometry K4/K5b.1/K6.0 | yes | yes | as for 6.2 |
| 6.3a | IndexTheory I6/I7.3/I8.2 | yes | yes | §8.2 heat-kernel trace |
| 6.3a | PseudodifferentialOperators P1–P2 | yes | yes | Layers 1 and 2: differential operators and symbols; asymptotic expansions |
| 6.3a | CompactGroups (Haar characters) | yes | yes | Layer 0 Haar measure, Layer 6 characters |
| 6.4 | ConvexityToric Layer 4 | yes | yes | Liouville pushforward measure |
| 6.5 | HamiltonianReduction R3 | yes | yes | R3.0a regular reduction, R3.0e locally free levels |
| 6.5 | Orbifolds Layers 4–5 | yes | yes | orbibundles, weighted integration |
| 6.5 | ConvexityToric Layer 4 | yes | yes | chamber density with finite generic stabilizers |
| 6.6 | LieGroups Layers 6–7 | yes | yes | maximal tori; complexification |
| 6.6 | ConvexityToric Layer 1 | yes | yes | lattices |
| 6.6 | DifferentialGeometry Layer 3 | yes | yes | flows |
| 6.6 | ComplexKahlerGeometry K3/K4/K7 | yes | yes | analytic germs; bundles; examples |
| 6.6 | HamiltonianReduction R3 | yes | yes | regular and locally free reduction |
| 6.6 | Orbifolds Layers 1, 2, 4 | yes | yes | presentations, charts, orbibundles |
| 6.7 | ConvexityToric Layer 3 | yes | yes | §3.1 negative-gradient semiflow of ‖μ‖² and its convergence |
| 6.7 | ComplexKahlerGeometry K3 | yes | yes | locally bounded holomorphic functions extend across a subvariety |
| 6.8 | Orbifolds Layers 4–5 | yes | yes | forms and weighted integration |
| 6.8 | ComplexKahlerGeometry K5a/K5b/K6.0 | yes | yes | Sobolev scale and Hodge theory; Hermitian identities; Kähler identities |
| 6.8 | IndexTheory I6/I7.3 | yes | yes | smooth index formula and Dolbeault operator |
| 6.8 | PseudodifferentialOperators P1–P2 | yes | yes | operators and symbols |
| 6.9 | ConvexityToric Layer 4 | yes | yes | §4.2 chamberwise density |
| 6.10 | LieGroups Layer 6 | yes | yes | maximal tori |
| 6.10 | ConvexityToric Layer 1 | yes | yes | restriction and quotient lattices |
| 6.10 | SmoothBundlesConnections B1.4 | yes | yes | quotient by a closed subgroup |
| 6.11 | ComplexKahlerGeometry K7.2 | yes | yes | §7.2 sections of O(k) as homogeneous polynomials |

ConvexityToric says that its labels T1–T5 denote its five layers, so the remaining "T1", "T3", "T4" in the README's prose name the same units.

- Change since `ee83a0b`: `README.md` only (55 insertions, 39 deletions), all of it text now on `main`; `Suggested.lean`, `PROGRESS.md`, `STATUS.md` and the library pins unchanged. Against `main` the folder's diff is `README.md` (98 lines) and `Suggested.lean` (8 lines), every line a change of the renamed word or the anchor of 6.1.
- Source locators checked against the text: 2. Meinrenken Theorem 2.1 is on printed p. 5 (Meinrenken line 181, v2) and equations (17)–(21) on pp. 6–7 (Meinrenken lines 219–240); both as the README cites them.
- Library declarations opened at the pin: `IsMomentMap.momentCocycle_eq` and `IsMomentMap.momentCocycle_mem_twoCocycle` are named in `TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean` as the README has them. No changed passage names a new one.
- Cross-roadmap citations resolved: 74 rows above, all found; none found nowhere; one names the wrong unit of its layer (C02).
- Record: 6 layers at the merge base, 6 at the head; 0 layers or items removed; 0 Lean declarations removed, added or restated. §3.5 and §6.12 are new ids from `main`; no id changed its subject.
- Outside the folder: against `main` the pull request changes 24 files, all in the sixteen roadmap folders and the SymplecticGeometry index it names; nothing else.
- Pull-request text against this head: title and description agree with it (a rename of roadmaps on `main`; 0 sections removed or renumbered by it, 0 Lean declarations changed, 0 suppliers added or dropped). The description's promise to merge `main` and reapply the rename to new lines is what this head does. One other open pull request touches this roadmap and merges cleanly.
- Dependency check: `depcheck: 24 roadmaps, 106 edges, 0 problem(s)`; no UPWARD or CYCLE line. Elaboration of `TauCetiRoadmap/GeometricQuantization/Suggested.lean`: one warning, `declaration uses sorry` at line 93; no `set_option`.

Overlap check: read HamiltonianReduction, ConvexityToric, SymplecticGeometry (index); the momentum map and its cocycle are Tau Ceti's, the group-level defect is HamiltonianReduction R1's, the norm-square flow and the Duistermaat–Heckman measure are ConvexityToric Layers 3 and 4's; this roadmap cites each and the change moves no ownership.

Source independence: changed passages only; 2 passages (§3.5, §6.12) compared with 1 source (Meinrenken), none shared; most-cited work Sjamaar1995, named 9 times in the README; contents not compared (the change adds sections, no layer, and reorders none). Graham–Vogan could not be read.

Research link: Layer 6 states the torus multiplicity asymptotics and the regular-chamber case of quantization commuting with reduction, after Sjamaar (alg-geom/9304004), Meinrenken (alg-geom/9405014), Meinrenken–Sjamaar and Vergne (arXiv 1612.04651); Layer 3 uses Graham–Vogan's orbit data. Rests on the README's references and the three texts read.

## Not verifiable

- Graham–Vogan, Definition 6.4, p. 37 (cited in §3.2, whose last paragraph the change shortened): the README links a copy on a personal page that the sources service does not accept as shown to be an author's page; not read. The sentence carrying the locator is unchanged.

Automatic checks set aside as false positives: the scan for leftover HTML anchor tags flags the line before the heading of 6.1. It is the old anchor of a retitled heading, which is the permitted use; the scan allows it only when another roadmap is found linking to the old id, and none does yet, but the line protects outside links all the same.

## Source issues

- none

## For the human reviewers

- Terminology: the README's prose now says "momentum map" while the Tau Ceti declarations it names keep `IsMomentMap`, `momentCocycle` and `MomentMap.lean`; Sjamaar's text uses "momentum map", Vergne's and Meinrenken's "moment map". Whether the project adopts the term is a human's choice.
- Licence: the README's link for Graham–Vogan is `math.mit.edu/~dav/quant.pdf`, described there as an author manuscript; the sources service could not classify the host as an author's page.
