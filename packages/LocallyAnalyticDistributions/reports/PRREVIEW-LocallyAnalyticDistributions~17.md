# Review of LocallyAnalyticDistributions (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `c50442c`. The change adds AdicSpacesPartIV F1.17–F1.18 (weak formal schemes and their dagger generic fibres) to two *Needs:* lines of §0.CR.6.6. Both sections exist at this head, are stated over every complete discrete valuation ring, and cover how §0.CR.6.6 uses them (Spwf charts, étale maps, weak formal opens, dagger generic fibres and tubes); the Grosse-Klönne locators of those targets check out against the arXiv text, the supply direction is clean and `Suggested.lean` elaborates. Accepted with one small correction, which does not block (Layer 0's Dependencies and the supplier contracts do not yet name the new supplier sections); there are no format notes and nothing is left for a human to decide.

## C01 — Layer 0's Dependencies and the AdicSpacesPartIV row of the supplier contracts still name only F1.5, F1.7 and F1.11

Someone reading the dependency list or the supplier contracts won't see that §0.CR.6.6 now consumes AdicSpacesPartIV F1.17–F1.18. Only the two *Needs:* lines show it. The Dependencies of Layer 0 (line 681) read "AdicSpacesPartIV F1.5, F1.7 and F1.11 (weak completions, dagger spaces and tube finiteness)". The first row of the table under "From TauCetiRoadmap.AdicSpacesPartIV and TauCetiRoadmap.CrystallineCohomology" (line 2596) names the same three sections. The pull request's description says, under Bookkeeping, that the Dependencies and supplier contracts name the new sections, which does not yet hold for this roadmap.

To fix it, add "F1.17–F1.18 (weak formal schemes and their dagger generic fibres)" to the Dependencies of Layer 0. In the table row, add F1.17 and F1.18 to "Supplied by", and add their titles (*Weak formal schemes, their reductions and their completions*; *The dagger generic fibre of a weak formal scheme*) to "Named supplier targets".

## Verified sound

Adversarial table. The diff changes no statement, so the rows cover the statements the changed text cites (F1.17, F1.18), the §0.CR.6.6 targets whose *Needs:* lines changed, through their Checks, and the four headline theorems of `Suggested.lean`.

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| AdicSpacesPartIV F1.17, weakly complete localisation | `A = O_K⟨X⟩†`, `f = X` | `X − π = X(1 − πT)`, a unit of `A_X^†`; in `A[1/X] → K`, `X ↦ π`, it maps to `0` | Check true; separates `A_f^†` from `A[1/f]` | none |
| F1.17, degenerate and closed immersion | `Spwf(O_K)`; `Spwf(k) → Spwf(O_K)` | one point, ring `O_K`; homeomorphism of one-point spaces, `O_K → k` not bijective | true | none |
| F1.17, generality | GK §1.1, p. 7: mixed characteristic only; LAD needs mixed characteristic with perfect residue field | F1.17 holds over every complete DVR, which contains LAD's case | covers the use | none |
| AdicSpacesPartIV F1.18, dagger generic fibre | `O_K⟨X,Y⟩†/(XY − π)`; `Spwf(k)`; `Spwf(O_K⟨X⟩†)` | `|Y| = |π|/|X| ≤ 1` gives `|π| ≤ |X| ≤ 1`; `k ⊗ K = 0`, so empty; closed disc, tube of 0 is `{|X| < 1}` | true | none |
| §0.CR.6.6 nonproper finite-piece comparison, good reduction | `𝔘 = Spwf(O_K⟨x⟩†)`, `Y = A¹_k` | `H¹_rig(A¹_k/S₀) ⊗ K = 0`; `H¹_dR` of closed dagger disc `= 0` (integration keeps overconvergence, `|1/(n+1)| ≤ n+1`) | both sides 0 | none |
| same target, chart `xy = π` | `Y = {xy = 0}`, generic fibre `{|π| ≤ |x| ≤ 1}` | log rigid side `K₀·dlog x` (CR.6.5 Check), so `K` after `⊗K`; dagger annulus `H¹ = K·dx/x` | dimension 1 = 1 | none |
| same target, restriction to `x` invertible | `D(x̄) ⊂ Spwf(O_K⟨x⟩†)` | by F1.18(c) generic fibre `{|x| = 1}`, `H¹ = K·dlog x`; disc `H¹ = 0`; map `0 → K·dlog x` | Check true, not surjective | none |
| §0.CR.6.6 HK of Stein curves, `A¹_K` | `U_m = {|T| ≤ |π|^(−m)}`, `z_m = π^m T` | `z_(m+1) = π^(m+1)T = π z_m`; image of `U_m` has `|z_(m+1)| ≤ |π| < 1`; `H¹_HK = lim 0 = 0` | true | none |
| same target, boundary Check | `f ∈ K⟨z⟩` with sup `< 1`, `K` discretely valued | sup norm lies in `|π|^ℤ`, so `≤ |π|`; `|π^(1/n)| = |π|^(1/n) > |π|` for `n > 1` | true | none |
| `naHahnBanach` | `U = 0`; `U = V = K = ℚ_p` | `ℓ = 0`, `ℓ' = 0`, norms `0 = 0`; `ℓ' = ℓ`; `ℚ_p` locally compact so ball hypothesis holds | true | none |
| `naFrechet_openMapping` | `f = id`; `V = W = 0` | identity open; zero space trivially open | true | none |
| `tendsto_spectral_fixed_polynomial_gauss` | `n = 0`, so `P = 1` | `resultant(1, ·, 0, N) = 1^N = 1`; `entirePolynomialSpectral 0 B 1 = resultant(…, 0, 0) = 1`; difference `0` | limit 0 | none |
| `tateAlgebra_isCompactOperator` | `d = 0`; `d = 1`, `X ↦ p` in `B = K` | finite rank, so compact; image of unit ball `{Σ aₙpⁿ}` bounded in locally compact `K`; `X ↦ 1` excluded by `hf` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.CR.6.6 Nonproper finite-piece HK comparison | CrystallineCohomology §CR.6.5 (*Log rigid Hyodo–Kato cohomology*; *Proper log rigid and crystalline…*) | yes | yes | unchanged citation |
| same | CrystallineCohomology §CR.6.2 (*Uniformizer-dependent Hyodo–Kato maps*) | yes | yes, proper case only, as cited | unchanged citation |
| §0.CR.6.6 Nonproper finite-piece HK comparison | AdicSpacesPartIV F1.5 (*The Monsky–Washnitzer weak completion*) | yes | yes | unchanged citation, rewrapped |
| §0.CR.6.6 Nonproper finite-piece HK comparison | AdicSpacesPartIV F1.7 (*Dagger spaces*) | yes | yes | unchanged citation, rewrapped |
| §0.CR.6.6 Nonproper finite-piece HK comparison | AdicSpacesPartIV F1.11 (*Finiteness … strictly semistable formal scheme*) | yes | yes | unchanged citation, rewrapped |
| §0.CR.6.6 Nonproper finite-piece HK comparison | AdicSpacesPartIV F1.17 | yes (added in this pull request) | yes: Spwf, étale maps, opens, completion, over any complete DVR | new |
| §0.CR.6.6 Nonproper finite-piece HK comparison | AdicSpacesPartIV F1.18 | yes (added in this pull request) | yes: dagger generic fibre, specialisation, tubes | new |
| §0.CR.6.6 HK cohomology of Stein curves | CrystallineCohomology §CR.6.5 (both labels) | yes | yes | unchanged citation |
| §0.CR.6.6 HK cohomology of Stein curves | AdicSpacesPartIV F1.5, F1.7, F1.11 | yes | yes | unchanged, rewrapped |
| §0.CR.6.6 HK cohomology of Stein curves | AdicSpacesPartIV F1.17–F1.18 | yes | yes: non-quasi-compact weak formal models allowed; `Spwf(O_K⟨z_m⟩†)` | new |

- Source locators checked against the text: Grosse-Klönne (arXiv:1408.3346v1) §1.1, p. 7; Theorem 3.4, pp. 16–17; §3.6 and Corollary 3.7, p. 17; §3.11, pp. 18–19 (printed page numbers match).
- Seeded sample: all fifteen targets (§§0.2–4.16) lie outside the changed and affected text, so this change review did not re-check them. The internal labels on the changed lines (*Locally convex limits*, *Projective tensor and separated completion*, §0.2) resolve.
- Cross-roadmap citations resolved: 10 rows above, against this head. CrystallineCohomology §CR.6.5 and ProetaleCohomologyOfPAdicCurvesAndTowers §5.1 cite F1.17–F1.18 in the same way.
- Library: the pinned Tau Ceti has dagger algebras and weak completions (`TauCeti/RingTheory/Dagger/`) but no weak formal schemes or dagger spaces, so the module docstring's "not statable" note for §0.CR.6.6 still holds.
- Dependency check: `depcheck: 25 roadmaps, 103 edges, 0 problem(s)` (no UPWARD or CYCLE line).
- Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, four `declaration uses sorry` warnings, nothing else; the elaborated types of its 8 declarations show no dropped binder.
- The automatic checks all passed. Nothing changes outside the folders the pull request owns. The one other open pull request that changes this roadmap merges cleanly with this head.
- Duplication audit: no layer, item or id removed or retitled (no heading changed). Weak formal schemes have no other owner on main or in the open pull requests searched.

Overlap check: read CompactOperators, PadicFunctionalAnalysis and RestrictedPowerSeries; nothing shared with the change. The change consumes weak formal schemes and dagger generic fibres, which AdicSpacesPartIV owns (F1.17–F1.18). ProetaleCohomologyOfPAdicCurvesAndTowers and PadicDifferentialEquationsAndRigidCohomology use them and cite the same sections.

Source independence: changed passages only; 2 passages compared with 1 source (Grosse-Klönne, arXiv:1408.3346v1, §1.1 and §3.6), none shared (the added text is a citation and a 7-word gloss). The largest share of the README's locators is Colmez's works, about 17 of 128 "Source" locators. Contents were not compared, because no layer was added, removed or reordered.

Research link: the README says Layers 1–4 (the Amice transform, Amice–Vélu–Vishik, the Mellin transform, Coleman's finite-slope theory in families) feed non-ordinary p-adic L-functions and eigenvarieties. §0.CR.6.6 gives the Hyodo–Kato comparisons for Stein curves and Drinfeld-type towers used by Colmez–Dospinescu–Nizioł (arXiv:1801.06686), after Grosse-Klönne. This rests on the README and the Grosse-Klönne text I read.

## Not verifiable

- none

## Source issues

- **Misprint** in Grosse-Klönne, *Frobenius and monodromy operators in rigid analysis, and Drinfel'd's symmetric space* (arXiv:1408.3346v1) at §3.2, p. 16: the source says the restriction to an open Y′ gives an open embedding of the primed simplicial log scheme with boundary into itself; it should be into the unprimed (P•, V•); affects nothing.

## For the human reviewers

- none
