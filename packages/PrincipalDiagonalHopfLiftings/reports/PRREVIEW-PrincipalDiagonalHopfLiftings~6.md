# Review of PrincipalDiagonalHopfLiftings (pull request #6833 at d71c4d6)
**Verdict:** accepted

**Summary.** Accepted: no finding. The previous finding is repaired: §1.3 now performs the quotient correspondence at successive primitive pieces, and its A₂ fifth-root Check, with the lower-power correction, was recomputed by hand and agrees with the sources and with the proved Lean identities. There are four small corrections (three on how the disconnected and final-step nonzeroness routes are stated, one on the description) and two format notes, none blocking. Two original sources (Bergman, Schauenburg) remain unread, and one question about a source comparison is left for the author.

## C01 — The nonzeroness paragraph of §1.3 does not say which quotient is the first hypothesis of AGI Lemma 3.4

An implementer reading "combine it with the preceding nonzero deformed stage" (§1.3, line 83) may take the two inputs to be `E^(j)≠0` and the undeformed scalar quotient. Lemma 3.4 (AGI p. 12) needs something else as its first input: the quotient of the preceding stage by the section values `γ(r)` themselves, that is, the next stage with zero parameters on the piece and arbitrary parameters before it. Nonvanishing of `E^(j)` alone does not give that.

The paragraph before it already settles the matter: the correspondence of Theorem 3.1 of *Lifting via cocycle deformation* returns a Galois object of the quotient, which is nonzero (AAG Remark 3.13(2) records the same for the last step). Either name the first hypothesis exactly and say that the Theorem 3.1 step at zero parameters on the piece supplies it, or say that nonzeroness at the refined pieces follows from the correspondence and keep Lemma 3.4 for the strata before the Cartan powers.

## C02 — §1.1 puts the linking commutators first, while the two source arguments §§1.3 and 3.4 rely on need them last

§1.1 (line 51) asks to "Identify the disconnected-component braided commutators in the first original stratum after S", following AGI p. 11. But AGI's proof of Lemma 3.8 (p. 13) combines Lemma 3.6 (linking parameters zero) and Lemma 3.7 (component parameters zero) through Lemma 3.4, and Lemma 3.4 combines exactly "arbitrary before, zero on the stratum" with "zero before, arbitrary on the stratum". These are the two lemmas only when the linking stratum comes after all component strata, as in AGI (4.1), p. 15; the proof of Proposition 4.2 (p. 16), used in §3.4, fixes (4.1) as well. With the linking stratum first, Lemma 3.4 at that stratum only gives the first stage.

The two orders give the same algebras: the linking commutators are primitive in `T(V)`, so their images are their own section values at any stage, and the component sections can be taken as images of the components' own sections. That comparison is not stated. Add it as a sentence of §1.1 or §1.3 (the scalar-relation ideal does not depend on where the stratum of `T(V)`-primitive linking commutators is placed), or place that stratum last among the non-power strata.

## C03 — The linking-only quotient of §1.3 has no stated relations, and its route uses the diamond lemma that §1.3 does not list

§1.3 (line 84) asks to combine the disconnected reduction "with the linking-only quotient" of AGI Lemma 3.7, but neither §1.3 nor §2.1 states that algebra. In AGI (p. 13) it has relations `y_j y_k − q_jk y_k y_j = λ_jk` for vertices in different components, `= 0` for `j<k` in the same component, and `y_j^(N_j) = 0`, and it is proved nonzero by the diamond lemma. §2.1 states only the other family (commutators undeformed, powers deformed), and the `*Needs:*` line of §1.3 does not list §2.1.

I checked the one overlap that involves the parameters: reordering `y_k y_j^(N_j)` produces `λ_jk` times the `q`-integer `(N_j)` at `q_kj`, and `λ_jk≠0` forces `χ_jχ_k=ε`, hence `q_kj=q_jj` and the `q`-integer vanishes. So the statement is true; it is only unplaced. State the family with its guards as a further basis statement of §2.1 and add §2.1 to the needs of §1.3 (no cycle: §2.1 needs only §§1.1–1.2), or say in §1.3 how it is proved without the diamond lemma.

## C04 — The description says the Lean server reports empty diagnostics, but one file prints a suggestion

The description states "the real Lean server completed with empty diagnostics". Elaborating `TauCetiRoadmap/PrincipalDiagonalHopfLiftings/A2PowerCorrection.lean` at this head succeeds, with no error and no warning, but prints "Try this: ring_nf" together with the message that a `ring` call did not close its goal on its own (it then closes after normalisation). Replace that `ring` by `ring_nf` as suggested, or say "no errors or warnings" in the description.

## N01 — The module name `A2R01` carries the label of a review finding

`TauCetiRoadmap/PrincipalDiagonalHopfLiftings/A2R01.lean` and its namespace are named after a finding of an earlier review, which a later reader cannot interpret. A name for its content would be clearer, for instance `A2OrderTwo`.

## N02 — `ζ` is not introduced in the nonabelian worked example

In "Worked boundary checks" (line 220), "let aⱼ act by ζ^(δᵢⱼ)" uses `ζ` without saying that it is a primitive fifth root of unity; the dimension 125 of `B(V)` needs order exactly 5.

## Questions for the author

- §1.3 asks to compare the augmented recursion with AAG Theorem 4.7 "for the remaining root squares and the final cleft object" and then works out `A₂` only. Is the comparison meant in rank 2 alone? In rank 3 at order two, AAG Lemma 4.1 gives `Δ(x²_(13))` a term `x₁² g²_(23) ⊗ x²_(23)`; in the cleft object with `y₁²=μ₁` this leaves `4χ₁(g_(23)) μ₁ g²_(23) ⊗ x²_(23)` in the coaction of `y²_(13)`, so the uncorrected map of Theorem 4.7 would fail colinearity for `μ₁≠0`, just as in the fifth-root Check. What stopped me: the text of AAG Lemma 4.5 that I read starts its sum at `s=j+1`, omitting this term, and I could not view the printed page to confirm the range.

## Verified sound

Previous review, finding by finding. R01 (the simultaneous scalar shift is not colinear): repaired. §1.3 now reads "At each refined piece, construct its normalized adapted section γ^(j) and its primitive normalized coinvariant generators r g_r⁻¹" and "There is no prescription to subtract scalars simultaneously on nonprimitive generators"; the Check gives `f(t₁₂)=t₁₂−λ₁₂v₁v₂−cλ₁v₁(t₂−λ₂v₂)`, which I recomputed (first rows of the table). N01 (namespaces and module documentation): repaired; all three auxiliary modules are in `TauCetiRoadmap.PrincipalDiagonalHopfLiftings.*`, `A2R01.lean` has a module docstring, `toWords` and `e₁` have docstrings.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.3 Check: coproduct of `t₁₂` | A₂, q⁵=1, q₁₂=1, q₂₁=q⁻¹ | AAG (1.7): C=(1−q⁻¹)⁵·q₂₁¹⁰=(1−q⁻¹)⁵; cross term `C r₁h₂⊗r₂` normalises to `c t₁⊗v₁t₂` | agrees | none |
| 1.3 Check: corrected map colinear | all (λ₁,λ₂,λ₁₂) | both sides `f(t₁₂)⊗v₁v₂+1⊗t₁₂+c(t₁−λ₁v₁)⊗v₁t₂`; constant `cλ₁λ₂v₁v₂` appears on both | agrees | none |
| 1.3 Check: uncorrected defect | λ=(1,0,0) | `c t₁⊗v₁t₂ − c(t₁−v₁)⊗v₁t₂ = c v₁⊗v₁t₂ ≠ 0` | agrees with README and Lean | none |
| 1.3 Check: centrality, admissibility | same data | all qᵢⱼ⁵=1, χᵢ⁵=ε so `t_α` central; `h₁,h₂,h₁₂≠1` in (C₂₅)² | all triples admissible | none |
| 1.3 normalised generators are left coinvariant | `t=r g_r⁻¹` | `(π⊗id)Δ(t)=π(t)⊗v+1⊗t=1⊗t`; `t xᵢ=xᵢ t` since `χ(deg r,αᵢ)=χᵢ(g_r)` | matches Theorem 3.1's `X` | none |
| 1.3 guards for the algebra map | two powers r,s | `t_r t_s=χ_r(g_s) t_s t_r`; λ_r≠0 ⇒ χ_r=ε ⇒ factor 1 | relations preserved | none |
| 1.3 nonzeroness paragraph | Lemma 3.4 hypotheses | needs `E/⟨γ(r)⟩≠0` and `B/⟨r−λ_r⟩≠0`; text names "preceding nonzero deformed stage" | unclear, not false | C01 |
| 1.3 / 1.1 linking stratum order | Lemma 3.8 via 3.4 | linking first: 3.4 gives stage 1 only; linking last: cases are 3.6 and 3.7 | order comparison missing | C02 |
| 1.3 linking-only quotient | overlap `y_k y_j^N` | residue `λ_jk·(N_j)_{q_kj}·y_j^(N−1)`; `q_kj=q_jj` gives 0 | true, unplaced | C03 |
| 1.3 order-two comparison | A₂, μᵢ≠0 | `(ad yᵢ)²yⱼ=μᵢ(1−qᵢⱼ²)yⱼ`; χᵢ²=ε ⇒ qⱼᵢ²=1, qᵢⱼqⱼᵢ=−1 ⇒ qᵢⱼ²=1 | vanishes | none |
| 0.1 principal data | grouplike h in the YD-pair condition | `χ(h)g=χ(h)hgh⁻¹` ⇒ g central; `c(xᵢ⊗xⱼ)=χⱼ(gᵢ)xⱼ⊗xᵢ` | matches AGI §2.1.3 (`χᵢ(gⱼ)=qⱼᵢ`) | none |
| 0.2 cleft sections | K=kC₂, A=K, γ=id | `can⁻¹(a⊗h)=aγ⁻¹(h₁)⊗γ(h₂)`: `gᵃ⊗gᵇ↦gᵃ⁻ᵇ⊗gᵇ`; σ=1 | agrees with (2.7), (2.8) | none |
| 0.3 left Hopf algebra | A=H with twisted product | `L(H_(σ),H)≅H_σ` (source Remark 2.3); σ trivial gives H | side conventions agree | none |
| 1.1 added Serre relations primitive | n=ord(qᵢᵢ) | middle q-binomials 0; `(−1)ⁿq^(n(n−1)/2)=−1`; `(ad xᵢ)ⁿxⱼ=[xᵢⁿ,xⱼ]_c`; `(qᵢⱼqⱼᵢ)ⁿ=1` | primitive | none |
| 1.1 zero extension | χ_s=χᵢⁿχⱼ=ε assumed | at gᵢ: qᵢⱼ=1; so qⱼᵢ=qᵢᵢ; at gⱼ: qⱼⱼ=1 | contradicts dim B(V)<∞ | none |
| 1.1 Check, A₂ at −1 | q₁₁=−1 | `(ad x₁)²x₂=x₁²x₂−q₁₂²x₂x₁²` (middle terms cancel); coefficient of `x₁²x₂` is 1 | matches Lean `secondAdjoint_eq` | none |
| 1.2 Check | Taft, g⁵=1, χ⁵=ε | normalised λ=0; `k[x]/(x⁵−1)→k`, `x↦1` | nonzero outside R; no converse claimed | none |
| 2.1 isolated vertices | i<j, Nᵢ, μᵢ | `yⱼyᵢ^Nᵢ`: `μᵢyⱼ` against `qⱼᵢ^Nᵢ μᵢ yⱼ`; guard `μᵢ(1−qᵢⱼ^Nᵢ)=0` | guard exactly resolves | none |
| 2.1 Check | qᵢᵢ=ζ₃, μ=0 | correct basis 1,y,y²; self-relation would give `(1−ζ)y²=0` | separates the definitions | none |
| 2.2 edge cutting | AGI Lemmas A.2–A.4 | statements read: q′ changes one or two entries, two components, undeformed-relation guard | as stated in README | none |
| 2.3 Cartan and standard | inventory | 7 + 2 headings, pages 22–26 all match the text | agrees | none |
| 2.4 super and exceptional | inventory | 6+2+12+2+13=35 headings, pages 27–83 all match | agrees; case proofs not certified | none |
| 3.1 coradical grading | V=0 | R=k, gr L=H; `Γ` central, `R#kΓ` pointed once S generated by S₁ | route consistent with supplier §§3.2–3.3 | none |
| 3.2 Hopf relations (headline) | C₄, q=−1, μ=1 | `x²=1−g²`: `(1−g²)⊗1+g²⊗(1−g²)=1⊗1−g²⊗g²=Δ(1−g²)`; dim 2·4=8 | agrees | none |
| 3.3 exhaustion (headline) | g_r=1 | `λ_r(1−g_r)=0` for every λ_r; choice 0 | normalisation consistent with AAG p. 16 | none |
| 3.4 linking | two sign lines over C₂ | `g₁g₂=1` ⇒ λ₁₂=0; dimension 4·2=8, not 16 | common H kept | C02 touches its source route |
| 4.1 isomorphisms (headline) | equal weights, rank 2 | I(1)={1,2}; block group GL₂; M=((1,1),(1,−1)), det −2 | block-linear data needed | none |
| 4.2 component restriction | same M | `M(k e₀)=k(1,1)`, not an axis; inverse M/2 | restriction to component-preserving maps necessary | none |
| 4.3 tensor equivalence (headline) | λ=0 | `u(0)=B(V)#H`, bicleft object H, cotensor with H is identity | direction consistent | none |
| worked rank one | N=2, 5 | χᴺ=ε, gᴺ≠1; dimensions N²·N = 8, 125 | agrees | none |
| worked nonabelian example | (C₅)³⋊C₃ | σaᵢσ⁻¹=aᵢ₊₁ matches σ·xᵢ=xᵢ₊₁; qᵢᵢ=ζ, qᵢⱼ=1; 5³=125; 375 | diagonal, not principal; ζ unspecified | N02 |
| `scalarMap_colinear`, `uncorrected_colinearity_defect`, `map_augmentationIdeal` | generators X0,X1,X2 | statements equal the three hand computations above, variables `X3=v₁`, `X4=v₂` | proved at the pin | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | DiagonalNicholsAlgebrasAndPointedGeneration §0.1 | yes (open head) | yes | finite-abelian weight decomposition, `q_ij=χ_j(g_i)` |
| 0.1 | NonsymmetricTannakaReconstruction §5.4 | yes (main) | yes | left-left YD category, Radford |
| 0.2 | NonsymmetricTannakaReconstruction §§4.2, 7.1–7.2 | yes | yes | cocycle twists, bi-Galois objects |
| 0.3 | NonsymmetricTannakaReconstruction §§4.2, 7.1–7.2 | yes | yes | cotensor equivalence |
| 1.1 | DiagonalNicholsAlgebrasAndPointedGeneration §§1.1–1.4, 2.1–2.2, 3.1 | yes | yes | §2.2 defines `U⁺` with the added Serre relations |
| 1.1 | NonsymmetricTannakaReconstruction §5.4 | yes | yes | bosonization |
| 1.3 | DiagonalNicholsAlgebrasAndPointedGeneration §§2.1–2.2, 3.1 | yes | yes | presentation, primitives |
| 2.2 | DiagonalNicholsAlgebrasAndPointedGeneration §§2.1–2.2, 3.1 | yes | yes | relation list |
| 2.3 | DiagonalNicholsAlgebrasAndPointedGeneration §§2.1–2.2, 3.1 | yes | yes | relation list |
| 2.4 | DiagonalNicholsAlgebrasAndPointedGeneration §§2.1–2.2, 3.1 | yes | yes | exceptional guards |
| 3.1 | CoalgebraFiltrationsAndChevalley §§0.2, 2.2, 3.1 | yes (open head) | yes | coradical filtration, gr H, Nichols algebra |
| 3.1 | DiagonalNicholsAlgebrasAndPointedGeneration §§3.2–3.3 | yes | yes | rigidity for S over finite abelian Γ; graded dual |
| 3.1 | NonsymmetricTannakaReconstruction §5.4 | yes | yes | coinvariants of the projection |
| 3.2 | CoalgebraFiltrationsAndChevalley §§0.2, 2.2, 3.1 | yes | yes | as above |
| 3.2 | NonsymmetricTannakaReconstruction §5.4 | yes | yes | bosonization |
| 3.3 | CoalgebraFiltrationsAndChevalley §1.2 | yes | yes | first-layer injectivity, no finiteness assumed |
| 3.3 | NonsymmetricTannakaReconstruction §4.2 | yes | yes | `H_σ` |
| 3.4 | CoalgebraFiltrationsAndChevalley §1.2 | yes | yes | injectivity of component maps |
| 3.4 | DiagonalNicholsAlgebrasAndPointedGeneration §3.1 | yes | yes | primitive relations |
| 4.3 | NonsymmetricTannakaReconstruction §§7.1–7.2 | yes | yes | finite comodule equivalence from a bi-Galois object |
| 4.3 | HopfBraidingAndDoubles §§3.1–3.2 | yes (main) | yes | double, centre, YD comparison |

- Source locators checked against the text: all 15 sampled targets and the three other sections: every README locator into AGI (with all 44 inventory rows), AAG, *Distinguished pre-Nichols algebras*, *Lifting via cocycle deformation* and *On Nichols algebras of diagonal type* was opened; all agree with the printed numbers.
- Library at the pin: no Nichols, Yetter–Drinfeld, cleft or coradical-filtration carrier in Mathlib or Tau Ceti (searched by object); the four headlines are correctly declared not statable, and `Suggested.lean` declares nothing, so there is no sorried theorem to probe and no signature to compare.
- Elaboration: `Suggested.lean` clean; `A2R01.lean` and `EqualWeightMixing.lean` clean; `A2PowerCorrection.lean` no error or warning, one "Try this: ring_nf" message (C04). No `sorry`, no `set_option`.
- Automatic checks: all passed at this head. Dependency check run again: `depcheck: 169 roadmaps, 951 edges, 0 problem(s)`. Section check run again: `sections: 0 finding(s)` with the two open suppliers read at their heads. No change outside the folder; `core = true` with topic `math.QA` is right; new folder, so no base layers and no fingerprint record are due.
- Downstream use: every finite-dimensional lifting is some `u(λ)` and a cocycle deformation of `B(V)#H`, 7 clauses: cosemisimple H → Conventions; principal V → §0.1; B(V) → CoalgebraFiltrationsAndChevalley §3.1; bosonization → NonsymmetricTannakaReconstruction §5.4; λ∈R → §1.2; nonzero cleft stages → §§1.3, 2.5; exhaustion and cocycle → §§3.1, 3.3.
- Downstream use: isomorphism classification, 4 clauses: weights and blocks → §§0.1, 4.1; parameter actions → §4.1; component description → §4.2; liftings → §3.2. Tensor equivalence, 3 clauses: bicleft object → §§0.3, 2.5; cotensor functor → NonsymmetricTannakaReconstruction §7.2; YD comparison → HopfBraidingAndDoubles §§3.1–3.2.
- Pull request text: title and description agree with the head (a new roadmap, 18 sections, 44 families, two open suppliers named), except the sentence of C04.
- Filed text: none found.

Overlap check: read DiagonalNicholsAlgebrasAndPointedGeneration, ArithmeticNicholsRigidity, CoalgebraProjectionCocycleDeformations, HopfBiGaloisFoldings, NicholsObstructionsAndIntegralReduction, NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles; nothing shared. Undeformed presentation and `U⁺` → DiagonalNicholsAlgebrasAndPointedGeneration; Nichols algebra and coradical filtration → CoalgebraFiltrationsAndChevalley; YD category, twists, bi-Galois equivalence → NonsymmetricTannakaReconstruction; ArithmeticNicholsRigidity and HopfBiGaloisFoldings cite this roadmap's §§0.2–0.3, 1.2, 3.2–3.3 and own none of it. No other roadmap owns Bergman's diamond lemma for free algebras.

Source independence: 16 passages compared with 5 sources (definitions of §§0.1–0.3, the routes of §§1.1–1.3, 3.1–3.3, 4.1–4.2, two docstrings), none shared; largest share AGI, in every section's source paragraph and all 44 inventory rows; contents compared with AGI §§2–5 and Appendix A: independent (the appendix material is Layer 2, before the construction, forced by the needs of §§2.5 and 3.2; Layer 0 draws on two other papers). Bergman's and Schauenburg's texts were not read.

Research link: the headline targets are Theorems 1.1, 3.10 and 5.3 of Angiono–García Iglesias (2019), completing the lifting programme for finite-dimensional pointed Hopf algebras with abelian coradical; the README's Summary and AGI's introduction give the comodule and Yetter–Drinfeld consequences.

Scope: mainstream mathematics — headline targets are in Angiono–García Iglesias, Selecta Mathematica (N.S.) 25 (2019), article 5, and Andruskiewitsch–Angiono–García Iglesias, International Mathematics Research Notices (online 2016); both venues verified in the DOI registry records. None of the cited authors is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Bergman, Theorem 1.2, pp. 181–182: behind the publisher's paywall; the statement in §2.1 was checked as mathematics, not against the text.
- Schauenburg, Theorem 5.5: not available from a legal open source; the supplier's §7.2 and AGI's use of it were read instead.
- The 44 appendix case proofs and the external computation logs AGI §A.2.1 refers to: headings, pages and the three cutting lemmas were read, not the case analyses.
- The printed page of AAG Lemma 4.5 could not be viewed as an image; see the question above.

## Source issues

- **Gap** in AGI at Remark 2.2, p. 8, and Lemma 3.5, p. 12: the source calls the quotient by the non-power relations the distinguished pre-Nichols algebra; it should add the Serre relations of Angiono's Definition 3.1, which differ in type A₂ at −1; affects the proof.
- **Error** in AGI at Theorem 3.2, p. 11: the source states nonvanishing if and only if λ∈R; it should state only that λ∈R implies nonvanishing, since `k[x]/(x⁵−1)≠0` for Taft data with `g⁵=1`; affects a stated result.
- **Error** in AGI at Lemma 5.5, p. 17: the source says every isomorphism maps each component to a component; it should exclude, or re-choose lines in, the equal-weight case of Remark 5.4(b); affects a stated result.
- **Gap** in AGI at Lemma 3.8, p. 13: the source combines Lemmas 3.6 and 3.7 by Lemma 3.4 although §3 fixes the linking stratum first; it should use the order of (4.1) or compare the two orders; affects the proof.
- **Gap** in AGI at §1.1, p. 3: the source describes every stratum as primitive; it should except the last stratum of Cartan powers, as its own footnote 2, p. 9, and AAG Proposition 3.3(a) do; affects the proof.
- **Misprint** in AGI at the proof of Lemma 3.1, p. 11: the source cites Lemma 2.6; it should cite Lemma 2.3, whose equation is (2.6); affects nothing.
- **Misprint** in AAG at Remark 1.2, p. 3: the source writes the order-two Serre relation with a plus sign; it should be `x_i²x_j − q_ij²x_jx_i²`; affects nothing.
- **Error** in AAG at Lemma 4.5, p. 25: the source starts the sum in the coaction of `y²_(jk)` at `s=j+1`; it should start at `s=j`, which leaves a term in `μ_j` and breaks the colinearity claimed in Theorem 4.7 for rank ≥ 3; affects the proof.

## For the human reviewers

- Bergman's Theorem 1.2 and Schauenburg's Theorem 5.5 could not be read from a legal open copy; neither carries a headline target and neither is the source cited most.
- The folder holds three proved auxiliary Lean modules beside `Suggested.lean` (`A2PowerCorrection.lean`, `A2R01.lean`, `EqualWeightMixing.lean`); whether a roadmap folder should carry such modules is the maintainers' call.
