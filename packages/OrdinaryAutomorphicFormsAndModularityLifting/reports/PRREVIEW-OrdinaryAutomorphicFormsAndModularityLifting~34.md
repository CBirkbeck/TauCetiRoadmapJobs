# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #10603 at e1ea994)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `22d6af4`. Accepted: the double-coset action of §1.2 and the rewritten trace compatibility of §1.5 are true as stated, checked against Skinner–Wiles pp. 34–35, by a coset argument written out independently, and by exact matrix computations for five triples `(p, a, b)`; the two new Checks hold. There are four small corrections and no format notes, none blocking: `ϖ_p` is undefined where its reading decides whether `n_c(j)` lies in `U_c`; §1.5's Needs line omits what its new text uses; the description's errata entry overstates the source's error; and one carried citation in untouched text. Nothing is left for a human to decide.

## C01 — `ϖ_p` is defined nowhere, and in §1.5 its reading decides whether `n_c(j)` lies in `U_c`

The Hecke paragraph of §1.5 (line 135) puts `n_c(j) = (1 0; ϖ_p^c j 1)` with `j` modulo `ϖ_p`, and §1.2 (line 73) puts `g = (1 0; 0 ϖ_p)`. The Conventions define only the uniformizer `ϖ` of `𝒪`, so a reader may take `ϖ_p` for a uniformizer at each place above p. At a ramified place, say `F_v = ℚ₃(√3)`, that reading gives `n_1(j) = (1 0; √3 j 1)`, whose lower-left entry is not divisible by 3: it is not in `U_1 = U ∩ U(p)`, and the decomposition `U_c g U_c = ⊔ n_c(j) g U_c` fails. Read as the idele `p_p` of PadicFamilies §5.2 (the rational integer p at every place above p), every sentence of the paragraph holds, and the new normality Check (line 153) already writes `p^a` in the same entries. Write `p_p`, or define `ϖ_p` once as that idele.

## C02 — §1.5's Needs line omits PadicFamilies §5.2 and §1.2, which its new text uses

The Hecke paragraph of §1.5 closes by citing PadicFamilies §5.2 and §5.3 for the compatibility of pullback with `t`, and the second new Check takes `g` and `N` from §1.2. The Needs line (line 159) lists §1.4, HilbertModularVarietiesAndShimuraCurves, §1.6 and a Mathlib lemma, so an implementer scheduling §1.5 from that line does not see the two inputs. Add `§1.2; PadicFamilies:§§5.2–5.3`; no cycle results (§1.2 and §1.4 already need PadicFamilies §§5.2 and 5.3).

## C03 — The description's errata entry says the source's `t` half fails outright; on the ordinary parts it holds

The description's Source issues entry says the source "should be compatible with the action of `t⁺` only, since for `t = T₀(p)` the trace does not commute with `t`". Skinner–Wiles (p. 35) state the compatibility for `t` in the ordinary algebra `T₂ = eT` (p. 34). With `k = b − a` and `g^{−1} n_b(j) g = n_{b−1}(j)`, one gets `(T₀(p)⁺_b)^{k+m} ∘ pullback = N^k · τ_{g^k} ∘ (T₀(p)⁺_a)^m`, where `τ_{g^k}f(x) = f(x g^k)`. So `e⁺_b ∘ pullback` kills `(1 − e⁺_a)H⁰` and intertwines `T₀(p)⁺_a` with `T₀(p)⁺_b`; transposing at perfect-pairing levels, the trace maps `e_bH⁰` into `e_aH⁰` and commutes with `T₀(p)` there. What fails is commutation on all of `H⁰` (computed: for `(p, a, b) = (3, 1, 2)` the 81 cosets `y h_j U_b` give 27 classes, the cosets `h_j y U_b` give 81). The README is right either way, since §1.5 asserts nothing about `T₀(p)` or `e`. The entry would be accurate as: "compatibility with `t` holds on the image of `e` only; on all of `H⁰` the trace commutes with neither `T₀(p)` nor `e`". The clause of PadicFamilies §5.5 that the trace need not preserve the image of `e` rests on the same reading; that folder has its own review.

## C04 — Untouched text: §2.16's Needs line (README line 439) cites two GL2AutomorphicRepresentationsAndTransfer sections without a section sign

The line reads "GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11". Ids with no sign after a bare roadmap name can be read by the repository's tools as this roadmap's own and the supplier edge dropped. `GL2AutomorphicRepresentationsAndTransfer §§R17.4.5 and R17.4.11` is the form that is read correctly. The change does not touch this line; it belongs in a separate pull request.

## Previous review

The previous review read this same head and raised no finding. Its four small corrections (the reading of `ϖ_p`; §1.5's Needs line; the errata entry of the description; §2.16's citation in untouched text) are unchanged at this head and are carried above as C01–C04, each checked again.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.2 action of `T₀(p)`, index `N` | `g = diag(1, p)`, one place `ℚ_p` | `g⁻¹Mg = (a, bp; c/p, d)`: `U_a ∩ g⁻¹U_ag` = upper-right divisible by p, index p; `ν(x g_i⁻¹) = ν(x)/p` | holds; `N = p^d` over `F` | none |
| §1.2 conclusion and locator | SW99 p. 34 | source: `e` annihilates the norm-factoring ℤ-forms tensor `R`; README: same, for every 𝒪-module `R` | matches | none |
| §1.5 independence, every `V ⊆ U` | `U₂ ⊂ U₁`, p = 3 (not normal) | 27 cosets; value constant on `V̄x_i` by right `V`-invariance; right `U`-translation permutes them | holds without normality | none |
| §1.5 `tr ∘ T₀(p)⁺ = T₀(p)⁺ ∘ tr` | `(p,a,b)` = (3,1,2), (2,1,2), (2,1,3), (5,1,2), (3,2,3) | classes of `y n_b(j) g U_b`: 81, 16, 128, 625, 81, all distinct; equal as sets to `n_a(j) g y U_b` in each case | holds | none |
| §1.5 no claim for `T₀(p)`, `e` | same five triples | `y h_j U_b`: 27, 8, 64, 125, 27 classes; `h_j y U_b`: 81, 16, 128, 625, 81 | multisets differ; non-assertion is right | none |
| §1.5 `G(U_b)`, `T(ℓ)`, `S(ℓ)` | `u ∈ U⁰_b` | `U_c` is the kernel of `U⁰_c →` diagonal mod `p^c`, so `u` normalises `U_a` and `U_b`; `u⁻¹yu` again runs over `U_a/U_b` | holds | none |
| §1.5 general `t⁺` | products of generators | `t ↦ t⁺` and `t ↦ t_a` are algebra maps; the identity holds on generators | holds for `T(U_b, 𝒪)` | none |
| Check: `U_b` not normal in `U_a` | `(p,a)` = (3,1), (2,1), (5,1), (3,2) | `kuk⁻¹` = `(−2 1; −9 4)`, `(−1 1; −4 3)`, `(−4 1; −25 6)`, `(−8 1; −81 10)`; none in `U_b` | true | none |
| Check: `T₀(p)⁺` on a pullback | five triples | `g⁻¹ n_b(j) g = n_{b−1}(j) ∈ U_a` in all; sum is `p·f(xg)`; §1.2's `N = p` at one place | true | none |
| §1.4 (sampled; §1.5 rests on it) | SW99 p. 34 | source: weighted pairing, `[UgU]` adjoint to `[Ug⁻¹U]`, `t ↦ t⁺` an isomorphism, perfect pairing of `eH⁰` with `eH⁰⁺`; README: same | matches | none |
| Reading of `ϖ_p` (C01) | `F_v = ℚ₃(√3)`, `c = 1` | uniformizer: `(1 0; √3 j 1) ∉ U₁`; `p_p`: `(1 0; 3j 1) ∈ U₁` | true only for `p_p` | C01 |
| Ordinary parts (C03) | `k = b − a` | `(T⁺_b)^{k+m} ∘ pullback = N^k τ_{g^k} (T⁺_a)^m` from `n_b(j) g^{i+1} = g^{i+1} n_{b−i−1}(j)` | trace preserves the image of `e` | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | PadicFamilies §5.2 | yes, at this head | yes: `T₀(p) = [U_a (1 0; 0 p_p) U_a]` acting by `Σ f(x g_i⁻¹)` over `⊔ U_a g_i` | the action sentence is added by this pull request |
| 1.2 | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.22 | yes, on main | yes: class sets and norm-factor forms | unchanged |
| 1.5 | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.22 | yes, on main | yes: class set and integral pairing | unchanged |
| 1.5 | PadicFamilies §5.2 (in the text) | yes, at this head | yes: pullback commutes with `T₀(p)`; trace with `T₀(p)⁺` | not on the Needs line (C02) |
| 1.5 | PadicFamilies §5.3 (in the text) | yes, at this head | yes: transition maps of the Hecke algebras along pullbacks | not on the Needs line (C02) |

- Change read: 8 insertions and 6 deletions in README only (§§1.2 and 1.5); no heading, layer, item or Lean declaration removed, renumbered or added. Outside the pull request's own folders and record file: no change.
- Source locators checked in the Numdam copy of SW99: p. 34 (projector kills norm-factoring forms; pairing; adjoints; `T₂ = eT`) and p. 35 (trace, its stated compatibility, `M_∞`), SW99 lines 1025–1093. Sampled targets falling in changed or affected text: 1.4 (affected), checked; the others lie in untouched text.
- Cross-roadmap citations resolved: 5 (table above). PadicFamilies §5.5 at this head forms `M_∞` from `eH⁰(X(U_a), 𝒪)⁺` along traces, which is the map §1.5 states.
- Automatic checks: all passed at this head, including the targeted build and the supplier-gap check. Run again: `depcheck: 165 roadmaps, 1159 edges, 0 problem(s)`; `sections: 0 finding(s) against 22d6af4d4e29 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: Suggested.lean is unchanged by the pull request; `lake env lean` gives four `declaration uses sorry` warnings and nothing else. No headline is touched, so the one-tactic probe and the downstream-use check were not repeated.
- Fingerprints: §§1.2 and 1.5 are recorded `strengthened` and read so. §1.2 changes the operator, §1.5 the statement required; neither is a rewording, so the kind is right. `metadata.toml` keeps `core = true`.
- Filed text: none found.

Overlap check: read PadicFamilies, ClassicalSerreModularity, GL2ModularityLifting and IntegralIwasawaTheoryPartII; the change adds no object. The compatibility of the trace with `T₀(p)⁺` and `e⁺` stands in PadicFamilies §5.2 and in §1.5 here, as on main before the change; PadicFamilies, earlier in the merge order, owns the case at p, and §1.5 owns the statement for every `t⁺` (C02 asks for the citation). The two other open pull requests that change this folder merge cleanly with this one, and no id this README cites is dropped.

Source independence: changed passages only; 5 passages compared with 1 source (SW99 pp. 34–35), none shared beyond the forced phrase "independent of the coset representatives"; no layer added, removed or reordered, so the arrangement was not compared.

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
