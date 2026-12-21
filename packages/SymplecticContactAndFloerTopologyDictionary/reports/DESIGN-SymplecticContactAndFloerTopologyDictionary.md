# DESIGN-SymplecticContactAndFloerTopologyDictionary: report

## What the design covers

`design/README.md` and `design/plan.json` plan the roadmap `SymplecticContactAndFloerTopologyDictionary`
in ten layers and 39 sections (targets), from the baseline Mathlib
`9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`.

- Layers 1–3, the capacity strand: model domains and the ellipsoid sequence `N_k` (§1.1); intrinsic,
  relative and `k`-normalized capacities (§1.2); Gromov width (§1.3), cylindrical capacity (§1.4),
  Hofer–Zehnder capacity (§1.5); generalized closed characteristics (§2.1), the
  Ekeland–Hofer–Zehnder capacity (§2.2), the Fadell–Rabinowitz index (§2.3), the `H^{1/2}` loop
  space with Ekeland–Hofer's group and pseudo-index (§2.4), the Ekeland–Hofer capacities (§2.5);
  ellipsoid embedding functions (§3.1), full fillings (§3.2), infinite staircases (§3.3) and the
  stabilized function (§3.4).
- Layer 4: relative Euler numbers over surfaces with boundary (§4.1), weighted links and relative
  classes (§4.2), relative first Chern numbers for an arbitrary complex bundle (§4.3).
- Layers 5–7, the Legendrian strand: Legendrian links in `(ℝ³, ker(dz − y dx))`, projections and
  Reeb chords (§5.1), rotation and Thurston–Bennequin numbers (§5.2), Maslov potentials and degrees
  (§5.3), the Chekanov–Eliashberg algebra (§5.4), augmentations and the augmentation variety (§5.5);
  exact Lagrangian cobordisms and fillings (§6.1), compressing disks and disk surgery (§6.2),
  merodromies (§6.3); Liouville manifolds in general (§7.1) and pseudoholomorphic polygons with
  noncompact boundary conditions (§7.2).
- Layers 8–10, the monopole strand: rational homology three-spheres (§8.1), three-dimensional Spinᶜ
  structures (§8.2), configurations, gauge group and global Coulomb slice (§8.3), the
  Chern–Simons–Dirac functional (§8.4), the blown-up configuration space (§8.5); blown-up gradient,
  perturbations and critical points (§9.1), trajectory moduli spaces (§9.2), the three monopole
  Floer complexes (§9.3) and groups (§9.4); the equivariant Conley index (§10.1), equivariant
  graded suspension categories (§10.2), the Seiberg–Witten Floer homotopy type with its `Pin(2)`
  and `S¹ × ℤ/p` versions (§10.3).

Every research theorem (nonsqueezing, capacity axioms of `c_HZ` and the `c_k`, Clarke duality,
Legendrian invariance, `∂² = 0`, invariance of monopole Floer homology and of `SWF`) is cited and
enters only as a hypothesis. The filed "Why it matters" section gives no end-goal theorem, so the
Summary names no headline theorem; its three bulleted facts are consequences of the definitions
proved in the sections (the ellipsoid period computation, the gauge change of the functional, and
the boundary behaviour of trajectories).

No Suggested.lean is part of this job. The README writes no backticked Lean name of this roadmap's
own; the names in `plan.json` are proposals.

## Adversarial pass

One row per section. "Wrong variant" is a plausible misdefinition that a Check separates.

| § | Statement | Instances tried | Computed values | Outcome |
|---|---|---|---|---|
| 1.1 | Model domains, `N_k`, volume | `E(1, x)`, `B⁴(r)`, `N_k(1, 2)`, ball, cylinder; wrong variant: radius-indexed ellipsoids | `vol E(1, x) = x/2`; `vol B⁴(r) = (πr²)²/2`; `N_k(1,2) = 1,2,2,3,4,4,5,6,6`; `N_k(ball) = ⌈k/n⌉πr²`; `N_k(cyl) = kπr²` | kept; source of `N_k` corrected to GH18 §1 and ABE25 §1 (EH90 is uncertified) |
| 1.2 | Capacities: intrinsic, relative, normalized, `k`-normalized | unitary maps; the in-radius function `πρ(A)²` under `S(x₁+iy₁, z₂) = (2x₁ + iy₁/2, z₂)` | `ρ(S(B(1))) = 1/2`, so monotonicity would give `π ≤ π/4`: not a capacity; CHLS07 normalization times `π` | kept |
| 1.3 | Gromov width | `B²(r)`; scaling | `w(B²(r)) = πr²` by area; `w(M, sω) = s w(M, ω)` | kept |
| 1.4 | Cylindrical capacity | `P(a)`, `E(a)`, dimension two | `c_Z(P(a)) ≤ min a_j` via a permutation; `c_Z(B²(r)) = πr²` | kept |
| 1.5 | Hofer–Zehnder capacity | radial `F = f(π|z|²)`; annulus `{1<|z|<2}`; simple Hamiltonians | `X_F = 2πf′(y∂_x − x∂_y)`, period `1/|f′| > 1`; contractible capacity `∞` vs `c_HZ ≤ 4π` | kept |
| 2.1 | Generalized closed characteristics, action | Hopf circles; ellipsoid flow `e^{2πit/a_j}`; polydisc face loop; wrong variant `γ̇ ∈ −JN_K` | action `πr²`; ellipsoid action = period ∈ `{m a_j}`; face loop action `π`; the wrong sign makes all actions negative | kept |
| 2.2 | `c_EHZ` | `Ē(1,2)`, ball, `P̄(π,π)`; Viterbo's inequality | `c_EHZ(Ē(a)) = min a_j`; `≤ π` on the polydisc; width satisfies `(πr²)ⁿ/n! ≤ vol K` | added the Viterbo check (HKO26 Theorem 1.3 cited) |
| 2.3 | Fadell–Rabinowitz index | free orbit; weighted sphere in `ℂᵏ`; `S¹/(ℤ/2)` with `ℚ` and `ℤ`; GR24's `max{k : c*(u^k) ≠ 0}` | `1`; `k`; `1` rationally, `∞` integrally (`u` pulls back to the nonzero class of `H²(ℝP^∞; ℤ)`); GR24's form gives `k − 1` | kept `sup{k ≥ 1 : c*(u^{k−1}) ≠ 0}`, doubt recorded |
| 2.4 | Loop space, `A_H`, `Γ_H`, pseudo-index | single modes; `S⁺`; filed form `h(ξ) ∩ S⁺` | `A₀ = πk|x_k|²` = action of §2.1; `A₀ = ½` on `S⁺`; stabilizer `ℤ/k` | both pseudo-index forms recorded |
| 2.5 | Ekeland–Hofer capacities | ball, cylinder, ellipsoid with cited values; `H_s(z) = s²H(z/s)` | `c_k(B(r)) = ⌈k/n⌉πr²` (so `c_{n+1} = 2πr²`); `c_k(Z(r)) = kπr²`; `c₁(Ē(a)) = min a_j` | kept |
| 3.1 | Ellipsoid embedding function | ball `E(1,1)`; MS12's convention | `√x ≤ c(x) ≤ x`, both `1` at `x = 1`; `c_X(1) = 1/w(X)`; MS12's `c(a) = c_{E(1,1)}(a)` | kept |
| 3.2 | Full filling | `E(1, x)` in `X`; polydisc `P(1,1)` | fills iff `c_X(x) = (x/(2 vol X))^{1/2}`; balls in `P(1,1)` have volume ≤ `1/2 < 1` | kept |
| 3.3 | Infinite staircase | model on `[1, 2)`; function with a corner at every integer | model staircase-shaped, `a_acc = 2`, limit `1 + Σ_{k even} 2^{−k−1} = 5/3`; integer corners: infinite staircase in CGHMP's sense, not staircase-shaped | CGHMP general stated, filed form beside it |
| 3.4 | Stabilized function | `N = 0`; ball | `c_{X×ℂ^N} ≤ c_X`; ball `≤ x` | kept |
| 4.1 | Relative Euler / Chern number | disc with `z^d`, `z̄`; twist of degree `d` | `e = d`; `−1`; adds `d` | added as its own section |
| 4.2 | Weighted links, `H₂(M, α, β)` | unknot in `S³`; `S¹×{p} ⊂ S¹×S²` | one class (Seifert disc); empty since `[α] ≠ 0` | added |
| 4.3 | Relative first Chern number | trivial cylinder; unit disc in `ℂ` with two trivializations; `L ⊕ ℂ^{r−1}` | `0`; `0` vs `1` (not a function of `Z` alone); equal to `L`'s | general bundle form |
| 5.1 | Legendrian links, chords | standard unknot `z = ±(1−x²)^{3/2}` | Lagrangian projection `y = ∓3x(1−x²)^{1/2}`, one chord at `x = 0`, length `2` | kept |
| 5.2 | `rot`, `tb` | unknot; zigzag; wrong variant: front writhe without cusp term | `tb = −1`, `rot = 0`; zigzag `tb − 1`, `rot ± 1`; writhe alone `0` | kept |
| 5.3 | Maslov potentials, degrees | unknot; component of rotation `ρ` with one base point | chord degree `1 − 0 + 1 − 1 = 1`; base point degree `−2ρ` | base-pointed form added beside the filed `ℤ/2r` form |
| 5.4 | Chekanov–Eliashberg algebra | unknot with one base point; `t = 1` | `∂a = 1 + t^{−1}`, `∂² = 0`; `∂a = 2` over `ℤ` | kept; filed `t^{±1}` fixed to `t^{−1}` in EN18's conventions |
| 5.5 | Augmentations | unknot over `𝔽₂` and over fields of other characteristic; `t = 1` over `ℚ`; `rot ≠ 0` | unique `ε(t) = 1` resp. `−1`; none; none | added |
| 6.1 | Exact Lagrangian cobordisms, fillings | trivial cylinder; filling cut at its end | constant primitive; compact surface bounded by `{T} × Λ` | added |
| 6.2 | Compressing disks, disk surgery | model `π = xy`, `A_σ` | `A_{σ₊} ∪ A_{σ₋} = {|x| = |y| = √ε}`; circle class `(1, −1)`; Lagrangian by the moment map `½(|x|² − |y|²)` | kept |
| 6.3 | Merodromy | disc with two marked points; reframing by `s` | `A_η = v₁/v₂`; factor `s` or `s^{−1}` per end | relative homology of the arcs, filed `H₁(L, T)` as a translation |
| 7.1 | Liouville manifolds | `ℂⁿ`; `T*M`; `T*ℝ`; symplectization; open disc; products | `ℂⁿ` finite type; `T*M` finite type iff `M` compact; `T*ℝ` not, no domain meets its zero section; symplectization contains no domain; disc flow `re^{t/2}` leaves at `t = 2 log(1/r)` | filed Check 4 corrected |
| 7.2 | Pseudoholomorphic polygons | strip; triangle in `ℂ`; exact `L_i` | `dim R_{k+1} = k − 2`; energy = area; `E = Σ_j (f_{j−1} − f_j)(x_j)` | kept |
| 8.1 | Rational homology spheres | `S³`, `L(p,q)`, Poincaré sphere, `S¹×S²`, `T³` | first three yes (`H₁` finite), last two no | added |
| 8.2 | Spinᶜ structures in dimension three | Clifford algebra `Cl₃` | `(e₁e₂e₃)² = 1`, central, so the normalization chooses one of two modules | added |
| 8.3 | Configurations, gauge group, Coulomb slice | reducible/irreducible stabilizers; `e^f`; `d*(a − dGd*a)` | constant circle / trivial; `G°` free; `0` | kept |
| 8.4 | Chern–Simons–Dirac functional | `L(B₀, 0)`; flat `B₀`; gauge change; first variation | `0`; conversion factor `1`; `2π²([u] ∪ c₁(s))[Y]`; `δL = ½⟨c, ∗F_{B^t}⟩`, gradient `½∗F_{B^t}`, which is LM18's `∗da` | kept |
| 8.5 | Blown-up configuration space | blow-down; reducible fibre | bijection on `r > 0`; boundary fibre the projective space of sections | kept |
| 9.1 | Blown-up gradient, critical points | `b₁ = 0`, `q = 0`; eigenvalue multiplicity `m` | one point per eigenvalue (KMOS07 Example 4.2.1); `ℂP^{m−1}`; `ṙ ≈ −λr` | added |
| 9.2 | Trajectory moduli spaces | two eigenvectors `λ₁ > λ₂`; `r` near reducibles; PSC metric | `ψ(t)` runs `φ₁ → φ₂`; `r ∼ e^{−λt}` forbids the two irreducible cases (KMOS07 Remark 4.5.1); Lichnerowicz excludes irreducibles | kept |
| 9.3 | The three complexes | `C^o = 0`; LM18 (54) mod 2 | reduced formulas with `∂^u_s ∂̄^s_u`; agrees with KMOS07 Definition 4.12 | filed Check 1 corrected |
| 9.4 | Monopole Floer homology | exactness; `S³` | `im j ≅ ȞM/im i`; `ȞM(S³)` lives in gradings `≥ [ξ₋]`, `ĤM(S³)` in `≤ [ξ₋] − 1`, so `j = 0` | `HM_red(S³) = 0` derived from KMOS07 Proposition 3.1 |
| 10.1 | Equivariant Conley index | empty set; hyperbolic linear flow; Morse critical point under `−∇f`; fixed points; wrong variant: the upward flow `+∇f` | point; `(V⁻)⁺`; `S^k`, `k` the Morse index; `(N^G, L^G)` an index pair and `(N/L)^G = N^G/L^G`; the upward flow gives `S^{n−k}` | added, on locally compact Hausdorff `G`-spaces (triage D9); index-pair conditions checked against Man03 §5 |
| 10.2 | Equivariant graded suspension categories | `(V_i⁺ ∧ X, q + e_i)`; `(S⁰,0,½)` vs `(S⁰,0,0)`; trivial `G` | `≅ (X, q)`; no morphisms; Spanier–Whitehead category of finite complexes | added |
| 10.3 | Seiberg–Witten Floer homotopy type | `S³`; fixed points; lowering `λ` | `SWF(S³) = (S⁰, 0, 0)`; fixed part `((V^0_λ)^{S¹})⁺`; object unchanged | kept |

## Notions moved down

Each of these is used by a filed definition and is stated in a section of its own before its first
use, as the filed rule "No gaps" asks.

- Model domains and `N_k` (§1.1) and capacity axioms (§1.2), used by §§1.3–3.4.
- Generalized closed characteristics (§2.1) out of the filed `c_EHZ`; the Fadell–Rabinowitz index
  (§2.3) and the loop space with `Γ_H` (§2.4) out of the filed Ekeland–Hofer capacity.
- Relative Euler numbers (§4.1) and weighted links with relative classes (§4.2) out of the filed
  relative first Chern number.
- Legendrian links and chords (§5.1) and `rot`/`tb` (§5.2) out of the filed Maslov potential;
  augmentations (§5.5), named by the filed merodromy's Needs.
- Exact Lagrangian cobordisms and fillings (§6.1) out of the filed disk surgery and merodromy.
- Rational homology spheres (§8.1) and three-dimensional Spinᶜ structures (§8.2) out of the filed
  configuration space and `SWF`.
- Critical points and perturbations (§9.1) out of the filed trajectory moduli spaces.
- The equivariant Conley index (§10.1) and graded suspension categories (§10.2) out of the filed
  `SWF`.

## Proposed Part IIs

`SymplecticContactAndFloerTopologyDictionaryPartII`, consuming this roadmap, would prove what is
cited here: the capacity axioms of `c_HZ` and of the `c_k` with `c_k(Ē(a)) = N_k(a)` and
`c_k(P̄(a)) = k min a_j`; Clarke duality and `c_EHZ = c_HZ = c₁` on convex bodies; `∂² = 0` and the
stable tame invariance of the Chekanov–Eliashberg algebra; the Hamiltonian-isotopy properties of
disk surgery; and the identification of merodromies with cluster `A`-coordinates. A separate
`MonopoleFloerHomologyPartII` would prove `∂² = 0` and invariance for the three complexes, the
existence of equivariant index pairs and invariance of `SWF`, and LM18 Theorem 1.2.1. Neither is
required by the filed text.

## Gaps

`plan.json` lists five gaps, each planned in this roadmap (supplier
`SymplecticContactAndFloerTopologyDictionary`), each in a section that says where it belongs:

| slug | section | belongs with | needed by |
|---|---|---|---|
| `relative-euler-number` | §4.1 | CharacteristicClasses §§2.2–2.3 | 4.3 |
| `weighted-links-relative-classes` | §4.2 | orbit sets of a three-dimensional Floer theory | 4.3 |
| `rational-homology-spheres` | §8.1 | AlgebraicTopology §§6.4–6.5 | 8.3, 8.4, 10.3 |
| `equivariant-conley-index` | §10.1 | dynamics of flows | 10.3 |
| `equivariant-graded-suspension-categories` | §10.2 | GeneralizedCohomology §2.4 | 10.3 |

None names a supplier other than this roadmap. The open roadmap EmbeddedContactHomologyDictionary
states orbit sets, relative classes and the relative first Chern number (its §§1.3, 1.4, 3.1) but
is not on main, so the gap is planned here.

## Sources

Manifest `sources.toml`: 34 entries, `tauceti-roadmap sources check`: `0 problem(s)`. Every entry is
cited in the README and listed in References, and every `cited_for` names the new sections.

Added in this job: GR24 (arXiv 2412.09555v1, certified), Hut14 (arXiv 1303.5789v2, certified), GPS20
(arXiv 1706.03152v3, certified), KM07 (uncertified, entered by hand: no open copy).

Locators corrected: Lin18 (triage's "Definition 4.2.1" does not exist in the text; the definitions
are Chapter 2 §1, Definitions 1.1–1.2, and the complexes Chapter 3 §2); the `N_k` attribution of
§1.1 now cites GH18 §1 and ABE25 §1 rather than EH90.

### Sources not readable

- KM07 (Kronheimer–Mrowka, *Monopoles and Three-Manifolds*, doi:10.1017/CBO9780511543111): the
  landing page is on a host in no licence class; cited by locator (Definition 22.1.3) for the
  integral signs of `∂̂` and `∂̄` only.
- EH90, FR78, Che02, HZ94: paywalled, uncertified, cited by locator.

## Dependency check

```text
$ tauceti-roadmap … gate --candidate packages/SymplecticContactAndFloerTopologyDictionary/design/README.md --only SymplecticContactAndFloerTopologyDictionary --order merge-order/ORDER.txt --content <content>
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 237 edges, 0 problem(s)
```

## Sections check

```text
$ tauceti-roadmap … gate --sections packages/SymplecticContactAndFloerTopologyDictionary/design/README.md --name SymplecticContactAndFloerTopologyDictionary --content <content>
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Also run: `tauceti-roadmap … signs` on the README, `signs: 0 problem(s)`.

## Filed text

| Filed definition | Where | Status |
|---|---|---|
| Gromov width | §1.3 | reworded: absolute and relative widths kept; "the smallest normalized capacity" is the Check `w ≤ c`; the upper bound on `Z(r)` stays cited |
| Cylindrical capacity | §1.4 | reworded: "the largest one" is the Check `c ≤ c_Z` |
| Hofer–Zehnder capacity | §1.5 | reworded: compared with Tau Ceti's `contractibleHZCapacity`; CHLS07's simple-Hamiltonian variant recorded beside it |
| Ekeland–Hofer–Zehnder capacity | §§2.1–2.2 | moved: generalized closed characteristics to §2.1; filed Checks 1–3 carried |
| Ekeland–Hofer capacity | §§2.3–2.5 | reworded: pseudo-index stated as `inf_h ind_FR(ξ ∩ h(S⁺))` (GR24 §1.2) with the filed `h(ξ) ∩ S⁺` beside it as a Check (equal once `Γ_H` is closed under inverses); index and `Γ_H` moved to §§2.3–2.4 |
| Ellipsoid embedding function | §3.1 | same |
| Full filling | §3.2 | reworded: "embeddings with volumes arbitrarily close" written as a supremum |
| Infinite staircase | §3.3 | reworded: the filed definition is carried as "staircase-shaped", with CGHMP Definition 1.2 (infinitely many non-smooth points) beside it as the general notion, per triage D4 |
| Stabilized ellipsoid embedding function | §3.4 | same |
| Relative first Chern number | §§4.1–4.3 | reworded: stated for any complex bundle over any manifold with weighted links; the contact, stable Hamiltonian, mapping-torus, cobordism and target-bundle cases listed as instances |
| Maslov potential | §5.3 | reworded: the filed `ℤ/2r` form kept, the base-pointed `ℤ` form added beside it (triage D5) |
| Legendrian contact differential graded algebra | §5.4 | reworded: `A_Λ` over `ℤ[t_i^{±1}]` with central `t_i`, and EN18's `A′_Λ` with noncommuting `t_i` beside it; filed `∂a = 1 + t^{±1}` fixed to `1 + t^{−1}` in EN18's conventions |
| Lagrangian disk surgery | §6.2 | reworded: the local model written out; existence of the model chart and the isotopy statements cited |
| Microlocal merodromy | §6.3 | reworded: defined on `H₁(L ∖ T, ∂L ∖ T)` with framings on boundary arcs (CW Definition 4.10, triage D7); the filed `H₁(L, T)` form is a Check, with `T` the chosen points on arcs |
| Liouville manifold | §7.1 | corrected: filed Check 4 used sectors `T*U` over open `U`, which are not sectors; replaced by `T*[−n, n]` in `T*ℝ`. The filed claim that Liouville manifolds are "in general exhausted by Liouville domains" is false for symplectizations, now a Check |
| Pseudoholomorphic polygon | §7.2 | reworded: filed Checks 1–4 carried, Check 4 as an explicit Stokes formula |
| Lagrangian brane | cited: WrappedFukayaCategoriesDictionary §6.1 with §§5.1–5.3 | WFC §5.2 takes the background as a map `X → K(ℤ/2, 2)`, not only a class in `H²(X; ℤ/2)`, and data as a lift to `𝓛(X)^#`, allowing non-orientable `L`; §6.1 asks for cylindrical branes with Legendrian ends disjoint from the stop, compact ones included. The filed relative Pin structure with respect to a class is the case of a class |
| Lagrangian Floer cochain complex | cited: WrappedFukayaCategoriesDictionary §§6.2–6.5 and HeegaardFloer §5.2 | WFC builds wrapped complexes from Floer data and continuation elements and localizes (wrapping categories), rather than by positive Hamiltonian wrapping; HeegaardFloer §5.2 has the strip complex of an exact pair. The filed Checks (one generator for zero section and fibre, shift, Morse graph) are not restated here |
| Blown-up configuration space | §8.5 | same; filed Checks 1–3 carried |
| Moduli space of Seiberg–Witten trajectories | §9.2 | reworded: critical points split off to §9.1; filed Checks 1–2 carried (Check 1 now proved for `q = 0`) |
| Monopole Floer chain complex | §9.3 | corrected: filed Check 1 said only reducible trajectories enter the differentials when there are no irreducible critical points; `∂^u_s` still counts irreducible trajectories from boundary-unstable to boundary-stable points, and the Check keeps that term |
| Monopole Floer homology | §9.4 | reworded: the chain maps `i, j, p` written out; filed Check 2 derived from KMOS07 Proposition 3.1 by gradings |
| Seiberg–Witten Floer homotopy type | §10.3 | reworded: placed in the equivariant graded suspension category of §10.2 (Man03 §6), not "the `S¹`-equivariant stable homotopy category"; `Pin(2)` and its representations stated |
| Chern–Simons–Dirac functional | §8.4 | same; the metric of the gradient made explicit |
| Seiberg–Witten configuration space | §§8.2–8.3 | reworded: Spinᶜ structures split off to §8.2; filed Checks 1–4 carried |

## Beyond the filed text

- §1.1 model domains, `N_k`, volume formula; §1.2 capacities as notions in their own right.
- §2.1 generalized closed characteristics; §2.3 the Fadell–Rabinowitz index; §2.4 the loop space,
  `Γ_H` and pseudo-index.
- §4.1 relative Euler numbers; §4.2 weighted links and relative classes.
- §5.1 Legendrian links and Reeb chords; §5.2 rotation and Thurston–Bennequin numbers; §5.5
  augmentations and the augmentation variety.
- §6.1 exact Lagrangian cobordisms and fillings.
- §8.1 rational homology spheres; §8.2 three-dimensional Spinᶜ structures.
- §9.1 the blown-up gradient, admissible perturbations and the three types of critical points.
- §10.1 the equivariant Conley index; §10.2 equivariant graded suspension categories.
- Added Checks beyond the filed ones: the in-radius non-capacity (§1.2), Viterbo's inequality for
  the width and its failure for `c_EHZ` (§2.2), the rational/integral index separation (§2.3), the
  change-of-trivialization formula and the trivialization dependence of `c_τ` (§4.3), the unknot's
  augmentations (§5.5), the Clifford-type torus of the surgery model (§6.2), the `T*ℝ` and
  symplectization Checks (§7.1), the blown-up boundary flow (§9.2), the finite-dimensional model
  (§9.3), the fixed-point and `λ`-independence Checks (§10.3).

## Doubts about the filed text

Reported, not acted on beyond what the table says.

1. *Infinite staircase.* The filed definition is the staircase-shaped notion; CGHMP Definition 1.2
   counts non-smooth points. The first half of filed Check 3 ("finitely many corners on each bounded
   interval: no infinite staircase") is false for CGHMP's notion (a corner at every integer).
2. *Liouville manifold.* "In general it is exhausted by Liouville domains" fails for
   symplectizations, which contain no Liouville domain (WrappedFukayaCategoriesDictionary §1.1);
   Check 4's `T*U` over open `U` are not Liouville sectors. GPS20 §2.2 uses "Liouville manifold" for
   the finite-type case only, so the filed name follows the complete-field convention of the filed
   text, not GPS20's.
3. *Monopole Floer chain complex, Check 1.* Absence of irreducible critical points does not remove
   irreducible trajectories between reducibles; for `S³` the relevant term vanishes by gradings.
4. *Ekeland–Hofer capacity.* The filed pseudo-index `h(ξ) ∩ S⁺` and GR24's `ξ ∩ h(S⁺)` agree only
   if `Γ_H` is closed under inverses, which is EH90's (uncertified). GR24 §1.2 writes the index as
   `max{k : c*(u^k) ≠ 0}`, one less than the convention under which the ball values hold. The
   coefficient ring (rational) of FR78 and EH90 could not be checked against the paywalled texts.
5. *Relative first Chern number, Needs.* "Relative Euler number of a normal bundle
   (CharacteristicClasses, relative `c₁(E, τ)`)" names no existing section: CharacteristicClasses
   §§2.2–2.3 state Euler classes and numbers without boundary data, and SurfacesInFourManifolds §2.4
   states the relative Euler class only for normal bundles with a boundary framing, a narrower
   setting that §4.1 names. "EmbeddedContactHomology" is an open roadmap, not on main.
6. *Gromov width, Needs.* "SymplecticGeometry/CotangentLagrangian §2.3 (symplectic embeddings)":
   that section is tangent-image predicates; symplectic embeddings come from Tau Ceti's
   `TauCeti.SmoothTwoForm.IsSymplecticMap` and Mathlib's `Manifold.IsSmoothEmbedding`.
7. *Lagrangian disk surgery, Needs.* "Generalized Dehn twist" is not used by the definition and is
   not carried.
8. *Legendrian contact DGA, Needs.* SymplecticFieldTheory §6.1 (augmentations and the linearized
   complex) is not needed by the definition; augmentations of the Chekanov–Eliashberg algebra are
   §5.5 here on Tau Ceti's `TauCeti.DGAlgAugmentation`.
9. *Legendrian contact DGA, Check 1.* "`∂a = 1 + t^{±1}`" leaves the sign open; EN18 Example 3.5
   gives `1 + t^{−1}`. The extracted text of that example also states `tb = 1` for the standard
   unknot, which is `−1`; probably an extraction or print error, not used.
10. *Microlocal merodromy.* The filed `H₁(L, T)` with framings at marked points differs from CW's
    arcs-and-relative-homology form; the translation is a Check, with the filed `T` being chosen
    points on arcs, not the marked points.
11. *Seiberg–Witten Floer homotopy type, Needs.* "Conley index, `S¹`-equivariant (no roadmap owns it
    yet; not in this assignment)" conflicts with the filed rule "No gaps"; the rule was followed
    (§10.1). Several filed Needs name a "MonopoleFloerHomology" roadmap that does not exist; its
    notions are stated here (§§8.2–9.4).
12. *Integral signs.* The integral differentials of `Ĉ` and `C̄` are only in KM07 Definition 22.1.3,
    which could not be read; the 𝔽₂ forms and LM18's integral `∂̌` are stated.

## Ownership against open pull requests

`tauceti-roadmap roadmaps overlaps` on the README (414 open roadmap pull requests) reports no open
pull request changing this roadmap, no cited id dropped and no cited id only an open revision
defines. Closest in vocabulary:

- EmbeddedContactHomologyDictionary (#6433, with SurfacesInFourManifolds): its §§1.3–1.4 (orbit
  sets, relative classes) and §3.1 (relative first Chern number) overlap §§4.2–4.3 here, which
  state the general bundle form. Whichever merges second should cite the other: if this roadmap
  merges first, its §§1.3–1.4 and 3.1 can cite §§4.1–4.3; if EmbeddedContactHomologyDictionary
  merges first, §§4.2–4.3 here keep the general form and cite its contact and stable Hamiltonian
  cases. Its ECH index, relative
  intersection pairing and currents are not stated here.
- BauerFurutaInvariants (#7220): its §1.3 (equivariant stable cohomotopy of Fredholm families) and
  §4.1 (`Pin(2)` and its representation ring) are neighbours of §§10.2–10.3; no definition is
  shared. §10.3 names `Pin(2) = S¹ ∪ S¹j` and its real representations `ℝ`, `ℝ̃`, `ℍ` only as the
  symmetry group of the construction.
- SymplecticGeometry (#2696) revises the umbrella whose sub-roadmaps ContactGeometry,
  CotangentLagrangian and HamiltonianReduction are cited here at their main sections; the overlap
  tool reports none of the cited ids dropped.

On main, WrappedFukayaCategoriesDictionary (finite-type Liouville manifolds, branes, Floer
complexes), HeegaardFloer and DGFloer are the closest; their notions are cited, and the general
forms here (§§7.1–7.2) say which narrower case each holds.
