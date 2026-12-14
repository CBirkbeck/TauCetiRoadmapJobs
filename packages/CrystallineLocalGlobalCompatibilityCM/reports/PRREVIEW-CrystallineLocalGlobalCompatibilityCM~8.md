# Review of CrystallineLocalGlobalCompatibilityCM (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 66 lines changed since `0c812c7`. In the README the change retargets twelve more citations of AutomorphicGaloisRepresentationsPartII from layers to the sections §AG2.2.4, §AG2.3.1, §AG2.4.1, §AG2.6.3 and §AG2.6.6; I read each section in the supplier on main and each states what the citing passage uses, with the same normalisation of the discrete assembly. The rest of the change is main's progress and status files, brought in by a merge. Accepted with no finding and one small correction, carried from the previous review and not blocking. Nothing new is left for a human to decide beyond the standing facts in the last section.

## C01 — The *Needs:* line of §4.4a cites SR.2 for special representations that SR.2 does not state

The *Needs:* line of §4.4a (line 852, a line this change edits) cites SmoothRepresentationsOfLocalGroups SR.2 for "special blocks and normalized induction". Layer SR.2 of that roadmap (§§SR.2.1–SR.2.3: induction, Jacquet functors, pairings and Iwahori invariants) states normalized induction but no Steinberg, generalized Steinberg or segment representation. The target *steinberg* is in §SR.3.4, which the same line already cites, and the generalized Steinberg representations `L(Δ)` are the target *segment-representations* of §SR.5.2. A reader who opens SR.2 for the special representations that the local discrete classification of §4.4a uses finds none. Cite §SR.3.4 and *segment-representations* (§SR.5.2) for them, or drop "special blocks" from the SR.2 parenthetical.

## Previous findings

- The previous review, of `0c812c7`, carried no finding (no R01).
- Its small correction C01 (layer citations naming one section's object or title) — repaired on the README side: lines 837, 839, 841, 850, 852, 1277 and 1703 now cite §AG2.2.4, §AG2.3.1, §AG2.6.3, §AG2.6.6 and §AG2.4.1; the description's general sentence now holds for this folder.
- Its small correction C02 (SR.2 cited for special representations) — not repaired: line 852 still reads "**SmoothRepresentationsOfLocalGroups:SR.2** (special blocks and normalized induction)". Written again as C01 above.

## Verified sound

| Statement (changed, or cited by the change) | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §4.4a assembly `r_ι(π)=⊕_i⊕_j r_i⊗ε_p^{−n−j}` against §AG2.2.4 | n=1, a₁=1, b₁=2, Π̃₁ trivial; b₁=1, a₁=2n | README: Π₁=\|·\|, r₁=ε, sum `1⊕ε⁻¹`, weights {0,1}={λ̃_i+2n−i} at λ̃=0. Supplier: `R=⊕r_i⊗ε_ℓ^{−n−j}`, WD `rec(BC(Π)_v\|det\|^{−1/2})={1,\|·\|⁻¹}`: same. b₁=1: `r₁ε^{−n}` both | Agree, twist `(a_i+b_i−1)/2` = supplier's `(m_i+n_i−1)/2`; none |
| §4.4a "attach `r_i` … using §AG2.3.1" | Π_i=Π̃_i\|det\|^{k/2}, k=a_i+b_i−1 odd and even; rank one | §AG2.3.1: CM F, regular algebraic conjugate-self-dual cuspidal, any ℓ, ι; essentially polarized forms by algebraic-character twist; Π_i^{c∨}=Π_i\|det\|^{−k}, an algebraic character for every k; n=1 by class field theory | Covers the use; none |
| Line 841: "§AG2.6.6 states the extremely-regular irreducibility proposition as an input, not as a theorem" | n=1, n=2 | §AG2.6.6 defines `ExtremelyRegularIrreducibility n` for n≥2 as a proposition, "a hypothesis of the coefficient-prime targets below, not a target"; rank one needs none | True; none |
| §7.x *Needs:* and contract line 1703: §AG2.4.1 "attached GL representation", "HLTT existence for unpolarized … over CM and totally real fields" | CM and totally real E; polarization absent | §AG2.4.1: E totally real or CM, π regular algebraic cuspidal, no polarization, attached at good places; asserts no de Rham property at p | The citing lines claim existence only; none |
| Remaining layer citations (lines 860, 868, 1285, 1547, 1641, 1709) | each line | AG2.2–AG2.3 and AG2.4 with no single object; line 1709 names four exports, of §§AG2.6.23, AG2.6.25, AG2.6.26 and AG2.7; AG2.5 for bounds of several sections | Layer citations are right there; none |
| Headline `determinant_kernel_reducible_except_tetrahedral` (unchanged; the added progress text says the criterion "is not proved") | grep of the pinned Tau Ceti | The name occurs nowhere at the pin; only the Klein-four half `MonoidHom.not_hasInvariantLine_of_isKleinFour` is in the library | Statement stays in `Suggested.lean`; none |

The rows for untouched statements stand as in the previous review, of `0c812c7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.4a | AutomorphicGaloisRepresentationsPartII §AG2.2.4 | yes, main ("Galois assembly for discrete unitary transfer") | yes: `DiscreteAssembly` rank, good polynomial, continuity, choice | changed id |
| §4.4a | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes, main | yes: existence for regular conjugate-self-dual cuspidal over any CM field | changed id |
| §4.4a | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes, main | yes (as in the previous review) | unchanged |
| §4.4a (route) | AutomorphicGaloisRepresentationsPartII §AG2.6.6 | yes, main | yes: the proposition is a hypothesis, not a target | changed id |
| §4.4a | PadicHodgeTheory §§5.3–5.4 | yes | yes | unchanged |
| §4.4a | SmoothRepresentationsOfLocalGroups SR.2 | yes | normalized induction yes; special representations no | unchanged; C01 |
| §4.4a | SmoothRepresentationsOfLocalGroups §SR.3.4 | yes | yes: Iwahori block, *steinberg* | unchanged |
| §7.7 (*Needs:*, line 1277) | AutomorphicGaloisRepresentationsPartII §AG2.4.1 | yes, main | yes: HLTT existence, CM and totally real, no polarization | changed id |
| §7.7 | PadicHodgeTheory §§3.2–3.6 | yes, main (3.2 filtered spaces and signs through 3.6 labelled flags) | yes: crystalline classification (3.5) and labelled weights | unchanged |
| §7.7 | PotentialAutomorphyInfrastructure §§2.1, 2.3, 2.5 | yes, main (genericity under normal-closure restriction; soluble base change and descent; auxiliary soluble and cyclic extensions) | yes: the three uses the line names | unchanged |
| §7.7 | PotentialModularityAndCompatibleSystems §§2.12–2.16 | yes, main (Frobenius primes, split-prime avoidance, disjointness, local characters, prescribed-completion extensions) | yes: the CM preparation with complete splitting and disjointness | unchanged |
| §7.7 | LocalGaloisDeformationRings §3.13 | yes, main (semistable-ordinary quotients) | yes: it starts from the crystalline fixed-Hodge-type quotient, which its own §3.4 defines | unchanged |
| Exact supplier contracts (line 1703) | AutomorphicGaloisRepresentationsPartII §AG2.4.1, §AG2.2.4, §AG2.3.1 | yes, main | yes; §AG2.3.1 under its quoted title | changed ids |

- Change: 7 README lines, supplier ids only (12 against main with the earlier six). No heading, layer, item, Lean declaration or supplier added or removed; 10 layers at the merge base, 10 at the head. `PROGRESS.md` and `STATUS.md` are main's, by the merge. The supplier's README at this head is identical to main's. Every file the pull request changes lies under `TauCetiRoadmap/`.
- Sources: no locator changed. The changed source line of §4.4a keeps HLTT Proposition 1.2 and Corollary 1.3, p.31, the locator §AG2.2.4 itself gives. The seeded sample lies wholly in untouched text and was not rechecked.
- Cross-roadmap citations resolved: 13 rows above, against main.
- Library: the Lean file is unchanged; `determinant_kernel_reducible_except_tetrahedral` is not in the pinned Tau Ceti.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CrystallineLocalGlobalCompatibilityCM/Suggested.lean` gives one warning, `declaration uses sorry` (line 64).
- Automatic checks: all passed; the note on a bare `import Mathlib` is form and no remark.
- Dependency check: `depcheck: 24 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. No supplier added or dropped.
- Pull request's text: the title and the general sentence on citations describe this folder's change at this head; the folder needs no entry of its own.
- Overlap check: read PotentialAutomorphyInfrastructure, PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadraticPartII; nothing shared. The change adds no object. The other open pull request changing this folder merges cleanly with this one; no id is dropped.
- Source independence: 7 passages compared with 0 sources, changed passages only, none shared (the changed text is section ids of another roadmap); largest share CN, 97 of 98 locator paragraphs; contents not compared, since no layer is added, removed or reordered.
- Research link: Layers 0–7 give Caraiani–Newton's local–global compatibility at p over CM fields (CN, arXiv:2301.10509, Theorem 4.2.15 and Corollary 4.2.16), Layers 8–9 their potentially Barsotti–Tate lifting theorem, used by EllipticCurveModularityImaginaryQuadratic; rests on the README's summary and scope section.

## Not verifiable

- CN, ACC+, HLTT and the other sources of the untouched text were not reopened: the change does not touch what they are cited for.

## Source issues

- none

## For the human reviewers

- **Naming.** README line 1 titles this roadmap "potential automorphy over CM fields, Part II"; PotentialAutomorphyInfrastructurePartII, on main, is the Part II of PotentialAutomorphyInfrastructure.
- **Source status.** 97 of the 98 locator paragraphs cite one arXiv preprint (CN, arXiv:2301.10509).
- **Not tested.** The arrangement of the layers against CN's table of contents was not compared this round, because no layer changed.
