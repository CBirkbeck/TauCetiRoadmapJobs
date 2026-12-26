# Review of CanonicalTensorDeformationsOfLocalSystems (pull request #6771 at 9b6280d)

**Verdict:** accepted

**Summary.** Accepted for human final approval: the previous blocking citation finding is repaired, and the changed normalization agrees with the source. One small correction concerns the consumer named in the opening; there are no format notes or remaining findings. No additional question requires a human decision.

## C01 — The opening attributes a mapping-class-group theorem to a consumer that targets braid semisimplicity

The opening of `TauCetiRoadmap/CanonicalTensorDeformationsOfLocalSystems/README.md`, lines 3–7, attributes both results to “GeometricBraidedFunctorsAndSemisimplicity’s proof”. At the head of pull request #6773, `TauCetiRoadmap/GeometricBraidedFunctorsAndSemisimplicity/README.md`, §4.1 and Scope and ownership, targets braid representations and braid image algebras; it does not target semisimplicity for modular-fusion-category mapping-class representations. This is an attribution error, not a defect in the deformation theorem. Say that this roadmap supplies that consumer’s braid-semisimplicity proof and also the analytic construction used in Godfard’s mapping-class-group result. The previous review’s suggested wording conflated these two roles.

## Previous findings

- R01 — repaired: the needs lines of §§0.1–0.2 now use `SmoothBundlesConnections §§B3.3, B4.1 and B5.2` and `SmoothBundlesConnections §§B2.2, B3.3 and B4.1`; all six references resolve.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.1 finite direct sum | zero bundle; two line connections | Empty sum: rank 0; two lines: connection matrix diag(a,b), rank 2 | Associated representation construction gives the sum | Ownership clarified |
| §1.1 twisted identities | trivial Hermitian line on ℂ | ∂̄*(f dz̄)=−2∂_z f; [Λ,∂̄](f dz)=2i∂_z̄ f=−i∂*(f dz) | Signs agree | Consume ComplexKahlerGeometry §6.1 |
| §2.1 extension objects | rank 1; rank 2, η=aE₁₂, da=0 | Rank 1 triangular η=0; rank 2 η²=0, Dη+η²=0 | Nilpotence distinguishes the category | Condition explicit |
| §2.1 morphisms and uniqueness | identity between two representatives of the same ∇ | D-flat id gives D₁=D₂; ∇−D₁=∇−D₂ gives η₁=η₂ | Actual uniqueness follows from full faithfulness | Domain explicit |
| §2.1 elliptic-curve Check; Lean docstring | a=dz on ℂ/Λ, D=d | da=0, a∧a=0, ∂a=0; η=a≠0 fails rank-one triangularity; normalized η=0 | Check separates equations from normalization | Added negative control |
| Restriction contract | G=S₃, H=G, N=A₃ over ℂ | [H:N]=2≠0; standard representation restricts to itself, dimension 2 | Normality and index match the pin | Index group explicit |
| §4.1 cited transport | trivial line, ∇ₕ=d+h dt, path [0,1] | Tₕ=e^(−h); T₀=1, T₁=e^(−1); continuous, generally not polynomial | Supplier covers parameter dependence | Citation repaired |
| Summary consumer attribution (C01) | braid arities 0,1 on the tensor unit | Multiplicity ℂ; action=id; image algebra ℂ, radical 0 | Braid target present; mapping-class target absent from consumer | Attribution correction |

Untouched statement rows stand as in the previous review of `c2b4caa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SmoothBundlesConnections §B3.3 | yes | yes | General associated connections; direct sum is the block representation specialization |
| 0.1 | SmoothBundlesConnections §B4.1 | yes | yes | Curvature and exterior covariant derivative |
| 0.1 | SmoothBundlesConnections §B5.2 | yes | yes | Flat frames, groupoid monodromy and inverse |
| 0.1 | ComplexKahlerGeometry §4.4 | yes | yes | Componentwise finite-rank assembly and comparisons |
| 0.2 | SmoothBundlesConnections §B2.2 | yes | yes | Hermitian metrics and geometric L² structure |
| 0.2 | SmoothBundlesConnections §B3.3 | yes | yes | Induced connections |
| 0.2 | SmoothBundlesConnections §B4.1 | yes | yes | Bundle-valued covariant differential |
| 0.2 | ComplexKahlerGeometry §5.4 | yes | yes | Bundle Sobolev scales |
| 0.2 | ComplexKahlerGeometry §5.7 | yes | yes | Elliptic estimates and Green operators |
| 0.2 | ComplexKahlerGeometry §5.10 | yes | yes | Compact Dolbeault Hodge theory |
| 0.2 | ComplexKahlerGeometry §6.1 | yes | yes | Scalar and twisted Kähler identities |
| 1.1 | ComplexKahlerGeometry §5.7 | yes | yes | Green operator and formal adjoints |
| 1.1 | ComplexKahlerGeometry §5.10 | yes | yes | Compact Hodge decomposition |
| 1.1 | ComplexKahlerGeometry §6.1 | yes | yes | Twisted identities and adjoints; θ-contractions remain here |
| 4.1 | SmoothBundlesConnections §B5.0 | yes | yes | Fixed-bundle connection parameters, common compact interval and patching |

- Sources: 14 locators reopened: Godfard v2 Definition 3.8, Proposition 3.13, Corollaries 3.14–3.15; Simpson 1992 Lemma 1.1, Theorem 1, §2 higher-order identities, Lemmas 2.1–2.2 and 3.1–3.5, with printed pages 17, 19, 22, 24, 33–36.
- Pin: `Representation.isSemisimpleRepresentation_comp_subtype_of_normal_le`, `TauCeti/RepresentationTheory/Semisimple/Restriction.lean:73`, retains finite dimension, semisimplicity, N normal in G and nonzero [H:N].
- Suppliers: 15 affected cross-roadmap citations resolved; the three citation-only changes in SmoothBundlesConnections preserve their mathematical subjects. The direct-sum ownership sentence follows the prior correction’s offered ownership clarification.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check; no failures set aside. Outside-folder diff is empty after excluding the two owned folders and two declared fingerprint records.
- Dependency rerun: `depcheck: 140 roadmaps, 702 edges, 0 problem(s)`.
- Section rerun: `sections: 0 finding(s) against 8cfa2e6e30aa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Lean: direct elaboration and a separate `#check @ddprime_green_representative` copy pass, with only the admitted-theorem warning; A, AddCommGroup A and Module ℂ A remain. No theorem changed; previous tactic probes stand.
- PR title and description match the added folder, revised citations, normalization and supplier changes; metadata now has `core = true`. Filed text: none found.

Overlap check: reread GeometricBraidedFunctorsAndSemisimplicity, HyperkahlerAndQuaternionKahlerGeometryDictionary and ComplexKahlerGeometry, and searched open heads by object. Twisted Kähler identities belong to ComplexKahlerGeometry §6.1; generic associated connections to SmoothBundlesConnections §B3.3; normalized extensions to this roadmap. No new duplicate target.

Source independence: changed passages only; five passages compared with two sources (Godfard and Simpson 1992), with no copied expression found. The previous largest share remains Simpson 2011, 14 of 34 locators; no layer was added, removed or reordered, so the previous independent-arrangement check stands.

Research link: Layers 1–3 are Simpson's formality of the dg-category of semisimple local systems (1992, §§2–3) and its extension to stacks (2011), in the form Godfard (2026, §3) uses to prove semisimplicity of braid and mapping class group representations of fusion categories; README Summary and Godfard §3.

Scope: mainstream mathematics — headline targets in Godfard, J. reine angew. Math. 2026 (journal reference on its arXiv record), and Simpson, Publ. Math. IHÉS 75 (1992), verified on Numdam; Simpson 2011 read on arXiv, venue as the README gives it. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The previous review’s unread background sources (Corlette 1988 and Raynaud–Gruson, Corollary 5.7.14) were not reopened; no changed statement depends on a new reading of them.
- The removed Simpson 2011 publication assertion was not independently verified; the head now cites its explicit arXiv version.

## Source issues

- none

## For the human reviewers

- none
