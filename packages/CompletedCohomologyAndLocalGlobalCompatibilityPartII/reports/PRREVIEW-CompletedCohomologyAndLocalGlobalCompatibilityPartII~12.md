# Review of CompletedCohomologyAndLocalGlobalCompatibilityPartII (pull request #5277 at 21ea728)

**Verdict:** accepted

**Summary.** An incremental re-review of the 99 lines changed since `010f360`. The one finding of the previous review is repaired: the comparison of the irreducible components of `(Spf A)^rig` with the normalization is now stated as §2.3, with Conrad's and de Jong's results at their printed locators, and §5.2 cites it; AdicSpacesPartIII §R2.14 is cited only for the points. No finding remains. There are one small correction and one format note, neither blocking, one question for the author carried over, and nothing for a human to decide.

## C01 — Another open pull request also adds a §SR.5.4 to SmoothRepresentationsOfLocalGroups

The pull request that adds "SR.5.4 Unitary principal series of GL_k" to SmoothRepresentationsOfLocalGroups takes the id that this one gives to "Inertial types and their K-types". The second to merge renumbers its addition and its citations; the citations here (§§6.2, 6.3, the Layer 6 Dependencies, Scope and the supplier contract) carry the label *inertial-k-types*, which survives a renumbering. The description already says so.

## N01 — The Mathlib and Tau Ceti contracts give line numbers of library files

The source locators are now all printed ones. The contracts "From Mathlib" and "From Tau Ceti" (lines 525–534) still give line numbers after declaration names, for example "`Mathlib/RingTheory/Smooth/Basic.lean`, line 290" and "`Mathlib/Algebra/Module/Submodule/Lattice.lean`, line 238". These drift with the next library commit; the declaration's name and file alone suffice.

## Questions for the author

- In §3.6(b) the tame clause says `ψ|U_E^{m+1}=θ|U_E^{m+1}`. Under which reciprocity map is `W_E^ab` identified with `E^×` there: the geometric one of the Conventions? EP Proposition 3.19 does not say, and Bushnell–Henniart's paper, which its proof cites, is not among the texts available here. The point sets of §§6.4–6.5 do not depend on the answer.

## Previous findings

- R01 — repaired: "Prove that the irreducible components of (Spf A)^rig, in the sense of AdicSpacesPartV §1.4, are the images of the generic fibres (Spf A_j^ν)^rig" (§2.3); §5.2 says "by §2.3"; "From §R2.14" keeps the two clauses that section has.
- C01 (two adders of §SR.5.4) — not repaired, and not repairable in this folder: the other pull request is still open with the same id. Written again as C01.
- N01 (line-only source locators) — repaired: "Amice's theorem, in the DPS proof of Lemma 7.3, p. 41", "DPS proof of Corollary 7.7, p. 42", "the proofs of IYE Proposition 5.10 and BIPD Theorem 4.2", "IYE §2.1"; no extraction line number remains.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.3, components of `(Spf A)^rig` = images of `(Spf A_j^ν)^rig` | `O[[x]]/(x²−ϖ)`; `O[[x]]/(x²−ϖ²)`; `O[[x]]/(x²)` | 1 minimal prime, fibre one point `L(√ϖ)`: 1=1; primes (x∓ϖ), fibre two points ±ϖ: 2=2, Spf connected (1); nonreduced point, `A^ν=O`: 1=1 | Holds | none |
| §2.3 route: connectedness of `(Spf A_j^ν)^rig` | hypotheses of DEJ 7.4.1 against `A_j^ν` | needs flat and normal; `A_j^ν` normal domain, π∉𝔭_j as π is a nonzerodivisor; idempotent e has e(x)∈{0,1}, so bounded, so in the domain `A_j^ν` | Route closes | none |
| §2.3 Check, `O[[x,y]]/(xy)` | count on each side | minimal primes (x),(y); `A/(x)=O[[y]]`, `A/(y)=O[[x]]` normal; 2 components; A local so Spf A connected: 1 | True, separates components from connected components | none |
| §2.3 Check, `O×k` | drop flatness | minimal primes 0×k, O×0; `(Spf k)^rig=∅`, `(Spf A)^rig=Sp L`: formula would give 2 images, one empty; actual components 1 | True negative control | none |
| §5.2 local route through §2.3 | `d=1`, `F=ℚ_2`, trivial ρ̄ | `R□=ℤ_2[T]/(T²−1)[[X,Y]]`: minimal primes (T∓1), quotients normal; generic fibre two disjoint open polydiscs: 2 components = 2 characters of μ_2 | Matches | none |
| LocalGaloisDeformationRings §1.26 hypothesis against the Conventions | L ⊇ all embeddings of F | then L ⊇ μ(F) ⊇ μ_p∞(F), so L has the \|μ\|-th roots of unity, as §1.26 now assumes | Covered | none |

The rows for untouched statements stand as in the previous review, of `010f360`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | LocalGaloisDeformationRings §1.1 | yes, on `main` | yes: `R□` represents framed lifts, any local Galois group with p-finiteness | unchanged item |
| §1.1 | LocalGaloisDeformationRings §3.1 | yes, on `main` | yes: labelled Hodge types and inertial types | HT(ε)=+1 there; negated by the Conventions |
| §1.1 | PadicHodgeTheory §3.6 | yes, on `main` | yes: labelled characters, `ψ(Art u)=∏τ(u)^{−h}` | arithmetic Artin there; converted by the Conventions |
| §1.1 | PadicHodgeTheory §§3.3–3.5 | yes, on `main` | yes: `D_cris`, `D_st`, `DHT`, filtered (φ,N)-modules, crystalline ⇒ semistable ⇒ de Rham | unchanged item |
| §1.1 | EndoscopicTransferAndUnitaryTraceComparison §§10.21, 10.26, 10.30 | yes, on `main` | yes: supercuspidal parameters, the Weil–Deligne parameter of every irreducible π, equality with the classical correspondence | complex coefficients, transported to `r_p` |
| §1.1 | ClassFieldTheory Layer 7 | yes, on `main` | yes: absolute local Artin map and its normalizations | unchanged item |
| §1.1 | ReductiveGroups Layers 6, 10B | yes, on `main` | yes: complete reducibility in characteristic 0 (Layer 6); simples of split G classified by dominant weights, `End=k` (10B) | unchanged item |
| §1.2 | ModularityAndLanglandsExtensions §2.1 | yes, on `main` | yes: potential diagonalizability and its criteria | unchanged item |
| §1.2 | ModularityAndLanglandsExtensions §2.54 | yes, added by this pull request; route changed since `010f360` | yes: every p, every n, regular crystalline potentially diagonalizable lift after finite coefficient extension | statement unchanged |
| §1.2 | CompletedCohomologyAndLocalGlobalCompatibility §5.1 | yes, at this head | yes: p∤2n and a potentially diagonalizable regular lift are its hypotheses | §5.1 reworded since `010f360`, hypotheses unchanged |
| §2.1 | CompletedCohomologyAndLocalGlobalCompatibility §5.1 | yes, at this head | yes: `R∞`, `M∞` and the patching data |  |
| §2.1 | LocalGaloisDeformationRings §F.0.1 | yes, on `main` | yes: `⊗̂` as coproduct, flatness, dimension formula | unchanged item |
| §2.1 | LocalGaloisDeformationRings §1.1 | yes, on `main` | yes: the framed ring | unchanged item |
| §2.1 | LocalGaloisDeformationRings §1.26 | yes, added by this pull request; changed since `010f360` | yes: lci, O-flat, equidimensional; minimal-prime quotients `R□,χ` | hypothesis now "E contains the ∣μ∣-th roots of unity"; the Conventions give it |
| §2.1 | LocalGaloisDeformationRings §3.4 | yes, on `main` | yes: reduced O-torsion-free fixed-type quotients | unchanged item |
| §2.1 | DeformationAndDerivedPatchingAlgebra §1.12 | yes, on `main` | yes: completed tensor on `AdicCompletion`, coproduct | unchanged item |
| §2.1 | DeformationAndDerivedPatchingAlgebra §4.6 | yes, on `main` | yes: component pairs of a completed tensor under geometric integrality | unchanged item |
| §2.1 | DeformationAndDerivedPatchingAlgebra §§4.8–4.9 | yes, added by this pull request; §4.9 changed since `010f360` | yes: reduced and O-flat completed tensor (§4.8); geometrically integral components after finite extension (§4.9) | statements unchanged; §4.9 gained the contrast with Mathlib's notion |
| §2.2 | CompletedCohomologyAndLocalGlobalCompatibility §5.1 | yes, at this head | yes: `Λ_Z→R□→R∞` and the label ξ of the compact category |  |
| §2.2 | CompletedCohomologyAndLocalGlobalCompatibility §5.14 | yes, added by this pull request | yes: Z acts by `x_Z⁻¹` on the specialisation and `x_Z` on its dual; nonzero projective | agrees with §2.2 |
| §2.2 | LocalGaloisDeformationRings §1.19 | yes, on `main` | yes: `R_{detρ̄}≅O[μ_p∞(K)][[X_1,…]]` | unchanged item |
| §2.2 | PadicHodgeTheory §3.6 | yes, on `main` | yes: crystalline characters and their labelled weights | unchanged item |
| §2.2 | ClassFieldTheory Layer 7 | yes, on `main` | yes: local Artin map | unchanged item |
| §2.3 | AdicSpacesPartIII §R2.9 | yes, on `main` | yes: `FS_R` and the generic fibre | same hypotheses on A as §R2.14 |
| §2.3 | AdicSpacesPartIII §R2.14 | yes, on `main` | yes: clause (i), points = maximal ideals of `A[1/π]`, for nonemptiness |  |
| §2.3 | AdicSpacesPartV §1.1 | yes, on `main` | yes: normalization, and "a morphism isomorphic to it" |  |
| §2.3 | AdicSpacesPartV §1.3 | yes, on `main` | yes: connected iff nonempty with no nontrivial idempotent global function |  |
| §2.3 | AdicSpacesPartV §1.4 | yes, on `main` | yes: components = images of connected components of the normalization, bijectively |  |
| §3.2 | CompletedCohomologyAndLocalGlobalCompatibility §5.1 | yes, at this head | yes: `M∞` projective over `O[[K]]` |  |
| §3.2 | CompletedCohomologyAndLocalGlobalCompatibility §5.2 | yes, on `main` | yes: `M∞(σ°)` by the double-dual formula and its faithful quotient | unchanged item |
| §3.2 | CompletedCohomologyAndLocalGlobalCompatibility §5.10 | yes, on `main` | yes: `M∞,H(ξ°⊗Θ)` for compact open H⊆K and its faithful quotient | unchanged item |
| §3.2 | CompletedCohomologyPartII §3.2 | yes, on `main` | yes: biduality for torsion-free compact O-modules and complete lattices | unchanged item |
| §3.2 | CompletedCohomologyPartII §F.2 | yes, on `main` | yes: compact balanced tensor | unchanged item |
| §3.2 | SmoothRepresentationsOfLocalGroups §SR.2.1 | yes, at this head | yes: smooth induction from a closed subgroup | unchanged item |
| §3.2 | ArithmeticGaloisRepresentations §1.3 | yes, on `main` | yes: continuous induction from an open subgroup, coset product formula | unchanged item |
| §3.3 | CompletedCohomologyAndLocalGlobalCompatibility §5.13 | yes, at this head | yes: density form of capture, products, projectives as summands of `O[[H]]`, tensor stability | unchanged item |
| §3.3 | SmoothRepresentationsOfLocalGroups §SR.2.1 | yes, at this head | yes: smooth and compact induction | unchanged item |
| §3.3 | SmoothRepresentationsOfLocalGroups §§SR.3.1–SR.3.2, SR.5.2 | yes, at this head | yes: cuspidal support, Bernstein components; maximal distinguished cuspidal types and the classical correspondence (§SR.5.2) | the test families themselves are §3.6 of this roadmap |
| §3.3 | PadicMeasuresIwasawaAlgebras Layer 1 | yes, at this head | yes: completed group rings and convolution | unchanged item |
| §3.3 | CompletedCohomologyPartII §§F.1, 5.8 | yes, on `main` | yes: compact–discrete duality (§F.1); growth `[U:U_r]^{δ/d}` for the power filtration (§5.8) | §5.8 is for invariants of the dual; the README says so |
| §3.3 | NoncommutativeAndEquivariantIwasawa §§F.1, 0.11 | yes, at this head | yes: Noetherianity and grade (§F.1); global dimension d and d+1 without p-torsion (§0.11) | unchanged item |
| §3.3 | NoncommutativeAndEquivariantIwasawa §0.18 | yes, added by this pull request | yes: `O[[H]]`, `k[[H]]` without zero divisors for torsion-free H | unchanged item |
| §3.4 | PadicLocalLanglandsForGL2Qp §0.1 | yes, on `main` | yes: `LA(X,L)`, restriction, pullback, gluing, finite products | unchanged item |
| §3.4 | PadicFunctionalAnalysis §§4.3–4.4 | yes, on `main` | yes: analytic stages and restriction (§4.3); Amice's basis `⌊n/p^h⌋!·binom(x,n)` (§4.4) | unchanged item |
| §3.4 | CompletedCohomologyPartII §F.4 | yes, on `main` | yes: locally ℚ_p-analytic vectors; density on admissible Banach representations | unchanged item |
| §3.4 | CompletedCohomologyPartII §F.1 | yes, on `main` | yes: duality and the admissible Banach category | unchanged item |
| §3.4 | ReductiveGroups Layers 6, 10B, §10D | yes, on `main` | yes: as for §1.1; §10D gives `⊕_V V*⊗V`, `φ⊗v↦(g↦φ(gv))` | §10D over an algebraically closed field or split G; used for split 𝐆_L |
| §3.5 | ReductiveGroups Layers 6, 10B | yes, on `main` | yes: as for §1.1 | unchanged item |
| §3.5 | CompletedCohomologyPartII §3.2 | yes, on `main` | yes: biduality | unchanged item |
| §3.5 | CompletedCohomologyAndLocalGlobalCompatibility §5.13 | yes, at this head | yes: fixed-central-character form of the decomposition of projectives | unchanged item |
| §4.1 | PadicHodgeTheory §3.6 | yes, on `main` | yes: crystalline character matching the residual character and the values on torsion | unchanged item |
| §4.1 | CompletedCohomologyAndLocalGlobalCompatibility §5.3 | yes, on `main` | yes: part (1), `V(Ann_{R∞}M∞)` a union of components of `Spec R∞` | unchanged item |
| §4.1 | LocalGaloisDeformationRings §F.0.1 | yes, on `main` | yes: components of a completed tensor as tuples | unchanged item |
| §4.1 | LocalGaloisDeformationRings §1.26 | yes, changed since `010f360` | yes: product over χ, domains | hypothesis as in the row for §2.1 |
| §4.1 | DeformationAndDerivedPatchingAlgebra §§1.12, 4.4, 4.7 | yes, on `main` | yes: coproduct; Jacobson generic fibre with finite residue fields; valued points detect reduced O-flat quotients | unchanged items |
| §4.2 | LocalGaloisDeformationRings §1.1 | yes, on `main` | yes: the framed ring | unchanged item |
| §4.2 | LocalGaloisDeformationRings §1.26 | yes, changed since `010f360` | yes: reduced, minimal primes `𝔭χ` | hypothesis as in the row for §2.1 |
| §5.1 | DeformationAndDerivedPatchingAlgebra §§4.4, 4.6–4.7 | yes, on `main` | yes: Jacobson generic fibres, components of completed tensors, valued points | unchanged items |
| §5.2 | PadicHodgeTheory §3.6 | yes, on `main` | yes: crystalline ψ lifting detρ̄ with prescribed values on `μ_p∞(F)` | unchanged item |
| §5.2 | ModularityAndLanglandsExtensions §2.1 | yes, on `main` | yes | unchanged item |
| §5.2 | ModularityAndLanglandsExtensions §2.53 | yes, on `main` | yes: regular crystalline lift with determinant ψ, every p and n | unchanged item |
| §5.2 | LocalGaloisDeformationRings §1.1 | yes, on `main` | yes | unchanged item |
| §5.2 | LocalGaloisDeformationRings §1.26 | yes, changed since `010f360` | yes: `R□[1/p]=∏_χ R□,χ[1/p]`, normal domains | hypothesis as in the row for §2.1 |
| §5.2 | AdicSpacesPartIII §R2.14 | yes, on `main` | yes: now cited only for the points of `(Spf R□)^rig` | R01 of the previous review; components are §2.3 of this roadmap |
| §5.2 | CompletedCohomologyAndLocalGlobalCompatibility §5.2a | yes, on `main` | yes: benign points and tangent spanning | unchanged item |
| §5.2 | CompletedCohomologyAndLocalGlobalCompatibility §5.15 | yes, added by this pull request; route changed since `010f360` | yes: closure of regular crystalline points is a union of components, every p | statement unchanged; ρ̄ with absolutely irreducible Jordan–Hölder factors |
| §5.2 | CompletedCohomologyAndLocalGlobalCompatibility §5.2 | yes, on `main` | yes: faithful type rings, for the patched route | unchanged item |
| §5.2 | DeformationAndDerivedPatchingAlgebra §4.4 | yes, on `main` | yes: `A[1/p]` Jacobson with finite residue fields | unchanged item |
| §5.2 | LocalGaloisDeformationRings §3.4 | yes, on `main` | yes: crystalline quotients of fixed Hodge type | unchanged item |
| §5.3 | SmoothRepresentationsOfLocalGroups §§SR.3.1–SR.3.2, SR.5.2 | yes, at this head | yes: Bernstein components and the classical correspondence | unchanged item |
| §5.3 | CompletedCohomologyAndLocalGlobalCompatibility §5.10 | yes, on `main` | yes: reduced O-flat quotient, inertial type through `r_p(π)`, N=0 clause | setting of its §5.1, so p∤2d |
| §5.4 | SmoothRepresentationsOfLocalGroups §§SR.3.1–SR.3.2, SR.5.2 | yes, at this head | yes: maximal distinguished cuspidal types (§SR.5.2) | unchanged item |
| §5.4 | EndoscopicTransferAndUnitaryTraceComparison §§10.21, 10.30 | yes, on `main` | yes: supercuspidals ↔ irreducible Weil representations; equality with the classical correspondence | unchanged item |
| §5.4 | CompletedCohomologyAndLocalGlobalCompatibility §5.10 | yes, on `main` | yes: as for §5.3 | unchanged item |
| §6.1 | LocalGaloisDeformationRings §3.4 | yes, on `main` | yes: the crystalline quotient that §5.12 is stated on | unchanged item |
| §6.1 | CompletedCohomologyAndLocalGlobalCompatibility §5.12 | yes, on `main` | yes: benign points in every admissible open of the framed crystalline fibre, every p | unchanged item |
| §6.1 | AdicSpacesPartIII §R2.14 | yes, on `main` | yes: points of the crystalline generic fibre | unchanged item |
| §6.1 | CompletedCohomologyAndLocalGlobalCompatibility §§5.2, 5.2a | yes, on `main` | yes: patched route | unchanged items |
| §6.2 | SmoothRepresentationsOfLocalGroups §§SR.3.1–SR.3.2, SR.5.2 | yes, at this head | yes: Bernstein theory and the classical correspondence | unchanged item |
| §6.2 | CompletedCohomologyAndLocalGlobalCompatibility §5.2 | yes, on `main` | yes: type-specialised modules and faithful quotients | unchanged item |
| §6.2 | SmoothRepresentationsOfLocalGroups §SR.5.4 | yes, added by this pull request; reworded since `010f360` | yes: condition on the parameter of π, arithmetic normalization; "From §SR.5.4" agrees | C01 |
| §6.3 | CompletedCohomologyAndLocalGlobalCompatibility §5.2 | yes, on `main` | yes: reduced O-torsion-free faithful type ring | unchanged item |
| §6.3 | SmoothRepresentationsOfLocalGroups §SR.5.4 | yes, reworded since `010f360` | yes: as for §6.2 | C01 |
| §6.5 | SmoothRepresentationsOfLocalGroups §§SR.3.1–SR.3.2, SR.5.2 | yes, at this head | yes: maximal distinguished cuspidal types | unchanged item |
| §6.5 | CompletedCohomologyAndLocalGlobalCompatibility §5.10 | yes, on `main` | yes: as for §5.3 | unchanged item |

- Source locators read in the cached texts this round: 12 (CON §2.3 and Theorem 2.3.1, p. 500, CON lines 1051–1061; CON Theorem 2.1.3, p. 491, lines 694–706; DEJ Lemma 7.1.9, p. 78; Proposition 7.2.4 with proof, p. 84, DEJ lines 2756–2772; Theorem 7.4.1, p. 90; DPS Lemma 7.3 proof, p. 41; Corollary 7.7, p. 42; paragraph before Corollary 7.8, p. 43; CEGGPS §4.22, p. 67; before Corollary 4.26, p. 70; BIPD p. 1; IYE Definition 5.8, §2.1 and the proof of Proposition 5.10). All match.
- Cross-roadmap citations resolved: 85 rows above, one for each supplier citation of a `*Needs:*` line of a section the change touches; each cited section opened at this head (the folders this pull request changes) or on `main` (the others).
- Duplication: Conrad's formal-scheme comparison was searched for in AdicSpacesPartII, PartIII, PartV, RigidAnalyticGeometry and the open heads; AdicSpacesPartV cites Theorem 2.3.1 only for a connected-complement argument (§1.8) and AdicSpacesPartII for analytification; no owner, so §2.3 is the only statement.
- Record: against the merge base, no heading or layer removed or retitled; headings added: §2.3, §3.6, "From TauCetiRoadmap.AdicSpacesPartV"; no Lean declaration added or removed.
- Automatic checks: all passed. Dependency check output: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CompletedCohomologyAndLocalGlobalCompatibilityPartII/Suggested.lean` (unchanged, no declaration): exit 0, no messages.
- Pull request text against this head: "the consumer states them as its §2.3, citing AdicSpacesPartV §§1.1, 1.3–1.4, and its §5.2 cites §2.3 with §R2.14" and "Its line-number locators into source extractions become printed ones" agree with the folder; nothing left unstated.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, HilbertModularVarietiesAndShimuraCurvesPartII, PotentialAutomorphyInfrastructurePartII, and AdicSpacesPartV Layer 1; the component comparison of `(Spf A)^rig` is stated only here (§2.3), which says it belongs in AdicSpacesPartV Layer 1; nothing else shared by the change. The other open pull request changing this folder merges cleanly with this one.

Source independence: changed passages only; 5 passages (the statement, route and two Checks of §2.3, and the contract "From TauCetiRoadmap.AdicSpacesPartV") compared with 2 sources (CON, DEJ), none shared beyond forced formulas and standard names; largest share EP, roughly 55 of 140 locators; the diff adds a section but no layer, so contents not compared again.

Research link: Layers 4–6 state the local faithfulness and density theorems of Böckle–Iyengar–Paškūnas (2023) and Emerton–Paškūnas (2020), and the all-prime crystalline density of Böckle–Iyengar–Paškūnas (2022); §3.6 is the pair of capture families of Emerton–Paškūnas §§3.3–3.4. Rests on the README summary and EP §§2–3.

## Not verifiable

- The tame clause of EP Proposition 3.19 rests on Bushnell–Henniart's paper on the essentially tame correspondence, which is not among the cached texts (see the question above).
- The changed proof routes inside the supplier sections (ModularityAndLanglandsExtensions §2.54, DeformationAndDerivedPatchingAlgebra §4.9, the parent's §5.15) were not re-derived here; each of those folders has its own review.

## Source issues

- none

## For the human reviewers

- none
