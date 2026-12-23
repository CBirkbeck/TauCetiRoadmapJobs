# Review of AdicEtaleGeometry (pull request #8113 at a6d41fb)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 41 changed lines since `e30fd47`. The change adds one section, A1.17 (uniform approximation over a base), at the end of Layer A1. I checked both parts of its statement and its route against A1.0.4 and against Gabber–Ramero §5.4, recomputed its two Checks, opened the Mathlib declarations it names at the pin, and checked that the consumer's use in TwistedBundlesAndHermitianPencilsPartIII §22.4 meets its hypotheses. I found no finding. The verdict is accepted with one small correction (name the Tau Ceti declarations that already carry the Elkik ideal and its base change) and three format notes, two of them on untouched text of `Suggested.lean`. Nothing is left for a human to decide.

## C01 — The route of A1.17 re-derives a base-change inclusion that the pinned Tau Ceti already proves, without naming it

In the route of (b), line 6183, the README says that the Elkik ideal of `f_1, …, f_q` in `V[X_1, …, X_m]` contains the image of `H`, because "its colon ideals can only grow under base change". The pinned Tau Ceti proves exactly this inclusion as `MvPolynomial.map_elkikJacobianIdeal_le`. The Elkik ideal of a family is `MvPolynomial.elkikJacobianIdeal`, in the same file (`TauCeti/RingTheory/Henselian/Approximation/Jacobian.lean`), and that file's docstring cites the same Elkik locator. An implementer reading A1.17 gets no pointer to either declaration. Adding "Tau Ceti `MvPolynomial.elkikJacobianIdeal`, `MvPolynomial.map_elkikJacobianIdeal_le`" to the *Needs:* line (line 6187) would fix this.

## N01 — A1.17 ends without the status note that the README's guide promises

The guide under "How to read the build" says that every target without a Lean declaration ends with "README only (no Lean declaration)". A1.17 ends at its Checks without that note. A one-line note after its *Needs:* line would match the rest of the layer.

## N02 — Untouched text: `Suggested.lean`, lines 16–17, imports other roadmaps' modules

The header imports `TauCetiRoadmap.AdicSpacesPartII.Suggested` and `TauCetiRoadmap.SchemeAndStackFoundations.Suggested`. The house rule allows only Mathlib modules and individual `TauCeti.*` modules in that header. This text predates the pull request, so it is a point for a separate pull request.

## N03 — Untouched text: `Suggested.lean`, three theorem signatures bind instances with `letI`/`haveI`

The three signatures are `isTateRing_moduleTopology` (lines 362–363), `Pair.Hom.IsFiniteEtale.finite_fibre` (line 422) and `Pair.Hom.IsFiniteEtale.surjective_spaComap_iff` (line 431). The house form uses instance binders instead, for example `[TopologicalSpace B] [IsModuleTopology A B]`, or `[Algebra A B]` with a hypothesis tying `algebraMap A B` to `φ`. This is also a point for a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| A1.17(a): `A[1/p]` smooth over `R[1/p]` ⇒ some `p^h ∈ H + J` | `ℤ[X]/(X²−7)` at `p = 14`, `p = 2`; `p = 1`; `p = 0`; `J = (1)`; `m = 0`, `J = (2)`, `p = 2` | `14 = X·2X − 2(X²−7)`, so `h = 1`; `1 ∉ H+J` (mod 2 it is `((X+1)²)`); `p = 0`: `h = 1`; `J = (1)`: `h = 0`; `m = 0`: `H + J = (2)`, `h = 1` | holds | none |
| route of (a): for a prime `P ⊇ J`, A is smooth at P ⟺ `P ⊉ H`, over any base | general `R`, `J` finitely generated | ⇐: `g ∈ (f_α):J`, minor `δ ∉ P` make `A_{gδ}` standard smooth. ⇒: split conormal gives `f_α` and minor `∉ P`; Nakayama gives `g ∉ P`, `gJ ⊆ (f_α)` | holds; "same argument" is correct | none |
| A1.17(b): lift `ψ : A → V/pⁿV` modulo `p^(n−h)` | `V = 0` (`p` a unit or `0`); `h = 0`, `n = 1`; `V = ℤ₂[√7]`, `p = 14`, `n = 3` | `V = 0`: trivial; `h = 0`: henselian smooth lifting; `ℤ₂[√7]`: `v_π(2a) = 2`, Newton needs `v_π(f(a)) ≥ 5`, i.e. `n ≥ 3 = 2h+1`, error `π^(2n−2) = (14^(n−1))` | holds | none |
| unit step `p^h ∈ H(a)` | general `V` | `p^h = η + pⁿv` ⇒ `η = p^h(1 − p^(n−h)v)`; the factor is a unit as `pV ⊆ Jac(V)` (Mathlib `HenselianRing.jac`) and `n > h` | holds | none |
| image of `H` lies in the Elkik ideal over `V` | `R → V` | minors map to minors; `((f_α):J)·V[X] ⊆ ((f_α)V[X] : JV[X])`; Tau Ceti `MvPolynomial.map_elkikJacobianIdeal_le` | holds | C01 |
| A1.0.4 *henselian-approximate-solutions* as used (`t = p`, `I = V`) | GR Prop. 5.4.13, GR line 5868; GR Lemma 5.4.6, GR line 5786 | GR's hypothesis uses the intrinsic `H_R(F,J)`, which contains Elkik's `H_S`; so the hypothesis of A1.17 implies GR's | holds under either reading of A1.0.4 | none |
| Check 1 (`ℤ[X]/(X² − 7)`) | `p = 14`, `p = 2` | `H = Ann(J) + (2X)·(1) = (2X)`; `14 ∈ H+J`; at `p = 2` the reduction mod 7 is `(2X, X²) = (X) ∌ 2^h` | true | none |
| Check 2 (`p = 1`) | `V` with `(V, V)` henselian | `V ⊆ Jac(V)` ⇒ `1 − 1 = 0` is a unit ⇒ `V = 0`; `H + J = (1)`, `h = 0` | true | none |
| consumer use, TwistedBundlesAndHermitianPencilsPartIII §22.4 steps (1) and (3) | `R = O(U)`, `p = g`, `V = A″^h`, `q = r^*p` | `q` is a nonzerodivisor on `V` (flat over `A″`); `(V, qV)` henselian; `N > 2h_α`; the map agrees mod `q^(N−h_α)` | hypotheses met | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A1.17 | AdicEtaleGeometry §A1.0.4 (*henselian-approximate-solutions*) | yes, Layer A1 | yes: `(R, tI)` henselian, `t` a nonzerodivisor, `t^h ∈ H + p_a`, `J ⊆ p_a + tⁿIF`, `n > 2h` | same roadmap |
| A1.17 | AdicEtaleGeometry §A1.0.4 (the Elkik ideal) | yes | yes; the `α = ∅` term is `Ann(J)` | same roadmap |
| A1.17 | Mathlib `Algebra.FormallySmooth.iff_split_injection` | `Mathlib/RingTheory/Smooth/Basic.lean` | yes, the split-injection criterion | Stacks 031I |
| A1.17 | Mathlib `Algebra.smoothLocus` | `Mathlib/RingTheory/Smooth/Locus.lean` | yes (`A_P` formally smooth) | |
| A1.17 | Mathlib `HenselianRing`, `Algebra.Smooth` | `Mathlib/RingTheory/Henselian.lean`, `Mathlib/RingTheory/Smooth/Basic.lean` | yes | the change cites no other roadmap |

- Source locators: GR §5.4 read on arXiv v3 (Def. 5.4.1, Lemmas 5.4.2, 5.4.6, 5.4.8, Prop. 5.4.13, and the proof of Prop. 5.4.21 at (5.4.24)–(5.4.26); GR lines 5738–6083, printed pp. 116–123). [Elkik] §0.2 could not be read (see below).
- Library declarations opened at the pin: 5 Mathlib declarations (`iff_split_injection`, `smoothLocus`, `IsSmoothAt`, `HenselianRing`, `Algebra.Smooth`); Tau Ceti `elkikJacobianIdeal`, `map_elkikJacobianIdeal_le`, and the Newton file (complete case only).
- Citations: the change cites no other roadmap. All 7 citations of §A1.17 in TwistedBundlesAndHermitianPencilsPartIII resolve to the new heading.
- Record: 41 inserted lines, all inside the new unit. No layer, item or line of the merge-base README is removed or changed, no list line is added, existing ids are untouched, and no existing fingerprint changes. `metadata.toml` has `core = true`.
- Automatic checks: the dependency check printed `depcheck: 89 roadmaps, 363 edges, 0 problem(s)`. The section check printed `sections: 0 finding(s) against e30fd475c4c3 (CYCLE, UNRESOLVED and HELD block)`. The supplier-gap check found 0 gaps. `Suggested.lean` elaborates with exit 0 and 76 warnings, all `declaration uses sorry`. The file is unchanged, so the `#check` binder comparison was not rerun.
- Duplication: no statement of A1.17's form exists in Mathlib, Tau Ceti or on main. LocalGaloisDeformationRingsPartII §5.5 is a special chart case with `h = 3`; AdicSpacesPartIV owns Elkik's Thms 6–7, which are different statements; SchemeAndStackFoundations §0.14 is the `h = 0` lifting.
- Seeded sample: none of the 15 sampled targets falls in the changed or affected text, so none was rechecked in this review of a change.
- Filed text: none found.

Downstream use: TwistedBundlesAndHermitianPencilsPartIII §22.4 step (3), 6 clauses: finitely presented `O(U)`-algebra smooth after inverting `p` → A1.17 hypothesis; `h_α` fixed by the presentation → A1.17(a); `V` the henselisation along `q` → SchemeAndStackFoundations §0.12; `q` a nonzerodivisor on `V` → SchemeAndStackFoundations §§0.13–0.14 (flatness); `(V, qV)` henselian → SchemeAndStackFoundations §0.12; lift modulo `q^(N−h_α)` → A1.17(b).

Overlap check: read SchemeAndStackFoundations, PerfectoidSpaces, AdicSpacesPartII (#2772 changes only a reference link at lines 1986–1987 here, with no textual conflict with A1.17), AdicSpacesPartIII, AdicSpacesPartIV, PerfectoidTowers, ClassicalAdicEtaleCohomology and DiamondsAndVStacks. Uniform henselian approximation has one owner, AdicEtaleGeometry: PerfectoidSpaces assigns generic henselian approximation to A1.0.4–A1.0.5, and nothing else is shared.

Source independence: changed passages only. I compared 3 passages of A1.17 (statement, route, Checks) with GR §5.4 (proof of Claim 5.4.22, GR line 5996): none is shared beyond forced formulas. Elkik's §0.2 could not be read. The largest share of locators is [KL I], about 93 of 671 bracketed source keys. Arrangement was not compared, because no layer was added, removed or reordered.

Research link: Layer A1 supplies the étale geometry of non-noetherian analytic adic spaces for Scholze's comparison with diamonds (Scholze 2017; Kedlaya–Liu 2015). A1.17 is the uniform form of the henselian approximation of Elkik (1973) and Gabber–Ramero (2003, §5.4), which TwistedBundlesAndHermitianPencilsPartIII uses toward the Tate conjecture for divisors. This rests on the README summary and references, and on GR §5.4, which I read.

Scope: mainstream mathematics — A1.17 is the uniform approximation step in Gabber–Ramero, Almost ring theory (Springer LNM 1800, 2003), §5.4, proof of Prop. 5.4.21, which refines Elkik (Ann. Sci. ÉNS (4) 6, 1973). I read GR on arXiv; its venue is as the README records it. Elkik's DOI resolves to Numdam.

## Filed text

Filed text: none found.

## Not verifiable

- [Elkik] §0.2, printed p. 555, for the smooth-locus property of the Elkik ideal: the Numdam PDF, the item page and DOI 10.24033/asens.1258 all failed with the connection reset. GR §5.4.5 (GR line 5771) attributes that property to Elkik, Ch. 0, §2, and Tau Ceti's Jacobian file cites the same page.

Automatic checks set aside as false positives: in my own run of the scanner, the check on changes outside the folder counted the three files of TwistedBundlesAndHermitianPencilsPartIII. That folder is this pull request's own new roadmap.

## Source issues

- none

## For the human reviewers

- none
