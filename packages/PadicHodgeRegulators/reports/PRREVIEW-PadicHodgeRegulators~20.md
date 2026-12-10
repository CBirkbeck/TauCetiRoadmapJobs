# Review of PadicHodgeRegulators (pull request #4880 at c6b0513)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines of the folder changed since `8ee6911`. The one finding of the previous review is repaired: NoncommutativeAndEquivariantIwasawa no longer names this roadmap (0 occurrences at this head), its §F.6 proves the `H¹_f` annihilator theorem for finite `K/ℚₚ` from its own finite complex and §F.3, and §1.6 here cites that identity and keeps its own `e`/`g` statements. No finding remains; three small corrections and two format notes are carried from the previous review, none blocking. A human still has the unread Kato1993 to weigh.

## C01 — The ownership paragraph still says §§1.0–1.4 and 1.7 own the general-base extension and the agreement with the supplied finite-field maps

In "Scope and ownership" (line 2437), "Sections 1.0–1.4 and 1.7 own the extension to complete discretely valued bases with arbitrary perfect residue field, the cup-product construction of exp*, and agreement with the supplied maps on finite K/ℚₚ" describes the text on `main`. At this head §1.0 begins "Use NoncommutativeAndEquivariantIwasawa §F.6’s general-base fundamental, pullback and crystalline companion sequences", and no section proves an agreement on finite `K` any more. The paragraph would be right as: §F.6 supplies the period boundaries, `H¹_e`, `H¹_f`, the exponential on the general base and the `H¹_f` annihilator identity for finite `K/ℚₚ`; this roadmap owns `H¹_g`, the exact sequences of §1.2, the cup-product definition of exp* (§1.4), the `e`/`g` annihilator identities of §1.6 and the trace compatibilities of §1.7.

## C02 — The subspace `H¹_e` is called blochKatoHe in three bullets and blochKatoE in three others

§§1.1–1.2 (lines 99, 102, 127) use the supplier's name, while §1.3 (lines 155, 157) and line 330 keep blochKatoE, so the logarithm of §1.3 appears to be defined on a different subspace from the range of the exponential of §1.2. Use the supplier's name in all six places.

## C03 — "Let `K` be a p-adic field" in §1.4 uses a term this README does not define and elsewhere uses for finite extensions of ℚₚ

The paragraph "Definition on the general base" (line 176) means the general base of the Conventions; the Conventions never define "p-adic field", and line 580 uses "p-adic fields" for factors of finite étale ℚₚ-algebras. Write "Let K be a general base as above", as §§1.1, 1.2 and 1.7 do.

## N01 — Two *Needs* lines do not list what their sections use

§1.1 keeps "The integral and torsion comparisons with SelmerIwasawaCohomology §4.9" while its *Needs* line (111) omits §4.9; §1.4's adjunction uses finite local Tate duality but its *Needs* line names no local-duality section, and §1.7's projection formula for cup products is not on its line either.

## N02 — The conventions, the ownership paragraph and the supplier contract list PadicPeriodRings §§5.1–5.6 while every *Needs* line cites §§5.1, 5.5–5.6

README lines 25, 2437, 2457; the range is not wrong, only wider than what the layers use.

## Previous findings

- R01 — repaired: §F.6 now reads "For finite `K/ℚ_p`, prove that `H¹_f(K,V)` and `H¹_f(K,V*(1))` are exact annihilators"; §7.15's *Needs* drops this roadmap; §1.6 here: "use the identity … from NoncommutativeAndEquivariantIwasawa §F.6".

The repair introduced no new problem: §F.6's route (its finite complex, the Bloch–Kato duality calculation, the local Tate pairing of §F.3) uses nothing of this roadmap, and §1.6's *Needs* line already lists §F.6. The previous small corrections C01–C03 and format notes N01–N02 are in text that did not change; they are written again above under the same numbers (C01's suggested wording now mentions the annihilator identity).

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| §1.6, cited identity `H¹_f(K,V*(1)) = H¹_f(K,V)^⊥` (§F.6, finite `K/ℚₚ`) | `V=ℚₚ`, `d=[K:ℚₚ]`; both directions | `dim H¹(ℚₚ)=dim H¹(ℚₚ(1))=d+1`; `dim H¹_f(ℚₚ)=1`, `dim H¹_f(ℚₚ(1))=d`; `1+d=d+1`, so each is the full annihilator of the other | Holds; matches §F.6's Checks (`K=ℚₚ`: 1 and 1) |
| §1.6, `H¹_e(K,V*(1)) = H¹_g(K,V)^⊥` | `V=ℚₚ`, then `V=ℚₚ(1)` | `V=ℚₚ`: `H¹_g=1` (§1.5 Check), `H¹_e(ℚₚ(1))=H¹_f=d` since `1−p⁻¹` invertible; `1+d=d+1`. `V=ℚₚ(1)`: `H¹_g=d+1`, `H¹_e(ℚₚ)=0` (`t_V=0`) | Holds |
| §1.6, `H¹_g(K,V*(1)) = H¹_e(K,V)^⊥` | same two | `V=ℚₚ`: `H¹_e=0`, `⊥` is all of `H¹(ℚₚ(1))`, `H¹_g(ℚₚ(1))=d+1`. `V=ℚₚ(1)`: `H¹_e=d`, `⊥` has dimension 1 `=H¹_g(ℚₚ)` | Holds; `e`/`g` not interchangeable with `f` (`0≠1` for `V=ℚₚ`) |
| Previous R01: mutual supply | both READMEs at this head; the merge order | supplier README: 0 mentions of this roadmap (was 2); this README's *Needs* lines 82, 111, 238, 1263 cite §F.6; supplier at line 32, this roadmap at line 357 of the order | One direction only; repaired |

Rows for the untouched statements stand as in the previous review, of `8ee6911`.

- Change since `8ee6911`: 2 lines in the folder (one sentence of §1.6); outside it FieldOfNorms, NeronModelsAndSemistableAbelianVarieties, NoncommutativeAndEquivariantIwasawa, PadicDifferentialEquationsAndRigidCohomology, PhiGammaModulesAndIwasawaCohomology, all the pull request's own.
- Cross-roadmap citations resolved again where a supplier changed: NoncommutativeAndEquivariantIwasawa §§F.3, F.6, F.6.4 (headings present; §F.6 carries the annihilator theorem); PadicDifferentialEquationsAndRigidCohomology §RD.4.40 (3 citations, no heading changed); PhiGammaModulesAndIwasawaCohomology: the only heading changed is §3.6a's title, which this README does not cite.
- Source locators checked against the text: 0. No target of the seeded sample (1.10, 2.3, 2.4, 3.2, 5.7, 6.1, 6.4, 8.1, 8.9, 8.10, 8.13, 9.25, 9.30, 9.32, 9.36) lies in the changed sentence; the README flags no locator as unverified.
- Library declarations opened: none new (no Lean change).
- Record: 10 layers at the merge base, none removed, retitled or added; no heading and no Lean declaration removed.
- Automatic checks at this head: all pass. Elaboration of `TauCetiRoadmap/PadicHodgeRegulators/Suggested.lean`: `sorry` warnings at lines 48, 86, 107 only. No `#check @name` comparison was needed (no Lean change).
- Dependency check output: `depcheck: 34 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Title and description against the head: the second paragraph (single construction of the exponential in §F.6; §1.4's cup-product dual exponential; adjunction over finite extensions of ℚₚ; trace compatibility by the projection formula) agrees with §§1.0, 1.4, 1.7; "local Tate duality … retain their original domains" agrees with §1.6 (finite `K/ℚₚ`); no heading or declaration of this folder is removed, so nothing is left unstated.

Overlap check: read NoncommutativeAndEquivariantIwasawa §§F.6 and 7.15 (head), PhiGammaModulesAndIwasawaCohomology (headings changed since `8ee6911`), PadicHodgeTheory and ColemanIntegration (as in the previous review); the general-base period boundary, exponential and the finite-`K` `H¹_f` annihilator theorem are owned by NoncommutativeAndEquivariantIwasawa §F.6 and cited here; the dual exponential, its adjunction and the `e`/`g` annihilators are owned here and cited by no supplier. Eight other open pull requests conflict with this one in this README (tree-wide revisions); one is rebased on the other before either merges, and the description names no order.

Source independence: changed passages only; 1 passage (the changed sentence of §1.6) compared with 0 sources: it adds only a cross-roadmap citation and the word "Prove", and its source BK1990 is cited by locator alone; largest share LLZ2011 as counted in earlier reviews; no layer added, removed or reordered, contents not compared.

Research link: The Bloch–Kato exponential and Kato's dual exponential (Bloch–Kato 1990; Kato 1993, 2004) feed the K₃ regulator comparison of Huber–Kings 2011 and Besser–de Jeu 2003, used by Garoufalidis–Scholze–Wheeler–Zagier 2024, and the Perrin-Riou regulator of Lei–Loeffler–Zerbes 2011; README summary and sources.

## Not verifiable

- Kato1993 (Lecture Notes in Math. 1553), Chapter II, Proposition 1.2.3, Definition 1.2.4, §§1.2.5–1.2.7, cited by §1.4: paywalled, not in the sources cache.
- Kato2004 §§9.1–9.3, cited by §1.4: not in the sources cache.
- BK1990 (Proposition 3.8, Corollary 3.8.4, cited by the changed §1.6): cited by locator only, as settled.

## Source issues

- none

## For the human reviewers

- Not tested: §1.4 rests on Kato1993, Chapter II, §1.2 (cup-product isomorphism over a perfect residue field); that text is paywalled and was not read, so the general-base claim was checked by computation on `V=ℚₚ`, `ℚₚ(1)` only.
