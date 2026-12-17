# Review of CrystallineCohomologyPartII (pull request #6668 at b9f91cb)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the review of `8768789`, so this round reads the pull request's title and description against the head and checks that §1.5's citation of SchemeAndStackFoundations §4.12a still holds after the repairs made to that supplier. Accepted, with no finding: §4.12a (i) is stated as before and still covers §1.5's use, and every sentence of the description agrees with the head. One small correction and one format note are carried from the previous review, both in untouched text and neither blocking; nothing is left for the human reviewers.

## C01 — Untouched text: §1.6 (line 426) cites "the sentence after Proposition 11.41" of BS17, but the sentence it relies on stands before that proposition

A reader who looks for the support of §1.6's passage from the [1/F] statement to the [1/p] one finds, after Proposition 11.41 on p. 51, only the sentence that introduces notation for its proof. The sentence that relates Theorem 11.40 to the statement with F alone inverted stands between Theorem 11.40 and Proposition 11.41 (BS17 line 2388; the proposition is line 2389). "The sentence before Proposition 11.41" would be right. This pull request did not write the locator, so it is for a separate one.

## N01 — Untouched text: `K0.toG0_bijective` is in code font in §4.7's *Needs:* line (line 1042), the Layer 4 Dependencies (line 1081) and the SchemeAndStackFoundations contract (line 1884), though no Lean file declares it

SchemeAndStackFoundations §5.7 writes the name in italics as a proposed one, and the pinned Mathlib and Tau Ceti have no declaration of that name, so a reader who searches for it finds nothing. Italics as in the supplier, or the section and its title alone, would say what it is.

## Previous findings

- The previous review, of `8768789`, raised no finding; there is nothing to repair.
- Its C01 (the BS17 locator of §1.6) stands, in untouched text: C01 above.
- Its N01 (the proposed name in code font) stands, in untouched text: N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.5 step 3 against §4.12a (i) as it is at this head | Y = Spec k[x,y]/(xy), X = two axes, U = Y ∖ {0}, J = (x,y) | Y affine: qcqs; U quasi-compact; X → Y finite; X_U ≅ U; Bl_J Y = A¹ ⊔ A¹; strict transform ≅ Y_1, flat; dim V(J) = 0 < 1 | (i) applies and agrees with §4.12a's first Check; statement of (i) unchanged since `8768789` | none |
| §4.12a route, sentence added since `8768789` (product of centres) | S = A², J_1 = J_2 = (x,y) | Bl_{J_1J_2} = Bl_{(x,y)²} = Bl_{(x,y)}; pullback of J_2 to Bl_{J_1} invertible, second blow-up the identity | consistent with the composite description the route now cites (Stacks 080A) | none |
| §4.12a route: flat strict transform is the pullback | U = S, F flat | J = O_S, E = ∅, quotient by sections supported on ∅ is F itself | consistent (Stacks 080F) | none |

The rows for the other statements stand as in the previous review, of `8768789`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | SchemeAndStackFoundations §4.12, `generic_flatness` | yes, at this head | yes: dense flat locus over an integral base | citation unchanged |
| 1.5 | SchemeAndStackFoundations §4.12a (i) | yes, at this head (heading `4.12a`, added by this pull request) | yes: S qcqs, U quasi-compact open, f finite type and quasi-separated, flat lfp over U; strict transform flat and fp | statement unchanged since `8768789`; only its route gained locators |

- Folder: 0 lines changed since `8768789`; 14 against the merge base (five lines changed, one contract subsection removed), as the previous review read them.
- Changes outside the folder since `8768789`: 15 lines in three READMEs (the route of §4.12a gains Stacks locators 04II, 080A, 080F, 080G, 080I; the route of the adic §1.6; one Scope sentence of EtaleDualityAndPerverseSheavesPartII). None alters a statement this roadmap cites. The supplier's consumer sentence for §1.5 is unchanged and true.
- Pull-request text against the head, 14 claims checked: §4.12 integral-only and its pointer sentence; §4.12a's parts (i), (ii), strict transform, agreement with §4.11, deduction of §4.12, five Checks, locators 0815 and 081R and the five route locators; adic §0.6 keeps id, heading and locators with *Needs:* §4.12a alone; adic §1.6 *Needs:* gains §4.12; this folder cites §4.12a (i) in §1.5, the Layer 1 Dependencies and two contracts and names the adic roadmap nowhere; no Lean file changes; only the four named folders change. All agree. The dropped supplier is stated ("no longer cites the adic roadmap").
- Dependency check: `depcheck: 40 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is form only. Elaboration of `Suggested.lean`: five `sorry` warnings (lines 95, 111, 123, 145, 178), nothing else.
- Record: 7 layers at the merge base, none removed, retitled or renumbered; the one heading removed is the contract subsection for the dropped supplier.
- Seeded sample: no target lies in changed text; §1.6, which cites §1.5, was checked in the previous review (C01).

Overlap check: read CrystallineCohomology, PadicDifferentialEquationsAndRigidCohomology, SchemeAndStackFoundations; flattening by admissible blow-ups over a qcqs base is owned by SchemeAndStackFoundations §4.12a and generic flatness by its §4.12, both cited here; nothing else shared. The other open pull request changing this folder (the marking of core roadmaps) merges cleanly with this head.

Source independence: changed passages only; the folder has no changed passage since `8768789`, so no new passage was compared; the previous comparison stands (3 passages with 2 sources, Stacks 081R and BS17 Lemma 2.6, none shared); largest share CR12, 102 of 305 source-key mentions; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §§1.5–1.6 are Bhatt–Scholze's h-descent for Witt vector cohomology (BS17, 2015), refining Berthelot–Bloch–Esnault (BBE07, 2005); Layers 5–6 state Chatzistamatiou–Rülling's Witt-rational singularities (CR12, 2011) and Esnault's rational-point theorem (ESN03, 2002), used by Gongyo–Nakamura–Tanaka (GNT19, 2015). Rests on the README's Summary and References.

## Not verifiable

- The description's reports of its own tools (the `sections` check, the reader's graph, the section fingerprints) were not rerun; what they describe of the files agrees with the head.

## Source issues

- **Misprint** in BS17 at Lemma 2.6, proof, p. 5: the source says dim Z is at most n − 1 and the restriction has inductive level at most n − 1, with n never introduced; it should be dim Y in place of n, the induction being on dim Y; affects nothing.

## For the human reviewers

- none
