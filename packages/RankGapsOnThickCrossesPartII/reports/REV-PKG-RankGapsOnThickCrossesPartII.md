<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41415#issuecomment-7915061921 -->
Review (codex) of 9dca843

Verdict: needs_changes

**Source independence:** 14 definition/theorem passages compared with OAI26lib; no copied prose identified in those comparisons. OAI26lib appears in all 39 explicitly labelled Locator paragraphs. The complete wording audit and contents comparison remain incomplete; source independence is not certified.

**Research link:** the README connects the rank-gap and bounded-exponent interfaces to OpenAI's 2026 Tate-conjecture development. OAI26lib BoundedGerbeExponent/UniformBound.lean, boundedExponent and exclusion, explicitly connects the latter to SurfaceTate.Exclusion. This is evidence from the formal-source text and README, not certification of the downstream arithmetic theorem.

**Scope:** in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers the unrefereed OpenAI/math development carrying these interfaces. Their field is algebraic geometry and finite-dimensional linear algebra; the inspected native polynomial bases and linear-algebra declarations provide contact with the pins. Independent certification of every generalised geometric target remains incomplete.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The general inputs assigned to SchemeAndStackFoundations need supplier additions.

   Keeping these general results in the consumer leaves their declared supplier without the promised library statements. In `packages/RankGapsOnThickCrossesPartII/README.md`, §0.11, lines 137–139, assigns the two-lattice sequence to SchemeAndStackFoundations Layer 2, and §0.12, lines 197–199, assigns the monomial-basis extensions to its Layer 0. Nevertheless, the ownership paragraph at lines 2125–2128 claims both here, and both records in `packages/RankGapsOnThickCrossesPartII/additions.json`, lines 2–3, name this roadmap itself as supplier.

   SchemeAndStackFoundations is active on main: `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §0.29, line 2458, treats scheme Frobenius, and §2.7, line 4989, supplies localisation, local-cohomology comparison and flat excision. Those sections do not state these new general results. Thus the exception for a completed or still-open supplier does not apply. Package the new results as additions at the ends of those supplier layers, retain the already cited polynomial bases as imports, and cite the new supplier sections here. No mathematical narrowing or change of route is needed. The line and double-line computations below remain unchanged after this ownership repair.

2. **F02** (P2) The filed completed-local-ring consequence of the monomial basis is missing.

   The package loses a specific geometric input requested in the filed text. The filed text, §8 Needs, board issue 40651, requires the completed local ring at a rational point of a smooth scheme over a perfect field of characteristic p to be free over its R-th-power subring, for R a power of p, with the coordinate monomials as basis. Section 0.12 of `packages/RankGapsOnThickCrossesPartII/README.md`, lines 202–217, states abstract power-series, Laurent-series and truncated-polynomial results, but no identification with the completed local ring. Its route at lines 219–230 also remains entirely in series rings. The separate marked-point argument in §8.3 is specific to the panel and does not carry the filed general smooth-scheme assertion.

   Restore that consequence with its perfectness, smoothness and rational-point hypotheses, as part of the supplier addition in R01, or cite an exact owner that states it. For the smooth affine plane over a perfect field of characteristic 2 at the origin, the completion is k[[u,v]], its square subring is k[[u²,v²]], and the four basis elements are 1,u,v,uv. The repair preserves this filed rank-four instance. There is no recorded mathematical correction justifying deletion of this clause.

3. **F03** (P2) The filed frame compatibility of finite pushforward is missing.

   The cochain push law does not replace the ordinary frame statement that was filed. The filed text, §15 Needs, board issue 40651, specifies the products of a basis of f_*O_X and a frame of M as a frame of f_*M, and requires the projection formula and base change to be the identity on the resulting coordinates. In `packages/RankGapsOnThickCrossesPartII/README.md`, §15.1, lines 1694–1704, the replacement concerns bases in C⁰ and a criterion for sections of a twisted bundle. Its proof, lines 1708–1718, does not state the ordinary local-frame assertion or its base-change compatibility. The supplier contracts do not cite an owner for that additional clause.

   Carry the filed clause as a target or as an exact citation of its owner, retaining the open-set and frame hypotheses. For R=k[t], B=R[u]/(u²) and M=B², the products e₁,ue₁,e₂,ue₂ give an R-basis of rank 4=2·2; after R→R/(t), the same four coordinate columns remain the basis. Tensoring by a framed trivial line leaves the coordinate matrix equal to the 4-by-4 identity. This is the compatibility the filed clause asks to preserve, beyond the cochain criterion.

4. **F04** (P2) The manuscript comparison and downstream assembly have been abridged below the filed specification.

   A reader can no longer recover the comparison statements and the exact downstream connection that were filed. The filed text, §16(a), board issue 40651, states the quantifiers, workspace bound O(R^{2(q+1)}), one-row restriction, rank bounds, and the quantitative thickness and error conditions for the two manuscript results. The paragraph in `packages/RankGapsOnThickCrossesPartII/README.md`, lines 2180–2184, reduces them to descriptions of what the results concern. Its eight comparison bullets at lines 2186–2201 omit several of §16(b)'s distinctions, including the graph twists, reference bundle, catalogue/memory conditions and common-power parameter. The downstream paragraph at lines 2114–2116 and scope exclusion at lines 2175–2176 also omit §16(c)'s assembly through the exclusion class and its named inputs.

   Restore the filed comparison as attributed statements, with the filed mathematical clauses and exact current source declarations, and retain the distinction between the manuscript's assertions and the library's form. This does not ask this roadmap to prove the manuscript's theorems or to own their arithmetic consequences. If a filed numerical assertion is wrong, correct it through an evidenced mathematical finding; omission because it was not carried into the design is not a fidelity repair. This finding concerns the observable omissions, not an independent certification of every omitted manuscript assertion.

**Summary.** Changes are needed for four P2 findings concerning supplier ownership and fidelity to the filed text. The acceptance file elaborates, its detection-law signature retains its hypotheses, and the dependency and section checks pass. There are no small corrections or format notes; the verification below is partial and is not a completed acceptance audit.

## Verified sound

The package files were left unchanged. The topic and `core = true` match the algebraic-geometric subject. There are no sorry-valued definitions or option overrides in `Suggested.lean`. Its only admitted theorem is the detection law, at line 343. Its definitions have actual bodies and express the supplied slots and tests together with the stage, Recovery, vacuum, charge and domination conditions.

Running the prescribed Lean elaboration returned exit 0 with exactly one warning, `declaration uses sorry`. A separate copy with `#check @name` for all 27 named declarations also elaborated. The final type retains `[FiniteDimensional k C]`, the stage argument, both nonempty finite index types, positive density, charge and domination; the detector is chosen before the slots and their index types. The README's five opening headlines are the two-lattice sequence, principal law, detection law, score gap and bounded exponent. The detection law is present; the module docstring names the others and their claimed missing carriers. The completeness of those claimed pin-level absences was not certified in this review.

The one-theorem padding probe did not close the detection law with `simp`, `rfl` or `infer_instance`. This checks the only `sorry` in the file; it is not a claim that every possible one-lemma proof has been excluded.

The requested mechanical checks returned:

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The following are computed witnesses, not a proof of the general statements. Rows marked partial establish only the indicated clause.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.11 two lattices | P¹, S={∞}, E=O and O(−2∞) | O: kernel dimension 1, cokernel 0; O(−2∞): kernel 0, cokernel spanned by u, dimension 1 | agrees with h⁰,h¹=(1,0),(0,1) | R01 concerns ownership only |
| 0.11 nonreduced Check | double line | constant component quotient 0; nilpotent component quotient k((u))/(u⁻¹k[u⁻¹]+k[[u]])=0; kernel dimension 1 | χ=1 | none |
| 0.12 powers | R=2, k[x]/x⁴ over k[x²]/x⁴ | dimensions 4 and 2, relative basis 1,x of rank 2 | 4=2·2 | R01 |
| filed smooth completion | affine plane, p=R=2 | four residue classes of exponent pairs, basis 1,u,v,uv | relative rank 4 | R02 |
| 0.13 factoring | P¹, L=O(1), M=O, a=1 | any ax²+bxy+cy²=x(ax+by)+y(cy) | composite equals original quadratic | none |
| 8.4 meromorphic jets | n=1, trivial bundle on P¹ with marks 0,∞ | t⁻¹ has a pole of order 1; multiplying by local parameter gives 1; a further common denominator preserves the jet | denominator-clearing clause agrees; partial | none |
| 9.2 splitting | unit bundle, one index | A=B=(1), AB=1; horizontal orders 0≥0 | splitting with C=0 | none |
| 10.3 Recovery | q=2, singleton σ, v=0, H=V=H⁺=0, x_i=1 | pair and graph tests both 0; conclusion requires 1∈0 | Recovery fails, as the Check says | none |
| 10.3 empty σ | q=2 | 0 words on each two-position complement; one empty family; conclusion has 0 instances | Recovery holds | none |
| 10.5 dimensions and defects | C=k[ε]/ε², ideal (ε), singleton index, H=k | dim₁(H)=1, dim₂(H)=1; dim₁(C)=1, dim₂(C)=2 | quotient normalisation agrees | none |
| 12.1 adapted basis | k², F₁=k(1,1), P=k(1,0), Q=k(0,1) | dim((P+F₁)∩(Q+F₁))=2; dim((P∩Q)+F₁)=1 | hypothesis fails; three distinct lines cannot be coordinate lines in a two-vector basis | none |
| 12.1–12.4 toy stage | q=2, C=k, no symbols, singleton indices | W dimension 1; six cross, two pair and one full relation dimensions sum to 9; raw=10; padding vacuum/charged=2/1; answers=1; tail=0 | ranks 11/10, score gap 10+1=11 | none |
| 12.3 price count | C=k[ε]/ε², H=k·1 | prices of 1,ε are 2,1; counts at thresholds 1,2 are 2,1; dimensions H+ideal,H are 2,1 | agrees | none |
| 13.1 stage | q=2,A=1, band k[e,t]/(e²,t²) | ideal²=(e²)=0; inflation sends e to c e²=0 | nilpotence and killing clauses hold | none |
| 14.2 row signs | q=2,x=1,J singleton | row sums 1,−1,−1; sign(i)x gives 1,−1,−1 | agrees; partial | none |
| 15.2 Frobenius rank | k=K(s), K perfect, p=2,e=1 | coefficient degree 2; two coordinate digit counts 2 each; rank 8 versus perfect-field rank 4 | the package's ρ₁=8 agrees | none |
| 15.3 trivial level | N=1 | g=1, badness false at x=1; 0<abs(1)=1≤κ for κ≥1 | boundary case agrees; not a proof of bounded exponent | none |
| 15.4 digits | R=2 | residues (0,0),(1,0),(0,1),(1,1) give 1,x,t,xt; each monomial exponent has one residue pair | digit count 4=R²; partial | none |
| filed pushforward frames | B=R[u]/u², M=B² | R-basis e₁,ue₁,e₂,ue₂ has 4 elements; scalar extension preserves the identity coordinate matrix | 4=2·2 | R03 |
| 15.6 size inequality | n=6,m=d=3,R=6⁴⁰ | LHS/R=3·432·6·6²⁰=7776·6²⁰=6²⁵; RHS/R=6⁴⁰ | LHS≤R² | none |
| 15.7 read-out | h=w=1,a=b=0 | weight t⁻¹, horizontal order −1; truncation π₁(t⁻¹)=0 | agrees; low-degree framing restriction remains necessary | none |
| 15.10 scale | n=6,m=d=3,w=6,c=0,R=6⁴⁰ | K=82; R²=6⁸⁰≤6⁸²; 6n²+n³=432≤1296; catalogue bound=1≤6⁸² | displayed size checks hold | none |

**Sources inspected.** OAI26lib was read as text at commit 25d68c0, without building or executing it. Additional files were fetched through the source service using its existing manifest key. The source manifest is unchanged. The following locators were opened; this table distinguishes comparison of a declaration from verification of its whole proof chain.

| seeded target | source declaration opened | result |
|---|---|---|
| 0.13 | CoherentSheaves/BoundEval.lean, regular_eval; BoundFactor.lean, regular_factor_eval and bound_factor | Uniform constants and dual regularity agree after twisting. |
| 8.4 | LaurentJets/Mer.lean and MerAlgebra.lean fetched | Full locator comparison not completed. |
| 9.2 | ThickenedCross/Split.lean, ScalarBounds and Split | Approximation, separation, AB=1 and column/row conditions agree. |
| 10.3 | FrobeniusGraphDetection/Spec.lean, Recovery | Both tests and the common coefficient family agree. |
| 10.5 | same, branchDim, pairDefect, graphDefect, Better | Quotient dimensions, denominators and inequality directions agree. |
| 12.1 | Adapt.lean, Rich; Charged.lean, charged_meet, charged_tail, charged_bound | Charged inequality agrees; complete adapted-basis derivation not certified. |
| 12.3 | Gap.lean, baseline_le | Normalised raw-plus-tail inequality and nonempty index hypotheses agree; intermediate Price/Match proofs not checked. |
| 13.1 | ThickenedCross/Symbols.lean, Symbols | Positive weights below q, orders and independence agree; complete stage construction not checked. |
| 14.2 | UniformRankGap/Master.lean, RowGap and RoundGap | Signs, matching margins, vacuum pushes and eventual rows agree. |
| 15.2 | JetCompression/Frame.lean, Frame and Framed; Spec.lean, HitsCarrier and Compressed | Shared automorphism/catalogue and infinitely many exponents agree; the source uses r·p^{2e}, with the package explicitly generalising this. |
| 15.3 | BoundedGerbeExponent/Exponent.lean, BoundedExponent; UniformBound.lean, boundedExponent | Quantifier order and 2^n bound agree; the source theorem has ExpansionLaw, PushLaw, Coding.Theorem and MasterGap assumptions. |
| 15.4 | DigitBasis.lean, digit_basis | Positive thickness, over-k condition and R² digits agree; the package's extra c_U scaling is not this source's statement. |
| 15.6 | Vault.lean, Fit and good | W-detection of both twists and numerical bound agree. |
| 15.7 | Letters.lean, transMatrix and transMatrix_eq | Affine reading formula agrees; final geometric read-out theorem not checked. |
| 15.10 | UniformBound.lean, room | Source has the same eventual scale inequalities; package gives an explicit sufficient threshold. |

**Pinned declarations opened.** `TauCeti/RingTheory/MvPolynomial/Expand.lean`, lines 256–263, defines `TauCeti.MvPolynomial.basisExpand` over the scalar structure induced by expansion; `TauCeti/RingTheory/Polynomial/ExpandBasis.lean`, lines 89–99, defines `TauCeti.Polynomial.expandBasis` for positive exponent. These support the polynomial imports in §0.12. `Mathlib/Combinatorics/Hall/Basic.lean`, lines 116–119, gives the finite-union cardinality criterion and an injective selection. `Mathlib/RingTheory/LocalRing/Module.lean`, line 300, supplies freeness under finite generation and flatness over a local ring. `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`, lines 53–55, gives the dimension identity with both subspaces finite-dimensional. No claim is made here that every cited pinned declaration was opened.

**Supplier comparisons completed.** The table records the substantive comparisons performed, not every citation in the package.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11 | SchemeAndStackFoundations §2.7 | main, README line 4989 | yes | localisation, module comparison and flat excision; new sequence belongs there, R01 |
| 8.5 | SchemeAndStackFoundations §2.6 | main, README lines 4948–4950 | yes | Serre vanishing for coherent K on proper D_n over the Noetherian base k, with ample H, gives H¹(D_n, K(2m′)) = 0 for sufficiently large m′, as used in clause (iii) |
| 9.3 | SchemeAndStackFoundations §2.6 | main, README lines 4951–4959 | yes | proper coherent cohomology is finite over k; proper fibre-dimension vanishing with dimension 1 gives H^i(D_n, V(E)) = 0 for i > 1, as used in clause (i) |
| 15.2 | SchemeAndStackFoundations §0.29 | main, README line 2458 | partially checked | absolute/relative Frobenius and their factorisation read |
| 10.1, 11.2, 12.4, 14.2 | RankTestsAndBlockApproximation §8.1 | PR 7661, README line 716 | yes | slots, tensor output, rank and score |
| 15.6, 15.7, 15.8 | RankTestsAndBlockApproximation §8.2 | PR 7661, README line 729 | yes | goodness, affine reading, working-detector gap with strict abs(x)<2^n |
| 15.3 | RankTestsAndBlockApproximation §8.7 | PR 7661, README line 858 | yes | arbitrary n₀, one later n, recipe exclusion over algebraic closure |
| 15.3 | PlanarPricesInPositiveCharacteristic §6.4 | PR 7654, README line 570 | yes | clause (c), Euclidean-wire price system over every field |

Overlap check: read the scope of RankTestsAndBlockApproximation, PlanarPricesInPositiveCharacteristic, PressureLawsAndTaggedPackets and ArithmeticTensorPricesPartII; slots, detector tests and vaults are owned by RankTestsAndBlockApproximation; the planar price input is owned by PlanarPricesInPositiveCharacteristic; arithmetic tensor-price foundations belong to ArithmeticTensorPricesPartII; no shared object was identified with PressureLawsAndTaggedPackets. R01 concerns the separate active supplier SchemeAndStackFoundations. The supplied closest-roadmap lists had no main-only or result-heading entries.

Downstream use: detection law, 6 clauses: stage → 10.1; slots/tests/scores → RankTestsAndBlockApproximation §8.1; vacuum and density → 10.4; charged family → 10.4; domination → 10.5; uniform test and score inequality → 12.4 and `detection_law`.

Downstream use: bounded exponent, 5 clauses: admissible compressed family → 15.2; uniform κ → 15.3; score gap → 14.3; exclusion scale → RankTestsAndBlockApproximation §8.7(b); unconditional planar input → PlanarPricesInPositiveCharacteristic §6.4(c). This traces the stated interfaces; the full geometric supplier chain remains unchecked.

Filed text: 3 sections compared in detail (§8 Needs, §15 Needs, §16); departures: R02, R03, R04. This is not a claim that the other filed sections have passed fidelity review.

## Not verifiable

The full every-statement adversarial pass, every-citation supplier table, exhaustive duplication audit, all 15 complete source-locator comparisons and complete filed-text comparison were not completed. The unfinished checks are not source-access failures and must not be interpreted as verified sound. In particular, the pin-level claim that the two-lattice theorem cannot be stated, the complete geometric proof routes and the source's full dependency closure have not been independently certified.

The cached manifest entry for OAI26lib initially supplied only Exponent.lean. Seventeen further modules and Spec.lean were fetched successfully. There is no outstanding request for those texts. The manuscript's complete text and table of contents were not compared in this pass; its numerical comparison claims are not independently certified.

Automatic checks set aside as false positives: the six package-local `Stage` names reported as absent from the pins are declared in `Suggested.lean` and were resolved by the 27-name signature probe. The convention `RankGapsOnThickCrosses §k.n` is an example of citation syntax, not a requested numerical section. The base roadmap has a board design at `packages/RankGapsOnThickCrosses/design/README.md`; it is not reported as nonexistent merely because it is absent from main and the open roadmap index.

Source independence: 14 definition/theorem passages compared with OAI26lib; no copied prose identified in those comparisons. OAI26lib appears in all 39 explicitly labelled Locator paragraphs. The complete wording audit and contents comparison remain incomplete; source independence is not certified.

Research link: the README connects the rank-gap and bounded-exponent interfaces to OpenAI's 2026 Tate-conjecture development. OAI26lib BoundedGerbeExponent/UniformBound.lean, boundedExponent and exclusion, explicitly connects the latter to SurfaceTate.Exclusion. This is evidence from the formal-source text and README, not certification of the downstream arithmetic theorem.

Scope: in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers the unrefereed OpenAI/math development carrying these interfaces. Their field is algebraic geometry and finite-dimensional linear algebra; the inspected native polynomial bases and linear-algebra declarations provide contact with the pins. Independent certification of every generalised geometric target remains incomplete.

## Source issues

- none

## For the human reviewers

- The complete wording and arrangement audit against OAI26lib and OAI26TCD was not completed. The limited comparisons above do not establish source independence for the full package.
- `Suggested.lean` uses the structure of OAI26lib FrobeniusGraphDetection/Spec.lean, including Recovery and the vacuum conditions. Review the formalisation's licence when assessing this adaptation; this report did not independently verify the repository licence.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "9dca843633295a22b174d7b3306f60505f9f58b9", "job": "REV-PKG-RankGapsOnThickCrossesPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
