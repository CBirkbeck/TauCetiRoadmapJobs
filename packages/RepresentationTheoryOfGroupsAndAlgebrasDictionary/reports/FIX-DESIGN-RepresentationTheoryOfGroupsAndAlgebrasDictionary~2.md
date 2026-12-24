# Repair of the design of RepresentationTheoryOfGroupsAndAlgebrasDictionary, round 2

One review: `REV-DESIGN-RepresentationTheoryOfGroupsAndAlgebrasDictionary` (findings F01–F04, small
corrections C01–C05, format notes N01–N02). Files changed: `design/README.md`, `design/plan.json`,
`sources.toml`.

## F01 (P2) — applied

Verified: one loop `x`, characteristic `2`, `W = x²`: `∂_x W^{(2)} = 2x = 0`, so `A_triv = 0`, but
`k[[x]]` is commutative, `{U, U} = 0`, and `x² ≁ 0`, so `(Q, W)` is not reduced.

Old (§5.6): "`(Q, W)` is reduced exactly when `A_triv = 0`." New: reduced implies `A_triv = 0`
(`∂_a` kills commutators, §5.2); the converse holds when `Q` has no loops or `char k ≠ 2`, with the
reason (`∂_a W^{(2)}` has coefficient `c_{ab}` on `b ≠ a` and `2c_{aa}` on `a`). Negative Check added
(the loop `x`, `W = x²`, characteristic `2`). Pattern: no other place states the equivalence
(searched §§5.6–5.12, Summary, Scope); plan.json §5.6 updated.

## F02 (P2) — applied

Verified against the sources. DWZ08, Definition 4.1, condition (4.1) excludes loops (DWZ08 line
531), and Theorem 4.6 is for such QPs. BW25 works over `ℂ` (§1.8, BW25 line 442); its Theorem 4.5
(BW25 lines 889–893) is for one vertex with `d` loops and gives only the normal form
`x₁² + ⋯ + x_r² + g`, and BW25 declares `f ≅ g` to mean `Jac(f) ≅ Jac(g)` (BW25 lines 50 and 162):
no uniqueness of the reduced part, no several vertices, no other field.

Old (§5.7): the loop case was "cited", resting on one clause. New: DWZ08, Theorem 4.6, cited without
loops; with loops and `char k ≠ 2`, the **splitting theorem with loops** is a target of §5.7 with
its route: (i) diagonalize the symmetric forms on the loop spans (Mathlib
`LinearMap.BilinForm.exists_orthogonal_basis`, which needs `2` invertible), (ii) DWZ08, Lemmas 4.8
and 4.7, adding `x_l ↦ x_l − (2λ_l)⁻¹ w_l`, (iii) DWZ08, Propositions 4.9–4.10, Lemmas 4.11–4.12,
whose proofs I read (DWZ08 lines 697–834) and which use the reducedness `S ∈ 𝔪³` and `∂T = C` for
the trivial summand but not (4.1). The trivial summand with loops is fixed by the nondegenerate part
of `W^{(2)}` up to isometry, not by its arrow count; Check added (over `ℝ`, `x²` and `−x²`).
Pattern: §5.12's second bullet now rests on the §5.7 target (BW25 kept for `k = ℂ`); Scope says
"cited without loops; with loops a target of §5.7"; *Needs:* of §5.7 extended (§5.2,
RepresentationTheory/QuiverRepresentations Layer 0, the Mathlib lemma); plan.json §§5.7, 5.12 and the
`completed-path-algebra` gap's `neededBy` (adds 5.7) updated. §5.8's "reduced part taken in
characteristic `≠ 2`" needed no change.

## F03 (P2) — applied

Verified: AGKRRV, §E.5.4 (AGKRRV line 14456) defines `Shv_N(Y)` by perverse cohomology in
`Ind(Perv_N(Y))`; §E.5.5 calls `Ind(Shv_N(Y)_constr)` the accessible part and shows `Shv_N` is its
left completion; Example E.5.6 gives `QLisse` and `IndLisse`; §E.2.6 (lines 14292–14313) shows
`IndLisse(ℙ¹) = e[η]/η²`-modules is not `QLisse(ℙ¹)`. §H.1.2 (line 15927) defines `SS(F)` of an
arbitrary `F` as the union over constructible subobjects of the perverse cohomology sheaves, which
is what FR25, §2.2.4, calls ind-closed.

Old (§6.3): `SS` extended "as the union over compact subobjects"; `Shv_N` "objects with
`SS ⊆ N`". New: `SS` of an arbitrary object through the constructible subobjects of its perverse
cohomology sheaves (coherent submodules of its cohomology modules, for `D(X)`); `SS(F) ⊆ N` means
every perverse cohomology sheaf is a filtered colimit of perverse sheaves with singular support in
`N` (§E.5.4); `Ind(Shv_N(X)_constr)` is in general a proper full subcategory (§§E.5.5, E.2.6); stacks
by smooth pullback (AGKRRV, §F.6.3, and §F.8.1 when not quasi-compact). Betti microsupport re-cited
to §G.2. Checks: "lisse objects (ind-local systems)" became `QLisse(Y)`, and a new ℙ¹ Check separates
the two readings. Pattern: §7.4's first Check and its `𝔾_m` Check, and the Layer 7 Examples, now
refer to the zero-section case of §6.3; plan.json §§6.3, 7.4 updated.

## F04 (P2) — applied

Verified: no section of this roadmap defined `LS_H`, and none of its *Needs:* cited one. Searched
main and the open heads (`roadmaps grep` for `LocSys`, `LS_G`, stacks of (de Rham) local systems,
`Rep(H) → QCoh`): the only matches were p-adic de Rham local systems, opers'
underlying local systems (GeometricRepresentationCategories), and GeometricSatakeAndFusion's
`LocSys` action over the Fargues–Fontaine curve. None of these states the de Rham stack. No board
package states it either.

Added §7.10 "The stack of de Rham local systems", at the end of Layer 7 because section ids are not
renumbered. `LS_H(X)(S) = Maps(S × X_dR, pt/H)` (AG15, §10.1.1), equivalently right t-exact symmetric
monoidal functors `Rep(H) → QCoh(S) ⊗ D(X)` (AG15, §10.2; AGKRRV, §4.1.1), for `char k = 0`, `X` of
finite type and `H` affine algebraic. It also states the de Rham local systems as points, laft and
quasi-smooth for a curve (AG15, Proposition 10.3.8, §10.4.3, Proposition 10.4.5), and `V_x` by
pullback along `LS_H(X) → LS_H(pt) = pt/H`. Checks: `X = pt`, and the `𝔾_m` family `d + tω`
separating `LS` from `LS^restr` (AGKRRV, Example 4.1.5). §§7.5, 7.6, 7.7 now cite §7.10 on
their *Needs:* lines.

Ownership: this roadmap owns it. The filed text asks for "De Rham local system" (Needs of three
filed sections), and its rules say that a notion missing elsewhere is stated here in a section of
its own.

## Small corrections and format notes

All applied. C01: §2.1 duality is cited to DM20 Definition 11.1.10 and GM20 Definition 1.5.17, and
existence and uniqueness to Carter, Chapter 4. §2.3's two formulas and existence are cited to DM20
§11.5 and GM20 Theorem 2.6.22, with Spa25 kept for the simply connected case. Gec17 Theorem 5.10 is
now cited only as the combinatorial connected-centre form. §2.2 now reads "after (2.10)". C02: §2.3
now defines the graph-field and diagonal automorphisms, `σ*` (`δ(χ ∘ σ) = σ* ∘ δ(χ)`), `ω̂_s(z)`
(Spa25, (2.1), Definition 3.10) and both equivariances. The diagonal condition is
`J_s(z · χ) = ω̂_s(z) J_s(χ)`; I checked it on `SL₂(q)` against Spa25, Theorem B, under the left
action. C03: "for `H` connected" is added to Main Theorem 1.4.5 and also to the formal-completion
statement (Proposition 4.1.8, same Part I). C04: §7.3 now cites DG16, §§1.4.1–1.4.2. C05: §6.3
defines `T*Y` (AGKRRV, §F.6.1; smooth-locally `ker(T*S → T*(S/Y))`), with a Check
`T*(X/G) = μ⁻¹(0)/G` and `T*(pt/G) = pt/G`. N01: the Dependencies paragraphs of Layers 2 and 7 now
mirror their *Needs:* lines; Layer 6's §6.3 clause follows the extended *Needs:* line. N02: §5.6 now
reads "the cyclic part of `𝔪³`".

DM20, GM20 and Car85 are paywalled books. `sources fetch` found no legal copy of any of them; it
reached the Cambridge landing pages for DM20 and GM20. All three are recorded in `sources.toml` as
`uncertified`, each with the locator a text I read gives for it: CS26 for DM20 Definition 11.1.10
and GM20 Definition 1.5.17, Spa25 §2.6 for DM20 §11.5 and GM20 Theorem 2.6.22, and Gec17
Remark 5.11 for Carter, Chapter 4. The request file the failed fetches wrote was removed, since
uncertified citations are settled.

## Adversarial pass on the new and changed statements

| statement | instances | computed | result | change |
|---|---|---|---|---|
| §5.6 reduced ⇒ `A_triv = 0` | 2-cycle `W = abab`; no arrows | `W^{(2)} = 0`, `∂ = 0`; `A_triv = 0` | holds | — |
| §5.6 converse, no loops or `char ≠ 2` | loop char 2 `x²`; loop char 3 `x²`; two loops char 2 `xy`, `xy + yx`, `x² + y²`; 2-cycle `ab` char 2 | `0`, not reduced (excluded); `2x ≠ 0`; `∂ = y, x`; `2y = 0` and `xy + yx ∼ 0` reduced; `0` not reduced (excluded); `b, a` | agrees | hypothesis added, negative Check |
| §5.7 route (ii) | `𝔽₃`, `W = x² + x³`, `x ↦ x − 2⁻¹x² = x + x²` | `x² + x⁴ + x⁶`; formula `−x⁴/4 + x·w̃`, `w̃ = −x³ + ⋯`, total `−5/4 x⁴ = x⁴` in `𝔽₃` | agrees | wording made exact (`w̃ ∈ 𝔪^{2d+1}`) |
| §5.7 diagonalization | two loops `xy` (char ≠ 2) | `xy ∼ ((x+y)/2)² − ((x−y)/2)²` | `A_triv = A`, reduced part arrowless, matches Check | — |
| §5.7 trivial summand | `ℝ`, `±x²` | degree-2 part `c²x² = −x²` impossible | not right-equivalent, same reduced part | Check added |
| §6.3 `Shv_N` | `N = T*X`; zero section, `ℙ¹`; curve of genus ≥ 1; `pt/G` | everything; `QLisse ⊋ IndLisse`; equal (AGKRRV Thm E.2.8); `T*(pt/G) = pt/G`, so everything | agrees | Checks |
| §6.3 `T*Y` | `X/G` chart; `pt/G`; `Pic^d = Jac × B𝔾_m` | `μ⁻¹(0)`; `H⁰(𝔤*[−1]) = 0`; `Jac × H⁰(Ω) × B𝔾_m = Higgs_{𝔾_m}` | agrees with §7.4 | Check |
| §7.10 `LS_H` | `X = pt`; `H = 1`; `𝔾_m`, `d + tω`, genus ≥ 1 | `pt/H`; `pt`; `(t − t′)ω = d log f` forces `t = t′` | agrees; differs from `LS^restr` | Checks |
| §7.5 with `H` connected | `X = pt` | `pt/H` | agrees | — |
| §2.3 equivariance | `SL₂(q)`, `q` odd, split involution `s` | `ω̂_s(z)` = sign of `A(s)^F = ℤ/2`; swaps the two unipotent characters of `C(s)^F` and the two characters of degree `(q+1)/2` | agrees | — |

## Checks

Dependency check:

```
candidate: RepresentationTheoryOfGroupsAndAlgebrasDictionary is not in the merge order yet; checked as if placed after DonaldsonThomasTheoryDictionary (the intake inserts it when its design is accepted)
depcheck: 96 roadmaps, 428 edges, 0 problem(s)
```

Sections check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at 5bc8f57); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)
sections: 0 finding(s) against 6f447927bf28 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the edited README: no citation or Lean name found nowhere. I checked
`LinearMap.BilinForm.exists_orthogonal_basis` at the pin myself
(`Mathlib/LinearAlgebra/QuadraticForm/Basic.lean`, line 1332: `[Invertible (2 : K)]`, `B.IsSymm`). A
design has no `Suggested.lean`, so no `#check` pass applies. No gate failures were listed.

## For the maintainer

- New citations of QuasicoherentSheavesOnPrestacks §7.4 and SchemeAndStackFoundations §1.22. The
  first is still an open pull request, at head 409f0a4, and that §7.4 exists there. No name other
  roadmaps cite has changed. The new section id is §7.10.
- The questions for the author were left unchanged. On the second question: DG16, Remark 0.2.9 is
  about diagram (0.2), with `μ` fixed, and §7.2's Check is about `Bun_P^μ` with `μ` fixed, so the
  two agree. I did not open Lus03 §15 for the first question.
- `plan.json` gains target 7.10 and the new API and tests of §§5.6, 5.7, 6.3. It also has new
  prerequisites for §§5.7, 6.3, 7.5–7.7 and 7.10.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Jordan decomposition of characters | §2.3 | same statement; citations corrected (C01), "Lusztig's theorem, cited" kept as DM20/GM20; reworded: the `Out(G^F)`-equivariance the filed text names is now defined (C02) |
| Reduced quiver with potential | §5.6 | reworded (N02): "the cyclic part of `𝔪³`, the closed span of the cycles of length at least three", the filed "i.e." clause; the filed statement is unchanged, and F01 corrected only a sentence the design added |
| Reduced part of a quiver with potential | §5.7 | corrected: F02. Filed: "By the splitting theorem of Derksen–Weyman–Zelevinsky, every quiver with potential … without loops … or with loops when char k ≠ 2, is right-equivalent …", with the splitting theorem cited. Now: the same statement, cited from DWZ08, Theorem 4.6 without loops, and a target of §5.7 with its route with loops; Checks 1–3 same |
| Corank of a potential | §5.12 | same statement; its "char k ≠ 2 so that the splitting theorem applies" clause now rests on the §5.7 target (F02) |
| Sheaves with nilpotent singular support | §§6.3, 7.4 | corrected: F03. Filed Check 1: "For N the zero section it consists of the lisse objects (ind-local systems), such as the constant sheaf". Now: "it is `QLisse(Y)`", with the ℙ¹ Check showing the ind-local-system reading differs. The statement is made precise (perverse cohomology in `Ind(Perv_N)`); Check 3 reworded ("in the sense of the zero-section case of §6.3"); Check 2 same |
| Cuspidal automorphic D-module | §7.3 | same; locator added (C04) |
| Restricted local system prestack | §7.5 | reworded: cited structure theorem and formal-completion statement now "for `H` connected" (C03); `LS_H` now refers to §7.10 (F04); Checks same |
| Spectral action | §7.6 | same; `LS_Ǧ` and `V_x` now defined in §7.10 |
| Whittaker coefficient functor | §7.7 | same; `QCoh(LS_Ǧ)` now has §7.10 behind it |

## Beyond the filed text

- §5.7: the splitting theorem with loops, in characteristic `≠ 2`, as a target with its route,
  and the `ℝ` Check (`±x²`).
- §5.6: the negative Check for the loop `x²` in characteristic `2`.
- §6.3: the cotangent stack `T*Y`, which the filed Needs list as "Cotangent bundle", with its Check,
  and the ℙ¹ Check.
- §7.10: the stack of de Rham local systems, with its two Checks. The filed Needs list
  "De Rham local system" for §§7.5–7.7.
- §2.3: the definitions of graph-field and diagonal automorphisms, `σ*` and `ω̂_s`.
- Sources: DM20, GM20 and Car85, all `uncertified`.
