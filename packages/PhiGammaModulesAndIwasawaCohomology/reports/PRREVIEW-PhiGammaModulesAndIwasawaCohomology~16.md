# Review of PhiGammaModulesAndIwasawaCohomology (pull request #4880 at 035b47c)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 139 changed lines since `a7c9b7b`. Every passage the diff adds or changes was read against its sources (Herr, Loeffler–Zerbes, Liu, Berger, KPX, Cherbonnier–Colmez) and the supplier sections it cites, together with the untouched sections whose base field the new Conventions alter. The move to a general perfect-residue base is sound where it is stated (§§3.4.1, 3.6a, 5.6a, 6.0, 6.1), but changes are needed: three findings. §5.1 now stands over the general base and asserts a finiteness that fails there; §5.7 states its all-level criterion over two different base fields; and §3.6 no longer says what the affinoid comparison is a map between. There are three small corrections and one format note, and two points for a human to decide.

## R01 (P2) — With `K` now a general p-adic field, §5.1 asserts that the `ψ` cokernel is finitely generated over `ℤ_p`, which fails for an infinite residue field, and the Conventions do not put §5.1 on the finite base

The Conventions now fix `K` with an arbitrary perfect residue field and restrict to finite `K/ℚ_p` only the theorems of Layers 2–5 that "invoke the KPX cohomology package, finite local Tate duality, a finite-local-field character space, or the all-level image criterion" (lines 68–70). §5.1 invokes none of the four: its source is Cherbonnier–Colmez, and it carries no hypothesis on `K` of its own. Read with the Conventions it therefore holds over the general base, and its third paragraph (line 2101) says "the `ψ` cokernel is finitely generated over `ℤ_p`".

That is false there. Take `k` the perfection of `𝔽_p((t))`, `K=W(k)[1/p]` and `T=μ_p`. Then `H²(K,μ_p)=Br(K)[p]≅H¹(k,ℤ/p)=k/(x^p−x)`, which is infinite (the classes of `t^{−m}`, `m` prime to `p`, are independent). By Herr's theorem, which holds for perfect `k`, this group is `D(T)/(ψ−1,γ−1)`, a quotient of `D(T)/(ψ−1)`; a finitely generated `ℤ_p`-module killed by `p` is finite. Herr's finiteness of this cokernel (his Proposition 3.6, as Liu quotes it in the proof of Lemma 2.6) is for finite `k`, and Cherbonnier–Colmez take `K/ℚ_p` finite throughout. The Summary does say that the arithmetic comparison and finiteness theorems are on the finite-local-field domain, but no sentence a reader of §5.1 meets makes it so.

The same gap leaves the base of other untouched sections open: §§1.1–1.2 cite KPX §2.2, whose Notation 2.2.1 fixes `K/ℚ_p` finite, and Layer 1 is not mentioned in the Conventions' list beyond the field parts of §§1.0 and 1.2. The smallest change is in the Conventions: replace the "when they invoke …" clause by a statement of which sections are on the general base (§§0.6 cochains, 1.0, the field models of 1.2, 3.4.1, 5.0's definition, 5.6a, the first two paragraphs of 5.7, 6.0, 6.1) and that every other section of Layers 1–5 takes `K/ℚ_p` finite; or add "Here `K/ℚ_p` is finite" at the head of §5.1 and of each section meant to stay there.

## R02 (P2) — §5.7 states the all-level image criterion for `K=ℚ_p` and, in the inserted sentence, for finite `K/ℚ_p`

The third paragraph of §5.7 opens "Now specialize to `K=ℚ_p` and the Dospinescu–Le Bras setting": `Π` is a representation of `GL₂(ℚ_p)`, `V` a representation of `G_{ℚ_p}`, and the argument uses `H_{ℚ_p}` and `Γ_{ℚ_p}`. The change inserts, in the middle of that paragraph (line 2399), "For the all-level image criterion take finite `K/ℚ_p`", and the Conventions (line 70) list the criterion among the finite-`K` theorems. An implementer cannot tell which statement is the target. Over a finite `K≠ℚ_p` the paragraph's hypotheses do not parse (there is no `Π` for `G_K`), and every locator given (Colmez, Propositions VI.4.13 and VI.4.15, §VIII.2; Dospinescu–Le Bras, Theorems 1.9 and 8.3) is over `ℚ_p`.

The smallest change: delete the inserted sentence, so that the criterion keeps the paragraph's `K=ℚ_p`, and in the Conventions say that the all-level image criterion is over `ℚ_p`. If a finite-`K` criterion is intended, it needs its own statement (which `V`, which weights) and a locator.

## R03 (P2) — §3.6 no longer states the affinoid Herr comparison: its source and target are gone

On `main`, §3.6 constructs "the affinoid Herr comparison for V for a finite-projective `A` representation" as a natural roof "from native continuous derived Galois cochains to the arithmetic Herr complexes of the realizations". At this head the first paragraph (lines 1612–1614) reads "The ordinary affinoid comparison below takes finite `K/ℚ_p` and a finite-projective `A`-representation. It extends the field roof and preserves restriction, transfer and coefficient pairing." Nothing below states it: what follows is the Tate–Sen route and the period-resolution acyclicity. The item, which §§3.8 and 5.4 use and two other roadmaps cite by this section number, has kept its name and lost its statement.

Restore one sentence under §3.6, for instance: for finite `K/ℚ_p` and a finite projective `A`-module `V` with continuous `A`-linear `G_K`-action, construct the natural isomorphism in the derived category from `RΓ_cont(G_K,V)` to the arithmetic Herr complex of its realization `D_rig(V)`, compatible with base change in `A` (KPX Proposition 2.3.7, p.22, which is already cited there). The integral comparison is not affected: §3.4.1 now states it.

## C01 — §3.4.1 and §3.7 each use the other at `p=2`, and neither says in which order

§3.4.1 handles nontrivial 2-torsion by "derived descent from `K(μ₄)`" and says "Section 3.7 develops this adapter", but its *Needs* line (line 1370) lists only §§1.0, 3.1 and 3.4; §3.7's *Needs* line (line 1685) now lists "§3.4.1's Frobenius resolution over the torsion-free subtower". Read as section-level dependencies this is a cycle. The mathematics is not circular: the torsion-free case of §3.4.1 (over `K(μ₄)`) comes first, then §3.7, then the dyadic case of §3.4.1. Say so in §3.4.1 and add §3.7 (and §0.6, for the coherent quotient action) to its *Needs* line as used by the dyadic case only.

## C02 — The citation of Herr at the end of §3.4.1 covers the torsion case only, and Herr's `Γ` is not the README's

Herr's Theorem 2.1 (p.572) is for `p`-torsion representations, over perfect `k`, with `K_∞` the cyclotomic `ℤ_p`-extension, so that his `Γ_K` is procyclic and torsion-free. His introduction passes to lattices and rational representations only "lorsque le corps résiduel de `K` est fini", through the Mittag–Leffler condition that finiteness gives. The lattice and rational comparisons of the second paragraph over a general base, and the treatment of the full `Γ_K=Gal(K(μ_{p^∞})/K)` with its torsion, are this roadmap's own extensions (both are correct at the derived level: the transition maps of `D(T/ϖ^m)` are surjective, and cochains on a compact group into `V` land in a lattice multiple). Place the citation after the first paragraph, or add a clause saying which part Herr proves.

## C03 — The general perfect-residue case in §3.6a is called "a further proof target" but has no statement of its own, no locator and no route

The last three sentences of §3.6a (lines 1666–1669) name a target, the overconvergent and Robba comparisons over an arbitrary p-adic field, and say what its proof may not use, but give no source and no input. Loeffler–Zerbes prove the comparison only over finite unramified extensions of the completed unramified `ℤ_p`-extension, and Liu only over finite `K/ℚ_p`. As written an implementer has a goal and nothing to build it from, and the Summary's "the coefficient-ring comparisons specified below" suggests more than §3.6a supplies. State it as a target with its hypotheses and either a locator or the inputs of an intended route; nothing else in the README consumes it, so no other section changes.

## N01 — Leftover labels from before the supplier's sections were numbered

The supplier-contract paragraph still says "Stage 2 supplies" and "Stage 3 supplies" (lines 3283 and 3285) where the rest of the README now cites §F.6.2 and §F.6.3; and §5.7's first paragraph says "this reexport" (line 2372) after its opening verb became "Use".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §3.4.1 torsion comparison | `K=W(𝔽̄_p)[1/p]`, `T=μ_p`, `p` odd | Galois side `H¹=K^×/p=ℤ/p⊕pW/p²W`, infinite; `H²=0` (`cd_p=1`). Herr Thm 2.1 holds for perfect `k` | agrees | none |
| §3.4.1 Check (`μ_p`) | same | `k^×` p-divisible; `(1+pW)/(1+pW)^p≅pW/p²W≅𝔽̄_p` via log, `p` odd | true | none |
| §3.4.1 lattice limit | `T=ℤ_p(1)` over the same `K` | `D(T/ϖ^{m+1})→D(T/ϖ^m)` surjective, so degreewise `lim¹=0`; `H¹` tower `K^×/p^m` surjective | sound at derived level | C02 |
| §3.4.1 rational step | `V=T[1/p]` | `C_cont(G,V)=C_cont(G,T)[1/p]` for compact `G` | true | none |
| §3.4.1 at `p=2` | `K=ℚ₂`, `Q=C₂` | torsion-free case over `ℚ₂(μ₄)` first, then §3.7 descent | order unstated | C01 |
| §3.6a | `F` finite unramified over completed unramified `ℤ_p`-extension | `cd_p(k_F)=0`, so `H²(F,−)=0`; Herr side `D/(ψ−1)=0` (LZ Prop 2.3) | agrees | C03 |
| §3.4a étale Robba comparison | `K/ℚ_p` finite, trivial line | Liu Thm 2.8: `h=(1,[K:ℚ_p]+1,0)`, `χ=−[K:ℚ_p]` on both sides | agrees | none |
| §3.6 affinoid comparison | merge base against head | base: roof from Galois cochains to Herr complex; head: hypotheses and compatibilities only | statement lost | R03 |
| §5.1 `ψ` cokernel | `k=𝔽_p((t))^perf`, `K=W(k)[1/p]`, `T=μ_p` | `H²(K,μ_p)≅k/(x^p−x)` infinite; README: finitely generated over `ℤ_p`, killed by `p`, so finite | false at general base | R01 |
| §5.7 all-level criterion | `K=ℚ_p` against finite `K` | paragraph: `K=ℚ_p`, `Π` of `GL₂(ℚ_p)`; inserted sentence: finite `K/ℚ_p` | contradictory | R02 |
| §5.6a | `K` with perfect `k` | Berger Thm 5.10 stated with `k` perfect, `K/F` finite totally ramified | supported | none |
| §§6.0–6.1 Wach base | `F=W(k)[1/p]`, trivial lattice | Berger: `k` perfect throughout; `N=A_F^+`, height 0 | supported | none |
| Conventions, `Γ_K` | `K=W(𝔽̄_p)[1/p]` | `K∩ℚ_p(μ_{p^∞})=ℚ_p`, `Γ_K≅ℤ_p^×`, `Δ_K=1` for odd `p`, procyclic | consistent | none |

- Source locators checked against the text: 14 (Herr Introduction and Thm 2.1; LZ §2.2, Props 2.3, 2.5; Liu Lemma 2.6, Prop 2.7, Thm 2.8, Cor 2.9; KPX Notation 2.2.1, Def 2.3.3, Props 2.3.6–2.3.7, Def 2.3.10; Berger-Wach II.1.1, III.4; Berger-diffeq Thm 5.10; CC-1999 Thm II.1.3, Remark II.3.2).
- Seeded sample: 3.4a, 3.7 and the KPX locators of 3.1, 3.2, 3.4 fall in changed or affected text and were checked; 0.1, 1.0b, 1.0c, 1.6, 3.8, 5.2, 5.3, 6.3, 7.1, 7.3 are untouched and unaffected and were not re-read against their sources.
- Library declarations opened: `TauCeti.ComplexTower` (namespace in `TauCeti/Algebra/Category/ModuleCat/Tower/Milnor/Basic.lean`).
- Cross-roadmap citations resolved: NoncommutativeAndEquivariantIwasawa §§F.3, F.6, F.6.1–F.6.3 (the numbered subsections exist at this pull request's head; on `main` they are "stages"), PerfectoidTowers §P9.0.
- Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`. No file changed outside the pull request's roadmap folders.
- Elaboration of `Suggested.lean`: one warning, `sorry` at `wittProjective_of_flat_phi`; the change touches its docstring only. `#check` of both declarations: every binder is explicit, nothing lost.
- Record: 8 layers at the merge base, none removed or retitled; two sections added (3.4.1, 3.6a); the integral comparison of §3.6 moved to §3.4.1 with a pointer left in §3.6.
- Pull request text: its sentences on this folder (Herr over the general base, Loeffler–Zerbes Proposition 2.5, the general case as a further target, the Wach base `W(k)[1/p]`) agree with the head.

Overlap check: read PadicHodgeTheory, PadicHodgeRegulators, SelmerIwasawaCohomology, WachLatticesOverTheCyclotomicTower; nothing shared (the first two and the last cite this roadmap's §§1.0, 3.6, 3.9, 5.7, 6.0 and own none of its objects; the period boundary is owned by NoncommutativeAndEquivariantIwasawa §F.6 and only used here).

Source independence: changed passages only; 8 passages compared with 5 sources (Herr, Loeffler–Zerbes, Liu, Berger-Wach, KPX), none shared; largest share KPX, about 90 of about 190 source mentions; contents not compared (no layer added, removed or reordered).

Research link: the change places Herr's 1998 comparison over perfect residue fields and the Loeffler–Zerbes (2025 preprint) comparison over the completed unramified tower beside Liu (2008) and Kedlaya–Pottharst–Xiao (2014) for finite `K/ℚ_p`; rests on the README's references and the texts read.

## Not verifiable

- Colmez, *Représentations de GL₂(ℚ_p) et (φ,Γ)-modules*, and Dospinescu–Le Bras were not opened; R02 rests on the README's own paragraph, not on their text.
- Herr's Proposition 3.6 was read only through Liu's quotation of it (proof of Lemma 2.6).

## Source issues

- none

## For the human reviewers

- Scope: §3.6a's only source, Loeffler–Zerbes, *Ultra-Kolyvagin systems and non-ordinary Selmer groups* (arXiv:2511.08793v2), is an unpublished preprint; its Proposition 2.3 credits an unpublished argument of Berger and Steingart.
- Scope: the general perfect-residue overconvergent and Robba comparison named in §3.6a (README lines 1666–1669) is stated by no source the README cites.
