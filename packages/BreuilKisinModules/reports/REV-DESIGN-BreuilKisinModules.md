<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/25376#issuecomment-7434000402 -->
Review (claude) of ec3e12a

Verdict: needs_changes

**Source independence:** 9 passages compared with 6 sources (the definitions of 3.1, 4.6, 5.1 and 6.1, the proof routes of 2.2, 4.3 (d), 5.2 and 5.3, the Check of 5.1), none shared beyond definitions and formulas that can be written one way (longest common run about 9 words); largest share DuLiu2026, 29 of 89 locators; contents compared with DuLiu2026: independent (its §2.2–§2.4 ↔ 4.1–4.3, an order the `*Needs:*` lines of 4.2 and 4.3 force; its §3 is split over 5.1, 5.2, 5.4, 5.5 after its §4.2 and §5 material, which is 4.5–4.7; Layers 1–3 and 6 come from other sources).

**Research link:** Layers 5 and 7 state the classification of semistable lattices of Liu (2010) and Du–Liu (2026, Theorems 3.3.3 and 5.0.18); Layer 6 is Liu (2018, Theorem 2.2.1); Layers 1–2 extend Kisin (2006) and Bhatt–Morrow–Scholze (2018, Theorem 4.4, Proposition 4.34). Rests on the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In the proof route of 5.3 the vectors said to be `G_K`-invariant are not, because `log A(t) = N·t` has the opposite sign to the one the roadmap's own `t` requires

   An implementer who follows step (iii) of the proof route of 5.3 (`design/README.md`, the paragraph beginning "*Proof route.* Pass to Liu's module over `R̂`") defines `N` by `log A(t) = N·t`, where `τ` acts on `D̄` by `A(t)`, and is then told that the vectors `Σ_i γ_i(log[π♭]) ⊗ N^i(x)` are fixed by `G_K`. With the roadmap's conventions they are not. *Conventions* fixes `t = log[ε]` and `τ(π_n) = ζ_{pⁿ}π_n` with `ε` that system, so `τ(log[π♭]) = log[π♭] + t`. Then `τ(exp(log[π♭]·N)x) = exp((log[π♭] + t)N)·exp(tN)x = exp((log[π♭] + 2t)N)x`. On the rank-two instance `N e₁ = e₀`, `N e₀ = 0`: `τ(e₁) = e₁ + t e₀`, and the vector `e₁ + log[π♭] e₀` goes to `e₁ + (log[π♭] + 2t) e₀`, which differs from it by `2t·e₀ ≠ 0`.

   The source avoids this by a change of sign that the route did not carry over: after writing `log A(t) = Nt`, Liu 2010 (§3.1, the paragraph after (3.1.4); `Liu2010` line 425) sets `t = −log[ε(τ)]`, so that `τ` moves `log u` by `−t`. The sentence also disagrees with 3.3 (a) of the same roadmap, where `g` acts on `D ⊂ 𝒟(D)` by `exp(−log[ε(g)]·N)`, that is `τ` by `exp(−tN)`.

   The smallest change: write `log A(t) = −N·t` in 5.3 (iii). Then `N` is the monodromy of Layer 3, and on the instance above `τ(e₁) = e₁ − t e₀`, so `τ(e₁ + log[π♭]e₀) = e₁ − t e₀ + (log[π♭] + t)e₀ = e₁ + log[π♭]e₀`: fixed, as the route needs. The identities `A(χ(g)t) = A(t)^{χ(g)}`, `A(0) = 1` and `Nφ = pφN` are unaffected.

2. **F02** (P2) The equivalence of 3.1 is false for the category of Breuil modules as defined: the module `S_{K₀}` with `Fil^i = S_{K₀}` for every `i` is an object and is not `𝒟(D)` for any `D`

   Section 3.1 defines a Breuil module by three data (a Frobenius of invertible determinant; a decreasing filtration with `Fil⁰𝒟 = 𝒟` and `Fil^i S_{K₀}·Fil^j 𝒟 ⊆ Fil^{i+j}𝒟`; a monodromy with `N_𝒟φ_𝒟 = pφ_𝒟N_𝒟` and `N_𝒟(Fil^i) ⊆ Fil^{i−1}`) and asks for a proof that `D ↦ 𝒟(D)` is an equivalence from effective filtered `(φ, N)`-modules onto this category. Take `𝒟 = S_{K₀}` with `φ_𝒟 = φ`, `N_𝒟 = N` and `Fil^i 𝒟 = 𝒟` for all `i ∈ ℤ`. Every axiom holds: the determinant of `φ` is `1`; `Fil^iS_{K₀}·𝒟 ⊆ 𝒟`; `N(𝒟) ⊆ 𝒟`. But for an effective filtered module `D` (PadicLocalLanglandsForGL2Qp §0.2 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.1 require the filtration of `D_K` to be separated) the inductive definition gives `Fil^{i+1}𝒟(D) ⊆ f_π^{−1}(Fil^{i+1}D_K) = ker f_π ≠ 𝒟(D)` for `i` large. So this object is in no essential image, and the stated equivalence cannot be proved.

   The same statement is Theorem 2.2.1 of Liu 2008 with the definition of its §2.2 (`Liu2008` lines 220–232, 275), whose source category is the positive filtered modules with `Fil^i D_K = 0` for `i ≫ 0` (§2.1), so the defect is inherited; Breuil's own definition (Breuil 1997, §6) could not be read here.

   Nothing later in the roadmap uses essential surjectivity: 3.2 (b) constructs the isomorphism `𝒟_𝔐 ≅ 𝒟(D)` from Kisin's `ξ`, and 3.3 uses the Galois comparison. The smallest change is therefore to state what is used: `D ↦ 𝒟(D)` is fully faithful, and `D` is recovered from `𝒟(D)` as `𝒟/I₊S_{K₀}𝒟` with the filtration `f_π(Fil^i 𝒟)`. On the witness this claims nothing false. If the equivalence is wanted, add to the definition the condition that characterises the image (to be taken from Breuil 1997, §6; at the least `f_π(Fil^i 𝒟) = 0` for `i` large, which excludes the witness) and keep the witness as a negative-control Check.

3. **F03** (P2) Layer 3 takes `Â_st` and `B̂⁺_st` from two sections that construct them only for finite extensions of `ℚ_p`, while every statement of the roadmap is for an arbitrary perfect residue field

   The roadmap's standing hypothesis (*Summary*, first sentence) is a complete discretely valued field `K` of characteristic `0` with perfect residue field, and 3.1 states the Galois comparison `Hom_{S,Fil,φ,N}(𝒟(D), Â_st[1/p]) ≅ Hom_{Fil,φ,N}(D, B⁺_st)` "with `Â_st` of §R07.4.31"; its proof route uses "`B̂⁺_st` (PadicHodgeTheory §0.6)", and 3.3 (b) uses the action `g(X) = ε(g)X + ε(g) − 1` on `Â_st`. Both cited sections are narrower. `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md`, §R07.4.31, opens "Let `F/ℚ_p` be finite with uniformiser `π`, residue field `k_F`" and constructs `Â_st`, its `G_F`-action and its `S`-action in that setting. `TauCetiRoadmap/PadicHodgeTheory/README.md`, §0.6, opens "For finite `K/ℚ_p` choose `π`, `e = e_K`". For `K` with infinite perfect residue field (for instance a finite extension of the completed maximal unramified extension of `ℚ_p`, which PadicHodgeTheory §3.5 explicitly includes for the Colmez–Fontaine equivalence) no roadmap supplies the two rings, their Galois action or their monodromy, so 3.1, 3.3 and through them Layers 5 and 6 rest on carriers nobody owns at the stated generality. The other suppliers of Layer 3 are general: §R07.4.1, §R07.4.6, §R07.4.13 (the Kummer frame, any perfect `k`), PadicLocalLanglandsForGL2Qp §0.2, PadicPeriodRings §4.

   The construction itself does not depend on the residue field, so the smallest change is to state it in 3.1: `Â_st` is the `p`-adic completion of the divided-power polynomial algebra `A_cris⟨X⟩`, with `g(X) = [ε(g)](1 + X) − 1`, `φ(X) = (1 + X)^p − 1`, the `A_cris`-derivation `N(X) = 1 + X`, the filtration generated by `Fil^a A_cris·γ_b(X)`, `a + b ≥ r`, and the `S`-structure `u ↦ [π♭](1 + X)^{−1}`; `B̂⁺_st = Â_st[1/p]`; for finite `K/ℚ_p` these are the rings of §R07.4.31 and §0.6. Alternatively declare a supplier gap asking §R07.4.31 (and §0.6) to state the rings for a perfect residue field. Either way the scope paragraph "the ring `S` … and `Â_st` are FiniteFlatGroupsAndIntegralPadicHodgeTheory's" then says for which `K`.

**Summary.** The design is mathematically careful, its conventions are pinned by computed witnesses, and every sampled locator was found at its place in the source; its supplier direction is sound and the one declared gap is precise. Three points need a change before acceptance: a sign in the proof route of 5.3 makes the vectors it names non-invariant, the equivalence of 3.1 fails on a degenerate Breuil module that the definition admits, and Layer 3 takes `Â_st` and `B̂⁺_st` from two sections that construct them only for finite extensions of `ℚ_p`. There are seven small corrections and three format notes, none blocking.

## C01 — The summary says "both bounds are attained" for arbitrary `a, b`

In the first headline of the *Summary* the weights lie in `[−a, b]` and "both bounds are attained". For `V = ℚ_p` and `a = b = 5` the orders are `0, 0`. Section 1.2 states it correctly (the least orders are `max(0, −w_min)` and `max(0, w_max)`); the summary would say the same, for example "and these bounds are the least possible when `−a` and `b` are weights of `V`".

## C02 — The proof route of 5.3 covers only modules of finite height, and its `*Needs:*` line omits what the general case uses

5.3 is stated for every `(φ, Ĝ)`-module, and 5.1 allows any Breuil–Kisin module, but the route begins "Pass to Liu's module over `R̂` (5.1)", which exists only when `𝔐` is effective. The reduction (tensor with the `(φ, Ĝ)`-module on `𝔖{−b}`, which is the one 5.2 gives for `ℤ_p(−1)`) is used in 5.4 and in the API of 5.1 but not said here, and 5.3 does not list 5.2. Add the sentence and the dependency (5.2 does not need 5.3, so no cycle arises).

## C03 — "Breuil module" already names two other objects in the supplier

3.1 defines "Breuil modules" as finite free `S_{K₀}`-modules with `φ`, a filtration and `N`. In `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md` a Breuil module is a triple `(𝓜, Fil¹𝓜, φ₁)` of `BT^φ_{/S}` (§R07.4.18) and, in §R07.4.34, a module over `k_F[u]/u^{ep}`. The example of Layer 6 puts the two side by side ("is the Breuil module of §R07.4.18 (i)"). A distinguishing name (Liu's "filtered `(φ, N)`-modules over `S`", say) would keep a reader from identifying them.

## C04 — Breuil 1998, Proposition 4.1.1.2, is cited for the general Galois comparison but is stated for `K = K₀` and a strongly divisible lattice

The proposition (`Breuil1998` lines 1143–1182) concerns `S`-modules *fortement divisibles* in the unramified setting of that paper (its `S` is built on `u − p`), and compares `Hom(𝓜, Â_st) ⊗ ℚ_p` with `Hom(D, B⁺_st)`. The statement of 3.1 for ramified `K` rests on Breuil 1997, §6, and Liu 2008, Theorem 2.2.1. Say in the proof route that the 1998 argument is the unramified model of the step, or cite it only as such.

## C05 — 4.6 and 4.7 (d) do not say how they stand to PrismaticCohomologyPartIV §§8.73–8.74

`TauCetiRoadmap/PrismaticCohomologyPartIV/README.md`, §8.74, states that Laurent F-crystals on the absolute saturated log prismatic site of a bounded fs log formal scheme are equivalent to `p`-Kummer `ℤ_p`-local systems on its generic fibre. For `(Spf 𝒪_K, 𝒪_K ∖ {0})` that is a classification of `G_K`-lattices of the same kind as 4.7 (d) (Du–Liu, Theorem 5.0.14), on a neighbouring site. The scope paragraph distinguishes 4.6 from §8.20 but is silent on §§8.73–8.74. One clause would do: either 4.7 (d) is deduced from §8.74 once the two sites are compared, or it is proved independently through 4.5 and the perfection isomorphism 4.7 (b), and why.

## C06 — "Finite `E`-height" in 1.1 is wider than the notion of the sources cited for it

1.1 calls a lattice of finite `E`-height when it is `T(𝔐)` for any Breuil–Kisin module, so `ℤ_p(1)` qualifies. Gao 2023, Definition 1.1.15 (`Gao2023` line 216), and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.12 require an effective module, for which `ℤ_p(1)` in the covariant convention does not qualify. Say at the definition that the notion here allows poles (a lattice has it exactly when a Tate twist has it in the effective sense).

## C07 — In 2.1, "fixed by `G_∞`" must mean pointwise, and a Check could say so

With "stable" in place of "fixed" statement 2.1 (a) fails: for `k` finite and `a ∈ ℤ_p^×`, `a ≠ 1`, choose `x ∈ W(k̄)^×` with `σ(x) = ax`; then `N = ι₀(𝔖)·x ⊂ W(C♭) ⊗ ℤ_p` is free of rank one, `φ(N) = N`, `A_inf·N = A_inf = A_inf·𝔐₀(ℤ_p)`, and `g(x)/x ∈ ℤ_p^×` so `N` is `G_∞`-stable, yet `N ≠ ι₀(𝔖)` because `x ∉ W(k)`. The README uses "stable" and "fixed" consistently, so nothing is false; writing "fixed pointwise" in (i), and adding this instance beside the three existing negative controls, would remove the doubt.

## N01 — `ε(g)` is an element of `A_inf` in *Conventions* and of `𝒪_C♭` elsewhere

*Conventions* sets `ε(g) = g([π♭])/[π♭] ∈ A_inf^×` and then writes `log[ε(g)]`; 4.3 writes `γ([π♭]) = [ε(γ)][π♭]` and, in its route, `ε(g) = [ε]^{c(g)}`. One of the two readings throughout.

## N02 — Two cross-references are loose

3.3 (b) cites 1.3 (c) for `M₁(T) ⊆ A_inf ⊗ T`, which 1.3 (c) states for `M₀(T)` (apply `φ`). The first Check of 5.4 derives the canonical decomposition of `𝔖{1} ⊕ 𝔖` from `Hom_{G_∞}(ℤ_p, ℤ_p(1)) = 0` alone; it also needs `Hom_{G_∞}(ℤ_p(1), ℤ_p) = 0` (both hold).

## N03 — Locator and label details

Gao's conventions on weights are in §1.4.6. The gap is written "gap `bk-twist-frobenius-pole`" in the supplier contracts; the package stage will want it in the form `What FiniteFlatGroupsAndIntegralPadicHodgeTheory must provide (gap:bk-twist-frobenius-pole): …`. The consumer is named "ShortGRH/CrystallineRepresentationsAndKisinModules"; the roadmap's name is CrystallineRepresentationsAndKisinModules.

## Questions for the author

- 4.4 (c) and 5.3 (ii) rest on Lemmas 7.1.2, 7.1.3 and 7.3.1 of Liu 2007, which Liu 2010, Remark 3.1.5 and Remark 4.1.2, says contains a gap (§7.1) and a false lemma (8.0.4). I could not read Liu 2007. Are the three lemmas used here independent of the parts Liu 2010 corrects?
- Example of Layer 2: is `D_dR(V)` for `T = T_p(G)^∨` the scalar extension of the covariant or of the contravariant Dieudonné module of §R07.4.19? I did not check the variance.

## Adversarial table

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Conventions, twist `𝔖{1}` | basis `μ^{−1} ⊗ ε` of `A_inf{1}` | `φ(μ) = ξ̃μ`, so `φ(e) = ξ̃^{−1}e`; `ι₁(E)` generates `ker θ̃` | simple pole; agrees with the table and with BMS Cor. 4.33, Ex. 4.24 |
| Conventions, covariance | `𝔐 = 𝔖e`, `φ(e) = cE^{−1}e` | `φ`-fixed vector `f·e` with `φ(f) = ι₀(E)f/c`, `f = φ^{−1}(μ)·unit`; `M₀ = f^{−1}(A_inf ⊗ T)` | row `ℤ_p(1)` of the table correct |
| Conventions, monodromy | `N(log[π♭]) = 1` against PadicHodgeTheory §0.5 | supplier: `N(u_π) = −1/e_K`; ratio `−e` | consistent |
| 1.1 Check 3 | `u𝔖 ⊂ 𝒪_ℰ` | cokernel `𝔖/u^{p−1}`; `E ≡ E(0) = p·unit` mod `u`, `p^n ≠ 0` in `W` | true |
| 1.1 | rank 0; `T = ℤ_p(1)` | zero module; `𝔖{1}`, not effective | consistent; see C06 |
| 1.2 (headline) | `ℤ_p(1) ⊕ ℤ_p(−1)`; `ℚ_p` with `a = b = 5`; twist route `T^∨(b)` | orders `1, 1`; orders `0, 0 < 5`; weights of `T^∨(b)` in `[0, a + b]`, weight `−a` ↦ `a + b` | section true; summary wording C01 |
| 1.3 (c) | `ℤ_p(−1)`, `ℤ_p(1)` | `M₀ = φ^{−1}(μ)(A_inf ⊗ T)`; `M₀ = φ^{−1}(μ)^{−1}(A_inf ⊗ T) ⊄ A_inf ⊗ T` | true, hypothesis needed |
| 1.4 | `ℤ_p(1)` | weight `+1` here, `−1` in Gao (§1.4.6), jump `−1` in the consumer (its *Conventions*) | consistent |
| 2.1 (a) (headline) | `u^k𝔐`; `𝔐 + v𝔐`; `ι₀(𝔖)(1 + [π♭]^{1/p})`; `ι₀(𝔖)x`, `σ(x) = ax` | spans differ; rank `2d` (`v ∉ Frac ι₀(𝔖)`); `(1 + u)/(1 + v) ∉ k((u))` mod `p`; stable not fixed, `N ≠ 𝔖` | true; C07 |
| 2.1 route | `𝒪_ℰ ∩ A_inf = 𝔖` | mod `p`: `k((u)) ∩ 𝒪_C♭ = k⟦u⟧` | true |
| 2.2 (a), (c) (headline) | `ℤ_p(1)`: `μ^{−1}`, `(μφ^{−1}(μ))^{−1}`; `ℤ_p(−1)` at `n = 0` | valuations of `φ^n(μ)`: `1`; of `φ(μ)μ`: `2 > 1`; `φ^{−1}(μ)` unit of `B⁺_dR`, not in `ξB⁺_dR` | true |
| 3.1 | `𝒟 = S_{K₀}`, `Fil^i = 𝒟` all `i`; `D = K₀e`, jump `1` | object, not in the image; `Fil² = Fil¹S·e`, `Fil³ = Fil²S·e` (`N(E)(π) = −πE′(π) ≠ 0`) | equivalence false: R02; Checks true |
| 3.1, 3.3 carriers | `K` with infinite perfect `k` | §R07.4.31 and PadicHodgeTheory §0.6 are for finite `K/ℚ_p` | R03 |
| 3.2 (c) | `x = (1 ⊗ e)v` | `Av ∈ E^h𝔖^d ⟺ v ∈ B𝔖^d` | true |
| 3.2 Check | `𝔖{−1}` | `Fil¹ = 𝒟`; `sE ∈ Fil² ⟺ s ∈ Fil¹` | true, matches 3.1 |
| 3.3 (a) | `f = u ∈ S` | `Σ_i (−1)^i u·(−log ε(g))^i/i! = u·ε(g) = g([π♭])` | sign correct |
| 3.3 (d) | `N` applied to `Σ γ_n(−ℓ)N^n y`, `ℓ = log[π♭]` | telescopes to `0` | true |
| 4.1 (a), Check 2 | `c = φ(E)/p` | `φ(E) = E^p + pδ(E)`, so `c = δ(E) + p^{p−1}(E/p)^p` with `δ(E)` a unit; `c − (E/p)^p ≡ δ(E) − (E/p)^p ≠ 0` mod `p` | true |
| 4.2 Check 2 | `φ(w)` | `((1 + 𝔶)^p − 1)/(pc)`, last term `E^pw^p/(pc)` | true (Du–Liu, proof of Prop. 2.3.1) |
| 4.3 | `ι_st(1 + 𝔶) = [ε]`; `ι_A(z)` | `φ(μ) = [ε]^p − 1`; `θ(μ) = 0`; `([ε] − 1)[π♭]/ι₀(E) = ι_st(xw)` | true |
| 4.3 (d) | Taylor expansion of `E(u[ε]^c)` | matches the displayed sum; `([ε]^c − 1) ∈ μℤ_p⟦μ⟧` | true |
| 4.7 (a) | `(1, −1)` | source: `(±1, ∓1) ↦ (u/v)^{±1}`, `u/v = (1 + 𝔶)^{−1}` | README's `(1 + 𝔶)^{∓1}` correct |
| 5.1 Check 2 | `K = ℚ_p(ζ_p)`, `T = 𝒪_{K₁}` | (1), (2) hold; action on `W(k) ⊗ T` nontrivial; Liu 2010 Thm 4.2.2 with `m = 1` gives semistable over `K₁` | true |
| 5.3 (headline) | rank two, `N e₁ = e₀` | `τ(e₁ + ℓe₀) = e₁ + (ℓ + 2t)e₀` | route false: R01; non-effective case C02 |
| 5.4 (headline) | `T_π`, `ℤ_p(1) ⊕ ℤ_p`; rank 0 | same `𝔖{1} ⊕ 𝔖`, both `Hom`s vanish; zero ↔ zero | true; N02 |
| 5.5 | route: `(τ − 1)s(y)` in a basis from `s(D)` | coefficients in `uR_{K₀} ∩ K₀⟦t⟧ = 0`; coefficient of `t` is `−s(Ny)` | true; `N(f) ∈ uS_{K₀}` checked on `E^i/i!` |
| 6.1 (c) | `a = t/μ` | `a ∈ A_cris ∖ A_inf` but `μa = t ∉ A_inf`: the hypothesis fails, so no counterexample; in general `x = μ^r a` has `φ^n(x) ∈ ker θ` for all `n`, so `x ∈ μA_inf` (BMS Lemma 3.23), and induction on `r` | true |
| 6.1 Check 1 | `π′♭ = ε^aπ♭` | `ν = ε^{−a}`, `log[ν] = −at` | true |
| 6.2 (headline) | `ℤ_p(1)`; change of roots | both `μ^{−1}(A_inf ⊗ ℤ_p(1))`; transport by `g` | true; `ι₁(𝔖) ⊂ S_π ∩ A_inf` checked |
| 6.3 | `ℤ_p`, `ℤ_p(−1)` | `W(k)`, `𝒪_K`; `D_st = K₀(t ⊗ ε^∨)` | true |
| 7.2 Check 2 | diagonal pullback | cocycle gives `f² = f`, so identity | true |
| 7.3 (headline) | `T_π`; finite ramified character | not crystalline; not semistable | true |

## Duplication audit

Searched by object in the pinned Mathlib and Tau Ceti (no Breuil–Kisin, Kisin or `(φ, Ĝ)` declarations; `BDeRhamPlus`, `PreTilt`, `WittVector.fontaineTheta` are cited, not restated) and in the READMEs of main and of the open roadmap pull requests: `(φ, Ĝ)`-modules, `A^{(2)}_st`, Liu's compatibility over `S_{π,π′}`, logarithmic prismatic F-crystals of semistable lattices and the recognition statements of Layer 2 are stated nowhere else. `A^{(2)} = 𝔖^{(1)}` is cited from PrismaticCohomologyPartIII §7.12 (3); the crystalline `A_inf` statement from §7.24 (4); the intersection lemma from AInfCohomology §AI.0.2. Two near-neighbours are the subject of C03 and C05. CrystallineRepresentationsAndKisinModules (an open pull request) says in its own scope that it does not own Breuil–Kisin modules or Kisin's functor and does not identify its `N(L)` with the Breuil–Kisin module; it is a consumer here.

Overlap check: read PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, CohomologyComparisons (by search), CrystallineRepresentationsAndKisinModules; the strict log prismatic site is PrismaticCohomologyPartIV's (§8.20), used here with the strict flat topology; Laurent F-crystals on the log site are PrismaticCohomologyPartIV's (§§8.73–8.74, see C05); nothing else shared.

## Supplier-order audit

    candidate: BreuilKisinModules is not in the merge order yet; checked as if placed after HardSphereDynamicsAndKineticLimits (the intake inserts it when its design is accepted)
    depcheck: 1 roadmaps, 9 edges, 0 problem(s)

All nine suppliers are on main. Sections resolved at main: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.1, R07.4.1, R07.4.2, R07.4.5, R07.4.6, R07.4.10–R07.4.13, R07.4.15, R07.4.16, R07.4.18, R07.4.19, R07.4.21, R07.4.26, R07.4.31; PrismaticCohomologyPartIII §§7.1, 7.4–7.6, 7.8 (items (1), (5)), 7.12 (items (3)–(5)), 7.13, 7.14 (items (2), (3)), 7.21–7.25; PrismaticCohomologyPartIV §§8.7, 8.20; AInfCohomology §§AI.0.2, AI.2.2, AI.2.3, AI.7.1; PrismaticCohomology §§0.62, 0.73, 0.76; PrismaticCohomologyPartII §3.9; PadicPeriodRings §§1.5, 3, 4.1–4.3; PadicHodgeTheory §§0.5, 0.6, 3.4, 3.5; PadicLocalLanglandsForGL2Qp §0.2. Each exists with the content claimed, except the generality of §R07.4.31 and §0.6 (R03).

The declared gap `bk-twist-frobenius-pole` is precise, minimal and consistently declared: §R07.4.15 does say "in a basis it is `x ↦ c_E Eφ(x)`", while §R07.4.16 (*Checks*), PrismaticCohomologyPartIII §7.24–§7.25 (*Checks*) and BMS Corollary 4.33 with Example 4.24 give a pole.

## Headline theorems and downstream use

Headlines (from the *Summary*): 1.2; 2.1 (a) and 2.2 (a); 5.4 with 5.5; 7.3 and 6.2. There is no Lean file at the design stage; this lane does not elaborate.

## Copyright, licences and scope

Source independence: 9 passages compared with 6 sources (the definitions of 3.1, 4.6, 5.1 and 6.1, the proof routes of 2.2, 4.3 (d), 5.2 and 5.3, the Check of 5.1), none shared beyond definitions and formulas that can be written one way (longest common run about 9 words); largest share DuLiu2026, 29 of 89 locators; contents compared with DuLiu2026: independent (its §2.2–§2.4 ↔ 4.1–4.3, an order the `*Needs:*` lines of 4.2 and 4.3 force; its §3 is split over 5.1, 5.2, 5.4, 5.5 after its §4.2 and §5 material, which is 4.5–4.7; Layers 1–3 and 6 come from other sources).

Research link: Layers 5 and 7 state the classification of semistable lattices of Liu (2010) and Du–Liu (2026, Theorems 3.3.3 and 5.0.18); Layer 6 is Liu (2018, Theorem 2.2.1); Layers 1–2 extend Kisin (2006) and Bhatt–Morrow–Scholze (2018, Theorem 4.4, Proposition 4.34). Rests on the sources read.

## Verified sound

- Locators read at their place, 15 sampled targets: 1.1 (Bhatt–Scholze Thm 7.2; Kisin Prop. 2.1.12; Gao Def. 1.1.15), 1.4 (Gao §1.4.6, Def. 1.1.5, Rem. 1.1.6; BMS Thm 4.4), 3.2 (Liu 2008 Prop. 3.2.1, Lemma 3.2.2, Cor. 3.2.3, (3.1.1) with the radius bounds; Du–Liu §3.1), 4.1 (Du–Liu Def. 2.2.1, Lemmas 2.2.2–2.2.3, Rem. 2.2.4, Prop. 2.2.8, Cor. 2.2.9, Lemma 2.2.10, Prop. 2.2.13, Lemma 2.3.2), 4.2 (§2.3, Prop. 2.3.1, Lemma 2.3.4), 4.3 (§2.4, Prop. 2.4.3, Lemma 2.4.4, Cor. 2.4.5, Lemma 3.3.1, Rem. 2.4.2), 4.7 (Lemmas 5.0.11–5.0.13, Prop. 4.3.1, Thm 5.0.14), 5.1 (Du–Liu Def. 3.3.2; Liu 2010 Def. 2.2.3, Lemma 3.1.1), 5.3 (Liu 2010 Thm 2.3.1, §3.1, Thm 4.2.2, §§4.1–4.3), 5.4 (Du–Liu Thm 3.3.3; Gao Thm 1.1.11), 5.5 (Du–Liu Cor. 3.3.4), 6.1 (Liu 2018 §2.2, Lemma 3.1.1, Cor. 3.1.2, Lemma 3.1.3; Liu 2010 Lemma 3.2.2), 6.2 (Liu 2018 Thms 1.0.1, 2.2.1, Rem. 2.2.2), 6.3 (Liu 2018 §§4.1–4.2, Prop. 4.2.1; Gao Prop. 7.1.11), 7.2 (Du–Liu Prop. 5.0.16, Lemma 5.0.12, Cor. 4.1.9, Def. 5.0.17, Thm 5.0.18). Also BMS Lemma 3.23, Rem. 4.5, Rem. 4.29, Prop. 4.34, Example 4.2; Liu 2008 §2.2, Thm 2.2.1, Lemma 5.1.1; the choice of `τ` for `p = 2` (Liu 2010, end of §4.1; Du–Liu, before Prop. 3.2.2). No locator flagged as unverified by the author.
- The covariant restatements of the contravariant sources (5.1, 5.4, 6.2, 7.3) and the extension to all weights by twisting were recomputed on `ℤ_p(±1)`.
- 31 rows of computed instances above; the Checks of all 27 targets read, none found false; the manifest records all 17 cited works, none with a path.
- Downstream use: 2.1 (a) as the consumer applies it, 7 clauses: finite `E`-height → 1.1; `ι₀` → §R07.4.16; `𝔐₀(T)`, `M₀(T)` → 1.3; `W(C♭)`, `A_inf` → Mathlib `PreTilt`, `WittVector`; `G_∞` and its action → §R07.4.1; `φ ⊗ 1` → Mathlib Witt Frobenius; pointwise fixedness → 2.1 (i) (C07).
- Downstream use: 5.4, 8 clauses: Breuil–Kisin module → *Conventions*, PrismaticCohomologyPartIII §7.4; `A^{(2)}_st` → 4.2; `ι_st`, `I₊`, stability under `G_K` → 4.3; `Ĝ`, `H_K`, `τ` → *Conventions*; `T̂` → 5.1; semistable, Hodge–Tate weights → PadicPeriodRings §§4.2–4.3, supplier *Conventions*; quasi-inverse → 5.2 with 1.3; semistability of the realisation → 5.3 (route corrected by R01). The quasi-inverse rests on 3.3, whose carrier `Â_st` has no provider for infinite residue field (R03).
- Downstream use: 7.3, 6 clauses: the site → 4.6 with PrismaticCohomologyPartIV §§8.7, 8.20; crystals, `O_Δ{n}` → 7.1; evaluation → 7.2; self-product → 4.7; lattices → 5.4; crystalline compatibility → PrismaticCohomologyPartIII §7.22.

## Not verifiable

- Breuil 1997, §6, and Liu 2007, Lemmas 7.1.2, 7.1.3, 7.3.1: recorded as uncertified, texts not available; cited by locator only. The exact definition of Breuil's category (R02) and the three lemmas behind 4.4 (c) could not be checked.
- Elaboration: not available in this lane, and the design has no Lean file.
- Ownership against open pull requests was checked through the roadmap search over their heads, not by reading every folder.
- 1.2, 1.3, 2.x, 3.1, 3.3, 4.4–4.6, 5.2, 7.1, 7.3 were outside the seeded sample; their statements were recomputed (table) and their locators checked only where a remark touches them.

## Source issues

- **Error** in BMS2018 at Example 4.2, first sentence (arXiv v3, §4.1): the source says the Frobenius of the twist is a unit times `E` times `φ`; it should be a unit times `E^{−1}` times `φ`, as its Corollary 4.33 and Example 4.24 give; affects a stated result.
- **Gap** in Liu2008 at Theorem 2.2.1 with the definition of §2.2: the source says the functor to filtered modules over `S_{K₀}` is an equivalence; it should exclude objects such as `S_{K₀}` with constant filtration, or add a separation axiom; affects a stated result.
- **Misprint** in DuLiu2026 at §2.4, before Remark 2.4.2: the source says `z` maps to `(u − v)/E`; it should be `(v − u)/E`, since `z = (y − x)/E` with `x ↦ u`, `y ↦ v`; affects nothing.
- **Misprint** in DuLiu2026 at Proposition 2.3.1 (3) and (7): the source says the intersection is `E·A^{(2)}_st` and swaps the two rings in (7); it should be `E^i·A^{(2)}_st`, with `A^{(2)}_st,max` in the role of `A^{(2)}_max`; affects nothing.
- **Misprint** in Liu2018 at §2.2 against the proof of Lemma 3.1.1: the source says `π′ = νπ` in one place and `π = νπ′` in the other; it should use one convention (the sign of `log[ν]` changes); affects nothing.

## For the human reviewers

- **Not tested.** Breuil1997 and Liu2007 are uncertified; R02 and the first question depend on them.
- **Scope.** The gap asks a roadmap on main to correct a sentence of its §R07.4.15 (a sign of an exponent); whether that is handled as a supplier gap or as a direct correction is a maintainer's choice.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ec3e12afb3bc4bef360f89ceb840afa0787e3457", "job": "REV-DESIGN-BreuilKisinModules", "model": "fable", "worker": "chris-x29"} -->
