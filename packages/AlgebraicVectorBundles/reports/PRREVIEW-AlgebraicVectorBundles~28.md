# Review of AlgebraicVectorBundles (pull request #7915 at d15c48c)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review of an unchanged folder. The title and description correctly identify the addition of §4.3, and the consumer edits do not change its use. There are no small corrections and one carried format note concerning untouched lists; nothing is left for a human to decide.

## N01 — Untouched text: the lists in TauCetiRoadmap/AlgebraicVectorBundles/README.md omit §4.3

Layer 4's Dependencies (lines 787–790), Downstream consumers (lines 792–815), and supplier contracts (headings at lines 952 and 995) omit the new section's inputs and its consumer TwistedBundlesAndHermitianPencilsPartII. This is the previous N01. These lists are unchanged from the merge base; a separate change could add the corresponding entries, leaving this pull request's repair confined to its own text.

## Previous findings

The previous report had no findings (R).

- N01 — not repaired: Layer 4's Dependencies, Downstream consumers and supplier lists remain unchanged; carried above as a nonblocking format note on untouched text.

## Verified sound

| Statement | Instances tried | Left side computed | Right side computed | Result; change |
| --- | --- | --- | --- | --- |
| §4.3(a), spectral cover named in the description | `S = Spec 𝔽₃`, `L = 𝒪`, `P = T² − T` | Quotient has basis `1,T`; evaluation sends `a+bT` to `(a,a+b)`, inverse `(x,y) ↦ x+(y−x)T` | `𝔽₃ × 𝔽₃` has dimension 2; roots in `𝔽₃` are exactly `0,1` | rank and represented points agree; none |

The rows for untouched statements stand as in the previous review, of `f0368bc`.

- Change: 0 lines in this folder since `f0368bc`; pins unchanged. Against the merge base: 63 added README lines, §4.3 only; no removed or retitled layer, no changed Lean declaration or fingerprint. Source locators newly checked: 0; none of the seeded sample lies in changed roadmap text.
- Library declarations opened: Mathlib `AdjoinRoot.powerBasis'` (`Mathlib/RingTheory/AdjoinRoot.lean:748`); Tau Ceti `Polynomial.zeroSchemeIsoAdjoinRoot` (`TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/AffineLine.lean:93`).
- Cross-roadmap references reread: PadicMeasuresIwasawaAlgebras §5.1 supplies graded determinant lines; TwistedBundlesAndHermitianPencilsPartII §1.1 and its supplier contract still consume §§4.1–4.3. Its changed supplier numbers resolve to AlgebraicModuliForArithmeticGeometry §1.11 and SchemeAndStackFoundations §§4.27–4.28; its changed Lean text is a docstring.
- Automatic checks: every worker check passed, including the targeted build, dependency check, section check and supplier-gap check; no false positive set aside.
- Independent check output: `depcheck: 160 roadmaps, 1111 edges, 0 problem(s)`; `sections: 0 finding(s) against c2642d634799 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicVectorBundles/Suggested.lean` succeeded; seven `declaration uses 'sorry'` warnings, no other diagnostics. No statement changed to require a new binder or one-tactic probe.
- PR text: the supplier-additions and Validation paragraphs correctly identify an existing roadmap receiving §4.3 only; the title names the new consumer roadmap. No change outside the four authorized folders. Metadata retains `topic = "math.AG"` and `core = true`.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations and FunctorOfPoints on main; neither owns the added spectral-cover theorem. AlgebraicVectorBundles owns §4.3 and TwistedBundlesAndHermitianPencilsPartII consumes it. The earlier open-folder overlap conclusions stand; this round changes no ownership or citation in this folder.

Source independence: changed passages only; 0 changed roadmap passages, hence 0 source comparisons. No source or layer was added, removed or reordered since `f0368bc`; the earlier wording and arrangement checks stand.

Research link: §4.3(a)–(b) are the spectral covers of Beauville–Narasimhan–Ramanan (1989) over an arbitrary base, on which Hitchin-fibration work rests (Ngô, as used in EndoscopicTransferAndUnitaryTraceComparison §3.8); TwistedBundlesAndHermitianPencilsPartII §1.1 consumes §4.3. Rests on the README and the consumer's text.

Scope: mainstream mathematics — algebraic geometry. §4.3 restates spectral covers and characteristic polynomials of Beauville–Narasimhan–Ramanan, J. reine angew. Math. 398 (1989), 169–179 (venue verified on the MathDoc and IAS repository records; text not opened), over any base. Its local isomorphism criterion follows from Nakayama's lemma. No cited author matches the pull request's author.

## Not verifiable

- Beauville–Narasimhan–Ramanan (1989): venue verification from bibliographic records is carried from the previous review; its text was not opened and §4.3 does not cite it.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
