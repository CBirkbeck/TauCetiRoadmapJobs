# Review of PhiGammaModulesAndIwasawaCohomology (pull request #4880 at c6b0513)

**Verdict:** accepted

**Summary.** An incremental re-review of the 62 lines changed since `8ee6911`. The three findings of the previous review are repaired: §5.1 now takes finite `K/ℚ_p` for its finiteness and tower-limit arguments, §5.7's all-level criterion is over `ℚ_p` alone, and §3.6 again states the affinoid comparison with its source and target. The new general perfect-residue comparison of §3.6a is supported by Gao–Zhao, Theorems 10.6 and 10.10, and the new `ψ`-cokernel bound of §5.1 was recomputed and holds. No finding remains; there are six small corrections and two format notes, none blocking, and three points for a human to decide.

## C01 — §3.6a cites Gao–Zhao's Proposition 9.7 on the general base, but that proposition stands under the hypothesis that `K/ℚ_p` is finite

§3.6a (second half of its first paragraph) says "Compare the bounded overconvergent and Robba Frobenius complexes by their Proposition 9.7". In Gao–Zhao, §9.2 opens by assuming `K/ℚ_p` finite, and Lemma 9.6 and Proposition 9.7 are stated under it; a reader who opens the locator finds a statement on the wrong base. The half that §3.6a uses, `C_φ(D†)≃C_φ(D†_rig)`, is proved there by one citation, Kedlaya, *Slope filtrations for relative Frobenius*, Proposition 1.5.4, which needs no finiteness (Loeffler–Zerbes use the same proposition over their infinite-residue base in the proof of Proposition 2.3). Add that locator, for instance "by Kedlaya, Proposition 1.5.4, as in the proof of their Proposition 9.7".

## C02 — The *Needs* lines of §3.6 and §3.6a do not list the sections the new text uses

§3.6a's first paragraph ends "Use derived cyclotomic descent as in §3.7 at `p=2`", and its *Needs* line lists §§1.0, 1.3, 2.5, 3.2, 3.4.1 only; §3.6's first sentence now uses §3.6a, which its *Needs* line does not list. Neither creates a cycle (§3.7 needs §§0.6, 3.1–3.4 and 3.4.1; §3.6a needs nothing of §3.6). Add §3.7 (used at `p=2` only) to §3.6a's line and §3.6a to §3.6's.

## C03 — §3.4.1 and §3.7 each use the other at `p=2`, and neither says in which order

Unchanged since the previous review. §3.4.1 handles nontrivial 2-torsion by "derived descent from `K(μ₄)`" and says "Section 3.7 develops this adapter", but its *Needs* line lists only §§1.0, 3.1 and 3.4; §3.7's lists "§3.4.1’s Frobenius resolution over the torsion-free subtower". The mathematics is not circular: the torsion-free case of §3.4.1 over `K(μ₄)`, then §3.7, then the dyadic case of §3.4.1. Say so in §3.4.1 and add §3.7 (and §0.6) to its *Needs* line as used by the dyadic case only.

## C04 — The citation of Herr at the end of §3.4.1 covers the torsion case only, and Herr's `Γ` is not the README's

Unchanged since the previous review. Herr's Theorem 2.1 is for `p`-torsion representations, over perfect `k`, with a procyclic torsion-free `Γ_K`; the lattice and rational comparisons of the second paragraph over a general base, and the full `Γ_K=Gal(K(μ_{p^∞})/K)`, are this roadmap's extensions. Place the citation after the first paragraph, or add a clause saying which part Herr proves. (Gao–Zhao, Theorem 10.6, now cited in §3.6a, covers the lattice case on the completed ring for perfect `k` and every `p`, and could be cited here too.)

## C05 — The Conventions still leave the base field of §§1.1–1.2's affinoid statements to the clause "when they invoke …"

The false statement of §5.1 is gone, but the sentence of the Conventions that the previous review asked to replace is kept: Layers 2–5 use finite `K/ℚ_p` "when they invoke the KPX cohomology package, finite local Tate duality or a finite-local-field character space", and Layer 1 is mentioned only for §§1.0 and 1.2's field parts. §§1.1–1.2 cite KPX §2.2, whose Notation 2.2.1 fixes `K/ℚ_p` finite, so a reader cannot tell on which base their affinoid statements are claimed. One sentence in the Conventions, or "Here `K/ℚ_p` is finite" at the head of §1.1, settles it.

## C06 — The pull request's description still calls the general perfect-residue comparison "a further proof target"

The description says: "The general perfect-residue comparison on those rings is a further proof target." At this head §3.6a states that comparison for every p-adic field and every prime, with Gao–Zhao, Theorems 10.6 and 10.10, as its source, and keeps the Loeffler–Zerbes argument as an explicit `ψ` comparison over the completed unramified tower. The description also leaves out the new target of §5.1 (the size of the `ψ`-cokernel over a perfect residue field). Text that would be right: "The overconvergent and Robba comparisons over a general perfect residue field are stated in §3.6a after Gao–Zhao; the Loeffler–Zerbes argument is kept as the explicit `ψ` comparison over the completed unramified tower. §5.1 adds a bound on the `ψ`-cokernel over the general base."

## N01 — Leftover labels from before the supplier's sections were numbered

Unchanged: the supplier-contract paragraph says "Stage 2 supplies" and "Stage 3 supplies" where the rest of the README cites §F.6.2 and §F.6.3, and §5.7's first paragraph says "this reexport" after its opening verb became "Use".

## N02 — The two new citations are not tied to the reference list

Gao–Zhao is cited in §3.6a by an inline link and has no entry under References. The new paragraph of §5.1 cites "Cherbonnier–Colmez, §I.7, Lemmas I.7.2–I.7.3" without saying which of the two papers; it is CC-1999 (CC-1998 has no §I.7), whose reference entry lists §§II.1–II.3 only.

## Previous findings

- R01 — partly repaired: §5.1 now opens "For the tower comparison and the compactness and finiteness arguments below, take finite `K/ℚ_p`", and the Conventions name §5.1; the "when they invoke …" clause remains (C05, not blocking).
- R02 — repaired: the sentence "For the all-level image criterion take finite `K/ℚ_p`" is deleted, and the Conventions read "the all-level image criterion of §5.7 uses `K=ℚ_p`".
- R03 — repaired: §3.6 reads "construct the natural quasi-isomorphism `RΓ_cont(G_K,V) ≃ C_{φ,Γ_K}(D_rig(V))` from continuous Galois cochains to the arithmetic Herr complex over the Robba ring with coefficients in `A`".
- C01 — not repaired: §3.4.1's *Needs* line lists §§1.0, 3.1, 3.4 only; §3.7's lists §3.4.1 (C03 above).
- C02 — not repaired: "(Herr, …, Introduction and Theorem 2.1.)" still closes the second paragraph of §3.4.1 (C04 above).
- C03 — repaired: §3.6a states the comparison "For every p-adic field `K` and every prime `p`" with Gao–Zhao, Theorems 10.6 and 10.10; the repair brings C01 and C02 above.
- N01 — not repaired: "Stage 2 supplies", "Stage 3 supplies" and "this reexport" are unchanged (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §5.1 size of `ψ`-cokernel, general `K` | trivial `𝔽_p`-representation, `K=W(k)[1/p]`, `D=k((π))` | `ψ−1` bijective on pole strips, image contains `πk[[π]]`; cokernel `k/(x^p−x)`: `𝔽_p` for `k=𝔽_p`, infinite for `k=𝔽_p((t))^perf`; an `𝔽_p`-linear, not `k`-linear, quotient of `k` | true as stated | none |
| §5.1 lift to lattices | `D(T)` `p`-adically complete, `M` finite free over `W(k′)` surjecting mod `p` | `x=Σp^i m_i+(ψ−1)Σp^i y_i` converges in `M` and `D(T)`; surjection holds; `W(k)^n` is a `ℤ_p`-summand of `𝒪_K^n` | true | none |
| §5.1 finite generation of the cokernel | `K=ℚ_p` against `k=𝔽_p((t))^perf`, `T=μ_p` | finite `k`: `H²=ℤ/p`; infinite `k`: `k/(x^p−x)` infinite; section now restricted to finite `K/ℚ_p` | repaired | none |
| §3.6a general comparison | Gao–Zhao Notation 1.1 (perfect `k`, any `p`); `V=ℚ_p`, `K=ℚ_p` | Theorem 10.6: `D` and `D†` top rows for all `p`; Theorem 10.10(3): Robba; `h⁰,h¹,h²=1,2,0` on both sides | supported | C01, C02 |
| §3.6a explicit `ψ` comparison | Loeffler–Zerbes Propositions 2.3, 2.5, `F` over the completed unramified tower | `ψ−1` surjective on `D(T)`, `D†(T)`, `D†_rig(V)`, so `H²=0`; matches `H²(F,T)=0` for that `F` | supported | none |
| §3.6 affinoid comparison | `A=E`, `V` trivial, `K=ℚ_p`; merge base against head | `RΓ_cont`: `1,2,0`; Herr complex of `R_E`: `1,2,0`; Euler characteristic `−1=−[K:ℚ_p]`; source and target named at head | restored | none |
| §5.7 all-level criterion | paragraph base against Conventions | both `K=ℚ_p`; inserted finite-`K` sentence gone | consistent | none |

The rows for the untouched statements stand as in the previous review, of `8ee6911`.

- Source locators checked against the text: 7 (Gao–Zhao Notation 1.1, Proposition 9.7, Theorems 10.6 and 10.10; Loeffler–Zerbes Propositions 2.3 and 2.5; CC-1999 Lemmas I.7.2–I.7.3, its text lines 405–432).
- Seeded sample in changed passages: 3.6a and 5.1, both checked above; no other sampled target falls in a changed passage.
- Library declarations: none touched by the change; `Suggested.lean` is unchanged since `8ee6911`, both elaborated signatures carry every binder.
- Cross-roadmap citations: none added by the change; the files changed elsewhere in the pull request (five READMEs, all its own folders) alter no section this roadmap cites (NoncommutativeAndEquivariantIwasawa §§F.3, F.6 keep their ids and subjects).
- Dependency check: `depcheck: 34 roadmaps, 162 edges, 0 problem(s)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: one warning, `sorry` at `wittProjective_of_flat_phi`.
- Record: 8 layers at the merge base, none removed or retitled; headings added 3.4.1 and 3.6a, none removed.

Overlap check: read PadicHodgeTheory, PadicHodgeRegulators, SelmerIwasawaCohomology, WachLatticesOverTheCyclotomicTower; nothing shared (they cite this roadmap's sections and own none of its objects; the period boundary is owned by NoncommutativeAndEquivariantIwasawa §F.6 and only used here).

Source independence: changed passages only; 3 passages compared with 3 sources (Gao–Zhao, Loeffler–Zerbes, CC-1999), none shared beyond the exact sequence `0 → D†(T) → D†(T)[1/p] ⊕ D(T) → D(T)[1/p] → 0`, which the mathematics forces; largest share KPX, about 90 of about 190 source mentions; contents not compared (no layer added, removed or reordered).

Research link: the change places Herr's 1998 comparison, Gao–Zhao's comparison over perfect residue fields (arXiv 2024, v3 2025) and the Loeffler–Zerbes (2025 preprint) `ψ` comparison beside Liu (2008) and Kedlaya–Pottharst–Xiao (2014) for finite `K/ℚ_p`; rests on the README's references and the texts read.

## Not verifiable

- Kedlaya, *Slope filtrations for relative Frobenius*, Proposition 1.5.4, was not opened; C01 rests on how Gao–Zhao and Loeffler–Zerbes use it.
- KPX Proposition 2.3.7 was not re-opened for the restored sentence of §3.6 (read in an earlier round).
- Colmez, *Représentations de GL₂(ℚ_p) et (φ,Γ)-modules*, and Dospinescu–Le Bras were not opened; the repair of R02 was checked against the README's own paragraph.

## Source issues

- **Gap** in Gao–Zhao, *Cohomology of (φ,τ)-modules* (arXiv:2402.02492v3) at Theorem 10.10, proof, Step 3, p. 29: the source applies Proposition 9.7 for every perfect residue field although §9.2 assumes `K/ℚ_p` finite; it should invoke Kedlaya's Proposition 1.5.4 directly, which the half used rests on and which needs no finiteness; affects nothing.

## For the human reviewers

- Scope: §3.6a's general comparison rests on Gao–Zhao, arXiv:2402.02492v3 (20 May 2025), read as a preprint; whether it is published was not checked.
- Scope: §3.6a's explicit `ψ` comparison rests on Loeffler–Zerbes, arXiv:2511.08793v2, an unpublished preprint; its Proposition 2.3 credits an unpublished argument of Berger and Steingart.
- Scope: the bound on the `ψ`-cokernel over a general perfect residue field (§5.1, last paragraph) is stated by no cited source; CC-1999 Lemmas I.7.2–I.7.3 are for finite `K/ℚ_p`. It was recomputed in this review.
