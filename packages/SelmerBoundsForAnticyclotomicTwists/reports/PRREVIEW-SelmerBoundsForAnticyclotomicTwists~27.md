# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 1585 changed lines since `c5393aa`. Every changed statement was recomputed (the new 1.3 (e), the count, level and dual steps of 1.5, the proof routes of 2.1, 2.2 and 2.5, the definitions of 3.1 on classes, 4.3, 4.4, 4.7, and Layer 6), the supplier sections they cite were opened at this head or on `main`, and the seeded sample was read in the formal proof at the cited commit. Accepted: there is no finding; one small correction and four format notes (all four carried), none blocking. One question goes to the author about the part of the description that this review could not read, and three facts are left for the human reviewers.

## C01 — The definitions of 3.1 are also stated, in the same words, in IdelicReciprocityCountsAndCyclotomicClassGroups §5.1, and 3.1 does not say which of the two is the definition

A reader who meets a pairing modulo `p^m`, `H¹_f(K_Γ, L)^{⊥𝒬}`, the dual defect and the cup exponent in 3.1 (`README.md`, lines 896–910), listed under "Owned here" (line 2125), finds the same four definitions in §5.1 (2), (3) of that roadmap, which 4.7 cites for (a) and for §5.2 (c). At this head §5.1 (3) ends "SelmerBoundsForAnticyclotomicTwists §3.1 states the same definitions and proves the bounds for them"; 3.1 has no sentence in return. The two texts agree at this head (I compared them clause by clause: the pairing `(m, ψ, f)`, the form `b_P`, the quantification over every `Y ∈ 𝒬`, every `m ≥ 0`, every `P` and every `y ∈ H¹_f`, `len_O` of the quotient), so no statement is affected; but the next revision of either can separate them, and 4.7 uses §5.2 (c) for a subgroup `ℋ` defined here.

Both roadmaps state these definitions on `main` as well, so the change did not create the double statement; it rewrote both sides. The smallest repair is one clause in 3.1, and the matching words in "Owned here": either "these are the definitions of IdelicReciprocityCountsAndCyclotomicClassGroups §5.1 (2), (3), repeated here for the reader" or the reverse, with the other roadmap citing this one.

## N01 — The overview writes `W(ℂ_p^♭)` where the overview's prime is `ℓ`

In the overview (`README.md`, line 29) the ambient module is `W(ℂ_p^♭) ⊗ L`, while every other sentence of the overview speaks of the prime `ℓ`; `p` is introduced only in the Conventions. `W(ℂ_ℓ^♭)`, or "(with `p = ℓ`)", would keep the overview readable cold. Carried.

## N02 — The *Needs* lines of 3.3a and 3.7 still introduce `N(L)` by its values in `𝒦₀`

Line 1195 ("and `N(L)` the `Λ[[z]]`-module of the `x ∈ N_A(L)` with `μ(x) ∈ 𝒦₀`") and line 1362 read as the definition of `N(L)`; CrystallineRepresentationsAndKisinModules §5.6 defines it by Kisin's functor and §5.8 proves this description. "which is, by §5.8, the module of the `x` …" would match the supplier. Carried.

## N03 — The *Origin* lines of 4.4 and 6.1 cite Bloch and Kato (1990) without a locator

Lines 1488 and 1887. The Origin of 4.4 now adds that (a) follows from CrystallineRepresentationsAndKisinModules §4.2 (a), which gives the locator of the dimension formula; 4.4 could repeat it. Carried.

## N04 — 2.3 could name the class group it defines

`Cl_Q` of 2.3 (line 671) is the class group of `U(1)` of level `Q` of IdelicReciprocityCountsAndCyclotomicClassGroups §7.1, written with finite ideles. A clause naming §7.1 (b) would also give the finiteness of `Cl_Q`, which the group ring `ℤ̄_ℓ[Cl_Q]` uses silently. Carried.

## Questions for the author

- The description available to this review stops after its paragraph on SecondMomentsOfPoincareSeries, before "Selmer groups of cohomology classes in five roadmaps". Does that section say, for this folder: that Layer 3 and sections 3.1, 4.3, 4.4, 4.7, 6.1 and 6.2 are retitled under their numbers; that 1.3 gains a statement (e) (the localisation `H¹(E, W_a) → H¹(E_v, W_a)` is onto); that the local term of 1.1 is now `len H¹(E_v, W_a) − len H⁰(E_v, W_a)`, where `main` defines it by the module of restricted cocycles; and that EulerSystemsAndKolyvaginSystems (§§1.2, 1.5) becomes a supplier of this roadmap, which `main` does not cite? The part I could read names that roadmap among the general roadmaps the rewritten sections cite and says nothing else about this folder. I could not read the text after the cut.

## Previous findings

The previous review (of `803f4cc`) had no finding and no small correction. Its four format notes:

- N01 — not repaired: "`W(ℂ_p^♭) ⊗ L`" (line 29); N01 above.
- N02 — not repaired: "and `N(L)` the `Λ[[z]]`-module of the `x ∈ N_A(L)` with" (line 1195; likewise line 1362); N02 above.
- N03 — not repaired: "adapted from the dimension formula of Bloch and Kato (1990)" (line 1488; likewise line 1887); N03 above.
- N04 — not repaired: "`Cl_Q` is the group of finite ideles `u` with `uū = 1`" (line 671), with no mention of §7.1; N04 above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 local term `len H¹ − len H⁰ = len H⁰(E_v, W_a^*)`, `v ∤ ℓ` | Euler characteristic `1` at `v ∤ ℓ`; duality | `#H¹ = #H⁰·#H²`, `#H² = #H⁰(W_a^*)`; difference `len H⁰(W_a^*)` | true |
| 1.1 *In standard terms*: tie of unit slope `u` is transverse | `D_A` trivial on `W_a`, `k ≡ u⁻¹` | `x(φγ^{−k}) = x(φ) − k·x(γ) = (1 − ku)x(φ) = 0`; quotient cyclic of order `ℓ^M`, generated by `γ` | true |
| 1.3 (a) normalised value | cocycle `z′` with `z′(γ_*) = 0` | `z′([g,γ_*]) + ζ_*z′(g) = z′(g)`; so `z′(g) = (1 − ζ_*)⁻¹z′([g,γ_*])` | true |
| 1.3 (e) localisation onto (new) | `F` strict at `v`, `F′` relaxed at `v` | both dual groups `0` (classes vanish at every `u_y`); ratio of orders `= #H¹(E_v, M)`; injection of that order is onto | true |
| 1.5 route (1), place `w ∣ ℓ` | torsion `T_w` of `H¹(E_w, Oⁿ)`; `O = ℤ_ℓ`, trivial rank 1, `L_w` unramified | `len L_w/aL_w = rk·len(O/a) + len T_w[a]`; `len H⁰(W_a) = rk H⁰·len(O/a) + len T_w[a]`; example: `k − k = 0` | true |
| 1.5 route (1), total | `f` complex places, tied and unramified places | `−f·n + Σ_w(rk L_w − rk H⁰) ≤ 0` by the rank condition; tied place: graph of length `len W_a = len H⁰` | true |
| 1.5 route (3) substitutions | `φ ≡ γ_{P₀}h`, tie of slope `0` at `P₀` | `z(γ_{P₀}h) = z(γ_{P₀}) + z(h) = z(h)`; `z(φ^{−c}) = −z(φ^c)` | true |
| 2.1 route: `Z_w` saturated, direct summand | `a·c ∈ Z_w` | `c` cocycle (`Oⁿ` torsion-free), `a[c] ∈ L_w ⇒ [c] ∈ L_w`; reduction mod `ϖ` injective on finite `F` gives a summand | true |
| 2.2 (a) | twisted action on the line | `((1+y)ρ(φ) − 1)(z(γ) − s·z(φ)) = s(1+y)(1 − ρ(φ))z(φ)`, `0` since `ρ(φ) ≡ 1` where `s ≠ 0` | true; matches the formal proof |
| 2.2 (b) through the singular quotient | `W = (O/ℓ^M)ⁿ`, `NP₀ ≡ 1 (ℓ^N)`, `M ≤ N` | `(NP₀ − 1)W = 0`; quotient `≅ W^{Fr=1}`; `len ker ≤ v_O(det)` by elementary divisors | true |
| 2.3 definition | fields of the formal proof's structure | character, `ϑ(g₀) ≠ 1`, exponent list, `Θ_Q ∈ ℤ̄_ℓ[Cl_Q]`, `1(Θ_∅) ≠ 0`, norm relation; `β = v(1(Θ_∅)) + 2r·v(ϑ(g₀) − 1)` | agrees |
| 2.4 (b), (c) | `r ≥ 1`, `β_Y < M ≤ N` | each Euler factor has valuation `v(ϑ(g₀) − 1) ≤ β_Y/2r < M`; source hypotheses `β+1 < M ≤ Nρ`, `2r#J ≤ s₀`, `s₀ρ < 1` | agrees |
| 2.5 last step of the route | `X` cofinitely generated, `len_ℓ X[ℓ^M] < M` | corank `≥ 1` or a summand longer than `O′/ℓ^M` gives `len_ℓ X[ℓ^M] ≥ M` | true |
| 2.5 statement | formal proof | order `s₀`, `r`, large `N`; `2#Q ≤ s₀`; bound only when `v(P(x)) < β + 1`; torsion level `β+1 < M`, `2n·v(ℓ^M)+1 < #k_O` | agrees |
| 2.6 (a), (b) | formal proof | `δ < 1`, `B < δ·Σ 1/(h+1)`; `h₀` depends on `s₀, ρ, β, ε` only; `ζ_j^{ℓ^{h₀}} = 1`, `v(ζ_j − 1) ≤ ρ` | agrees |
| 3.1 cup-orthogonal classes form an `O`-module | `x ↦ ax` | `ȳ ∪_P (ax̄) = ȳ ∪_{P′} x̄` with `P′ = (m, ψ∘(1⊗a), f)`, again a pairing | true |
| 3.1 definitions | formal proof's class, pairing, defect, exponent | admissible along near-`1` ⊔ `F`; jumps in `U`; killing; pairing `(m, ψ, f)` with `p^m c = gψ − ψ` | agrees |
| 3.3 | formal proof | `η, J ≥ 1`, `G+V ≤ η`, `2e(b+5η) ≤ p^{J+1}δ`, `20(J+1+d)η + ⌊log_p 2(b+5η)⌋ ≤ X`; exponent `10³(δ+(J+1)X)` | agrees |
| 3.6 (a) constant | `[Frac O:ℚ_p] = e_O f_O` embeddings | `ℤ_p`-colength `≤ 11f·e_Of_O(…)`, `O`-length `=` that `/f_O` `= 11f(…)·len_O(O/p)` | true |
| 3.7 | formal proof | `p > b + 6(W+η) + r²(N+1)² + 2`; exponent `3r²(N+1)² + 150(η+W+1)`; class `K(s⁻¹, ·)` | agrees |
| 4.1 | formal proof | loss `v_ℓ((2b)!·∏^{h³})` over `(b−30h³, b+30h³]`; `B_ℓ = 10⁶(m/k)(b·v_ℓ(M)+λ)`; `Δ ≤ 4∣u∣ ≤ 8mΔ` | agrees |
| 4.3 worked instance | `O = ℤ_ℓ`, `u(σ) = 1+ℓ`, `a = ℓ` | `𝔐 = ℓℤ_ℓ`; `𝔐 ∩ ℓ^kP = ℓ^kℤ_ℓ ⊆ ℓ²ℤ_ℓ` iff `k ≥ 2`; `β(ℓ)=1` equivariant, class `σ ↦ 1`; `k=1`: `D_1 = ℓP`, `β = 0` | true |
| 4.4 (a) sign of jumps | `ℤ_p(1)`, `ℤ_p`, `ℤ_p(−1)` over `K` | jumps `−1, 0, 1`; ranks `[K:ℚ_p]`, `1 = rk H⁰`, `0` | true |
| 4.4 (b) | torsion of `H¹_f`; rank formula | generators `≤ rk H¹_f + n − rk H⁰ ≤ ([K:ℚ_ℓ]+1)n ≤ 2[K:ℚ_ℓ]n`; source: `2k·rk ≤ y` | true |
| 4.5 | formal proof | seven size conditions with `99`; `y ≥ 10⁵(rk·⌊2λ/Q⌋m + μλ)`; `e ≤ h`, `ef =` index | agrees |
| 4.7 | `d_k` torsion; index to length | `ℓ^{mk}·1 ∈ D_k` so `ℓ^{mk}d_k = 0`; restricted classes `⊥ ℋ̄`; index divides `[H¹_f(L′):ℋ]`, same residue field gives lengths | true |
| 4.8 (a) | formal proof | `#M ≤ N`, `y^{ℓ^a−1} = 1`, `1 ≤ a ≤ r`; tame type for `(ℓ, r, Nr)` | agrees |
| 5.1 rank condition | main summand weights | pairs `(σ, σ̄)`: `f_D` pairs, at most `r′ = n` negative jumps each: `≤ f_D·n` | true |
| 5.3 (a) | `I = {z}` or `{0,1}` | `r = 1` or `2`, so `2r·v(ϑ(g₀)−1) ≤ 4v(Nw−1)` | true |
| 5.4 (headline) | formal proof | bound `(4f+3)r·v(n_GL) + 2^{−ℓ}` in (a), (b), (c); powers `1 ≤ j ≤ m` | agrees |
| 4.6 (headline) | jumps of `L^∨(1)` | `−u − 1`; windows opposite; cites 6.2 (d), 6.3 (a), both present | consistent |
| 6.1 (a) | `B = O/a`; `B = Frac(O)/O` | maps obeying the relations on `F` are `P ⊗ B`; locally constant map lands in `X/ℓ^k` | true |
| 6.1 (c) | Bloch–Kato datum, `O′ ⊇ O` | `H¹_f(E_w, O′ⁿ) = H¹_f(E_w, Oⁿ) ⊗ O′`; `ψ = 1` on `D_w`; unramified `=` finite off `S` | true |
| 6.2 (a), (d) | `y = p^{−m} ⊗ ψ`; equivariant `ψ` | `1 ⊗ c_P(g) = gy − y`; integral cup product in torsion-free `ℤ_p` maps to `0` in `ℚ_p` | true |
| 6.3 (c) | `d` eigenvalues, stable under `y ↦ y^q` | orbit `≤ d`: `y^{p^{f_Γ i}−1} = 1`, `i ≤ d`; 4.8 (a) with `N = d`, `r = f_Γd`: `(p, f_Γd, f_Γd²)` | true |
| 1.4 (a), (b) | formal proof | `λ_w(γ_v) = 1` iff `w = v`; inserted prime with slope `t` at `i`, `0` elsewhere, same first prime | agrees |

Downstream use: 5.4 (CongruencesOfTwistedThetaLifts §7.3), 6 clauses: the data → OneSidedPrimeSumBoundsAndAdmissibleData §3.2; main-summand type → CongruencesOfTwistedThetaLifts §1.3; `m`-fold twist → OneSidedPrimeSumBoundsAndAdmissibleData §3.4; character for `Q` → Conventions; relaxed Bloch–Kato Selmer group → 6.1 with SelmerIwasawaCohomology §§2.9, 4.9; ratio of a pair → DeterminantsOfThetaLiftChains §1.1.

Downstream use: 4.6 with 4.7 (CongruencesOfTwistedThetaLifts §§6.2, 6.4), 5 clauses: class `𝒞(F, K, U)` → 3.1; main summand weights and `B_ℓ` → 4.1; dual defect → 3.1; Ribet classes → CongruencesOfTwistedThetaLifts §3.1 (2); Bloch–Kato condition modulo `ℓ^m` → 4.1 with CrystallineRepresentationsAndKisinModules §4.1 (d).

- Record against `main`: 6 layers at the merge base, 0 removed; every lettered statement of the merge base is at this head under its letter, and 1.3 (e) is added; 7 headings retitled under their numbers (Layer 3, 3.1, 4.3, 4.4, 4.7, 6.1, 6.2).
- Source locators checked against the text: 13 files of [ShortProof] at the cited commit for 1.1, 1.4, 2.2–2.6, 3.1, 3.3, 3.7, 4.1, 4.5, 4.8 and 5.4, and `CEGS2022` §3.1 (`CEGS2022` line 813). 6.1 and 6.3 carry no source locator; their supplier sections were opened instead.
- Cross-roadmap citations resolved at this head or on `main`: CrystallineRepresentationsAndKisinModules §§3.1, 4.1 (a)–(f), 4.2 (a) and the headings of §§1.3, 2.3, 2.4, 3.4–3.7, 4.3, 5.6–5.9; GaloisRepresentationsOfUnitaryEigenforms §§5.3, 9.2, 9.3, 10.7 (a)–(e); IdelicReciprocityCountsAndCyclotomicClassGroups §§1.3, 1.4 (c), 3.1 (1), 3.2 (b), 4.5 (i)–(iii), (d), 5.1, 5.2 (a′), (c), 11.1 (e); CongruencesOfTwistedThetaLifts §§3.1 (2), 8.5; SelmerIwasawaCohomology §§2.1, 2.3, 2.5, 2.6, 2.9, 2.13, 2.15, 4.9; ArithmeticGaloisDuality §§R02.1.2, R02.1.3, R02.4.2, R02.4.4, R02.5.1, D7.3; EulerSystemsAndKolyvaginSystems §§1.2, 1.5; ProfiniteCohomology §§2.1, 5.4, 9.6; ClassFieldTheory §5.1; PadicHodgeRegulators §§1.1, 1.6; PadicHodgeTheory §§3.3, 5.3; ArithmeticGaloisRepresentations §§2.3, 5.1. All present with the titles and clauses quoted.
- Library declarations opened at the pin: `TauCeti.hasDirichletDensity_compl_higherDegreePrimes` (`TauCeti/NumberTheory/ArithmeticDirichletSeries/DirichletDensity/Negligible.lean`); no crystalline period ring and no Selmer structure on the Galois cohomology of a number field is declared in the pinned Mathlib or Tau Ceti, as the docstring of `Suggested.lean` says.
- Dependency check: `depcheck: 45 roadmaps, 197 edges, 0 problem(s)`; no UPWARD, no CYCLE. CongruencesOfTwistedThetaLifts §3.1 needs nothing and its §8.5 needs only its 3.1, so the new citations in 4.1 and 4.3 close no cycle of sections.
- Elaboration of `Suggested.lean` with `lake env lean`: no output, exit 0. The file declares nothing (both headlines are named in its docstring as not statable, with the missing carriers), so there is no `#check` comparison and no one-tactic probe.
- The automatic checks passed on this head; the pull request changes nothing outside the family's folders and index.
- Overlap check: read CongruencesOfTwistedThetaLifts, CrystallineRepresentationsAndKisinModules, IdelicReciprocityCountsAndCyclotomicClassGroups, and the scope paragraph on SelmerLengthBoundsAndLocalLifting; classes of lattices, pairings, the dual defect and the cup exponent are stated both here (3.1) and in IdelicReciprocityCountsAndCyclotomicClassGroups §5.1, as on `main` (C01); `N(L)` is owned by CrystallineRepresentationsAndKisinModules §5.6 and cited here; Ribet classes by CongruencesOfTwistedThetaLifts §3.1 (2), cited here; nothing else shared.

Source independence: changed passages only: 14 passages compared with 2 sources ([ShortProof], 13 files; `CEGS2022` §3.1), none shared ([ShortProof] is Lean code, read through a fetcher that returns statements in paraphrase, so the comparison is clause by clause and not verbatim); largest share [ShortProof], 67 locators of about 75; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1, 2 and 5 bound relaxed Bloch–Kato Selmer groups (Bloch–Kato 1990) of anticyclotomic twists by a descent with auxiliary primes, near Bertolini–Darmon (1994) and Mazur–Rubin (2005); Layers 3 and 4 bound a defect of local Tate duality through Breuil–Kisin modules, near Caraiani–Emerton–Gee–Savitt (2022). Rests on the README's Origin lines and references.

## Not verifiable

- The description after the point where the copy given to this review is cut: not read.
- Mazur–Rubin (2005), cited in 2.1: recorded as uncertified, cited by its locator alone.
- Bloch–Kato (1990), Bertolini–Darmon (1994), Gras–Munnier (1998), Nekovář (2006): cited in Origin lines the change leaves as they were; not opened.
- [ShortProof]: read at the cited commit in its author's public repository, through a fetcher that paraphrases; statements were compared clause by clause, not word by word.

## Source issues

- none

## For the human reviewers

- Decision applied (cocycles replaced by classes): Layer 3 and 3.1, 4.3, 4.4, 4.7, 6.1, 6.2 are retitled under their numbers and restated on classes; cocycles remain only in method lines, proof routes and Layer 6. The decision on the prime 2 names nothing in this folder (`E` is CM; no Selmer complex is used).
- Ownership: the definitions of 3.1 (pairings, dual defect, cup exponent) are stated in IdelicReciprocityCountsAndCyclotomicClassGroups §5.1 as well, on `main` and at this head (C01); which roadmap owns them is not said in either.
- Scope: most locators of `README.md` point into [ShortProof], an unrefereed Lean repository at a pinned commit; most Origin lines read "particular to this proof".
