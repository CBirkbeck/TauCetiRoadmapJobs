# Review of SchemeAndStackFoundations (pull request #8589 at fc80de9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `ee1648f`. Accepted. The one added section, §4.26, is correct as stated. It covers pointed Bertini over an infinite field (p), Poonen's Bertini theorem with Taylor conditions (q) and pointed Bertini over a finite field (p′). Every Poonen 2004 locator was read at its page, the routes of (p) and (p′) were checked step by step, and all five Checks were recomputed. There are three small corrections and one format note, none blocking. The corrections are the empty-scheme convention that (q) needs when `m = 0`, two inputs of the route of (q) that its *Needs:* line omits, and the §4.26 id that three other open pull requests also add. Nothing is left for a human beyond final approval.

## C01 — For `m = 0` the formula in (q) holds only if the empty scheme counts as smooth of dimension `−1`, and §4.26 does not say so

When `U` is zero-dimensional, "`H_f ∩ U` smooth of dimension `m − 1`" can only mean `H_f ∩ U = ∅`. An implementer who reads it any other way states a different theorem. Take `Y` a single rational point, `Z = ∅`, `T = {0}`. The formula gives `ζ_U(1)⁻¹ = 1 − q⁻¹`, which is the density of forms not vanishing at the point. If no scheme is taken to be smooth of dimension `−1`, the set is empty and the density is `0`. With natural-number subtraction (`m − 1 = 0`) the condition holds for every `f`, since a closed subscheme of a finite étale scheme is étale, and the density is `1`. Poonen states the convention in Remark 1 after Theorem 1.1 (p. 2). After the statement of (q), add: "(the empty scheme counts as smooth of every dimension, so for `m = 0` the condition is `H_f ∩ U = ∅`)".

## C02 — The *Needs:* line of §4.26 lists only §4.13, which (p) uses; the route of (q) rests on two inputs it does not name

An implementer scheduling (q) from its *Needs:* line is not told what Poonen's sieve rests on. Lemma 2.2 (p. 4) applies Lemma 2.1(a), whose proof is the vanishing of `H¹(ℙ^N, I_Y(d))` for `d ≫ 1`, that is Serre vanishing (§2.6, `ample_serre_vanishing`). The proof of Lemma 2.4 (p. 5) uses the bound `#U(𝔽_(q^e)) ≤ c·q^(e·m)`, from Lang–Weil. The same bound makes the product `ζ_U(m + 1)` in the statement converge. No section of this roadmap states that bound. Its owner elsewhere, SieveMethodsAndPrimePatterns §5.4, cannot be cited: this README says that roadmap's Lang–Weil estimate rests on §0.8. Add §2.6 to the *Needs:* line, and name the bound in the route of (q) as a step of its proof (from the proof of Lemma 2.4, p. 5; it follows from Noether normalization on a finite affine cover).

## C03 — Three other open pull requests also add a §4.26 to Layer 4

Each adds a different §4.26 after §4.25:

- #7690 (ResolutionInPositiveCharacteristic): ideal sheaves monomial along a strict normal crossings support.
- #7915 (TwistedBundlesAndHermitianPencilsPartII): the embedding of a blow-up by generators of its centre, followed by a §4.27.
- #8268 (TwistedBundlesAndHermitianPencilsPartV): deformation with fixed determinant.

The second to merge renumbers its addition and its citations. For this pull request the citations to renumber are:

- DivisorClassesOnSurfacesOverFiniteFieldsPartII: §3.9 (route, *Needs:*, Dependencies), its scope paragraph and its supplier contracts.
- NeronModelsAndSemistableAbelianVarieties §3.15: route and *Needs:*.

## N01 — The addition adds no entry to this roadmap's References or Downstream consumers

Poonen 2004 is cited only inline in §4.26. The References list has Poonen 2017 and Poonen–Stoll 1999 but not this paper. Downstream consumers records the users of §§4.12a and 4.23–4.25, but does not say that NeronModelsAndSemistableAbelianVarieties §3.15 and DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.9 use §4.26. One line in each list would keep them complete.

## Verified sound

| statement | instances tried | values computed (README side / other side) | result | change |
|---|---|---|---|---|
| §4.26 (p) and its Check 1 | `X = ℙ¹`, `L = O(1)`, `n = 2` | `V = l·H⁰(O(1))`, dim 2 = dim of sections of `O(2)` vanishing at `x`; general member `x + y`, `y ≠ x`, reduced | holds | none |
| (p): smooth at `x` iff `ds(x) ≠ 0` | `ℙ²`, `x = [0:0:1]`, `s = x₀x₂`, `s = x₀x₁` | `ds(x) = x₂(x)·dx₀ ≠ 0`: one line through `x`, smooth; `x₀x₁`: `ds(x) = 0`, node at `x` | criterion correct (rational point, regular ⇔ smooth) | none |
| (p): hypotheses | `k = 𝔽_q`; `dim X = 0`; `n = 1` on a quadric surface | finite `k`: dense open may lack rational points (Poonen Thm 3.1); `m_x/m_x² = 0`; projection from `x` contracts the two lines through `x` | each hypothesis is used by the route | none |
| (p): route, immersion | Segre ∘ (`φ₁`, `φ₂`) on `X ∖ {x}` | hyperplane `{Σ w₁⊗w₂ : Σ w₁(z)w₂(z) = 0}` = Segre image; graph closed, `id × φ₂` immersion | immersion; Stacks 0FD6 needs only `X` smooth, `V` generating, `φ` immersion | none |
| (q) against Poonen Thm 1.2 (p. 2) | clause by clause | `Y` quasi-projective, `Z` finite, `U` smooth dim `m ≥ 0`, `T`, restriction to `Z` via `x_j^(−d)`, `μ = #T/#H⁰·ζ_U(m+1)⁻¹`: identical | matches | none |
| (q), `m = 0` | `Y` = one 𝔽_q-point, `Z = ∅`, `T = {0}` | formula `1 − q⁻¹`; true density `1 − q⁻¹` only if `∅` is smooth of dim `−1`; else `0` or `1` | convention needed | C01 |
| (q), `N = 0` | `ℙ⁰`, `Z = ∅` | `S_d = 𝔽_q·x₀^d`; `f ≠ 0` gives `H_f = ∅`: `(q−1)/q = ζ_pt(1)⁻¹` | holds | none |
| Check 2 of §4.26 | `Z = ∅`, `T = {0}` | `#T/#H⁰ = 1/1`; gives `ζ_U(m+1)⁻¹`, Poonen Thm 1.1 (p. 2) | holds | none |
| Check 3 of §4.26 | `Y = ℙ¹`, `Z` = first-order nbhd of `x` | `#H⁰ = q²`, `#T = q − 1`, `ζ_𝔸¹(2)⁻¹ = 1 − q⁻¹`; `μ = (q−1)²/q³ = (1/q)(1−1/q)(1−1/q)` | holds | none |
| (p′) via (q), Check 4 | `X ⊂ ℙ^N` of dim `r`; conic `N = 2`, `r = 1`; `r = 0` | `#H⁰ = q^(N+1)`, `#T = q^N − q^(N−r)`; conic `(q²−q)/q³ > 0`; `r = 0`: `#T = 0` | positive density ⇒ every large degree; matches | none |
| Check 5 against Poonen Thm 3.1 (p. 9) | `N ≥ 2`, `d ≥ 1` | source: smooth projective geometrically integral hypersurface, every `f ∈ S₁ ∪ … ∪ S_d` fails; README same | matches | none |
| route of (q) | Lemma 2.2 (p. 4), Lemmas 2.4, 2.6 (pp. 5–6) | low degree: product of local densities; medium: `μ ≤ c·q^(−r)/(1 − q⁻¹)`; high: `μ = 0` | locators right; Serre vanishing and point bound unnamed | C02 |
| NeronModels §3.15 (a′) iterating (p′) | zero scheme `Y ∋ x`, `L` on `Y`, `dim Y ≥ 1` | `Y` smooth projective, `L` restricted to `Y` very ample, `x ∈ Y(F)`, geometric connectedness from §3.15's vanishing | hypotheses of (p′) met at each step | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.26 (p) | §4.13 `bertini_smoothness` (this roadmap) | yes | yes: linear system generating, morphism an immersion, smooth `X` | applied to `X ∖ {x}`; Stacks 0FD6 read |
| DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.9 | SchemeAndStackFoundations §4.26 (p′) | yes | yes | finite field, degrees chosen step by step |
| NeronModelsAndSemistableAbelianVarieties §3.15 | SchemeAndStackFoundations §4.26 (p), (p′) | yes | yes | `n ≥ max(2, m₀)` within "every `n ≥ 2`" and "every large `n`" |

Downstream use: a curve through `x` cut by successive sections over a finite field (NeronModels §3.15 (a′), for DivisorClassesPartII §3.9 (a)), 6 clauses:
- `X` smooth projective geometrically connected over a finite `F` → standing hypothesis of §4.26;
- `x ∈ X(F)` → standing hypothesis;
- sections of `L^n` for every large `n` → (p′);
- vanishing at `x` → (p′);
- zero scheme smooth of pure dimension `d − 1` → (p′);
- iteration on `Y` → `L|_Y` very ample, with `Y` geometrically connected by SchemeAndStackFoundations §2.6 in §3.15's route.

Over infinite fields the same chain uses (p).

Overlap check: I read the scope of the six roadmaps below. Only LefschetzPencilsAndVanishingCycles shares an object, and §4.26 is its owner.
- PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII: no Bertini statement.
- LefschetzPencilsAndVanishingCycles: §3.10 quotes, from the source, Poonen's Theorem 1.2 for a surface and a form not vanishing at one point. That is a special case; the general statement's owner is SchemeAndStackFoundations §4.26, which comes earlier.
- LefschetzPencilsAndVanishingCyclesPartII: cites Poonen Cor. 3.4 and owns nothing shared.
- ArakelovGeometryAndAbelianHeightsPartII: its normal-sections contract is a different object.

- Source locators checked against the text: 5 of Poonen 2004 (arXiv v1, cached), namely Thms 1.1 and 1.2 (p. 2), Lemma 2.2 (p. 4), Lemmas 2.4 and 2.6 (pp. 5–6) and Thm 3.1 (p. 9), plus Remark 1 (p. 2) and §3.3 (p. 10). Also Stacks Lemma 33.47.3 (0FD6) behind §4.13. Venue Ann. of Math. (2) 160 (2004) 1099–1127, from the arXiv record; Poonen's errata list has nothing on Theorem 1.2.
- Library: pinned Mathlib and Tau Ceti searched for Bertini, Segre and Poonen. Only `TauCeti/Geometry/Manifold/Projectivization/GenericHyperplane.lean` (differential-topological hyperplane Bertini) and a docstring in `Morphisms/Smooth/SameFieldCurve.lean`; neither states (p), (q) or (p′).
- Cross-roadmap citations resolved: 3 citations of §4.26 (DivisorClassesPartII §3.9; NeronModels §3.15 (p), (p′)). No roadmap on main cites a §4.26 of this roadmap, and no other open pull request adds a Bertini statement here.
- Automatic checks: dependency check 0 problems (113 roadmaps, 528 edges); section check 0 findings against `ee1648f`. My gate run under this folder's name passes every counter except the check for changes outside the folder. Its three hits are all in DivisorClassesOnSurfacesOverFiniteFieldsPartII, the new roadmap this pull request adds as its own.
- Elaboration: `lake env lean` on `Suggested.lean`, which the pull request leaves unchanged, exits 0 with 66 `sorry` warnings and no other message. §4.26 adds no Lean declaration; its three names are in italics, as in §4.13.
- Record and placement: 54 insertions, 0 deletions, no layer or item removed. The section is appended after §4.25, before Layer 4's Examples, and 4.26 is the next free id; the base README's "de Jong, §§4.22–4.28" is a source range. No hidden characters, HTML or links.
- Seeded sample: none of its 15 targets lies in or is affected by the changed text, so none was checked in this review of the change. The pull request's sentence on supplier additions matches the change to this folder.
- Filed text: none found.

Source independence: changed passages only. Five passages of §4.26 were compared with Poonen 2004: the statement of (q), the route of (q), Checks 2 and 5, and the route of (p′). The route of (p) was compared with Stacks 0FD6. The longest shared run is 5 words and is forced by the formula ("smooth of dimension m ≥ 0"). Largest share: Poonen 2004, 5 of 5 locators. Arrangement not compared (no layer added, removed or reordered).

Research link: §4.26 states Poonen's Bertini theorem with Taylor conditions (Poonen 2004). The pull request's own roadmaps use it to cut curves through a rational point over finite fields, toward finiteness of `Ш(A/K)` and the Birch–Swinnerton-Dyer formula over global function fields (DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.9). This rests on §4.26, the consumer README and Poonen 2004 §3.3.

Scope: mainstream mathematics — §4.26 states Poonen, Bertini theorems over finite fields, Ann. of Math. (2) 160 (2004), 1099–1127, Theorem 1.2 (venue from the arXiv record's journal reference); (p′) is Katz's question Poonen answers there (§3.3, p. 10); (p) follows from §4.13 (Stacks 0FD6). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none: every locator in the changed text was read in the cached arXiv v1, whose numbering the section cites.

## Source issues

- none

## For the human reviewers

- none
