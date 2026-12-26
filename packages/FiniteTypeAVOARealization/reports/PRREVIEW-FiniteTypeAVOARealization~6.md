# Review of FiniteTypeAVOARealization (pull request #6778 at f2b3b7c)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 21 lines changed since 281ec1c; the previous review had no finding, and its two small corrections and its format note are all repaired: §0.2 now takes commutativity of the diagonal algebra from BraidedFusionWittAndCores §0.2 outside the nondegenerate case, §1.2 states the degree-zero comparison with its hypotheses and §2.2 needs it, and the references and library names are tidied. There is one small correction, to the pull request's description, and no format note. Left for a human: the induction of §6.1 corrects its preprint source in two places, and the English page numbers of Nikulin's paper could not be read.

## C01 — The description's validation paragraph describes the previous head

The description says "Self-check of 281ec1cee93139c1d0014890801a16c3c770a714" and "all 14 changed fingerprints are editorial, with 0 unclassified changes". The head is f2b3b7c, and its fingerprint record classifies three of the fourteen changes (the companion roadmap's §§4.0a, 5.3a and 7.3) as strengthened and eleven as editorial. The description also leaves unstated what this head changes in this folder: the degree-zero comparison added to §1.2 (CGY Proposition 3.2.1 and Corollary 3.2.2) with §1.2 on the `*Needs:*` line of §2.2, the general-case source of commutativity in §0.2, and the two reference entries removed.

A reader is told that every fingerprint change is editorial when three are not. A paragraph for f2b3b7c giving "11 editorial, 3 strengthened" and one bullet listing the three changes above would make it right.

## Previous findings

The previous review (at 281ec1c) had no finding; its small corrections and its format note are accounted for here.

- C01 (commutativity in §0.2 cited for nondegenerate C only) — repaired: "§1.2 when C is nondegenerate, and in general from the connected étale structure of BraidedFusionWittAndCores §0.2"; that section builds the algebra for arbitrary braided fusion factors.
- C02 (degree-zero comparison stated nowhere) — repaired: §1.2 now reads "For positive v,w with gcd(u,v)=gcd(u,w)=1 and v≡w (mod u), construct the label-preserving braided equivalence between the degree-zero subcategories"; §2.2 needs "§§1.2, 2.1".
- N01 (uncited references, names without namespace) — repaired: the Davydov–Nikshych–Ostrik entry and McRae Proposition 2.11 are gone, CGY Proposition 3.2.1 is cited in §1.2, and §§4.1 and 5.1 write `TauCeti.IntegralLattice.DiscriminantGroup` and `TauCeti.IntegralLattice.discriminantQuadraticModule`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 degree-zero comparison (new paragraph) | N=2, λ=2bω; general λ∈Q; w=v+nu | `(λ,λ+2ρ)=2b(b+1)`, so twist ratio `exp(πi·n·2b(b+1))=1`; dimension sign `(−1)^(n·deg λ)=1` at degree 0; image `L_(u,v)(λ)⊠L_1(ω_0)^n` | true and label-preserving; matches CGY Prop. 3.2.1, Cor. 3.2.2 (CGY lines 456–465) | none |
| 1.2 comparison fails off degree zero (control) | N=2, λ=ω, n=1 | `(λ,λ+2ρ)=3/2`, ratio `exp(3πi/2)≠1` | restriction to degree zero is needed, as stated | none |
| 0.2 commutativity, general C | C₁=C, D=C^rev, D₁=C^rev, φ=id, A₁=A₂=𝟙; R with N=2, v=4 | supplier's algebra is `⊕ X_i*⊠X_i`, FPdim = FPdim(C); R degenerate at `gcd(v,N)=2` and still covered | attribution now true in both cases | none |
| 2.2 use of §1.2 | roles (u,v,w) ↦ (v,u,w), w≡u (mod v) | `gcd(v,u)=1` given, `gcd(v,w)=gcd(v,u)=1`; hypotheses of the new paragraph met | §2.2 now points at a stated result | none |
| 3.1 use of §1.2 | w′≡w (mod v) | same hypotheses with base v; §1.2 on its `*Needs:*` line | consistent | none |

The rows for the untouched statements stand as in the previous review, of 281ec1c.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | FullCentresAndModularInvariants §1.2 | yes (open, new roadmap) | yes, for nondegenerate C, as now cited | |
| 0.2 | BraidedFusionWittAndCores §0.2 | yes (open, new roadmap) | yes | algebra of `C₁^rev ≃ D₁` for braided fusion C, D |
| 0.2 | PivotalSpherical §§6.2, 6.4, 6.5, 10.1, 11.1 | yes (main) | yes | unchanged citation; §6.5 gives the internal end in `C ⊠ Cᴹᵒᵖ` with underlying object `⨁ S ⊠ ᘁS`, §6.4 the Deligne product, §6.2 the global dimension, §10.1 the ribbon twist, §11.1 induction to the centre |
| 0.2 | FiniteTensorAndExactModuleCategories §§0.1, 0.2, 0.3, 0.4, 0.5, 2.1, 2.2 | yes (main) | yes | unchanged citation, written in the README as §§0.1–0.5, 2.1–2.2; finite Deligne products (§0.4), Frobenius–Perron theory (§0.5), exact module functors (§2.2) |
| 0.2 | BraidedFusionAndModularData §§0.2, 1.2 | yes (main) | yes | unchanged citation; §0.2 the braided functor `C ⊠ C^rev → Z(C)`, §1.2 its equivalence exactly when the transparent centre is trivial |
| 0.2 | TensorGroupActionsAndEquivariantization §0.3 | yes (main) | yes | unchanged citation; commutative algebras and the local-module category `C_A^loc` |
| 1.2 | QuantumGroupModularData §§1.2, 1.3, 2.2, 4.1 | yes (main) | yes | headings resolved on main |
| 1.2 | TypeAFusionReconstruction §§1.1, 1.2, 2.1, 2.2 | yes (open, new roadmap) | yes | the new paragraph rests on §2.1's twist-and-dimension invariant |
| 4.1 | IntegralLattices §§1G, 1H, 5B | yes (main) | yes | unchanged citation; line reflowed |
| 4.1 | VertexOperatorAlgebrasAndTensorCategories §§0.3c, 6.3a, 10.2, 10.3 | yes (this pull request) | yes | |
| 4.1 | ConcreteFusionCategories §§2.1, 2.2 | yes (main) | yes | |
| 5.1 | VertexOperatorAlgebrasAndTensorCategories §§0.2a, 10.4, 0.3c, 1.1, 1.2b, 6.3a, 10.2 | yes (this pull request) | yes | |

- Source locators checked against the text: 3 in the changed passages (CGY Proposition 3.2.1, Corollary 3.2.2 and equations (3.2)–(3.3), printed pp. 12–13), all at the cited statement; the seeded sample falls in the changed text at §1.2 only among its statements, and §§0.2, 2.2, 4.1, 5.1 change no locator.
- Library declarations opened at the pin: `TauCeti.IntegralLattice.DiscriminantGroup` (`TauCeti/LinearAlgebra/IntegralLattice/Discriminant/Group.lean`) and `TauCeti.IntegralLattice.discriminantQuadraticModule` (`TauCeti/LinearAlgebra/IntegralLattice/Discriminant/Quadratic.lean`), both in namespace `TauCeti.IntegralLattice`.
- Cross-roadmap citations resolved: 12 rows above, 11 roadmaps.
- Dependency check: `depcheck: 159 roadmaps, 826 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. All automatic checks passed at this head; the supplier-gap check reported none. No change outside the two roadmap folders and the fingerprint record.
- Elaboration of `Suggested.lean` (unchanged since 281ec1c): three `sorry` warnings and nothing else.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.

Overlap check: read AffineConformalEmbeddings, AffineLieAlgebraTensorCategories, TypeAFusionReconstruction, BraidedFusionWittAndCores, TensorGroupActionsAndEquivariantization, VertexOperatorAlgebrasAndTensorCategories, BraidedFusionAndModularData as in the previous review; the change adds one statement, the degree-zero comparison of §1.2, which no other roadmap states (TypeAFusionReconstruction §2.2 has the parameter identifications of the whole category only); nothing else shared beyond what is cited.

Source independence: changed passages only; 3 passages compared with 1 source (CGY), none shared beyond formulas and a statement of a dozen words; largest share CGY, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the headline is Theorem 4.3.2 of Creutzig–Gannon–Yang (preprint, 2026), reconstruction of type-A modular categories by VOAs; it uses Arakawa (2015) and Arakawa–van Ekeren (2019) for W-algebras, Creutzig–Huang–Yang (2018) and Creutzig (2019) for admissible levels, Creutzig–Kanade–McRae (2022, 2024) for extensions and gluing, Ostrik–Sun (2014). Rests on the README's references and CGY §1.

Scope: mainstream mathematics — headline carried by the preprint arXiv:2611.41450v2 (unpublished) together with refereed literature stating its notions: Arakawa, Ann. Math. 182 (2015); Arakawa–van Ekeren, CMP 370 (2019); Creutzig–Huang–Yang, CMP 362 (2018); Creutzig–Kanade–McRae, Adv. Math. 396 (2022). Venues read from the preprint's bibliography; its authors are not the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Nikulin, the printed pages 108–110 and 117 of the English translation: not read in this round either; the passage is untouched by the change.
- The checks the description reports as run on the author's side were not reproduced; the dependency check, the section check and the elaboration were run here.

## Source issues

- **Error** in CGY at §4.3, p. 17: the source says the categories for v and v+ℓNu are braided equivalent for every integer ℓ, citing a "Proposition 2.5.3"; it should be for odd N, and for even N only for even ℓ (Corollary 2.5.3(ii)); affects the proof.
- **Error** in CGY at §4.3, pp. 17–18: the source says t is u⁻¹N mod p with ranks of sign (−1)^(t+i) for i up to t; it should be t ≡ −u⁻¹N, signs (−1)^(t+i+1) and i up to t+1, since otherwise the last numerator is p−u; affects the proof.
- **Misprint** in CGY at the proof of Theorem 4.2.1, p. 17: the source says the Hom space is one-dimensional when two greatest common divisors of weight labels agree; it should be when the label pairs are equal; affects nothing.
- **Misprint** in CGY at equations (4.6) and (4.8), p. 15: the source says the dimension of the right-factor simple is evaluated with exponent v/u and the sign uses the degree of λ; it should be exponent u/v, as in (4.4), and the degree of λ′; affects nothing.

## For the human reviewers

- The headline's source is a preprint of December 2026. The README departs from it in two places recorded in its References (the even-N modulus, the sign and range of the rank sequence); both were recomputed in the previous review, and the corrected induction is in no published text.
- Not tested: the English translation of Nikulin's paper could not be read, so its page numbers in §4.1 and the References are unchecked; the statements agree with the Russian original.
