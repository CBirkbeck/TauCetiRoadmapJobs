# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #10603 at fa9c406)
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `e1ea994`, and of the title and description against this head. Accepted: §§1.2 and 1.5 now define `p_p` as the idele with the rational integer p at every place above p, under which `n_c(j)` lies in `U_c` also at ramified places, and §1.5's Needs line lists §1.2 and PadicFamilies §§5.2–5.3; the description's errata entry and its account of PadicFamilies §5.5 agree with the head. No finding; one small correction, in untouched text and not blocking; no format notes. Nothing is left for a human to decide.

## C01 — Untouched text: §2.16's Needs line (README line 439) cites two GL2AutomorphicRepresentationsAndTransfer sections without a section sign

The line reads "GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11". Ids with no sign after a bare roadmap name can be read by the repository's tools as this roadmap's own and the supplier edge dropped. `GL2AutomorphicRepresentationsAndTransfer §§R17.4.5 and R17.4.11` is the form that is read correctly. The pull request does not touch this line; it belongs in a separate pull request.

## Previous findings

- The previous report raised no finding (no R item). Its small corrections:
- C01 (reading of `ϖ_p`) — repaired: §1.2 has "`g = (1 0; 0 p_p)`, where `p_p` is the idele with component the rational integer `p` at every place above p and 1 elsewhere"; §1.5 has "`p_p` as in §1.2".
- C02 (§1.5 Needs) — repaired: "*Needs:* §1.2; §1.4; PadicFamilies:§§5.2–5.3; HilbertModularVarietiesAndShimuraCurves:§§R18.3.1–R18.3.22; §1.6; …"; no cycle results.
- C03 (errata entry of the description) — repaired: "compatibility with `t` holds on the image of `e` only, since on all of `H⁰` the trace commutes with neither `T₀(p)` nor `e`".
- C04 (§2.16 citation, untouched text) — not repaired, and not this pull request's text: carried as C01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.2 `g = (1 0; 0 p_p)`, index `N` | `F_v = ℚ_p`; `F_v = ℚ₃(√3)` | `g⁻¹(a b; c d)g = (a, pb; c/p, d)`: `U_a ∩ g⁻¹U_a g` = upper right divisible by p; index `#(𝒪_v/p)` = p, resp. 9; `N = p^d`; `ν_D(g) = p_p` | holds; `N` a positive power of p | none |
| §1.5 `n_c(j) = (1 0; p_p^c j 1) ∈ U_c` | `ℚ₃(√3)`, `c = 1`, `j` mod 3 | lower left `3j`, divisible by `p^c = 3`; 9 residues `j` = index of `U_c ∩ gU_cg⁻¹` (lower left ≡ 0 mod `p^{c+1}`) in `U_c` | in `U_c`; decomposition `U_c g U_c = ⊔ n_c(j) g U_c` has the right count | none |
| §1.5 "same computation at one place" for `T₀(p_i)⁺` | `g_i = diag(1, ϖ_i)` at a ramified place | `g_iU_cg_i⁻¹ ∩ U_c`: lower left ≡ 0 mod `p^cϖ_i`; representatives `(1 0; p^c j 1)`, `j` mod `ϖ_i`, in `U_c` | holds with `p^c`, not `ϖ_i^c`, in the entry | none |
| §1.5 Needs: §1.2 | second new Check | takes `g` and `N` from §1.2; §1.2 needs PadicFamilies §5.2, HMV R18.3, §1.6 only | no cycle (section check: 0 findings) | none |
| Description: trace on the image of `e` (PadicFamilies §5.5) | `b ≥ a ≥ 1` | `U_b` normal in `U_a ∩ U⁰_b`, so that trace commutes with `T₀(p)`; `e` lands in pullbacks; `[U_a : U_a ∩ U⁰_b]` = `#(p^a𝒪/p^b𝒪)` = `p^{d(b−a)}` | description and head agree; consistent with the previous C03 | none |

The rows of the previous review for untouched statements stand as in the previous review, of `e1ea994`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | PadicFamilies §5.2 | yes, at this head | yes: `T₀(p) = [U_a (1 0; 0 p_p) U_a]`, `p_p` the rational integer p at every `v ∣ p`, action `Σ f(x g_i⁻¹)` over `⊔ U_a g_i` | same definition of `p_p` as the new sentence |
| 1.2 | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.22 | yes, on main | yes | unchanged |
| 1.5 | PadicFamilies §5.2 | yes, at this head | yes: pullback commutes with `T₀(p)`, trace with `T₀(p)⁺` and `e⁺`; the same `n_c(j)` | now on the Needs line |
| 1.5 | PadicFamilies §5.3 | yes, at this head | yes: transition maps of `T₂` along pullbacks, compatible with `e` | now on the Needs line |
| 1.5 | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.22 | yes, on main | yes | unchanged |

- Change read: 3 insertions and 3 deletions in README (§§1.2 and 1.5: the definition of `p_p`, the Needs line); no heading, layer, item or Lean declaration removed, renumbered or added. Outside the pull request's own two folders and its record file: no change.
- Source locator of the sampled target 1.5 read again: SW99 §3.2, printed p. 35 (Numdam PDF page 32), the trace map and its independence for `U_b ⊆ U_a`, SW99 lines 1065–1078. The other sampled targets lie in untouched text.
- Cross-roadmap citations resolved: 5 (table above).
- Automatic checks: all passed at this head, including the targeted build and the supplier-gap check. Run again: `depcheck: 163 roadmaps, 1135 edges, 0 problem(s)`; `sections: 0 finding(s) against 22d6af4d4e29 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on Suggested.lean, unchanged by the pull request, gives four `declaration uses sorry` warnings and nothing else. No statement of it is touched; the one-tactic probe was not repeated.
- Fingerprints: §§1.2 and 1.5 are recorded `strengthened` and read so (4 transitions over the two roadmaps, 0 problems); neither is a rewording against main. `metadata.toml` keeps `core = true`.
- Title and description read against this head: every sentence on this folder and on PadicFamilies §§5.2 and 5.5 agrees with the files (the Needs additions, `p_p`, the factor `p^{d(b−a)}`, the twisted maps, four `strengthened` units, both Suggested.lean untouched); nothing the change does is left unstated.
- Filed text: none found.

Overlap check: read PadicFamilies, ClassicalSerreModularity, GL2ModularityLifting and IntegralIwasawaTheoryPartII; the change adds no object. PadicFamilies §5.2 owns the compatibility at p, §1.5 here the statement for every `t⁺`, and now cites it. The two other open pull requests that change this folder merge cleanly with this one, and no id this README cites is dropped.

Source independence: changed passages only; 2 passages compared with 1 source (SW99 p. 35), none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 1's pairing and level traces carry the duality between the ordinary towers `M_∞` and `H_∞` and Hida's freeness (Skinner–Wiles 1999, §3.2, Proposition 3.3), inputs to the residually reducible modularity lifting theorems of Skinner–Wiles 1999; rests on the README and SW99.

Scope: mainstream mathematics — the change corrects §§1.2 and 1.5 and adds no section, target or source; both rest on Skinner–Wiles, Publ. Math. IHÉS 89 (1999), 5–126, §3.2 (title page and pp. 27–35 read on Numdam). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- SW99 (3.1), p. 29, and the slash action on p. 28: the text layer of the Numdam copy garbles the formulas, so the convention `Σ f(x g_i⁻¹)` over right cosets was not read off the page. It is the one under which pullback commutes with `T₀(p)`, which p. 31 and PadicFamilies §5.3 require.

## Source issues

- **Gap** in SW99 at §3.2, p. 35: the source says the trace between levels is compatible with the actions of `t` and `t⁺` for `t` in the ordinary Hecke algebra, without saying on which module; it should restrict the `t` half to the image of `e`, since on all of `H⁰` the trace commutes with neither `T₀(p)` nor `e`; affects nothing.

## For the human reviewers

- none
