# Review of ArakelovGeometryAndAbelianHeights (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `c50442c`. The folder's text is the one the previous review read: §5.0b's Hodge-degree criterion takes "isotrivial" from AbelianSchemesAndArithmeticModuli §A1.6a and its `*Needs:*` line cites that section. I read §A1.6a at this head again (its statement is unchanged), recomputed the criterion and its Check on a constant family, an étale-twisted family, the Hesse pencil, `g = 0` and a family with additive reduction, and reran the dependency check and the elaboration; nothing failed, so there is no finding. The two small corrections of the previous review are not repaired and are carried, with two format notes on untouched text; none blocks. One point is left for the human reviewers: the source cited most is paywalled and was not read.

## C01 — §A1.6a is recorded only on §5.0b's `*Needs:*` line, not in the supplier contracts or in Layer 5's Dependencies

A reader who asks what this roadmap takes from AbelianSchemesAndArithmeticModuli looks in the contracts paragraph "From abelian schemes and Néron models" (line 1855) and in Layer 5's Dependencies (line 1606, "AbelianSchemesAndArithmeticModuli A3/A5 … Section 5.10 also uses … §§A1.5 and A2.4"). Neither names §A1.6a, so neither shows that the curve criterion of §5.0b now rests on it. Append one sentence to each, for example "Section A1.6a supplies isotrivial abelian schemes, used in the Hodge-degree criterion of §5.0b." at line 1855 and "Section 5.0b also uses AbelianSchemesAndArithmeticModuli §A1.6a." at line 1606.

## C02 — The changed `*Needs:*` line of §5.0b names `AlgebraicGeometry.Scheme.Modules.pullbackToModulesMonoidal`, which the pinned libraries do not declare

Someone looking up the tensor-power comparison of §5.0b finds nothing under this name: it occurs nowhere in the pinned Mathlib or Tau Ceti. The module that the supplier contracts name for it (line 1808), `TauCeti.AlgebraicGeometry.Modules.Pullback.Monoidal.Basic`, declares the instance `AlgebraicGeometry.Scheme.Modules.pullbackToModulesBraided`, which makes pullback from quasi-coherent sheaves to all modules braided monoidal: the fact both lines use. The name was already wrong on `main`; it stands in a line this pull request rewrites. Replace it by `AlgebraicGeometry.Scheme.Modules.pullbackToModulesBraided` at lines 1304 and 1808.

## N01 — Untouched text: README.md, §5.3, line 1379: the extension is written `ω_G` in a sentence that writes the Hodge line `ω̄_G`

One notation for the Hodge line would read more clearly.

## N02 — Untouched text: README.md, §5.10, first Check, line 1597: "No power of it is principal" is not the reason §5.8 fails to apply

§5.8 also covers the `r²`-th powers of a principal line, so the reason that settles the point is that no power of the line is a power of a principal line: `χ(L^{⊗n}) = 2n²` is never a fourth power `k⁴`. The conclusion stands.

## Previous findings

The previous review of this folder (at head `00ef3d5`) had no finding. The folder's text has not changed since.

- C01 (§A1.6a missing from the contracts paragraph and Layer 5's Dependencies): not repaired; lines 1855 and 1606 still do not name §A1.6a. Carried as C01.
- C02 (`pullbackToModulesMonoidal` is not a declaration at the pins): not repaired; lines 1304 and 1808 still carry the name. Carried as C02.
- N01 (`ω_G` beside `ω̄_G`, §5.3 line 1379) and N02 (the reason in the first Check of §5.10, line 1597): untouched text, unchanged. Carried as N01 and N02.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §5.0b Hodge-degree criterion, "isotrivial" read through §A1.6a | constant `E × C`, `C` of genus 1 | `det ω = O_C`, degree 0; §A1.6a holds with `S′ = C`, `B = E` | holds |
| same | twist of `E × C` by an étale double cover `C′ → C`, char ≠ 2, `η` its 2-torsion line | `det ω = η ≠ O_C`, `η² = O_C`, degree 0; constant over `C′`, not over `C` | holds; "torsion" and "étale cover" are both needed |
| same | Hesse pencil over `ℙ¹`, char ≠ 3, four `I₃` fibres | `e = 4·3 = 12`, `χ(O) = 1`, `deg ω = 1 > 0`; `j` nonconstant, so not isotrivial | hypothesis and conclusion both fail; consistent |
| same | `y² = x³ + t` over `ℙ¹`, char 0 | abelian only over `𝔾_m`; fibre at `t = 0` cuspidal (additive), so no semi-abelian `G` over `ℙ¹`; trivialised only by the ramified `t = s⁶` | outside the hypothesis; consistent with §A1.6a's second Check |
| same | `g = 0` | `G = C`, `det ω = O_C`, degree 0; `B = Spec k` | holds |
| §5.0b Check: positive Hodge degree excludes isotriviality | `f : C′ → C` finite étale of degree `d`, `G_{C′} ≅ B × C′` | `f^* det ω` trivial, so `d · deg det ω = 0`; the Hesse pencil has degree 1 | holds |
| C02: instance on §5.0b's `*Needs:*` line | search of the pinned sources | `pullbackToModulesMonoidal`: 0 occurrences; `pullbackToModulesBraided`: declared in `TauCeti/AlgebraicGeometry/Modules/Pullback/Monoidal/Basic.lean` | stale name |
| Headline: isogeny formula (untouched) | `u = [n]` | `½ log n^{2g} − (1/[K:ℚ]) log n^{g[K:ℚ]} = g log n − g log n = 0` | consistent |
| `Suggested.lean` | elaboration at the pins | exit 0, no output; 0 declarations; unchanged since the merge base | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.0b | AbelianSchemesAndArithmeticModuli §A1.6a | yes, at this head (README line 545) | yes: finite étale surjective `S′ → S` and `A_{S′} ≅ B_{S′}`, `B` over `k`; names §5.0b's curve case | `S = C` a `k`-scheme, `A = G` abelian: covered |
| §5.0b | PELModuli §M6.3 | yes, on main | yes: the stack `𝔄_g` over `ℤ` | unchanged by the pull request |
| §5.0b | PELModuli §M6.5 | yes, on main | yes: coarse moduli spaces | unchanged |
| §5.0b | PELModuli §M6.9 | yes, on main | yes: the Hodge bundle and the Hodge line | unchanged |
| §5.0b | SchemeAndStackFoundations §0.3 | yes, on main | yes: Proj, base change, relative Proj | unchanged |
| §5.0b | SchemeAndStackFoundations §1.22 | yes, on main | yes: quasi-coherent modules on stacks | unchanged |
| §5.0b | SchemeAndStackFoundations §1.23 | yes, on main | yes: coarse moduli, Keel–Mori | unchanged |

- Change: `README.md` only, +2 −2, both in §5.0b; no heading, layer, item or Lean declaration removed, added or renamed (6 layers at the merge base, 6 at the head).
- Source locators checked against a text: 0. The change adds none; of the 15 seeded targets only §5.0b is touched, and its locators (Faltings–Chai V) are unchanged and unreadable (below); the other 14 lie in untouched, unaffected text.
- Library declarations opened at the pin: 1 (`pullbackToModulesBraided`, `TauCeti/AlgebraicGeometry/Modules/Pullback/Monoidal/Basic.lean`).
- Cross-roadmap citations resolved: 7 (the table above). Since the previous head, AbelianSchemesAndArithmeticModuli changed only item labels in A6.25 ((1)–(4) to (i)–(iv)); §A1.6a's statement and Checks are the same.
- Automatic checks: all passed. Dependency check: `depcheck: 26 roadmaps, 117 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. `lake env lean` on `Suggested.lean`: exit 0, no output. No file changed outside the folders the pull request owns.
- Overlaps: #3027 and #5417 also change this roadmap; trial merges with this head are clean. No cited id is dropped and none of this roadmap's ids is dropped.
- Description: its one sentence on this folder (§5.0b takes "isotrivial" from AbelianSchemesAndArithmeticModuli A1.6a) holds at this head.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, SlopesOfHermitianVectorBundles, ArakelovGeometryAndAbelianHeightsPartII; isotrivial abelian schemes are owned by AbelianSchemesAndArithmeticModuli §A1.6a and cited here; the integral minimal compactification is owned here (§5.0b) and only consumed by the others; nothing else shared.

Source independence: changed passages only; the 2 changed lines add a supplier pointer and cite no source, so 0 passages compared with 0 sources; largest share Faltings–Chai (about 42 mentions), not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–4 give the Faltings height and isogeny formula of Faltings 1983; Layer 5 the modular height on the minimal compactification of Faltings–Chai 1990; Layer 6 Bost's lower bound (Bost 1996) and finiteness via Zarhin's trick, used by FaltingsFinitenessAndIsogenyTheorems. Rests on the README's summary and references.

## Not verifiable

- Faltings–Chai, *Degeneration of Abelian Varieties* (Springer 1990), Ch. V, Propositions 2.1–2.2 and Theorems 2.3, 2.5, pp. 149–153, the locators of §5.0b: the sources service reports the DOI as paywalled; not in the manifest. The change leaves these locators as they are on `main`.

## Source issues

- none

## For the human reviewers

- Not tested: Faltings–Chai, the source this README mentions most (about 42 times), is paywalled and was not read; the change adds no source-derived wording, so no wording or arrangement comparison was due.
