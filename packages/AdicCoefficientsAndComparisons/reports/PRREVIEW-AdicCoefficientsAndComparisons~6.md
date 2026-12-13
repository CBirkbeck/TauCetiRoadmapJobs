# Review of AdicCoefficientsAndComparisons (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 201 changed lines since `66d1f26`. What was checked: whether this head repairs the previous review's finding and remarks; the 32 numbered headings and the 32 rewritten *Needs:* paragraphs of Layers L0–L5 against each section's own text and against every supplier section they cite; the moved target `SchemeSupport.adic`; the description; the automatic checks and the elaboration. Accepted: no finding remains. The previous finding is repaired (the reduction compatibility now stands in L2.11, and L3.5 and L4.2 need §L2.11). There are three small corrections, all on untouched text and for a separate pull request, and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README §3 (line 293) and the *Source:* line of L2.6 (line 1106) name pins that are no longer the pins

Both lines name Mathlib `1b1ccf4` and Tau Ceti `2fd255d`. The manifest at this head, as on `main`, pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`. A separate pull request would update the two hashes, or drop the hash from L2.6's *Source:* line, which already names the file and the declaration.

## C02 — Untouched text: L2.10 (line 1203) understates EtaleCohomologyFoundations §0.8 and restates its direct image with proper support

L2.10 says it extends §0.8's direct image "from separated finitely presented maps to separated finite-type morphisms" of qcqs schemes. On `main`, EtaleCohomologyFoundations §0.8 defines `Rf_!` for every compactifiable `f` on `D⁺` of torsion sheaves for any coefficient ring, and says this includes every separated finite-type morphism to a qcqs scheme; its §F.2.1 gives proper base change for arbitrary torsion. So `SchemeSupport.extend`, `.compose`, `.baseChange`, `.open` and `.proper` restate an object the earlier roadmap owns. A separate pull request would cite EtaleCohomologyFoundations §§0.8 and F.2.1 for these and keep in L2.10 only what that roadmap does not state.

## C03 — Untouched text: the pinned Tau Ceti realises several Layer L2 items, which the README does not name

At the pin, `TauCeti.Compactification` has `strict` with `strict_iff` and `strict_baseChangeMap` (L2.1), `strict_of_isDominant` (L2.3), `exists_strict_commonRefinement` and `TauCeti.FPCompactification.exists_strict_comp_eq_comp` (parts of L2.5), and `exists_strict_cartierBoundary` with `initial_ι_cartierBoundaryProperty` over a locally noetherian base (L2.7), in `TauCeti/AlgebraicGeometry/Compactification/Strict.lean`, `Equalizer.lean` and `CartierBoundary.lean`. Each item keeps its statement and would name these declarations on an `*In Tau Ceti:*` line. `cartierBoundary_strictRefinement` in `Suggested.lean` is `exists_strict_cartierBoundary` with the structure unpacked into scheme maps; it could leave the file, or stay as a check of the unpacked form with the library declaration named in its docstring.

## N01 — L3.5 (line 1493) still names only `L2/scheme-support-extension` as the home of `Rf_!` "for adic coefficients"

After the move, the adic `Rf_!` is `SchemeSupport.extendAdic` of L2.11, which the *Needs:* line now cites. The sentence would read true to the section graph as "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension` and, for unbounded and adic coefficients, its extension of `L2/coefficient-and-unbounded-extension`".

## N02 — Untouched text: Layer L6's four *Needs:* lines and one sentence of L2.11 keep the older citation forms

Lines 1795, 1814, 1842 and 1861 keep `DiamondsAndVStacks:D6/etale-site-comparison`, `DiamondEtaleCohomology:C2` and the slash lists `§§F.0.1/0.8/F.2.1/F.3`, `§§8.2/11.1–11.2`; line 1305 keeps `§§E1.4/E3.2/E4`. The sections of L0–L5 now write these as DiamondsAndVStacks §D6.5, DiamondEtaleCohomology Layer C2 and comma lists.

## Verified sound

**Previous review (at 233ef48).**

- R01 (L2.10, L3.5, L4.2 used the L2.11 functors with *Needs:* lines that stopped at §L2.10): repaired. L2.10 no longer carries "Its regular-adic extension is constructed in …" nor the `SchemeSupport.adic` bullet or target name (lines 1213, 1235–1244, 1265). L2.11 now has "The regular-adic extension is constructed after `L1/scheme-adic-category`, through the limit over `Λ/Iⁿ`, and commutes with reduction" (lines 1275–1277), the bullet `SchemeSupport.adic` naming `SchemeSupport.extendAdic` and `coefficientExtension` (line 1307) and the target name (line 1361). L3.5 and L4.2 need "§§L2.10, L2.11, …" (lines 1511, 1619). L2.10's needs name no section after it; L2.11 needs §L2.10 and §L1.2, and L1.2 needs no L2 section: no cycle.
- C01 (description said "moved, not rewritten"): repaired; the description now excepts the *Needs:* paragraphs and has a bullet for the move from L2.10 to L2.11.
- C02 (L2.11 cited all of Layer L1): repaired; it cites §L1.2 (line 1363), where `SchemeAdic` and `schemeEtaleToProEt` stand (lines 769, 815).
- C03, C04, C05 (untouched text): not repaired, rightly left alone; they are C01, C02, C03 above.
- N01 (mixed citation forms): repaired in L0–L5; what remains is in untouched text (N02).

**Adversarial table.**

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| L2.11 `SchemeSupport.adic` (moved, reworded) | Λ=ℤ_ℓ, I=(ℓ): fold of two geometric points; f = id; empty source; I = 0 | fold: `extendAdic` Λ̂ = Λ̂², mod ℓⁿ = (ℤ/ℓⁿ)² = `coefficientExtension`(ℤ/ℓⁿ); id ↦ id; 0 = 0; I=0: one level, identity | True; agrees with L2.11 Checks 1–3; both functors are L2.11's own |
| L2.10 after the move | fold of two points; 𝔾_m ⊂ 𝔸¹; empty source; Spec(A/J) → Spec A, J not f.g. | Λ ↦ Λ⊕Λ; zero stalk at 0; zero functor; proper, Rf_! = Rf_*, `Comp_fp` empty | True; every remaining target lives on D⁺ torsion, no L2.11 input |
| L3.5 (ECD 27.4) and its mate | f = id; j: 𝔾_m ⊂ 𝔸¹; fold | id: c_X* both sides; j: zero stalk at 0 both sides; fold: Λ⊕Λ both sides; mate needs `upperShriek(Adic)`, now reached via §L2.11 | True; needs cover the adic functors |
| L4.2 (ECD 27.5) and its mate | empty map; id of Spec O; Spec K ⊂ Spec O | 0 = 0; identity; extension by zero, zero closed-point stalk both sides | True; needs include §L2.11 |
| §2.1 coefficient pair (cited by changed needs of L0.1, L0.2, L0.5, L1.2, L1.4) | (ℤ_ℓ,(ℓ)); (ℤ/ℓ,0); (ℤ_p,(p)); (ℤ,(ℓ)); zero ring | ✓; ✓ (empty sequence); (p)∩ℕ ⊂ pℕ ✗; not ℓ-complete ✗; quotient zero ✗ | Agrees with ECD §26 standing hypotheses, p. 161 |
| §2.4 avatars (cited by L1.4) | k = 𝔽̄_p; k = 𝔽_p(s)^perf | k⁺ = k, avatars agree; k⁺ = 𝔽_p ≠ k, Spa(k,k) ⊊ Spa(k,k⁺) | Agrees with ECD §27, p. 163, and L1.5 |
| L0.4 needs narrowed to DiamondEtaleCohomology §§C3.1, C3.2, C3.5, C3.7–C3.11 | each operation used | f* C3.1; Rf_* C3.2; D⁺ base change C3.5; ⊗ C3.7; coefficient change C3.11 | Covered |
| L0.5 needs narrowed to §§C6.1, C6.5, C6.6 | three base-field changes | C→C′ C6.1; discrete→complete C6.5; discrete→discrete C6.6 | 3 of 3 covered |
| `fpStrictCofiltered` (L2.5) | Y = ∅; f proper fp; C₁ = C₂ = Y⊔Y, a = id, b = fold | ∅ compactifies; identity compactification; equaliser = first component, strict | Holds |
| `cartierBoundary_strictRefinement` (L2.7) | Y = ∅; f proper | C′ = ∅, I = ⊤; C′ = Y, I = ⊤, support ∅ | Holds; realised at the pin (C03) |
| `vectorBundleExtension_strictRefinement` (L2.8) | ranks 1 ⊔ 2; Y = ∅ | closure per constant-rank piece keeps rank; empty case trivial | Holds |

**Supplier citations of the changed sections** (on `main`, except EnhancedDerivedSheaves, read at this head because the pull request changes it):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| L0.1 | EnhancedDerivedSheaves §§E1.3, E4.1 | yes | yes: enhanced derived category; derived-complete sheaves | |
| L0.1 | DiamondEtaleCohomology §§C0.4, C0.21, C2.2, C2.9, C2.12 | yes | yes: v-site derived category, repleteness, D_ét, enhancement, presentability | narrowed from C0, C2 |
| L0.2 | EnhancedDerivedSheaves §E4.5 | yes | yes: coefficient systems and reconstruction | |
| L0.2 | DiamondEtaleCohomology §C0.21 | yes | yes: the v-topos is replete | |
| L0.3 | EnhancedDerivedSheaves §§E4.1, E4.4, E4.5, E1.3–E1.4 | yes | yes | |
| L0.4 | EnhancedDerivedSheaves §§E4.2, E4.5 | yes | yes: Koszul models and regular ideals; coefficient change | |
| L0.4 | DiamondEtaleCohomology §§C3.1, C3.2, C3.5, C3.7–C3.11 | yes | yes (table above) | |
| L0.4 | DiamondSixOperations Layers S0, S2, S3 | yes | yes: eligibility, Rf_!, Rf^! | |
| L0.5 | EnhancedDerivedSheaves §E4.5 | yes | yes | |
| L0.5 | DiamondEtaleCohomology §§C3.x, C6.1, C6.5, C6.6 | yes | yes (table above) | |
| L0.5 | DiamondSixOperations Layers S2, S3, S4 | yes | yes: S4 smooth base change | |
| L0.6 | EnhancedDerivedSheaves §§E1.3, E3.2 | yes | yes | |
| L0.6 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3, F.4.5 | yes | yes: rational realization in F.4.5 | |
| L0.6, L1.2, L1.4, L2.9, L2.11, L3.2, L3.5, L4.2, L5.2 | SchemeAndStackFoundations §2.17 | yes | yes: pro-étale site, replete topoi | |
| L1.1 | DiamondsAndVStacks §§D2.7, D4.7, D6.4 | yes | yes: v-descent of functions, small v-sheaves, gluing | slug → id |
| L1.1 | AdicSpacesPartII §R1.3 | yes | yes: analytification functor | slug → id |
| L1.1 | PerfectoidSpaces §P1.2 | yes | yes: char-p perfectoid = perfect complete Tate | slug → id |
| L1.2 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes | |
| L1.2 | EnhancedDerivedSheaves §§E1.4, E2.3, E3.2, E4.1–E4.5 | yes | yes | |
| L1.3 | PerfectoidSpaces §P1.22, P3.17a.2–P3.17a.4 | yes | yes: marked untilts; sousperfectoid class | |
| L1.3 | AdicSpacesPartII §R1.2 | yes | yes: `scheme-fibre-product-analytification` stands in R1.2 | |
| L1.3 | DiamondsAndVStacks §§D6.1, D6.2, D2.7, D6.4, D6.5 | yes | yes | |
| L1.4 | EnhancedDerivedSheaves §§E1.3–E1.4, E3.2 | yes | yes | |
| L1.4 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes | |
| L2.1, L2.2, L2.3 | EtaleCohomologyFoundations §G.1 | yes | yes: compactification objects | |
| L2.4 | EtaleCohomologyFoundations §0.5, §§G.1–G.3 | yes | yes | |
| L2.4, L2.5 | SchemeAndStackFoundations §0.9 | yes | yes: limits, Noetherian approximation | |
| L2.5, L2.7, L2.8 | EtaleCohomologyFoundations §G.3 | yes | yes: common refinements | |
| L2.7, L2.8 | StableReduction Layer 4 | yes | yes: blow-ups | |
| L2.8 | SchemeAndStackFoundations §§0.4, 0.23–0.23a | yes | yes | |
| L2.8 | AdicSpacesPartIII §R2.7 | yes | yes: `fitting-ideal-invertible-locally-free` stands inside R2.7 | slug → id |
| L2.9 | SchemeAndStackFoundations §2.15; EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes | |
| L2.10 | EtaleCohomologyFoundations §§G.1–G.3, 0.7–0.8, F.2.1, F.3 | yes | yes; §0.8 already covers this domain (C02) | |
| L2.10 | EnhancedDerivedSheaves §§E1.3–E1.4, E3.4 | yes | yes | |
| L2.11 | EtaleCohomologyFoundations §§0.8, F.4.2–F.4.3, F.0.1, F.2.1, F.3 | yes | yes | |
| L2.11 | EnhancedDerivedSheaves §§E1.3–E1.4, E2.3, E3.2, E4.2, E4.5 | yes | yes | |
| L2.11 | SchemeAndStackFoundations §§0.4, 0.23–0.23a | yes | yes | |
| L3.1, L3.2, L3.3 | EnhancedDerivedSheaves §§E4.5, E2.3, E1.3–E1.4, E3.2 | yes | yes | |
| L3.2 | EtaleCohomologyFoundations §0.6, §§F.0.1, 0.8, F.2.1, F.3 | yes | yes: constructible complexes and Hom descent | |
| L3.2 | ClassicalAdicEtaleCohomology §§11.1, 11.2 | yes | yes: nonproper comparison; polydiscs and exhaustion | |
| L3.2, L3.5 | DiamondEtaleCohomology Layer C6 | yes | yes: base-field invariance | form changed |
| L3.5 | EtaleCohomologyFoundations §§G.2, 0.6, F.0.1, 0.8, F.2.1, F.3 | yes | yes | |
| L3.5, L4.2 | ClassicalAdicEtaleCohomology §8.2 | yes | yes: proper algebraic comparison | |
| L3.5, L4.2 | DiamondsAndVStacks §D6.5 | yes | yes: étale-site comparison | slug → id |
| L3.5, L4.2 | DiamondSixOperations Layer S0 | yes | yes: compactifiable and eligible maps | |
| L3.5 | SchemeAndStackFoundations §§0.4, 0.23–0.23a | yes | yes | |
| L4.1 | DiamondsAndVStacks §D6.4 | yes | yes | slug → id |
| L4.1 | AdicSpacesPartII §R1.2 | yes | yes | slug → id |
| L4.1 | AdicSpacesPartIII §R2.3 | yes | yes: `noetherian-formal-scheme-as-adic-space` opens R2.3 | slug → id |
| L4.1 | DiamondSixOperations Layers S4, S5 | yes | yes: smoothness criteria; smoothness of the ball | |
| L4.2 | DiamondEtaleCohomology Layer C3 | yes | yes: the four operations | |
| L4.2 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes for D⁺ torsion; adic and upper-shriek parts come from §L2.11 | |
| L5.1 | SchemeAndStackFoundations §§4.19, 4.16–4.17, 0.9 | yes | yes: alterations | |
| L5.2 | SchemeAndStackFoundations §§2.16, 4.16–4.20 | yes | yes: proper hypercoverings | |
| L5.2 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes: proper base change for arbitrary torsion | |
| L5.2 | EnhancedDerivedSheaves §§E1.3–E1.4, E2.6, E3.4 | yes | yes: hypercovers and descent | |
| L5.3 | EtaleCohomologyFoundations §§0.7, 0.9, 0.10, F.6 | yes | yes: purity, Gysin, cycle classes | |
| L5.3 | ClassicalAdicEtaleCohomology §§8.2, 10.4, 11.1–11.2 | yes | yes | |
| L5.3 | SchemeAndStackFoundations §§4.16–4.20 | yes | yes | |

- Source locators checked against the text: 7 in [ECD] (arXiv:1709.07343; printed page numbers read from the running heads): §26 standing hypotheses, p. 161; Definition 26.1, pp. 161–162; Proposition 26.2, p. 162; §27 opening (the scheme avatar and the adic scheme category), p. 163; Proposition 27.4 with its mate, p. 165; Proposition 27.5 with its mate, p. 166; Proposition 27.7 (finite Λ).
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.Compactification.strict`, `strict_iff`, `strict_baseChangeMap`, `strict_of_isDominant`, `exists_strict_commonRefinement`, `exists_strict_comp_eq_comp` (`Compactification/Strict.lean`), `TauCeti.FPCompactification.exists_strict_comp_eq_comp` (`Compactification/Equalizer.lean`), `exists_strict_cartierBoundary`, `initial_ι_cartierBoundaryProperty` (`Compactification/CartierBoundary.lean`).
- Cross-roadmap citations resolved: the 59 rows above, each id matched to a heading of the cited README; the five slugs given section ids by the repair were located inside the section named.
- Citations of this roadmap from the other roadmaps at this head: §§L2.3, L2.4, L2.5, L2.7, L2.8, §L2, §L5.3 and layer citations; none cites L2.10 or `SchemeSupport.adic`, so the move breaks nothing.
- Merge base against head: 7 layers, none removed or retitled; 32 headings gain ids; the one item that changes section (`SchemeSupport.adic`) stays in Layer L2 with its statement.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisons/Suggested.lean` gives three `declaration uses sorry` warnings (lines 50, 75, 86) and nothing else. The file is unchanged by this pull request; the five elaborated signatures keep their binders.
- Description: the layer counts (L0 → 6, L1 → 5, L2 → 11, L3 → 5, L4 → 2, L5 → 3), the sentence on the move to L2.11 and "changes 87 READMEs" agree with the head.

Downstream use: not run (a review of a change; no statement of the roadmap changed, one moved).

Overlap check: read EtaleCohomologyFoundations (§0.8 and its summary), DiamondSixOperations and DiamondEtaleCohomology (their scope lines on this roadmap) on `main`, and ClassicalAdicEtaleCohomology's cited sections. Shared object: `Rf_!` for separated finite-type maps of qcqs schemes on `D⁺`; owner EtaleCohomologyFoundations §0.8, restated by L2.10 in untouched text (C02). DiamondSixOperations hands ℓ-adic coefficients and the scheme comparison to this roadmap; DiamondEtaleCohomology leaves coefficient completions outside its scope. The open #5417 also changes this folder and merges cleanly with this head.

Source independence: changed passages only. 66 changed passages compared with 1 source ([ECD]): 32 headings, 32 *Needs:* paragraphs (ids, roadmap names and declaration names only) and the two moved sentences of L2.10/L2.11; none shared. Largest share [ECD], 42 of 81 bracketed locators. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers L0–L4 and L6 plan Scholze's adic coefficients and his comparison of schemes with v-sheaves (Scholze 2017, [ECD] §§26–27, Propositions 27.1–27.7); L2's compactification refinements are those the README attributes to Zavyalov (2025) and Boxer–Pilloni (2026). Rests on the README's summary and references and on [ECD] read at §§26–27.

## Not verifiable

- The description's figures from `check_sections.py --all` (UNSECTIONED 48 → 0, UNRESOLVED 3188 → 3142, and the counts after merging main): the script is not in the repository at this head, so they were not reproduced.

## Source issues

- none

## For the human reviewers

- none
