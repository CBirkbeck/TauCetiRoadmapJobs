# Review of CrystallineRepresentationsAndKisinModules (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 1528 changed lines since `c5393aa`. The one finding of the previous review is repaired: Layer 7 is back with its six sections and all 29 lettered statements under their numbers, each compared with the README on `main` and with the section of Layers 1–6 that now proves it. The changed passages were read in full and their central statements recomputed against the supplier sections on `main` (the fundamental sequence for `B_max`, the `B_max` criterion, the Weil–Deligne comparison, the Bloch–Kato rank formula, `N(L)` by Kisin's functor with its uniqueness, the new route of 5.7 (a)); no false statement was found. Accepted, with one small correction and one format note, neither blocking; the draft status and three statements that the formal proof does not contain are left to the human reviewers.

## C01 — The description's table of newly cited general roadmaps omits section 2.1

The row for this roadmap lists "3.4, 5.6: FiniteFlatGroupsAndIntegralPadicHodgeTheory". At the head, 2.1 also cites that roadmap for the first time: on `main` its dependency line reads "1.1, 1.3", and at the head a chart is defined as a Kummer frame of §R07.4.1 and the line adds "FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.1". Since every section of Layers 2 and 5 that uses charts now rests on that supplier section through 2.1, a reader of the table should see it: "2.1, 3.4, 5.6: FiniteFlatGroupsAndIntegralPadicHodgeTheory". (The same row lists 1.6 and 3.1 under PadicPeriodRings, which both already cited it on `main`; there the new thing is the sections §§1.3, 1.4 and §4.1.)

## N01 — The list "Results taken from other roadmaps" marks the uses in Layer 7 for two suppliers only

It now says "(used in 7.1)" for PadicHodgeTheory §0.3 and "(used in 7.3)" for §R07.P7.2, but the entries for PadicPeriodRings §4.3 (7.1, 7.2), NoncommutativeAndEquivariantIwasawa §F.6 (7.4), SelmerIwasawaCohomology §4.9 and PadicHodgeRegulators §§1.1, 1.5 (7.5), FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.1 (7.6) and ArithmeticGaloisRepresentations §1.5 (7.3) do not name the sections of Layer 7 whose dependency lines list them. Either add them or drop the two.

## Previous findings

- R01 (the head removed Layer 7 and its sections 7.1–7.6) — repaired. The head has `## Layer 7: Comparison with the standard theory` with 7.1–7.6 under the titles of `main` and 29 lettered statements (7, 7, 4, 5, 3, 3), as on `main`. Compared one by one with `main`: 16 are word for word the same; 13 differ in wording only (imperatives such as "Prove a theorem, rather than…" and "retain" turned into statements, "imported crystalline predicate" into "crystalline predicate", "continuous" made explicit in 7.2 (d), (e) and 7.3 (c), proof steps of 7.2 (f), (g) moved to the routes of 3.1 (a), (b)); no hypothesis or conclusion is lost. The citations of PadicPeriodRings on `main` ("§§7.1(f), 7.2(a)", "§7.2") resolve at the head.
- C01 (the description counted 33 statements) — repaired: it says 29, with the count per section.
- C02 (untouched text: the pointer to WachLatticesOverTheCyclotomicTower in the Hodge–Tate convention) — withdrawn: that roadmap is on `main`, in the family RiemannHypothesisForDirichletLFunctions, and its Conventions state "`ℚ_p(1)` has weight `−1`".
- N01 (three dependency lines) — repaired: 3.1 lists ArithmeticGaloisRepresentations §1.5; 3.4 (h) no longer cites §R07.P7.2 (the label is named in the route of 7.3, whose line lists it); 5.6 cites §R07.4.15 in its text.
- N02 (two citations without sections in 1.5) — repaired: "PadicHodgeTheory §0.3" and "PadicPeriodRings §4.3".

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| Layer 7 as a record | README on `main` against head, 29 statements | head: 7.1 (a)–(g), 7.2 (a)–(g), 7.3 (a)–(d), 7.4 (a)–(e), 7.5 (a)–(c), 7.6 (a)–(c) | `main`: the same 29; 16 identical, 13 reworded, none weakened | kept |
| Layer 7 against the proving sections | 22 pairs, e.g. 7.2 (a)–(e) ↔ 3.5 (c)–(g), 7.5 (c) ↔ 4.2 (d) | 7 pairs word for word; 15 differ in cross-references and imperative wording | same hypotheses and conclusions in each pair; 7.1 (a), (e) are bullets of 1.3 | agree |
| 7.1 (g) / 1.5 In standard terms | `a = 0`; `a ≠ 0` | `B_max^{φ=1} ∩ B_dR⁺ = ℚ_p` and `B_max^{φ=1} → B_dR/B_dR⁺` onto | exactness of `0 → ℚ_p → B_cris^{φ=1} → B_dR/B_dR⁺ → 0` at its two last terms, using `B_max^{φ=1} = ι(B_cris^{φ=1})` | equivalent |
| 1.5 (c), route | `a ∈ B_max`, `β ∈ B_dR` | companion target `(−φ(a), β + a)`, `φ(a) ∈ B_cris`; `y = y' − a` | `φ(y) − y = φ(y') − y' − φ(a) + a = a`; `y − β = y' − β − a ∈ B_dR⁺` | true |
| 1.4 (g), `B_max^{G_K} = K_0` | any `K` | contains `K_0`; `φ` injective and `σ`-semilinear into `K_0` | a `K_0`-space injecting semilinearly into `K_0` has dimension `≤ 1` | true |
| 1.6 (a) against [ShortProof] | `u ≠ v`, relation near `1` | `x = 0` for every open subgroup | `tate_eq_zero_of_cyclotomicGp_twist`: relation for `g` near `1`, `u ≠ v`, gives `x = 0` | agrees |
| 2.1, "fixes the chart" and 7.6 (c) | `g` fixing `Λ` and `θ(z) = π` | fixes `K_0(π) = K`; does not ask `g(z) = z` | `G_K` (not the group of the Kummer tower); `[ε]^l`-translates by Eisenstein transitivity | consistent |
| 3.4 (h), sign | `ℚ_p(1)` | jump `−1`; `gr^{−1} D_dR` spanned by `t^{−1} ⊗ e`, dimension `1` | weight `+1` = `−u`; `W_γ{−1} = (ℂ_p(1)(−1))^{G_L} = L` | agrees |
| 3.5 (c), (d) | `V` crystalline; `V` with `D_max` spanning | `dim D_max ≤ dim D_cris ≤ dim V` through `φ ⊗ 1`; spanning gives `≥ dim V` | Caruso2019 Theorem 4.3.6 for `μ = 1` and the bijection `D_μ → D_max` after it | true |
| 3.5 (g), continuity | `g → 1` | `M_e(ρ'(g)) = P·diag(χ(g)^{−k_i})·g(P)^{−1}` | `g(P) → P`, `χ(g) → 1`: limit `1` | true |
| 3.7 (g) and 7.4 (d), last clause | `ψ_1 ⊕ ψ_1 ⊕ ψ_2`, `ψ_1 ⊕ ψ_2 ⊕ ψ_2`, `α(s) = −f_K` | `s(b) = ψ(s)^{−1}b`, `φ^{f_K}(b) = ψ(s)b`: `r_D(s) = ψ_i(s)` on each line | both killed exactly by multiples of `(X − ψ_1(s))(X − ψ_2(s))`; multiplicities `(2,1)`, `(1,2)` not conjugate | true |
| 3.7 (c), twist | `σ = χ^{−d}ρ`; `ℚ_p(1)` | `β(σ) = p^{md}β(ρ)` | on `t^{−1} ⊗ e`: `φ^m` gives `p^{−m}`; for `ℚ_p(−d)`: `p^{md}` | agrees |
| 4.1 (e), (f) / 7.5 (a), (b) | `ℤ_p`; `ℤ_p(1)` | `rk T − h⁰ + h¹_f`: `1 − 1 + 1 = 1`; `1 − 0 + [K : ℚ_p]` | homomorphisms trivial on inertia: rank `1`; `B¹` of rank `1` plus `H¹_f` of dimension `[K : ℚ_p]` | true |
| 4.2 (a), (d) / 7.5 (c) | `ℤ_p`, `ℤ_p(1)`, `ℤ_p(−1)`, `n = [K : ℚ_p]` | `rk T + n·#{u < 0}`: `1`, `1 + n`, `1` | PadicHodgeRegulators §1.5: `rk T − h⁰ + n·dim D_dR/Fil⁰ + h⁰`: `1`, `1 + n`, `1` | agrees |
| 4.2 (c), `a = 0` | `y = y_1/f`, `σ(y_1) − y_1 = x` | `σ^f(y_1) − y_1 = f·x`, so the value at the Frobenius of `K` is `x` | `dim H¹_f(K, ℚ_p) = 1`: the unramified line; `c` vanishes on inertia | true |
| 5.6 (a) | `ℤ_p(1)` | `N(L) = φ^{−1}(μ^{−1})S e = τ^{−1}S e`, as `φ(τ) = μ` | `M(L)`: forms `e ↦ c·t`; `φ^{n+1}(τ^{−1})·t ∈ B_dR⁺`, `τ^{−2}` fails: `τ^{−1}A_inf e` | agrees |
| 5.7 (a), route | `α(x, y) = (x, y + h(x))` on `L ⊕ L'` | `α` preserves `N(L ⊕ L') = N(L) ⊕ N(L')` by uniqueness | `α(n, 0) = (n, h(n))`: `h(n) ∈ N(L')` | true |
| 5.7 (e) | `ℤ_p(1)`, `u = −1` | forms `e ↦ c·t` lie in `Fil^1 = Fil^{−u}` | `D_dR(ℚ_p(−1)) = K'·t ⊗ e^∨`, `gr^1` of dimension `1 = jump(L, −1)` | agrees |
| 5.8, In standard terms | `ℤ_p`, `ℤ_p(1)` | `φ(τ^{−1}e) = μ^{−1}e = ξ^{−1}τ^{−1}e`; for `ℤ_p`, `φ(M) = M` | isomorphism after inverting `ξ`, not `φ(ξ)`; `φ(M(L)) = μ^{−1}A_inf e` | true |

- Record: 29 statements of Layer 7 compared with `main` one by one; in Layers 1–6 no section is removed or renumbered (the heading lists differ in 10 titles only) and no dependency line of Layers 1–6 names a section 7.x.
- Source locators: Caruso2019 Theorem 4.3.6 and the paragraph after it (lines 2663–2698, printed pages 54–55) support the Origin of 3.5 and 7.2; all 361 declaration pointers into [ShortProof] (24 files, commit `72fead1`) resolve to a declaration of that name in the named file; `tate_eq_zero_of_cyclotomicGp_twist` read against 1.6 (a).
- Cross-roadmap citations resolved on `main`: PadicPeriodRings §§1.1–1.5, 3, 4.1–4.3; NoncommutativeAndEquivariantIwasawa §F.6 (companion sequence with last map `((1−φ)x, x−y)`; `r(w) = w_D∘φ^{−f_K deg_K(w)}`); PadicHodgeTheory §§0.1, 0.3, 3.1–3.3, 5.3, 5.4; PadicHodgeRegulators §§1.1, 1.5 (the dimension formula for de Rham `V`); SelmerIwasawaCohomology §4.9; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.2, R07.4.5, R07.4.12, R07.4.15, R07.4.16 (identification through `ι₁ = φ∘ι₀`), R07.P7.1, R07.P7.2; AInfCohomology §AI.2.2; ArithmeticGaloisRepresentations §1.5; ProfiniteCohomology §§6.2, 7.2; PrismaticCohomologyPartIII §7.21. The 129 citations of this roadmap's sections in the other roadmaps of the family and the family index all name a section or letter the head has.
- Direction check: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`. The automatic checks all passed. Outside the folder the pull request changes only the roadmaps of the family and the family index.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message; one `import Mathlib`, no `set_option`, no declaration, so no signature comparison and no one-tactic probe apply. Headlines (1.6 (a), 1.5 (c), 2.4 (b), 4.2 (a), 5.4, 5.5, 5.8, 6.2 (c), 6.4, and the identifications 3.5 (d), 3.7 (h), 4.1 (e)): none statable at the pins, each named in the docstring with what it lacks; the docstring's section numbers agree with the head.
- Downstream use: the first statement of 5.8 as SelmerBoundsForAnticyclotomicTwists cites it, 4 clauses: Kummer chart and `Γ'` → 2.1, 2.4; jump lattice, forms, `M(L)^𝒦` → 5.6; the Breuil–Kisin module of `L` restricted to `Γ'` and `N(L)` → 5.6 with §§R07.4.1, R07.4.2, R07.4.5, R07.4.12, R07.4.15, R07.4.16; properties (a)–(i) → 5.8.
- Description against the head: the counts 29 = 22 + 2 + 5 and the lists of letters agree with the head; the ten retitled headings are the ten the heading lists show; the family's umbrella excludes layers titled "Comparison with the standard theory".

Overlap check: read SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory (`main`), WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, CongruenceModulesOfThetaLifts; the period rings and the crystalline predicate are owned by PadicPeriodRings, `D_pst` and Fontaine's recipe by NoncommutativeAndEquivariantIwasawa, the Bloch–Kato conditions by SelmerIwasawaCohomology and PadicHodgeRegulators, Kummer frames and Kisin's functor by FiniteFlatGroupsAndIntegralPadicHodgeTheory, Wach lattices by PhiGammaModulesAndIwasawaCohomology, all cited and listed under "Not owned here"; `B_max`-admissibility, `Z_f(T)`, charts with `S_B` and the description of `N(L)` by forms are owned here; nothing owned twice.

Source independence: changed passages only: 838 changed lines scanned against the 24 cited files of [ShortProof] for shared runs of ten words, and 3 passages (3.5 (c), (d) with their route, 7.2 Origin) compared with Caruso2019 §4.3; 2 sources, none shared beyond titles of cited works and one standard statement of 13 words (a potentially crystalline representation is crystalline exactly when inertia acts trivially on `D_pst`; [ShortProof] `Lib/PadicHodge/Crystalline/Regularity.lean`, a docstring); largest share [ShortProof], 46 pointer blocks; the diff adds, removes and reorders no layer against `main`, so the arrangement was not compared.

Research link: 5.6–5.8 identify the route's module with the Breuil–Kisin module of a crystalline lattice (Kisin 2006) and its Frobenius twist with the Breuil–Kisin–Fargues module (Bhatt–Morrow–Scholze 2018); Layers 3, 4 and 7 tie the rest to Fontaine's crystalline representations, his Weil–Deligne recipe and the Bloch–Kato condition (Bloch–Kato 1990; Caruso 2019). Rests on the README's Origin lines and References.

## Not verifiable

- 1.3, "the kernel of `θ` on `B_cris⁺` is not `ξB_cris⁺`": no cached text states it at a locator (Caruso2019 Proposition 3.3.1 gives the principal kernel for `B_max⁺` only).
- Kisin 2006 and 2008, Bhatt–Morrow–Scholze 2018, Bloch–Kato 1990, Colmez 1998 and Fontaine 1994 at their locators: read only through the supplier sections that this roadmap cites for the statements.
- The description's counts of umbrella items and roadmaps (3,008, 3,233, 3,022), its "67 places" and its account of the independent readings: not reproducible from the files reviewed.

## Source issues

- none

## For the human reviewers

- The description says "It stays a draft" and announces the same step for the comparison layers of 22 other roadmaps of the family "once the reviewers have looked at that model".
- 24 statements now stand twice, in Layer 7 and in the section of Layers 1–6 that proves them (README, Layer 7, each *Proof route*); the record rule asks for this, the description's layering puts the proofs in the earlier sections.
- 5.6 (a), the route of 5.7 (a) and the first statement of 5.8 are not in the formal proof (README, 5.8, Method of the formal proof); they rest on the README's proof routes, recomputed in this review.
- Licence: [ShortProof] is a public repository whose host the sources service places in no licence class; it was read from the operator's local clone at the cited commit, whose `LICENSE` file is Apache 2.0.
