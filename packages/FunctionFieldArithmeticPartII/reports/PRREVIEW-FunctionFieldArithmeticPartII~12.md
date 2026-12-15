# Review of FunctionFieldArithmeticPartII (pull request #6292 at 996d153)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `c50442c`. The roadmap is accepted. The change is the same as at the head read last time: §10.14 identifies its quadratic idele character with the η_(F′/F) of FunctionFieldArithmetic §4.11 and adds §4.11 to its *Needs:* line. The identification was recomputed at split, inert and branch places of s² = t over 𝔽₃ and on a principal idele, and it holds; §4.11's hypotheses cover the double cover, and FunctionFieldArithmetic is earlier in the merge order. The previous review had no finding; its five small corrections are all still open and are repeated here, one about the change and four about untouched text. There are no format notes, and nothing is left for a human to decide.

## C01 — The FunctionFieldArithmetic supplier contract and Layer 10's Dependencies do not name §4.11, which §10.14 now needs

Someone who checks either list to see what this roadmap takes from FunctionFieldArithmetic will not find that Layer 10's quadratic character now comes from §4.11. The contract under *From TauCetiRoadmap.FunctionFieldArithmetic* (README line 9530) names §2.1, §§0.1, 4.1–4.2 and 4.5, and §§4.5–4.10. Layer 10's Dependencies (line 9444) name §§0.1, 4.1–4.2, 4.5 and 4.8–4.10. Only §10.14's *Needs:* line (line 9120) names §4.11.

Two additions would fix this:
- in the contract's first sentence, a clause such as "and §4.11's quadratic character η_{E/F} of a quadratic étale algebra";
- in the FunctionFieldArithmetic range of Layer 10's Dependencies, "4.11".

The description's Bookkeeping bullet says that Dependencies and supplier contracts name the new sections. These two additions would make that sentence true of this folder as well.

## C02 — Untouched text: §10.17 says η_(F′/F) comes from FunctionFieldArithmetic §0.1, which does not state it

In README line 9168, §10.17 reads "FunctionFieldArithmetic §0.1’s arithmetic reciprocity gives η_(F′/F)". §0.1 fixes degrees, idele degrees and Frobenius conventions; it states no quadratic character of a geometric double cover. That character is stated in FunctionFieldArithmetic §4.11, as §10.14 now says, so two sections of the same layer give the same character two different sources. The sentence could read: "FunctionFieldArithmetic §4.11 gives η_(F′/F), with §0.1's arithmetic normalisation".

## C03 — Untouched text: the *Needs:* line of §3.157 names two Tau Ceti declarations that do not exist at the pin

An implementer who looks up `TauCeti.AlgHom.instGroup` or `TauCeti.AlgHom.convInv_apply` (README line 5941) will find nothing: neither name occurs in the pinned Tau Ceti. The convolution group of algebra maps out of a Hopf algebra exists under these names:
- Tau Ceti `AlgHom.convGroupOfSemiring` and `AlgHom.convInvOfSemiring`, with the pointwise formula `WithConv.algHom_inv_apply` (`TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean`);
- Mathlib `AlgHom.convGroup` (`Mathlib/RingTheory/HopfAlgebra/Convolution.lean`), under its commutativity hypotheses.

Citing these names instead would fix the line.

## C04 — Untouched text: source locators give line numbers of a text extraction that readers do not have

More than 400 locators in the README have the form "[source] line N", most of them for TV17 and YZ19, including "[YZ19] line 7896" at §10.14 (line 9118). Someone holding the published paper cannot resolve a line number. Nearly all of these locators already give the source's own theorem, section or printed page after the line number, for example "A.3.4, p. 525, first paragraph and proof of Proposition A.12" at §10.14, so deleting "line N" fixes them. The few that end at the line number need the theorem, section or printed page instead.

## C05 — Untouched text: five supplier gaps remain in the README as "What … must provide" contracts

The README has five open gaps:
- `gap:coherent-site-universe-lifts` and `gap:invertible-sheaf-universe-lifts` (§2.9);
- `gap:finite-diagonalizable-coarse` (§2.13 and Layer 2's Dependencies);
- `gap:zero-dimensional-dm-residual-gerbes` (§5.23);
- `gap:normal-proper-hyperplane-covers` (§8.0).

Their contracts are at lines 9496–9500, 9514 and 9540. Until they are filled, these inputs have no owner. A separate pull request could state each one as a new section at the end of the supplier layer its contract names, and cite it:
- SchemeAndStackFoundations Layer 1 for the three SchemeAndStackFoundations gaps;
- AlgebraicVectorBundles Layer L0;
- EtaleCohomologyFoundations, at the end of its F.0 run.

A gap that only this roadmap needs could instead be stated here. For the residual-gerbe gap, StackPointsAndResidualGerbes, on main, owns residual gerbes and should be read first, in case it already states the result.

## Verified sound

| statement | instances tried | values computed (this roadmap / supplier or source) | result | change |
|---|---|---|---|---|
| §10.14: η is FunctionFieldArithmetic §4.11's η_(F′/F), F′ = k(X′) | s² = t over 𝔽₃, R = {0, ∞}; x = 1 and x = −1 | §10.14: +1, −1; §4.11 Check (η(ϖ) = 1 ⇔ c a square; squares mod 3 are {1}): +1, −1; YZ19 Prop. A.12: split +1, inert −1 | agree | none |
| §10.14: η on units at x ∈ R | branch point 0, residues −1 and 1, q = 3 | N(a + bs) = a² − tb², residue a²: η₀(−1) = −1, η₀(1) = +1; Legendre symbol mod 3 gives −1, +1 | agree | none |
| §10.14: trivial on principal ideles (via §4.11) | principal idele t, same cover | −t = N(s), so η₀(t) = η₀(−1) = −1; at ∞ likewise −1; t a unit at unramified places, 1; product +1 | agree | none |
| §10.14 second Check (degree-two points) | t² − t − 1 and t² + 1 over 𝔽₃ | values at 0, 1, 2: (2, 2, 1) and (1, 2, 2), so irreducible; N(t) = −1, 1; a ∈ 𝔽₉ˣ square ⇔ a⁴ = N(a) = 1: inert −1, split +1 | Check true | none |
| §4.11 hypotheses against §10.14 | p = 2; R = ∅; constant extension 𝔽₉F/F | p ≠ 2 gives a separable F′/F; X′ geometrically connected makes F′ a field with constants k, excluding 𝔽₉F; R = ∅: unramified everywhere | covered | none |
| normalisation | arithmetic ϖ in §4.11 against π⁻¹ and geometric Frobenius in §10.14 | η is ±1-valued, so η(π) = η(π⁻¹); at x = −1 over 𝔽₃ both give −1 | no sign issue | none |
| FunctionFieldArithmetic contract and Layer 10 Dependencies | README lines 9444 and 9530 | they list §§0.1, 2.1, 4.1–4.2 and 4.5–4.10; §4.11 absent; line 9120 lists it | incomplete | C01 |
| §10.17's source for η | FunctionFieldArithmetic §0.1 | heading "Degrees, idele degrees and Frobenius conventions"; no quadratic character of a geometric extension | wrong pointer | C02 |
| §3.157 *Needs:* names | Tau Ceti and Mathlib at the pins | `convInv_apply`, `instGroup` for convolution: no occurrence; `AlgHom.convGroupOfSemiring`, `WithConv.algHom_inv_apply` in FunctorOfPoints.lean; Mathlib `AlgHom.convGroup` | names absent | C03 |
| `Suggested.lean` (unchanged) | elaboration at the pins | only `declaration uses sorry` at lines 89, 97, 107 | builds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.14 | ClassicalArithmeticCompletion §1.14 | yes, on main ("The degree-n norm-residue symbol of a nonarchimedean local field") | yes: at n = 2 the tame symbol on units is the residue Legendre symbol | not changed by this pull request |
| §10.14 | FunctionFieldArithmetic §0.1 | yes | yes: Frobenius and degree conventions, inverted for geometric Frobenius | — |
| §10.14 | FunctionFieldArithmetic §§2–4 | yes (Layers 2–4) | yes: ideles, local and global Artin maps, norm quotients | the range also takes in §4.11 |
| §10.14 | FunctionFieldArithmetic §4.11 | yes, added to FunctionFieldArithmetic by this pull request ("Hecke characters of a function field", paragraph "The quadratic character") | yes: η_{E/F} = ∏ η_v for a separable quadratic field or F × F, trivial on Fˣ, +1 split and −1 inert; names the field of a double cover | unit character at R comes from ClassFieldTheory §7.2 inside §4.11 and from ClassicalArithmeticCompletion §1.14 |

Downstream use (as in a full review; unchanged by this head): §10.20, the quadratic trace theorem of the README summary, 4 clauses: the double cover X′ → X with reduced branch divisor R → standing hypotheses of §§10.14–10.24; the all-degree root-Picard character sheaf → §§9.10, 10.11, 10.24; the idele description π_x⁻¹ ↔ O_X(x)^♮ → §§6.3, 10.13; η_(F′/F) → FunctionFieldArithmetic §4.11 through §10.14.

Overlap check: read AlgebraicModuliForArithmeticGeometry, NeronModelsAndSemistableAbelianVarietiesPartII and StableReductionPartII; nothing shared with the changed text. The function-field η_{E/F} has one owner, FunctionFieldArithmetic §4.11, which itself points to §10.14 for the root-quotient factorisation without restating it.

Source independence: changed passages only. 1 passage compared (the rewritten first paragraph of §10.14) with 1 source, YZ19 A.3.4 and the proof of Proposition A.12 (YZ19 lines 7880–7916); nothing shared beyond the notation η_{F′/F} and the words split and inert, which the mathematics forces. Largest share TV17, 239 of 441 line-numbered locators. Contents not compared: the change adds, removes and reorders no layer.

Research link: Layer 10's quadratic trace theorem (§10.20), whose character §10.14 identifies, is Proposition A.12 of Yun–Zhang 2019, the geometric class field theory input to their ramified Taylor expansion of L-functions; Layers 1–3 build the infinite root stacks of Talpo–Vistoli 2017. Rests on the README summary and YZ19 A.3.4.

- Previous review (at 17bb72a): no findings; C01–C05 all not repaired (the folder is unchanged since that head).
- Source locators checked against the text: 1, YZ19 A.3.4 and Proposition A.12 (YZ19 lines 7880–7916), as §10.14 states, including F′ = k(X′) and the inverse-uniformizer characterisation.
- Library declarations opened: Tau Ceti `AlgHom.convInvOfSemiring`, `WithConv.algHom_inv_apply`, `AlgHom.convGroupOfSemiring` (`TauCeti/Algebra/AlgebraicGroup/FunctorOfPoints.lean`:108, :119, :129); Mathlib `AlgHom.convGroup` (`Mathlib/RingTheory/HopfAlgebra/Convolution.lean`:169).
- Cross-roadmap citations resolved: 4 on §10.14's *Needs:* line, plus ClassFieldTheory §7.2 (the local components of §4.11, at this head) and this README's FunctionFieldArithmetic contract. Internal §6.1 and §10.9 exist.
- Record: merge-base README and head have the same 10 layers; no heading or Lean declaration removed, added or renamed.
- Dependency check: `depcheck: 27 roadmaps, 122 edges, 0 problem(s)`; the merge order has FunctionFieldArithmetic at 390 and this roadmap at 422.
- Automatic checks: all passed; the bare `import Mathlib` is a note of form only. Elaboration of `TauCetiRoadmap/FunctionFieldArithmeticPartII/Suggested.lean`: three `sorry` warnings and nothing else.
- Pull request text: the sentence on FunctionFieldArithmeticPartII §10.14 under "Citations in other roadmaps" matches the head; the Bookkeeping bullet is the subject of C01. Open pull request #5417 also changes this folder and merges cleanly.

## Not verifiable

- None of the seeded sample (§§1.24, 1.44, 1.57, 1.72, 1.84, 3.1, 3.69, 3.106, 3.132, 3.159, 3.161, 5.11, 5.20, 7.9 and 7.17) lies in the changed or affected passages, so none was read against its source in this review of the change.
- That `TauCeti.AlgHom.instGroup` and `TauCeti.AlgHom.convInv_apply` do not exist rests on a search of the pinned sources, not on a `#check`.

## Source issues

- none

## For the human reviewers

- none
