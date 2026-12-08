# Review of ArithmeticKTheory (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `7d85c93`. Accepted, with no finding: the declared gap `gap:number-ring-witt-signature` becomes a citation of GeometryOfNumbersAndQuadraticArithmetic §6.12, which this pull request adds, which states every clause the contract asked for (the carrier `ExactW0`, the map through `F` and each real embedding, its laws, a finite kernel and an image of rank r₁), and which lies earlier in the merge order with no cycle; the Calmès et al. locator (Corollary 2.3.16, p. 47, proof p. 48) supports the finite-generation step of §3.5. One small correction and one format note, both on untouched text, do not block; the previous review, written for another pull request's head, had no finding, and its one note concerns a §9.1 this head does not contain. Nothing is left for a human to decide.

## C01 — Untouched text: Layer 3's Dependencies paragraph names neither supplier of the hermitian results of §3.5

In the Dependencies of Layer 3 (README lines 1212–1226), the homotopy-orbit contract of §3.5 appears as StableHomotopyKTheory §§7.1–7.28. GeometryOfNumbersAndQuadraticArithmetic and HermitianKTheoryOfPoincareCategories are not named, although the *Needs:* lines of §3.5 use both (lines 1105 and 1127–1133). The paragraph refers to them only as "the arithmetic Witt and hermitian comparison/fibre-sequence contracts specified above", so a reader of the Dependencies cannot tell which roadmap supplies the Witt signature. A separate pull request could fix this by adding "GeometryOfNumbersAndQuadraticArithmetic §§6.1a, 6.4.2, 6.8a, 6.10a and 6.12; HermitianKTheoryOfPoincareCategories §§4.4, 7.1–7.5 and 8.1–8.2".

## N01 — Untouched text: a section label of another roadmap is set in code font

In "From TauCetiRoadmap.EtaleCohomologyFoundations" (line 4800), `VanishingCycles.etaleTateTwists` is the label of EtaleCohomologyFoundations F.0.3, not a declaration in any Lean file or library. Writing it in plain text, as that roadmap does, would stop a reader from searching for it as a declaration.

## Verified sound

| Statement | Instance | Values computed (left side / right side) | Result |
| --- | --- | --- | --- |
| §3.5: W^s(O_(F,S)) finitely generated of rank r₁, from §6.12 (changed, line 1112) | F=ℚ, S=∅ | W^s(ℤ)=ℤ⟨1⟩, ⟨−1⟩=−⟨1⟩ (Lagrangian ℤ(1,1)); sig onto ℤ / rank r₁=1 | holds; kernel 0 |
| same | F=ℚ, S={2} (dyadic) | ⟨1⟩−⟨2⟩: signature 0, nonzero; ⟨2,2⟩≅⟨1,1⟩ via [[1,1],[1,−1]], det −2 a unit / kernel finite, image ℤ | holds; kernel contains ℤ/2 |
| same | F=ℚ(√5), S=∅ | sig⟨1⟩=(1,1), sig⟨ε⟩=(1,−1), ε=(1+√5)/2 ↦ 1.618, −0.618; det −2 / rank r₁=2 | holds; image index ≤ 2 |
| same, r₁=0 | F=ℚ(i), every finite S | target ℤ⁰=0, kernel = whole group / §6.12: W^s finite; §3.5 Check: kernel is the whole Witt group | consistent |
| same, S infinite (excluded) | F=ℚ, all primes inverted | W(ℚ): ⟨p⟩−⟨1⟩ signature 0, signed discriminants p distinct / infinite kernel | "finite S" needed; present in both texts |
| From GoN paragraph (changed, lines 4920–4926) against §6.12.1 | clause by clause | S finite, nonzero primes; ExactW0 with Hom(−,O), sign +1; F, then ρ_i, then signature / same in §6.12.1 | match |
| same, the laws | clause by clause | additive, kills metabolic, S⊆S′ composite, τ:F→F′ transport, unit line ↦ (1,…,1); finite kernel, rank r₁ / same | all match |
| *Needs:* of §3.5 (changed, line 1127) | GoN at this head | §6.12 heading "Signatures on Witt groups of S-integers"; ExactW0 at 6.4.2; §§6.1a, 6.8a, 6.10a present | all resolve |
| Scope sentence (changed, line 4583) | object search, main and open heads | Witt signature with finite kernel on S-integers: only this README and GoN §6.12 | single owner |
| Locator of the changed paragraph | `hermitian` lines 2217–2239 | Cor. 2.3.16, p. 47: L-groups of number rings f.g.; proof p. 48: W^s(O) finite-by-free of rank r₁ (via MH73 §4 Thm 4.1) | supports §3.5 as written |
| Supply direction | merge order and citations | GoN line 60 < ArithmeticKTheory line 148, both on main; §6.12 added by this pull request; no GoN, QuadraticFormInvariants, GlobalQuadraticForms citation of ArithmeticKTheory | no upward edge, no cycle |
| The citation the change replaces | GoN §6.11 at the merge base | "Integral degree-zero and L-theory comparisons": GW₀(ℤ), cofibre of Lq(ℤ)→Ls(ℤ) / old text asked it for the signature theorem | wrong target, repaired |

- Source locators checked against the text: 1 (`hermitian` lines 2217–2239: Corollary 2.3.16 on printed p. 47, proof on printed p. 48; page markers agree with the printed running heads). All fifteen seeded targets lie in untouched, unaffected text (Layers 2, 3.1–3.2, 4–6 and 8) and were not re-read.
- Previous review: it was written for the head of pull request #3027. It had no finding, and its N01 (the *Needs:* line of §9.1) concerns Layer 9, which this head does not contain. It does not apply here.
- Cross-roadmap citations resolved: GeometryOfNumbersAndQuadraticArithmetic §§6.1a, 6.4.2 (`ExactW0`), 6.8a, 6.10a and 6.12 at this head. No other open pull request defines or drops a GoN §6.12: the heads of #2772, #3027, #4172, #4186, #4628 and #4629 end Layer 6 at §6.11.
- Library declarations opened: none needed, because the change cites no library declaration and `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 48 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. The only note is the bare `import Mathlib` (form). Every changed file lies in this folder or in one of the pull request's own folders; nothing changed outside `TauCetiRoadmap/`.
- Elaboration of `TauCetiRoadmap/ArithmeticKTheory/Suggested.lean` (unchanged): `declaration uses sorry` at lines 67, 73, 98 and 115, and nothing else. I ran `#check @name` on all six declarations in a copy of the file; every binder is kept. The four headline theorems are unchanged, and the merge base and this head both have Layers 1–8, none removed or retitled. The downstream-use check was not run, as it applies to a full review only.
- Board, not the pull request: `design/plan.json` still lists `number-ring-witt-signature` with section "§6.11", but the README no longer declares that gap. The intake may announce a gap that is already closed.

Overlap check: read KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger and ArithmeticKTheoryPartII (closest by vocabulary; the list by results is empty). None of them owns the Witt signature of S-integers. ArithmeticKTheoryPartII cites GoN §§6.5–6.8a and 6.10a–6.11, which the change leaves alone. The object's single owner is GeometryOfNumbersAndQuadraticArithmetic §6.12. The other open pull requests that change this folder do not touch the changed lines.

Source independence: changed passages only. I compared 4 passages (the §3.5 route sentence, the §3.5 *Needs:* line, the scope sentence and the GoN contract paragraph) with 1 source (`hermitian`, Corollary 2.3.16 and its proof) and found no shared wording. The largest share of locators is the K-book's (81 mentions, as on `main`). The arrangement was not compared, because the change adds, removes and reorders no layer.

Research link: The changed text feeds §3.5. That section deduces finite generation of the symmetric and quadratic L-groups and Grothendieck–Witt groups of number rings, following Calmès–Dotto–Harpaz–Hebestreit–Land–Moi–Nardin–Nikolaus–Steimle (2020), Corollaries 2.3.16–2.3.19. Those corollaries rest on Milnor–Husemoller's finite generation of W(O). Within the README they sit beside the finite generation of Quillen (1973) and Borel's rank theorem (1974). This rests on the README overview and on `hermitian` pp. 47–48.

## Not verifiable

- Milnor–Husemoller (1973), §4, Theorem 4.1, which the proof of Corollary 2.3.16 cites for W^s(O), was not read. The README cites Calmès et al., and that citation was checked.

## Source issues

- none

## For the human reviewers

- none
