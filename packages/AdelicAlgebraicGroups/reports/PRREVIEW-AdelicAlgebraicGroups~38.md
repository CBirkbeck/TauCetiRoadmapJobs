# Review of AdelicAlgebraicGroups (pull request #4856 at dcd4f41)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 219 changed lines since `6efc72c`. The folder is identical to the head the previous review read, so the three new units (2.8 rational masses of compact open subgroups, 3.9 heights, fibres and volumes on parabolic quotients, 4.15 the central parameter lattice of a Levi subgroup) and the two new consumer rows were recomputed statement by statement and Check by Check; no statement or Check is false, and nothing of the merge-base README is removed or renumbered. Accepted: the previous review had no findings, and its five small corrections and one format note all still apply (none blocking), because neither the folder nor the relevant sentence of the description changed. Nothing is left for a human to decide.

## C01 — The new consumer row says AutomorphicSpectralTheoryPartII §§2.1–2.4 consume AA.3.9, but that roadmap still keeps those four statements as open contracts

A reader of the consumer table would take the weight, depth and volume sections of AutomorphicSpectralTheoryPartII to rest on AA.3.9. At this head its supplier contracts still declare the four statements (heights on `[G]_P`, fibre bounds, deep-cusp uniqueness, neighbourhood volumes) as things AdelicAlgebraicGroups must provide, each with a sentence saying that AA.3.9 states it only when `K ∩ M_R(𝔸)` is admissible in every `M_R`; only its §§4.1, 4.5 and 4.8 cite AA.4.15 outright. The row (line 5467) says its weights, depth functions and volume function "are compared with `e^{⟨λ, H_0⟩}` on the Siegel sets of AA.3.9".

The smallest repair is to split the row: "§§4.1, 4.5 and 4.8 | AA.4.15 *levi-central-character-lattice*", and for §§2.1–2.4 a row saying that AA.3.9 gives the four statements for a `K` meeting its Levi condition, the general admissible case remaining a contract of that roadmap.

## C02 — None of the new targets cites a source, and the polynomial rate in the fibre bound has neither a source nor a route

The Conventions attach a locator to each target; unit 2.8, the five targets of 3.9 and unit 4.15 have none. For most the route suffices. For *parabolic-quotient-fibres* (line 3694) the route proves finiteness through the Siegel property and then says that the bound by a power of `ε^{−1}`, uniform in `y`, "is the content of the target" (line 3703): the one nontrivial claim has no support. I checked it only for `SL₂/ℚ` (count at most a constant times `ε^{−1}`) and heuristically for the Borel of `SL₃`.

Locators that exist: the `P`-Siegel sets with only the roots `Δ_0^P` imposed, and `G(𝔸) = P(F)𝔖^P(T_1)`, are [Arthur], §8, pp. 37–38; the case `Q = G` with both points deep of *parabolic-quotient-deep-separation* is [Arthur], Lemma 8.2 and its geometric restatement, pp. 38–39. AutomorphicSpectralTheoryPartII attributes the fibre and deep-cusp properties to a source of its own (BPCZ §2.4.4), which I did not open: if the rate is proved there, citing it settles the fibre bound; otherwise a sentence on how the cosets are counted would.

## C03 — The route of 4.15 (i) relies on the compactness of `Z_M(𝔸)/Z_M^0(𝔸)`, which no target here and no named supplier states

An implementer of (i) must prove a restricted-product fact about a disconnected group of multiplicative type that the *Needs* line does not supply: the route lists "the compact component group of `Z_M(𝔸)` over `Z_M^0(𝔸)`" (line 5003), and no target of this README states it. The fact is true: at almost every place `Z_M(F_v)/Z_M(𝒪_v)` and `Z_M^0(F_v)/Z_M^0(𝒪_v)` both map isomorphically onto the Frobenius-invariant cocharacters of `Z_M^0`, so `Z_M(F_v) = Z_M^0(F_v) Z_M(𝒪_v)` there, and the quotient is the image of a compact set. A clause stating this in (i), with that reason, closes the route.

## C04 — The description gives no merge order against the open revision #3027 for this README, and the two heads conflict in it

Whichever of the two merges second needs a manual merge here, and the description does not say which. A simulated merge of this head with the head of #3027 conflicts in `TauCetiRoadmap/AdelicAlgebraicGroups/README.md`. The description states an order for this README only against #4629 ("This pull request is rebased on #4629 before either merges") and mentions #3027 only for AutomorphicSpectralTheory. One sentence saying which of #3027 and this pull request is rebased on the other would complete it.

## C05 — Untouched text: §3.1, *Admissible maximal compact subgroup of `G(𝔸)`* (lines 2136–2140), puts no condition on `K` at the archimedean places relative to `M_0`

For a separate pull request. Under the definition, `K ∩ M_R(𝔸)` need not be a maximal compact subgroup of `M_R(𝔸)`, which is why 3.9 states that as its own standing hypothesis. Example: for `GL₂/ℚ` take `K_∞ = n(x) O(2) n(−x)` with `x ≠ 0` and `GL₂(ℤ_p)` at every `p`; it is admissible in the sense of §3.1, but `n(−x) diag(a, b) n(x) = [[a, x(a − b)], [0, b]]` is orthogonal only for `a = b = ±1`, so `K_∞ ∩ T(ℝ) = {±I}`, not `{±1}²`. Requiring `K_∞` to be fixed by a Cartan involution preserving `A_0` would make the hypothesis of 3.9 a consequence of admissibility.

## N01 — Unit 4.15 needs Mathlib `PontryaginDual`, which neither the Dependencies of Layer 4 nor the contract *From Mathlib* lists; add it to both.

## Verified sound

Previous review's remarks at this head: it had no findings; C01–C05 and N01 are each not repaired (the folder is byte-identical between the two heads; the description's sentence on #4629 does not cover #3027), and are repeated above.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.8 mass in `ℤ[1/p]`, index law | `G_m/ℚ_p`, `dT/T`, `1+p^nℤ_p`; `p·dT/T` | `(p−1)/(p·(p−1)p^{n−1}) = p^{−n}`; `p^{−n−1}` | holds |
| 2.8 not in `ℤ` | `G_a/ℚ_p`, `ℤ_p^×` | `1 − p^{−1}` | Check correct |
| 2.8, `d = 0` | trivial group over `ℚ_2`, form `2`; finite étale `H` | `1/2`; in general `|c|·#W ∈ ℤ[1/p]` | holds |
| 2.8 route | `W = ⊔ gV`, chart image `N` boxes | `|ω|(W) = n·|f(1)|·N·q^{−md}`, `|f(1)| ∈ q^ℤ` | positive, in `ℤ[1/p]` |
| 2.8 archimedean control | `SO(2)/ℝ`, `x dy − y dx = dθ` | `2π` | Check correct |
| 3.9 setup | `N_Q ⊂ N_P`, `P(F) ⊂ M_Q(F)N_Q(F)` | both projections defined; `δ_P = 1` on `M_P(F)` | holds |
| 3.9 covering | `g = nμpak_Mk`, `μ⁻¹nμ = νn′` | `g = μν·(n′p)ak′`, `n′p` in a compact of `N_0(𝔸)M_0(𝔸)^1` | holds; [Arthur] §8 p. 38 |
| 3.9 `n_P` Check | `G_m/ℚ`, translate by `a/b` coprime | finite part `|ab|`; total `sqrt(a⁴t² + b⁴t⁻²)`, min at `|a| = |b| = 1` | Check correct |
| 3.9 height inequalities | AA.3.5 height | `‖xy‖ ≤ ‖x‖‖y‖`, `‖·‖ ≥ 1` are stated there | `n_P(yh) ≤ n_P(y)‖h‖`, `n_P ≥ 1` follow |
| 3.9 fibres | `SL₂/ℚ`, `B ⊂ G` | `c² < 1/(ε Im z)`; count `≤ (2(εy)^{−1/2}+1)(2(y/ε)^{1/2}+1) ≤ Cε⁻¹` for `y ≥ √3/2` | holds, `r = 1` |
| 3.9 fibres, rank 2 | Borel of `SL₃`, minima `(s, s, s⁻²)` | flags in the short plane `≍ ε⁻¹`; others need `s³ > ε` | polynomial, consistent |
| 3.9 deep separation | `SL₂`, `c ≠ 0` | `Im γz ≤ 1/(c² Im z) < 1/ε` | `C = 1/ε` works |
| 3.9, `C = ε` fails | `z = e^{iθ}`, `π/3 < θ < π/2` | both `Im = sin θ > √3/2`; difference `2cos θ ∈ (0,1)` | Check correct |
| 3.9 volumes | `SL₂`: `P = G` band; `P = B` | `∫ dy/y² ≍ y⁻¹`; `δ_B(a)⁻¹ = e^{−2ρ_0(H_0)}` | holds |
| 4.15 (i) | `G_m/ℚ`; `Res_{E/ℚ}G_m` | `c_M^1 = 0`; `c_M^1 = iℝ`, `C_J` circle-by-`Cl_E` | holds |
| 4.15 (ii) projection of `Z(𝔸)` | `z ∈ Z(𝔸)`, `H_M(z) ∈ a_G` | image in `Z_M(𝔸)^1` is `Z(𝔸) ∩ Z_M(𝔸)^1` | statement's subgroup is right |
| 4.15 (ii), `GL₂` torus | level 3, `ω = 1` | `(ℤ/3)^×` has 2 characters; two orbits, one image point | Check correct |
| 4.15 (ii), `ℚ(√−5)` | `J = Ô_E^×` | `(−1)^n = 1`; `h_E = 2` characters per even `n` | Check correct |
| 4.15, `SL₂` | centre `μ₂` | `c_M = 0`, finite set | Check correct |
| Consumer row (ASTPartII) | its supplier contracts at this head | four statements still declared as contracts | overstated (C01) |
| Consumer row (BorelRegulators) | its §3.5 *Needs* line | cites AA §§1.2, 2.4, 2.8 | correct |

- Downstream use: BorelRegulators §3.5, positive rational mass of each finite factor, 4 clauses: characteristic-zero `F_v` → AA.2.8; `SL₁(D)` → AA.3.4; rational gauge form → AA.2.4; arbitrary compact open level → AA.2.8.
- Downstream use: AutomorphicSpectralTheoryPartII §4.5, the central-data lattice, 4 clauses: standard Levi → AA.3.1; `J`, `ω` → AA.4.15; twists in `i(a_M^G)^*` → AA.4.15 (ii); affine coset with `ℂ`-independent generators, finitely many orbits per point → AA.4.15 (ii).
- Source locators: the diff adds none; read [Arthur] §8, pp. 37–39 (arthur lines 2025–2090) for C02. The seeded sample falls in no changed or affected passage.
- Library: Mathlib `PontryaginDual` (`Mathlib/Topology/Algebra/PontryaginDual.lean`) exists at the pin.
- Cross-roadmap and internal citations resolved: ReductiveGroupsPartII RG2.0 *smooth-group-analytic-charts* on `main`; eleven AA targets cited by name in the new text all exist with the hypotheses used (AA.2.4 is characteristic zero, matching 2.8).
- The roadmap as a record: 219 insertions, 0 deletions; no layer, item or id removed or renumbered; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 48 roadmaps, 183 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, ArithmeticLocallySymmetricSpaces; nothing shared (the new objects are owned here; the only other mentions are AutomorphicSpectralTheoryPartII's contracts addressed to this roadmap).

Source independence: 3 passages compared with 1 source (the `P`-Siegel set, the covering statement and the deep-separation statement against [Arthur] §8, pp. 37–39), changed passages only, none shared beyond the forced formula; the diff adds no locator, README-wide the largest share is [Borel]; arrangement not compared, as the diff adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; units 3.9 and 4.15 supply parabolic-quotient estimates and central data that AutomorphicSpectralTheoryPartII consumes, and 2.8 feeds BorelRegulators' volume computations. Rests on the README, the consumers' READMEs and Arthur §8.

## Not verifiable

- BPCZ §2.4.4 (the consumer's attribution for the fibre and deep-cusp statements): not among this roadmap's sources and not opened; mentioned in C02 only as a lead.

Automatic checks set aside as false positives: a TeX-syntax hit in the volume route of 3.9 (line 3736), where an inline code span runs across a line break and its second line was read as outside code.

## Source issues

- none

## For the human reviewers

- none
