# Review of GeometricSatakeAndFusionPartII (pull request #9115 at a2a5ef8)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 38 changed lines since `f810aee`. The change replaces four gap labels and the proof of §8.6 by citations of NearbyCyclesAndCentralSheaves, the roadmap this pull request adds; each new citation was opened and states what the citing section uses. Changes are needed on three points, none of them a false statement: the two roadmaps now supply each other (R01), the scope section still says this roadmap owns §8.6 while §8.6 says the theorem is the other roadmap's (R02), and §8.1 gains a statement that the fingerprint record classifies as editorial (R03). There are three small corrections and one format note, none blocking; one question is left for the human reviewers.

## R01 (P2) — GeometricSatakeAndFusionPartII and NearbyCyclesAndCentralSheaves now cite each other as suppliers

With this change §§7.1, 7.4, 7.5, 8.1 and 8.6 need NearbyCyclesAndCentralSheaves §§2.5, 2.6 and 5.1–5.5 (lines 917, 949, 959, 1034, 1110), and the same pull request has NearbyCyclesAndCentralSheaves §5.7 need "GeometricSatakeAndFusionPartII §2.5" (its line 844) and §11.2 need "GeometricSatakeAndFusionPartII §0.5" (its line 1454). No section-level cycle results (§§2.5 and 0.5 here do not rest on Layers 7–8, and the cited §§5.1–5.5 there do not rest on its §5.7 or §11.2), but neither roadmap can be placed before the other in the merge order, and a roadmap has one direction of supply.

The smallest repair is on the side with the fewer and lighter edges: NearbyCyclesAndCentralSheaves §5.7 uses of §2.5 only the rank-2, two-lattice chain with its chart xy = ϖ, which its own §1.5 already treats, and §11.2 uses of §0.5 only the uniqueness of a proper flat scheme with prescribed diamond, which is DiamondsAndVStacksPartII §D10.15. State or cite those there and drop the two items naming this roadmap from those `*Needs:*` lines (a prose pointer to this roadmap's §§2.5 and 3.7 may stay). The alternative, moving §§7.4–7.5 and 8.6 out of this roadmap, is far larger.

## R02 (P2) — The scope section still says this roadmap owns §8.6, whose text now says the theorem is NearbyCyclesAndCentralSheaves §5.2

A reader cannot tell who proves centrality. §8.6 (line 1104) now ends "This is the existence theorem of NearbyCyclesAndCentralSheaves §5.2 … its proof is there", and the sentence "This roadmap owns this statement; its place is GeometricSatakeAndFusion Layer GS4" was removed from it. The scope section (line 1136) still reads: "Sections 8.5 and 8.6 state the parahoric Hecke-centre results and the centrality of integral nearby cycles that these trace theorems use; this roadmap owns them, and their place is SmoothRepresentationsOfLocalGroups Layer SR.3 and GeometricSatakeAndFusion Layer GS4." NearbyCyclesAndCentralSheaves, under "This roadmap owns", lists "the central functor at every parahoric level with its coherent centrality", and its §5.2 states and proves the isomorphism Ψ(A)⋆B ≅ B⋆Ψ(A) for the same four classes of coefficient rings and every parahoric level. So the statement has two declared owners.

Repair: in the scope sentence keep §8.5 as owned here, and say of §8.6 that it restates, for F of characteristic zero, the existence theorem owned by NearbyCyclesAndCentralSheaves §5.2. §8.6 itself stays under its id with its statement, as it does at this head.

## R03 (P2) — §8.1 gains a statement, and the fingerprint record classifies the change as editorial

The record has one entry for the whole roadmap, `kind = "editorial"`, 96 sections. For §§7.1, 7.4, 7.5 and 8.6 that is right: gap labels become sections of a supplier, and §8.6 keeps its statement. §8.1 is different. On `main` its monodromy theorem asserts unipotence of splitting-field inertia only "in the tame Pappas–Zhu polynomial-model range". The head adds (line 1024): "The unipotence of the splitting-field inertia on the nearby cycles of IC_μ holds also without a tameness hypothesis, for every connected parahoric, by NearbyCyclesAndCentralSheaves §§5.1 and 5.5", with those sections added to its `*Needs:*`. Whoever completes §8.1 at this head must derive that statement (NearbyCyclesAndCentralSheaves §5.5 is at Iwahori level; the passage to a parahoric level goes through π_∗Z(V) ≅ Z_𝒢(V) of its §5.1(1) and the equivariance of that isomorphism); a completion recorded against the text on `main` did not. That is "gains a required statement" in the sense of **Changing a section**.

Repair: give §8.1 an entry of its own with `kind = "strengthened"` and leave the other sections editorial (`tauceti-roadmap fingerprints --pr 9115 --kinds FILE` writes per-section entries); the record file has not landed, so it can still be changed.

## C01 — §7.4 uses the Wakimoto objects and the standard and costandard objects of NearbyCyclesAndCentralSheaves, but its `*Needs:*` names only §§5.3–5.4

The statement of §7.4 bounds a stalk of J_ν, and its route compares J_ν with a costandard object and chooses the Borel subgroup so that one extremal piece is standard (lines 941–943). J_ν is defined, and identified with ∇ for dominant and Δ for antidominant weights, in NearbyCyclesAndCentralSheaves §4.1; Δ_w and ∇_w are its §3.1. On `main` the gap label for the Wakimoto filtration stood for all of this. Adding "NearbyCyclesAndCentralSheaves §§3.1 and 4.1" to the `*Needs:*` of §7.4 (and to the Layer 7 Dependencies) makes the edge explicit.

## C02 — Twenty-four gap labels remain from `main`

The change removes four gap labels by citing sections that now exist; twenty-four distinct `gap:` labels inherited from `main` remain, among them `gap:general-tube-cohomology` and `gap:schubert-geometric-unibranchness` in the very `*Needs:*` lines this change edits, and `gap:very-special-faithful-cohomology` in §8.1. Not blocking. The same repair is offered for each: state it in its supplier as a new section at the end of the named layer and cite it, or state it here if it is special to this roadmap.

## C03 — The description does not say that §8.6 loses its proof route and that §8.1 gains a statement

The title is "New roadmap: nearby cycles, central sheaves and the Wakimoto filtration" and the description says of this folder only: "Part II had four gap labels for this subject, which are now citations." A reader should also learn that the proof sketch of §8.6 is removed in favour of NearbyCyclesAndCentralSheaves §5.2, that §8.6 and the Layer 8 Dependencies no longer cite GeometricSatakeAndFusion GS2 §§2.4 and 2.7 or GS4 §4.17 for it, and that §8.1 now asserts unipotent splitting-field inertia without tameness. One sentence under "Reuse of existing roadmaps" would do.

## N01 — Untouched text: `TauCetiRoadmap/GeometricSatakeAndFusionPartII/README.md`, §§7.1, 7.4, 7.5, 8.1 and elsewhere

Locators of the form "GL line 418", "AGLR line 121", "PZ line 3005" name lines of a private text extraction that no reader holds; the theorem and printed page beside each already suffice. For a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §8.6 centrality Ψ_𝒢(A)⋆B ≅ B⋆Ψ_𝒢(A), now cited from NearbyCyclesAndCentralSheaves §5.2 | G = T; SL₂ Iwahori with s₀ ≠ s₁; coefficient classes; field; level | T: convolution on X is commutative, both sides equal. SL₂: supports s₀s₁ vs s₁s₀, distinct, so the Check separates. Coefficients: 4 classes here = 4 classes in §5.2. Char 0 here ⊂ both chars there. Parahoric both. | holds; supplier covers the use | none (R02 on ownership) |
| §8.6 locator AGLR Proposition 6.17, p. 40; §6.2, p. 35 | opened | Proposition 6.17 at AGLR line 2239 under running head "40"; §6.2 "Over C" with F/ℚ_p complete discretely valued at AGLR line 1986, printed p. 35 | agrees | none |
| §8.1 new sentence: unipotent splitting-field inertia without tameness, every parahoric | GL₂ Iwahori, V standard; GL₂ hyperspecial; ramified norm-one torus; split torus | Iwahori: n ≠ 0, n² = 0 (unipotent, not trivial). Hyperspecial: trivial. Norm-one torus: Z(λ) = J₁, inertia of the splitting field trivial. Split torus: n = 0. Agrees with Check 3 of §8.1. | true; §5.5 last paragraph + §5.1(1) give it | R03 (record), no change of text |
| §7.1 tube count = dim H^(−d)(RΨIC_μ)_x; algebraicity now NearbyCyclesAndCentralSheaves §2.6 | GL₂ hyperspecial line; node xy = π; μ = 0 | disc: 1 component, H^(−1) stalk of F_ℓ[1] has dim 1. Annulus: 1 component, stalk dim 1. μ = 0: point, dim 1. | holds | none |
| §7.1 locator GL Lemma 5.1 and Theorem 4.7(1), pp. 9–10 | opened | Theorem 4.7 at GL line 401 (p. 9); Lemma 5.1 at GL line 418 under running head "10" | agrees | none |
| §7.4 extremal multiplicity one, now NearbyCyclesAndCentralSheaves §5.3 | GL₂ standard; GL₃ adjoint; ramified U₃ standard | GL₂: weights (1,0),(0,1), dim 1 each. GL₃ adjoint: 6 extremal weights dim 1, zero weight dim 2 (not extremal). U₃: X = ℤ⊕ℤ/2, extremal (±1,0) dim 1, lengths 2, 0, 2, d = 2. | §5.3 gives dim V(ν) = 1 on the W-orbit of μ for V irreducible | C01 |
| §7.4/§7.5 perversity of RΨIC_μ, now NearbyCyclesAndCentralSheaves §5.4 | Iwahori and parahoric level; coefficients F_ℓ | §5.4(2): Z_𝒢(V) perverse for every parahoric, every field algebraic over F_ℓ or ℚ_ℓ; GL₂ hyperspecial check there: pieces Λ_pt[−1], Rj_∗Λ[1], middle term Λ_P[1] perverse | covers both uses | none |
| Supplier contract paragraph "From TauCetiRoadmap.NearbyCyclesAndCentralSheaves" | each clause against §§2.5, 2.6, 5.1–5.5 | §2.6 proof uses only cells and stabilisers, no tubes; §5.3 "for every Borel subgroup that contains S"; §5.2 coefficients as listed; §5.5 inertia of a splitting extension | true as written | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 | NearbyCyclesAndCentralSheaves §2.6 | yes (this pull request) | yes | algebraic, finite-dimensional stalks, all parahoric levels |
| 7.1 | GeometricSatakeAndFusion GS4 §4.17 | yes | yes | unchanged item; section now also points to NearbyCyclesAndCentralSheaves §2.5 |
| 7.1 | DiamondsAndVStacksPartII §D11.5, Layers D11a–D11c | yes | yes | unchanged items |
| 7.4 | NearbyCyclesAndCentralSheaves §§5.3–5.4 | yes | yes, except the definitions of J_ν, Δ, ∇ | C01 |
| 7.4 | EtaleDualityAndPerverseSheaves §§2.1–2.3, 2.6–2.10 | yes | yes | unchanged item |
| 7.5 | NearbyCyclesAndCentralSheaves §2.6; §5.4 | yes | yes | algebraicity; perversity at Iwahori level |
| 7.5 | GeometricSatakeAndFusion GS4 §4.17; GS0 §0.40 | yes | yes | unchanged items |
| 7.5 | DiamondsAndVStacksPartII Layers D11a–D11c; §D11.21 | yes | yes | unchanged items |
| 8.1 | NearbyCyclesAndCentralSheaves §§5.1, 5.5 | yes | yes | Iwahori level in §5.5, parahoric through §5.1(1); R03 |
| 8.1 | GeometricSatakeAndFusion GS4 §4.17 | yes | yes | unchanged item |
| 8.1 | LefschetzPencilsAndVanishingCycles LPV.0, LPV.1, §§6.1–6.2, §1.11 | yes | yes | unchanged items |
| 8.1 | ClassicalAdicEtaleCohomology §4.5a | yes | yes | unchanged item |
| 8.6 | NearbyCyclesAndCentralSheaves §§2.5 and 5.2 | yes | yes | same coefficients, every parahoric, both characteristics |
| 8.6 | GeometricSatakeAndFusion GS0 §§0.5 and 0.32 | yes | yes | unchanged item |

- Source locators checked against the text: 2 of the seeded sample fall in changed passages (§7.1: GL Lemma 5.1, Theorem 4.7(1); §8.6: AGLR Proposition 6.17, §6.2); both agree. The other thirteen sampled targets lie in untouched, unaffected text and were not re-read.
- Cross-roadmap citations resolved: 14 rows above, all found at this head; the reverse citations NearbyCyclesAndCentralSheaves §5.7 → §2.5 and §11.2 → §0.5 found (R01).
- Record against `main`: no layer or item removed or renumbered; §8.6 keeps its id, title, statement and Check; only its proof route and ownership sentence go.
- Automatic checks: the dependency check reports 0 problems and the section check 0 findings when run at this head; the targeted build was run by the worker and passed; `Suggested.lean` is unchanged from `main` and was not elaborated again in this review. The one declaration `flat_standardChainScheme_hom` is untouched by the change.
- Downstream use: not repeated (a review of a change; the change adds no target).
- Overlap check: read NearbyCyclesAndCentralSheaves (scope, §§2.5–2.6, 5.1–5.5), GeometricSatakeAndFusion (the lines this pull request changes, §4.17), and searched ShimuraVarietiesPartII, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and DiamondsAndVStacksPartII for central sheaves and Wakimoto objects (none); shared object: centrality of nearby cycles, owner NearbyCyclesAndCentralSheaves §5.2 (R02). The two other open pull requests that change this folder merge cleanly with this one.
- Filed text: none found.
- `metadata.toml`: `math.AG`, `core = true`, unchanged.

Source independence: 4 passages compared with 2 sources (changed passages only: the new sentences of §§8.1 and 8.6 and the contract paragraph against AGLR §6.6 and GL §5), none shared; largest share KPZ, 43 of about 193 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The layers changed are the nearby-cycle inputs of Gleason–Lourenço (2024), unibranch local models, and of Anschütz–Gleason–Lourenço–Richarz (2022), centrality and the test function conjecture, following Gaitsgory's central sheaves; this rests on the README's own sources GL, AGLR and ALWY as opened here.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines rest on Pappas–Zhu (Invent. Math. 2013), Kisin–Pappas (Publ. IHÉS 2018), AGLR and GL (arXiv texts opened here); the two journal venues are as generally known and were not re-verified at publishers' pages in this review.

## Filed text

Filed text: none found.

## Not verifiable

- The thirteen sampled targets outside the changed passages (§§0.5, 2.2, 2.3, 2.8, 3.5, 4.3, 4.5, 4.7, 4.10, 6.1, 6.6, 7.6, 7.9): not re-read, because the change does not touch or affect them.
- The proofs inside NearbyCyclesAndCentralSheaves §§5.2–5.5: read for what they state and for their hypotheses, not refereed here; that roadmap has a review of its own.
- ALWY Theorem 4.17 and Corollary 4.19 (cited in §7.4, untouched): not reopened.

## Source issues

- none

## For the human reviewers

- This revision of a roadmap on `main` names as supplier a roadmap, NearbyCyclesAndCentralSheaves, that exists only in this pull request (`TauCetiRoadmap/GeometricSatakeAndFusionPartII/README.md` lines 917–1110); the two must merge together, and whether that is acceptable is a maintainer's decision.
