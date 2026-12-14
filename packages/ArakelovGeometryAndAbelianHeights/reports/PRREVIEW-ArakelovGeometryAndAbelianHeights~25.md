# Review of ArakelovGeometryAndAbelianHeights (pull request #6292 at 00ef3d5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `c5d46a6`. The change points the conclusion of the Hodge-degree criterion in §5.0b ("constant after a finite étale cover") to AbelianSchemesAndArithmeticModuli §A1.6a and adds that section to the `*Needs:*` line. §A1.6a, at this head, defines exactly that notion, and its hypotheses cover a smooth proper curve over an algebraically closed field. I checked the criterion and its Check through that definition on a constant family, a family twisted by an étale double cover, the Hesse pencil, `g = 0` and characteristic `p`, and nothing failed. There is no finding. There are two small corrections: the new supplier section is missing from the supplier contracts and from Layer 5's Dependencies, and the same `*Needs:*` line names a Tau Ceti instance that has another name at the pin. There are also two format notes on untouched text. None of these blocks. One point is left for the human reviewers: the source cited most is paywalled and was not read.

## C01 — §A1.6a is recorded only on §5.0b's `*Needs:*` line, not in the supplier contracts or in Layer 5's Dependencies

A reader who wants to know what this roadmap takes from AbelianSchemesAndArithmeticModuli will look in two places: the contracts paragraph "From abelian schemes and Néron models" (line 1855) and Layer 5's Dependencies (line 1606, "AbelianSchemesAndArithmeticModuli A3/A5"). Neither mentions §A1.6a, so neither shows that the curve criterion of §5.0b now depends on it. Two changes would fix this. First, append one sentence to the contracts paragraph at line 1855, for example "Section A1.6a supplies isotrivial abelian schemes, used in the Hodge-degree criterion of §5.0b." Second, add §A1.6a to Layer 5's Dependencies, for example by appending to its last sentence "and §5.0b uses AbelianSchemesAndArithmeticModuli §A1.6a".

## C02 — The changed `*Needs:*` line of §5.0b names `AlgebraicGeometry.Scheme.Modules.pullbackToModulesMonoidal`, which the pinned libraries do not declare

Someone looking up the tensor-power comparison of §5.0b will find nothing under this name. The same name also appears in the supplier contracts ("From vector bundles, covolumes and complex geometry", line 1808). I checked it with `#check` at the pins and got "Unknown constant". The module named at line 1808, `TauCeti.AlgebraicGeometry.Modules.Pullback.Monoidal.Basic`, declares the instance `AlgebraicGeometry.Scheme.Modules.pullbackToModulesBraided`. That instance makes pullback from quasi-coherent sheaves to all modules strong symmetric monoidal, which is the fact both lines use. The name was already wrong on `main`; it now sits in a line this pull request rewrites. The fix is to replace the name with `AlgebraicGeometry.Scheme.Modules.pullbackToModulesBraided` at lines 1304 and 1808.

## N01 — Untouched text: README.md, §5.3, line 1379: the extension is written `ω_G` in a sentence that writes the Hodge line `ω̄_G`

The sentence would read more clearly with one notation for the Hodge line.

## N02 — Untouched text: README.md, §5.10, first Check, line 1597: "No power of it is principal" is not the reason §5.8 fails to apply

§5.8 also covers the `r²`-th powers of a principal line. The reason that actually settles the point is that no power of `L` is a power of a principal line: `χ(L^{⊗n}) = 2n²` is never a square `k^{2g} = k⁴`. The conclusion stands; only the stated reason should change.

## Previous findings

The previous report on this folder was of another pull request's head. It had no finding and no small correction. Its three format notes are handled as follows:

- N01 (Roy–Thunder cited without a locator in §1.5b): §1.5b does not exist at this head, so the note does not apply here.
- N02 (`ω_G` beside `ω̄_G` in §5.3): the text is still at line 1379, untouched. It is carried as N01 above.
- N03 (the reason given in the first Check of §5.10): the text is still at line 1597, untouched. It is carried as N02 above.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §5.0b Hodge-degree criterion, with "isotrivial" now read through §A1.6a | constant `E × C`, `C` of genus 1 | `ω̄ = O_C`, degree 0; §A1.6a holds with `S′ = C`, `B = E` | holds |
| same | quadratic twist of `E × C` by an étale double cover `C′ → C`, char ≠ 2, `η` the 2-torsion line | `det ω = η ≠ O_C`, `η² = O`, degree 0; constant over `C′`, not over `C` | holds; needs "torsion" rather than "trivial", and needs étale covers rather than Zariski-local constancy |
| same | Hesse pencil over `ℙ¹`, char ≠ 3: four `I₃` fibres | `e = 12`, `χ(O) = 1`, `deg ω = 1 > 0`; `j` nonconstant, so not isotrivial (first Check of §A1.6a) | hypothesis fails; conclusion fails too; consistent |
| same | `g = 0` | `G = C`, `det ω = O_C`; `B = Spec k`, which Tau Ceti's `AbelianVariety` admits (proper and geometrically integral) | holds |
| same, characteristic `p` | `k = 𝔽̄_p`, level `n ≥ 3` with `p ∤ n` | degree-0 pullback of the ample `L` contracts the classifying curve to a point of `A_{g,n}`; the level cover from `G[n]` is finite étale | an étale cover suffices, as §A1.6a requires |
| §5.0b Check (`g = 0` bullet): positive Hodge degree excludes isotriviality | `f : C′ → C` finite étale of degree `d` with `G_{C′} ≅ B × C′` | `f^*det ω` trivial, so `d · deg det ω = 0`, so degree 0; Hesse pencil (degree 1) is excluded | holds under §A1.6a |
| Headline: isogeny formula | `u = [n]` | `½ log n^{2g} − (1/[K:ℚ]) log n^{g[K:ℚ]} = g log n − g log n = 0` | consistent (untouched) |
| Headline: Bost's lower bound | `g = 1` | `−½ log(2π²) ≈ −1.491`, below the elliptic minimum `≈ −0.749` (`j = 0`, Deligne normalisation) | consistent (untouched) |
| C02: Tau Ceti instance on §5.0b's `*Needs:*` line | `#check` at the pins | `pullbackToModulesMonoidal`: unknown constant; `pullbackToModulesBraided`: `(ι ⋙ Scheme.Modules.pullback f).Braided` | stale name |
| `Suggested.lean` | elaboration at the pins | 0 declarations, so there is no `#check` comparison; exit 0, no output; unchanged since `c5d46a6` | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.0b | AbelianSchemesAndArithmeticModuli §A1.6a | yes, added at this head (README line 544) | yes: finite étale surjective `S′ → S` and `A_{S′} ≅ B_{S′}` with `B` over `k`; names §5.0b's curve case | `S = C` a `k`-scheme and `A = G` abelian are covered |
| §5.0b | PELModuli §M6.3 | yes, on main | yes: the stack `𝔄_g` over `ℤ` | unchanged by the pull request |
| §5.0b | PELModuli §M6.5 | yes, on main | yes: coarse moduli spaces | unchanged |
| §5.0b | PELModuli §M6.9 | yes, on main | yes: the Hodge bundle and line on the moduli stacks | unchanged |
| §5.0b | SchemeAndStackFoundations §0.3 | yes, on main | yes: Proj, base change and relative Proj | unchanged |
| §5.0b | SchemeAndStackFoundations §1.22 | yes, on main | yes: quasi-coherent modules on stacks as cocycle families | unchanged |
| §5.0b | SchemeAndStackFoundations §1.23 | yes, on main | yes: coarse moduli and Keel–Mori | unchanged |

- Change: `README.md` only, +2 −2, both in §5.0b. No heading, layer, item or Lean declaration is removed, added or renamed.
- Source locators checked: 0. The change adds no locator, and the Faltings–Chai V locators of §5.0b are unchanged. All 15 seeded targets lie in untouched text the change does not affect.
- Library declarations opened at the pins: `pullbackToModulesBraided` (`TauCeti/AlgebraicGeometry/Modules/Pullback/Monoidal/Basic.lean:59`), `FiniteLocallyFreeSheaf.det` (`…/VectorBundle/Determinant/LocallyConstantRank.lean:62`), `detIsoDeterminant` (same file, `:149`), `pullbackDeterminantIso` and its `_hom_app_id`/`_hom_app_comp` (`…/Determinant/Pullback.lean:75,117,134`), `Scheme.Modules.isMonoidal_isFiniteLocallyFree` (`…/VectorBundle/FiniteLocallyFree.lean:100`), and `AbelianVariety` (`…/AbelianVariety/Basic.lean:78`).
- Untouched text the change could affect: none found. The README cites none of the supplier sections the pull request alters (A3.9, A4.5, A4.12, A4.CR.7.2, A6.25, A6.37). The range citations "A1–A6" (Layer 2 Dependencies) and "A2–A4 and A6" (Layer 4 Dependencies) now also cover A1.6a and A6.41–A6.43; the dependency check finds no cycle. The consumers of §5.0b (ShimuraCompactifications, ArakelovGeometryAndAbelianHeightsPartII, FaltingsFinitenessAndIsogenyTheoremsPartII, ProjectiveModelsAndPeriodBoundsOnShimuraVarieties) see no changed statement.
- The id and placement of §A1.6a (a lettered id between A1.6 and A1.7) are a matter for the review of AbelianSchemesAndArithmeticModuli. If that review renumbers the section, both citations in §5.0b follow it.
- Automatic checks: all passed. Dependency check: `depcheck: 24 roadmaps, 108 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. `lake env lean` on `Suggested.lean`: exit 0, no output.
- Overlaps: #3027 and #5417 also change this roadmap and merge cleanly with this pull request. Both leave §5.0b identical to the merge base. No cited id is dropped, and no id of this roadmap is dropped.
- Description: its only sentence on this folder (§5.0b takes "isotrivial" from §A1.6a, with the citation added to the `*Needs:*` line) holds at this head.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles and ArakelovGeometryAndAbelianHeightsPartII. Isotriviality of abelian schemes is owned by AbelianSchemesAndArithmeticModuli §A1.6a and cited here. The integral minimal compactification is owned here (§5.0b), and FaltingsFinitenessAndIsogenyTheorems and ArakelovGeometryAndAbelianHeightsPartII only consume it. PartII's "non-isotrivial" concerns families of curves, a different object. Nothing else is shared.

Source independence: changed passages only. The 2 changed lines add a supplier pointer and cite no source, so 0 passages were compared with 0 sources. The largest share of the README's citations by mention is Faltings–Chai (about 42 mentions), ahead of Deligne's Bourbaki report (36 linked citations). No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–4 give Faltings' height and isogeny formula from Faltings 1983 (Endlichkeitssätze), §2. Layer 5 is the modular height on Faltings–Chai's (1990) minimal compactification. Layer 6 holds Bost's lower bound (Bost 1996) and finiteness via Zarhin's trick, consumed by FaltingsFinitenessAndIsogenyTheorems. This rests on the README's summary and references.

## Not verifiable

- Faltings–Chai, *Degeneration of Abelian Varieties* (Springer 1990, paywalled, not in the manifest): the locator of §5.0b's criterion (Ch. V, Propositions 2.1–2.2, pp. 149–150) was not opened. The change leaves it untouched.

## Source issues

- none

## For the human reviewers

- Not tested: Faltings–Chai, the source this README mentions most (about 42 times), is paywalled and was not read. This change adds no source-derived wording, so no wording or arrangement comparison was due.
