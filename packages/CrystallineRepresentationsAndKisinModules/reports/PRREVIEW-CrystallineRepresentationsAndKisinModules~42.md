# Review of CrystallineRepresentationsAndKisinModules (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 1887 changed lines since `c5393aa`. Every statement the change adds or alters was read and recomputed on instances, first the 595 lines new since the previous review (the finite condition `H¹_f(Γ, T)` on classes in 3.1, 3.5 (f), 4.1, 4.2 and 7.5), then the identifications moved into Layers 1–5; every supplier section and library declaration these passages name was opened on `main` or at the pins. No finding: accepted, with no small correction and one format note, not blocking. Two points are left to the human reviewers: Layer 4 is restated from modules of cocycles to groups of classes under its old numbers, and nine other open pull requests conflict with this README.

## N01 — The dependency line of 3.1 does not name the suppliers of the Bloch–Kato groups that 3.1 now defines

The item "The finite condition" of 3.1 defines `H¹_f(K, V)`, `H¹_f(K, T)` and `H¹_f(K, V/T)` in continuous cohomology and says "Reuse these groups", and the paragraph *In standard terms* of 3.1 says they are the conditions of SelmerIwasawaCohomology §4.9 and PadicHodgeRegulators §1.1; the Conventions take `H^i(K, M)` from ArithmeticGaloisDuality Layer R02.1. The *Needs* line of 3.1 (line 864) lists PadicPeriodRings, ArithmeticGaloisRepresentations and Mathlib only; these three suppliers appear first on the line of 4.1. Adding "SelmerIwasawaCohomology §4.9; PadicHodgeRegulators §1.1; ArithmeticGaloisDuality Layer R02.1" to the line of 3.1 would let a reader of 3.1 find the groups it tells them to reuse.

## Questions for the author

- Does the description now name AInfCohomology (cited in the overview, 5.8 and "Not owned here") and AnabelianGeometryAndNonabelianChabauty (§4.6, in the paragraph *In standard terms* of 4.1) among the roadmaps this README cites for the first time, with the remark that no dependency line lists them? The previous review asked for the first; the copy of the description given to this review is cut before its section on this roadmap, so neither could be checked.
- Does the description say in which order this pull request and the nine other open pull requests that change this README are to merge? The part that could be read does not.

## Previous findings

- C01 of the previous review (the description does not name AInfCohomology) — not checkable: the README is as it was on this point (three mentions, no dependency line), and the description's section on this roadmap lies in the part that was cut. Asked again above as a question.
- N01 of the previous review (uses marked for two suppliers only in "Results taken from other roadmaps") — repaired: every entry of the list now ends with its sections, for instance "PadicPeriodRings §§1.5, 4.1, 4.2 (used in 4.1 (e))" and "FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.15, R07.4.16 (used in 5.6)".

The previous review had no finding (R).

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| 3.1, the finite condition `H¹_f(Γ, T)` as a kernel into `H¹(Γ, B_cris ⊗ T)` | `T` killed by `p^k`; `T` flat | `B_cris ⊗ T = 0`, kernel all of `H¹`; text gives it no name there | flat `T`: `T → B_cris ⊗ T` injective, a primitive forces the cocycle identity | consistent |
| 3.1, example `ℤ_p` against `ℤ_p(p − 1)` over `ℚ_p` | `p` odd; `p = 2` (`ℤ_2`, `ℤ_2(1)`) | images mod `p`: `ℤ_p/p`, order `p`; `(ℤ_p ⊕ ℤ/p)/p`, order `p²` | `H⁰(ℚ_p/ℤ_p(p−1))` has order `p`; `p = 2`: `ℤ_2^×` completed is `ℤ_2 × ℤ/2`, order 4 | true |
| 4.1 (a) saturation, torsion, functoriality | `a = p`, torsion class | target `H¹(Γ, B_cris ⊗ T)` is a `ℚ_p`-space: `a·x ↦ 0` gives `x ↦ 0` | SelmerIwasawaCohomology §2.6: inverse image of a subspace is saturated | agrees |
| 4.1 (c) extensions with `∂(C) ⊆ H¹_f` | section `s`, primitive `y` of `g ↦ g·s(c) − s(c)` | `1 ⊗ (v + s(c)) = (1 ⊗ v + y) + (1 ⊗ s(c) − y)`, second term fixed by `Γ` | weight `u ≠ 0` form vanishing on `T` factors through trivial `C`: zero by 1.6 (a) | true |
| 4.1 (d) image equals inverse image of `H¹_f(K, V/T)` | `T = ℤ_p`, `K = ℚ_p`, `m = 1`; `ℤ_2(1)` over `ℚ_2` | image: order `p`; `ℤ_2(1)`: order 4 | inverse image: unramified maps to `p^{−1}ℤ/ℤ`, order `p`; `ℤ_2(1)`: kernel 2 times 2, order 4 of 8 | agrees |
| 4.1 (d) kernel `p^m H¹_f(K, T)` | `p^m x ∈ H¹_f` | kernel of reduction is `p^m H¹(K, T)`; with saturation the intersection is `p^m H¹_f` | long exact sequence of `0 → T → T → T/p^m → 0` | true |
| 4.1 (d) corestriction | transversal `t_u`, primitive `y` | `1 ⊗ (cor f)(γ) = Σ_u (γ t_{γ^{−1}u} y − t_u y) = γY − Y`, `Y = Σ t_u y` | `u ↦ γ^{−1}u` permutes cosets; Tau Ceti `explicitCor1` exists at the pin | true |
| 4.1 (e) `B_max` criterion | primitive `y ∈ B_max ⊗ T` | `(φ ⊗ 1)y ∈ B_cris ⊗ T` is a primitive too, `φ` fixing `1 ⊗ T` | converse through injective equivariant `ι ⊗ 1` | both directions hold |
| 4.1 (e) continuity of a cocycle with a primitive | `T` compact, `W = B_dR ⊗ V` Hausdorff | `g ↦ g y' − y'` continuous; `T → e(T)` a homeomorphism; so `c` continuous | PadicPeriodRings §§1.5, 4.2 state Hausdorff and joint continuity | supported |
| 4.1 (f) rank and the module of cocycles | `ℤ_p`; `ℤ_p(1)`, `n = [K : ℚ_p]` | cocycle module rank `rk H¹_f + rk T − h⁰`: `1 + 1 − 1 = 1`; `n + 1 − 0` | `B¹ ≅ T/T^{G_K}`: rank 0; rank 1; plus `H¹_f` rank 1; `n` | agrees |
| 4.2 (a) rank `n·#{u < 0} + rk T^Γ` and order | `ℤ_p`, `ℤ_p(1)`, `ℤ_p(p − 1)` over `ℚ_p`, `m = 1` | ranks `1`, `n`, `1`; orders `p`, `p·#H⁰`, `p·p = p²` | unramified line; units; `ℤ_p ⊕ ℤ/p` mod `p` is `p²` | agrees with the example of 3.1 |
| 4.2 (b) all jumps positive | `ℤ_p(−1)`, jump `1` | `D_dR/Fil⁰ = 0`, `H⁰ = 0`, so `H¹_f(K, V) = 0`; `H¹_f(K, T)` is the finite torsion | `H¹_f(K, ℚ_p(−1))`: dimension `0 + 0` | true |
| 4.2 (c) and its negative control | `K = ℚ_2`, `T = ℤ_2(−1)`, `χ(g) = 5` | class of `(χ^{−1} − 1)/2`: torsion, zero on `ker χ`; mod 4 at `g`: `(5 − 1)/2 = 2` | `5^{−1} ≡ 5` mod 8, and `g` acts trivially on `T/4T` | control true |
| 3.5 (f) inflation of `H¹_f` | `h ∈ ker j` | `1 ⊗ c(h) = (1 ⊗ ρ(h))y − y = 0`, so `c` factors through `j(Γ) = G_{K_Γ}` | Mathlib `groupCohomology.H1InfRes_exact` at the pin | true |
| 1.5 (c) route from the two sequences for `B_cris` | `a ∈ B_max`, `β ∈ B_dR` | `y' ∈ B_cris`, `(φ − 1)y' = φ(a)`; `y = y' − a`: `(φ − 1)y = a`, `y − β ∈ B_dR⁺` | uses `φ(B_max) ⊆ B_cris`; NoncommutativeAndEquivariantIwasawa §F.6 on `main` | true |
| 1.4 (g) `B_max^{G_K} = K_0` | `K_0`-space injecting `σ`-semilinearly into `K_0` | dimension at most 1, contains `K_0` | PadicPeriodRings §4.3: `B_cris^{G_K} = K_0` | true |
| 2.1 charts as Kummer frames, and (b) | `e = 0`; `e = 1`, `π = −p` | `θ(E) = π^e·(−p/π^e) + p = 0`; `e = 0`: `A + p` a unit, excluded | `p − X^e w(X) = cE`, `c ≡ −w` mod `p`; `π = −p`: `E = u + p`, `A = 1` | true |
| 2.5 (a) route | `a/b` fixed by `G_L` | `φ(a) = σ(c)φ(b)`, `φ` injective: `a = cb`, `c ∈ L_0` | PadicPeriodRings §4.3: `Frac(B_cris)^{G_L} = L_0` | true |
| 3.1 (a) criterion with no finiteness | `1 ⊗ v = Σ b_i d_i` | apply `φ ⊗ 1`: coefficients and periods land in `B_cris ⊗ V`, `1 ⊗ v` fixed | forward: base change along `ι` | both directions hold |
| 3.4 (h) sign of jumps | `V = ℚ_p(1)` | `W{u} = ℂ_p(1 + u)^G ≠ 0` only at `u = −1`: jump `−1` | `D_dR = t^{−1}K`, `gr^{−1}`; Hodge–Tate weight `+1` | signs agree, also with 4.2 (d) |
| 3.5 (c), (g) | dimensions; `g → 1` | `dim D_max ≤ dim D_cris ≤ dim V`; `M_e(ρ'(g)) = P·diag·g(P)^{−1} → 1` | Caruso2019 Theorem 4.3.6 and the paragraph after it (line 2663, 2693) | supported |
| 5.6 (a), 5.8 Breuil–Kisin–Fargues reading | `L = ℤ_p(1)` | `M(L) = τ^{−1}A_inf`, linearised Frobenius `ξ^{−1}`; `φ(M(L)) = μ^{−1}A_inf` | `φ(μ^{−1}) = φ(ξ)^{−1}μ^{−1}`: isomorphism after inverting `φ(ξ)`; §R07.4.16 uses `ι₁` | agrees |
| 7.4 (d) polynomials do not determine the class | `ψ_1 ⊕ ψ_1 ⊕ ψ_2`, `ψ_1 ⊕ ψ_2 ⊕ ψ_2` | `r_D(s) = ψ_i(s)` on each line; same minimal polynomial | multiplicities `(2, 1)` and `(1, 2)`: not conjugate | true |
| Description, row of this roadmap in the table of newly cited roadmaps | dependency lines at the head | 1.4, 1.5, 2.5, 3.5, 1.6, 3.1 PadicPeriodRings; 4.1, 4.2 PadicHodgeRegulators; 4.1 SelmerIwasawaCohomology | the row lists these; later suppliers of 4.1, 4.2 fall under its sentence on the Selmer rewrite | agrees as far as readable |

- Downstream use: the rank of the finite condition on a potentially crystalline lattice (4.2 (a), cited by SelmerBoundsForAnticyclotomicTwists and CongruencesOfTwistedThetaLifts), 5 clauses: group over `G_p` → Conventions; potentially crystalline lattice → 3.1, 3.5 (g); `H¹_f(Γ, T)` → 3.1 with 4.1 (e); negative jumps → 3.1, 3.4 (h); the count → PadicHodgeRegulators §1.5 through 4.1 (f).
- Source locators checked against the text: 1 (Caruso2019 Theorem 4.3.6 and the following paragraph, cited in the Origin of 3.5 and 7.2); the other changed passages cite roadmap sections, all opened.
- Library declarations opened at the pins: Mathlib `groupCohomology.H1` (`LowDegree.lean`), `groupCohomology.map` and `groupCohomology.H1InfRes_exact` (`Functoriality.lean`), `groupCohomology.δ` (`LongExactSequence.lean`), `continuousCohomology` (`ContCohomology/Basic.lean`); Tau Ceti `TauCeti.ContCohomology.H1`, `explicitMap1`, `explicitRes1`, `explicitCor1`, `explicitCor1_explicitMap1_id`. No `B_cris` carrier and no Galois action on `ℂ_p` at the pins, as the module docstring says.
- Cross-roadmap citations resolved on `main`: SelmerIwasawaCohomology §§2.5, 2.6, 4.9; ArithmeticGaloisDuality §§R02.1.2, R02.1.3, R02.2.3; ProfiniteCohomology §§2.1, 6.2, 6.3; ClassFieldTheory §5.1; AnabelianGeometryAndNonabelianChabauty §4.6; PadicHodgeRegulators §§1.1, 1.5; PadicPeriodRings §§1.5, 4.1–4.3; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.2, R07.4.5, R07.4.12, R07.4.15, R07.4.16; AInfCohomology §AI.2.2; NoncommutativeAndEquivariantIwasawa §F.6. The citations of this roadmap by the others of the family (48 distinct section references) all name sections and letters present at the head.
- Record against the merge base: 7 layers, none removed or renumbered; 13 headings retitled under their numbers; 4.1 (a)–(d) and 4.2 (a)–(c) are restated on classes, and each former statement on `Z_f(T)` stands in the *Method* paragraph of its section or in the last sentence of 4.1 (f).
- Direction check: `depcheck: 48 roadmaps, 216 edges, 0 problem(s)`. The automatic checks all passed on this head. Outside the folder the pull request changes only roadmaps of the family and the family index.
- Elaboration of `Suggested.lean` at the pins: no message; one `import Mathlib`, no `set_option`, no declaration, so no signature comparison and no one-tactic probe apply. The file differs from `main` in its module docstring only.
- Seeded sample: 1.6, 2.1, 2.4, 3.1, 3.5, 4.1 and 7.1 fall in changed passages and are in the table or resolved above; in 3.2, 3.3, 3.6 and 4.5 the change replaces pointers to Layer 7 by pointers to 3.1, 3.4, 3.5 and 3.7, which resolve; 1.2, 5.2, 5.3 and 6.1 lie in no changed passage and were not read again.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory (`main`) and BreuilKisinModules (open); the Bloch–Kato groups are owned by SelmerIwasawaCohomology and PadicHodgeRegulators, the period rings and the crystalline predicate by PadicPeriodRings, Kummer frames and Kisin's functor by FiniteFlatGroupsAndIntegralPadicHodgeTheory, all cited; the finite part `H¹_f(Γ, T)` for a group over `G_p`, its `B_max` criterion, charts with `S_B` and the description of `N(L)` by forms are owned here; BreuilKisinModules cites the same owner of Kisin's functor; nothing owned twice. No open pull request drops an id this README cites, and this pull request drops no id that others cite.

Source independence: changed passages only: 4 passages (the Origin and the routes of 3.5 (c), (d), the Origin of 7.2) compared with 1 source, Caruso2019 Theorem 4.3.6 and the paragraph after it, none shared (the route of 3.5 (c) goes through `φ ⊗ 1`, the source through an inclusion of equal dimensions); largest share [ShortProof], 36 pointer blocks, not read in this round (it is not among the texts given to this review); the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: 4.1–4.2 state the Bloch–Kato finite condition and its dimension formula (Bloch–Kato 1990) on lattices; 5.6–5.8 identify the route's module with Kisin's Breuil–Kisin module (Kisin 2006) and its Frobenius twist with the Breuil–Kisin–Fargues module (Bhatt–Morrow–Scholze 2018); Layer 3 ties admissibility to Fontaine's crystalline representations (Caruso 2019). Rests on the README's Origin lines and Caruso2019.

## Not verifiable

- The description beyond the point where its quotation is cut (among it the sections "CrystallineRepresentationsAndKisinModules: identifications where the objects are introduced", "Selmer groups of cohomology classes in five roadmaps" and "What comes next"): not read.
- [ShortProof] at the declarations named under 4.1 and 4.2 (`Lib/PadicHodge/BlochKato.lean`): the statements the *Method* paragraphs attribute to the formal proof were not compared with it.
- Bloch–Kato 1990, Kisin 2006, Bhatt–Morrow–Scholze 2018, Colmez 1998 and Fontaine 1994 at their locators: read only through the supplier sections cited.

## Source issues

- none

## For the human reviewers

- Record: Layers 4 and 5 are retitled under their numbers, and 4.1 (a)–(d), 4.2 (a)–(c) are restated from the module of cocycles `Z_f(T)` to groups of classes; the former statements stand in the *Method* paragraphs (README, 4.1, 4.2).
- 4.1 (e), the continuity of every cocycle with a primitive in `B_max ⊗ T`, and 5.6 (a) with the first statement of 5.8 are not in the formal proof; they rest on the README's proof routes, recomputed here.
- Nine other open pull requests change this README and conflict with this head; no order of merging could be read in the description.
- Not tested: [ShortProof], the source with the largest share of the locators (36 pointer blocks), was not read in this round; the wording of the changed passages was not compared with it.
- The description says the pull request stays a draft and that the same step is planned for the other roadmaps of the family.
