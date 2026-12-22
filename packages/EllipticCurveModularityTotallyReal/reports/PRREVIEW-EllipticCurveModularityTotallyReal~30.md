# Review of EllipticCurveModularityTotallyReal (pull request #4629 at 7bbc75a)
**Verdict:** needs changes

**Summary.** The folder is unchanged since the previous review, so its one finding stands: §4.1's *Needs:* paragraph does not record the Hilbert-member identification its route uses, because the repository's citation reader never reaches `AG2.P`. This report corrects that finding's diagnosis and withdraws one of the two repairs it offered, which the reader also misreads. There is one small correction: `main` has already repaired the three points raised earlier on untouched text, so merging `main` settles them. Nothing is left for a human to decide.

## R01 (P2) — §4.1's *Needs:* paragraph does not record the need of AutomorphicGaloisRepresentationsPartII §AG2.P.5 that its route uses

The section graph is built from the *Needs:* paragraphs, so a dropped citation is a supplier edge nobody sees when §4.1 is scheduled. §4.1's route (line 913) identifies `r_ι(π_K)` with `ρ_{π_K,ι}` "by the AG2.P member identification". That is AutomorphicGaloisRepresentationsPartII §AG2.P.5, "Independent classical and Hilbert members". Layer 4's Dependencies (line 1128) do record `AG2.P`, but §4.1 itself does not.

The paragraph (lines 921–922) reads "AutomorphicGaloisRepresentationsPartII §AG2.0.8 `IsAttached` and AG2.P". Run on it, `read_citations` in `.github/scripts/gen_umbrella.py` returns PotentialAutomorphyInfrastructure §2.3, AutomorphicGaloisRepresentationsPartII §AG2.0.8, AutomorphicGaloisRepresentations §3.10 and GL2AutomorphicRepresentationsAndTransfer R16.6.3 and R16.6.4, and nothing for `AG2.P`. The declaration name between the two ids ends the list: without `IsAttached`, the same text yields both ids. The wording before this change lost the id in the same way, and `main` still has it.

The smallest repair is "AutomorphicGaloisRepresentationsPartII §AG2.0.8 `IsAttached` and AutomorphicGaloisRepresentationsPartII §AG2.P.5", which the reader returns as both sections. Please do not use the previous review's alternative, "Layer AG2.P": the reader takes it for a layer `AG2`, which does not exist. The description's last sentence on this roadmap, which lists §4.1's *Needs:* paragraph among the places still citing the layer AG2.P, would then drop that mention and count the new section citation.

## C01 — The folder is behind `main`, which has already repaired the three earlier points on untouched text

At this head, §1.1 and `Suggested.lean` still present `realCyclotomic_isCMField` as unproved, although the pinned Tau Ceti proves it. Three supplier gaps remain (contracts at lines 1380, 1468 and 1507), and source locators still end in line numbers of a text extraction. On `main`, §1.1 names the two Tau Ceti theorems on an *In Tau Ceti:* line and `Suggested.lean` no longer restates the result. The README there has no `gap:` token and no such line number.

Merging `main` settles all three. This README merges without a textual conflict, and the branch has not touched `Suggested.lean`. The five re-pointed citations survive the merge, and so does R01, which still needs its own edit. Not blocking.

## Previous findings

- R01 — not repaired: "AutomorphicGaloisRepresentationsPartII §AG2.0.8 `IsAttached` and AG2.P" (lines 921–922). Written again as R01, with the cause and the repair corrected.
- C01 — not repaired at this head: "the relative statement over an arbitrary totally real base is proved here" (§1.1). Repaired on `main`; now part of C01.
- C02 — not repaired at this head: `gap:totally-real-weight-two-lifting` and two others remain. Repaired on `main`; now part of C01.
- N01 — not repaired at this head: for example "LeHung26 lines 270–271" (§4.1). Repaired on `main`; now part of C01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §4.1 *Needs:* as the tools read it | head; merge base; two repairs | head: AG2.0.8 only; base: AG2.0 only; repair: AG2.0.8 and AG2.P.5; "Layer AG2.P": layer `AG2` | edge lost | R01 |
| §4.1: non-CM E over totally real K is modular | S₃ descent Check; LeHung26 Lemma 5.1 | `disc(x³−4x+1)=4·64−27=229`, positive, not a square: S₃, F totally real; Lemma 5.1 assumes absolutely irreducible restriction, as §4.1 does | holds | none |
| §AG2.P.5 as §4.1 uses it: member normalised by `X²−t_vX+q_vs_v` | 11a1 at 3; Δ at 2 | 11a1: `t₃=−1`, `s₃=1`, `X²+X+3`, that of H¹(E). Δ: `X²+24X+2048`; dual `X²+(24/2048)X+1/2048`, so dualising is detected | agrees | none |
| `realCyclotomic_isCMField` (§1.1) | k=ℚ, n=3; k=ℚ(√2), n=8; Tau Ceti probe | `ζ₃+ζ₃⁻¹=−1`, L=ℚ; `ζ₈+ζ₈⁻¹=√2∈k`, `[M:L]=4/2=2`; the probe elaborates with the two library theorems | true, already proved | C01 |

The rows for the other statements stand as in the previous review, of `7bbc75a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions **Modular** | AutomorphicGaloisRepresentationsPartII §AG2.0.8 | yes | yes: `IsAttached`, continuous semisimple r, regular algebraic cuspidal π | re-pointed by this pull request |
| 1.4 | EtaleCohomologyFoundations §0.11 | yes | yes: curve duality | untouched |
| 1.4 | EllipticCurveModularityImaginaryQuadratic §4.1 | yes | yes: `characterSystem θ`, `character_system_properties` | untouched |
| 1.4 | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes (Layer R28.4) | yes: semisimplicity of the Tate module | untouched |
| 1.4 | AbelianSchemesAndArithmeticModuli A4.1 and A6.11 | yes | yes: Tate module; its characteristic polynomial | untouched |
| 1.4 | NeronModelsAndSemistableAbelianVarieties §§5.1 and 5.3 | yes | yes: Néron–Ogg–Shafarevich; p-adic comparison | untouched |
| 1.4 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes | yes: the shared carrier | untouched |
| 1.4 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes: `Weak`, any number field, rank ≥ 1 | re-pointed by this pull request |
| 1.4 | ArithmeticGaloisRepresentations §4.1 | yes | yes: complex conjugation and oddness | untouched |
| Layer 1 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes | re-pointed by this pull request |
| 4.1 | PotentialAutomorphyInfrastructure §2.3 | yes | yes: soluble descent, totally real fields | untouched |
| 4.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.8 | yes | yes | re-pointed by this pull request |
| 4.1 | AutomorphicGaloisRepresentationsPartII AG2.P | yes (Layer AG2.P; §AG2.P.5 is used) | yes, but the tools do not read it | R01 |
| 4.1 | AutomorphicGaloisRepresentations §3.10 | yes | yes: attached representation and its twists | untouched |
| 4.1 | GL2AutomorphicRepresentationsAndTransfer R16.6.3–R16.6.4 | yes | yes: weight conversion | untouched |

- Filed text: none found.
- Source locators checked against the text: 2 (LeHung26 §3.4, p. 7, and Lemma 5.1), both used by §4.1. No locator changed; the other sampled targets lie in untouched text and were not re-read.
- Library declarations: `IsCyclotomicExtension.isCMField` and `IsPrimitiveRoot.toSubfield_adjoin_add_inv_eq_maximalRealSubfield`, in Tau Ceti's `NumberTheory/NumberField/Cyclotomic/MaximalRealSubfield.lean`, close the first theorem of `Suggested.lean` in a probe with no error.
- Cross-roadmap citations opened on `main`: those of the table above.
- Pull request text: the title and the paragraph on this roadmap match the head: five citations re-pointed, at the places named, no layer divided.
- Automatic checks: all passed. Dependency check: `depcheck: 74 roadmaps, 279 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 05dde72c24b2`. Elaboration: two `declaration uses sorry` warnings (lines 58 and 80), nothing else.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularity and EllipticCurveModularityPartIIGL2TypeAbelianVarieties, for what they say of totally real fields; nothing shared. EllipticCurveModularityImaginaryQuadratic owns the character systems imported here and leaves totally real fields outside; EllipticCurveModularity cites §§4.2 and 4.4 here. No id cited here is dropped by an open pull request; #7218 and #7226 have no conflict in this README.

Source independence: changed passages only; no passage changed since the previous review, which compared 4 passages with 2 sources (LeHung26, OpenAI26) and found none shared. Largest share: LeHung26, 17 of 44 linked locators. Contents were not compared, as no layer was added, removed or reordered.

Research link: §4.4 is Le Hung's theorem (2026, Theorem 1.1) that elliptic curves over totally real fields are modular. It extends Freitas–Le Hung–Siksek (2015, real quadratic fields) and Breuil–Conrad–Diamond–Taylor (2001, ℚ). §4.1 is LeHung26 §3.4 with Lemma 5.1. This rests on the README overview and LeHung26 pp. 2, 7 and 9.

Scope: mainstream mathematics — the change adds no section, target or source (five citations re-pointed); the headline rests on LeHung26 (2026 discussion draft) with refereed FLHS15 (Invent. Math. 201, 2015, per LeHung26's references), Kisin09 (Ann. of Math. 170, 2009, publisher's copy) and BCDT01 (J. Amer. Math. Soc. 14, 2001, per FLHS15's references).

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint changes: no report could be made, because the head conflicts with the branch it merges into, so there is no merge to check.

## Source issues

- none

## For the human reviewers

- none
