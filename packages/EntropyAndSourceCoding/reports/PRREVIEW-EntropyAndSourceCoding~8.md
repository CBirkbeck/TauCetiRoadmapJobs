# Review of EntropyAndSourceCoding (pull request #8425 at 89e6608)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 91 changed lines since `5006ff2`. The pull request adds one section to this roadmap, 1.4, with two Lean declarations. The first is a Ruzsa-type inequality for a homomorphism of groups; the second is submodularity of the entropy of products of independent labels. Both statements, their routes, their three Checks and their Lean signatures are correct: I checked them by hand and on S₃ with the identity, sign and trivial homomorphisms. The Tao locator is right, and the build, dependency check and section check are clean. Accepted with two small corrections and two format notes, none blocking. The main correction is that pull request #7099 also adds a §1.4 to the same layer, so whichever merges second must renumber its section and its citations. Nothing is left for a human to decide.

## C01 — Pull request #7099 adds a different §1.4 to the same layer, so one of the two additions will be renumbered

Pull request #7099 adds "### 1.4 The equality case of relabelling" at the end of Layer 1 of this roadmap (`TauCetiRoadmap/EntropyAndSourceCoding/README.md`, line 198 at its head), and EntropyProfilesAndGaussianModels cites it there (README lines 48, 263 and 266). The two heads conflict in both `README.md` and `Suggested.lean`. Whichever merges second must renumber its addition and its citations. The merge-order paragraph of this description puts #7099 first. In that case this section becomes §1.5, and PressureLawsAndTaggedPacketsPartV's citations of "EntropyAndSourceCoding §1.4" (its README lines 118, 122, 460, 466 and 513) must follow it. The two Lean declaration names do not collide.

## C02 — The description does not say which section and declarations the supplier addition adds, or that the new roadmap only compares with them

The sentence "Supplier additions: `TauCetiRoadmap/EntropyAndSourceCoding` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)" names no section, layer or declaration. "Cited" also reads as a dependency, while PressureLawsAndTaggedPacketsPartV says that 1.2 "compares with them and rests on none of them" (its README line 460). Suggested wording: "Supplier addition: EntropyAndSourceCoding §1.4, the entropy of products of independent labels in groups, at the end of its Layer 1, with the declarations `labelEntropy_add_labelEntropy_mul_le_of_indepFun_pair` and `labelEntropy_mul_mul_add_labelEntropy_le_of_indepFun` in its `Suggested.lean`; PressureLawsAndTaggedPacketsPartV compares its deck inequalities with it and rests on none of it; nothing else in that folder changes."

## N01 — The two lists the addition may extend were left as they were

`## References` (README lines 645–660) has no entry for Tao's paper, which 1.4 cites inline by arXiv number, a form the README uses nowhere else. The entry would read: Terence Tao, *Sumset and inverse sumset theory for Shannon entropy*, Combin. Probab. Comput. 19 (2010), 603–639, arXiv:0906.4387v5. Layer 1's `### Dependencies` (lines 259–260) does not name Mathlib `ProbabilityTheory.IndepFun`, which the needs line of 1.4 adds. The rules for a supplier addition allow a line in each.

## N02 — Untouched text: three overview passages predate 1.4

These passages were written before 1.4 and do not account for it:
- `How to read the build` (README line 43) lists what Layer 1 proves without 1.4.
- `Scope and ownership` (lines 518–519) lists what the roadmap owns without 1.4.
- The module docstring of `Suggested.lean` (lines 8–10) says that targets other than the headline theorems are not restated, while lines 235–271 now state the two targets of 1.4.

The rules for a supplier addition keep these old lines out of this pull request, so the fix belongs in a separate revision.

## Previous findings

The previous review read pull request #7099, a different revision of this roadmap, and had no finding (no R item).
- Its C01 (the needs line of #7099's own §1.4) concerns text this head does not contain: not applicable.
- Its N01 (the overview lines 43 and 499 at that head do not name 1.4) holds here as well. It is written again as N02.

<details><summary>What was checked</summary>

- Automatic checks: all passed on this head. The only note, the bare `import Mathlib`, is a matter of form and gets no remark.
- I elaborated `Suggested.lean` myself: 17 `sorry` warnings and nothing else. The dependency check makes sure this roadmap takes nothing from a roadmap later in the merge order and that no cycle of supply runs through it; this matters here because the roadmap is on main and may take only from roadmaps on main, while a later roadmap of this pull request takes the new 1.4 from it. Across 109 roadmaps and 501 supply edges it found no problem. The section check makes sure every section's needs name a section that exists and that the needs form no cycle. Against the merge base it found nothing.
- Record against the merge base: 91 insertions and no deletion. No layer, section, needs line or declaration is removed or renumbered. 1.4 has the next free id at the end of Layer 1, before its Examples. The added text has no gap wording, HTML comment, record line, machine path or pull-request number. No other file of the folder changes, and nothing outside the pull request's two roadmap folders changes.
- Seeded sample: of 1.1–3.3, only 1.4 lies in changed text. Its one locator (Tao, Theorem 1.10, inequality (16), p. 5) was read in the cached arXiv v5 text. 1.1–1.3 and 2.1–3.3 are untouched and were not re-verified.
- Not verifiable: a refereed source for the second statement of 1.4. The README gives none and I opened none; I checked its route instead.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 first statement, `H(X) + H(W·φ(Z)) ≤ H(X·Z) + H(W·φ(X)⁻¹)`, X ⟂ (Z, W) | S₃ → ℤ/2 by sign; X uniform on {e,(12)}, Z uniform on {e,(123),(23)}, W = sign Z (dependent) | left `log 2 = 0.6931`, right `2.0228`; 3000 random laws on S₃ (φ = id, sign, trivial): least right − left `0` | true | none |
| Same, degenerate cases | G′ trivial; Z constant; G trivial | `H(X) ≤ H(X·Z)` for X ⟂ Z; `H(W) ≤ H(W·φ(X)⁻¹)` for X ⟂ W; `0 ≤ 0` | true | none |
| Route of the first statement: the shear `(u, v) ↦ (u, v·φ(u)⁻¹)` | non-abelian product order | `W·φ(Z)·φ(Z)⁻¹·φ(X)⁻¹ = W·φ(X)⁻¹`; inverse `(u, w) ↦ (u, w·φ(u))`; X ⟂ (Z, W·φ(Z)) by composition | true | none |
| Triangle case `H(Y) + H(X·Z⁻¹) ≤ H(X·Y⁻¹) + H(Y·Z⁻¹)`, Y ⟂ (X, Z) | φ = id, (X, Z, W) ← (Y, Z⁻¹, X) | the first statement gives exactly these four terms; Y ⟂ (Z⁻¹, X) iff Y ⟂ (X, Z) | true | none |
| Additive form `H(X) + H(φ(Z) + W) ≤ H(X + Z) + H(W − φ(X))` | abelian G, G′ | `W·φ(Z) = φ(Z) + W`, `W·φ(X)⁻¹ = W − φ(X)` | true | none |
| 1.4 second statement, `H(B·φ(Y)·φ(X)) + H(Y) ≤ H(B·φ(Y)) + H(Y·X)`, independent | S₃, φ = id, B uniform on {e,(12)}, Y on {e,(23)}, X on {e,(123)} | left `2.4260`, right `2.7726`; 3000 random laws: least right − left `−4·10⁻¹⁶` (rounding) | true | none |
| Wrong variant with `H(X·Y)` in place of `H(Y·X)` | S₃: B, Y uniform on {e,(23)}, X uniform on {(12),(123)} | left `3 log 2 = 2.0794` > right `2 log 2 = 1.3863`: the README's order is the right one | variant false | none |
| Route of the second statement | chain rule with V = Y·X, S = B·φ(V) | claim ⇔ `H(X|V) ≤ H(X|S)`; B ⟂ (X, Y·X) follows from B ⟂ (Y, X) | true | none |
| Check 1 (independence needed, first statement) | ℤ/2, X = Z fair bit, W = 0 | left `2 log 2 = 1.3863`, right `H(0) + H(X) = 0.6931` | true | none |
| Check 2 (independence needed, second statement) | ℤ/2, B = Y, Y and X independent fair bits | left `1.3863`, right `0 + log 2 = 0.6931` | true | none |
| Check 3 (equality) | G = S₃, X, Z, W independent uniform | all four labels uniform; both sides `2 log 6 = 3.5835` | true | none |
| Lean, first statement, against the README | finite sets for X, X·Z, W·φ(Z), W·φ(X)⁻¹ | these force Z ∈ s₁⁻¹s₂ and W ∈ t₂·φ(s₁), so the hypotheses are equivalent; no binder lost | true | none |
| Lean, second statement, against the README | finite sets for Y, Y·X, B·φ(Y), B·φ(Y)·φ(X) | these force X ∈ s₁⁻¹s₂ and B ∈ t₁·φ(s₁)⁻¹; `hBYX` and `hYX` give mutual independence | true | none |
| Independence of the finite set containing the values | an unused value in the set | contributes `negMulLog 0 = 0` | true | none |
| Tao locator | Tao10 text, p. 5 and pp. 8–9 | Theorem 1.10, (16), printed p. 5: Ruzsa distance in an additive (abelian) group; p. 8 rewrites it for independent X, Y, Z | matches | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | ProbabilisticAndMetricNumberTheory §5.1a | yes, on main | yes: chain rule `labelEntropy_pair_eq_add`, additivity for independent labels `labelEntropy_pair_of_indepFun` | finite labels, discrete σ-algebra, probability space |
| 1.4 | ProbabilisticAndMetricNumberTheory §5.2 | yes, on main (its paragraph on finite mutual information) | yes: mutual information nonnegative, i.e. `H(U, V) ≤ H(U) + H(V)` | the subadditivity of the routes |
| 1.4 | AlmostPeriodicityAndBohrSets §3.1 | yes, on main | yes: `μ(X Z⁻¹) μ(Y) ≤ μ(X Y⁻¹) μ(Y Z⁻¹)`, the same shape | prose comparison, not a need |
| 1.4 | 1.1 (this roadmap) | yes | yes: relabelling, conditioning on more, conditional entropy as an average (lines 102–111) | internal |

- Downstream use: PressureLawsAndTaggedPacketsPartV 1.2(c), (e), (g) compared with 1.4; 4 clauses: groups and homomorphism → 1.4 statements; finite-valued labels → 1.1 `labelEntropy`; X ⟂ (Z, W) with dependent pair → 1.4 first statement; mutual independence → Mathlib `ProbabilityTheory.IndepFun`. The consumer rests on none of them.
- Headline theorems (Shearer, Fano, source coding, AEP): untouched and still stated in `Suggested.lean`. The two new declarations are not padding: no pinned Mathlib or Tau Ceti declaration states an entropy inequality for products or sums of labels (searched `TauCeti/InformationTheory/` and Mathlib for Ruzsa and sum-entropy statements).
- Library declarations opened at the pin: `TauCeti/InformationTheory/LabelEntropy.lean` (the list of theorems; none about products of labels); Mathlib `ProbabilityTheory.IndepFun`, `ProbabilityTheory.cond`.
- Cross-roadmap citations resolved: 3 (ProbabilisticAndMetricNumberTheory §§5.1a, 5.2 and AlmostPeriodicityAndBohrSets §3.1, all on main). The consumer's contract under `### From TauCetiRoadmap.EntropyAndSourceCoding` (PressureLawsAndTaggedPacketsPartV line 513) restates 1.4 correctly.
- Elaboration: 17 `sorry` warnings only. The elaborated types of the two new declarations, compared with the README, lose no binder. The three dropped-binder leads are the untouched definitions `subLabel` and its kind, whose types do not need `[MeasurableSpace Ω]`.
- Dependency check: `depcheck: 109 roadmaps, 501 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD block)`.
- Overlap check: read ChannelCoding, InformationTheoreticCryptography, AxiomaticCharacterizationsOfEntropy and EntropyProfilesAndGaussianModels (open, #7099); nothing shared by object. #7099 adds a different §1.4 to the same layer (C01), and #6731 merges cleanly with this head. Parts XI and XII of PressureLawsAndTaggedPackets state Ruzsa inequalities for a flow entropy, not Shannon entropy.
- Filed text: none found.

Source independence: changed passages only; 6 passages (the two statements, the "in particular" sentence, the two route paragraphs, the Checks and the two docstrings) compared with Tao10 (Theorem 1.10 and Section 2) and the three cached sources; none shared. The route of the first statement (chain rule, conditioning, shear) differs from Tao's proof of (16), which uses submodularity on (X − Y, Y − Z) and (X, Z). Largest share Gallager, 8 of about 17 locators. No layer added, removed or reordered, so the arrangement was not compared.

Research link: the added 1.4 states the entropy form of Ruzsa's triangle inequality (Tao, Combin. Probab. Comput. 2010, Theorem 1.10 (16)) and submodularity of the entropy of independent products, basic tools of entropic sumset theory. The earlier layers carry Shannon's source coding theorem (1948), Shearer's lemma (1986) and Fano's inequality (1961). This rests on the README and Tao's text.

Scope: mainstream mathematics — the added 1.4's triangle case is Tao, Combin. Probab. Comput. 19 (2010) 603–639 (venue from its arXiv record); its second statement is derived in its route, with no source given. The existing layers rest on MacKay (Cambridge University Press 2003) and Shearer's lemma (J. Combin. Theory Ser. A 1986).

## Not verifiable

- A refereed source for the second statement of 1.4: the README cites none and I opened none. The derivation in its route was checked instead (table above).

## Source issues

- **Misprint** in Tao10 at (12), p. 4: the source spells the distance's name "Rusza"; it should be "Ruzsa"; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
