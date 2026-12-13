# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #4856 at 5d9c31d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 61 lines changed since `edc08cd`. The four findings of the previous report are repaired: `z_φ` of §11.5 is now weighted by multiplicities, §4.13 states the Lie-algebra form of the Jacquet–Rallis fundamental lemma in every residue characteristic and the group form in odd residue characteristic only, properties (b) and (d) of §11.5 have a route with locators, and the Schwartz spaces and Asai factors are cited where they are stated. No finding remains; one small correction (a consumer sentence in another folder of this pull request that the repair of §4.13 leaves out of date) and one question do not block. One licence question remains for the human reviewers.

## C01 — GanGrossPrasadUnitaryGroups still reads §4.13 as giving the unit-test matching in every residue characteristic

§4.13 now proves the group form (the unit of `G′(O_F)` against the unit on `U_{h₀}(O_F)` and zero on the other form) for odd residue characteristic only, and §6.31 accordingly puts the places above `2` in `S`. The consumer's contract line in `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/README.md` (line 1570) still says it consumes §4.13 "for the unit-test matching at unramified places of every residue characteristic", with Theorem 1, p. 3 of the fundamental-lemma paper as the locator. That sentence now claims more than §4.13 states.

It would be right as "at unramified places of odd residue characteristic (the dyadic inert places lie in the finite set `S` of §6.31)". Nothing in this roadmap's folder needs to change.

## Questions for the author

- Does the description say that this roadmap gains AutomorphicFormsOnReductiveGroups (§0.3) as a supplier, and that ten units (§§4.12, 4.13, 4.15, 4.16, 6.30, 6.31, 11.5, 11.6, 11.15 and their Checks) are added to it? The part of the description I could read says of this roadmap only that "sentences that on `main` name a wrong owner or section, or a supplier declaration that does not exist, are corrected, without changing what its sections state"; the copy I read is cut off before its table of new units, so I could not tell whether the table covers both. If it does not, one sentence naming the new supplier and the new units would do.

## Previous findings

- R01 — repaired: "`z_φ = Σ_i m_i a_i` is the image of `−1` and `m_i` the multiplicity of `M_i` in `M_φ`"; a third Check (irreducible `M_φ` of dimension 2) separates multiplicity from dimension.
- R02 — repaired: §4.13 proves "the infinitesimal form" in every residue characteristic and "When the residue characteristic is odd, prove the group form"; Hypotheses, locator (Yun, Proposition 2.6.1, setting of §2.1) and §6.31 follow.
- R03 — repaired: a route paragraph derives (b) and (d) from (e) through Kaletha's Lemma 3.2, the proof of Theorem 3.3, Proposition 4.4, Corollary 4.5 and Theorems 4.8–4.9, and KMSW Theorem 1.2.4, property 4.
- R04 — repaired: §4.16 defines the archimedean Schwartz space and cites AutomorphicFormsOnReductiveGroups §0.3; §11.6 cites AL.4.2.5 "for the signed Asai factors" and AL.3 for the pole criterion and strong multiplicity one.
- C01 — repaired: `Ω` is now cited as equation (5.3.2), p. 83, of the Plancherel paper.
- C02 — repaired: the paragraph reads "§§11.2–11.6 and 11.15".
- N01 — repaired: §6.30 lists §1.8; Layer 2's Dependencies name ReductiveGroupsPartII §RG2.4.4.
- N02 — repaired: the contract reads "§§2.1, 2.2, 2.4 and 4.1"; §6.5 names §§2.4 and 2.1.
- N03 — repaired: the EtaleCohomologyFoundations contract names §0.8.
- N04 — repaired: the contracts name AutomorphicSpectralTheory §2.27 and Layer 3, AutomorphicLFunctionsAndLocalFactors AL.4.2 and AL.4.2.5, and AutomorphicFormsOnReductiveGroups §0.3.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §11.5, `z_φ` | `U(1)`; `U(2)` with `M = μ₁⊕μ₂`, `2μ₁`, irreducible | `Σ m_i a_i`: `a₁`; `a₁+a₂`; `0`; `a₁`. Image of `−1`: the same four | agrees; the three Checks agree with it | none |
| §4.13, infinitesimal form | Beu19 Theorem 1 with `n ↦ n+1` | source: `GL_{n−1}` on `gl_n`, `U_{n−1}` on `h_n`, `ω(Y) = (−1)^{val det(e*, e*Y, …)}`, volumes one, (i) equality, (ii) vanishing; no restriction on `p` | agrees | none |
| §4.13, Check `n = 1` | `Y = [[a,b],[c,d]]`, `bc ≠ 0` | `Σ_{k=−val b}^{val c} (−1)^k` = `(−1)^{val b}` if `val(bc)` even `≥ 0`, else `0`; `v(Y) = val(−c)`; product `1`. Hermitian side: `1` iff `a,d ∈ O_F`, `N(β) = bc` integral | agrees; without the sign, `−1` when both valuations odd | none |
| §4.13, group form | Yun §2.1, Proposition 2.6.1 | setting: residue field of odd order; proposition: group version from Lie-algebra version | agrees with the odd-`p` hypothesis | none |
| §4.16, Schwartz space | Beu18 §2.4; `G = ℝ^×` | source: `|R(u)L(v)f(g)| ≪ ‖g‖^{−N}`; on `ℝ^×`, `Ξ = 1`: `𝒞` decays faster than powers of `log|x|`, Schwartz faster than powers of `|x|` | contained, properly when non-compact | none |
| §11.5 (d), route | reflection representative of `a_i`; `−1` on three copies | `d = dim M_i`; `d = 3 dim M_i`: same parity, so `ω(a)^d` is a character of `S_φ`; symplectic and `GL` factors give even `d` | agrees with (d) | none |
| §11.5 (b), route | Kaletha Theorem 4.9, `ρ` a character of a 2-group | `π^∨ = ι_{𝔴⁻¹}(φ^∨, ρ^∨)`, `ρ^∨ = ρ`; `𝔴⁻¹` is the conjugate by `−1`; (d) at `a = −1` returns to `𝔴` | agrees with (b) | none |
| §6.31, set `S` | dyadic inert place | unit matching unavailable there by §4.13; transfer of §4.15 holds for every `p`; Proposition 10.1.6.1 allows any finite `S` | consistent | none |
| §6.5 (sample), measures | AdelicAlgebraicGroups §§2.1, 2.4 | §2.1 "Characters, logarithms and the split centre"; §2.4 "Gauge forms and Tamagawa normalization" | cited sections state what is used | none |

The rows for the untouched statements stand as in the previous review, of `edc08cd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.16 | AutomorphicFormsOnReductiveGroups §0.3 | yes: "0.3 Schwartz functions on the group" | yes | rapidly decreasing algebra, said there not to be `𝒞(G)`; the local space is defined in §4.16 itself |
| §4.16 | AutomorphicSpectralTheory §2.27 | yes: "Harish-Chandra's Plancherel formula" | yes | for `𝒞(G)` in the comparison clause |
| §6.5 | AdelicAlgebraicGroups §§2.4, 2.1 | yes | yes | Tamagawa measures, split centre |
| §6.31 | AutomorphicFormsOnReductiveGroups §0.3 | yes | yes | adelic Schwartz functions |
| §11.6 | AutomorphicLFunctionsAndLocalFactors AL.4.2.5 | yes: "Conjugate-dual parameters and signed Asai factors" | yes | |
| §11.6 | AutomorphicLFunctionsAndLocalFactors AL.3 | yes | yes | pole criterion and strong multiplicity one, as in the previous review |
| Layer 2 Dependencies | ReductiveGroupsPartII §RG2.4.4 | yes: "Cartan and Iwasawa decompositions" | yes | |
| supplier contracts | EtaleCohomologyFoundations §0.8 | yes: "Algebraic proper supports and finite traces" | yes | |
| supplier contracts | AutomorphicSpectralTheory Layer 3 | yes: "Truncation, Maass–Selberg relations and wave packets" | yes | |
| §4.13 | AdelicAlgebraicGroups §2.2 | yes: "Parabolic modulus and homogeneous integration" | yes | its item on the invariant measure on a coset space gives the quotient measures |
| §6.5 | ReductiveGroupsPartII §RG2.1.5 | yes: "arithmetic invariants: π₁, z-extensions and the Kottwitz homomorphism" | yes | |
| §6.5 | ReductiveGroupsPartII §§RG2.5.1–RG2.5.2 | yes: "the dual group and its Galois action", "the L-group and its functoriality" | yes | |
| §6.30 | LocallyCompactAbelianGroups §1.4 | yes: "Extension of characters and the dual of a subgroup" | yes | |
| §6.30 | GlobalNumberFields Layer 8 | yes: "finite extensions of adeles and ideles" | yes | the layer defines the norm maps on ideles and idele classes; the README's parenthesis describes it rather than giving its title |
| §6.30 | GlobalNumberFields Layer 9 | yes: "Hecke and ray class characters" | yes | |
| §6.30 | ClassFieldTheory Layer 7 | yes: "the absolute local Artin map, its normalizations, and conductors" | yes | |
| §6.30 | ClassFieldTheory Layer 11 | yes: "the global class formation and global Artin reciprocity" | yes | |
| §6.31 | AdelicAlgebraicGroups Layer 2 | yes: "characters, quotient measures and Tamagawa measures" | yes | §2.2 quotient measures, §2.4 Tamagawa normalization |
| §6.31 | AutomorphicSpectralTheory Layer 3 | yes: "Truncation, Maass–Selberg relations and wave packets" | yes | §3.2 "Arthur truncation operator" |
| §11.5 | AutomorphicLFunctionsAndLocalFactors AL.4 | yes: "Parameters and local determinant comparisons" | yes | AL.4.2 "Weil–Deligne normalization and factor operations" |
| §11.15 | AutomorphicSpectralTheory §2.27 | yes: "Harish-Chandra's Plancherel formula" | yes | |
| §11.15 | AutomorphicLFunctionsAndLocalFactors AL.3 | yes: "Rankin–Selberg theory and function-field factors" | yes | AL.3.1 Whittaker realizations, AL.3.2 Rankin–Selberg integrals |
| Layer 4 Dependencies | AdelicAlgebraicGroups §2.2 | yes | yes | as for §4.13 |
| Layer 4 Dependencies | AutomorphicFormsOnReductiveGroups §0.3 | yes | yes | as for §4.16 |
| Layer 11 Dependencies | AutomorphicLFunctionsAndLocalFactors AL.4, AL.4.2.5 | yes | yes | as for §§11.5, 11.6 |
| Layer 11 Dependencies | AutomorphicSpectralTheory §2.27 | yes | yes | as for §11.15 |
| supplier contracts | AdelicAlgebraicGroups §§2.1, 2.2, 2.4 and 4.1 | yes: §4.1 "Weak approximation and torsors" | yes | |
| supplier contracts | AutomorphicFormsOnReductiveGroups §0.3 | yes | yes | as for §4.16 |

- Source locators checked against the text: 12 (Beu19 Theorem 1 and p. 3; Yun §2.1 and Proposition 2.6.1, Yun2011 lines 273–274, 588–607; Beu18 §2.4, p. 18, and (5.3.2), p. 83; Kaletha Lemma 3.2, Theorem 3.3, Proposition 4.4, Corollary 4.5, Theorems 4.8 and 4.9, Kaletha2013Genericity lines 338–391, 570–575, 727–733, 781–873; KMSW Theorem 1.2.4, property 4, p. 58).
- Cross-roadmap citations resolved: 28, in the table above; the internal sections newly cited (§§1.8, 2.5) exist, and §2.5 states the Whittaker normalization and `Δ_III1`.
- Library declarations opened: none; the change touches no Lean statement.
- Dependency check: `depcheck: 36 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line. AutomorphicFormsOnReductiveGroups, the new supplier, is on main and earlier in the merge order.
- Automatic checks: all passed. `Suggested.lean` (unchanged, no declaration) elaborates with no error and no warning; nothing to `#check` or probe.
- Folder since `edc08cd`: 33 insertions, 28 deletions, all in `README.md`; no heading added, removed or retitled. The other files changed since then lie in roadmap folders this pull request owns.
- Overlap facts: no cited id is dropped by an open pull request and this pull request drops none of this roadmap's; the three ids that two pull requests add to one supplier (in AlgebraicModuliForArithmeticGeometry, AutomorphicLFunctionsAndLocalFactors and SmoothRepresentationsOfLocalGroups) are not cited by this README.

Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, ModularityAndLanglandsExtensions; nothing shared. The Schwartz algebra stays with AutomorphicFormsOnReductiveGroups §0.3, which §4.16 cites; its local archimedean clause restates no target of that section.

Source independence: 5 passages compared with 5 sources (changed passages only), none shared; contents not compared: no layer is added, removed or reordered.

Research link: the README's headline theorems are Ngô's fundamental lemma (2010), the stable–twisted trace comparison for unitary similitude groups (Shin 2011; Caraiani–Scholze) and Scholze's trace characterization of local Langlands for `GL_n`; the new units are the Jacquet–Rallis transfer and unitary classification inputs of Beuzart-Plessis–Chaudouard–Zydor (2020). Rests on the README summary and references.

## Not verifiable

- The description was available only up to a cut before its table of new units; whether it names the new supplier of this roadmap and states the order against the other open pull request that changes this README (which the previous review found stated) could not be read at this head.
- Whether the group form of the Jacquet–Rallis fundamental lemma holds in residue characteristic 2 was not decided; §4.13 no longer asserts it.
- The seeded-sample targets other than §6.5 (§§2.11, 3.6, 3.13, 4.9, 6.4, 6.15, 7.10a, 8.13, 10.15, 10.16, 10.21, 11.4, 12.23, 13.6) are unchanged since the head the previous review read and were not re-verified in a review of the change; of §6.5 only the changed sentence was checked.

## Source issues

- **Gap** in Beu19 at Section 1, p. 3: the source says the Lie-algebra theorem, proved in every residue characteristic, implies the group version by Yun's §2.6; it should say that Yun's reduction is written for odd residue characteristic; affects a stated result.

## For the human reviewers

- Licence: Hansen 2026 and Colmez–Dospinescu–Nizioł 2023 (both Forum of Mathematics, Pi, open access) were read from cached cambridge.org copies; the sources service places that host in no licence class, and the roadmap's `sources.toml` records neither work.
