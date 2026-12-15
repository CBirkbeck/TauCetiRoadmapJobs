# Review of ArakelovGeometryAndAbelianHeights (pull request #6292 at 711d69a)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 8 lines changed since `17bb72a`, and a check of the pull request's title and description against this head. Both small corrections of the previous review are repaired: Layer 5's Dependencies and the supplier contracts now name AbelianSchemesAndArithmeticModuli §A1.6a, and the two lines that named an undeclared instance now name `AlgebraicGeometry.Scheme.Modules.pullbackToModulesBraided`, which the pinned Tau Ceti declares. There is no finding; one small correction (the description does not mention the corrected library name) and two format notes carried on untouched text, none blocking. One point is left for the human reviewers: the source cited most is paywalled and was not read.

## C01 — The description says that everything outside its listed changes is new text, but this folder also corrects a library name in existing text

Under "Notes for review: changes to existing text" the description says "Everything else is new text." Its only sentence on this folder is "ArakelovGeometryAndAbelianHeights §5.0b and ShimuraCompactifications §7.33 take "isotrivial" from AbelianSchemesAndArithmeticModuli A1.6a", and its Bookkeeping item covers the sentences added to Layer 5's Dependencies and to the contracts. The head also replaces `AlgebraicGeometry.Scheme.Modules.pullbackToModulesMonoidal` by `AlgebraicGeometry.Scheme.Modules.pullbackToModulesBraided` in the `*Needs:*` line of §5.0b (line 1304) and in the Tensor-product bullet of the supplier contracts (line 1808), a bullet the pull request does not otherwise touch. A reader of the description would not expect a change there. One sentence would cover it, for example in the Bookkeeping item: "ArakelovGeometryAndAbelianHeights §5.0b and its Tau Ceti contract name the instance `AlgebraicGeometry.Scheme.Modules.pullbackToModulesBraided`; the name they carried on `main` is not declared at the pins."

## N01 — Untouched text: README.md, §5.3, line 1379: the extension is written `ω_G` in a sentence that writes the Hodge line `ω̄_G`

One notation for the Hodge line would read more clearly.

## N02 — Untouched text: README.md, §5.10, first Check, line 1597: "No power of it is principal" is not the reason §5.8 fails to apply

§5.8 also covers the `r²`-th powers of a principal line, so the reason that settles the point is that no power of the line is a power of a principal line: `χ(L^{⊗n}) = 2n²` is never a fourth power `k⁴`. The conclusion stands.

## Previous findings

The previous review (at `17bb72a`) had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: line 1606 ends "Section 5.0b also uses AbelianSchemesAndArithmeticModuli §A1.6a."; line 1855 ends "Section A1.6a supplies isotrivial abelian schemes, used in the Hodge-degree criterion of §5.0b."
- C02 — repaired: lines 1304 and 1808 name `AlgebraicGeometry.Scheme.Modules.pullbackToModulesBraided`, declared in the module line 1808 names. The repair leaves the description silent on it (C01 above).
- N01 — not repaired: untouched text, line 1379 unchanged. Carried as N01.
- N02 — not repaired: untouched text, line 1597 unchanged. Carried as N02.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §5.0b Hodge-degree criterion, cited by all three changed sentences, read through §A1.6a | constant `E × C`, `C` of genus 1 | `det ω = O_C`, degree 0; §A1.6a holds with `S′ = C`, `B = E` | holds |
| same | Hesse pencil over `ℙ¹`, char ≠ 3, four `I₃` fibres | `e = 4·3 = 12`, `χ(O) = 1`, `deg ω = 1 > 0`; `j` nonconstant | hypothesis and conclusion both fail; consistent |
| same | twist of `E × C` by an étale double cover, char ≠ 2 | `det ω = η`, `η² = O_C`, `η ≠ O_C`, degree 0; constant over the cover only | holds; "torsion" and "finite étale cover" both needed |
| Lines 1304, 1808: the instance named for pullback of tensor powers | pinned Tau Ceti and Mathlib | `pullbackToModulesMonoidal`: 0 occurrences; `pullbackToModulesBraided`: instance `((ObjectProperty.ι _ : QuasicoherentSheaf Y ⥤ Y.Modules) ⋙ pullback f).Braided`, any `f : X ⟶ Y` | name now resolves; "strong monoidal along an arbitrary morphism" is what a braided functor instance gives |
| Line 1855: "§A1.6a supplies isotrivial abelian schemes" | AbelianSchemesAndArithmeticModuli README at this head | heading "A1.6a Isotrivial abelian schemes"; finite étale surjective `S′ → S`, `A_{S′} ≅ B ×_k S′`; names §5.0b's curve case | true |
| `Suggested.lean` | elaboration at the pins | exit 0, no output; 0 declarations; unchanged since the merge base | holds |

The rows of the previous review for untouched statements stand as in that review, of `17bb72a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.0b | AbelianSchemesAndArithmeticModuli §A1.6a | yes, at this head (README line 545) | yes: finite étale surjective `S′ → S` with `A_{S′} ≅ B_{S′}`, `B` over `k` | `S = C` a `k`-scheme, `A = G` abelian: covered; statement unchanged since `17bb72a` |
| Layer 5 Dependencies | AbelianSchemesAndArithmeticModuli §A1.6a | yes, same section | yes | the added sentence |
| Supplier contracts, "From abelian schemes and Néron models" | AbelianSchemesAndArithmeticModuli §A1.6a | yes, same section | yes | the added sentence |
| §5.0b | PELModuli §M6.3 | yes, on main (heading "The stack `𝔄_g` over `ℤ`") | yes | folder untouched by the pull request |
| §5.0b | PELModuli §M6.5 | yes, on main ("Coarse moduli spaces") | yes | untouched |
| §5.0b | PELModuli §M6.9 | yes, on main ("The Hodge bundle and the Hodge line") | yes | untouched |
| §5.0b | SchemeAndStackFoundations §0.3 | yes, on main ("Proj, base change and the relative Proj") | yes | untouched |
| §5.0b | SchemeAndStackFoundations §1.22 | yes, on main ("Quasi-coherent modules on stacks") | yes | untouched |
| §5.0b | SchemeAndStackFoundations §1.23 | yes, on main ("Moduli functors, fine and coarse moduli spaces, Keel–Mori, tame stacks") | yes | untouched |

- Change since `17bb72a`: `README.md` only, +4 −4 (lines 1304, 1606, 1808, 1855); against the merge base +5 −5; no heading, layer, item or Lean declaration removed, added or renamed (6 layers at the merge base, 6 at the head).
- Source locators checked against a text: 0. The change adds none; of the 15 seeded targets only §5.0b lies in a changed passage, and its locators (Faltings–Chai V) are unchanged and unreadable (below).
- Library declarations opened at the pin: 1 (`AlgebraicGeometry.Scheme.Modules.pullbackToModulesBraided`, `TauCeti/AlgebraicGeometry/Modules/Pullback/Monoidal/Basic.lean`).
- Cross-roadmap citations resolved: 9 rows above. Since `17bb72a`, AbelianSchemesAndArithmeticModuli changed only the title of an Illusie reference (2 lines); §A1.6a is the same.
- Automatic checks: all passed. Dependency check: `depcheck: 32 roadmaps, 129 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. `lake env lean` on `Suggested.lean`: exit 0, no output.
- Overlaps: #5417 merges cleanly with this head. #3027 now conflicts in one place, Layer 5's Dependencies paragraph (both append to it; this head's sentence on §A1.6a, #3027's citations for §§5.1a–5.1d). The description's shared-folders paragraph lists this folder as also changed by #3027 and #5417 and states that whichever merges second is rebased onto the first, so the order is stated; no remark. No cited id is dropped, none of this roadmap's ids is dropped.
- Title and description: "57 sections in seventeen roadmaps" matches the table's 17 rows; this folder gains no section and is rightly absent from the table. Its sentence under "Citations in other roadmaps" holds at this head (line 1295 and line 1304). The description has no summary block. One omission: C01.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, SlopesOfHermitianVectorBundles, ArakelovGeometryAndAbelianHeightsPartII; isotrivial abelian schemes are owned by AbelianSchemesAndArithmeticModuli §A1.6a and cited here; the integral minimal compactification is owned here (§5.0b) and only consumed by the others; nothing else shared.

Source independence: changed passages only; the 4 changed lines add two supplier pointers and correct a library name and cite no source, so 0 passages compared with 0 sources; largest share Faltings–Chai (about 42 mentions), not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–4 give the Faltings height and isogeny formula of Faltings 1983; Layer 5 the modular height on the minimal compactification of Faltings–Chai 1990; Layer 6 Bost's lower bound (Bost 1996) and finiteness via Zarhin's trick, used by FaltingsFinitenessAndIsogenyTheorems. Rests on the README's summary and references.

## Not verifiable

- Faltings–Chai, *Degeneration of Abelian Varieties* (Springer 1990), Ch. V, Propositions 2.1–2.2 and Theorems 2.3, 2.5, pp. 149–153, the locators of §5.0b: paywalled, not in the manifest (as recorded by the previous review; not requested again). The change leaves these locators as they are on `main`.

## Source issues

- none

## For the human reviewers

- Not tested: Faltings–Chai, the source this README mentions most (about 42 times), is paywalled and was not read; the change adds no source-derived wording, so no wording or arrangement comparison was due.
