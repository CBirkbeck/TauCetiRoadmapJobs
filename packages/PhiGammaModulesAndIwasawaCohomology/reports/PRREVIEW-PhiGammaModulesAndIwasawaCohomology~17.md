# Review of PhiGammaModulesAndIwasawaCohomology (pull request #4880 at 8ee6911)

**Verdict:** needs changes

**Summary.** An incremental re-review: this roadmap's folder is byte-for-byte the same as at `035b47c`, and the commit since then changes five other READMEs, none in a passage that cites this roadmap. The three findings of the previous review therefore stand and changes are still needed: §5.1 asserts over the general perfect-residue base a finiteness of the `ψ` cokernel that fails there; §5.7 states its all-level criterion over two different base fields; and §3.6 no longer says what the affinoid comparison is a map between. The three small corrections and the format note also stand, none blocking; two points are left for a human to decide.

## R01 (P2) — With `K` a general p-adic field, §5.1 asserts that the `ψ` cokernel is finitely generated over `ℤ_p`, which fails for an infinite residue field, and the Conventions do not put §5.1 on the finite base

The Conventions fix `K` with an arbitrary perfect residue field and restrict to finite `K/ℚ_p` only the theorems of Layers 2–5 that "invoke the KPX cohomology package, finite local Tate duality, a finite-local-field character space, or the all-level image criterion" (lines 68–70). §5.1 invokes none of the four and carries no hypothesis on `K` of its own, so read with the Conventions it holds over the general base; its third paragraph (line 2101) says "the `ψ` cokernel is finitely generated over `ℤ_p`".

That is false there. Take `k` the perfection of `𝔽_p((t))`, `K=W(k)[1/p]` and `T=μ_p`. Then `H²(K,μ_p)=Br(K)[p]≅H¹(k,ℤ/p)=k/(x^p−x)` (the `p`-part of `Br(k)` vanishes for perfect `k`), and this is infinite: `k` has the Galois group of `𝔽_p((t))`, where the classes of `t^{−m}`, `m` prime to `p`, are independent. By the comparison of §3.4.1, which holds for perfect `k`, this group is `D(T)/(ψ−1,γ−1)`, a quotient of `D(T)/(ψ−1)`; but a finitely generated `ℤ_p`-module killed by `p` is finite. The Summary does say that the finiteness theorems are on the finite-local-field domain, but no sentence a reader of §5.1 meets makes it so.

The same gap leaves the base of other sections open: §§1.1–1.2 cite KPX §2.2, whose Notation 2.2.1 fixes `K/ℚ_p` finite, and the Conventions mention Layer 1 only for the field parts of §§1.0 and 1.2. The smallest change is in the Conventions: replace the "when they invoke …" clause by a statement of which sections are on the general base (§§0.6 cochains, 1.0, the field models of 1.2, 3.4.1, 5.0's definition, 5.6a, the first two paragraphs of 5.7, 6.0, 6.1) and that every other section of Layers 1–5 takes `K/ℚ_p` finite; or add "Here `K/ℚ_p` is finite" at the head of §5.1 and of each section meant to stay there.

## R02 (P2) — §5.7 states the all-level image criterion for `K=ℚ_p` and, in the inserted sentence, for finite `K/ℚ_p`

The third paragraph of §5.7 opens "Now specialize to `K=ℚ_p` and the Dospinescu–Le Bras setting": `Π` is a representation of `GL₂(ℚ_p)`, `V` one of `G_{ℚ_p}`, and the argument uses `H_{ℚ_p}` and `Γ_{ℚ_p}`. In the middle of that paragraph (line 2399) stands "For the all-level image criterion take finite `K/ℚ_p`", and the Conventions (line 70) list the criterion among the finite-`K` theorems. An implementer cannot tell which statement is the target: over a finite `K≠ℚ_p` the paragraph's hypotheses do not parse (there is no `Π` for `G_K`), and every locator given (Colmez, Propositions VI.4.13 and VI.4.15, §VIII.2; Dospinescu–Le Bras, Theorems 1.9 and 8.3) is over `ℚ_p`.

The smallest change: delete the inserted sentence, so that the criterion keeps the paragraph's `K=ℚ_p`, and say in the Conventions that the all-level image criterion is over `ℚ_p`. If a finite-`K` criterion is intended, it needs its own statement (which `V`, which weights) and a locator.

## R03 (P2) — §3.6 no longer states the affinoid Herr comparison: its source and target are gone

On `main`, §3.6 constructs "the affinoid Herr comparison for V for a finite-projective `A` representation" as a natural roof "from native continuous derived Galois cochains to the arithmetic Herr complexes of the realizations". At this head the first paragraph (lines 1612–1614) reads "The ordinary affinoid comparison below takes finite `K/ℚ_p` and a finite-projective `A`-representation. It extends the field roof and preserves restriction, transfer and coefficient pairing." Nothing below states it: what follows is the Tate–Sen route and the period-resolution acyclicity. The item, which §§3.8 and 5.4 use and other roadmaps cite by this section number, has kept its name and lost its statement.

Restore one sentence under §3.6, for instance: for finite `K/ℚ_p` and a finite projective `A`-module `V` with continuous `A`-linear `G_K`-action, construct the natural isomorphism in the derived category from `RΓ_cont(G_K,V)` to the arithmetic Herr complex of its realization `D_rig(V)`, compatible with base change in `A` (KPX Proposition 2.3.7, p.22, already cited there). The integral comparison is not affected: §3.4.1 states it.

## C01 — §3.4.1 and §3.7 each use the other at `p=2`, and neither says in which order

§3.4.1 handles nontrivial 2-torsion by "derived descent from `K(μ₄)`" and says "Section 3.7 develops this adapter", but its *Needs* line (line 1370) lists only §§1.0, 3.1 and 3.4; §3.7's *Needs* line (line 1685) lists "§3.4.1’s Frobenius resolution over the torsion-free subtower". Read as section-level dependencies this is a cycle. The mathematics is not circular: the torsion-free case of §3.4.1 (over `K(μ₄)`) comes first, then §3.7, then the dyadic case of §3.4.1. Say so in §3.4.1 and add §3.7 (and §0.6, for the coherent quotient action) to its *Needs* line as used by the dyadic case only.

## C02 — The citation of Herr at the end of §3.4.1 covers the torsion case only, and Herr's `Γ` is not the README's

Herr's Theorem 2.1 is for `p`-torsion representations, over perfect `k`, with `K_∞` the cyclotomic `ℤ_p`-extension, so that his `Γ_K` is procyclic and torsion-free; his introduction passes to lattices and rational representations only for a finite residue field. The lattice and rational comparisons of the second paragraph over a general base, and the full `Γ_K=Gal(K(μ_{p^∞})/K)` with its torsion, are this roadmap's own extensions (both sound at the derived level). Place the citation after the first paragraph, or add a clause saying which part Herr proves.

## C03 — The general perfect-residue case in §3.6a is called "a further proof target" but has no statement of its own, no locator and no route

The last three sentences of §3.6a (lines 1666–1669) name a target, the overconvergent and Robba comparisons over an arbitrary p-adic field, and say what its proof may not use, but give no source and no input. As written an implementer has a goal and nothing to build it from, and the Summary's "the coefficient-ring comparisons specified below" suggests more than §3.6a supplies. State it as a target with its hypotheses and either a locator or the inputs of an intended route; nothing else in the README consumes it, so no other section changes.

## N01 — Leftover labels from before the supplier's sections were numbered

The supplier-contract paragraph still says "Stage 2 supplies" and "Stage 3 supplies" (lines 3283 and 3285) where the rest of the README cites §F.6.2 and §F.6.3; and §5.7's first paragraph says "this reexport" (line 2372) after its opening verb became "Use".

## Previous findings

- R01 — not repaired: line 2101 still reads "the `ψ` cokernel is finitely generated over `ℤ_p`", and the Conventions (lines 68–70) still restrict to finite `K` only "when they invoke …".
- R02 — not repaired: line 2399 still reads "For the all-level image criterion take finite `K/ℚ_p`" inside the paragraph that specializes to `K=ℚ_p`.
- R03 — not repaired: lines 1612–1614 still read "The ordinary affinoid comparison below takes finite `K/ℚ_p` and a finite-projective `A`-representation", with no statement below.
- C01 — not repaired: §3.4.1's *Needs* line (1370) lists §§1.0, 3.1, 3.4 only; §3.7's (1685) lists §3.4.1.
- C02 — not repaired: the citation "(Herr, …, Introduction and Theorem 2.1.)" still closes the second paragraph of §3.4.1.
- C03 — not repaired: §3.6a still ends "is a further proof target. It requires a comparison on the coefficient rings …".
- N01 — not repaired: "Stage 2 supplies", "Stage 3 supplies" and "this reexport" are unchanged.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §5.1 `ψ` cokernel | `k=𝔽_p((t))^perf`, `K=W(k)[1/p]`, `T=μ_p` | `H²(K,μ_p)≅k/(x^p−x)`, infinite; README: finitely generated over `ℤ_p` and killed by `p`, hence finite | false at general base | R01 |
| §5.1 `ψ` cokernel, control | `K=ℚ_p`, `T=μ_p` | `H²=ℤ/p`, finite; consistent with finite generation | true for finite `k` | none |
| §5.7 all-level criterion | `K=ℚ_p` against finite `K≠ℚ_p` | paragraph: `Π` of `GL₂(ℚ_p)`, `H_{ℚ_p}`; inserted sentence and Conventions: finite `K/ℚ_p` | contradictory | R02 |
| §3.6 affinoid comparison | merge base against head | base: roof from Galois cochains to Herr complex of the realization; head: hypotheses and compatibilities, no source or target | statement lost | R03 |
| §3.4.1 at `p=2` | `K=ℚ₂`, quotient `C₂` | torsion-free case over `ℚ₂(μ₄)`, then §3.7 descent, then dyadic case: an order exists | order unstated | C01 |

The rows for the untouched statements stand as in the previous review, of `035b47c`.

- Change since `035b47c`: 0 lines in the folder (the two trees are identical); five READMEs changed elsewhere in the pull request, with no added or removed line naming this roadmap.
- Source locators: none re-opened this round (no passage changed); R01's counterexample was recomputed independently of the sources.
- Seeded sample: no target falls in a changed passage; 3.4.1, 3.6, 3.6a and 3.7 are covered by R03 and C01–C03 above.
- Cross-roadmap citations: the citation resolver reports none missing; it lists `Module.Dual.traceCompEquiv` and its `_apply` (line 3217) as found nowhere at the pins, in untouched text, not re-examined.
- Dependency check: `depcheck: 34 roadmaps, 162 edges, 0 problem(s)`. No file changed outside the pull request's roadmap folders.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: one warning, `sorry` at `wittProjective_of_flat_phi`; both elaborated signatures carry every binder explicitly.
- Record: 8 layers at the merge base, none removed or retitled; two sections added (3.4.1, 3.6a).
- Pull request text: its sentences on this folder (Herr over the general base, Loeffler–Zerbes Proposition 2.5, the general case as a further target, the Wach base `W(k)[1/p]`) agree with the head.

Overlap check: read PadicHodgeTheory, PadicHodgeRegulators, SelmerIwasawaCohomology, WachLatticesOverTheCyclotomicTower; nothing shared (they cite this roadmap's sections and own none of its objects; the period boundary is owned by NoncommutativeAndEquivariantIwasawa §F.6 and only used here).

Source independence: changed passages only; no passage changed since `035b47c`, so 0 passages compared this round (previous round: 8 passages with 5 sources, none shared); largest share KPX, about 90 of about 190 source mentions; contents not compared (no layer added, removed or reordered).

Research link: the change places Herr's 1998 comparison over perfect residue fields and the Loeffler–Zerbes (2025 preprint) comparison over the completed unramified tower beside Liu (2008) and Kedlaya–Pottharst–Xiao (2014) for finite `K/ℚ_p`; rests on the README's references and the texts read.

## Not verifiable

- Colmez, *Représentations de GL₂(ℚ_p) et (φ,Γ)-modules*, and Dospinescu–Le Bras were not opened; R02 rests on the README's own paragraph, not on their text.
- Herr's finiteness of the `ψ` cokernel for finite `k` was read in the previous round only through Liu's quotation (proof of Lemma 2.6); R01 does not depend on it.

## Source issues

- none

## For the human reviewers

- Scope: §3.6a's only source, Loeffler–Zerbes, *Ultra-Kolyvagin systems and non-ordinary Selmer groups* (arXiv:2511.08793v2), is an unpublished preprint; its Proposition 2.3 credits an unpublished argument of Berger and Steingart.
- Scope: the general perfect-residue overconvergent and Robba comparison named in §3.6a (README lines 1666–1669) is stated by no source the README cites.
