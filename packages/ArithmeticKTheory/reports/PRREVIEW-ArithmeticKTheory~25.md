# Review of ArithmeticKTheory (pull request #4811 at 9025d40)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `27d4498`, whose review accepted it, so this round read the pull request's title and description against the head and re-checked the one supplier section the folder's change cites, which did change. Accepted, with no finding: GeometryOfNumbersAndQuadraticArithmetic §6.12.1 still states every clause that §3.5 and the supplier paragraph take from it, and the direction of supply is unchanged. Two small corrections (one on the description, one carried over on untouched text) and one carried format note do not block. Nothing is left for a human to decide.

## C01 — The description says that ArithmeticKTheory §3.5 proves the injectivity of `W^s(R) → W^s(K)`; §3.5 states a different injection and only passes through that step in its route

The description's paragraph on new supplier sections says that GeometryOfNumbersAndQuadraticArithmetic §6.12.2 states the injectivity of `W^s(R) → W^s(K)`, "which its route uses and which two consumers of that roadmap, GeometryOfNumbersAndQuadraticArithmeticPartII §0.2 and ArithmeticKTheory §3.5, also prove". A reader who opens §3.5 to find that statement finds another one: the target there (README lines 1069–1077) is that forgetting a quadratic form to its symmetric form, `W^q(R) → W^s(R)`, is injective, and Scope and ownership (line 4581) names that as the Dedekind Witt injection §3.5 owns. The two differ: over `ℤ` the first map is `ℤ·⟨1⟩ → W(ℚ)` and the second is `ℤ·E₈ → ℤ·⟨1⟩` with image `8ℤ`; in fraction characteristic two the first is still injective and the second is zero (Calmès et al., Remark 2.3.17). What §3.5 shares with §6.12.2 is one step of its route, the sentence "intersect a field Lagrangian with the projective lattice and use saturation over a Dedekind domain", which is the argument of §6.12.2; GeometryOfNumbersAndQuadraticArithmeticPartII §0.2, by contrast, does state the injectivity as a target.

The description would be right as: "… and which GeometryOfNumbersAndQuadraticArithmeticPartII §0.2 also states; the route of ArithmeticKTheory §3.5 for the injectivity of `W^q(R) → W^s(R)` re-derives the same Lagrangian step." Alternatively, §3.5's route and *Needs:* line could cite §6.12.2 for that step, after which the description need only say that §3.5 consumes it.

## C02 — Untouched text: Layer 3's Dependencies paragraph names neither supplier of the hermitian results of §3.5

In the Dependencies of Layer 3 (README lines 1212–1226) the suppliers of §3.5's Witt and hermitian inputs appear only as "the arithmetic Witt and hermitian comparison/fibre-sequence contracts specified above", although the *Needs:* lines of §3.5 (lines 1105 and 1127–1133) use GeometryOfNumbersAndQuadraticArithmetic and HermitianKTheoryOfPoincareCategories by section. A reader of the Dependencies cannot tell which roadmap supplies the Witt signature. Adding "GeometryOfNumbersAndQuadraticArithmetic §§6.1a, 6.4.2, 6.8a, 6.10a and 6.12; HermitianKTheoryOfPoincareCategories §§4.4, 7.1–7.5 and 8.1–8.2" would settle it.

## N01 — Untouched text: a section label of another roadmap is set in code font

In "From TauCetiRoadmap.EtaleCohomologyFoundations" (line 4800), `VanishingCycles.etaleTateTwists` is the label of EtaleCohomologyFoundations F.0.3 (plain text there), not a declaration of any Lean file or library; in code font a reader searches for it as a declaration and finds nothing. Plain text would do.

## Previous findings

- The review of `27d4498` had no finding (no R-numbered remark). Its C01 (Layer 3 Dependencies) and N01 (code font at line 4800) are on text this head leaves unchanged: not repaired, repeated above as C02 and N01.

## Verified sound

| Statement | Instance | Values computed (left side / right side) | Result |
| --- | --- | --- | --- |
| Description: "§3.5 also proves `W^s(R) → W^s(K)` injective" against §3.5's target | R=ℤ | `W^s(ℤ)=ℤ·⟨1⟩ → W(ℚ)`, signature 1 ≠ 0 / §3.5's map `W^q(ℤ)=ℤ·E₈ → W^s(ℤ)`, image 8ℤ | both injective, different maps; C01 |
| same | char K = 2 (`hermitian` lines 2240–2243) | `W^s(R) → W^s(K)` injective / `W^q(R) → W^s(R)` zero | statements not interchangeable; C01 |
| §3.5 route step against supplier §6.12.2 (changed in the supplier since `27d4498`) | (P,B) with P⊗K hyperbolic | Λ∩P saturated, P/(Λ∩P) torsion-free hence projective, rank half, self-orthogonal / same step in §3.5 lines 1072–1074 | same argument; no stated target shared |
| §3.5 finite generation from §6.12 (line 1112) against §6.12.1 at this head | F=ℚ, S=∅ | signature of ⟨1⟩ = 1, ⟨1,−1⟩ metabolic ↦ 0; kernel 0, image ℤ / r₁ = 1 | holds; §6.12.1 statement unchanged since `27d4498` |
| same | F=ℚ(i) | r₁=0, target 0 / §6.12.1: `W^s` finite | consistent |
| Supplier paragraph (lines 4920–4926) against §6.12.1 | clause by clause | finite S; `ExactW0`; F then ρ_i then signature; additive, metabolic ↦ 0, S⊆S′, field transport, unit line ↦ (1,…,1), finite kernel, rank r₁ / all in §6.12.1 | match |
| Locator Corollary 2.3.16 and proof, pp. 47–48 | `hermitian` lines 2217–2239 | statement under page 47, proof under running head 48; proof asserts `W^q(R) → W^s(R)` injective for char K ≠ 2 by the Lagrangian step | supports §3.5 and §6.12.2's source line |
| Supply direction | dependency check at this head | supplier names this roadmap only as a consumer (its Downstream sentence); `depcheck: 36 roadmaps, 172 edges, 0 problem(s)` | no UPWARD, no CYCLE |

Rows for the untouched statements stand as in the previous review, of `27d4498`.

- Folder diff since `27d4498`: empty. The fifteen seeded targets lie in unchanged text and were not re-read.
- Changed outside the folder and relied on here: GeometryOfNumbersAndQuadraticArithmetic §6.12 (step (i) of the route of 6.12.1 now cites a new item 6.12.2; the statement of 6.12.1 is word for word as before). Source locators checked: 1 (`hermitian` lines 2217–2243).
- Cross-roadmap citations resolved at this head: GeometryOfNumbersAndQuadraticArithmetic §§6.4.2, 6.10a, 6.12; GeometryOfNumbersAndQuadraticArithmeticPartII §0.2 (states `Ws(R) → Ws(K)` injective and consumes §3.5's `W^q → W^s` injection).
- The pull request's text: the title and the whole description were read; this folder is named once (the sentence of C01). Its general statements about consumers (a gap declaration becomes a citation of a new section; §6.12 listed for the supplier; no heading, layer or Lean declaration of this folder removed) agree with the head: 23 changed lines against the merge base, 8 layers before and after.
- Automatic checks: all passed; the only note is the bare `import Mathlib` (form, not raised). Elaboration of `TauCetiRoadmap/ArithmeticKTheory/Suggested.lean`: `declaration uses sorry` at lines 67, 73, 98, 115, nothing else. No declaration changed, so the `#check @name` comparison was not rerun.
- Overlaps: no id cited here is dropped or defined only by an open revision; the open pull requests that conflict with #4811 do so in other folders, not in this one.
- Library declarations opened: none; the change cites none.

Overlap check: read KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger, ArithmeticKTheoryPartII (closest by vocabulary; the list by results is empty); nothing shared. The signature theorem's single owner is GeometryOfNumbersAndQuadraticArithmetic §6.12.1; the injection `W^s(R) → W^s(K)` is a target of §6.12.2 and of GeometryOfNumbersAndQuadraticArithmeticPartII §0.2 (that pair belongs to those folders' reviews) and is not a target of this roadmap, whose §3.5 owns `W^q(R) → W^s(R)`.

Source independence: changed passages only; the folder has no changed passage since `27d4498`; 2 passages (the §3.5 injection route, the supplier paragraph) compared again with 1 source (`hermitian`, Corollary 2.3.16 and proof), none shared; largest share of locators the K-book, as on `main`; arrangement not compared, since no layer is added, removed or reordered.

Research link: The changed text feeds §3.5's finite generation of L- and Grothendieck–Witt groups of number rings, after Calmès–Dotto–Harpaz–Hebestreit–Land–Moi–Nardin–Nikolaus–Steimle (2020), Corollaries 2.3.16–2.3.19, beside Quillen's finite generation and Borel's (1974) ranks of K-groups of rings of integers; README overview and `hermitian` pp. 47–48.

## Not verifiable

- Milnor–Husemoller (1973), §4, Theorem 4.1, and Knebusch–Scharlau (1971), Lemma 1.4, which the proof of Corollary 2.3.16 cites: not in the cited sources and not read. The README cites Calmès et al., which was checked.

## Source issues

- none

## For the human reviewers

- none
