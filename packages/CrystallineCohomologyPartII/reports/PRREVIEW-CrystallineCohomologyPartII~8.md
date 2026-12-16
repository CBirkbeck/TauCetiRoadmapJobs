# Review of CrystallineCohomologyPartII (pull request #6668 at 8768789)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `05dde72`. Checked: §1.5's new citation of SchemeAndStackFoundations §4.12a (i), against that section and against Stacks Lemma 38.31.1 (081R); the five changed lines (§1.5's *Needs:* line, route step 3, the Layer 1 Dependencies, and the ArcTopologyAndDescent and SchemeAndStackFoundations contracts); the removed AdicCoefficientsAndComparisonsPartII contract; the pull request's text; and §1.6 from the seeded sample, because it cites §1.5. Accepted, with no finding. §4.12a (i) covers what §1.5 uses (a reduced affine Noetherian base, X → Y proper and finitely presented, a dense open U that is automatically quasi-compact), and the citation no longer points later in the merge order. There is one small correction and one format note, both about untouched text and neither blocking; nothing is left for the human reviewers.

## C01 — Untouched text: §1.6 (line 426) cites "the sentence after Proposition 11.41" of BS17, but the sentence it needs comes just before that proposition

On p. 51 of BS17, the sentence saying that Theorem 11.40 can be improved by inverting F alone stands between Theorem 11.40 and Proposition 11.41. The sentence after Proposition 11.41 only introduces the derived-geometry notation of 11.42. So a reader looking for support for route steps 1–2 (deducing the [1/p] statement from the [1/F] one) lands on the wrong sentence. The fix is "the sentence before Proposition 11.41". This pull request did not write the locator and does not change §1.5's statement, so this belongs to a separate pull request.

## N01 — Untouched text: §4.7's *Needs:* line (line 1042), the Layer 4 Dependencies (line 1081) and the SchemeAndStackFoundations contract (line 1884) put `K0.toG0_bijective` in code font, but SchemeAndStackFoundations proposes this name in italics and no Lean file declares it

A reader who searches for it finds no declaration at the pins. It could be written in italics, as SchemeAndStackFoundations writes it in §5.7, or cited by section and title alone.

## Previous findings

- The previous review (of head `7e15d3b`) raised no finding.
- Its C01, the four supplier requests "What SchemeAndStackFoundations must provide", is repaired: neither the merge base nor this head has a "must provide" paragraph or a `gap:` token.
- Its N01, the proposed name in code font, is not repaired and is in untouched text: it is N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.5 step 3: §4.12a (i) applies | Y = Spec k[x,y]/(xy), X = A¹ ⊔ A¹ (the axes), U = Y ∖ {0} | Y affine, so qcqs; U quasi-compact; X → Y finite, separated; X_U → U an isomorphism; J = (x,y), V(J) ∩ U = ∅ | hypotheses of (i) hold | none |
| §1.5 step 3: strict transform and Z, same instance | Bl_J Y ≅ A¹ ⊔ A¹ | X ×_Y Y_1 = two lines ⊔ two points over E; strict transform = the two lines, flat; Z a point, dim 0 < d = 1 | agrees with §1.5's third Check and §4.12a's first | none |
| §1.5 step 3: strict transform, not total transform | Y = A², X = Bl_0 A², U = A² ∖ 0 | X ×_Y Y_1 = diagonal ∪ E×E, fibre P¹ over E points (not flat); strict transform = diagonal ≅ Y_1, flat; dim Z = 0 < 2 | §4.12a's strict transform is what §1.5 needs | none |
| §1.5 step 3: degenerate case | X → Y already flat, U = Y | only U-admissible ideal is J = O_Y; Y_1 = Y, Z = ∅, b = id (has a section); X_1 = X a proper fppf cover | step reduces to §1.1 | none |
| §1.5 step 3: X_1 → Y_1 surjective | first instance | E Cartier, so b⁻¹(U) ≅ U is dense in Y_1; over it X_1 is X_U → U, surjective; image closed (proper) | holds | none |
| §4.12a strict transform agrees with §4.11's | U ⊂ Y ∖ V(J) dense; Y = A² instance | sections supported over E kill E×E and leave the diagonal; equals the closure of the preimage of Y ∖ V(J) | consistent with §4.11 witness Y ∖ V(J) | none |
| SchemeAndStackFoundations contract (line 1883) against Stacks 081R | Stacks, More on Flatness, Lemma 38.31.1 (line 4250) | both: S qcqs, U quasi-compact open, f finite type and quasi-separated, X_U → U flat lfp; conclusion: strict transform flat and fp | match | none |
| U = S boundary of (i) | J = O_S | identity blow-up; (i) reads: quasi-compact + quasi-separated + lfp gives fp | true | none |
| BS17 proof of Lemma 2.6, p. 5 (step 3) | BS17 lines 226–234; printed 5 at line 235 | generic flatness and Raynaud–Gruson: refine X → Y by proper fppf cover of a blow-up, iso outside Z, dim Z < dim Y | supports step 3 | none |
| §1.6 (seeded; cites §1.5) | BS17 Theorem 11.40, p. 51 (line 2387); standing S at line 2384 | S noetherian over F_p, finite Krull dimension; RΓ(−, WO)[1/p] an h-sheaf on Sch^fp_S: matches README | statement holds | none |
| §1.6 locator | BS17 lines 2388–2390 | sentence improving to [1/F] at line 2388, before 11.41; sentence after 11.41 (line 2390) introduces derived notation | off by one sentence | C01 |
| §1.6 BBE07 locators | BBE07 Theorem 2.4 (line 345, printed 9), Proposition 3.2 (line 722, printed 18) | as BS17 attributes Theorem 11.40 to them; hypotheses: proper f, finite-type k-schemes; proper hypercoverings | locators hold | none |
| Headline theorems (Suggested.lean) | file unchanged since `05dde72` | elaborates with five `sorry` warnings and nothing else | unaffected by the change | none |
| §4.7 name (N01) | pinned Mathlib, pinned Tau Ceti, SchemeAndStackFoundations README and Lean | `toG0_bijective` found in no Lean source; the supplier writes it in italics (lines 9429, 9442) | proposed name | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | ArcTopologyAndDescent §1.1, universal descent | yes, on main (line 146) | yes: full Čech totalization; base change, composition, section, cancellation (lines 152–157) | unchanged citation |
| 1.5 | ArcTopologyAndDescent §1.3, h-site and abstract blowup squares | yes, on main (line 169) | yes: finite families whose disjoint union is a v-cover | unchanged citation |
| 1.5 | ArcTopologyAndDescent §1.6, affine approximation of v-covers | yes, on main (line 214) | yes: applies PrismaticCohomology §2.0 on affine opens | unchanged citation |
| 1.5 | PrismaticCohomology §2.0, finite-presentation refinement | yes, on main (line 2075) | yes: finitely presented v-cover refined by quasi-compact open covering after proper finitely presented surjection | unchanged citation |
| 1.5 | SchemeAndStackFoundations §4.12, `generic_flatness` | yes, at this head (line 7760) | yes: f finite type over integral S has a dense flat locus | applied on integral open pieces of reduced Y |
| 1.5 | SchemeAndStackFoundations §4.12a (i) | yes, added by this pull request (line 7792) | yes: Y affine Noetherian, so qcqs; U quasi-compact; X → Y proper fp; strict transform flat, fp | matches Stacks 081R |

- Source locators checked against the text: Stacks Lemma 38.31.1 (081R) and Theorem 38.30.7 (0815), from the More on Flatness chapter, against §4.12a and the contract; BS17 Lemma 2.6 with its proof (p. 5), Theorem 11.40 and the text around Proposition 11.41 (p. 51), and the proof of 11.41 (pp. 53–54); BBE07 Theorem 2.4 (p. 9) and Proposition 3.2 (p. 18). Of the fifteen sampled targets, only §1.6 falls in text the change affects.
- Library declarations opened: none is cited in the changed text. `toG0_bijective` was searched for in pinned Mathlib and Tau Ceti and is absent; `projectiveBundle` exists in Tau Ceti (`AlgebraicGeometry/ProjectiveBundle/Basic.lean`), so N01 does not include it.
- Cross-roadmap citations resolved: 6 (table above). AdicCoefficientsAndComparisonsPartII §0.6 at this head keeps its id and takes both parts from §4.12a, so other roadmaps' citations of §0.6 still resolve.
- Dependency check: `depcheck: 37 roadmaps, 153 edges, 0 problem(s)`. No UPWARD or CYCLE line. The merge base's citation of AdicCoefficientsAndComparisonsPartII (line 431 of the order, against 133 for this roadmap) is gone.
- Automatic checks: all passed. The only note is the bare `import Mathlib`, which is form only.
- Record: the merge base has 7 layers, and none is removed, retitled or renumbered. The one heading removed is the contract subsection "From TauCetiRoadmap.AdicCoefficientsAndComparisonsPartII": no README, on main or at an open head, links to its anchor, and no file of the folder still names that roadmap.
- Pull-request text: every sentence about this folder matches the head (§1.5 and the contracts cite §4.12a (i); the adic roadmap is no longer cited; it comes later in the order; no Lean file changes). The dropped supplier is stated. Nothing outside the four folders changed.

Overlap check: read CrystallineCohomology, PadicDifferentialEquationsAndRigidCohomology and SchemeAndStackFoundations, and AdicCoefficientsAndComparisonsPartII §0.6. Flattening by admissible blow-ups over a qcqs base is owned by SchemeAndStackFoundations §4.12a (cited here; AdicCoefficientsAndComparisonsPartII §0.6 and DirectSummandsAndBigCohenMacaulay reach it through §0.6). Generic flatness is owned by SchemeAndStackFoundations §4.12 (cited). The h-descent of RΓ(−, WO)[1/F] is this roadmap's §1.5 alone; neither crystalline nor rigid roadmap states flattening. The one other open pull request that changes this folder, the marking of core roadmaps, merges cleanly with this head.

Source independence: changed passages only. 3 passages compared (route step 3 of §1.5, the §4.12a contract bullet, the ArcTopologyAndDescent contract sentence) with 2 sources (Stacks 081R, BS17 Lemma 2.6). Nothing shared beyond the forced list of hypotheses and an 11-word conclusion. Largest share: CR12, 102 of 305 source-key mentions. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layer 1 (§§1.5–1.6) is Bhatt–Scholze's h-descent for Witt vector cohomology (BS17), the descent form of Berthelot–Bloch–Esnault's Witt cohomology (BBE07). Layers 5–6 state Chatzistamatiou–Rülling's Witt-rational singularities (CR12, 2011) and Esnault's rational-point theorem (ESN03, 2002), used by Gongyo–Nakamura–Tanaka (GNT19). This rests on the README's Summary and References.

## Not verifiable

- none

Automatic checks set aside as false positives: the listing of elaborated signatures reads the words "theorem under" in the last bullet of the module docstring as a declaration named `under` and reports an unknown identifier for it; the file elaborates cleanly.

## Source issues

- **Misprint** in BS17 at Lemma 2.6, proof, p. 5: the source bounds dim Z by n − 1 and concludes inductive level ≤ n − 1 without ever introducing n; it should read dim Y in place of n, the induction being on dim Y; affects nothing.

## For the human reviewers

- none
