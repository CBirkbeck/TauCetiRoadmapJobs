# Review of EllipticCurves (pull request #4396 at b0e2a80)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review read (`e24b4c3`), and this round read the pull request's title and description against the head. Every sentence of the description about this folder agrees with the head; one thing is left unstated, that #4628 and #4629 still carry Layer 1 as it was before §1.12 and that #4629 conflicts with this head in §1.3. There are three small corrections and three format notes, none blocking; five of the six are carried from the previous review and concern text this pull request moved word for word. The three questions for the human reviewers are carried over.

## C01 — The description does not say that #4628 and #4629 carry this folder's Layer 1 as it was before §1.12, and that #4629 conflicts with this head in §1.3

For `VonNeumannAlgebras` and `ZerosOfLFunctions` the description says how #4628 and #4629 differ from this head and which text survives. The `EllipticCurves` entry has no such sentence, so a reader takes it that the three heads agree in this folder. They do not. Both branched before the repair that made §1.12: at their heads (`f5fdcf5`, `1a9bcd5`) Layer 1 ends at §1.11, the degree form, `deg (1 − π_q) = #E(𝔽_q)` and the rank of `ℤ[π_q]` still stand in §1.3, and the *Needs:* lines of §§1.4, 1.6, 1.7 and 1.10 lack §1.5, §§1.2 and 1.5, §1.8 and §1.8. A trial merge of this head with #4628 gives this head's README unchanged. A trial merge with #4629 leaves one conflict, in §1.3: this head moved the sentence "`deg (1 − π_q) = #E(𝔽_q)` is the identity Layer 3 turns into the Hasse bound" to §1.12, and #4629 rewrote "Layer 3" in it as "§3.4". If the older Layer 1 were kept at that point, the cycle among §§1.3, 1.7 and 1.8 that §1.12 removed would return.

A sentence at the end of the `EllipticCurves` entry would cover it, for example: "#4628 and #4629 are built on an earlier state of this branch: they have §§1.1–1.11 with the same subject under every id, no §1.12, and the earlier *Needs:* lines of §§1.3, 1.4, 1.6, 1.7 and 1.10; #4629 also divides Layers 3, 4.5a and 4.5b and conflicts with this head in one sentence of §1.3. Whichever merges second keeps this head's §§1.3 and 1.12 and those *Needs:* lines." The ids agree, so nothing is renumbered.

## C02 — Untouched text: `README.md`, §7.1, "Dependency — what is actually missing"

The note lists "restriction maps on continuous cohomology" among the Galois packaging with "none of it upstream yet" (lines 1999–2004). Pinned Mathlib has `ContinuousCohomology.map` (`RepresentationTheory/Homological/ContCohomology/Functoriality.lean`), `Field.absoluteGaloisGroup.map`, and `ContinuousCohomology.tateShafarevich` (`ContCohomology/Sha.lean`), the joint kernel of the restriction maps of a Galois module. A separate pull request would take these out of the list and cite them. The bullet moved here word for word, so this pull request is not asked to change it. Carried over.

## C03 — Untouched text: `README.md`, Layer 3, "Supersingular invariants and the Frobenius over `𝔽_(p²)`" (iii)

The mass identity `p − 1 = 12(s_p − d − e) + 4d + 6e` (line 1003) and the criteria for `j = 0` and `j = 1728` are also stated in ModularCurvesPartII §12.1 on `main` (`gammaZeroPrime_mass`, `Σ_E 1/h_E = (p − 1)/12`). That gives one identity two owners; have one cite the other in a separate pull request. Carried over.

## N01 — The heading of §1.3 still ends "and the degree form"

§1.3 (line 381) only defines the degree; the quadratic form is §1.12 (line 677). The heading would read more truly as "The standard isogenies, the hom-group, and the degree"; an offer, and the id and the text stay as they are. Carried over.

## N02 — Untouched text: `README.md`, §1.12, line 696

The trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, but Layer 3 reserves `a₃` for a Weierstrass coefficient and writes the trace `a_q`. Writing `a_3` would remove the ambiguity. Carried over.

## N03 — Untouched text: `README.md`, Exact supplier contracts

The contracts have subsections only for Mathlib, Tau Ceti and AlgebraicCurves. §7.1 consumes ProfiniteCohomology (Layers 2, 3, 4 and 10, §§5.4 and 9.4). A `From TauCetiRoadmap.ProfiniteCohomology` subsection would complete the list. Carried over.

## Previous findings

The previous review read `e24b4c3` and had no finding (no R01). Its small corrections and format notes:

- C01 — not repaired (untouched text): "restriction maps on continuous cohomology" still stands under "none of it upstream yet". Written again as C02.
- C02 — not repaired (untouched text): the mass identity is still stated here and in ModularCurvesPartII §12.1. Written again as C03.
- N01 — not repaired: "#### 1.3 The standard isogenies, the hom-group, and the degree form". Written again as N01.
- N02 — not repaired: "over `𝔽₃` has `a₃ = 0`". Written again as N02.
- N03 — not repaired: the contracts still have three `### From` subsections. Written again as N03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.12 (cited by the description): every endomorphism `f` is a root of `X² − tX + deg f`, `t = deg(f ∔ 1) − deg f − 1` | `π₅` on `y² = x³ + x` over `𝔽₅`; `f = [2]` | points `∞, (0,0), (2,0), (3,0)`: `#E = 4`, `a₅ = 2`; `deg(π+1) = 1+2+5 = 8`, `t = 8−5−1 = 2`, `X²−2X+5`; `[2]`: `t = 9−4−1 = 4`, `(X−2)²` | holds | none |
| §1.12 point count `deg(1 − π_q) = #E(𝔽_q)` | same curve | `1 − 2 + 5 = 4 = #E(𝔽₅)`; `ℤ[π₅] = ℤ[2i]`, index 2 in `ℤ[i]` | holds | none |
| Layer 4.5a comparison `v(Δ W) = v(Δ_min,ᵥ) + 12·fᵥ` (the description says it moved from §4.1) | `y² = x³ + p⁶`, `p ≥ 5` | `Δ = −432p¹²`, minimal model `y² = x³ + 1` with `Δ = −432`, `fᵥ = 1`: `12 = 0 + 12` | holds | none |
| Layer 3 mass identity (C03) | `p = 5`, `p = 7` | `p=5`: `s=1, d=1, e=0`: `12·0 + 4 = 4`; `p=7`: `s=1, d=0, e=1`: `0 + 6 = 6` | holds; two owners | C03 |
| Description: "101 in all", "Eighteen layers" | headings by folder | EllipticCurves 21; QuadraticFormInvariants 23 + 4 (`9A`–`9D`); ReductiveGroups 29; VonNeumannAlgebras 20; ZerosOfLFunctions 4: 101; layers 3 + 5 + 7 + 2 + 1 = 18 | agrees | none |
| Description: "Five units already stated their needs and keep them" | *Needs:* lines at the merge base and the head | 5 indented lines at `2c00ae5` (Layer 2, Layer 3, §4.7, Layer 5 twice), the same 5 at the head, §4.7's naming "§§4.1 and 4.2"; 20 new closing lines | agrees | none |
| Description: Layer 1 → §§1.1–1.12, Layer 4 → §§4.1–4.4, 4.6, 4.7, Layer 7 → §§7.1–7.3 | headings at the head | 12 + 6 + 3 = 21 `####` headings; "No section is numbered 4.5" stands in Layer 4's introduction | agrees | none |
| Trial merges of this head with #4628, #4629, #5417 in this folder | `f5fdcf5`, `1a9bcd5`, `60f5288` | #4628: README equal to this head's; #4629: one conflict (§1.3, merged lines 396–401); #5417: only `metadata.toml` gains a line | #4629 conflict unstated in the entry | C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `e24b4c3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.8 | AlgebraicCurves §10.3 | yes, "The elliptic invariant differential" | yes: local Kähler injections, ω generating each local image | on `main` |
| §1.8 | AlgebraicCurves Layer 0 | yes, "function fields, constant fields, and places" | yes: the constant field as the intersection of the local rings | on `main` |
| §7.1 | ProfiniteCohomology Layers 2, 3, 4, 10 | yes | yes: low-degree complex, comparisons, finite-quotient colimit, all degrees | on `main` |
| §7.1 | ProfiniteCohomology §5.4 | yes, "Inflation-restriction" | yes | on `main` |
| §7.1 | ProfiniteCohomology §9.4 | yes, "The finite-level Galois dictionary" | yes | on `main` |

- Source locators: none checked; the folder has no changed passage since `e24b4c3`, and the seeded targets lie in untouched text.
- Library declarations opened at the pin: `ContinuousCohomology.tateShafarevich` (`ContCohomology/Sha.lean`), for C02.
- Cross-roadmap citations: 6 resolved on `main` (`50c5432`), the table above.
- The record: 12 layers at the merge base and at this head; no heading removed; 21 section headings added; no Lean declaration removed, added or restated.
- Description against the diff from `2c00ae5`: every changed line that is not a moved line is a new *Needs:* line, a connecting clause ("of its own, §1.12", "of §7.3"), or one of the changes the entry names (the added sentence of §1.12, the moved comparison, the note on §4.5, §4.7's needs).
- Elaboration of `TauCetiRoadmap/EllipticCurves/Suggested.lean`: four `sorry` warnings (lines 43, 65, 84, 97), no error.
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the worker's run passed all; no file changes outside the five roadmap folders of this pull request.

Overlap check: read EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves, EffectiveDiophantineMethods; nothing shared with the changed passages. ModularCurvesPartII §12.1 shares Layer 3's mass identity (untouched; C03). The section ids this pull request adds are also at the heads of #4628 and #4629, with the same subject under each (C01).

Source independence: changed passages only; the folder has no changed passage since `e24b4c3`, so 0 passages were compared with 0 sources; largest share AEC, 49 of about 70 locators, text not read; no layer is added, removed or reordered, so contents were not compared.

Research link: §7.2 is Cassels' isogeny invariance of the BSD quotient (Cassels 1965; Milne, ADT I.7.3) and §7.3 states BSD over ℚ; §1.12's degree form is the input to Hasse's bound. The README names SelmerIwasawaCohomology and EulerSystemsAndKolyvaginSystems as consumers. Rests on the README overview and MilneADT.

## Not verifiable

- AEC and ATAEC (Silverman) are not among the readable sources. The change adds no locator to them.
- "Pinned sources" (Provenance): the external revisions it names were not opened. The passage is untouched.
- The description's totals for the goals ("with #4355 the GRH goal has 3,594 items and LMFDB 1,080") and the counts of consuming sections (70 to 337 per layer): the goal files are not in this checkout.

Automatic checks set aside as false positives: run by hand, the check for changes outside the folder reports the READMEs of QuadraticFormInvariants, ReductiveGroups, VonNeumannAlgebras and ZerosOfLFunctions; they are this pull request's own folders, each with its own review.

## Source issues

- none

## For the human reviewers

- Not tested: AEC holds most of the README's locators (49 of about 70) and could not be read, so the wording and contents comparisons were not made against its text.
- Scope: the headings of Layers 1 to 7 (for example line 323, "(AEC II.2, III.4–6, IV)") and two section comments of `Suggested.lean` carry AEC chapter numbers. This change leaves them untouched.
- Licence: the provenance section takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision and no stated licence. This change leaves it untouched.
