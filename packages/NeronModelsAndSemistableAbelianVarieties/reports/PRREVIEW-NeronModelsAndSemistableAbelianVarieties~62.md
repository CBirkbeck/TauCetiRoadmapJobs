# Review of NeronModelsAndSemistableAbelianVarieties (pull request #9869 at 2ed5406)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 68 changed lines since `01b6db9`. The change adds §6.16 (a supplier addition) and four list entries for it; I checked the statement (a)–(d), the route, the three Checks, the Milne locators, every supplier citation and every added list line, and found no finding. The henselian step of the route now rests on sections that are on main, and the supplier, dependency and consumer entries the previous review asked for are there and are true. There are no small corrections and no format notes. The two deferred points (the localization input that another open pull request adds, and the shared id 6.16) stand, and nothing is left for a human to decide.

## Earlier findings

- R01 — not repaired: deferred (D01). The half of it that this folder could settle is repaired: the step "A class is trivial at `Spec κ(v)` if and only if its restriction to `Spec O^h_v` is `0`" is now derived in the route from SchemeAndStackFoundations §§1.15 and 0.14, both on main, and the citation of a Layer 2 section that main lacks is gone.
- C01 — not repaired: deferred (D02).
- C02 — repaired: Layer 6's Dependencies gain "Section 6.16 also uses ReductiveGroupsPartII §RG2.3.7, AbelianSchemesAndArithmeticModuliPartII §F5.1 and SchemeAndStackFoundations §§0.14 and 1.15"; the supplier contracts gain a subsection for AbelianSchemesAndArithmeticModuliPartII §F5.1; the consumers gain an entry for FunctionFieldLeadingTermsPartII.
- The question on ReductiveGroupsPartII §RG2.3.7 is settled by that section as it is on main: it states `H¹(F_q, H) = 1` for every smooth connected group `H` over `F_q` (its declaration `Lang.lang_surjective` asks for smooth, geometrically connected, of finite type, with no affineness), so it covers the identity fibre `G_v` without the Chevalley decomposition.

## Deferred findings

- D01 — stands
- D02 — stands

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 6.16(a) image is `L_U(A)` | `A = 0`; `U = B`; constant `E₀` over `𝔽₃(T)`, `U = 𝔾_m` | `A = 0`: both sides 0. `U = B`: `L_B = Ш`, Milne III 9.2 first sequence. `E₀`: class of `T` lies in `L_U`, nonzero at `v = 0` | holds | none |
| 6.16(b) kernel and five-term sequence | split `I_n` at one `v ∈ U`; `M` in place of `G` | kernel `= coker(A(K) → ℤ/n)`: 0 if a point meets a generator, `ℤ/n` if `A(K) = G(U)`; with `M`: 0 | holds | none |
| 6.16(c) `Ш` inside `L_U(A)` | `U = B`; `U = B ∖ {v₀}` | `U = B`: no extra condition, `Ш = L_B`; `B ∖ {v₀}`: `Ш = ker(L_U → H¹(K_{v₀}, A))` | holds | none |
| 6.16(d) abelian-scheme case | `E₀ × 𝔾_m` over `𝔽₃(T)`; `U = B = ℙ¹` | all `Φ_v = 0`, so kernel 0; preimage of `Ш` is the classes trivial at `0, ∞`; `U = B`: `H¹(ℙ¹, E₀) = 0 = Ш` | holds | none |
| route: trivial at `Spec κ(v)` iff `0` on `Spec O^h_v` (repaired step) | `ℤ/2`-torsor `z² = T` at `T = 1` over `𝔽₃[T]_(T−1)` and over its henselization; `μ_p`-torsor `z^p = 1 + T` over `𝔽_p[[T]]` | not henselian: closed fibre has `z = ±1`, torsor nontrivial (`T` no square in `𝔽₃(T)`); henselian: `T` is a square. `μ_p` not smooth: point `z = 1` does not lift | holds for smooth `M` over henselian `O^h_v`; both hypotheses used | none |
| route: `H¹(O^h_v, G) = 0` and injectivity of `H¹(O^h_v, M) → H¹(κ(v), Φ_v)` | good reduction; `G_v = 𝔾_m`, `Φ_v = ℤ/n` | good: `H¹(κ, E₀) = 0` (Lang), so `H¹(O^h, M) = 0`. Split: `H¹(κ, 𝔾_m) = 0`, `H¹(O^h, M) ≅ H¹(κ, ℤ/n) = ℤ/n` | holds; agrees with Milne I 3.8 | none |
| Check 1 (`Ш = 0`, constant `E₀` over `ℙ¹`) | any `E₀/𝔽_q` | `H¹(k, E₀) = 0`; `H¹(ℙ¹_k̄, E₀)` torsion with zero ℓ-part and p-part | true | none |
| Check 2 (identity component needed in (b)) | `Φ_v ≠ 0` | `H¹(U, M) → H¹(K, A)` injective (Leray, `M = j_*A`); cokernel term only for `G` | true | none |
| Check 3 (`L_U ⊋ Ш`) | `y² = x³ − x` over `𝔽₃`, `H = ⟨(0,0)⟩` | discriminant `4 ≠ 0` mod 3; `v₀(T) = 1` odd; image of `(E₀/H)(O₀)` lies in units mod squares | true | none |
| added contract line for §F5.1 | `B` an elliptic curve over `𝔽_q` | `Frob − 1` an isogeny with kernel `B(𝔽_q)`; `H¹(𝔽_q, B) = 0`; matches §F5.1's text | true | none |
| added consumer line | FunctionFieldLeadingTermsPartII 2.6 and 3.10 at this head | 2.6 cites §1.8 of this roadmap; 3.10 cites §6.16, clause (d) | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.16 | ReductiveGroupsPartII §RG2.3.7 | yes, on main | yes: `H¹(F_q, H) = 1` for smooth connected `H`, not only affine | — |
| 6.16 | AbelianSchemesAndArithmeticModuliPartII §F5.1 | yes, on main | yes: `H¹(F_q, B) = 0` for an abelian variety | now in the supplier contracts and Dependencies |
| 6.16 | SchemeAndStackFoundations §0.14 | yes, on main | yes: lifting of `A → R/I` for a smooth algebra over a henselian pair | applied on an affine étale chart of the torsor |
| 6.16 | SchemeAndStackFoundations §1.15 | yes, on main | yes: torsors under a flat, finitely presented group are algebraic spaces | — |
| 6.16 | Layer 6 (the localization description over a Dedekind scheme of finite type over `ℤ`) | not on main or at this head; at the head of the pull request that adds DivisorClassesOnSurfacesOverFiniteFieldsPartIII | there, yes: injectivity and the bijection onto classes trivial over every `K_v`, for a regular one-dimensional base with G-ring local rings | D01 |

- Source locators: 3 checked against Milne's text (milne-adt): III Prop. 9.2, p. 295, proof pp. 295–296 (line 10583); II Lemma 5.5 and (5.5.1), pp. 201–202 (lines 7365, 7379); I Prop. 3.8, p. 46 (line 1767, proof on p. 47 with the same Lang-and-Hensel argument).
- Cross-roadmap citations of the changed section: 5 resolved, in the table; 4 on main, 1 deferred. Sections of this roadmap that 6.16 cites (1.2, 1.8, 1.9, 1.10, 2.1, 2.2, 6.4b) read: 2.1 gives the open identity model over a connected Dedekind scheme, 1.9 the global model, 1.8 the abelian-scheme case.
- Added list lines: 4 entries (lines 4214–4215, 4267–4268, 4964–4968) read; each is true, names only what 6.16 needs or which roadmap uses it, and carries no statement, proof, instruction or gap. No hidden text, links or HTML in the added lines.
- Libraries at the pins: Tau Ceti's `AlgebraicGeometry/Neron/` (Model, MappingProperty, Gluing, BaseChange, GroupLaw, OpenCover, Boundedness, BlowupObstruction) has no identity-component localization or Tate–Shafarevich statement; Mathlib has none. Open heads that change this roadmap add 3.15, 1.12–1.13, 2.10–2.11, 5.8–5.9 and the other 6.16: none states the connected localization over a curve.
- Automatic checks: all passed. Dependency check: `depcheck: 168 roadmaps, 1160 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 01b6db9e5158 (CYCLE, UNRESOLVED and HELD block)`. Nothing changes outside the two folders of the pull request and its fingerprint record.
- Elaboration: `lake env lean` on `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/Suggested.lean` gives four `sorry` warnings (lines 68, 83, 112, 124) and nothing else; the change adds no declaration and 6.16 is not a headline.
- Record and fingerprints: 68 insertions, 0 deletions; no layer, item or id removed, retitled or renumbered; `metadata.toml` unchanged (`core = true`). Of the 22 fingerprint changes, Layer 6 is recorded `strengthened` (it gains 6.16) and 6.0–6.15 `editorial`: their own text is unchanged and only the layer's Dependencies gained a line, so both kinds are right.
- Pull request text: the description states the added section, the three list entries, the citation by title of the other pull request's section and the renumbering to §6.17 on the stated merge order; the head agrees with each sentence.

Downstream use: FunctionFieldLeadingTermsPartII 3.10 via 6.16(d), 5 clauses: base `ℙ¹` over `𝔽_p` smooth projective geometrically connected → 6.16 hypotheses; torus a dense open → 6.16 hypotheses; abelian scheme over `U` → 6.16(d) with 1.8; classes trivial at `0` and `∞` → 6.16(d); identification with `Ш` → 6.16(c)–(d).

Overlap check: read AbelianSchemesAndArithmeticModuli, FaltingsFinitenessAndIsogenyTheorems, ArithmeticGaloisRepresentations; nothing shared. The non-connected localization description is owned by the §6.16 that the pull request adding DivisorClassesOnSurfacesOverFiniteFieldsPartIII appends to this roadmap; the section here uses it and does not restate it (D01, D02).

Source independence: changed passages only; 6 passages of §6.16 (the statement (a)–(d), the Leray sentence, the henselian-lifting sentence, the Lang sentence, the component-sequence sentences, Check 3) compared with 1 source (milne-adt at I 3.8, II 5.5, III 9.2), none shared, longest common run 4 words; largest share milne-adt, 3 of 3 new locators; arrangement not compared, no layer added, removed or reordered.

Research link: §6.16 is the function-field counterpart of 6.4b, which serves Mazur (1977), III Lemma 3.3. It extends Milne's ADT (1986), III Prop. 9.2, to opens, and Milne applies III §9 to the Birch–Swinnerton-Dyer conjecture for Jacobians over function fields. This rests on the README and milne-adt III §9.

Scope: mainstream mathematics — BLR, Néron Models (Springer, Ergebnisse 21, 1990; as the README cites it, not opened) and SGA 7 I, Exp. IX (Springer LNM 288, 1972; its DOI) carry the headlines; the added §6.16 rests on Milne, ADT (Academic Press 1986; second edition 2006, venue read in its front matter).

## Filed text

Filed text: none found.

## Not verifiable

- The seeded-sample targets (2.1, 3.1, 3.2, 3.10, 4.1, 4.3, 4.7, 4.13, 5.0a, 5.3, 6.1, 6.4, 6.6, 6.12, 6.15) lie in untouched text the change does not affect; only 2.1, which 6.16 cites, was read, and its SGA 7 locator is in a text recorded as uncertified.
- Bosch–Lütkebohmert–Raynaud (cited by 1.8 and 1.9, which 6.16 uses) is paywalled and was not opened.

## Source issues

- none

## For the human reviewers

- none
