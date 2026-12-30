# Review of VirtualFundamentalClass (pull request #10408 at 6ce1b3b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `48c660c`. The one changed passage, the equivalence criterion of §4.1, was checked in full: the new hypothesis (the action map is an epimorphism of fppf sheaves) makes the criterion true, the counterexample to the old wording was recomputed and is correct, and the three Behrend–Fantechi locators hold. Accepted with no finding, no small correction and no format note; one question for the author about the description's reference to Tau Ceti, and nothing for a human to decide.

## Questions for the author

- The description says that Tau Ceti proves the criterion "with this condition and the cartesian condition on the square over `C × C`", and links pull request 23277 of the Tau Ceti repository. The Tau Ceti commit this repository pins has `TauCeti/AlgebraicGeometry/Cone/Action.lean` and `Cone/Basic.lean` only, with no equivalence criterion for `[C/E] → [D/F]`, and I could not open the linked pull request. Is it merged, and is its cartesian condition the square of `E → C` over `F → D` that §4.1 states, or the stronger one `E × C ≅ F ×_D (C × C)`? Both give a true criterion (the table below derives the first), but if the library states the second, a sentence in §4.1 saying that the two agree under the epimorphism hypothesis would let a reader match the item to the declaration once the pin has it.

## Verified sound

| Statement | Instances tried | Left value | Right/comparison value | Result; change |
|---|---|---|---|---|
| §4.1 counterexample to "surjective" | `X = Spec k`, `E = F = 0`, `C = Spec k[t]`, `D = Spec k[t,u]/(u², tu)`, `u ↦ 0` | `D` is a cone (generated in degree 1); `D_red = Spec k[t]`, so `C → D` is a homeomorphism; `0 ×_D C = Spec k[t]/(t) = Spec k` | `[C/0] → [D/0]` is `C → D`; `u ≠ 0` in `k[t,u]/(u²,tu)` | Correct: square cartesian, surjective, not an isomorphism |
| §4.1 criterion with fppf epimorphism | general `(E,C) → (F,D)`; `E = F = 0`; `F = 0`, `C = 𝔸²`, `E` a line | `C' = [(F × C)/E]` is a cone over `D` (free action; BF Prop. 1.4) with vertex fibre `E/E = X`; graded Nakayama makes `C' → D` a closed immersion | a closed immersion that is an fppf-sheaf epimorphism is an isomorphism; `C' = D ×_{[D/F]} [C/E]` | True; converse also holds (an equivalence makes `F × C → D` smooth surjective) |
| §4.1 "for example flat, surjective, locally of finite presentation" | fppf covering | an fppf covering has sections fppf-locally | epimorphism of fppf sheaves | Correct |
| §4.1 against the counterexample | same `C → D` | a section over an fppf cover `T → D` kills the pullback of `(u)` | `(u) ≠ 0` and `T → D` faithfully flat | The new hypothesis excludes it |
| §4.3 use of the criterion (affected, untouched) | quasi-isomorphism of two-term complexes of abelian sheaves | surjectivity on `h¹` is surjectivity of sheaves, i.e. `F⁰ × E¹ → F¹` a sheaf epimorphism | BehrendFantechi1997 line 713 applies Prop. 1.7 this way | Consistent with the new wording |
| §4.1 Checks (untouched) | `E = 𝔸¹` on a point; translation on `𝔸¹`; zero bundle | `B𝔾_a`; point; `C` | same under the criterion (`0 → 𝔸¹` over `𝔸¹ → pt`: fibre `𝔸¹ ≠ 0`, so no equivalence `pt → B𝔾_a`) | Agree with the changed statement |

- Previous review: it had no finding, so there is nothing to check as repaired.
- Source locators checked against the text: 3, all in the changed passage, which is also the one seeded target (§4.1) the change touches: BehrendFantechi1997 line 294 (`E`-cones, printed p. 9), line 416 (quotient, printed p. 12), line 442 (Prop. 1.7, printed p. 13, hypothesis worded "surjective" at line 447).
- Library declarations opened at the pin: `TauCeti/AlgebraicGeometry/Cone/Action.lean`, `TauCeti/AlgebraicGeometry/Cone/Basic.lean`, `TauCeti/CategoryTheory/Sites/Descent/TwoTermComplex/Stack.lean` (the two-term-complex equivalence, the §4.3 object, not the cone criterion of §4.1).
- Cross-roadmap citations: §4.1's `*Needs:*` line (§§0.1, 1.4) is unchanged and cites no other roadmap, so no citation table is owed; no roadmap on main or in an open pull request cites VirtualFundamentalClass §4.1.
- Dependency check: `depcheck: 158 roadmaps, 1091 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed at this head; nothing changed outside the folder but the pull request's own fingerprint record.
- Elaboration: `lake env lean` on `Suggested.lean` ends with no message; the file is unchanged and declares nothing, so there is no signature to compare and no one-tactic probe. Record comparison: no layer, item or id removed or retitled.
- Fingerprint record: §4.1 is classified `strengthened`; the hypothesis of the criterion changed, so the kind is right.
- Pull-request text: title and prose agree with the head (a revision of §4.1 only; no section, target, declaration or supplier added or removed); the sentence on Tau Ceti is the question above.
- Overlap check: read VirtualFundamentalClassPartII, EquivariantIntersectionTheory, SchemeAndStackFoundations; nothing shared (none states quotients `[C/E]` of cones by vector bundles or their equivalence criterion; the other open pull request that changes this roadmap merges cleanly with this one).
- Filed text: none found.

Source independence: changed passages only; 1 passage compared with 1 source (BehrendFantechi1997 Prop. 1.7), none shared (longest common run 3 words); largest share BehrendFantechi1997, unchanged by this change, which adds no locator; the change adds, removes and reorders no layer, so the contents were not compared again.

Research link: the end goals are the main results of Behrend–Fantechi (1997), built on Vistoli's (1989) rational Chow theory of Deligne–Mumford stacks and Kresch's (1999) cycle groups; they are the input of algebraic Gromov–Witten theory. Rests on the README's Summary and references and on BehrendFantechi1997.

Scope: mainstream mathematics — Behrend–Fantechi, Invent. Math. 128 (1997); Vistoli, Invent. Math. 97 (1989); Kresch, Invent. Math. 138 (1999); venues as the README's DOIs and the pinned library's references give them, publisher pages not opened. The change adds no target and no source: a correction.

## Filed text

Filed text: none found.

## Not verifiable

- The description's statement that Tau Ceti proves the criterion: the linked pull request of the Tau Ceti repository could not be opened, and the pinned commit has no such declaration.
- BehrendFantechi1997 Prop. 1.4, used in my derivation of the criterion, was read (line 323) but its proof was not rechecked.

## Source issues

- **Error** in BehrendFantechi1997 at Proposition 1.7, p. 13: the source says the quotient map is an isomorphism when the square is cartesian and the action map is surjective; it should require an epimorphism of fppf sheaves, since `Spec k[t] → Spec k[t,u]/(u²,tu)` with zero bundles is a surjective counterexample; affects a stated result.

## For the human reviewers

- none
