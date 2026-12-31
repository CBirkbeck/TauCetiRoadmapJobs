# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #10603 at e1ea994)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `22d6af4`. Accepted: the corrected double-coset action in §1.2 and the rewritten trace compatibility in §1.5 are true as stated, checked against Skinner–Wiles pp. 27–35 and by exact coset computations for five triples `(p, a, b)`, and the two new Checks hold. There are four small corrections and no format notes, none blocking: `ϖ_p` is undefined although its reading decides whether `n_c(j)` lies in `U_c`; §1.5's Needs line omits what its new text uses; the description's errata entry misreads the source, since on the ordinary parts the trace does commute with `T₀(p)`; and one carried citation in untouched text. Nothing is left for a human to decide.

## C01 — `ϖ_p` is defined nowhere, and in §1.5 its reading decides whether `n_c(j)` lies in `U_c`

The Hecke paragraph of §1.5 (line 135) puts `n_c(j) = (1 0; ϖ_p^c j 1)` with `j` modulo `ϖ_p`, and §1.2 (line 73) puts `g = (1 0; 0 ϖ_p)`. The Conventions define only the uniformizer `ϖ` of `𝒪`, and §2.1 forms `T₀(p_v)` with a uniformizer, so a reader may take `ϖ_p` for a uniformizer at each place above p. For `F_v = ℚ₃(√3)` that reading gives `n_1(j) = (1 0; √3 j 1)`, whose lower-left entry is not divisible by 3, so it is not in `U_1` and the coset decomposition of `U_c g U_c` fails. Read as `p_p` (the rational integer p at the places above p, as in PadicFamilies §5.2 and Skinner–Wiles p. 30), every statement of the paragraph holds, and the new normality Check (line 153) already writes `p^a` for the same entries. Write `p_p`, or define `ϖ_p` once as that idele.

## C02 — §1.5's Needs line omits PadicFamilies §5.2 and §1.2, which its new text uses

The Hecke paragraph rests on the double-coset action of PadicFamilies §5.2 and cites PadicFamilies §5.2 and §5.3. The second new Check takes `g` and `N` from §1.2. The Needs line (line 159) lists §1.4, HilbertModularVarietiesAndShimuraCurves, §1.6 and a Mathlib lemma, so PadicFamilies §5.2 is reached only through §1.4 and PadicFamilies §5.3. Add `§1.2; PadicFamilies:§§5.2–5.3` to the line; this creates no cycle. PadicFamilies §5.2 now states the same `T₀(p)⁺` coset identity, so §1.5 could also cite it for that case and keep its own computation for the other generators.

## C03 — The description's errata entry calls Skinner–Wiles p. 35 wrong, but on the ordinary parts, where their `t` acts, the trace does commute with `T₀(p)`

The description's Source issues entry says the source "should be compatible with the action of `t⁺` only, since for `t = T₀(p)` the trace does not commute with `t`". Skinner–Wiles take `t ∈ T₂(V_b, 𝒪)`. On p. 34 they identify `T₂(U_a, 𝒪)` with the image of `T(U_a, 𝒪)` in `End(eH⁰(X(U_a), 𝒪))`. On those ordinary parts their statement holds.

Put `k = b − a` and `τ_{g^k}f(x) = f(x g^k)`. The identities `n_b(j) g^{i+1} = g^{i+1} n_{b−i−1}(j)` for `i < k` and `n_b(j) g^k = g^k n_a(j)` give `(T₀(p)⁺_b)^{k+m} ∘ pullback = N^k τ_{g^k} ∘ (T₀(p)⁺_a)^m`. Hence `e⁺_b ∘ pullback` kills `(1 − e⁺_a)H⁰`, and on `e⁺_aH⁰` it equals `N^k τ_{g^k} (T₀(p)⁺_a)^{−k}`. Transposing over `K`, where the weighted pairings are perfect at every level, gives `(1 − e_a) ∘ tr ∘ e_b = 0` and `tr ∘ T₀(p) = T₀(p) ∘ tr` on `eH⁰(X(U_b))`. Both then pass to `𝒪` and to every `R`.

What fails is commutation on the whole of `H⁰`: the trace does not carry `(1 − e_b)H⁰` into `(1 − e_a)H⁰`. The README is right either way, since §1.5 asserts nothing about `T₀(p)` or `e`. I would reword the entry as an ambiguity: "compatibility with `t` holds on the ordinary parts; on all of `H⁰` the trace commutes with neither `T₀(p)` nor `e`". The same misreading underlies PadicFamilies §5.5's clause that pullback need not preserve the image of `e⁺`, "nor trace the image of `e`". By this computation the trace does preserve the image of `e`. That folder has its own review.

## C04 — Untouched text: §2.16's Needs line cites two GL2AutomorphicRepresentationsAndTransfer sections without a section sign

In §2.16, line 439, the Needs line reads "GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11". The repository's tools may read ids with no sign after a bare opener as this roadmap's own, and then drop the supplier edge. Write `GL2AutomorphicRepresentationsAndTransfer §§R17.4.5 and R17.4.11`; both sections exist on main. This carries over the previous review's note and belongs in a separate pull request.

## Previous findings

- N01 (§2.16's supplier citations): not repaired. Line 439 still reads "GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11"; the change does not touch it, so it is carried as C04.
- C01 (ownership of §3.38(i)): repaired before this pull request. §3.38 and Scope and ownership are unchanged at this head.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.2 action of `T₀(p)` and `N` | `F_v = ℚ₃`, `a = 1`, `g = diag(1, 3)` | right cosets `U₁g_i`: `N = [U₁ : U₁ ∩ g⁻¹U₁g] = 3`; `ν_D(x g_i⁻¹) ≡ ν_D(x)/3`; old left-coset sum is `[U g⁻¹ U]` | holds; `N = p^d` over `F` | none |
| §1.2 locator, SW99 §3.2 p. 34 | source against README | source: `e` kills `I^D(U_a, ℤ) ⊗ R` for every 𝒪-module `R`; README: same | matches | none |
| §1.5 independence for every `V ⊆ U` | `U₂ ⊂ U₁`, p = 3, not normal | 27 cosets; `f(x x_i⁻¹)` constant on `V̄x_i` by right `V`-invariance; right `U`-translation permutes cosets | holds without normality | none |
| §1.5 `tr ∘ T₀(p)⁺ = T₀(p)⁺ ∘ tr` | `(p,a,b)` = (2,1,2), (3,1,2), (2,1,3), (3,2,3), (5,1,2) | cosets `y n_b(j) g U_b`: 16, 81, 128, 81, 625 distinct, equal to the sets `n_a(j) g y U_b` | holds | none |
| §1.5 nothing asserted for `T₀(p)`, `e` | same five triples | `y h_j U_b`: each coset p times (27 distinct of 81 at p = 3); `h_j y U_b`: 81 distinct | non-commutation on `H⁰` confirmed | none |
| §1.5 `G(U_b)`, `T(ℓ)`, `S(ℓ)` | `u = diag(2,1) ∈ U⁰₂`, p = 3 | `uU₁u⁻¹ = U₁` (kernel of `U⁰_a →` diagonal mod `p^a`); adjoint of translation by `u` is by `u⁻¹` | holds | none |
| Check: `U_b` not normal in `U_a` | p = 3 and p = 2, `(a,b) = (1,2)` | `kuk⁻¹ = (−2 1; −9 4)`: `−2 ≢ 1 mod 9`; `(−1 1; −4 3)`: `−1 ≢ 1 mod 4` | true; diagonal decides when `b ≤ 2a` | none |
| Check: `T₀(p)⁺` on a pullback | p = 3, `a = 1`, `b = 2` | `g⁻¹(1 0; 9j 1)g = (1 0; 3j 1) ∈ U₁`; sum `3·f(xg)`; §1.2's `N = 3` | true | none |
| Ordinary parts (C03) | `k = b − a`; p = 3, `(1,2)` | `g⁻¹n_2(j)g = n_1(j)`; `(T⁺_b)^{k+m}∘pullback = N^kτ_{g^k}(T⁺_a)^m`; so `(1 − e_a) tr e_b = 0` | trace preserves `e`-parts, commutes with `T₀(p)` there | C03 |
| Reading of `ϖ_p` (C01) | `F_v = ℚ₃(√3)`, `c = 1` | uniformizer: `(1 0; √3 j 1) ∉ U₁`; `p_p`: `(1 0; 3j 1) ∈ U₁` | true only for `p_p` | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | PadicFamilies §5.2 | yes, at this head | yes: `T₀(p) = [U_a(1 0; 0 p_p)U_a]`, acting by `Σ f(x g_i⁻¹)` over `⊔ U_a g_i` | action sentence added by this pull request |
| 1.2 | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.22 | yes, on main | yes: class sets, norm-factor forms (§R18.3.7) | unchanged |
| 1.5 | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.22 | yes, on main | yes: class set, integral pairing (§R18.3.5) | unchanged |
| 1.5 | PadicFamilies §5.2 (text) | yes, at this head | yes: pullback commutes with `T₀(p)` and the Hecke operators; trace with `T₀(p)⁺` | not on the Needs line (C02) |
| 1.5 | PadicFamilies §5.3 (text) | yes, at this head | yes: transition maps restrict Hecke operators along pullbacks | not on the Needs line (C02) |

- Change: 8 insertions and 6 deletions in README only (§§1.2, 1.5). Headings are identical to the merge base (62 `###`), and no layer, item or Lean declaration is removed or renumbered. Nothing changes outside the pull request's own folders and record.
- Source locators checked in the Numdam copy of SW99: p. 27 (`U(n)`: `c ≡ 0`, `a ≡ d ≡ 1`, upper right free), p. 29 ((3.1)), p. 30 (`T₀(p)` with `p_p`), p. 31 (pullback compatible with `T₀(p)`), p. 34 (`e` kills `I^D`; `T₂ = eT`), p. 35 (trace).
- Library opened at the pin, in `TauCeti/GroupTheory/DoubleCoset/WeightedPairing.lean`: `TauCeti.levelTrace`, `TauCeti.stabilizerWeightedPairing_levelTrace` and `TauCeti.heckeOperator`. Its `[UgU]` sums `f(x g_i)` over left cosets, which is the README's `[U g⁻¹ U]`. Also Mathlib `Fintype.prod_fiberwise`.
- Cross-roadmap citations resolved: 5 (table above). PotentialModularityAndCompatibleSystems §4.5 cites §§1.4–1.5 only for pairings and traces at auxiliary levels, so it is unaffected.
- Automatic checks: all passed at this head, including the targeted build and the supplier-gap check. Dependency check: `depcheck: 165 roadmaps, 1159 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 22d6af4d4e29 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: Suggested.lean is unchanged, and `lake env lean` gives four `declaration uses sorry` warnings only. The six elaborated signatures keep their hypotheses. No headline is touched, so I reran neither the padding probe nor the downstream-use check.
- Fingerprints: §§1.2 and 1.5 are recorded `strengthened`, and the check reads them so. Both change the operator or the statement required, so the kind is right. `metadata.toml` keeps `core = true`.
- Filed text: none found.

Overlap check: read PadicFamilies, ClassicalSerreModularity, GL2ModularityLifting and IntegralIwasawaTheoryPartII on main. The change adds no object. The trace–`e⁺` compatibility is stated both in PadicFamilies §5.2 and in §1.5 here, as on main before the change. PadicFamilies, earlier in the merge order, owns the `T₀(p)⁺` case (C02); this roadmap owns the general `t⁺` statement. The other three state no level trace. The two other open pull requests that change this folder (#6810, #10191) merge cleanly with this one, and no id this README cites is dropped.

Source independence: changed passages only; 5 passages compared with 1 source (SW99 pp. 29, 34, 35); the only shared wording is the forced phrase "independent of the coset representatives". No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 1's pairing and level traces define Hida's ordinary towers `M_∞` and `H_∞` and their duality, which gives the freeness of `M_∞` (Skinner–Wiles 1999, §3.2, Proposition 3.3, after Hida). Layers 4–5 hold the commutative algebra and Theorem B of Skinner–Wiles 1999. This rests on the README and SW99.

Scope: mainstream mathematics — the change corrects §§1.2 and 1.5 and adds no section, target or source; both rest on Skinner–Wiles, Publ. Math. IHÉS 89 (1999), 5–126, §3.2 (title page and pp. 27–35 read on Numdam). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- SW99 p. 28 (the slash action) and (3.1) on p. 29: the Numdam text layer garbles these formulas, and the page images could not be rendered here. The convention is confirmed by the local form on p. 30 and by p. 31's pullback compatibility, which it reproduces.

## Source issues

- **Gap** in SW99 at §3.2, p. 35: the source says `H⁺_∞` is the direct limit of the e⁺-parts `eH⁰(X(U_a), K/𝒪)⁺` but names no transition maps, and for `b > a` pullbacks do not carry these parts into one another; it should name e⁺ composed with pullback, a direct system dual to `M⁺_∞` along traces; affects nothing.

## For the human reviewers

- none
