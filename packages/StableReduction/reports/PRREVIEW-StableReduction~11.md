# Review of StableReduction (pull request #7690 at adf8bb9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `18fd259`. The folder is unchanged since the head the previous review read; the change is §2.9, the H-projective and H-quasi-projective morphisms of the Stacks Project, at the end of Layer 2. Its definitions, clauses (a)–(e) and three Checks were recomputed and are true, the six Stacks locators were read again and say what they are cited for, and every Tau Ceti and Mathlib declaration of its route was elaborated at the pins. There are no findings; two small corrections (one on untouched text, for a separate pull request) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The downstream consumers do not name ResolutionInPositiveCharacteristic, the roadmap §2.9 is used by

Not repaired since the previous review (which raised it as a small correction; it does not block). Someone who later revises §2.9 cannot tell from this README that another roadmap rests on each of its clauses. ResolutionInPositiveCharacteristic cites StableReduction §2.9 on the *Needs:* lines of its 8.1, 8.2 and 9.1–9.4 (its README, lines 635, 657, 694, 716, 748, 781): (a) for properness, (b) and (c) to pass between projectivity over a field and H-projectivity, (d) for the resolution morphism of 8.1. The list under `## Downstream consumers` (lines 1832–1844) names only EllipticCurves, NeronModelsAndSemistableAbelianVarieties and StableReductionPartII.

One bullet would do, for example: "ResolutionInPositiveCharacteristic Layers 8–9 use §2.9: H-projectivity of its resolutions and compactifications, (c) to pass between projectivity over a field and H-projectivity, and (b) and (d) for compositions and for morphisms between projective schemes."

## C02 — Untouched text: §1.3 (lines 285 and 294) and §7.1 (lines 1180 and 1186) call two declarations Tau Ceti's that the pinned Tau Ceti does not have

This text is untouched, so the repair belongs in a separate pull request. A reader who looks for either name finds nothing. §7.1 names `TauCeti.HasNodalReduction.exists_finrank_le_two_of_genus_eq_zero` in its text and on its *Needs:* line; the pinned Tau Ceti states the result as `TauCeti.HasNodalReduction.exists_finrank_le_two_and_iso_projectiveLine_of_genus_eq_zero`, in `AlgebraicGeometry/Curves/StableReduction/GenusZero.lean`, so renaming the citation is enough (the supplier contracts repeat the old name at line 2162).

§1.3 cites `Scheme.exists_split_singularLocus` (also at line 2051); the pin has only the split-chart isomorphism `TauCeti.NodeAlgebra.splitSingularLocusIso`, in `AlgebraicGeometry/Curves/Node/Branches.lean`. Stating the splitting in prose as part of §1.3's target would remove the dangling name.

## N01 — Layer 2's Dependencies paragraph and the Tau Ceti list under `## Exact supplier contracts` do not mention the projective-morphism declarations §2.9 uses

These are `TauCeti.AlgebraicGeometry.IsProjective`, `AlgebraicGeometry.Scheme.IsProjectiveOver` and the Segre embedding `AlgebraicGeometry.Proj.isClosedImmersion_segre`. One clause in each list would keep the two lists complete.

## Verified sound

Previous review's remarks at this head: it had no findings. C01 (downstream consumers): not repaired, the list at lines 1832–1844 is as it was; raised again as C01. C02 (untouched names): not repaired, untouched; raised again as C02. N01: not repaired; raised again as N01.

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.9 definition, H-projective | `n = 0`; `X = ∅`; `S = ⊔ₙ Spec k` | `ℙ⁰_S = S × Proj ℤ[x₀] = S`, so closed immersions qualify; `∅ ↪ ℙ⁰_S`; Stacks Def. 29.44.1(2) has the same clause | agrees with source | none |
| §2.9 definition, H-quasi-projective | `𝔸¹_k ⊂ ℙ¹_k` | open immersion of a Noetherian scheme, quasi-compact; Stacks Def. 29.41.1(2): quasi-compact immersion into `ℙⁿ_S` | agrees with source | none |
| (a) H-projective ⇒ `IsProjective` ⇒ proper | `F = 𝒪_S^{n+1}`, `n ≥ 0` | pinned `IsProjective f`: ∃ F of finite type and closed immersion `i` with `i ≫ projection S F = f`; `IsProjective.isProper : IsProper f` | true; Stacks 29.44.3(2), 29.44.5 | none |
| Check 1 (converse of (a) fails) | `S = ⊔ₙ sₙ`, `X = ⊔ ℙⁿ_k` | F of rank `n+1` on `sₙ` is of finite type, so `IsProjective`; `dim ℙⁿ = n ≤ N` needed for `ℙⁿ_k ↪ ℙᴺ_k`, fails at `n = N+1` | true | none |
| (b) composition, base change, closed immersions | `n = m = 1`; `n = 0` | `(n+1)(m+1) − 1 = 3 = nm+n+m`; `n = 0` gives `m`; `ℙⁿ_Y ⊆ ℙⁿ_Z ×_Z ℙ^m_Z` by base change of `Y ⊆ ℙ^m_Z` | true; Stacks 29.44.7 (Segre in its proof), 29.44.8 | none |
| (c) over `Spec R` ⇔ `IsProjectiveOver R` | `M = R^{n+1}`; `X = ∅` | ⇒ `isProjectiveOver_proj` with `M` finite, then `of_isClosedImmersion`; ⇐ `exists_isClosedImmersion_pi : ∃ n f, IsClosedImmersion f ∧ f.IsOver` | true at pin | none |
| (d) `Y → X` H-projective when `X → S` separated | `X` separated; `X` = `ℙ¹_k` with a doubled point, `Y = ℙ¹_k` one copy | `ℙⁿ_X → ℙⁿ_S` separated, `(φ,h)` composes to `h`, `IsClosedImmersion.of_comp` needs `[IsSeparated g]`; doubled point: `Y ⊂ X` open, not closed, so not proper | true; separatedness needed | none |
| (e) and Check 3 | `I = ∅`; `#I = n+1` | `Proj ℤ = ∅` (irrelevant ideal `0`, contained in every prime), so `X = ∅`; `#I = n+1` gives `ℙⁿ_S`, `#I − 1 = n` | true | none |
| Check 2 | `𝔸¹_k → Spec k` | not universally closed: `V(xy − 1) ⊂ 𝔸²` has image `𝔸¹ ∖ 0`; by (a) H-projective would be proper | true | none |
| Locators of §2.9 | tags 01W8, 01VW, 01W9, 01WC, 01WE, 01WF | Def. 29.44.1(2); Def. 29.41.1(2); Lemma 29.44.3; Lemma 29.44.5 (locally projective ⇒ proper); Lemma 29.44.7; Lemma 29.44.8 | each supports its claim | none |
| §2.5, cited by §2.9 | what §2.9 uses | §2.5 states projective morphisms over a general base, relative `Proj` and its base change (Stacks 27.16.10) | states what is used | none |
| §7.1 and §1.3 names (untouched) | pinned Tau Ceti | both names absent; `…exists_finrank_le_two_and_iso_projectiveLine_of_genus_eq_zero` and `NodeAlgebra.splitSingularLocusIso` present | names dangling | C02 |
| `Suggested.lean` (unchanged) | elaborated at this head | warnings: `sorry` at lines 61, 79, 104 only, plus one `#check` output | stands | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.9 | StableReduction §2.5 (own) | yes | yes | relative `Proj`, its base change, projective morphisms; §2.9 cites no other roadmap |
| ResolutionInPositiveCharacteristic 8.1 | StableReduction §2.9 | yes | yes | (a), (c), (d) |
| ResolutionInPositiveCharacteristic 8.2 | StableReduction §2.9 | yes | yes | the closed immersion into `ℙⁿ_S` and form (e) |
| ResolutionInPositiveCharacteristic 9.1–9.4 | StableReduction §2.9 | yes | yes | (a), (b), (c); H-quasi-projectivity from the definition |

- Source locators read at this review: six Stacks tags (01W8, 01VW, 01W9, 01WC, 01WE, 01WF), each at its tag page; all six are locators the consumer's references give.
- Library at the pins, eleven declarations elaborated with `#check`/`#print` in one probe file: `TauCeti.AlgebraicGeometry.IsProjective` and `.isProper` (`AlgebraicGeometry/Morphisms/Projective.lean`); `GradedQuasicoherentAlgebra.isPullback_relativeProjPullbackHom` (`RelativeProj/BaseChange/Basic.lean`); `Proj.isClosedImmersion_segre` (`ProjectiveSpectrum/Segre.lean`); `Proj.isPullback_baseChange`; `Scheme.IsProjectiveOver`, `isProjectiveOver_proj`, `IsProjectiveOver.of_isClosedImmersion`, `IsProjectiveOver.exists_isClosedImmersion_pi` (`ProjectiveSpectrum/ProjectiveOver/Basic.lean`); Mathlib `IsClosedImmersion.of_comp`. Neither library has an H-projective notion.
- Automatic checks: all passed. Dependency check: `depcheck: 81 roadmaps, 301 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 18fd259ddd45`. Elaboration of `Suggested.lean`: `sorry` the only warning. `metadata.toml` has `core = true`. No fingerprint of the folder changes.
- Placement and record: 49 insertions, 0 deletions; §2.9 follows §2.8 and precedes `### Examples`; all 12 layers kept with their titles; no record line, gap, HTML comment or hidden character in the added text; no list line added. Of the fifteen sampled targets none lies in changed text; §2.5 was read for what §2.9 uses.
- The pull request's text: "new sections at the end of a layer, cited from this roadmap … nothing else in those folders changes" agrees with the head for this folder (one section, §2.9, end of Layer 2).
- Downstream use: ResolutionInPositiveCharacteristic 8.1, an H-projective resolution of a projective X over k, 4 clauses: X projective over k is H-projective → §2.9 (c); proper → §2.9 (a); Y H-projective → §2.9 (c); `Y → X` H-projective → §2.9 (d). Its 9.2 composition step → §2.9 (b).
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations (main), JacobianChallenge (main) and StableReductionPartII (main), and searched AlgebraicGromovWittenTheory (open) and every open head and main for H-projective notions and `ℙⁿ_S`; nothing shared. K3SurfacesAndSymplecticBoundedness uses the word in a Check without defining it; ResolutionInPositiveCharacteristic cites §2.9.

Source independence: changed passages only; 7 passages compared with 1 source (the Stacks tags above), none shared beyond forced definitional clauses; largest share the Stacks Project, 79 of about 92 locators; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: §2.9 is the projectivity of the Stacks Project (§29.44), which ResolutionInPositiveCharacteristic uses for H-projective resolutions and compactifications toward Jannsen's (RS)_k; the roadmap's headlines are the stable reduction theorems of Deligne–Mumford (1969) and Artin–Winters (1971). Rests on the README and the Stacks Project.

Scope: mainstream mathematics — §2.9 states the H-projective morphisms of the Stacks Project (read at the tags), which are Hartshorne's projective morphisms (Springer GTM 52, 1977, §II.4; venue known, text not opened). The headlines are unchanged: Deligne–Mumford, Publ. Math. IHÉS 36 (1969), and Artin–Winters, Topology 10 (1971).

## Filed text

Filed text: none found.

## Not verifiable

- Hartshorne, §II.4, is named only for the scope line; its text was not opened (paywalled), and no locator of the roadmap rests on it.

## Source issues

- none

## For the human reviewers

- none
