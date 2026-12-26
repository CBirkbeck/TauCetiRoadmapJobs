# Review of SchemeAndStackFoundations (pull request #8864 at f01f9a3)
**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines changed since `7eb372a`, all in §§2.26, 2.28 and 3.9 of the README, together with the pull request's title and description. Accepted: no finding. The changes repair the earlier small corrections on the five-term map of §2.26, the Leray acyclicity steps of §2.28, the comparison sentence and the divisor input of §3.9, and the description; each repair was checked against the pinned Tau Ceti and introduces no new problem. One format note is carried over; two earlier points are deferred to changes outside this folder. One fact is left for the human reviewers: where §2.28 comes from.

## N01 — The new declaration is not named in §3.9

`Picard.lineBundleClass_pullback_surjective_of_flat_mono` (the last declaration of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean`) appears nowhere in the README, so §3.9 cannot be matched with its formal statement by name; a parenthetical after "Prove:" would do.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

The previous report has no finding (R); its small corrections and format note are accounted for.

- C01 — repaired: "the middle map `H¹(C, A) → H⁰(D, R¹f_*A)` of the recalled sequence (Tau Ceti's `CategoryTheory.Sheaf.H.lerayFiveTermMap`) is onto", with the route through the two exactness theorems; the third Check follows.
- C02 — repaired: both steps now say "by Leray acyclicity", and the *Needs:* line names `CategoryTheory.Sheaf.H.lerayEdge_sheafAdjunctionContinuous_bijective`.
- C03 — repaired: "For `X` noetherian, this extends the surjectivity of `picard_excision_sequence` (§3.4)".
- C04 — repaired: the route and the *Needs:* line cite `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.weilToLineBundleClassHom_surjective`; §3.4 leaves the *Needs:* line; the open-immersion case names `pullback_surjective_of_isOpenImmersion`.
- C05 — not repaired: deferred (D01)
- C06 — not repaired: deferred (D02)
- C07 — repaired: the description now names "the Lean statement of §3.9 and the three import lines it needs" and "only the supplier additions named above (five files)" with the fingerprint-change record.
- N01 — not repaired: written again above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §2.26, middle map onto (changed) | exactness at `H²(D, f_*A)` and at `H⁰(D, R¹f_*A)`; `f = 𝟙`; pointless real conic | edge₂ injective ⇒ image of transgression = ker edge₂ = 0; image of five-term map = ker(0) = all of `H⁰`; `R¹ = 0`: onto `0`; no section: image `2ℤ ⊂ ℤ`, not onto | holds; Check 3 separates | none |
| §2.26, retraction of the edge map | `lerayEdge` at the pin = pullback then counit | `ρ ∘ s⁻¹(counit)` is the identity of `B` by hypothesis, `s⁻¹f⁻¹ = 𝟙`: composite `H^q(D,B) → H^q(C,A) → H^q(D,B)` is the identity | holds | none |
| §2.26, embedding of `H¹(D, R¹f_*A)` | terms of total degree 2 | `d_2` from `(1,1)` lands in `(3,0)`, zero as row 0 survives; `F¹H²/F²H² = E_2^(1,1)`, `F² = E_2^(2,0)` a retract of `H²` | holds | none |
| §2.28, support step (changed) | closed immersion `i : Z → X` | `i` finite, `R^q i_* = 0` for `q > 0` (§2.11, finite pushforward exact); acyclicity lemma gives `Hⁱ(X, i_*G) = Hⁱ(Z, G)` | holds | none |
| §2.28, generic-point step (changed) | `X = Spec` of a field; a curve, `d = 1` | `R^q g_* = 0` on ℚ-sheaves; `Hⁱ(X, g_*g⁻¹V) = Hⁱ(⊔ Spec κ(ξ), g⁻¹V) = ⊕ Hⁱ(G_ξ, ℚ-vector space) = 0`, `i > 0`; `ℤ` on `Spec 𝔽_q`: `H⁰ = ℤ`, `H² = ℚ/ℤ` torsion | holds | none |
| §3.9, comparison sentence (changed) | `X` noetherian integral locally factorial, `U = X ∖ D`; `X` locally noetherian only | `U` noetherian, flat monomorphism: §3.9 applies; non-noetherian `U` is outside §3.9, and the sentence no longer claims it | holds | none |
| §3.9, divisor input (changed) | each component of `Y`; `Y = ∅`; DVR generic point | component integral, noetherian, UFD stalks: the hypotheses of `weilToLineBundleClassHom_surjective` (`[IsIntegral X] [IsNoetherian X]`, factorial stalks); no component: `Pic = 0`; `0 → 0` | holds | none |
| §3.9, open-immersion case (changed) | variables of the Excision section at the pin | `[IsIntegral X] [IsNoetherian X]`, UFD stalks, `j` an open immersion: as the sentence says | holds | none |

The rows for untouched statements stand as in the previous review, of `7eb372a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| — | none | — | — | no changed section cites another roadmap; own ids §§2.1, 2.2, 2.5, 2.11, 2.15, 3.4 exist under those headings |

- Library declarations opened at the pin (Tau Ceti): `lerayEdge`, `lerayFiveTermMap`, `lerayEdge_one_injective`, the three exactness theorems (`Leray/FiveTerm/Basic.lean`, `Leray/Edge/Basic.lean`), `lerayEdge_sheafAdjunctionContinuous_bijective`, `weilToLineBundleClassHom_surjective` (`CartierDivisor/Factorial.lean`), `pullback_surjective_of_isOpenImmersion` (`CartierDivisor/Excision.lean`): 9, all present with the hypotheses the text gives.
- Source locators: the diff adds none; the seeded sample has no target in the changed passages.
- Consumer citations resolved in DivisorClassesOnSurfacesOverFiniteFieldsPartIII: §§2.26, 2.27, 2.28 and 3.9 are cited there under these ids; its 3.2(c)–(d) uses the five-term map now named in §2.26.
- Record: the diff changes text inside §§2.26, 2.28 and 3.9 only, sections the pull request adds; no heading, id, layer or Lean declaration changes; no unit of the base changes fingerprint.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 168 roadmaps, 971 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 9b8bfb474af4 (CYCLE, UNRESOLVED and HELD block)`. Changes outside the pull request's own folders and record: none.
- Elaboration: 67 warnings, all `declaration uses sorry`, no error.
- Pull request's text: title and description read against the head; the supplier-additions and Validation paragraphs agree with it (143 insertions in this folder: four sections, one theorem, three imports; five files outside the new roadmap's folder).
- Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII; nothing shared with the changed sections. Shared ids and the shared flat-monomorphism statement are D01 and D02.

Filed text: none found.

Source independence: changed passages only. 3 passages compared with 1 source (the Stacks étale cohomology chapter at Lemma 59.57.6, against the changed sentences of §2.28; the changed sentences of §§2.26 and 3.9 cite library declarations only), none shared; largest share stacks-project, the only source cited in the changed passages; arrangement not compared, no layer being added, removed or reordered.

Research link: §§2.26 and 3.9 are steps of the Artin–Tate Leray argument for the Brauer group of a fibred surface with a section (Tate, Séminaire Bourbaki 306, 1966, §3), which DivisorClassesOnSurfacesOverFiniteFieldsPartIII uses toward finiteness of Ш over global function fields; rests on that README and on this README's Layers 2–3.

Scope: mainstream mathematics — foundational algebraic geometry; the roadmap rests on EGA IV (Publ. Math. IHÉS, 1964–67), Hartshorne (Springer GTM 52, 1977) and the Stacks Project; the additions derive from Stacks Lemmas 59.57.6, 59.82.6 and Theorem 59.82.7 (Gabber), read at their tags; other venues as the README's References give them.

## Filed text

Filed text: none found.

## Not verifiable

- Tate, Séminaire Bourbaki 306: cited by the consumer for its use of §2.26, not by the changed text here; not opened.

## Source issues

- none

## For the human reviewers

- §2.28's theorem is stated in no source the READMEs cite; Stacks 59.57.6 covers one step and the route derives the rest. The consumer README (`TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md`, line 685) attributes its form to the formal library it follows.
