# Review of CrystallineLocalGlobalCompatibilityCM (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `66d1f26`. The change retargets six citations of AutomorphicGaloisRepresentationsPartII from the layer AG2.6 to the sections §AG2.6.3 and §AG2.6.26. I read both sections in the supplier on main: §AG2.6.3 states the polarized admissibility that §§4.4a and 4.5 use, with no irreducibility hypothesis, and §AG2.6.26 carries the rank-dependent irreducibility input the scope paragraph attributes to it. I also read BLGGT Theorem 2.1.1 at its locator, elaborated the unchanged Lean file and ran the dependency check. Accepted with no finding and two small corrections, neither blocking: one on the pull request's description, one on untouched text for a separate pull request. Nothing new is left for a human to decide beyond the standing facts in the last section.

## C01 — The description's sentence on citations says more than this folder's change does

The description says that citations naming a single section's title or object "now name that section, except where an entry below says otherwise", and it has no entry for this folder. A reader would expect every such citation of AutomorphicGaloisRepresentationsPartII in this README to carry a section id. The change retargets only the AG2.6 citations of the *Needs:*, Dependencies, scope and contract lines (852, 860, 868, 1285, 1643, 1707). These still name one section's object or exact title and cite the layer:

- §4.4a, line 839: "AG2.6’s `polarizedCoefficientPrimeAdmissibility`" (that is §AG2.6.3).
- Line 841: AG2.6 for the extremely-regular irreducibility proposition (§AG2.6.6).
- Lines 837, 850, 852 and 1703: "AG2.2 `DiscreteAssembly`" (§AG2.2.4); lines 852 and 1703: AG2.3 with "arbitrary regular conjugate-self-dual existence" (the title of §AG2.3.1).
- Lines 1277 and 1703: AG2.4 for the attached GL representation (§AG2.4.1, HLTT existence).

All of them resolve, so nothing breaks. Either retarget them to the ids above, or add an entry for this folder to the description's list, for example: "CrystallineLocalGlobalCompatibilityCM: no layer is divided. Its citations of AutomorphicGaloisRepresentationsPartII AG2.6 for `polarizedCoefficientPrimeAdmissibility` and `allCMCrystallineIwahoriAdmissibility` in the *Needs:* paragraphs of §§4.4a and 4.5, the Dependencies of Layers 4 and 7, the scope paragraph and the supplier contract name §AG2.6.3 and §AG2.6.26; its other citations of that roadmap stay layer citations."

## C02 — Untouched text: README §4.4a, *Needs:* line 852, cites SR.2 for special representations that SR.2 does not state

The *Needs:* line of §4.4a cites SmoothRepresentationsOfLocalGroups SR.2 for "special blocks and normalized induction". Layer SR.2 of that roadmap on main (§§SR.2.1–SR.2.3: induction, Jacquet functors, pairings and Iwahori invariants) states normalized induction but no Steinberg, generalized Steinberg or segment representation. The target *steinberg* is in §SR.3.4, which §4.4a also cites, and the generalized Steinberg representations `L(Δ)` are the target *segment-representations* of Layer SR.5. A reader who opens SR.2 for the special representations that the local discrete classification of §4.4a uses finds none. In a separate pull request, cite §SR.3.4 and *segment-representations* for them, or drop "special blocks" from the SR.2 parenthetical.

## Verified sound

Previous findings: the previous review of this folder carried no finding; its two small corrections (C01 and C02 above) stand unchanged, since the folder's text and the description's entries for it are as they were.

| Statement (changed, or cited by the change) | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Supplier §AG2.6.3 as used by §4.4a and §4.5 (lines 852, 860) | n=1 with χ=‖·‖; n=2, Steinberg-type π_v at v\|ℓ | n=1: one weight a_τ, N=0, crystalline. n=2: Iwahori-fixed vector, not spherical, WD has N≠0: semistable, not crystalline | Supplier states both branches with no irreducibility input; none |
| Hodge multiset, §4.4a against §AG2.6.3 and BLGGT 2.1.1(3) | rank 2n, weight λ̃=0, n=1 and n=2 | Supplier `{a_i+N−i}` at N=2n gives `{λ̃_i+2n−i}`: n=1 {1,0}; n=2 {3,2,1,0}. BLGGT: `{a_1+n−1,…,a_n}`, the same list | Agree; none |
| Contract line 1707 against BLGGT Theorem 2.1.1(3)–(4) | Iwahori, unramified, general π_v at v\|l | (3): de Rham with the list above, every π. (4): Iwahori ⇒ F-ss WD ≅ rec(π_v⊗\|det\|^{(1−n)/2}), semistable; unramified ⇒ crystalline. General π_v: not in 2.1.1 | Locator pp.33–34 and hypotheses agree; none |
| Scope line 1643: §AG2.6.26 "retains its rank-dependent irreducibility input" | rank 1, 2, 4 | §AG2.6.26 needs §AG2.6.23, which assumes ERI(m) for 2≤m≤2n when n≥2: rank 1 none; rank 2 → m=2,3,4; rank 4 → m=2..8, seven ranks, as the §4.4a Check says | True; none |
| Layer 7 Dependencies, line 1285 (§AG2.6.3) | *Needs:* lines of Layer 7 | A Layer 7 section needs §4.5, whose *Needs:* has §AG2.6.3; no Layer 7 line names another AG2.6 section | Edge correct; none |
| Headline `determinant_kernel_reducible_except_tetrahedral` (unchanged) | 2T ⊂ SL₂(F̄₇) twisted by χ of order 3; diag(χ,1), χ of order 2, p=3; trivial det image | 2T: outside Q₈ (16 elements) tr σ=±1, so tr²=χ²; (1+χ²)²: χ=ω gives ω², χ=ω² gives ω: equal. ker det=Q₈, no line, image V₄. diag: 0=0, kernel trivial, line exists. Trivial det: Q₈ alone has no line, so `hd` is needed | Both branches occur; char 3 has no order-3 determinant; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.4a | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes, main | yes: CM F, polarized cuspidal; de Rham with labelled weights; spherical ⇒ crystalline; Iwahori ⇒ semistable with full F-ss WD comparison | changed id |
| §4.4a | AutomorphicGaloisRepresentationsPartII AG2.2 | yes (`DiscreteAssembly` in §AG2.2.4) | yes | unchanged item; C01 |
| §4.4a | AutomorphicGaloisRepresentationsPartII AG2.3 | yes (§AG2.3.1) | yes | unchanged item; C01 |
| §4.4a | PadicHodgeTheory §§5.3–5.4 | yes | yes: potentially semistable periods, Fontaine's recipe, normalizations | unchanged item |
| §4.4a | SmoothRepresentationsOfLocalGroups SR.2 | yes | normalized induction yes; special representations no | unchanged item; C02 |
| §4.4a | SmoothRepresentationsOfLocalGroups §SR.3.4 | yes | yes: Iwahori block, Steinberg | unchanged item |
| §4.5 | AutomorphicGaloisRepresentationsPartII AG2.2–AG2.3 | yes | yes | unchanged item |
| §4.5 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes, Iwahori branch | changed id |
| §4.5 | SmoothRepresentationsOfLocalGroups SR.2, SR.4 | yes | yes: normalized induction; Satake and spherical parameters (§§SR.4.1–SR.4.3) | unchanged items |
| Layer 4 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes | changed id |
| Layer 7 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes | yes, through §4.5 | changed id |
| Scope and ownership | AutomorphicGaloisRepresentationsPartII §AG2.6.26 | yes | yes: `allCMCrystallineIwahoriAdmissibility`, conditional through §AG2.6.23 for rank ≥2 | changed id |
| Exact supplier contracts | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes, under the quoted title | yes | changed id |

- Change: 6 README lines, supplier ids only. No heading, layer, item, Lean declaration or supplier added or removed (10 layers at the merge base, 10 at the head). All 87 files the pull request changes are READMEs of its own folders. The supplier's README at this head is identical to main's.
- Sources: 1 locator read against the text, BLGGT Theorem 2.1.1(3)–(4) in arXiv:1010.2561v4 (BLGGT lines 1524–1542; printed pp.33–34, the running head of p.34 falls between items (3) and (4)). The seeded sample (0.1 to 9.10) lies wholly in untouched text the change does not affect and was not rechecked.
- Cross-roadmap citations resolved: 13 (table above), against main.
- Library: the Lean file is unchanged; its 3 declarations carry all binders explicitly (no section variables), and the theorem matches README §9.2.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CrystallineLocalGlobalCompatibilityCM/Suggested.lean` gives one warning, `declaration uses sorry` (line 64).
- Automatic checks: all passed; the note on a bare `import Mathlib` is form and no remark.
- Dependency check: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. No supplier added or dropped.
- Overlap check: read PotentialAutomorphyInfrastructure, PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII; nothing shared. The change adds no object; the first names this roadmap as a consumer, the last two consume it. The other open pull request changing this folder merges cleanly with this one; no id is dropped.
- Downstream-use check: not run (a review of the change).
- Source independence: 6 passages compared with 1 source (BLGGT), changed passages only, none shared (the changed text is section ids); largest share CN, 97 of 98 locator paragraphs; contents not compared, since no layer is added, removed or reordered.
- Research link: Layers 0–7 give Caraiani–Newton's local–global compatibility at p over CM fields (CN, arXiv:2301.10509, Theorem 4.2.15 and Corollary 4.2.16), Layers 8–9 their potentially Barsotti–Tate lifting theorem, used by EllipticCurveModularityImaginaryQuadratic; rests on the README's summary and scope section.

## Not verifiable

- CN and the other sources of the untouched text were not reopened: the change does not touch what they are cited for.

## Source issues

- none

## For the human reviewers

- **Naming.** README line 1 titles this roadmap "potential automorphy over CM fields, Part II"; PotentialAutomorphyInfrastructurePartII, on main, is the Part II of PotentialAutomorphyInfrastructure.
- **Source status.** 97 of the 98 locator paragraphs cite one arXiv preprint (CN, arXiv:2301.10509).
- **Not tested.** The arrangement of the layers against CN's table of contents was not compared this round, because no layer changed.
