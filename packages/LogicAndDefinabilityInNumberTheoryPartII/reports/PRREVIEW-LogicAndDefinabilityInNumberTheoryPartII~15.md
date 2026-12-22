# Review of LogicAndDefinabilityInNumberTheoryPartII (pull request #7211 at 5a4b330)
**Verdict:** accepted

**Summary.** Accepted: the three inherited supplier requests are now citations of LefschetzPencilsAndVanishingCycles §§3.10–3.11 and AdicCoefficientsAndComparisonsPartII §0.13, each of which states what 1.3, 1.4 and 5.4 use, and the pull request's title and description agree with this folder at this head. There is no finding and no small correction; two format notes remain, neither blocking. Nothing is left for a human to decide.

## N01 — The Merkurjev–Suslin reference is cited nowhere in the text

The `merkurjev_suslin` entry of the References in `TauCetiRoadmap/LogicAndDefinabilityInNumberTheoryPartII/README.md` (line 1631) has no citation in the layers: 1.6(b), line 537, gives the reduced norm criterion by its supplier section alone. Adding the attribution there beside the supplier citation would connect the entry to its use.

## N02 — The contract paragraph says the threefold section "uses the embedded resolution of §0.13", which its needs line does not cite

In the contract From AdicCoefficientsAndComparisonsPartII (line 1512), "§PA.0.12 … uses the embedded resolution of §0.13" reads as a dependency of the supplier's threefold section on its §0.13. That section applies Cossart–Jannsen–Saito's Corollary 0.4 directly and its needs line does not list §0.13; "uses the same embedded resolution that §0.13 states" would say what is the case. The same lines cite one supplier section with the prefix (`§PA.0.12`) and the next without (`§0.13`); one form throughout would read more easily.

## Previous findings

- No R-series finding was present at `ef89d56`.
- C01 — repaired: 1.3 and 1.4 cite LefschetzPencilsAndVanishingCycles §3.11, 1.4 cites AdicCoefficientsAndComparisonsPartII §0.13, 5.4 cites LefschetzPencilsAndVanishingCycles §3.10; no request remains in the scope list or the contracts.
- N01 — not repaired: the reference at line 1631 is still cited nowhere in the text. Carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 5.4 through LefschetzPencilsAndVanishingCycles §3.10 (fibration over `κ` through `C`) | `ℙ¹×ℙ¹` over `𝔽₂`, `C` a fibre of pr₁; `ℙ²`, `f = x₀`, `g = x₁`, `C = {x₂ = 0}` and `C = {x₀ = 0}` | pr₂: `C → ℙ¹` onto, `k₁ = 𝔽₂(t) ⊆ O_v`. pr₁: `v(s) = 1 ≠ 0`, fails. `ℙ²`: `(f/g)|_C = x₀/x₁` transcendental; on `{x₀ = 0}` it is `0`, excluded since `f(P) ≠ 0` is required. | supplier's `B = ℙ¹_κ` is a smooth projective geometrically integral curve; 5.4's clauses all supplied | none |
| 1.4, condition `(G)_{2,d−2}` through AdicCoefficientsAndComparisonsPartII §0.13 | `Z = 𝔸²`, `X` = origin; `X = V(xy)`; `X = Z = Spec k`; `d = 3` | Origin: blow-up, preimage `ℙ¹`, degree 1 (odd). `V(xy)`: identity works. `X = Z`: preimage of codimension 0, excluded by nowhere dense. `d = 3`: `dim W ≤ 1 ≤ 2`, `W` proper closed in irreducible `X′`, so nowhere dense. | hypotheses of §0.13 cover every `W` of `(G)`; birational degree 1 is prime to 2 | none |
| 1.3 and 1.4, sections over the base through LefschetzPencilsAndVanishingCycles §3.11 | `X = ℙ²` over `𝔽₂`, `L = O(1)`, `Y = ∅`; `Y = {xyz = 0}` | `Y = ∅`: any line is regular and ample, `N = 1`. Triangle: `x + y` passes through `[0:0:1]` (three lines at a point, not snc); `x + y + z` meets the sides at `[0:1:1]`, `[1:0:1]`, `[1:1:0]`, snc. | supplier's perfect field or perfect-residue trait contains the finite cases used; large `N` needed in general (Poonen 2004, Theorem 3.1) | none |

The rows for the untouched statements stand as in the previous review, of `ef89d56`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3; Layer 1 Dependencies | LefschetzPencilsAndVanishingCycles §3.11 | yes | yes | perfect field or excellent henselian trait with perfect residue field; contains finite field and finite residue field |
| 1.4; Layer 1 Dependencies | LefschetzPencilsAndVanishingCycles §3.11 | yes | yes | base `Spec 𝔽₂` |
| 1.4; Layer 1 Dependencies | AdicCoefficientsAndComparisonsPartII §0.13 | yes | yes | regular excellent ambient scheme of any dimension, reduced nowhere dense closed subscheme of dimension at most two |
| 1.4; 5.4; Layer 1 Dependencies | AdicCoefficientsAndComparisonsPartII §0.11 | yes | yes | projective resolution of quasi-excellent surfaces |
| 1.3; Layer 1 Dependencies | AdicCoefficientsAndComparisonsPartII §6.8 | yes | yes | Gabber's prime-to-ℓ alterations over a one-dimensional base |
| Layer 1 Dependencies | LefschetzPencilsAndVanishingCycles §0.10 | yes | yes | absolute purity |
| 5.4; Layer 5 Dependencies | LefschetzPencilsAndVanishingCycles §3.10 | yes | yes | smooth projective geometrically integral surface over a finite field, `B = ℙ¹_k`, strict transform of `C` onto `B`, all over `k` |
| 1.3 (unchanged items of the changed needs line) | DeligneWeightsAndPurity §§7.12, 7.15; NormResidueIsomorphism §7.3; SchemeAndStackFoundations §2.15 | yes | yes | as in the review of `ef89d56` |
| 5.4 (unchanged item of the changed needs line) | AlgebraicCurves Layer 12 | yes | yes | as in the review of `ef89d56` |

- Source locators checked against the text: 3 (kerz_saito Theorem 3.2 with Definition 3.1, p. 14, kerz_saito line 699; kerz_saito condition `(G)` and Remark 6.1(2), pp. 30–31, kerz_saito lines 1562–1572; cossart_jannsen_saito Corollary 0.4, cossart_jannsen_saito line 131). The seeded sample falls in no changed passage.
- Cross-roadmap citations resolved at this head: the nine rows above; LefschetzPencilsAndVanishingCycles §3.10 is on main, §3.11 and AdicCoefficientsAndComparisonsPartII §0.13 are added by this pull request at the ends of their layers.
- Automatic checks: every worker check passed; none set aside. Own runs: `depcheck: 82 roadmaps, 344 edges, 0 problem(s)`; `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: nine `declaration uses sorry` warnings and nothing else; the file is unchanged since `ef89d56`, so signature and padding probes were not repeated.
- Fingerprint changes: every entry of this folder (Layers 1 and 5 with their sections, and the contract paragraph) is recorded and read as editorial; the statements of 1.3, 1.4 and 5.4 are word for word those of main, and only requests became citations.
- Record: no layer or item of the README on main is removed or retitled; no file outside the pull request's own folders and its record changes; `core = true` is set.
- Pull request text: the title and the sentences of the description on this folder (the citations of NormResidueIsomorphism §7.3 and SeveriBrauerVarietiesAndMerkurjevSuslin §§1.5 and 3.4, and the three requests replaced by LefschetzPencilsAndVanishingCycles §§3.10 and 3.11 and AdicCoefficientsAndComparisonsPartII §0.13) agree with the head; nothing a reader must know is left out.
- Filed text: none found.

Overlap check: read QuadraticFormInvariantsPartII, AdicCoefficientsAndComparisonsPartII, LogicAndDefinabilityInNumberTheory; nothing shared. The three inputs the change cites are owned by LefschetzPencilsAndVanishingCycles §§3.10–3.11 and AdicCoefficientsAndComparisonsPartII §0.13, and this roadmap states none of them.

Source independence: changed passages only. Three changed passages (the contract paragraphs for §0.13, §3.11 and §3.10) compared with two sources, kerz_saito and cossart_jannsen_saito; none shared beyond what the hypotheses force. Largest locator share remains dittmann_pop, as at `ef89d56`; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 7–8 are Dittmann–Pop's single-sentence characterization of finitely generated fields (2023, Theorem 1.2), the strong form of Pop's elementary-equivalence problem (2002, 2017). The changed Layer 1 inputs are the norm residue theorem inside Kerz–Saito's Hasse principle (2012, Lemma 7.3) and Merkurjev–Suslin's reduced norm criterion as Pop uses it (2017, §2C(2)). Rests on the README and on kerz_saito and pop_eei2.

Scope: mainstream mathematics — the change re-cites two inputs and adds no section, target or source, so it passes as a correction. Headline sources: Dittmann–Pop, Annals of Mathematics 198 (2023), verified on the journal's page; Pop, Algebra & Number Theory 11 (2017), verified from the msp.org copy.

## Filed text

Filed text: none found.

## Not verifiable

- merkurjev_suslin, kato_hasse, moret_bailly and lenstra_cm: settled as uncertified; untouched by this change.

## Source issues

- **Error** in cossart_jannsen_saito at Corollary 0.4, printed page 5: the source says every reduced closed subscheme of dimension at most two of a regular excellent scheme has such a modification with divisorial preimage; it should be restricted to nowhere dense subschemes (for `X = Z = Spec k` the preimage has codimension zero); affects a stated result.

## For the human reviewers

- none
