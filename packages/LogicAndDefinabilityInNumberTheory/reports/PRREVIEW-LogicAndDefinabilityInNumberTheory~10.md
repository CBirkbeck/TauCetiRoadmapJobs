# Review of LogicAndDefinabilityInNumberTheory (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `7d85c93`. The new §0.5 was checked against Aschenbrenner–Khélif–Naziazeno–Scanlon §2.3, p. 10, the pinned libraries, its consumer LogicAndDefinabilityInNumberTheoryPartII and the elaboration, and it is accepted with no finding. Its definitions match the source, and its statements (a)–(d) and three Checks are true as computed. Statement (b) holds for every pair of homotopic interpretations, which is stronger than the source's Lemma 2.1, and the proof route given proves it. There is one small correction: the description says each supplier gains a line naming its new consumer, and this README gains none. There is also one format note. Neither blocks, and a human has nothing new to decide beyond the four declared supplier gaps already on record.

## C01 — The description says each supplier gains a line naming its new consumer, but this README names none

A reader of this README cannot tell that LogicAndDefinabilityInNumberTheoryPartII now depends on §0.5. The description's first bullet says "The only other added lines are reference-list entries for sources the new units cite and one line per supplier naming the new consumer". In this folder the change adds only §0.5 (README lines 111–134) and the AKNS entry under References (line 2031). The section "Downstream consumers" (line 1858) names no roadmap. Other suppliers in this pull request do gain such a line: ClassFieldTheory, HabiroNahmSeries and AnabelianGeometryAndNonabelianChabauty, for example.

Either change would make the two agree:

- add to "Downstream consumers" a sentence such as "LogicAndDefinabilityInNumberTheoryPartII takes homotopy of interpretations and parametric bi-interpretation, with their closure under composition, from §0.5 for its Layers 7 and 8."; or
- qualify the description's sentence to "… and, for most suppliers, one line naming the new consumer".

## N01 — The scope section and the Mathlib contract still list this roadmap's interpretation targets without §0.5

The ownership sentence "This roadmap owns definable quotient presentations and their semantic translation" (line 1862) and "Interpretations and their quotient invariance (§§0.1–0.2) … are targets here" (line 1887) could each add "homotopy of interpretations and bi-interpretability (§0.5)". A reader looking for the owner would then find it in those two places.

## Verified sound

| Statement | Instances tried | Left side / constructed value | Right side / required value | Result; change |
| --- | --- | --- | --- | --- |
| §0.5 homotopy, with its "equivalently" | f = conjugation on ℂ, g = id_ℂ; f = pairs on ℤ², g = id_ℤ | pullbacks: graph {(x, x̄)}; {((a,b),x) : x = a−b} | `akns` lines 444–450 (p. 10): [f=f′] definable ⇔ a definable α with f′∘α = f; α's graph on representatives is the pullback | Matches source; no change |
| §0.5 bi-interpretation | (f,g) of Check 3 | README: composite A-in-A ≃ id_A and B-in-B ≃ id_B, with parameters | `akns` lines 462–465 (p. 10): g∘f ≃ id_A, f∘g ≃ id_B; "parametric" means with parameters, as in `akns` | Matches; no change |
| (a) equivalence relation | f = g; f of arity 0 onto a one-point B; transitivity | reflexive pullback = E_f; one-point B: pullback = D_f × D_g | both definable; transitive: ∃y∈D_g R(x,y)∧R′(y,z), D_g ≠ ∅ by surjectivity | Holds; `akns` p. 10 states it |
| (b) congruence under composition | h = pair interpretation of ℤ in ℤ (not injective), h′ = id_ℤ; f ≃ f′ arbitrary | [h∘f = h′∘f′](x̄,ȳ) ⇔ ∃z̄∈D_f^{k′}: ψ(z_i,y_i) ∧ θ^f(x̄,z̄) | π_h(π_f x̄) = π_{h′}(π_{f′} ȳ); z̄ exists since π_f is onto | Holds; stronger than `akns` Lemma 2.1 (needs injective g there); route proves it |
| (c) identities, associativity | id_B after f; f after id_A; (h∘g)∘f against h∘(g∘f) | domains D_f and D_f; tuples in A^{m(kl)} and A^{(mk)l} | pullbacks E_f, E_f, and the kernel after rebracketing: all definable | Holds |
| (d) bi-interpretability is an equivalence | (f,g) = ℕ–ℤ of Check 3; (f′,g′) = (pair interpretation, id_ℤ) | A in B in C in B in A = g∘(g′∘f′)∘f ≃ g∘id_B∘f ≃ g∘f | ≃ id_A by (b), (c), (a); the C side is symmetric | Holds; `akns` p. 10 "easily seen" |
| Check 1 (ℤ on pairs) | (3,5) and (0,2) | both ↦ −2; 3+2 = 5+0, same class | pullback {((a,b),x) : x = a−b}, quantifier-free | True |
| Check 2 (conjugation on ℂ) | σ = conjugation against id_ℂ; also σ∘σ | pullback Γ = {(z, z̄)}; Γ ∩ {z = a} = {(a, ā)}; σ∘σ = id | P(z, z̄) ≡ 0 forces P = 0, so Γ is Zariski dense; a dense constructible set meets generic lines infinitely | True: Γ not definable; σ∘σ ≃ id consistent with (b) |
| Check 3 (ℕ and ℤ) | 5 ∈ ℕ; pairs (7,2), (2,7) | ℤ-in-ℤ domain S², (7,2) ↦ 5; ℕ-in-ℕ domain {a ≥ b}, (2,7) excluded | comparisons x = a−b, a = x+b quantifier-free; S = ℕ by `Nat.sum_four_squares` | True |

- Source locators checked against the text: 1 in the changed text, `akns` §2.3, p. 10 (lines 444–470; printed page 10 at line 434), with §2.2, p. 9 (lines 397–407, composition) and the introduction, p. 1 (lines 21–29, the ℕ–ℤ example) read for context. None of the fifteen targets of the seeded sample lies in §0.5 or in text it affects, so none was checked this round.
- Library declarations opened at the pin: `Set.Definable` (Mathlib/ModelTheory/Definability.lean), `FirstOrder.Language.Formula` (Mathlib/ModelTheory/Syntax.lean), `Nat.sum_four_squares` (Mathlib/NumberTheory/SumFourSquares.lean). Pinned Mathlib (ModelTheory) and Tau Ceti have no interpretation, homotopy or bi-interpretation of structures, so nothing duplicates §0.5.
- Cross-roadmap citations: §0.5 cites only §§0.1–0.2 and Mathlib. LogicAndDefinabilityInNumberTheoryPartII, changed by this same pull request, now cites §0.5 in nine places: its Conventions, Layer 7 intro, §§7.1 and 7.5, Layer 7 Dependencies, §8.1, Layer 8 Dependencies, scope and contract. Its former contract gap:biinterpretation-homotopy asked for definable homotopy, parametric bi-interpretability and closure under composition: the definitions, (b) and (d) give all three.
- The record and the earlier review: from the merge base to the head there are 0 deleted lines. All eight layers keep their ids and titles, and §0.5 is a new id at the end of Layer 0. No file changes outside the pull request's own folders. The previous review had no finding, small correction or format note.
- Automatic checks: all passed at this head. Dependency check (my run): `depcheck: 48 roadmaps, 185 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The four declared gap contracts stand unchanged (README lines 1915, 1945, 1947, 1957).
- Elaboration of `TauCetiRoadmap/LogicAndDefinabilityInNumberTheory/Suggested.lean` with `lake env lean`: eleven `sorry` warnings and nothing else. The file is unchanged since the merge base, so its signatures and headline list stand; §0.5 is not a headline.
- The pull request's text was read against this head. For this folder these sentences hold: "Each is a new unit at the end of its layer, with an identifier the README did not use", "No existing statement of a supplier is moved or renumbered", the note that a new unit cites a source and locator the consumer already gave (Part II Layer 7 cites AKNS §2.3, p. 10), and "Every cited roadmap is on main". The one inaccurate sentence is C01.

Downstream use: Part II §7.5 "K and R are bi-interpretable", 5 clauses. Interpretation of K in R → §0.3 on §0.1; R in K → §0.1; both composites → §0.2; each composite homotopic to the identity → §0.5 (definition); passage to 7.6 by transitivity → §0.5(d).

Overlap check: read SaturationAndQuantifierElimination, LogicAndDefinabilityInNumberTheoryPartII, AxKochenErshov and ShimuraVarieties. Homotopy of interpretations and bi-interpretation are owned here (§0.5), and Part II cites them. SaturationAndQuantifierElimination names this roadmap as the owner of interpretations (its README line 468). AxKochenErshov §0.2 has only its own residue-field and value-group interpretations, and ShimuraVarieties has none. Nothing is shared.

Source independence: changed passages only; 7 passages compared with 1 source: the homotopy definition, the bi-interpretation paragraph, (a)–(d), the proof route and the three Checks of §0.5, against `akns` lines 21–29, 397–407 and 444–470. The longest shared run is 7 words, "Homotopy is an equivalence relation on the", in a statement the mathematics forces. Largest share: `cluckers_loeser_2008`, about 36 of 131 locators (the previous count plus the new `akns` locator). Arrangement not compared, since no layer was added, removed or reordered.

Research link: Layers 1–3 give Ax–Kochen transfer and Cluckers–Loeser motivic integration (2005, 2008), used by Cluckers–Gordon–Halupczok (2014); Layer 4 Koenigsmann (2016) and Colliot-Thélène–Van Geel (2014); Layers 6–7 Pila–Wilkie (2006), Pila (2009), Tsimerman (2018). The new §0.5 is the bi-interpretation of Aschenbrenner–Khélif–Naziazeno–Scanlon (2020) that Part II uses. Rests on the README and `akns` §2.3.

## Not verifiable

- Hodges, *Model Theory*, §5.3 (uncertified), cited by §§0.1–0.4 for the composition that the proof route of §0.5 uses: not read, as in earlier reviews.
- The published IMRN pagination of AKNS: not read. The README cites the numbering and pages of arXiv v1, which were read.

Automatic checks set aside as false positives: the citation lookup's lead that `Diophantine.mrdp` (README §4.15) occurs nowhere. `Suggested.lean` declares `mrdp` inside `namespace Diophantine` (lines 66–73), so the name resolves.

## Source issues

- **Misprint** in `akns` at §2.1, p. 8: the source identifies (S/E)×(S/E′) with (S×S′)/(E×E′) and takes a′, b′ in S; it should be (S/E)×(S′/E′) and a′, b′ ∈ S′; affects nothing.

## For the human reviewers

- Conditional acceptance: as in earlier reviews, acceptance rests on four declared gaps not yet stated by their suppliers: NeronModelsAndSemistableAbelianVarieties §4.6, ShimuraVarieties §§3.5a and 3.5d, AbelianSchemesAndArithmeticModuliPartII B2.6 (README lines 1915, 1945, 1947, 1957). This pull request does not change them.
- Sources: the README now cites AKNS (References, last entry), which this roadmap's board manifest does not record. LogicAndDefinabilityInNumberTheoryPartII's manifest records it as `akns`: arXiv v1, open repository, certified.
