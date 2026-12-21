<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41651#issuecomment-7926971538 -->
Review (claude) of ffdbfa0

Verdict: needs_changes

**Source independence:** 24 passages compared with 17 sources, none shared beyond runs of 8 words (N02); largest share KMOS07, 27 of 207 source-key mentions before the References; contents compared with KMOS07 (§§2.1–2.8, 3.1–3.2, 4.1–4.9): independent. Layers 8–9 place the blow-up after the functional, where KMOS07 §4.1 has it before, and the order configurations → functional → critical points → trajectories → complexes → homology is forced by the Needs lines of §§8.4, 9.1–9.4.

**Research link:** MSi25 Theorem A states full fillings and stabilized embedding functions (§§3.2, 3.4); CG24 §4.4 uses Lagrangian disk surgery on fillings (§6.2); KMOS07 §§4.1–4.7 and Man03 §6 are the monopole Floer groups and the Floer homotopy type (Layers 9–10). This rests on the sources opened, at those locators.

**Scope:** mainstream mathematics — symplectic and low-dimensional topology. Man03, Geometry & Topology 7 (2003), verified from the running heads of the cached text; EHK16, J. Eur. Math. Soc. 18 (2016), from EN18's bibliography; KMOS07 (Ann. of Math. 165, 2007) and MSi25 (Invent. Math. 242, 2025) as the README and the filed DOIs give them, not opened at the publisher.

1. **F01** (P2) The admissible perturbations of §9.1 are defined by the regularity of moduli spaces, which the roadmap never defines, and under the plain reading of "regular" no perturbation on `S³` is admissible

   §9.3 opens "Fix an admissible perturbation", so every complex and group of §§9.3–9.4 depends on the definition in §9.1 (the sentence beginning "it is **admissible** if", lines 1283–1286). That sentence asks that "every moduli space of §9.2 is regular". The word "regular" occurs three times in the README (here twice, and in "for regular moduli spaces" in §9.2) and is defined nowhere; no supplier section is cited for it. An implementer must guess, and the natural guess, that the linearized operator `Q_γ` is surjective at every trajectory, is the wrong object. In the boundary-obstructed case the component of the linearization normal to the boundary is `d/dt + Λ(t)` with `Λ → λ₁ > 0` at `−∞` and `Λ → λ₂ < 0` at `+∞`: its kernel is zero (`exp(−∫Λ)` grows at both ends) and its cokernel is spanned by `exp(∫Λ)`, which decays at both ends, so it has dimension one and `Q_γ` is never surjective there. The roadmap's own first Check of §9.2 produces such trajectories on `S³`: with eigenvalues `λ₁ > 0 > λ₂` the boundary trajectory from `φ₁` to `φ₂` runs from a boundary-stable to a boundary-unstable point. With "regular = surjective" no perturbation on `S³` would be admissible and §9.3 would be about nothing. The sources define regularity with exactly this case split off: LM18 Definition 4.5.7 (LM18 lines 1886–1889: surjective, except cokernel of dimension one when boundary-obstructed) and KMOS07 Definition 4.6 (KMOS07 lines 971–974: transverse in `B^σ`, or in `∂B^σ` when boundary-obstructed). The dimension formula `gr_z + 1` that §9.2 cites is the same fact.

   A second defect sits in the same sentence: §9.1's definition uses the moduli spaces of §9.2, while §9.2 needs §9.1 and §9.1's Needs line lists only §§8.4–8.5, so §9.1 cannot be completed before the section that depends on it.

   The smallest change that settles both: leave in §9.1 the perturbations, the critical points and their nondegeneracy; at the end of §9.2, after the definition of boundary-obstructed, define a moduli space as regular when the linearized operator (with the Coulomb condition) is surjective at each of its points, or, when the space is boundary-obstructed, has cokernel of dimension one there (LM18 Definition 4.5.7; KMOS07 Definition 4.6), and define admissible there with the three conditions now in §9.1. Tested on the instance above: the `S³` boundary trajectory from `λ₁ > 0` to `λ₂ < 0` has cokernel one and is regular, the Needs lines §9.1 ← §§8.4–8.5, §9.2 ← §9.1, §9.3 ← §9.2 are then all true, and §9.3's "admissible" has a definition before its first use.

**Summary.** The two findings of the round-4 review are repaired, and the repaired passages hold up under recomputation and against Man03, Man16 and LM18. One new finding blocks: the admissible perturbations of §9.1, on which the monopole Floer complexes of §9.3 are built, are defined through "regular" moduli spaces, a notion the roadmap never states and whose obvious reading makes no perturbation admissible on `S³`. There are three small corrections (four locator slips, the range of the augmentation-variety identification, "the" Banach space of tame perturbations) and two format notes, none blocking.

Source independence: 24 passages compared with 17 sources, none shared beyond runs of 8 words (N02); largest share KMOS07, 27 of 207 source-key mentions before the References; contents compared with KMOS07 (§§2.1–2.8, 3.1–3.2, 4.1–4.9): independent. Layers 8–9 place the blow-up after the functional, where KMOS07 §4.1 has it before, and the order configurations → functional → critical points → trajectories → complexes → homology is forced by the Needs lines of §§8.4, 9.1–9.4.

Research link: MSi25 Theorem A states full fillings and stabilized embedding functions (§§3.2, 3.4); CG24 §4.4 uses Lagrangian disk surgery on fillings (§6.2); KMOS07 §§4.1–4.7 and Man03 §6 are the monopole Floer groups and the Floer homotopy type (Layers 9–10). This rests on the sources opened, at those locators.

Scope: mainstream mathematics — symplectic and low-dimensional topology. Man03, Geometry & Topology 7 (2003), verified from the running heads of the cached text; EHK16, J. Eur. Math. Soc. 18 (2016), from EN18's bibliography; KMOS07 (Ann. of Math. 165, 2007) and MSi25 (Invent. Math. 242, 2025) as the README and the filed DOIs give them, not opened at the publisher.

## C01 — Four locators point at a section that does not hold the statement

Each was opened; a reader who follows them finds something else.

- §1.4 cites CHLS07 §2.1 for the cylindrical capacity. CHLS07 §2.1 is the definition of a capacity; the capacity `c^Z` of the cylinder is in CHLS07 §3.2, with the inequality (8) (CHLS07 lines 502–507). ABE25 §1, cited beside it, does define it.
- §2.1 cites HK19 §2.1 for the generalized closed characteristic. HK19 §2.1 has the action and the smooth case; the absolutely continuous (`W^{1,2}`) form with `γ̇ ∈ J N_K` almost everywhere is HK19 §2.2, Definition 2.1 (HK19 lines 272–273).
- §§10.2 and 10.3 cite KPT26 §3 for the `(S¹ × ℤ/p)`-equivariant homotopy type. KPT26 §3 is about Dehn twists and group actions; the equivariant Conley index and homotopy type are reviewed in KPT26 §4.1 and §5.2 (with Definition 5.1), where they are attributed to Baraglia and Hekmati (KPT26 lines 400, 716–728). The manifest's locator for KPT26 has the same §3.
- Scope and ownership cites EN18 §3.3 for the invariance of the Chekanov–Eliashberg algebra. That is EN18 §3.2, Theorem 3.10, as §5.4 itself says; §3.3 is the algebra in the front projection.

## C02 — The identification of `Aug(Λ; k)` with a subvariety in §5.5 is stated before, and without, the hypothesis under which it holds

§5.5 identifies the set of augmentations with the subvariety of `k^{N₀} × (k^×)^m` cut out by `ε(∂a) = 0` for the chords of degree `1`, and two sentences later says that an augmentation exists only when every `|t_i| = 0`. When some `|t_i| ≠ 0` the left side is empty, while the equations do not see that grading (a word of total degree `0` containing `t_i^k`, `k ≠ 0`, also contains a chord of nonzero degree and is killed), so nothing forces the right side to be empty. Saying "when every `|t_i| = 0`" in the identification, or moving the existence sentence before it, removes the doubt.

## C03 — §9.1 speaks of "the Banach space of tame perturbations", but the sources fix no such space

LM18 Definition 4.3.3 (LM18 lines 1728–1741) defines *a large Banach space of tame perturbations* as a separable Banach space with a map to tame perturbations satisfying five conditions; it is a choice, and admissible perturbations are found in any of them (LM18 Theorem 4.5.9). The sentence would read correctly as "from a chosen large Banach space of tame perturbations (LM18 Definitions 4.3.1 and 4.3.3)". The tameness conditions themselves are taken from that citation and are not stated in the roadmap; see the question below.

## N01 — §6.1 writes the symplectization coordinate as `s` in `e^s α₀` and as `t` in the third Check (`{t ≤ T}`); one letter would do.

## N02 — Two definitions stay close to their source's sentence

The opening of §6.1 follows EHK16 Definition 1.1 clause for clause, with runs of 8 and 7 consecutive shared words (EHK16 lines 55–58), and the sentence on representatives in §4.2 follows Hut14 §3.2 (Hut14 lines 1484–1489) with runs of 6. The runs are short and the hypotheses are forced, so this is not copying; a freer wording would still be safer, for instance for §6.1: "Work in an exact symplectic four-manifold `(X, β)` that coincides with the symplectization `(ℝ × ℝ³, e^s α₀)` where `|s|` is large. For Legendrian links `Λ₊`, `Λ₋`, an oriented Lagrangian surface `L` with `β|_L = df` is an exact Lagrangian cobordism from `Λ₊` to `Λ₋` when, for some `T > 0`, …".

## Questions for the author

- §9.1 takes the tame class from LM18 §§4.2–4.4 by citation. Is tameness (LM18 Definition 4.3.1, six conditions on the four-dimensional perturbation over compact cylinders) meant to be a target of this dictionary, as the filed rule "nothing is declared as missing" suggests, or a cited hypothesis like the existence theorems? I did not raise it as a finding because the conditions only matter through the cited compactness and transversality theorems; I could not settle from the README which is intended.
- §5.5 allows any integer `ρ ≥ 0` in a `ρ`-graded augmentation; EN18 Remark 4.1 asks that `ρ` divide `2 rot(Λ)`. With base points of degrees `|t_i|`, is the intended condition `ρ | |t_i|` for every `i`? Without it the definition is consistent but has no instances.

## Previous findings

| round-4 item | status | repaired passage and what I recomputed |
|---|---|---|
| F01 (chord degrees and base-pointed potentials) | repaired | §5.3, fourth Check: "The same holds for two base-pointed potentials with the same set of base points and the same jump at every base point", and the new fifth Check "Without equal jumps the degrees change". Recomputed on the unknot: `+2` on the arc containing `a⁺` gives jumps `m(t⁻) − m(t⁺) = 1 − 3 = −2` and `3 − 1 = 2`, degree `3 − 0 + 1 − 1 = 3` against `1`; with equal jumps the difference of two potentials has jump `0` at cusps and base points, hence is constant on a component. |
| F02 (invariant cutoff) | repaired | §10.3: "equal to `1` on `B(3R)` and invariant under the circle, for example `ρ(‖x‖²)`", "with a `Pin(2)`-invariant cutoff (Man16 §3.2)", "a cutoff invariant under `S¹ × ℤ/p`", and the new last Check. Recomputed: `F(ia) = −u(ia)·ia = −ia/4`, `iF(a) = −ia/2`; for `u = ρ(|x|²)`, `F(ia) = iF(a)`. Sources: LM18 §3.5 asks for an `S¹`-invariant cutoff (LM18 line 1452), Man16 §3.2 for a `G`-equivariant function (Man16 line 690), Man03 §6 for one identically `1` on `B(3R)` (Man03 lines 793–795). |

The repaired pattern was looked for elsewhere: no other passage claims independence of a potential (§5.4 fixes the potential and asks for even jumps; §5.5 uses only that the jumps of a component sum to `−2 rot`), and the cutoff occurs only in §10.3. The repairs added no cross-roadmap citation.

## Verified sound

The design has ten layers and 39 targets. Elaboration: not available (this lane does not elaborate); the design stage has no `Suggested.lean`, so the one-tactic probe, the binder check and the headline-statability check belong to the package stage. The Summary's three facts (ellipsoid actions, the gauge change of the functional, trajectories at boundary-stable and boundary-unstable points) are the statements that stage should test first. No machine path, pull-request number or process wording was found in the README or the manifest.

### Adversarial table

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2 normalized ⇒ 1-normalized | `E(a)`, `m = min a_j` | ball of area `m` inside, cylinder of area `m` outside after a coordinate swap: `m ≤ c ≤ m` | holds | none |
| 1.2 in-radius non-capacity | `S = diag(2, ½)` on the first plane, `B(1)` | semi-axes `2, ½, 1, 1`, in-radius `½`; monotonicity would give `π ≤ π/4` | Check true, separates | none |
| 1.4 `d = c_Z` or `2c_Z` | four cases bounded/unbounded | unbounded → bounded impossible (`ψ⁻¹` of a bounded set is bounded); `d(B(1)) = π`, `d(Z(1)) = 2π`, `d(E(1,2)) = 1 = N₁` | 1-normalized, not normalized, `n ≥ 2` | none |
| 2.1 action on `∂Ē(a)` | `z_j(t) = e^{2πit/a_j} z_j(0)` | `½ ∫₀ᵀ Σ (2π/a_j)|z_j|² = T Σ π|z_j|²/a_j = T`; closes iff `T/a_j ∈ ℤ` on the support | actions in `{m a_j}`; headline holds | none |
| 2.1 orientation | `H = π|z|²`, flow `e^{−2πit}z` | `−Jγ̇ = −2πγ`, action `−π|z₀|²` | Convention 2's flow has negative action, as the Check says | none |
| 2.1 linear symplectic maps | `S` with `SᵀJS = J` | `J S^{−T} = S J`, so `S(J N_K) = J N_{SK}` | characteristics map to characteristics | none |
| 2.3 index | free orbit; sphere of `ℂᵏ`, weights `w_i ≠ 0`; `S¹/(ℤ/2)` | `u = 0` on a point: index `1`; Euler class `Π w_i · u^k ≠ 0` rationally: `u^{k−1} ≠ 0 = u^k`, index `k`; `H^{2j}(ℝP^∞; ℤ) = ℤ/2` generated by `u^j`: integral index `∞`, rational `1` | holds; GR24's `max{k : u^k ≠ 0}` gives `k − 1` | none |
| 3.1 scaling and volume | `λ`, `E(1, x)` | `z ↦ z/√λ` maps `(E(a), ω₀/λ)` to `E(a/λ)`; `x/2 ≤ λ² vol X`; ball: `√x ≤ c ≤ x`, both `1` at `x = 1` | holds | none |
| 3.1 MS12 comparison | squared radii to areas | `E(1, a) ↦ Ē(π, πa)`, `B(µ) ↦ Ē(πµ, πµ)`; scale by `1/π` | `c(a) = c_{E(1,1)}(a)` | none |
| 3.4 stabilization | `N = 0, 1`; `ω ↦ µω` | product with the identity gives `c_{X×ℂ^N} ≤ c_X`; `λµω`: function divided by `µ` | holds | none |
| 4.2 examples | unknot in `S³`; `S¹ × {p} ⊂ S¹ × S²` | `H₂(S³) = 0`: one point; `[α] = 1 ≠ 0` in `ℤ`: empty | holds | none |
| 5.2 unknot, zigzag | front `z = ±(1 − x²)^{3/2}` | writhe `0`, two cusps: `tb = −1`; `D = U = 1`: `rot = 0`; zigzag: `tb − 1`, `rot ± 1` | agrees with EN18 §2.2 | none |
| 5.3 repaired Checks | unknot, two base points | jumps `(0, 0)` → `(−2, 2)`, degree `1` → `3`; equal jumps: degree unchanged | holds | none |
| 5.4 ideals | `|t|` even, odd | even: `∂[t, x] = [t, ∂x]`; odd: `∂(ta − at) = −t∂a − (∂a)t ≡ −2t∂a`; `[a, a] = 2a²` for odd `a`, `a² ≠ 0` mod 2 | holds | none |
| 5.5 unknot | `∂a = 1 + t^{−1}` | `ε(t) = −1`, `ε(a) = 0`: one point over every field; `t = 1` over `ℚ`: `∂a = 2`, none | holds | C02 on the general identification |
| 6.1 trivial cylinder | `ℝ × Λ` | `e^s α₀` restricts to `0`; primitive constant | holds | N01, N02 |
| 7.1 examples | `ℂⁿ`, `T*M`, `T*ℝ`, symplectization, open disc | `ι_Z ω₀ = ½(x dy − y dx)`, flow `e^{t/2}z`; `ι_{p∂_p}(dp ∧ dq) = p dq`; zero section fixed, closed in `X₀` ⇒ compact; `−∂_s` keeps a domain invariant ⇒ noncompact; `r e^{t/2}` leaves the disc | all as stated | none |
| 8.1 consequences | `L(p, q)`, `S¹ × S²` | `H² ≅ H₁` finite; `H¹ = Hom(H₁, ℤ) = 0`; `b₁(S¹ × S²) = 1` | holds | none |
| 8.4 gauge change | `h = u⁻¹du = 2πiη`, `F₀ = −2πiϕ` | change `¼ ∫ h ∧ (2F₀ + dβ) = ½ ∫ h ∧ F₀ = 2π² ∫ η ∧ ϕ`; `∫ h ∧ dβ = 0` | headline holds | none |
| 8.4 reference change and gradient | `γ = B₀′^t − B₀^t`; variation `c` | difference `⅛ ∫ γ ∧ (2F₀ + dγ)`, constant; first variation `−½ ∫ c ∧ F = ½⟨c, ∗F⟩` | holds | none |
| 9.1 blown-up field | unit eigenvector, `r = 0` | `D_Bψ − Λψ = 0`, `Λ r = 0`; `ṙ = −λr` | zeros and names as stated | none |
| 9.1 admissible | `S³`, `λ₁ > 0 > λ₂` | normal operator `d/dt + Λ`: kernel `0`, cokernel `1` | "regular" undefined; surjective reading empty | R01 |
| 9.2 headline | boundary-stable `𝔞`, `r(t) = r(0) exp(−∫Λ)` | as `t → −∞` the exponent is `≈ λ|t| → ∞` unless `r(0) = 0` | holds | none |
| 10.3 cutoff | `V = ℂ`, `l = id` | `F(ia) = −ia/4 ≠ iF(a) = −ia/2`; radial: equal | holds | none |
| 10.3 sign | `V = ℝ`, `l = −1` | flow `e^t x`, index `S¹`, desuspended `S⁰` | unchanged by the repair | none |

### Source sample

| target | passage read | result |
|---|---|---|
| 1.2 | ABE25 §1 (lines 31–59, 195–207); HKO26 Definition 1.1 (lines 52–58); CHLS07 §2.1 (lines 156–186) | relative capacity, normalization `π`, `k`-normalization and "normalized ⇒ 1-normalized" as stated; CHLS07 normalizes `c(B) = 1` |
| 1.4 | ABE25 §1 (lines 60–66); CHLS07 §§2.1, 3.2 | definition agrees with ABE25; CHLS07 locator is §3.2 (C01) |
| 2.1 | AAO14 §2.3, Definition 2.6, Proposition 2.7 (lines 246–311); AAO08 (1.3.1), Theorem 1.3; HK19 §§2.1–2.2 | normal cone, piecewise smooth form with `|A|`, `γ̇ = J∇H` convention as the README says; HK19 locator (C01) |
| 2.3 | GR24 §1.2 (lines 89–93), §2.2 Proposition 2.1 | index written `max{k : f*u^k ≠ 0}`, as the README reports; FR78 uncertified |
| 3.1 | CGHMP (1.1) and Definition 1.2; MSi25 (1.2.3); MS12 (1.1) | agree; MSi25 uses closed ellipsoids |
| 3.4 | MSi25 (1.3.1) (line 287); CGHM18 §1.1 (lines 73–76) | agree |
| 4.2 | Hut14 §3.1 (lines 1442–1450), §3.2 and Exercise 3.2 (lines 1484–1496) | chains modulo boundaries, affine over `H₂`, representatives in `[−1, 1] × Y` as stated |
| 5.2 | EN18 §2.2 (lines 268–286) | `tb = writhe − #right cusps`, `rot = ½(D − U)`, Gauss-map degree: agree; Ng03 §2.2 heading confirmed, text not compared |
| 5.4 | EN18 §3.1, Remarks 3.3–3.4, Example 3.5, Theorems 3.8 and 3.10; ENS02 §§3.1–3.2 headings; Ng03 §2.5 heading | `|t| = −2 rot`, `∂a = 1 + t^{−1}`, degree `−1` and `∂² = 0` (3.8), invariance (3.10): agree |
| 5.5 | EN18 §4.1 and Remark 4.1 (lines 1097–1110) | graded augmentations force `rot = 0`; `ρ`-graded with `ρ | 2 rot` (question) |
| 6.1 | EHK16 Definition 1.1 and §1.2 (lines 55–82) | from `Λ₊` to `Λ₋`, primitive constant on each end, filling `= ` cobordism to `∅`, concatenation: agree |
| 7.1 | GPS20 §2.2, Examples 2.2–2.3 (lines 327–378) | finite-type notion, `ℝ²ⁿ`, `T*Q` not Liouville for noncompact `Q`: agree |
| 8.1 | no source; supplier sections read | see the supplier table |
| 8.4 | KMOS07 §4.2 (lines 802–826); LM18 §3.3 (lines 1323–1333) | formula, metric `‖Φ‖² + ¼‖A^t − A₀^t‖²`, Manolescu's form and gradient: agree |
| 9.1 | KMOS07 §2.1, §4.2 with Example 4.2.1, §4.5 with Definitions 4.4–4.6 and Remark 4.5.1; LM18 §§4.3–4.5 | connectedness, boundary-stable `λ > 0`, the three conditions of a regular perturbation: agree; regularity of a moduli space not carried (R01); Lin18 and KLMM26 not reopened |

The author flagged no locator as unverified; the five uncertified sources (EH90, FR78, Che02, HZ94, KM07) are cited by locator only.

### Suppliers and ownership

Every cited section was resolved on main (EmbeddedContactHomologyDictionary at the head of its open pull request, which adds a new roadmap and stands earlier in the merge order). None of the roadmaps that may not be cited is cited.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.3 | SpinGeometry §6.3 | main | yes | positive scalar curvature on a closed base gives zero kernel |
| 1.2, 1.4 | HeegaardFloer §§4.1, 4.6f | main | yes | form `Im⟨v, w⟩ = Σ dx_j ∧ dy_j`; nonsqueezing for `n ≥ 1` |
| 2.1 | ConvexAnalysisAndDuality §3.7; DGFloer §§6.1, 6.4 | main | yes | normal cone as polar of the tangent cone; closed characteristics of a regular level |
| 2.3 | GeneralizedCohomology §5.7; CharacteristicClasses §3.0; AlgebraicTopology §2.1 | main | yes | Borel cochains for torus actions; `c₁` as an Euler class |
| 4.2, 4.3 | EmbeddedContactHomologyDictionary §§1.3, 1.4, 3.1 | open head | yes | orbit sets; weighted links, the subset of `H₂(Y, \|α\| ∪ \|β\|)`, nonemptiness, free transitive action, concatenation; `c_τ` for positively transverse weighted links |
| 4.2 | ContactGeometry §2.1 | main | yes | Reeb field |
| 5.4 | DGAInfinity §1.1; SymplecticFieldTheory §§0.3, 0.5 | main | yes | degree `+1` differential, `TauCeti.IsDGAlgebra`; `A(V)` over `ℚ` with vanishing odd squares; signed Leibniz |
| 6.1 | ContactGeometry §4.1; CotangentLagrangian §2.2 | main | yes | `ω = −dλ` there, as Convention 7 says |
| 7.1 | WrappedFukayaCategoriesDictionary §§1.1, 3.1; ContactGeometry §§4.1, 4.3; DGFloer §6.2 | main | yes | finite-type definition; the symplectization Check is §1.1's own |
| 8.1 | AlgebraicTopology §§2.1, 6.4–6.5 | main | yes | duality over any ring; linking pairing on torsion of a closed connected oriented manifold |
| 8.4 | SpinGeometry §6.1; SeibergWittenTheory §1.4 | main | yes | `c₁(L)_ℝ = [iF_A/(2π)]`, as Convention 8 |

Pinned declarations opened, each in the file the README names: `EuclideanSpace`, `MeasureTheory.volume` (a field of `MeasureSpace`), `MeasureTheory.integral`, `Manifold.IsSmoothEmbedding`, `AddCircle`, `fourierCoeff`, `FreeAlgebra`, `LaurentPolynomial`, `MvPolynomial`, `Flow`; `TauCeti.SmoothTwoForm.IsSymplecticMap`, `TauCeti.SmoothTwoForm.IsSymplectomorphism`, `TauCeti.IsHZNormalized`, `TauCeti.SmoothTwoForm.IsContractibleHZAdmissible`, `TauCeti.SmoothTwoForm.contractibleHZCapacity`, `TauCeti.contractibleHZCapacity_annulus_eq_top`, `TauCeti.SmoothTwoForm.hamiltonianVectorField`, `TauCeti.IsLiouvilleDomain`, `TauCeti.IsLiouvilleCompletion`, `TauCeti.IsDGAlgebra`, `TauCeti.DGAlgAugmentation`, `Flow.exitTime`. `IsContractibleHZAdmissible σ W U F` extends `IsHZNormalized I U F` with a maximum on an open set and the exclusion of fast orbits contractible in `W`, so the third Check of §1.5 holds; `IsHZNormalized` also asks that the support avoid the manifold's boundary, which the README's summary of it omits and which is vacuous on the boundaryless manifolds of §1.5.

Duplication by object: searches of main and the open roadmaps for the Gromov width, symplectic capacities, the ellipsoid embedding function, Maslov potentials and the Conley index found no other owner; the Chekanov–Eliashberg algebra, monopole Floer homology and the Seiberg–Witten Floer homotopy type are named elsewhere only as references or as out of scope (SeibergWittenTheory says so of three-dimensional monopole Floer theory); CombinatorialHeegaardFloer §3.11 uses the Thurston–Bennequin and rotation numbers of a grid, not the definitions of §5.2. The five sections the plan lists as belonging with other roadmaps (§§4.1, 4.2, 8.1, 10.1, 10.2) are stated here and say where they belong; the package makes no supplier addition.

Overlap check: read EmbeddedContactHomologyDictionary, BauerFurutaInvariants, SymplecticGeometry, SkeinLasagnaModules, SurfacesInFourManifolds, WrappedFukayaCategoriesDictionary, HeegaardFloer, DGFloer; EmbeddedContactHomologyDictionary owns weighted links, relative classes and `c_τ` in three-manifolds (cited, with the general form here); SurfacesInFourManifolds owns relative Euler classes of normal bundles; WrappedFukayaCategoriesDictionary owns finite-type Liouville manifolds, sectors, branes and their Floer complexes; HeegaardFloer owns nonsqueezing; DGFloer owns the `π₁`-sensitive capacity; nothing else shared.

Dependency check:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 259 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The section check reads the Needs lines only, so it does not see the use of §9.2 inside §9.1's definition (R01).

The statements for the downstream-use check are taken from the filed "Why it matters", which names the most used definitions; the plan lists no consumer.

Downstream use: relative first Chern number `c_τ(Z)`, 5 clauses: complex bundle over a manifold → §4.3; weighted links → §4.2; `Z ∈ H₂(M, α, β)` and its representatives → §4.2; trivialization and boundary section → §4.1; agreement in dimension three → EmbeddedContactHomologyDictionary §3.1.

Downstream use: full filling by `E(1, x)`, 4 clauses: finite-volume four-manifold → §3.1; `E(1, x)` and its volume → §1.1; embeddings of rescalings → §1.2; equality with the volume constraint → §§3.1–3.2.

Downstream use: monopole Floer chain complex, 6 clauses: connected `Y` with Spinᶜ structure → §8.2; blown-up space → §8.5; critical points of three types → §9.1; tame perturbation → citation of LM18 only (C03, question); admissible perturbation → §9.1, whose "regular" has no provider (R01); zero-dimensional moduli spaces and orientation lines → §9.2, HeegaardFloer §2.2.

Filed text: 25 sections compared; departures: none. The filed text is board issue 41461. Its definitions are carried as the design's report tabulates them; the rows `corrected:` of the earlier repairs (the stabilizers and blow-up for disconnected `Y`, the flat reference connection, even jumps at base points, the Liouville exhaustion claim, the first Check of the chain complex) were checked against their findings and stand. The filed "infinite staircase" is carried in §3.3 under the name staircase-shaped, beside the definition of CGHMP Definition 1.2; the filed brane and Floer-complex entries are carried as citations of WrappedFukayaCategoriesDictionary §§5.1–5.3 and 6.1–6.5; the two filed sections this round's repair touched (Maslov potential, Seiberg–Witten Floer homotopy type) keep their filed statements.

## Beyond the filed text

Unchanged from the earlier rounds except for this round's repair: the equal-jump qualification and its negative control in §5.3, and the invariance of the cutoff with its negative control in §10.3. R01 concerns §9.1, a section the design added to make the filed "admissible perturbation" usable.

## Not verifiable

- EH90, FR78, Che02, HZ94 and KM07 are settled as uncertified; their statements (the capacity axioms, Propositions 4 and 5 of EH90, closure of `Γ_H` under inverses, the integral signs of KM07 Definition 22.1.3) were not read.
- Ng03 §§2.2 and 2.5, ENS02 §§3.1–3.2, Lin18 and KLMM26 were confirmed by heading only this round; the unsampled sections (§§1.1, 1.3, 1.5, 2.2, 2.4–2.5, 3.2–3.3, 4.1, 4.3, 5.1, 6.2–6.3, 7.2, 8.2–8.3, 8.5, 9.3–9.4, 10.1–10.2) rest on the computed rows of the earlier rounds' tables, apart from the passages quoted above.
- Lean elaboration, the padding probe and headline statability: no `Suggested.lean` at this stage.
- Venues other than Man03 and EHK16 were not opened at the publisher.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in EN18 at Remark 3.4, published p. 114: the source says the base-point variable of the `i`-th component has degree twice the rotation number; it should be minus twice the rotation number, as in its §3.1; affects nothing; corrected in print at the errata list appended to the arXiv version (its last page).

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ffdbfa0d958e0f2494c258a78685ee24f76b54d1", "job": "REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~5", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
