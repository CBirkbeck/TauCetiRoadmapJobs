# Review of CompletedCohomologyAndLocalGlobalCompatibilityPartII (pull request #5277 at 010f360)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 84 lines changed since `069e2a6`, which replace the eight remaining supplier gaps by citations. Seven of the eight cited sections state what is used. The eighth does not: AdicSpacesPartIII §R2.14 gives the points and completed local rings of `(Spf A)^rig`, but §5.2 and the supplier contracts cite it also for the irreducible components of that generic fibre, which no roadmap states (R01, the one finding). There are one small correction and one format note, one question for the author, and nothing for a human to decide.

## R01 (P2) — AdicSpacesPartIII §R2.14 is cited for the irreducible components of `(Spf A)^rig`, which it does not state

The local route of §5.2 (line 333) says "by AdicSpacesPartIII §R2.14, the irreducible components of (Spf R□)^rig are the images of the generic fibres (Spf R□,χ)^rig", and the supplier contract (line 618) reads "From §R2.14: … when A is O-flat and nonzero the irreducible components of (Spf A)^rig … are the images under the normalization map of the rigid generic fibres of the connected components of the normalization of Spf A". An implementer of §5.2, and of §6.1 through it, would look for this in §R2.14 and not find it: the every-prime crystalline density then rests on a statement nobody owns, where the earlier text at least declared it missing.

§R2.14 (*affine-berthelot-rig-points*) has two clauses: (i) the rigid points of `(Spf A)^rig` are the maximal ideals of `A[1/π]`, and (ii) the local maps induce isomorphisms of completions (de Jong, Lemma 7.1.9). It says nothing about components or normalization. The step is not a consequence of (i)–(ii): that `(Spf R□,χ)^rig` is irreducible for the normal domain R□,χ, that is, connected, is the content of Conrad's Theorem 2.3.1 (CON, pp. 500–501; CON lines 1053–1061), whose proof goes through the comparison of normalizations and bounded functions. AdicSpacesPartV §1.4 defines the irreducible components of a rigid space as the images of the connected components of its normalization, and its Layer 1 (§§1.1–1.8) has no unit comparing them with the normalization of a formal model; no other roadmap on `main` or at an open head has one. The description of the pull request says the same of §R2.14.

The smallest repair: state the comparison once, either as a new unit at the end of Layer 1 of AdicSpacesPartV (for an R-flat nonempty affine object `Spf A` of Conrad's category, the irreducible components of `(Spf A)^rig` are the images of the generic fibres of the connected components of the normalization of `Spf A`, with their reduced structures; *Needs:* its §§1.1–1.4, AdicSpacesPartIII §§R2.9, R2.14; source CON Theorem 2.3.1, the locator this README already gives), or as a section of this roadmap saying it belongs there. Then cite that unit in §5.2, in its *Needs:* line and in the Layer 5 Dependencies, and shorten "From §R2.14" to the two clauses that section has. §6.1 and the Conventions use §R2.14 only for the points, which it does state.

## C01 — Another open pull request also adds a §SR.5.4 to SmoothRepresentationsOfLocalGroups

The pull request that adds "SR.5.4 Unitary principal series of GL_k" to SmoothRepresentationsOfLocalGroups takes the id that this one gives to "Inertial types and their K-types". The second to merge renumbers its addition and its citations; the four citations here (§§6.2, 6.3, Layer 6 Dependencies, Scope, the supplier contract) carry the label *inertial-k-types*, which survives a renumbering.

## N01 — Locators that give only a line number of a text extraction remain

The change removed the line numbers from the supplier contracts and gave "IYE §2.1" in place of a line number there. Still without a printed locator: "DPS line 1900" and "DPS line 1961" (§3.4, lines 210, 212: the proofs of DPS Lemma 7.3, p. 41, and Corollary 7.7, p. 42), "IYE line 1033" and "BIPD lines 436–437" (line 542: the proofs of IYE Proposition 5.10 and BIPD Theorem 4.2), and "IYE line 224" in the IYE reference entry (line 633: IYE §2.1). The changed paragraphs of §§1.2 and 2.2 keep "EG lines …", "BIP lines …", "CEGGPS lines …" beside their theorem numbers; these can be dropped.

## Questions for the author

- In §3.6(b) the tame clause says `ψ|U_E^{m+1}=θ|U_E^{m+1}`. Under which reciprocity map is `W_E^ab` identified with `E^×` there: the geometric one of the Conventions? EP Proposition 3.19 does not say (EP lines 828–831), and Bushnell–Henniart's paper, which its proof cites, is not among the texts available here. The point sets of §§6.4–6.5 do not depend on the answer.

## Previous findings

The review of `069e2a6` had no finding (no R-numbered point); its small correction and format note are accounted for here.

- C01 (eight inherited gaps) — partly repaired: no `gap:` token or "must provide" contract remains; seven citations state what is used, "From §R2.14: … the irreducible components of (Spf A)^rig" does not. Written again as R01.
- N01 (six line-only locators) — partly repaired: "stated there for trivial ρ̄ (IYE §2.1)" and "(IYE Proposition 5.9)" now stand; "DPS line 1900" and three others remain. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.2 local route, components via AdicSpacesPartIII §R2.14 | clauses of §R2.14 against the use | §R2.14: (i) points = Max `A[1/π]`, (ii) completions; use: components = images of normalized pieces (CON Thm 2.3.1). Not among (i)–(ii) | Not supplied | R01 |
| §5.2, §§2.1, 4.1, 4.2: LocalGaloisDeformationRings §1.26 | d=1, F=ℚ_2, trivial ρ̄; d=1 general | `ℤ_2[T]/(T²−1)[[X,Y]]`: two minimal primes, product only after inverting 2; relative dimension 1+[K:ℚ_p]=d²+d²[K:ℚ_p] | Matches §1.26 (1)–(4) and "From §1.26" | none |
| §4.1 dimension count with §1.26 | 𝔭⊂R minimal test | dim R∞/𝔮=dim R+dim A−1; dim (R/𝔭)⊗̂A=dim R/𝔭+dim A−1; so dim R/𝔭=dim R | Consistent | none |
| §2.1: DeformationAndDerivedPatchingAlgebra §4.8 | `A=B=O[[x]]/(x²−p)`; `A=k[[x]]` | tensor `O[[x,y]]/(x²−p,y²−p)`: (x−y)(x+y)=0, reduced, not a domain; non-flat factor gives nilpotent y | "reduced when both are, O-flat" as §4.8 | none |
| §2.1: DeformationAndDerivedPatchingAlgebra §4.9 | `O[[x]]/(x²−π)`, `O[[u,v]]/(uv)` | over E(√π): primes (x−a),(x+a), quotients O′; second needs no extension | Matches "From §4.9" | none |
| §2.2: parent §5.14 | n=1, F=ℚ_5, x_Z(5)=[2]; Π(M) | group element 5 acts by [2]⁻¹=[3] ([2][3]=[6]=1); on Π: (c·f)(m)=f(x_Z(c)m)=x_Z(c)f(m) | δ⁻¹ on Mψ, δ on Π(Mψ), as §2.2 and the Conventions Check | none |
| §5.2: parent §5.15 | n=1 fixed weight; hypotheses on ρ̄ | fixed-weight locus dimension 1 < 1+[F:ℚ_p]; Conventions enlarge L so Jordan–Hölder factors are absolutely irreducible and L contains the embeddings | Hypotheses of §5.15 met; weights must vary | none |
| §1.2: ModularityAndLanglandsExtensions §2.54 | n=1; p=d=3; EG lines 6961–6965 | n=1 regular vacuous; no condition on p or n in §2.54 or EG 6.4.4(1) | Matches; p=d=3 Check true | none |
| §§6.2–6.3: SmoothRepresentationsOfLocalGroups §SR.5.4 | d=1 | r_p(χ)|I_F=τ iff χ(u)=τ(Art_geom u)=τ⁻¹(Art_arith u), the supplier's σ(τ^∨); N=0 excludes Steinberg for trivial τ, d=2 | "attached there to τ^∨" correct | none |

The rows for untouched statements stand as in the previous review, of `069e2a6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | ModularityAndLanglandsExtensions §2.54 | yes, added by this pull request | yes | every p, every d, after finite coefficient extension |
| §1.2 | ModularityAndLanglandsExtensions §2.1; CompletedCohomologyAndLocalGlobalCompatibility §5.1 | yes, on `main` | yes | unchanged items |
| §2.1 | LocalGaloisDeformationRings §1.26 | yes, added | yes | needs L to contain the values of every χ; Conventions give it |
| §2.1 | DeformationAndDerivedPatchingAlgebra §§4.8–4.9 | yes, added | yes | residue field k on both factors |
| §2.1 | LocalGaloisDeformationRings §§F.0.1, 1.1, 3.4; DeformationAndDerivedPatchingAlgebra §§1.12, 4.6 | yes, on `main` | yes | unchanged items |
| §2.2 | CompletedCohomologyAndLocalGlobalCompatibility §5.14 | yes, added | yes | p∤2d and the choices of its §5.1 |
| §2.2 | LocalGaloisDeformationRings §1.19; PadicHodgeTheory §3.6; ClassFieldTheory Layer 7 | yes, on `main` | yes | unchanged items |
| §§4.1, 4.2 | LocalGaloisDeformationRings §1.26 | yes | yes: equidimensional, product over χ, domains | |
| §5.2 | LocalGaloisDeformationRings §1.26 | yes | yes | |
| §5.2 | AdicSpacesPartIII §R2.14 | yes, on `main` | no: points and completions only, not the components | R01 |
| §5.2 | CompletedCohomologyAndLocalGlobalCompatibility §5.15 | yes, added | yes | ρ̄ with absolutely irreducible Jordan–Hölder factors |
| §5.2 | CompletedCohomologyAndLocalGlobalCompatibility §5.2a; ModularityAndLanglandsExtensions §2.53; PadicHodgeTheory §3.6 | yes | yes | unchanged items |
| §6.1 | AdicSpacesPartIII §R2.14 | yes | yes: points of the crystalline generic fibre | |
| §§6.2, 6.3 | SmoothRepresentationsOfLocalGroups §SR.5.4 | yes, added | yes | arithmetic normalization there; dual type through r_p |
| §4.1 | CompletedCohomologyAndLocalGlobalCompatibility §5.3 | yes, on `main` | yes: part (1), `V(Ann_{R∞} M∞)` is a union of irreducible components of `Spec R∞` | unchanged item; CEGGPS setting of its §5.1 |
| §4.1 | DeformationAndDerivedPatchingAlgebra §§1.12, 4.4, 4.7 | yes, on `main` | yes: completed tensor as coproduct (`R∞/𝔭R∞≅(R/𝔭)⊗̂_O A`); Jacobson generic fibre with finite residue fields; valued points | unchanged items |
| §4.1 | PadicHodgeTheory §3.6 | yes, on `main` | yes: after finite coefficient extension, a crystalline character matching the residual character and the values on the torsion of `G_K^ab` | HT(ε)=+1 and arithmetic Artin there, converted by the Conventions |
| §5.2 | DeformationAndDerivedPatchingAlgebra §4.4 | yes, on `main` | yes: `A[1/p]` Jacobson with closed points of finite residue field, for the passage to `Spec R□` | unchanged item |
| §6.1 | CompletedCohomologyAndLocalGlobalCompatibility §§5.12, 5.2, 5.2a | yes, on `main` | yes: §5.12 benign points in every admissible open of the framed crystalline fibre, every p, no hypothesis of its §5.1; §§5.2, 5.2a for the patched route | unchanged items |
| §6.1 | LocalGaloisDeformationRings §3.4 | yes, on `main` | yes: the reduced O-torsion-free crystalline quotient of fixed Hodge type that §5.12 is stated on | unchanged item |
| §6.2 | CompletedCohomologyAndLocalGlobalCompatibility §§5.2, 5.10 | yes, on `main` | yes: type-specialised modules and faithful quotients; §5.10 reduced, O-torsion free, inertial type through `r_p(π)`, `N=0` clause | setting of its §5.1, so p∤2d |
| §6.3 | CompletedCohomologyAndLocalGlobalCompatibility §5.2 | yes, on `main` | yes: reduced O-torsion-free faithful type ring and its potentially crystalline points | unchanged item |

- Source locators read in the cached texts this round: 6 (EG Theorem 1.2.2 and 6.4.4(1); IYE §2.1; DEJ Lemma 7.1.9; CON Theorem 2.3.1; HP Lemma A.1; CEGGPS Proposition A.1 and Corollary A.2). All match what the README says of them.
- Cross-roadmap citations resolved: 22 rows above; seven new supplier sections opened at this head, §R2.14 and the unchanged sections on `main`.
- Record: no heading or Lean declaration added or removed since `069e2a6`; no `gap:` token and no "must provide" contract remains.
- Ownership: the component comparison of R01 was searched for in AdicSpacesPartII, PartIII, PartIV, PartV and RigidAnalyticGeometry and at the open heads; not found.
- Automatic checks: all passed. Dependency check output: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CompletedCohomologyAndLocalGlobalCompatibilityPartII/Suggested.lean` (unchanged, no declaration): exit 0, no messages.
- Pull request text against this head: "closes every declaration …, thirteen in all", "the other eight declarations … become citations of …", "keeps no declaration" agree with the folder; the description itself says §R2.14 does not state the components and that §5.2 cites it for them.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, HilbertModularVarietiesAndShimuraCurvesPartII, PotentialAutomorphyInfrastructurePartII, and AdicSpacesPartV Layer 1; the eight statements formerly gaps are owned by their suppliers and cited here; the component comparison of `(Spf A)^rig` has no owner (R01); nothing else shared by the change. The other open pull request changing this folder merges cleanly with this one.

Source independence: changed passages only; 6 passages (the contracts "From §5.14", "From §5.15", "From §1.26", "From §4.8", "From §SR.5.4", "From §R2.14") compared with 5 sources (EG, IYE, DEJ, CON, HP), none shared beyond forced formulas and standard names; largest share EP, roughly 55 of 140 locators; no layer added, removed or reordered, so contents not compared again.

Research link: Layers 4–6 state the local faithfulness and density theorems of Böckle–Iyengar–Paškūnas (2023) and Emerton–Paškūnas (2020), and the all-prime crystalline density of Böckle–Iyengar–Paškūnas (2022); §3.6 is the pair of capture families of Emerton–Paškūnas §§3.3–3.4. Rests on the README summary and EP §§2–3.

## Not verifiable

- The tame clause of EP Proposition 3.19 rests on Bushnell–Henniart's paper on the essentially tame correspondence, which is not among the cached texts (see the question above).
- The proofs behind the seven new supplier sections (for example the p=2 trianguline variety inside the parent's §5.15) were not re-derived here; each of those folders has its own review.

## Source issues

- none

## For the human reviewers

- none
