# Review of DeligneWeightsAndPurity (pull request #9167 at 53ac7d2)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 19 changed lines since `7a5aaec`. The change adds one section, §0.20, at the end of Layer DWP.0. I checked its three clauses, its four Checks and its route by computation, its 17 library names at the pins, and its five source locators against the texts. Every clause and every Check is true. One finding blocks (P2): clause (v), the cardinality bound through a dense subset with its consequence `#ℂ_p = 𝔠`, is used nowhere in this roadmap. PerfectoidSpaces §P6.2 on main already owns the case of that bound for completions, and the pinned libraries already give `#ℂ_p = 𝔠` in one term. There is one format note and no small correction. One question is left for the maintainers: this roadmap carries clauses (vi) and (vii), which no roadmap uses.

## R01 (P2) — Clause (v) of §0.20 puts in this roadmap a topological bound it never uses, whose case for completions PerfectoidSpaces §P6.2 already owns

After the merge, two roadmaps on main would plan the same sequence argument (Scholze, *Étale cohomology of diamonds*, Remark 4.3):
- PerfectoidSpaces §P6.2 states it for the completion of a first-countable Hausdorff uniform additive group, as `completion_cardinality_bound`, which its `Suggested.lean` declares;
- §0.20(v) (line 428) states it for every first-countable Hausdorff space.

The route of §0.20 (line 430) says this itself: "(v) gives the bound of PerfectoidSpaces §P6.2 (completion cardinality)". Nothing else in this README mentions `ℂ_p` or first countability; every occurrence is inside §0.20. So the clause serves only its consumer, whose sole use of it is `#ℂ_p = 𝔠` (GlobalAndLocalRegisters 1.1(c) and (f)). That fact is already available in two ways:
- **From PerfectoidSpaces §P6.2.** Take `G = ℚ̄_p`, a normed field and hence a first-countable Hausdorff uniform additive group; Mathlib defines `PadicComplex` as its completion. With `A = G` and `λ = 𝔠`, §P6.2 gives `#ℂ_p ≤ 𝔠^ℵ₀ = 𝔠`.
- **From the pinned libraries.** The term `le_antisymm (TauCeti.mk_le_continuum_of_secondCountableTopology ℂ_[p]) (continuum_le_cardinal_of_nontriviallyNormedField ℂ_[p])` elaborates as a proof of `#ℂ_[p] = 𝔠`. Second countability comes from Tau Ceti's instance `PadicComplex.separableSpace`.

The smallest change would be to remove clause (v) from §0.20 and retitle the section. That means removing:
- the statement of (v);
- the `ℂ_p` sentences of the route;
- the sentence on PerfectoidSpaces §P6.2;
- the last two Checks (lines 436–437).

The sentence on an isomorphism `ℂ ≅ ℂ_p` extending two embeddings would then take `#ℂ_p = 𝔠` from the pinned term above. GlobalAndLocalRegisters 1.1 would take `#ℂ_p = 𝔠` from the same declarations, or from PerfectoidSpaces §P6.2. If the bound for spaces is wanted as a target, it belongs at the end of PerfectoidSpaces Layer P6, beside the completion bound it generalises.

## N01 — §0.20's sources and library names are not carried into the roadmap's lists

The two works it cites (Scholze's *Étale cohomology of diamonds*, arXiv:1709.07343v4, and the Stacks project) are not entries of `## References`. The 17 Mathlib and Tau Ceti declarations named in its route are not under `### From Mathlib and Tau Ceti`, where the other sections of Layer DWP.0 link theirs. Entries there would let a reader resolve them as for §0.5.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| (v) `#Y ≤ (#D)^ℵ₀`, `Y` first-countable Hausdorff, `D` dense | `ℝ ⊇ ℚ`; `D = ∅`; finite `D`; indiscrete `Y`; `βℕ ⊇ ℕ` | `𝔠 = ℵ₀^ℵ₀`; `Y = ∅`, `0 ≤ 0`; `Y = D`; `2^𝔠 > 1^ℵ₀ = 1`; `2^𝔠 > ℵ₀^ℵ₀ = 𝔠` | true; both hypotheses needed |
| (v) consequence `#ℂ_p = 𝔠` | `p = 2, 3` | `#ℚ̄_p = 𝔠`, `𝔠^ℵ₀ = 𝔠 ≥ #ℂ_p ≥ 𝔠`; pinned one-term proof elaborates | true; already at the pin (R01) |
| (v) against PerfectoidSpaces §P6.2 | `G = ℚ̄_p`, `A = G`, `λ = 𝔠` | §P6.2: `#ℂ_p ≤ 𝔠^ℵ₀ = 𝔠`; (v): the same bound | same object, two owners (R01) |
| (vi) isomorphism over `K` ⇔ equal transcendence degrees | `ℚ̄` vs closure of `ℚ(x)`; `𝔽̄_p, 𝔽̄_p` over `𝔽_p`; `ℤ` into `ℂ`, `ℂ_p` | `0 ≠ 1`, none; `0 = 0`, exists; `𝔠 = 𝔠`, exists | true |
| (vi) cardinal clause `κ > max(#K, ℵ₀)` ⇒ degree `κ` | `K = ℚ`, `κ = 𝔠`; `K = ℂ`, `κ = 2^𝔠`; `K = ℚ`, `κ = ℵ₀` | `max(#K, #s, ℵ₀) = κ` forces `#s = κ`; at `κ = ℵ₀` degree 0 or 1 | true; strictness needed |
| (vii) `z` fixed ⇔ `z^q ∈ k` | `ℚ ⊂ ℂ`, `z = π`, `√2`; `k = 𝔽_p(t)`, `z = t^(1/p)`; char 2, `z⁴ = t` | `π ↦ π+1`; `√2 ↦ −√2`; fixed, `∉ k`; `q = 4`, fixed | true |
| (vii) fixed field `= k` ⇔ `k` perfect | `𝔽_p ⊂ 𝔽̄_p`; `𝔽_p(t)`; `k = L` | fixed field `𝔽_p`; `t^(1/p)` extra; `L` | true |
| Check 1 (two countable closures) | `K = ℚ` | degrees `0`, `1`; `κ = ℵ₀`, not `> ℵ₀` | true; tests strictness |
| Check 2 (`t^(1/p)`) | `k = 𝔽_p(t)` | `(t^(1/p))^p = t ∈ k`, not a `p`-th power in `k` | true |
| Check 3 (`ℝ`, `ℚ`) | `D = ℚ` | `#ℝ = 2^ℵ₀ = ℵ₀^ℵ₀` | true |
| Check 4 (indiscrete space) | more than `𝔠` points | basis `{Y}`; `{y}` dense; `1^ℵ₀ = 1` | true; tests Hausdorff |
| Route: `ℂ ≅ ℂ_p` extending two embeddings of a countable field | `K = ℚ(i)` | `#ℂ = #ℂ_p = 𝔠 > ℵ₀`; both algebraically closed (`PadicComplex.isAlgClosed`) | true |

- Source locators checked against the text: 5. Scholze, arXiv:1709.07343v4, Remark 4.3, printed p. 20, gives the ring case, by Cauchy sequences. The Stacks project's Fields chapter gives Lemma 9.26.3 (Tag 030F), 9.10.5 (09GU), 9.10.6 (09GV) and 9.27.3 (030M), each as cited. The seeded sample lies outside the changed and affected passages; no passage cites §0.20.
- Library declarations: all 17 named in §0.20 resolve by `#check` at the pins. Examples: Mathlib `mem_closure_iff_seq_limit` (`Mathlib/Topology/Sequences.lean`) and `IsTranscendenceBasis.lift_cardinalMk_eq_max_lift` (`Mathlib/RingTheory/AlgebraicIndependent/RankAndCardinality.lean`); Tau Ceti's `TauCeti/FieldTheory/IsAlgClosed/Embedding.lean`, `TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean` and `TauCeti/FieldTheory/Normal/FixedField.lean`. Neither library states (v), (vi)'s cardinal clause beyond a countable `K`, or (vii) beyond a perfect `k`.
- Record: comparing the merge base with this head, 0 layers or items are removed, renumbered or retitled; 19 lines are inserted and 0 deleted; no Lean declaration changes. The other open pull requests changing this folder (#6810, #7284) merge cleanly with this one, and no cited id is dropped.
- Dependency check: `depcheck: 154 roadmaps, 804 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7a5aaec87197 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean`: exit 0, 5 warnings, all `declaration uses sorry`. Changes outside the folder are only to `GlobalAndLocalRegisters`, this pull request's own.
- Downstream use: `#ℂ_p = 𝔠` for every prime `p` (GlobalAndLocalRegisters 1.1(c), (f), the only use of §0.20), 3 clauses: `ℂ_p` → Mathlib `PadicComplex`; `≤ 𝔠` → §0.20(v) with §0.5(iii), or Tau Ceti `PadicComplex.separableSpace` with `TauCeti.mk_le_continuum_of_secondCountableTopology`; `≥ 𝔠` → Mathlib `continuum_le_cardinal_of_nontriviallyNormedField`.
- Headline theorems and `Suggested.lean`: unchanged by this pull request; not re-reviewed.
- Filed text: none found.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.20 | §0.5 (this roadmap), clause (iii) | yes | yes: `#ℚ_ℓ = #ℚ̄_ℓ = 𝔠` | own section, on the needs line |
| 0.20 | PerfectoidSpaces §P6.2 | yes, on main | not used: a remark in the route | the overlap of R01 |

Overlap check: I read LefschetzPencilsAndVanishingCycles, EtaleDualityAndPerverseSheaves and WeightsInEtaleCohomology on main, and none states anything of §0.20. By object, two roadmaps share something with §0.20:
- PerfectoidSpaces (main) shares the completion case of (v); its owner is PerfectoidSpaces §P6.2 (R01).
- BelyiMaps §10.5 (main) states the case `L = ℂ` of (vii), which Tau Ceti proves (`TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`), so there is no second owner.

Source independence: changed passages only; 7 passages of §0.20 (three statements, their routes, the Checks) compared with 2 sources (Scholze, Remark 4.3; Stacks, Fields Lemmas 9.10.5, 9.10.6, 9.26.3, 9.27.3); no wording shared. The largest share in §0.20 is the Stacks project's, 4 of 5 locators. No layer was added, removed or reordered, so the contents were not compared.

Research link: the headline targets are Deligne's Weil II purity and direct-image theorems (Deligne 1980), reached through Laumon's curve argument (Laumon 1987). The README cites Payne–Willwacher (2021) and Bergström–Faber–Payne (2022) on the cohomology of moduli spaces of curves for its weight spectral sequence (§8.24 onward). This rests on the README's sources and on WII.

Scope: mainstream mathematics — the headline targets are in Deligne, Publ. Math. IHÉS 43 (1974) and 52 (1980), and Laumon, Publ. Math. IHÉS 65 (1987), verified from the cached Numdam text of WII and the Numdam identifiers. §0.20 adds standard field-theory and topology facts. No source author matches the pull request's author.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- **Gap** in Stacks at Fields, Lemma 9.27.3 (Tag 030M): the source takes the fixed field of `Aut(E/F)` as the purely inseparable part of a normal extension and omits the proof; it should show that a separable element fixed by every automorphism lies in `F`; affects nothing.

## For the human reviewers

- §0.20(vi)–(vii) generalise §0.5(ii) and Tau Ceti's fixed-field theorem for perfect fields. No section of this roadmap cites them, and GlobalAndLocalRegisters' supplier list (its README, line 680) says it does not use them either.
