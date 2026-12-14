# Review of AdicSpacesPartII (pull request #6292 at 00ef3d5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 141 changed lines since `c5d46a6`. The change adds one unit, R1.10 (the Lie algebra of an analytic group), with its bookkeeping lines; its definition, statements (i)–(v) and three Checks were recomputed (including the sign of the bracket against Mathlib's matrix bracket and Tau Ceti's convolution commutator), its citations resolved at `main` and the pins, the README compared with the merge base, and the description read against the head. Accepted with no finding: two format notes on the new text, and four small corrections and three format notes on untouched text carried from the previous review, none blocking. Left for a human: the only source the change cites, Jantzen's book, has no open copy, so R1.10's wording was not compared with it.

## C01 — Untouched text: R0.22's route for (ii) uses a topologically nilpotent unit near `y`, and its *Needs:* line names nothing that provides one

This is carried over from the previous review and still holds at this head. The sketch at line 8166 makes the residue-field map continuous because both valuation topologies are defined by the powers of a topologically nilpotent unit near `y`. Nothing it cites passes from analytic points to an open Tate affinoid neighbourhood. A separate pull request could add Tau Ceti `TauCeti.AdicSpace.IsAnalytic` (`TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/LocallyTate.lean`) to the *Needs:* line. It could also say that `ϖ` is a topologically nilpotent unit of such a neighbourhood, carried to `x` by R0.21 (v).

## C02 — Untouched text: the consumer paragraph omits EtaleHomotopyTypes §6.3, which also cites R0.19.12

Line 11155 says that EtaleHomotopyTypes' "§§0.1, 3.0a, 3.1 and 6.2 use R0.19.12". The *Needs:* line of EtaleHomotopyTypes §6.3 (line 843 of its README) cites AdicSpacesPartII §R0.19.12 as well. The paragraph would read "§§0.1, 3.0a, 3.1, 6.2 and 6.3".

## C03 — Untouched text: R0.19.9 still plans `Pro`, `Pro.mk` and `Pro.homEquiv` as names of this roadmap, though the pinned Tau Ceti has the carrier

Line 7516 places these suggested names in `TauCetiRoadmap.AdicSpacesPartII`. R0.19.11–12 identify the carrier with `TauCeti.Pro` (`TauCeti/CategoryTheory/Pro/Basic.lean`, `Hom.lean`). A separate pull request could add an *In Tau Ceti:* line to R0.19.9; the statements stay.

## C04 — Untouched text: 87 of the 96 `example`s of `Suggested.lean` are admitted with `sorry`

An admitted example tests nothing beyond the README Check it mirrors (the first are at lines 112–118). A separate pull request could prove those that close quickly and leave the rest to the README Checks.

## N01 — The last paragraph of R1.10 writes seven proposed declarations in code font without calling them suggested names

At lines 10761–10765, `AdicSpace.lieAlgebra G`, `AdicSpace.lieAlgebra.map`, `.bracket_spec`, `.derivationEquiv`, `.adjoint`, `.analytificationEquiv` and `.baseChangeEquiv` read as declarations. None exists in `Suggested.lean` or the pinned libraries. R0.22 and R1.7 label theirs "suggested names"; the same two words before this list would mark these as proposals.

## N02 — The new row of the supplier table (line 11334) gives library line numbers after the file names

The numbers (`DualNumber.lean:46`, `Lie/Basic.lean:62,74`, `Affinoid/Basic.lean:690`, `Points.lean:36`, `Tangent/Basic.lean:502,565`, `Tangent/Lie/Basic.lean:233`) are right at the pin but drift at the next bump. The file names alone suffice.

## N03 — Untouched text: three links under "From the analytic suppliers" (lines 11414–11416) are pinned to commits

Each could link the README by its path on `main`, or name the roadmap.

## N04 — Untouched text: `Suggested.lean` picks the ideal of `IsAdicRing.ideal` by `Classical.choose` (line 189) and has a `letI` in the statement of `IsAdicRing.adicCompletion` (line 202)

Taking the ideal as an argument, and using a named instance in place of the `letI`, would state both more cleanly.

## N05 — Untouched text: R0.22 cites `IsFinite.quasiCompact` and `IsFinite.quasiFinite` in its sketch as if declared

Neither is in `Suggested.lean`. "Finite morphisms are quasi-compact and, when locally of weakly finite type, quasi-finite (R0.13)" says the same in prose. The same holds for the suggested names of R0.19.11, R0.19.12 and R0.21.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| R1.10 set-up: `A° = K° + m_A` for finite local `A` with residue field `K` | `A = K[ε]`; `A = K[T]/(T^p − 1)` in characteristic `p` | `(a+n)^k = Σ_{j<N} C(k,j)a^{k−j}n^j` is bounded iff `|a| ≤ 1`; for `|a| > 1` the residue `a^k` is unbounded; valuations kill `m_A`, so one point | true |
| Bracket defined by the commutator `x̃ỹx̃⁻¹ỹ⁻¹` | `GL₂`, `X = E₁₂`, `Y = E₂₁` | product `= 1 + εε′(XY − YX)`; `[E₁₂,E₂₁] = diag(1,−1)`; the reversed commutator gives `diag(−1,1)` | true; matches Mathlib's matrix bracket and the Check |
| (i): `[x,y]` exists and is unique | maps `B → K[ε,ε′]` over `e*`, written `e* + εδ₁ + ε′δ₂ + εε′D` | both images are the unit iff `δ₁ = δ₂ = 0`; `D` is then a derivation; the commutator's two images are `e` | true |
| (i): `Lie(G) ≅ Der_K(B,K)` at `e*`, `≅ (m_e/m_e²)*` | `G_a` (`e*T = 0`), `G_m` (`e*T = 1`); `c = 0`; composite `cd` | `T ↦ aε`, `T ↦ 1+aε`; dimension 1 each; `ε ↦ 0·ε` gives the unit; `(ε↦cε)∘(ε↦dε) = ε↦cdε` | true |
| (ii): distribution product and `[x,y] = δ_xδ_y − δ_yδ_x` | affine `G`, `w_n* = (π⊗π)∘Δ` | `(μν)(b) = Σ μ(b₁)ν(b₂)`; commutator `↦ 1 + εε′(δ_xδ_y − δ_yδ_x)` | true; the sign agrees with `Derivation.coe_bracket` (`d₁⋆d₂ − d₂⋆d₁`) |
| (iii): `dφ`, `Ad` | `det : GL_n → G_m`; `g = diag(t,1)`, `X = E₁₂` | `det(1+εX) = 1 + ε·tr X`; `gE₁₂g⁻¹ = tE₁₂` (`t⁻¹E₁₂` under the inverse convention) | true |
| (iii): an open-immersion homomorphism induces an isomorphism | `{|T| = 1} ⊂ G_m^ad` | `T ↦ 1+aε` is defined on `K⟨T,T⁻¹⟩` because `1 ± aε` is power-bounded; the induced map is `a ↦ a` | true |
| (iv): perfect pairing with the unit fibre of invariant differentials | `G_m`, `x = 1+aε`, `ω = dT/T` | `δ_x(T−1) = a`; `m/m² = K·[T−1]`; `⟨x, dT/T⟩ = a` | true, nondegenerate |
| Non-example: `μ_p`, `μ_n`, `[p]` | characteristic `p`; `n` invertible in `K` | `(1+aε)^p = 1` gives `Lie(μ_p) = K` on one point; `(1+aε)^n = 1+naε` gives `Lie(μ_n) = 0`; `d[p] = 0` | true |
| (v): base change to `L` | `Spa K[ε] ×_{Spa K} Spa(L,L°)` | `K[ε]⊗̂_K L = L[ε]`; the plus ring is `L° + Lε = L[ε]°`; `(B/m_e²)⊗_K L = B_L/m′²` | true: `Lie(G)⊗_K L ≅ Lie(G_L)` |
| Degenerate: the trivial group | `Spa K` | `Hom(Spa K[ε], Spa K)` is one point | `Lie = 0`, true |
| Description: "AdicSpacesPartII agreed with its paper and was not changed" | commit history of the folder since `c5d46a6` | one commit touches the folder; the later repair commit touches none of its files | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R1.10 | RigidAnalyticGeometry §1.1 | `main` | yes: finite algebras are affinoid (`IsAffinoidAlgebra.of_finite`, the dual-numbers Check), noetherianity, automatic continuity | |
| R1.10 via R1.7 (*rigid-adic-quasi-separated-equivalence*) | RigidAnalyticGeometry §8.3 | `main` | yes: `r` is fully faithful on rigid spaces and compatible with products | |
| R1.10 via R1.1 (*rigid-analytic-space*) | RigidAnalyticGeometry §§6.1–6.2 | `main` | yes: `Rig_K` has fibre products, so group objects are defined | |
| R1.10 (iv), as a pointer | ReductiveGroups Layer 2 | `main` | yes: the counit-derivation Lie algebra with convolution-commutator bracket, `XY − YX` in `GLₙ` | descriptive, not in *Needs:* |
| FiniteFlatGroupsAndIntegralPadicHodgeTheory, "Not built here" (this pull request) | AdicSpacesPartII §R1.10 | this head | yes: the Lie algebra of an analytic group | consumer |

- **The change and the record.** One heading is added, and no layer or item is removed or retitled. The six deleted lines are rewraps, and "closes with" becomes "then collects" in the R1 introduction. No Lean declaration changes and nothing outside the folder changes. The previous review had no finding; its remarks on untouched text still hold and appear above as C01–C04 and N03–N05.
- **Library declarations opened at the pins.**
  - Mathlib: `CategoryTheory.Grp` (`Monoidal/Grp.lean`), `CategoryTheory.Hom.group` (`Monoidal/Cartesian/Grp.lean`), `DualNumber`, `LieRing`, `LieAlgebra`, `LinearMap.convMul_def`, and the convolution–Spec-points `MulEquiv` (`AlgebraicGeometry/Group/Affine.lean`).
  - Tau Ceti: `TauCeti.AdicSpace.ofPairHomEquiv` (complete Hausdorff sheafy pairs, one universe), `TauCeti.tangentKer`, `TauCeti.derivationMulEquivTangentKer`, `Derivation.instLieAlgebraCounitAlgebra`, `Derivation.coe_bracket`, and `TauCeti.AffineGroupSchemeCat.algebraPointsFunctorIsoCoordinatePointsFunctor`.
  - The table's line numbers match the pin.
- **Cross-roadmap citations resolved:** 5 (table above). The cited units of this roadmap (R0.7, R0.9, R1.1, R1.7, R1.8, R1.9) exist and state what R1.10 uses.
- **Automatic checks.** The dependency check prints `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`. `Suggested.lean` is unchanged and elaborates with exit 0, 158 `sorry` warnings and no other message. Every scanner hit is real and lies in untouched text (C04, N03–N05). The 20 binder leads are in untouched declarations; those opened (the `IsNoetherianType` family) drop only `[IsHuberRing A]`, which their hypotheses imply.
- **Sources.** None of the 15 seeded targets lies in the changed text, and the change flags no locator as unverified. The only new locators are the three Jantzen ones.
- **Overlap check:** read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV, ClassicalAdicEtaleCohomology, PerfectoidSpaces and DiamondsAndVStacks, and also ReductiveGroups (Layer 2, affine group schemes), JetSchemesAndArcSpaces §5.2 (`𝕍(ω_G)`, no bracket) and LocallyAnalyticRepresentationsOfLocalGroups (p-adic Lie groups). None owns the Lie algebra of an adic analytic group, so R1.10 is its owner, as FiniteFlatGroupsAndIntegralPadicHodgeTheory records. The open pull requests that also change this folder (two) merge cleanly with this one; none drops or adds an id of it.
- **Source independence:** changed passages only, so 0 passages were compared. The one source they cite, Jantzen 2003 (Part I, 7.1, 7.7, 7.9), has no open copy. The R1.10 Checks share standard examples with ReductiveGroups Layer 2's Checks, which is project text rather than a source. The largest share of the README's locators is Huber96 (268 mentions, not readable). Contents were not compared, because no layer was added, removed or reordered.
- **Research link:** the roadmap builds Huber's foundations (Huber 1994, 1996), on which Scholze–Weinstein (Berkeley Lectures, 2020) build diamonds; its R0.21–R0.22 serve their §10.2 through DiamondsAndVStacksPartII. R1.10 supplies the analytic-group Lie algebra that FiniteFlatGroupsAndIntegralPadicHodgeTheory assigns here. This rests on the README's overview and consumers paragraph and that roadmap's scope.

## Not verifiable

- Jantzen, *Representations of Algebraic Groups* (AMS, 2003), Part I, 7.1 (pp. 95–96), 7.7 (pp. 100–101) and 7.9 (p. 102), cited in R1.10 (ii)–(iii): no legal copy was found by the sources service. The statements cited are recomputed in the table above.

## Source issues

- none

## For the human reviewers

- Not tested: the only source the change cites, Jantzen 2003 (R1.10, three locators), has no open copy, so the wording of R1.10 was not compared with it.
