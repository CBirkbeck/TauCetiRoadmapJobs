# Review of EntropyAndSourceCoding (pull request #8425 at 89e6608)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 91 changed lines since `5006ff2`. The change adds one section, 1.4, with two Lean declarations: a Ruzsa-type entropy inequality for a homomorphism of groups, and submodularity of the entropy of products of independent labels. I rederived both statements and their routes by hand, recomputed the three Checks, tested both inequalities on random laws on S₃ for the identity, sign and trivial homomorphisms, and read the Tao locator in the text; all hold, and the build, the dependency check and the section check are clean. Accepted with two small corrections and two format notes, none blocking; nothing is left for a human to decide.

## C01 — Pull request #7099 adds a different §1.4 to the same layer, so the second to merge renumbers its addition and its citations

Pull request #7099 adds "1.4 The equality case of relabelling" at the end of Layer 1 of this roadmap, and the two heads conflict in `TauCetiRoadmap/EntropyAndSourceCoding/README.md` and `Suggested.lean`. The description's shared-folder paragraph puts #7099 first. This section then becomes §1.5, and the citations of "EntropyAndSourceCoding §1.4" in PressureLawsAndTaggedPacketsPartV (its 1.2, its scope paragraph and its entry under `### From TauCetiRoadmap.EntropyAndSourceCoding`) follow it. The Lean declaration names of the two additions do not collide.

## C02 — The description does not name the section or the declarations it adds to this roadmap

The sentence "Supplier additions: `TauCetiRoadmap/EntropyAndSourceCoding` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)" names no section, layer or declaration, so a reader of this roadmap's history cannot tell what it gained. "Cited" also reads as a dependency, while PressureLawsAndTaggedPacketsPartV says its 1.2 "compares with them and rests on none of them". Text that would be right: "Supplier addition: EntropyAndSourceCoding §1.4, the entropy of products of independent labels in groups, at the end of its Layer 1, with the declarations `labelEntropy_add_labelEntropy_mul_le_of_indepFun_pair` and `labelEntropy_mul_mul_add_labelEntropy_le_of_indepFun` in its `Suggested.lean`; PressureLawsAndTaggedPacketsPartV compares its deck inequalities with it and rests on none of it; nothing else in that folder changes."

## N01 — The roadmap's own lists do not yet name what 1.4 cites

`## References` has no entry for Tao's paper, which 1.4 cites inline by arXiv number, a form the README uses nowhere else; the entry would read: Terence Tao, *Sumset and inverse sumset theory for Shannon entropy*, Combin. Probab. Comput. 19 (2010), 603–639, arXiv:0906.4387v5. Layer 1's `### Dependencies` does not name Mathlib `ProbabilityTheory.IndepFun`, which the needs line of 1.4 adds. A supplier addition may add a line to each.

## N02 — Untouched text: README `How to read the build` and `Scope and ownership`, and the module docstring of `Suggested.lean`, predate 1.4

The guide to Layer 1 (README line 43) and the list of what the roadmap owns (lines 518–519) do not mention the entropy of products of labels in groups. The module docstring of `Suggested.lean` (lines 8–10) says the README's targets other than the headline theorems are not restated, while the file now states the two targets of 1.4. A supplier addition leaves old lines as they are, so this is for a separate revision.

## Previous findings

The previous review read this same head and had no finding. Its two small corrections and two format notes are written again above (C01, C02, N01, N02), each rechecked at this head.

<details><summary>What was checked</summary>

- Automatic checks: all passed on this head; the one note, the bare `import Mathlib`, is form and gets no remark.
- I elaborated `Suggested.lean`: 17 `sorry` warnings and nothing else. The dependency check makes sure this roadmap, which is on main, takes nothing from a roadmap that is not, and that no cycle of supply runs through it; it read 125 roadmaps and 566 supply edges and reported no problem. The section check makes sure every needs line names a section that exists and that the needs form no cycle; it reported `sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD block)`.
- Record against the merge base: 91 insertions, no deletion; no layer, section, needs line or declaration removed or renumbered. 1.4 takes the next free id at the end of Layer 1, before its Examples. The added text has no gap wording, HTML comment, record line, machine path or pull-request number. Nothing outside the pull request's two roadmap folders changes.
- Seeded sample: of 1.1–3.3 only 1.4 lies in changed text. Its one locator (Tao, Theorem 1.10, inequality (16), p. 5) was read in the arXiv v5 text. The other sampled sections are untouched and unaffected and were not re-verified.
- Not verifiable: a refereed source for the second statement of 1.4; the README gives none, and its route was checked instead.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 first statement, `H(X) + H(W·φ(Z)) ≤ H(X·Z) + H(W·φ(X)⁻¹)`, X ⟂ (Z, W) | 4000 random laws on S₃ per homomorphism (id; sign to ℤ/2; trivial), (Z, W) an arbitrary joint law | least right − left: `0`, `−2·10⁻¹⁶` (rounding), `0` | true | none |
| Same, pair (Z, W) dependent | S₃, sign; X uniform on {e, (12)}, Z uniform on three elements, W = sign Z | left `0.6931`, right `2.0228` | true | none |
| Same, degenerate cases | φ trivial; Z constant; G trivial | `H(X) ≤ H(X·Z)` for X ⟂ Z; `H(W) ≤ H(W·φ(X)⁻¹)` for X ⟂ W; `0 ≤ 0` | true | none |
| Route of the first statement | shear `(u, v) ↦ (u, v·φ(u)⁻¹)`, non-abelian order | `W·φ(Z)·φ(Z)⁻¹·φ(X)⁻¹ = W·φ(X)⁻¹`; `H(X) + H(P₂) ≤ H(X·P₁, P₂)`; then subadditivity | true | none |
| Triangle case, Y ⟂ (X, Z) | φ = id with (Y, Z⁻¹, X) for (X, Z, W) | terms `H(Y)`, `H(X·Z⁻¹)`, `H(Y·Z⁻¹)`, `H(X·Y⁻¹)`: the stated inequality | true | none |
| Additive form | abelian G, G′ | `W·φ(Z) = φ(Z) + W`, `W·φ(X)⁻¹ = W − φ(X)` | true | none |
| 1.4 second statement, `H(B·φ(Y)·φ(X)) + H(Y) ≤ H(B·φ(Y)) + H(Y·X)` | 4000 random independent triples on S₃ per homomorphism | least right − left: `−2·10⁻¹⁶`, `−2·10⁻¹⁶`, `0` (rounding) | true | none |
| Wrong variant with `H(X·Y)` for `H(Y·X)` | same triples, φ = id | least right − left `−0.6075`: the variant fails, the README's order is right | variant false | none |
| Route of the second statement | V = Y·X, S = B·φ(V) | claim ⇔ `I(S;X) ≤ I(V;X)` ⇔ `H(X|V) ≤ H(X|S)`; `H(X|S) ≥ H(X|(B,V)) = H(X|V)` as B ⟂ (X, V) | true | none |
| Check 1 | ℤ/2, X = Z fair bit, W = 0 | left `2 log 2 = 1.3863`; right `H(0) + H(X) = 0.6931` | true | none |
| Check 2 | ℤ/2, B = Y; Y, X independent fair bits | left `H(X) + H(Y) = 1.3863`; right `0 + log 2 = 0.6931` | true | none |
| Check 3 | X, Z, W independent uniform on G | four labels uniform; both sides `2 log |G|` | true | none |
| Lean, first statement, against the README | finite sets for X, X·Z, W·φ(Z), W·φ(X)⁻¹ | force Z ∈ s₁⁻¹·s₂ and W ∈ t₂·φ(s₁): same as "finitely many values"; elaborated type keeps every binder | agrees | none |
| Lean, second statement, against the README | `hBYX`: B ⟂ (Y, X); `hYX`: Y ⟂ X | together mutual independence; sets force X ∈ s₁⁻¹·s₂, B ∈ t₁·φ(s₁)⁻¹ | agrees | none |
| Tao locator | Tao09 lines 179, 218–221, 374–379 | Theorem 1.10, (16), printed p. 5: triangle inequality for the Ruzsa distance of independent copies in an additive group; p. 8 rewrites it as `H(X−Z) ≤ H(X−Y) + H(Y−Z) − H(Y)` | matches | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | ProbabilisticAndMetricNumberTheory §5.1a | yes, on main | yes: chain rule, additivity for independent labels, alphabet bound | finite labels on a probability space |
| 1.4 | ProbabilisticAndMetricNumberTheory §5.2 | yes, on main | yes: finite mutual information is nonnegative, so `H(U, V) ≤ H(U) + H(V)` | the subadditivity of the routes |

- Downstream use: PressureLawsAndTaggedPacketsPartV 1.2(c), (e), (g) compared with 1.4, 4 clauses: groups and homomorphism → 1.4; finite-valued labels → 1.1 `labelEntropy`; X ⟂ (Z, W) → 1.4 first statement with Mathlib `ProbabilityTheory.IndepFun`; mutual independence → 1.4 second statement. The consumer's supplier entry restates 1.4 correctly and rests on none of it.
- Headline theorems (Shearer, Fano, source coding, AEP): untouched and still stated. One-tactic probe on the two new declarations (`simp`, `rfl`, `exact?`): neither closes; not padding.
- Duplication: no entropy inequality for products or sums of labels in the pinned Tau Ceti (`TauCeti/InformationTheory/LabelEntropy.lean` and its subfolder, theorem list read) or in Mathlib (Ruzsa statements there are for finite sets). AlmostPeriodicityAndBohrSets §3.1 on main is the measure form, cited in prose as a comparison. EntropySpeedAndLiouvillePropertyOfRandomWalks names the Kaimanovich–Vershik inequality only in its list of outside formalisations and states no such target.
- Source locators read: 1 (Tao). Cross-roadmap citations resolved: 3, all on main.
- Elaboration: 17 `sorry` warnings only. Dependency check: `depcheck: 125 roadmaps, 566 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD block)`.
- Overlap check: read ChannelCoding, InformationTheoreticCryptography, ComparisonSortingAndSelection and EntropyProfilesAndGaussianModels (open); nothing shared by object. EntropyProfilesAndGaussianModels' pull request adds another §1.4 to this layer (C01); the other open revision of this roadmap merges cleanly with this head.
- Filed text: none found.

Source independence: changed passages only; 6 passages (the two statements, the "in particular" sentence, the two routes, the two docstrings) compared with 1 source (Tao, Theorem 1.10 and Section 2), none shared; the first route (chain rule, conditioning, shear) is not Tao's, which applies submodularity to (X − Y, Y − Z) and (X, Z). Largest share Gallager, 10 of 22 locators; no layer added, removed or reordered, so contents were not compared.

Research link: the added 1.4 states the entropy form of Ruzsa's triangle inequality (Tao 2010, Theorem 1.10 (16)) and submodularity of the entropy of independent products, tools of entropic sumset theory; the earlier layers carry Shannon's source coding theorem (1948), Shearer's lemma (1986) and Fano's inequality (1961). Rests on the README and Tao's text.

Scope: mainstream mathematics — the added 1.4's triangle case is Tao, Combin. Probab. Comput. 19 (2010) 603–639 (venue from its arXiv record); its second statement is derived in its route, with no source given. The existing layers rest on MacKay (Cambridge University Press 2003) and Shearer's lemma (J. Combin. Theory Ser. A 1986).

## Not verifiable

- A refereed source for the second statement of 1.4: the README cites none and I opened none; its derivation was checked instead (table above).

## Source issues

- **Misprint** in Tao09 at (12), p. 4: the source spells the distance's name "Rusza"; it should be "Ruzsa"; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
