# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6778 at 0b69d93)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 482 changed lines since `eb98a10`. The change is 113 existing items given headings (each compared with its text at the merge base: no word of a statement differs), the rewritten `*Needs:*` line of 0.3c, one paragraph break in 8.2a, and the new section 10.4; these were read against the pinned Tau Ceti, the roadmaps on main and the paper 10.4 cites. The three findings of the previous review are repaired: sections 10.5–10.6 have left this roadmap and AffineLieAlgebras is no longer changed. Accepted, with two small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The `*Needs:*` line of 10.4 omits the contragredient of 1.3 and the simple VOAs of 0.2, which its definition uses

"Moderately rational" is defined (line 3361) as simple, self-contragredient, rational and C₂-cofinite. Self-contragredience is a V-module isomorphism `V′ ≅ V`, and the restricted dual `V′` with its contragredient action is constructed in 1.3 (1.3a for the comparison); simplicity is the class 0.2 separates. The line (line 3375) lists §§0.2a, 1.1, 1.2, 1.2a, 4.0 only, so a reader who schedules 10.4 from it has no contragredient module to state the predicate with. Add §§0.2 and 1.3 (and 1.3a if the transport of self-contragredience under an isomorphism is to use its transpose maps).

## C02 — Creutzig–Gannon–Yang, cited in 10.4, has no entry in the References

Section 10.4 (line 3371) cites "Creutzig–Gannon–Yang, arXiv:2611.41450v2, §1" for the term, and the locator is right: the introduction of that paper defines the term exactly as 10.4 reports it. The paper is not in `## References`, where every other cited work has its entry. Add one: T. Creutzig, T. Gannon, J. Yang, *Classification and VOA reconstruction of braided fusion categories of type sl_N*, arXiv:2611.41450v2, §1.

## N01 — 76 of the newly headed sections carry no `*Needs:*` line of their own

Before the change these items were paragraphs of a layer and were covered by the layer's opening `**Needs:**` paragraph; as sections (0.1, 0.2, 0.3, 1.1, 1.2 and 71 more) they can now be cited and scheduled one by one, and each of these states no prerequisites. A line per section, or a sentence in each that it needs nothing beyond the layer's opening paragraph, would make the new headings usable for scheduling.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 10.4 moderately rational (definition) | V=ℂ1 with ω=0; rank-one Heisenberg; lattice VOA of √(2m)ℤ with shifted conformal vector | ℂ1: C₂(V)=0, R_V=ℂ of dimension 1, all four clauses hold. Heisenberg: R_V=ℂ[a], infinite-dimensional, fails. Shifted lattice: negative weights occur, predicate still holds | predicate determines its object; agrees with CGY §1 (`CGY` lines 50–54) | C01 (needs line only) |
| 10.4 strongly rational ⇒ moderately rational | Summary's headline hypotheses against the four clauses | simple, `V′≅V`, complete reducibility of ℕ-gradable modules, `dim V/C₂(V)<∞` are four of the six headline hypotheses; `V_n=0 (n<0)`, `V_0=ℂ1` dropped | true; converse false (shifted lattice above) | none |
| 10.4 regularity | V=ℂ1; Heisenberg | ℂ1: a weak module is a vector space, a sum of copies of ℂ, regular. Heisenberg: `ℂ[x]` with a_(0) acting by x-multiplication not a sum of ordinary modules, not regular | separate predicate, as stated; not identified with rationality | none |
| 0.3c `*Needs:*` line | rank 0; A₁; hyperbolic plane | rank 0: `{x : norm ≤ C}={0}`. A₁: half-norm 1, weight-one piece 1+2=3=dim sl₂. Hyperbolic plane: norm 2ab, infinitely many vectors of norm 0 | positive-definiteness needed; all four declarations exist at the pin under the names given | none |
| 8.2a paragraph break | `**Needs:**` paragraph before and after | before: the remark on Layers 7–9 was the last sentence of the needs paragraph; after: a paragraph of its own | needs paragraph holds prerequisites only | none |
| heading conversions (0.3d, 1.1, 1.2c, 2.2, 2.2a, 3.0a, 4.1, 4.2a, 5.1, 5.1a, 5.3, 5.4a, 9.2b, 10.0c and 99 more) | each removed line against the lines replacing it | 110 hunks: removed line = id + added text, character for character; 1.2c/1.3 and 8.2a/8.2b hunks read by eye, text identical | no statement changed | none |
| layers and ids at the merge base | 11 layer ids at `eb98a10` against the head | 11 kept, 0 retitled, 0 removed; 134 `###` headings, no numbered id twice | record kept | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.3c | AffineLieAlgebras A6.1 | yes | yes | formal vertex algebras and the Borcherds identity; citation unchanged by the diff |
| 0.3c | AffineLieAlgebras A7.1 | yes | yes | free-field prerequisites; citation unchanged by the diff |
| 0.3c | IntegralLattices 0A–0B, 1A, 2A | yes | yes | labels of that roadmap's Tau Ceti rows; `restrictFullIsometry` is its row 0A, `IsPosDef.finite_setOf_norm_le` among 2A–2E |
| 0.2a | AffineLieAlgebras (no section named) | yes | yes | the formal vertex algebra and translation it uses are AffineLieAlgebras A6.1; wording as at the merge base, only the heading is new |
| 0.3a | AffineLieAlgebras A6.1–A6.2 | yes | yes | A6.2 constructs the vacuum vertex algebra `Vκ` with its PBW identification, grading and current fields; citation unchanged by the diff |
| 0.3b | AffineLieAlgebras A6.1 and A7.1 | yes | yes | A7.1 constructs the Heisenberg algebra and its Fock vertex algebra for any symmetric form; citation unchanged by the diff |
| 0.3d | AffineLieAlgebras A6.2 and A7.1 | yes | yes | PBW carrier of `Vκ` (A6.2) and the Fock module `Sym(⊕ H t^(−n))` (A7.1); citation unchanged by the diff |
| 0.3d | QSeriesPartitionsAndMockModularForms §§1.4 and 3.5 | yes | yes | §1.4 the formal product `∏(1−aXʲ)` and its positive tail; §3.5 the partition series as its inverse; citation unchanged by the diff |
| 0.3d | ThetaSeries §§2.4 and 2.7 | yes | yes | §2.4 the rational model of an integral lattice; §2.7 shells, their finiteness and representation numbers; citation unchanged by the diff |
| 0.3e | Rank24LatticeConstructions Layer 6 | yes | yes | the layer constructs the Leech lattice from the Golay code by Construction B; the whole layer is that construction; citation unchanged by the diff |
| 4.3c | FiniteTensorAndExactModuleCategories §0.1 | yes | yes | §0.1 gives the projective generator and the `k`-linear equivalence with finite-dimensional modules over `End(P)`; written `0.1` without a sign, as at the merge base |
| 5.1e | CertifiedModularFunctionComputation §4.2 | yes | yes | §4.2 is the formal-to-analytic coefficient transport; named as the owner of the numerical specialization, not as a prerequisite; sentence unchanged by the diff |
| 5.1i | QSeriesPartitionsAndMockModularForms §§1.6 and 3.5 | yes | yes | §1.6 locally uniform limits of finite products for `|q|<1`; §3.5 `Σ p(n)qⁿ = 1/P(q;q)`; citation unchanged by the diff |
| 5.1i | ThetaSeries §§2.4, 3.1 and 3.3 | yes | yes | §3.1 theta series and their convergence; §3.3 `Θ_L = Σ r_L(2m) q^m` for even `L`; citation unchanged by the diff |
| 5.3d | VectorValuedModularFunctions §§1.1–1.4, 2.1 and 4.1 | yes | yes | all six headings exist (specialization, central compatibility, invariant forms, norm certificates, cusp expansion, congruence kernel); named as comparison targets; unchanged by the diff |
| 5.3d | PrincipalPartsOfVectorValuedModularForms (no section named) | yes | yes | `NativeWeak`, `CentralCompatible`, `Exponent`, `gaugeCoeff`, `ExactPrincipalMap` are named in that roadmap's README and `Suggested.lean`; unchanged by the diff |
| 5.3d | ModularCovariantDifferentialEquations §§1.1–1.3 and 3.6 | yes | yes | transport, slash covariance, coefficient rule and principal parts, weakly holomorphic frames; named as comparison targets; unchanged by the diff |
| 5.3d | QSeriesPartitionsAndMockModularForms §§8.1 and 8.4a | yes | yes | §8.1 the spaces `A_k(Γ,ρ)` with exponential cusp growth; §8.4a Fourier expansion with general parabolic monodromy; written `§§8.1/8.4a`; unchanged by the diff |
| 5.3d | ModularFormsPartII §7.3 | yes | yes | §7.3 defines vector-valued modular forms for `ρ : SL₂(ℤ) → GL_n(ℂ)` with the exponential growth condition; unchanged by the diff |
| 5.3e | VectorValuedModularFunctions §§4.1–4.2 | yes | yes | §4.2 is the finite test with explicit width and names `compare_via_scalar_sturm` with the hypotheses 5.3e lists; unchanged by the diff |
| 10.4 | no other roadmap | n/a | n/a | needs §§0.2 and 1.3 of this roadmap as well (C01) |

- Previous findings: R01 repaired (10.5 is gone; no local-module or extension statement remains here); R02 repaired (the pull request no longer changes AffineLieAlgebras, and the only sections of this roadmap citing it are those on main); R03 repaired (10.6 is gone); C01 repaired (line 380 names the four namespaced declarations and the file); C02 partly (C02 above); C03, C04, N01 lapse with 10.5–10.6.
- Source locators checked against the text: 1 (CGY §1, definition of moderately rational, `CGY` lines 50–54).
- Library declarations opened at the pin: 4 (`TauCeti.IntegralLattice.integralForm` in `Basic.lean`, `IsEven` in `Even.lean`, `IsPosDef.finite_setOf_norm_le` in `PosDef/Finite.lean`, `restrictFullIsometry` in `Restriction.lean`).
- Automatic checks: all passed. Dependency check: `depcheck: 103 roadmaps, 448 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against eb98a10cfc45 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/VertexOperatorAlgebrasAndTensorCategories/Suggested.lean` exits 0 with no message; the file is unchanged, declares nothing (its docstring names each headline as not statable), so there is no signature to compare and no one-tactic probe; 10.4 adds no headline.
- Fingerprints: 14 units recorded `editorial`; each read at the merge base and at the head: 13 differ only by headings, and Layer 0 also by the 0.3c needs line, which names declarations the statement already used; none requires more. The new unit 10.4 has no earlier fingerprint.
- Downstream use: not run as a separate pass (a review of the change); FiniteTypeAVOARealization at this head cites §§0.1, 0.2a, 0.3a, 0.3c, 1.1, 1.2, 1.2b, 1.6, 3.0, 4.0, 4.1, 6.3a, 8.1, 9.2a, 9.2b, 10.1–10.4, all headings at this head.
- Filed text: none found.
- Overlap check: read TensorGroupActionsAndEquivariantization, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; nothing shared (no roadmap on main or open defines moderately rational or regular VOAs; the extension and local-module theory stays with TensorGroupActionsAndEquivariantization). The other open pull request that changes this roadmap merges cleanly with this head.
- Source independence: 1 passage compared with 1 source (changed passages only), none shared beyond the four-term list of hypotheses the mathematics forces; largest share not recounted and contents not compared, since the change adds, removes and reorders no layer.
- Research link: the endpoints are Huang's modular tensor category theorem for strongly rational VOAs and the Huang–Lepowsky–Zhang logarithmic tensor theory; 10.4 is the class of VOAs in which Creutzig–Gannon–Yang (2026 preprint) realise modular fusion categories of sl_N type. Rests on the README's summary and the paper read.
- Scope: mainstream mathematics — the change adds one predicate, a conjunction of the standard notions simple, self-contragredient, rational, C₂-cofinite, which the README's refereed sources (Huang, J. Pure Appl. Algebra 100 (1995), J. Algebra 182 (1996), as its References give them) use; its name is from the arXiv preprint 2611.41450v2, read there, unpublished; no author matches the pull request's.

## Not verifiable

- The locators of the sampled items 0.3d, 1.1, 1.2c, 2.2, 2.2a, 3.0a, 4.1, 4.2a, 5.1, 5.1a, 5.3, 5.4a, 9.2b and 10.0c were not re-read: the change gives each a heading and alters no word of its text. Of the sample, the changed line of 0.3c was checked in full.

## Source issues

- none

## For the human reviewers

- none
