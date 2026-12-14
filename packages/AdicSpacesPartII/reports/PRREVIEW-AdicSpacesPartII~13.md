# Review of AdicSpacesPartII (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 141 changed lines since `c50442c`. The change adds one unit, R1.10 (the Lie algebra of an analytic group), with its bookkeeping lines; the folder is identical to the one the previous review read, and the pins are the same. The definition, statements (i)–(v) and the three Checks of R1.10 were recomputed here (the bracket's sign against Tau Ceti's convolution commutator included), its citations resolved on `main` and at the pins, the README compared with the merge base, and the description read against the head. Accepted with no finding: two format notes on the new text, and four small corrections and three format notes on untouched text, none blocking. Left for a human: the one source the change cites, Jantzen's book, has no open copy, so R1.10's wording was not compared with it.

## C01 — Untouched text: R0.22's route for (ii) uses a topologically nilpotent unit near `y`, and its *Needs:* line names nothing that provides one

The sketch (line 8166) makes the residue-field map continuous because both valuation topologies are defined by the powers of a topologically nilpotent unit near `y`. Nothing it cites passes from an analytic point to an open Tate affinoid neighbourhood. A separate pull request could add Tau Ceti `TauCeti.AdicSpace.IsAnalytic` to the *Needs:* line and say that `ϖ` is a topologically nilpotent unit of such a neighbourhood, carried to `x` by R0.21 (v).

## C02 — Untouched text: the consumer paragraph omits EtaleHomotopyTypes §6.3, which also cites R0.19.12

The paragraph at line 11154 lists the sections of EtaleHomotopyTypes that use R0.19.12 and stops at §6.2. The *Needs:* line of EtaleHomotopyTypes §6.3 (line 843 of its README on `main`) cites AdicSpacesPartII §R0.19.12 as well. The list would end "6.2 and 6.3".

## C03 — Untouched text: R0.19.9 still plans `Pro`, `Pro.mk` and `Pro.homEquiv` as names of this roadmap, though the pinned Tau Ceti has the carrier

Line 7515 places these suggested names in `TauCetiRoadmap.AdicSpacesPartII`, while R0.19.11–12 identify the carrier with `TauCeti.Pro` (`TauCeti/CategoryTheory/Pro/Basic.lean`). A separate pull request could add an *In Tau Ceti:* line to R0.19.9; the statements stay.

## C04 — Untouched text: 87 of the 96 `example`s of `Suggested.lean` are admitted with `sorry`

An admitted example tests nothing beyond the README Check it mirrors (the first are at lines 112–118). A separate pull request could prove those that close quickly and leave the rest to the README Checks.

## N01 — The last paragraph of R1.10 writes seven proposed declarations in code font without calling them suggested names

At lines 10761–10765, `AdicSpace.lieAlgebra G`, `AdicSpace.lieAlgebra.map`, `.bracket_spec`, `.derivationEquiv`, `.adjoint`, `.analytificationEquiv` and `.baseChangeEquiv` read as declarations; none is in `Suggested.lean` or the pinned libraries. R0.22 labels its own "suggested names"; the same two words here would mark these as proposals.

## N02 — The new row of the supplier table (line 11334) gives library line numbers after the file names

The numbers (`DualNumber.lean:46`, `Lie/Basic.lean:62,74`, `Affinoid/Basic.lean:690`, `Points.lean:36`, `Tangent/Basic.lean:502,565`, `Tangent/Lie/Basic.lean:233`) are right at the pin and drift at the next bump. The file names alone suffice.

## N03 — Untouched text: three links under "From the analytic suppliers" (lines 11414–11416) are pinned to commits

Each could link the README by its path on `main`, or name the roadmap.

## N04 — Untouched text: `Suggested.lean` picks the ideal of `IsAdicRing.ideal` by `Classical.choose` (line 189) and has a `letI` in the statement of `IsAdicRing.adicCompletion` (line 202)

Taking the ideal as an argument, and a named instance in place of the `letI`, would state both more cleanly.

## N05 — Untouched text: R0.22's sketch cites `IsFinite.quasiCompact` and `IsFinite.quasiFinite` (lines 8160–8163) as if declared

Neither is in `Suggested.lean`. "Finite morphisms are quasi-compact and, when locally of weakly finite type, quasi-finite (R0.13)" says the same in prose.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| R1.10 set-up: `A° = K° + m_A`, `Spa A` one point | `A = K[ε]`, `K[ε,ε′]` (dim 4), `K[T]/(T−1)^p` | `(a+n)^k = Σ_{j<N} C(k,j)a^{k−j}n^j`: bounded iff `|a| ≤ 1`; residue `a^k` unbounded for `|a|>1`; supports are `m_A`, only `K°` continuous | true |
| Bracket via `x̃ỹx̃⁻¹ỹ⁻¹` | `GL₂`, `X = E₁₂`, `Y = E₂₁` | `(1+a+b+εε′XY)(1−a−b+εε′XY) = 1 + εε′(XY−YX)`; `[E₁₂,E₂₁] = diag(1,−1)`; inverse commutators give `diag(−1,1)` | true; Check agrees |
| (i) existence and uniqueness of `[x,y]` | `B → K[ε,ε′]`, `e* + εδ₁ + ε′δ₂ + εε′D` | both images unit iff `δ₁=δ₂=0`; then `D(bc) = e(b)D(c)+e(c)D(b)`; commutator at `ε=0` is `ỹỹ⁻¹ = 1` | true |
| (i) `Lie(G) ≅ Der_K(B,K)` at `e*` `≅ (m_e/m_e²)*` | `G_a`, `G_m`, trivial group, `c = 0` | `T ↦ aε`; `T ↦ 1+aε`; `Hom(Spa K[ε], Spa K)` one point so `Lie = 0`; `ε ↦ 0` gives the unit | true |
| (ii) distribution algebra; `[x,y] = δ_xδ_y − δ_yδ_x` | `μ,ν ∈ Hom(A_n,K)` | `w_n*(m_e) ⊆ m⊗1+1⊗m`, so `μν` kills `m_e^{2n+1}`; `(1+εδ_x)(1+ε′δ_y)(1−εδ_x)(1−ε′δ_y) = 1+εε′(δ_xδ_y−δ_yδ_x)` | true; sign equals `Derivation.coe_bracket` (`d₁⋆d₂ − d₂⋆d₁`) |
| (iii) `dφ`, `Ad`, open immersions | `det`; `g = diag(t,1)`; `{|T|=1} ⊂ G_m^ad` | `det(1+εX) = 1+ε·tr X`; `gE₁₂g⁻¹ = tE₁₂`; `1 ± aε` power-bounded, induced map `a ↦ a` | true |
| (iv) pairing with invariant differentials | `G_m`, `x = 1+aε`, `dT/T` | `δ_x(T−1) = a`, `m/m² = K·[T−1]`, pairing `= a` | true, perfect |
| (v) base change | `K[ε] ⊗̂_K L`; `B_L = B ⊗̂_K L` | `= L[ε]`, plus ring `L° + (K·L°)ε = L° + Lε = L[ε]°`; `B_L/m_e²B_L = (B/m_e²) ⊗_K L` | true |
| Non-example Check | `μ_p` in char `p`; `μ_n`, `n ∈ K^×`; `[p]` on `G_m` | `(1+aε)^p = 1`: `Lie = K` on one point; `(1+aε)^n = 1+naε`: `Lie = 0`; `d[p] = p = 0` | true |
| Rigid groups: `r_K(G)` is an analytic group | `r_K(Sp K)` | supplier §8.3 states compatibility with products and full faithfulness; `r(Sp K) = Spa(K,K°)` is its Check | true |
| Description: AdicSpacesPartII gains R1.10 and nothing else | diff of the folder against the merge base | 1 heading added, 0 removed, 0 Lean declarations changed | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R1.10 | RigidAnalyticGeometry §1.1 | `main` | yes: finite algebras over an affinoid algebra are affinoid (`IsAffinoidAlgebra.of_finite`), noetherianity, closed ideals | |
| R1.10 via R1.7 (*rigid-adic-quasi-separated-equivalence*, *rigid-adic-comparison-functor*) | RigidAnalyticGeometry §§8.2–8.3 | `main` | yes: `r` fully faithful on rigid spaces, compatible with products | |
| R1.10 via R0.9 (*affinoid-homomorphism-continuous*) | RigidAnalyticGeometry §1.1 | `main` | yes: `K`-algebra maps of affinoid algebras are continuous | |
| R1.10 (iv), pointer | ReductiveGroups Layer 2 | `main` | yes: Lie algebra and adjoint representation of an affine group scheme | not in *Needs:* |
| FiniteFlatGroupsAndIntegralPadicHodgeTheory scope (this pull request) | AdicSpacesPartII §R1.10 | this head | yes | consumer |

- **Earlier findings.** The previous review had none. The folder has not changed since the head it read; its remarks stand and are C01–C04 and N01–N05 above.
- **The record.** One heading added (R1.10); no layer or item removed, retitled or renumbered; the six deleted lines are rewraps and "closes with" → "then collects". No Lean declaration changes.
- **Library declarations opened at the pins: 10.** Mathlib `DualNumber`, `LieRing`, `LieAlgebra`, `CategoryTheory.Grp`, `CategoryTheory.Hom.group`; Tau Ceti `TauCeti.AdicSpace.ofPairHomEquiv` (complete T0 sheafy pairs), `TauCeti.tangentKer`, `TauCeti.derivationMulEquivTangentKer`, `Derivation.instLieAlgebraCounitAlgebra` with `Derivation.coe_bracket`, `TauCeti.AffineGroupSchemeCat.algebraPointsFunctorIsoCoordinatePointsFunctor`. All exist in the files the table names.
- **Citations resolved:** 5 cross-roadmap (table above) and 11 labels of this README (R0.7, R0.9, R1.1, R1.7, R1.8, R1.9), each present and stating what R1.10 uses.
- **Automatic checks.** Dependency check: `depcheck: 26 roadmaps, 109 edges, 0 problem(s)`; no UPWARD or CYCLE line. `Suggested.lean` elaborates with exit 0, 158 `sorry` warnings and no other message. The scanner hits all lie in untouched text (C04, N03, N04).
- **Sources.** None of the 15 seeded targets lies in the changed text, and the change flags no locator as unverified. The only new locators are the three into Jantzen.
- **Overlap check:** read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV, ClassicalAdicEtaleCohomology, PerfectoidSpaces, DiamondsAndVStacks; nothing shared (none mentions a Lie algebra). Searched by object as well: ReductiveGroups Layer 2 owns the Lie algebra of an affine group scheme, LocallyAnalyticDistributionsPartII and LocallyAnalyticRepresentationsOfLocalGroups treat p-adic Lie groups and group germs; R1.10 is the only owner for adic analytic groups. The two open pull requests that also change this folder merge cleanly with this one and drop no id.
- **Source independence:** changed passages only; 0 passages compared with 0 sources, since the one source they cite (Jantzen 2003, Part I, 7.1, 7.7, 7.9) has no open copy; largest share of the README's locators is Huber96 (not readable); contents not compared, no layer being added, removed or reordered.
- **Research link:** the roadmap builds Huber's foundations of adic spaces (Huber 1994, 1996), which Scholze–Weinstein's Berkeley lectures (2020) build on; R1.10 supplies the Lie algebra of an analytic group that FiniteFlatGroupsAndIntegralPadicHodgeTheory's scope assigns here. Rests on the README's overview and consumers paragraph.

## Not verifiable

- Jantzen, *Representations of Algebraic Groups* (AMS, 2003), Part I, 7.1 (pp. 95–96), 7.7 (pp. 100–101), 7.9 (p. 102), cited in R1.10 (ii)–(iii): the sources service found no legal copy. The statements cited were recomputed (table above).

Automatic checks set aside as false positives: the two names `AdicSpace.IsFinite.finite_residueFieldCompletion` and `AdicSpace.IsFinite.residuePlus_eq_localization` were reported as undeclared names presented as this roadmap's declarations, but R0.22 introduces both with the words "suggested names", so they are marked as proposals.

## Source issues

- none

## For the human reviewers

- Not tested: the only source the change cites, Jantzen 2003 (R1.10, three locators), has no open copy, so R1.10's wording and the three locators were not compared with it.
