# Review of CrystallineLocalGlobalCompatibilityCM (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `66d1f26`. The change retargets six citations of AutomorphicGaloisRepresentationsPartII from the layer AG2.6 to its sections. I checked each against the supplier on main: §AG2.6.3 states the polarized Iwahori admissibility that §§4.4a and 4.5 use, with no irreducibility hypothesis, and §AG2.6.26 does carry the rank-dependent irreducibility input that the scope paragraph says it does. I also checked the BLGGT locator that the restated contract rests on, elaborated the Lean file, which is unchanged, and ran the dependency check. Accepted with no finding and two small corrections: one about the pull request's description, and one about untouched text for a separate pull request. Nothing new is left for a human to decide beyond the standing facts listed in the last section.

## C01 — For this folder, the description's sentence on citations claims more than the change does

The description says that citations naming a single section's title or object "now name that section". A reader of this README would therefore expect every such citation of AutomorphicGaloisRepresentationsPartII to give a section id. The change retargets only the AG2.6 citations in the *Needs:*, Dependencies, scope and contract lines (852, 860, 868, 1285, 1643, 1707). Several other citations still name a single section's object or exact title but cite the layer:

- §4.4a, line 839: "AG2.6’s `polarizedCoefficientPrimeAdmissibility`" (that is §AG2.6.3).
- Line 841: AG2.6 is cited for the extremely-regular irreducibility proposition (§AG2.6.6).
- Lines 852, 860, 868 and 1703: "AG2.2 `DiscreteAssembly`" (§AG2.2.4) and "AG2.3, “Arbitrary regular conjugate-self-dual existence”" (the exact title of §AG2.3.1).
- Lines 1277 and 1703: AG2.4 is cited for HLTT existence (§AG2.4.1).

These layer citations still resolve, so nothing breaks. Two repairs would work. One is to retarget them to the ids above. The other is to add a bullet for this folder to the description's list, for example: "CrystallineLocalGlobalCompatibilityCM: its citations of AutomorphicGaloisRepresentationsPartII AG2.6 for `polarizedCoefficientPrimeAdmissibility` and `allCMCrystallineIwahoriAdmissibility` now cite §AG2.6.3 and §AG2.6.26; its other citations of that roadmap stay layer citations."

## C02 — Untouched text: README §4.4a, *Needs:* line 852, cites SR.2 for special representations that SR.2 does not state

The *Needs:* line of §4.4a cites SmoothRepresentationsOfLocalGroups SR.2 for "special blocks and normalized induction". Layer SR.2 of that roadmap on main (its README, lines 1506–1928) covers induction, Jacquet functors and Iwahori invariants. It never mentions a Steinberg, generalized Steinberg or segment representation. Those are elsewhere: the target *steinberg* is in §SR.3.4 (line 2600), which §4.4a also cites, and the generalized Steinberg representations L(Δ) are the target *segment-representations* in §SR.5.2 (line 4044). So a reader who looks in SR.2 for the special representations that §4.4a's local discrete classification uses finds nothing. In a separate pull request, either cite §SR.3.4 and §SR.5.2 for the special representations, or drop "special blocks" from the SR.2 parenthetical.

## Verified sound

Previous findings: the last review of this folder carried no finding, so there was nothing to repair.

| Statement (changed, or cited by the change) | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Supplier §AG2.6.3, used by §4.4a and §4.5 (line 852, 860) | n=1, χ=‖·‖_F at v\|ℓ; n=2, Tate curve split multiplicative at v\|ℓ | n=1: r=ε_ℓ, HT_τ={a_τ}={−1}, crystalline, N=0. n=2: π_v Iwahori-spherical, not spherical; WD has N≠0, so semistable and not crystalline | Supplier states what is used; no irreducibility hypothesis; none |
| Hodge convention, §4.4a against §AG2.6.3 and BLGGT 2.1.1(3) | Rank N=2n, a=λ̃; n=1 and n=2 at λ̃=0 | Supplier {a_{τ,i}+N−i} = §4.4a {λ̃_{τ,i}+2n−i}; n=1: {1,0}; n=2: {3,2,1,0}, the (0,1,2,3) of Layer 4 Examples | Agree; none |
| Contract line 1707 against BLGGT Theorem 2.1.1(3)–(4) | Iwahori, unramified and general π_v at v\|l | (4) Iwahori ⇒ F-ss WD ≅ rec(π_v⊗\|det\|^{(1−n)/2}), semistable; unramified ⇒ crystalline; (3) de Rham with the HT list above | Locator pp.33–34 and hypotheses agree; none |
| Scope line 1643: §AG2.6.26 "retains its rank-dependent irreducibility input" | r=1, r=2, r=4 | §AG2.6.26 needs §AG2.6.23. r=1: unconditional. r=2: needs ERI(2), ERI(3), ERI(4). r=4: ERI(2..8), 7 ranks = the §4.4a Check | True; none |
| Layer 7 Dependencies line 1285 (AG2.6.3) | §7.1 and §7.2 *Needs:* | Both need §4.5, which needs §AG2.6.3; no Layer 7 section cites another AG2.6 section | Transitive edge correct; none |
| Headline `determinant_kernel_reducible_except_tetrahedral` (unchanged) | 2T twisted by an order-3 character over F₇; diag(χ,1), χ of order 2, p=3 | F₇: \|ρ(G)\|=24, det image {1,2,4}, trace condition on all 16 elements with det≠1, ker det = Q₈ (nonabelian, no line), projective images 12 and 4. diag: tr²=0=(1+det)², kernel trivial | Exceptional and ordinary branches both hold; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.4a | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes, main | yes: CM F, de Rham + HT, spherical ⇒ crystalline, Iwahori ⇒ semistable + full F-ss WD | changed id |
| §4.4a | AutomorphicGaloisRepresentationsPartII AG2.2 | yes (`DiscreteAssembly` in §AG2.2.4) | yes | unchanged item; C01 |
| §4.4a | AutomorphicGaloisRepresentationsPartII AG2.3 | yes (§AG2.3.1) | yes | unchanged item; C01 |
| §4.4a | PadicHodgeTheory §§5.3–5.4 | yes | yes: D_pst, WD recipe, normalizations | unchanged item |
| §4.4a | SmoothRepresentationsOfLocalGroups SR.2 | yes | normalized induction yes; special representations no | unchanged item; C02 |
| §4.4a | SmoothRepresentationsOfLocalGroups §SR.3.4 | yes | yes: Iwahori block and subquotient criterion | unchanged item |
| §4.5 | AutomorphicGaloisRepresentationsPartII AG2.2–AG2.3 | yes | yes | unchanged item |
| §4.5 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes, Iwahori branch | changed id |
| §4.5 | SmoothRepresentationsOfLocalGroups SR.2, SR.4 | yes | yes: normalized induction; Satake and spherical parameters | unchanged items |
| Layer 4 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes | changed id |
| Layer 7 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes, through §4.5 | changed id |
| Scope and ownership | AutomorphicGaloisRepresentationsPartII §AG2.6.26 | yes | yes: `allCMCrystallineIwahoriAdmissibility`, conditional on ERI for n≥2 | changed id |
| Exact supplier contracts | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes, under the title quoted | yes | changed id |

- Change: 6 lines of the README, retargeting supplier ids only. No heading, layer, item, Lean declaration or supplier is added or removed (the record kept: 10 layers at the merge base, 10 at the head). No file outside the pull request's own folders changes. The supplier on main is identical to its copy at this head.
- Sources: BLGGT Theorem 2.1.1(3)–(4) read in arXiv:1010.2561v4 (BLGGT line 1524–1542, printed pp.33–34). The seeded sample lies entirely in untouched text that the change does not affect, so it was not re-checked.
- Library: the Lean file is unchanged. `#check @name` on all three declarations matches the README's statement of the finite-group lemma (finite G, K algebraically closed of odd characteristic, det of order >1, the trace-square condition); no binder was lost.
- Elaboration: `lake env lean TauCetiRoadmap/CrystallineLocalGlobalCompatibilityCM/Suggested.lean` gives the single warning `declaration uses sorry` (line 64).
- Automatic checks: every check passed. The one note (a bare `import Mathlib`) is form and never a remark.
- Dependency check: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`, with no UPWARD and no CYCLE line. No supplier was added or dropped.
- Overlap check: read PotentialAutomorphyInfrastructure, PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadratic and EllipticCurveModularityImaginaryQuadraticPartII; nothing shared that the change touches. The change adds no object. The first names this roadmap as a downstream consumer, and the last two consume its §§7.5, 8.7 and 9.1–9.12. The other open revision of this folder merges cleanly with this one. No id is dropped.
- Downstream-use check: not run, since this is a review of the change.
- Source independence: 6 changed passages compared, changed passages only, against 1 source (BLGGT Theorem 2.1.1, for the restated contract of line 1707). The changed text is supplier section ids, and no wording is shared beyond the formula. Largest share CN, 96 of 98 locator paragraphs. Contents not compared, since no layer was added, removed or reordered.
- Research link: Layers 0–7 give Caraiani–Newton's local–global compatibility at p (CN, arXiv:2301.10509v3, Theorem 4.2.15 and Corollary 4.2.16) and Layers 8–9 their potentially Barsotti–Tate lifting theorem (CN Theorem 5.2), which EllipticCurveModularityImaginaryQuadratic uses for elliptic curves over imaginary quadratic fields. This line rests on the README's summary and its scope section.

## Not verifiable

- CN and the other sources of the untouched text were not reopened, since the change does not touch them.

## Source issues

- none

## For the human reviewers

- **Naming.** README line 1 titles this roadmap "potential automorphy over CM fields, Part II". PotentialAutomorphyInfrastructurePartII, on main, is the Part II of PotentialAutomorphyInfrastructure, on polarized lifting.
- **Source status.** 96 of the 98 locator paragraphs cite one arXiv preprint (CN, arXiv:2301.10509v3).
- **Not tested.** The arrangement of the layers against CN's table of contents was not compared this round, because no layer changed.
