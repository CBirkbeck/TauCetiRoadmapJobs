# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at 70e094a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 210 changed lines since `6efc72c`. All 13 new units, the rewritten supplier contracts, the three dependency paragraphs and the references were checked by computation, against nine sources at their locators and against the pinned Tau Ceti; the previous round's finding (§2.18 stated for two groups only) is repaired, and the new proof routes of §§2.18 and 2.21 hold step by step. There is no finding; five small corrections and one format note do not block. Two points are left to the human reviewers: the loop between roadmaps through SmoothRepresentationsOfLocalGroupsPartII, and three published texts cited through other texts or read only as arXiv versions.

## C01 — The isolation statement of §2.21 is proved by an argument that uses nothing about G₂ or PGSp₆

A later roadmap that needs isolation of very regular discrete series for another group (Sp₄(ℝ), SO(2,3), a semisimple unitary group) finds the statement here only for two groups, although the route written in the unit (line 608) is uniform. Its steps are: continuity of the infinitesimal character on `Ĝ`; the bound `|Re ν|≤|ρ₀|` of §2.17; finiteness of the conjugacy classes of Cartan subalgebras; the real root of a Cartan subalgebra that is not maximally compact; and closed points of `Ĝ`. None of them uses the type of the root system. The constant is uniform too: `|ρ₀|·max_β|β∨|` is `1` for `SL₂(ℝ)` (which the first Check confirms is sharp) and `√14·√2=√28≈5.29` for both `G₂` and `C₃`.

Would state `regular_discreteSeries_isolated` for every semisimple group of the supplied class with a compact Cartan subgroup, and keep split `G₂(ℝ)` and `PGSp₆(ℝ)` as its instances; the genericity statement does use that the group is split and adjoint and can stay as it is. "Semisimple" (or isolation among representations with a fixed central character) is needed: for `GL₂(ℝ)` the twists `D_k⊗|det|^{it}` converge to `D_k` as `t→0`. The heading may stay.

## C02 — The step of §2.21 that produces a discrete series of maximal Gelfand–Kirillov dimension has no locator

The genericity route (line 608) rests on two inputs. The first, generic if and only if of maximal Gelfand–Kirillov dimension, is sourced (Kostant through Nelson–Venkatesh, §11.4.2, p.61, which I read). The second is that the discrete series whose Harish-Chandra parameter is dominant for a positive system with all simple roots noncompact has maximal Gelfand–Kirillov dimension, and that such a system exists for a split group. The unit calls it "part of the present target" and names no published proof, so an implementer does not know where it is proved. Would add its locator.

## C03 — §6.9 cites LieGroups Layer 6 for the highest weights of `U(g)`, which that layer does not state

The *Needs:* line of §6.9 (line 1324) says "LieGroups Layer 6 for `U(g)` and its highest weights", and the Layer 6 dependencies (line 1341) repeat it. LieGroups Layer 6 on `main` is "maximal tori, the Weyl group, and Weyl integration"; it has `U(n)` as an example for tori and the Weyl group and classifies no representation. So the object `F_k`, "the irreducible representation of `U(g)` of highest weight `k`", has no named provider. On `main` the classification by dominant weights is RepresentationTheory/ClassicalGroups §3.3 (`rational_irreducible_classification`, for rational `GL_n`-representations, which restrict to `U(n)`).

Would cite that section for `F_k`, and keep LieGroups Layer 6 for the maximal torus.

## C04 — The description no longer describes the sources and the open steps of this roadmap's units

Two sentences of the description were written for an earlier head.

- "A new unit cites only a source and locator that the consumer's or the supplier's README already gave, with two exceptions." At this head §§2.18, 2.21 and 2.24 cite texts that this README on `main` did not have: Salamanca-Riba (through Huang, Theorem 9.8), Salamanca-Riba–Vogan (Lemma 8.2, Theorem 8.5), Kostant (through Nelson–Venkatesh, §11.4.2), and Knapp, Propositions 6.64, 6.70 and 8.43. Would add them to the exceptions.
- The list "Statements that are targets resting on a cited source, not derived in the unit" still omits §2.21. Its isolation statement is now derived in the unit, but the step named in C02 is declared part of the target and is not derived. Would add "AutomorphicFormsOnReductiveGroups §2.21, the maximal Gelfand–Kirillov dimension of the large discrete series".

## C05 — The conflict and overlap with the open revision #3027 still have no stated order

Pull request #3027 also changes this README and the two heads conflict in it. It adds §6.8a, "Holomorphic discrete series as lowest-weight modules", which overlaps `lowestWeight_discreteSeries` of §6.9 for `Sp₂g(ℝ)`. The description gives an order for #4811, #4352 and #4629, and mentions #3027 only for AutomorphicSpectralTheory.

Would state which of the two merges first; the second then has §6.9 cite §6.8a for the identification. The conventions agree (`𝔭⁻` kills the lowest type; lowest type `λ+ρ_n−ρ_c`).

## N01 — §2.18 does not say what "real" means for `Λ` when the centre is not compact

In `regular_integral_unitary_discreteSeries` (line 596) `Λ` is "real", now for every group of the supplied class. For `GL₂(ℝ)` the reading matters: `D_k⊗|det|^{it}` has a parameter that is real on the roots and not in the real form `i𝔱₀^*⊕𝔞₀^*` of §2.10. Would add "real, that is, in the real form of §2.10".

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §2.10 `induced_infChar`, `limit_infChar`, `tempered_infChar` | `SL₂(ℝ)`: `I(ε,ν)`, `D₁^±`, complementary series | `χ_ν=χ_{−ν}`; `χ_{±1}=χ_ρ`; Casimir at `ν=0`: `(0−1)/4=−1/4`; `χ_ν`, `0<ν<1`, not among `χ_{it}`, `χ_n` | holds, inclusion only |
| §2.11 `induced_family_generic_irreducible` | split `E`, `g∈GL(W₁)` on `Hom(W₁,X₁)`, `Hom(W₂,X₂)`; `r=0`; `GL₂` twist | dets `det g^{∓(r+1)}`, product 1; any `(V,X)` is the source's `E′` via `v′=(x+y)/√2`, norm 1; twist reducible for all `s` | holds; matches source at `r≥0` |
| §2.12 `kostantCentralizer_free`, `_annihilator` | `𝔰𝔩₂` standard, adjoint; `𝔤𝔩₁` | rank `1²+1²=2`; adjoint `3`; roots `((2)²−1)/4=3/4`, `((0)²−1)/4=−1/4`; `t_{−λ}z(α)=z(α+λ)` | holds |
| §2.13 `tensor_generic_semisimple` | `SL₂`, `ξ=1`, `τ` standard | `λ+1=±(λ−1)` iff `λ=0`: `Coll={0}`; `λ±1` even iff `λ` odd: `Red` odd integers | holds |
| §2.14 `dim_le_casimir`, `isotypic_mult_le`, `isotypic_seminorm_le` | `SO(2)`, `SU(2)`, `{±1}` | `Σ(1+n²)^{−r}` iff `r>1/2`; `Σ(n+1)²(n(n+2))^{−r}` iff `r>3/2`; `m+rank/2=1+1/2=3/2`; finite `K`: sum `2` | holds |
| §2.17 `unitary_exponent_bound`, `langlandsQuotient_leadingExponent` | `SL₂`: complementary, trivial, `n`-dimensional | `ν∈(0,1)`; `ν=1=ρ₀` equality; `ν=n>1` non-unitary; `|Re ν|²≤⟨ρ_P,Re ν⟩` | holds, sharp; locators correct |
| §2.18 `regular_integral_unitary_discreteSeries` (general) | `SL₂(ℝ)`; `Sp₄(ℝ)`; `GL₂(ℝ)`; torus; compact `G`; `C₃`; `G₂` | `C=1`, trivial at `Λ=1` excluded; `Sp₄`: `ρ=(2,1)`, `C=3`, `A_𝔮(λ)` with `L=U(1,1)`: pairing `1≤3`; `GL₂`: `k−1>1`, `k=2` excluded; no roots: all unitary characters discrete series; `C₃`, `G₂`: 5 | holds |
| §2.18 route, root of `𝔩` | `λ+ρ′=wΛ`, `α` root of `𝔩` | `⟨λ+ρ′,α∨⟩=⟨ρ′,α∨⟩≤C_G`, yet equals `⟨Λ,β∨⟩>C_G` for some `β∈Φ⁺` | `𝔩` is the compact Cartan; holds |
| §2.21 `regular_discreteSeries_isolated` | `SL₂(ℝ)`; `G₂`; `C₃`; `GL₂(ℝ)` | `C′=|ρ₀||β∨|`: `SL₂` `1` (`D₂^±` not isolated, `D_k`, `k≥3`, isolated); `G₂`: `|ρ|²=50+54−90=14`, `|β∨|≤√2`, `√28`; `C₃`: `√14·√2`; `GL₂` twists converge | holds; uniform (C01) |
| §2.21 route, real root | `λ_i∈i𝔱₀^*`, `Re ν_i∈𝔞₀^*`, real `β` | `⟨wΛ,β∨⟩=lim⟨Re ν_i,β∨⟩`, modulus `≤|ρ₀||β∨|≤C′_G<|⟨Λ,w⁻¹β∨⟩|` | contradiction as claimed |
| §2.21 `regular_discreteSeries_generic` | `SL₂`; adjoint torus; `G₂` | exactly one of `D_k^±` generic; simple roots a basis of `X^*(T)`: `T(ℝ)→(ℝ^×)^Δ` bijective, transitive on `ψ`; `12/4=3` | holds; one step unsourced (C02) |
| §2.23 `contragredient_pairing`, `equivariantBilinear_curry` | `I(ε,ν)`, `δ_e`; `K_H` trivial | evaluation at `1` smooth in strong `V′`, not in `I(ε,−ν)`; `T_B(1)=δ_e∉π₂^∨` | holds; hypothesis needed |
| §2.24 `whittaker_decay`, `iwasawa_integral`, `cartan_integral`, `cartan_density_le` | `SL₂`; `X∈𝔤_α` | `e^{−a}X+e^{a}θX=cosh a(X+θX)−sinh a(X−θX)`; `an=(ana⁻¹)a`, `dn↦e^{2ρ₀}dn`; `dx dy/y²`; `sinh 2s<e^{2s}/2` | holds |
| §2.26 `unitary_halfIntegral_conj_dual` (sample) | `|·|^{it}`, `(z/|z|)^m`, `|·|^{1/2}` | `it∉½ℤ`; `(m/2,−m/2)`, `π^c=π⁻¹=π^∨`; non-unitary not self-dual | holds; source Lemma 2.2.3, p.36 |
| §4.7 `principalLevel_casimir` (sample) | `y^s` on `ℍ` | `y²Δy^s=s(s−1)y^s` | holds; no source cited, derived |
| §6.9 `lowestWeight_unitary_iff`, `lowestWeight_infChar` | `g=2`: `(1,0)`, `(1,1)`; `g=4`: `(2,2,1,1)` | `0≥2−1−1/2` fails; `1≥2−2−0` holds; `1≥4−2−1` holds; `k+ρ=(k_i−i)` | holds |

- Previous findings, at this head. R01 repaired ("Let `G` be a real reductive group in the supplied class", line 596, with the disconnected case and `C_G=0` added). C01 repaired (`r≥0`, the Whittaker hypothesis dropped; the orthogonal cases left out with the reason that they are outside the supplied class). C02 repaired (Langlands Lemmas 3.11–3.12; Knapp Proposition 8.43; Salamanca-Riba through Huang Theorem 9.8; the Cartan Jacobian derived in the unit). C03 not repaired, now C04. C04 not repaired, now C05. C05 repaired (the contract and the *Needs:* lines name the pinned declarations). N01 repaired. The question on §2.21 is answered by a route written in the unit with its own sources.
- Source locators checked against the text: 14 in 9 sources. `jiang-sun-zhu-bessel` lines 111, 189–216 (§3.2, Proposition 3.1, p.6, `r≥0`); `langlands-classification` lines 2341–2353 (Lemmas 3.11, 3.12, p.42) and 2557–2570 (quotient, p.44); `huang-dirac-elliptic-endoscopy` lines 1099–1101 (Theorem 9.8, p.24, connected reductive); `salamanca-riba-vogan-classification` lines 2337–2342, 2357–2359 (Lemma 8.2, Theorem 8.5, p.1128); `knapp-lie-groups-beyond` lines 16289, 16511, 22625–22631 (Propositions 6.64, 6.70, 8.43; printed pp.388, 393, 540); `nelson-venkatesh-orbit-method` lines 2845–2857 (§11.4.2, Lemma, p.61); `gan-savin-llc-g2` lines 746, 931, 1167, 1419 (pp.19, 24, 30, 36 of arXiv v2); `blggt-change-of-weight` line 1631 (Lemma 2.2.3, p.36).
- Seeded sample: 2 of the 15 targets (2.26, 4.7) lie in changed text and are in the table. The other 13 (0.1, 0.3, 2.4, 2.7, 3.2, 3.3, 4.3, 4.4, 4.5, 6.1, 6.3, 6.8, 7.6) lie in untouched text the change does not affect. The README flags no locator as unverified.
- Library declarations opened at the pin: Tau Ceti `TauCeti.CompletedProjectiveTensorProduct`, `.tprod`, `.lift`, `.map` (TauCeti/Analysis/Normed/Module/PiTensorProduct/Projective/Completion.lean; stated for seminorm families, so they apply to Fréchet spaces) and `.liftEquiv` (TauCeti/Analysis/Normed/Module/PiTensorProduct/UniversalProperty.lean; it needs a complete `T0` target and a nontrivially normed field).
- Cross-roadmap citations resolved on `main`: NoncommutativeGeometry N1.Tensor (Fréchet completeness and metrizability, stated there; it consumes the carrier from the pin, as the contract now says); SmoothRepresentationsOfLocalGroupsPartII §§0.6, 1.7; AdelicAlgebraicGroups §§3.5, 5.2; LieHighestWeight Layer 6 (Weyl dimension formula); LieGroups Layer 6 (maximal tori; not highest weights, C03); ArithmeticLocallySymmetricSpaces ALS.0.1 (connected groups only, as §2.11 says). The citations of §§2.18 and 2.21 in LocalLanglandsCorrespondenceForG2 and ExceptionalThetaCorrespondencesForG2 remain valid by specialization.
- Dependency check: `depcheck: 48 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives one `sorry` warning (line 47); the file is unchanged since the merge base. The automatic checks all passed.
- Record check: 8 layers at the merge base and at the head, none removed or retitled; 13 headings added; the five base lines the change touches (three dependency paragraphs, the Knapp and Langlands references) are extended, with nothing removed. No change lies outside the folders named for this pull request.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, SmoothBanachRepresentations and AutomorphicSpectralTheoryPartII (on `main`), and this roadmap at #3027's head. AutomorphicSpectralTheoryPartII consumes §§2.10 and 2.12–2.14, which this roadmap owns. #3027's §6.8a and this head's §6.9 both identify holomorphic discrete series with lowest-weight modules; this roadmap owns both (C05). Nothing else is shared.

Source independence: changed passages only; 14 passages compared with 9 sources, none shared beyond forced formulas (the induced-family transformation law, the Iwasawa measure decomposition); the isolation route of §2.21 and the reduction of §2.18 are the README's own arguments and appear in none of the sources read; largest share Bernstein–Krötz by citation count; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1. Rests on the sources read.

## Not verifiable

- Salamanca-Riba, Duke Math. J. 96 (1999), pp.521–546: not read; its theorem was checked as stated in Huang, Theorem 9.8, p.24, the route the README names.
- Kostant, *On Whittaker vectors and representation theory*, Theorem 6.7.2: settled as cited by locator only; checked as stated in Nelson–Venkatesh, §11.4.2, p.61.
- Gan–Savin, Forum Math. Pi 11 (2023), e28: the published text was not read; the README now gives its pages as those of arXiv v2, which were checked.
- The step named in C02: I believe it is a theorem of Vogan (Invent. Math. 48, 1978) and did not open that text.

## Source issues

- **Misprint** in huang-dirac-elliptic-endoscopy at the reference list, entry [SR]: the source gives the year of Salamanca-Riba's Duke Math. J. 96 article as 1998; it should be 1999; affects nothing.

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap's §2.1 through NoncompactQuantumSymmetry; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999) and §2.21 cites Kostant (1978) through statements in other papers; neither primary text was read. Gan–Savin was read only as arXiv v2.
