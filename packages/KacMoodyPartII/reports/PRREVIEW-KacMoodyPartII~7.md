# Review of KacMoodyPartII (pull request #3308 at 9d47f32)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the last reviewed head, and this round read the pull request's title and description against it: every sentence checked agrees with the head, and the small correction of the previous review (a description written for an earlier head) is repaired. Two format notes are carried over, neither blocking, and one question to the author is asked again. Five points are left to the human reviewers: the finite-type restriction of the integral statements, a statement that KLRAlgebras' open head also proves, the Provenance section, the texts no AI review could read, and the hosting of three sources.

## N01 — Two lines of the README are still broken irregularly

Line 944 (the route of the Weyl-lattice item of 6.3) runs to 118 characters, and in 4.1 the locator "(Joseph 1995, §6.4)" stands alone on line 598 after a one-word line. Unchanged from the previous review.

## N02 — Lusztig's form on `V(λ)` in 1.4 is cited without a place in the book

The item of 1.4 (line 349) cites "(Lusztig 1993)" with no chapter or section, and the entry for that book in the References lists no passage on the form on `V(λ)`. Would the item name the section, and the References list it? Unchanged from the previous review.

## Questions for the author

- Scope and ownership still says of the integrality over `ℤ[v, v⁻¹]` outside finite type that "the known proofs go through the geometric construction, as far as the sources read here go", while the Provenance section records that the README of `lie-lean` describes Lusztig's canonical bases with integral forms over `ℤ[v, v⁻¹]`. Does that formalization prove the integrality of the canonical basis of `f` outside finite type, and by which route? If it is algebraic, the hedge is out of date. I could not read Lusztig 1993 or Kashiwara 1991, and of `lie-lean` only its README.

## Previous findings

- C01 (the description was written for an earlier head) — repaired: the description now says "It states nine theorems", names KLRAlgebras as second consumer with its items (0.1, 1.2, 3.2, 5.2, 6.4) and as owner of the general freeness, and describes the Provenance section.
- N01 (two irregular line breaks) — not repaired: line 944 is 118 characters; line 598 holds only "(Joseph 1995, §6.4). *Needs:* 0.3." Raised again as N01.
- N02 (no locator for Lusztig's form in 1.4) — not repaired: line 349 still reads "(Lusztig 1993)". Raised again as N02.
- Question (the hedge in Scope) — the sentence is unchanged; asked again above.

## Verified sound

The diff changes no statement; the rows are statements the description cites, recomputed against the head.

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 6.1 transport, as the description states it: `Tᵢ^S = Tᵢ ∘ Ad(Kᵢ)`, factor `v^(−dᵢ⟨β,hᵢ⟩)` on `U⁻_(−β)` | `β = αᵢ`; `β = αⱼ`, `j ≠ i`; `eᵢ` | `KᵢFⱼKᵢ⁻¹ = v^(−dᵢaᵢⱼ)Fⱼ`: `−2dᵢ` for `j = i`, `ndᵢ` for `n = −aᵢⱼ`; `Tᵢ(Ad Kᵢ(eᵢ)) = −FᵢKᵢ² = −fᵢtᵢ` | description, 6.1 and its Checks agree | none |
| 6.3 negative control, cited by the description and by QuantumGroupsAtRootsOfUnity 5.3 | `A₂`, words `121`, `212`, degree `α₁+α₂` | `F₂F₁ = (F₂F₁ − vF₁F₂) + v·F₁F₂`; coefficient `v ∉ ℤ[v⁻¹]`, but `v ∈ ℤ[v]` | both texts carry the same check; holds | none |
| 2.1 string bound, as the description states it (`uₙ = 0` unless `⟨λ+nαᵢ,hᵢ⟩ ≥ n`) | `Vᵢ(l)`; `V(0)`, `n = 1` | `uₙ` highest of weight `l = ⟨λ+nαᵢ,hᵢ⟩`, `fᵢ^(n)uₙ ≠ 0` needs `n ≤ l`; in `V(0)`: `1 ≤ 0` false | matches `existsUnique_kashiwaraOperators` (hypothesis `(n : ℤ) ≤ coweight D i (lam + n • D.root i)`) | none |
| 1.3 in every characteristic, as the description states it | Banff Theorem 2.1 | source line 331 assumes characteristic 0; lines 338–339 conjecture the general case; README 1.3 cites it for characteristic 0 and routes through QuantumEnvelopingAlgebras 2.3 | description, README and source agree | none |
| "It states nine theorems" | elaboration | nine `sorry` warnings, at lines 253, 261, 354, 362, 372, 400, 419, 477, 506; the nine names are those the description lists | agrees | none |
| Consumer lists of the description | README Downstream consumers; the two open heads | QuantumGroupsAtRootsOfUnity: 0.1, 5.2, 5.4, (P), (G1), (G2) 6.3, (W) 6.3–6.4, (C) 1.3, (S) 1.5; KLRAlgebras: 0.1, 1.2, 3.2, 5.2, 6.4; same lists on both sides | agrees | none |

The rows for all other statements stand as in the previous review, of `9d47f32`.

- Description sentences checked against the head: all four prose paragraphs and the five open points; none contradicted. Title: the roadmap is not on main, the pull request adds it, and nothing outside the folder changes.
- Source locators checked this round: 1 (Banff Theorem 2.1 and the conjecture after it, source lines 331–339). The description's two lists of works (read, cited by locator) equal the two lists of the References.
- Cross-roadmap citations resolved: KacMoody on main (its Scope names "KacMoody, Part II" for the quantum theory, lines 1211–1219; 6.3 is its Littlewood–Richardson section); QuantumEnvelopingAlgebras and RootSystems on main; QuantumGroupsAtRootsOfUnity at its open head (5.3 cites contract (P) and carries the `A₂` check; its supplier section lists 0.1, 1.2–1.3, 1.5, 5.2, 5.4, 6.3, 6.4); KLRAlgebras at its open head (cites 0.1, 1.2, 3.2, 5.2, 6.3, 6.4).
- Library declarations: `Suggested.lean` imports `Mathlib` and `TauCeti.QuantumGroups.QuantumInteger.Basic` only, as the description says; `CartanDatum.simpleTorus` is declared in `Suggested.lean` (line 92).
- Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`, nine `sorry` warnings and nothing else; no `set_option`.
- Automatic checks: all passed on this head.
- One-tactic probe and elaborated signatures: unchanged file, results stand as in the previous review.

Overlap check: read KLRAlgebras, QuantumGroupsAtRootsOfUnity, QuantumEnvelopingAlgebras, KacMoody, SchubertGeometry (the last as in the previous review). `V(λ)` with its simplicity and uniqueness, `f_A`, `V_A(λ)` and their stability, `ψ`, `ψ_λ`, the global and canonical bases in finite type: owner KacMoodyPartII, cited by KLRAlgebras and QuantumGroupsAtRootsOfUnity. Freeness of `f_A` and `V_A(λ)` over `A` for every symmetrizable datum: owner KLRAlgebras, named so in both texts. The kernel of `f → V(λ)`: owner KacMoodyPartII (1.2, 3.2); KLRAlgebras' open head cites 3.2 and proves the variant for `x ↦ x v_Λ` itself (see the human reviewers' section). `f`, `U`, `Tᵢ`, `U_A`: owner QuantumEnvelopingAlgebras. The path crystal: owner KacMoody.

Source independence: changed passages only: the folder has none, so no new passage was compared; as in the previous review, 16 passages compared with 5 sources, none shared beyond formulas and standard names; largest share Banff, 60 of 118 locators in the layers; contents compared with Banff: independent. Saito 1994, Lusztig 1993 and Joseph 1995 could not be read.

Research link: Layers 2–3 and 5 are Kashiwara's crystal and global bases (Kashiwara 1991, 1993); Layer 4 is the path-model comparison (Kashiwara 1996; Joseph 1995); Layer 6 is Saito's PBW theorem (1994) with Lusztig's bar-unitriangularity (Lusztig 1990, 1996; Beck–Nakajima 2004), feeding the canonical bases of QuantumGroupsAtRootsOfUnity and the categorification theorems of KLRAlgebras. Rests on the README and on Banff, Kashiwara1993.

## Not verifiable

- Saito 1994 (6.1–6.2 and the items of 5.5 and 6.3 that cite it): not read directly, only as restated in Kimura2012 (previous review).
- Lusztig 1993, Lusztig 1996 Proposition 1.9, Lusztig 1990 §§2–3: no legal copy.
- Joseph 1995 §6.4, Jantzen 1996, Hong–Kang 2002, Kashiwara 1991 and 1994, Grojnowski–Lusztig 1993, Kashiwara–Saito 1997: not read.
- `lie-lean`: only its README was read, by the previous review; the description's sentences about it were compared with the README's Provenance section, not with the repository again.
- The description's sentence that Beck–Nakajima's Proposition 3.36(a) uses Lusztig 1996, Proposition 1.9 was compared with README 6.3, not with the paper again this round.

## Source issues

- none

## For the human reviewers

- Scope: the integral statements over `ℤ[v, v⁻¹]` (canonical basis, Weyl lattices) are targets in finite type only; README Scope and ownership says the general proofs are geometric and no roadmap owns them.
- Coordination: README 1.2 and 3.2 prove the kernel of `f → V(λ)` is `Σᵢ f θᵢ^(1+⟨λ,hᵢ⟩)`; the open head of KLRAlgebras (its 6.1) cites 3.2 and proves the same kernel for `x ↦ x v_Λ` itself.
- Licence: the Provenance section (README lines 1057–1073) describes A. Ellis's `lie-lean` (Apache-2.0) and says nothing is imported from it. `Suggested.lean` was not compared with that repository's code.
- Not tested: the description says no expert in crystal bases has reviewed the roadmap. Layer 4 (Joseph §6.4), 6.1–6.2 (Saito, read only through Kimura2012) and the lemmas from Lusztig 1993 and 1996 rest on texts no AI review could read.
- Licence: Banff, Kashiwara1993 and Kashiwara1996 were read from Kashiwara's page on the RIMS server, as the author's own page; the Kashiwara 1996 PDF carries an AMS stamp licensing it to Kyoto University.
