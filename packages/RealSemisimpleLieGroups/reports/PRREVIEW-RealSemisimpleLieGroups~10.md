# Review of RealSemisimpleLieGroups (pull request #8513 at ee76a09)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 86 changed lines since `3842257`. The two added sections, §2.6 (the Jordan decomposition and the Jordan projection) and §5.8 (the Jordan projection as asymptotic displacement), are true at the generality stated: I recomputed the route, the four properties of `λ`, the spectral radius formula and every Check on split, non-split, nonlinear and degenerate cases, and no finding remains. There are five small corrections and two format notes, none blocking: §2.6 should also cite Kostant's Proposition 2.1, which states it exactly; §5.8's route stops at a statement Quint gives without proof; three list lines are missing; pull request #6774 also adds a §5.8; and old passages still end Layer 5 at §5.7. Nothing about these sections is left for a human to decide.

## C01 — §2.6's decomposition is Kostant's Proposition 2.1 at exactly the section's generality, but the section cites only a narrower source

§2.6 defines elliptic elements through `Ad` and states the decomposition for every connected Lie group with semisimple Lie algebra, nonlinear ones included (its fourth Check, on the universal cover of `SL₂(ℝ)`, relies on this). The one source it cites, Quint §II.2.4, covers only the real points of reductive algebraic groups. There an element is elliptic when it lies in a compact subgroup, and Quint states that the decomposition exists but not that it is unique. Kostant, *On convexity, the Weyl group and the Iwasawa decomposition*, Proposition 2.1 (p. 419), states the unique decomposition `g = ehu` with §2.6's definitions for any Lie group with Lie algebra `𝔤`, and its proof is §2.6's route. The README already lists Kostant §2 in its References. Citing Proposition 2.1 next to Quint (line 617) would give the statement a source at the generality it claims.

## C02 — §5.8's route ends at a statement Quint gives without proof, so the case it reduces to has no argument

After reducing to `Int(𝔤₀)`, the route says that there "the formula is Quint's (… §II.2.5, the spectral radius formula …)" (lines 1197–1200). In Quint's §II.2.5 the formula is a single line among background facts on the Cartan decomposition (p. 15 of the author's copy), with no proof; the opening of §II.2 sends the reader to textbooks. An implementer who reaches the adjoint case therefore has no route. One sentence naming the argument would close this. For example: take a finite-dimensional representation `ρ` on which `K_θ` acts orthogonally and `A` by symmetric operators, with highest restricted weight `χ`. Then `‖ρ(g)‖ = e^{χ(d_𝔞(o, g·o))}` (§II.2.5) and the spectral radius of `ρ(g)` is `e^{χ(λ(g))}` (§II.2.4). Gelfand's formula (`spectrum.pow_norm_pow_one_div_tendsto_nhds_spectralRadius`) then gives the limit of `χ(d_𝔞(o, gⁿ·o))/n`, and representations whose highest weights span `𝔞*` determine the vector limit. That last input would need a source of its own.

## C03 — The addition leaves out three list lines that its new sections call for

Both sections cite Quint's paper, but `## References` (lines 1492–1525) does not list it. `## Downstream consumers` (lines 1239–1244) does not name NonpositiveCurvatureAndDiscreteGroupsDictionary, whose 3.1 and 3.2 use §2.6 and whose 3.2 uses §5.8. `### From Mathlib` (lines 1375–1381) names `LieDerivation.IsKilling.exists_eq_ad` but not `Module.End.exists_isNilpotent_isSemisimple`, which §2.6's route also uses. A supplier addition may append all three: a References entry for J.-F. Quint, *Divergence exponentielle des sous-groupes discrets en rang supérieur*, Comment. Math. Helv. 77 (2002), 563–608, §§II.2.4–II.2.5; a consumer sentence naming §§2.6 and 5.8; and the Mathlib name.

## C04 — Pull request #6774 also adds a §5.8 to this README; the second to merge renumbers its addition and its citations

Pull request #6774 (HyperkahlerAndQuaternionKahlerGeometryDictionary) adds `### 5.8 Quaternionic hyperbolic space` at the same place, the end of Layer 5. The merge-order block of this description puts #6774 first. If that order holds, the section here becomes §5.9, and so do the consumer's citations of §5.8 (its README lines 107, 828, 835, 900, 1663 and 1778).

## C05 — Untouched text: four old passages of `README.md` describe Layers 2 and 5 without §§2.6 and 5.8

- The overview calls Layer 5 "the geometry of G/K, ending with complex hyperbolic space" (line 53).
- Layer 5's Examples are "worked through §§5.2–5.7" (line 1220).
- The Ordering paragraph's sentence on Layer 5 stops at §5.7 (lines 1236–1237).
- The Layer 2 and Layer 5 entries of Scope and ownership (lines 1260–1268 and 1276–1283) list neither the Jordan decomposition and projection nor the spectral radius formula.

A reader of those passages does not learn that the new sections exist. A supplier addition leaves old lines as they are (only the Ordering paragraph may take a sentence appended at its end), so this belongs in a separate pull request. The review of pull request #6774 raised the first two passages for its own §5.8.

## N01 — §2.6's Needs line (lines 636–637) does not list §1.2

Its eigenvalue bullet uses the restricted root space decomposition and the multiplicities `m_α`, which the section reaches only through §2.4. Listing §1.2 would make the line say what the bullet uses.

## N02 — `λ` now has three meanings

`λ` names a restricted root in Conventions (lines 84–85) and in §§1.1–2.4, the Jordan projection in §§2.6 and 5.8, and the eigenvalues `λ_i(g)` in §2.6's `SL_d` bullet. §2.6 writes roots as `α`. A clause saying so would keep `λ(H₀)` and `λ(g)` from being read alike.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.6 Jordan decomposition, existence and uniqueness | `−diag(2, ½) ∈ SL₂(ℝ)`; central `z` of the universal cover; `SU(2)` | `g_e = −1`, `g_h = diag(2, ½)`, `g_u = 1`; `z = z·1·1`, since `Ad(z) = 1` forces `X = N = 0`; in `SU(2)` every element is elliptic | holds | C01 (source) |
| §2.6 route: `s`, `h`, `e`, `u`, `X`, `N` | Jordan–Chevalley theorem over the perfect field `ℝ`; `exists_eq_ad` (Cartan's criterion, char 0) | `u = s⁻¹Ad(g)`; `h` real since `|μ| = |μ̄|`; `log h` acts by `log|μ|`, a derivation on `[V_μ, V_ν] ⊆ V_{μν}` | holds | none |
| §2.6 `λ(hgh⁻¹)`, `λ(gⁿ)`, `λ(g⁻¹)` | `diag(e², e⁻¹, e⁻¹)`; `n = 0` | `λ(g⁻¹) = diag(1, 1, −2) = −w₀·diag(2, −1, −1)`; `λ(1) = 0 = 0·λ(g)` | holds | none |
| §2.6 eigenvalue moduli of `Ad(g)` | `−diag(2, ½) ∈ SL₂(ℝ)`; `diag(2i, −i/2) ∈ SL₂(ℂ)` as real | `4, ¼, 1` against `e^{±2 log 2}`, `dim 𝔞 = 1`; `4, 4, ¼, ¼, 1, 1` against `m_α = 2`, `dim(𝔪 ⊕ 𝔞) = 2` | holds | none |
| §2.6 `SL_d` formula | `[[2, 1], [0, ½]]`; `−diag(2, ½)` | elliptic part: equal moduli, product `1`, so modulus `1`; both give `λ = diag(log 2, −log 2)` | holds | none |
| §2.6 Checks 3 and 5 | antidiagonal `(1, −1, 1)`; `[[2, 1], [0, ½]]` | determinant `1`, conjugates `diag(e², 1, e⁻²)` to its inverse; `‖g‖²_F = 21/4`, `σ = 2.24768`; eigenvectors `[[1, 2], [0, −3]]` | true | none |
| §2.6 Check 4 | central `z ≠ 1` of the universal cover of `SL₂(ℝ)` | `Ad(z) = 1`, so elliptic; `⟨z⟩ ≅ ℤ` is closed and discrete, so it lies in no compact set | true | none |
| §5.8 spectral radius formula | `[[2, 1], [0, ½]]`, `n = 1, 10, 30`; `diag(2i, −i/2) ∈ SL₂(ℂ)` | `log σ₁(gⁿ)/n = 0.810, 0.712, 0.699 → log 2 = 0.693`; complex case exactly `log 2` for every `n` | holds | none |
| §5.8 norm corollary | `diag(2, ½)`, Killing metric `2(dx² + dy²)/y²` | `|λ|_o = (4·2(log 2)²)^{1/2} = 2√2 log 2`; `d(i, 4ⁿi)/n = √2·2 log 2` | equal | none |
| §5.8 route, reduction to `Int(𝔤₀)` | LieGroups 9.2 datum (compact `G^Θ`); §2.2; Quint §II.2.5 setting | `G^Θ = Ad⁻¹(K_θ)`; `KAK` middle factor goes to `exp ad H`; Quint's `μ`, `λ` on `𝐆_ad(ℝ)` restrict to its identity component | holds; adjoint case only stated by Quint | C02 |
| §5.8 Check 2 | `u = [[1, 1], [0, 1]]`, `n = 1, 10, 100, 1000` | `σ₁ = 1.618, 10.099, 100.010, 1000.001 = (n + √(n² + 4))/2`; `2 log σ₁ − 2 log n = 0.96, 0.020, 2·10⁻⁴, 2·10⁻⁶` | true | none |
| §5.8 Check 3 | `n = 5, 10, 20` | `(gⁿ)₁₂ = 21.3125, 682.666, 699050.67 = (2/3)(2ⁿ − 2⁻ⁿ)`; `σ₁/(2ⁿ√13/3) = 0.9997, 1.0000, 1.0000` | true | none |
| §2.6 source (C01) | Kostant Prop. 2.1, p. 419; Quint §II.2.4 | Kostant: any Lie group with Lie algebra `𝔤`, `Ad`-elliptic, unique. Quint: real points, compact-subgroup elliptic, existence only | Kostant matches §2.6 | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6 | LieGroups Layer 9 | yes, on main (§9.5) | yes: the reflection representatives in `N_K(𝔞)` and the closed chamber, used for `w₀` and `λ(g⁻¹)` | used through §2.3 |
| §5.8 | LieGroups Layer 9 | yes, on main (§§9.2, 9.5) | yes: the `CartanInvolution` datum with compact `G^Θ`, and `kakDecomposition` behind `d_𝔞` | — |

- Downstream use: NonpositiveCurvatureAndDiscreteGroupsDictionary §3.2's `λ(γ) = lim μ(γⁿ)/n`, 4 clauses: `G` connected with semisimple Lie algebra and a datum → §5.8's hypotheses; `μ(g) = d_𝔞(o, g·o)` → HigherTeichmullerTheoryDictionary §3.2 on §5.5; `λ` → §2.6; the limit → §5.8. Its §3.1 proximality, 3 clauses: `λ` → §2.6; the moduli `e^{α(λ(g))}` → §2.6, second bullet; the `SL_d` formula → §2.6, fourth bullet.
- Previous review (of pull request #6774 at `dcb1c3c`, a different change that adds a different §5.8): it had no finding. Its C01 (old passages end Layer 5 at §5.7) is not repaired at this head (line 53, line 1220) and is carried here as C05.
- Source locators checked (4): Quint §II.2.4 (author's copy pp. 14–15) and §II.2.5 (p. 15); Kostant Prop. 2.1 (p. 419) and Prop. 2.4 (p. 422, the source of `existsUnique_ad_mem_closedChamber`). Quint's venue was read on the EMS Press page: Comment. Math. Helv. 77, no. 3 (2002), 563–608.
- Library declarations opened (5): `Module.End.exists_isNilpotent_isSemisimple` (`Mathlib/LinearAlgebra/JordanChevalley.lean`, over a perfect field); `LieDerivation.IsKilling.exists_eq_ad` (`Mathlib/Algebra/Lie/Derivation/Killing.lean`); `LieAlgebra.HasTrivialRadical.instIsKilling` (`Mathlib/Algebra/Lie/CartanCriterion.lean`, char 0); `spectrum.pow_norm_pow_one_div_tendsto_nhds_spectralRadius` (`Mathlib/Analysis/Normed/Algebra/GelfandFormula.lean`); and `existsUnique_ad_mem_closedChamber` in `Suggested.lean`, whose hypotheses are §2.6's.
- Cross-roadmap citations resolved: LieGroups Layer 9 (two rows above). The consumer's descriptions of §§2.6 and 5.8 (its lines 99–107, 772, 828–835 and 1771–1780) match what the sections state. HigherTeichmullerTheoryDictionary §3.2 defines `μ` through §5.5.
- Record and supplier-addition check: no line of the merge-base README is removed or changed. The 86 added lines all lie inside §2.6 (before Layer 2's Examples) and §5.8 (before Layer 5's Examples), and both ids are the next free ones. There is no record line, gap, instruction or hidden text, and no added list line. Duplication: no roadmap on main, open pull request, Mathlib or Tau Ceti states the real Jordan projection or the spectral radius formula. ReductiveGroups §4.1's point decomposition `g = g_s g_u` is a different object.
- Automatic checks: all passed. Dependency check `depcheck: 118 roadmaps, 534 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 3842257c70d2`; no file changes outside the two roadmap folders of the pull request. Elaboration of `Suggested.lean` (unchanged by the diff): exit 0, 12 `sorry` warnings and nothing else. No declaration was added, so there was no signature to compare.
- Filed text: none found.

Overlap check: read LieGroups, LieGroupsPartII, BallQuotientsAndComplexHyperbolicLattices, HigherTeichmullerTheoryDictionary (open) and ReductiveGroups §4.1; nothing shared. The Jordan decomposition and projection of a real Lie group and the spectral radius formula are owned here (§§2.6, 5.8). HigherTeichmullerTheoryDictionary §3.2 owns the Cartan projection `μ`, defined through §5.5. HyperkahlerAndQuaternionKahlerGeometryDictionary's open revision takes the same id §5.8 for another section (C04).

Source independence: changed passages only. 8 passages (the definitions, route, bullets, citation and Checks of §2.6; the statement, route and Checks of §5.8) were compared with 2 sources (Quint §§II.2.4–II.2.5; Kostant Prop. 2.1 and its proof). Nothing is shared beyond formulas and the phrase "pairwise commuting". §2.6's route takes the steps of Kostant's proof, the standard argument, in its own words: the longest shared run is 8 words ("since Ad g commutes with h and u"). Largest share: Knapp2002, 18 of 57 named-source citations, unreadable. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: §2.6's Jordan projection and §5.8's spectral radius formula are the inputs of Benoist's limit cone and Quint's growth indicator (Quint 2002, Comment. Math. Helv.). NonpositiveCurvatureAndDiscreteGroupsDictionary §§3.1–3.2 uses them for proximality and limit cones. This rests on that README and on Quint's text, read here.

Scope: mainstream mathematics — §2.6's decomposition is Kostant, Ann. Sci. ÉNS (4) 6 (1973), Prop. 2.1 (read on Numdam). §§2.6 and 5.8 are stated in Quint, Comment. Math. Helv. 77 (2002) 563–608, §§II.2.4–II.2.5 (venue on EMS Press; text from the author's page). Neither author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The section numbering of the published version of Quint 2002: only the author's copy was read. Its §§II.2.4 and II.2.5 hold what is cited, and the publisher's page confirms the venue only.
- Knapp2002, the README's most-cited source, is settled as uncertified and was not read. The changed passages do not cite it.

## Source issues

- none

## For the human reviewers

- **Not tested:** Knapp2002, the README's most-cited source (18 of 57 named-source citations), is uncertified and its text was not compared. The changed passages cite only Quint 2002 (read) and rest on Kostant 1973 (read).
