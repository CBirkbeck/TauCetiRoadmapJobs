# Review of CrystallineCohomologyPartII (pull request #6668 at 8768789)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `05dde72`. Checked: the five changed lines (§1.5's *Needs:* line, route step 3, the Layer 1 Dependencies, the ArcTopologyAndDescent and SchemeAndStackFoundations contracts) and the removed AdicCoefficientsAndComparisonsPartII contract, against SchemeAndStackFoundations §4.12a as this pull request adds it and against Stacks Lemma 38.31.1 (081R) and the proof of BS17 Lemma 2.6; §1.6 of the seeded sample, the one sampled target that cites §1.5; the pull request's text; the dependency check and the elaboration. Accepted, with no finding: §4.12a (i) states what step 3 of §1.5 uses, with hypotheses that cover a reduced affine Noetherian base with several components, and the roadmap no longer cites a roadmap later in the order of supply. There is one small correction and one format note, both in untouched text and neither blocking; nothing is left for the human reviewers.

## C01 — Untouched text: §1.6 (line 426) cites "the sentence after Proposition 11.41" of BS17, but the sentence it relies on stands before that proposition

A reader who looks for the support of §1.6's passage from the [1/F] statement to the [1/p] one finds, after Proposition 11.41 on p. 51, only the sentence that introduces derived-geometric notation for its proof. The sentence that relates Theorem 11.40 to the statement with F alone inverted stands between Theorem 11.40 and Proposition 11.41 (BS17 line 2388; the proposition is line 2389, the notation sentence line 2390). "The sentence before Proposition 11.41" would be right. The pull request did not write this locator and does not alter §1.5's statement, so it is for a separate pull request.

## N01 — Untouched text: `K0.toG0_bijective` is in code font in §4.7's *Needs:* line (line 1042), the Layer 4 Dependencies (line 1081) and the SchemeAndStackFoundations contract (line 1884), though no Lean file declares it

SchemeAndStackFoundations §5.7 writes the name in italics as a proposed one, and the pinned Mathlib and Tau Ceti have no declaration of that name, so a reader who searches for it finds nothing. Italics as in the supplier, or the section and its title alone, would say what it is.

## Previous findings

- The previous review, of this same head, raised no finding; there is nothing to repair.
- Its C01 (the BS17 locator of §1.6) stands, in untouched text: C01 above.
- Its N01 (the proposed name in code font) stands, in untouched text: N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.5 step 3: hypotheses of §4.12a (i) | Y = Spec k[x,y]/(xy), X = two axes, U = Y ∖ {0} | Y affine: qcqs; U Noetherian: quasi-compact; X → Y finite: finite type, separated; X_U → U iso; J = (x,y), V(J) ∩ U = ∅ | (i) applies; §4.12 (integral base) would not | none |
| §1.5 step 3: conclusion, same instance | Bl_J Y = A¹ ⊔ A¹ | X ×_Y Y_1 = two lines ⊔ two points over E; strict transform = two lines ≅ Y_1, flat; Z = point, dim 0 < d = 1 | agrees with §1.5's third Check and §4.12a's first | none |
| §1.5 step 3: strict, not total, transform | Y = A², X = Bl_0 A², U = A² ∖ 0 | total transform = diagonal ∪ E × E, fibre P¹ over points of E, not flat; strict transform = diagonal ≅ Y_1, flat | §4.12a's strict transform (closure of X ×_Y (Y_1 ∖ E)) is the one needed | none |
| §1.5 step 3: degenerate case | X → Y flat, U = Y | only admissible J = O_Y; Y_1 = Y, Z = ∅, b = id; X_1 = X proper fppf | step reduces to §1.1 | none |
| §1.5 step 3: X_1 → Y_1 surjective | general | Y_1 ∖ E dense in Y_1 (E Cartier), ≅ Y ∖ V(J) ⊇ U dense; X_U → U surjective; image closed | holds | none |
| §1.5 step 3: U dense for reducible Y | Y with components Y_i | opens Y_i ∖ ∪_{j≠i} Y_j integral, disjoint, union dense; generic flatness gives dense open in each | U dense, quasi-compact | none |
| §1.5 step 3: dim Z < d | Y with an isolated point and a line, d = 1 | U ⊇ isolated point; V(J) ⊂ Y ∖ U contains no component; dim Z ≤ 0 | holds | none |
| contract bullet (line 1883) against Stacks 081R | Stacks line 4250–4255 | both: S qcqs, U quasi-compact open, f finite type and quasi-separated, X_U → U flat lfp; strict transform flat and fp over S′ | match | none |
| §4.12a (i) at U = S | J = O_S | identity blow-up; reads: quasi-compact, quasi-separated, flat lfp ⇒ fp | true | none |
| BS17 proof of Lemma 2.6, p. 5 | BS17 lines 226–234, printed 5 at line 235 | reduced Y; generic flatness and Raynaud–Gruson: proper fppf cover of a blow-up, iso outside Z of smaller dimension | supports step 3 | none |
| §1.6 (seeded; cites §1.5) | BS17 Theorem 11.40, p. 51 (line 2387), standing S (line 2384) | S noetherian F_p-scheme of finite Krull dimension; RΓ(−, WO)[1/p] h-sheaf on Sch^fp_S: as README | statement holds | none |
| §1.6 locator | BS17 lines 2388–2390 | improvement sentence at 2388, before 11.41 (2389); sentence after it (2390) is notation | wrong side of the proposition | C01 |
| Headline theorems (Suggested.lean) | unchanged since `05dde72`; elaborated at this head | five `sorry` warnings (lines 95, 111, 123, 145, 178), nothing else | unaffected | none |
| §4.7 name | pinned Mathlib and Tau Ceti; SchemeAndStackFoundations README | `toG0_bijective` in no Lean source; supplier italicises it (lines 9429, 9442, 9498) | proposed name | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | ArcTopologyAndDescent §1.1, universal descent | yes, on main | yes | citation unchanged |
| 1.5 | ArcTopologyAndDescent §1.3, h-site and abstract blowup squares | yes, on main | yes | citation unchanged |
| 1.5 | ArcTopologyAndDescent §1.6, affine approximation of v-covers | yes, on main | yes | citation unchanged |
| 1.5 | PrismaticCohomology §2.0, finite-presentation refinement | yes, on main | yes | citation unchanged |
| 1.5 | SchemeAndStackFoundations §4.12, `generic_flatness` | yes, at this head (line 7760) | yes: finite type f over integral S has a dense flat locus | applied on the integral open pieces |
| 1.5 | SchemeAndStackFoundations §4.12a (i) | yes, added by this pull request (line 7792) | yes: S qcqs, U quasi-compact, f finite type and quasi-separated, flat lfp over U; strict transform flat and fp | as Stacks 081R |

- Source locators checked against the text: 5 (Stacks 38.31.1 (081R) and 38.30.7 (0815); BS17 Lemma 2.6 with proof, Theorem 11.40, the text around Proposition 11.41). Of the fifteen seeded targets, only §1.6 lies in text the change affects.
- Library declarations opened: none is cited in the changed text; `toG0_bijective` searched in pinned Mathlib and Tau Ceti, absent.
- Cross-roadmap citations resolved: 6 (table). The supplier's consumer line (SchemeAndStackFoundations line 9926) names §1.5's use truthfully. AdicCoefficientsAndComparisonsPartII §0.6 keeps its id at this head and cites §4.12a.
- Dependency check: `depcheck: 38 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. The cited AdicCoefficientsAndComparisonsPartII (place 433 in the order, against 133 for this roadmap) is no longer named anywhere in the folder.
- Automatic checks: all passed; the bare `import Mathlib` is form only. Elaboration: `sorry` the only warning.
- Record: 7 layers at the merge base, none removed, retitled or renumbered. The one heading removed is the contract subsection for AdicCoefficientsAndComparisonsPartII, whose content moved into the SchemeAndStackFoundations contract; no roadmap on main links to its anchor.
- Pull-request text: each sentence about this folder agrees with the head (§1.5 and the contracts cite §4.12a (i); the adic roadmap, later in the order, is dropped as a supplier and the text says so; no Lean file changes). The diff touches the four named folders only.

Overlap check: read CrystallineCohomology, PadicDifferentialEquationsAndRigidCohomology, SchemeAndStackFoundations (and AdicCoefficientsAndComparisonsPartII §0.6); flattening by admissible blow-ups over a qcqs base is owned by SchemeAndStackFoundations §4.12a, generic flatness by its §4.12, both cited here; h-descent of RΓ(−, WO)[1/F] is this roadmap's §1.5 alone. The other open pull request changing this folder (the marking of core roadmaps) merges cleanly with this head.

Source independence: changed passages only; 3 passages compared (route step 3 of §1.5, the §4.12a contract bullet, the ArcTopologyAndDescent contract sentence) with 2 sources (Stacks 081R, BS17 Lemma 2.6), none shared beyond the forced list of hypotheses and an 11-word conclusion; largest share CR12, 102 of 305 source-key mentions; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §§1.5–1.6 are Bhatt–Scholze's h-descent for Witt vector cohomology (BS17, 2015), refining Berthelot–Bloch–Esnault (BBE07, 2005); Layers 5–6 state Chatzistamatiou–Rülling's Witt-rational singularities (CR12, 2011) and Esnault's rational-point theorem (ESN03, 2002), used by Gongyo–Nakamura–Tanaka (GNT19, 2015). Rests on the README's Summary and References.

## Not verifiable

- none

Automatic checks set aside as false positives: the listing of elaborated signatures takes the words "theorem under" in the module docstring for a declaration named `under` and reports an unknown identifier; the file itself elaborates with `sorry` warnings only.

## Source issues

- **Misprint** in BS17 at Lemma 2.6, proof, p. 5: the source says dim Z is at most n − 1 and the restriction has inductive level at most n − 1, with n never introduced; it should be dim Y in place of n, the induction being on dim Y; affects nothing.

## For the human reviewers

- none
