# Review of LocalExplicitReciprocity (pull request #5337 at 7659f44)

**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: §LER.1.2 builds its comparison for `V_pG` on the crystalline Dieudonné module, its Hodge sequence and the Cartier dual, and §LER.1.1 on crystalline period algebras, without citing the roadmaps on main that own them. The two findings of the previous review are repaired, and every statement that could be checked against Kato 2004 §§10.1–10.5 and Proposition 10.12 agrees with it. There are four small corrections and two format notes. Kato 1999 could still not be read from a legal place, so the sign and constant of the headline formula remain unverified against it; the humans are told so.

## R01 (P2) — §LER.1.2 uses the crystalline Dieudonné module `D(G)`, its Hodge sequence and the Cartier dual, and §LER.1.1 the crystalline site, with no supplier cited for any of them

The last paragraph of §LER.1.2 (lines 105–114) asks for "the two crystalline Dieudonné maps induced by Tate-module vectors for `G` and its Cartier dual", for `D_dR(V_pG) ≅ K ⊗_(O_K) D(G)` with `D(G)` "the covariant Dieudonné evaluation", and for the Hodge sequence with `coLie(G^D)` and `Lie(G)`. Its needs line (lines 116–117) cites FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.8–R07.1.9 and R07.1.12–R07.1.14 only: the Tate module, the connected–étale sequence, formal Lie groups and the dimension. None of those sections has a Dieudonné crystal, a Hodge filtration or a dual group, so an implementer following the needs line has nothing to evaluate on `O_K` and nothing whose `Fil⁰` could be `coLie(G^D)`. The hypothesis of §LER.2.1 (`Fil⁰D^♯ → Ω̂¹_K ⊗ (D/Fil⁰D)` an isomorphism) and the count `h − 1` rest on this comparison. In the same way §LER.1.1 (lines 27–28) takes `H⁰` of the crystalline site of `Spec(O_(K̄)/p^n)` over a PD base, and its needs line (line 50) cites only p-bases and the perfect-residue period rings.

The owners are on main and earlier in the merge order. AbelianSchemesAndArithmeticModuli §A4.CR.7.2 owns the contravariant crystalline Dieudonné crystal of a Barsotti–Tate group over a base on which `p` is locally nilpotent, its evaluation on PD thickenings, its variance and Cartier duality, and Grothendieck–Messing theory with the Hodge sequence. FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.7 is the Cartier dual of a `p`-divisible group, and §R07.2.20 fixes the covariant convention `M_cov(G) = M(G^D)` (over a perfect field). CrystallineCohomology Layer CR.1 (§§CR.1.1–CR.1.3) owns PD schemes, crystalline sites and the connection attached to a crystal.

The smallest change: add these sections to the two needs lines, and say in one sentence of §LER.1.2 how `D(G)` over `O_K` is obtained from §A4.CR.7.2 (the crystal of `G` over `O_K/p^n` evaluated on the thickenings `O_K/p^n`, passed to the limit, and dualised or applied to `G^D` to make it covariant), since that section assumes `p` locally nilpotent and is contravariant. If something the paragraph needs is not in those sections (for example the connection on the limit over a base with finite p-basis), state it here as part of the target.

## C01 — §LER.2.2 does not say whether its target is the displayed identity or the identity up to a sign

"compute the signed formula for `λ_m^s`. Theorem 4.3.1 prints" (lines 197–198) is followed by the formula with `(−1)^(h−1)`, and the paragraph "Sign in the sources" then leaves the sign to the formalization. A reader cannot tell which statement is the theorem to prove: the identity as displayed, or the identity with an undetermined sign, and in the second case what that sign may depend on (`h` alone, or also `s` and `m`). The two consumers read it differently and consistently: NonordinaryCMSpecialValues §2.5 uses `h = 1` with the plus sign, which the second Check pins, and KatoEulerSystems §3a.1 carries a sign `ε ∈ {1, −1}`. Since §LER.2.1 now fixes every map (cup order, determinant orientation, direction of the comparison), the sign is determined by the text; one sentence would say that the target is the displayed formula with `(−1)^(h−1)` replaced by a sign `ε` depending only on stated data, that `ε = +1` at `h = 1`, and that Theorem 4.3.1 gives `ε = (−1)^(h−1)` in its own conventions.

On the discrepancy itself: Kato 2004, Proposition 10.12 (p. 198) does print `p^(−km)/(k−2)!` with a plus sign, as the paragraph says. Its map is `exp* ∘ Ch_m(k, k−1, j)`, which uses the frame itself (`e_1^(⊗(j−1)) ⊗ e_2^(⊗(k−j−1))`, 10.9) and the trivialisation (10.9.3), not the dual frame and determinant of `λ_m^s`; the two printed signs are for different maps, so they need not contradict each other. "prints different signs for the same calculation" would overstate it; the present wording does not, and the comparison is rightly left to KatoEulerSystems §3a.1.

## C02 — The folder still has no `Suggested.lean`

The README now says what the headline needs ("filtered period rings with connection for imperfect residue fields and the regulator on norm-compatible Milnor symbols", lines 255–257), and the description says the pinned libraries lack them. That is correct at the pins: Tau Ceti has `BDeRhamPlus` only for a perfectoid base (`TauCeti/RingTheory/Perfectoid/BDeRham`), no crystalline period algebra over a base with imperfect residue field, and no `p`-divisible groups. But a reader looking for the acceptance file finds none. A file holding only the module docstring, which names §LER.2.2 and these missing carriers and states nothing, would settle it.

## C03 — Four symbols are used without definition

`N_p` and `O(G)` in §LER.2.2 (lines 194–195): Kato 2004, Proposition 10.12 takes `O(G) = lim_n O(G[p^n])` and `N_p` the norm of the pull-back by multiplication by `p` on `G`; the README says neither. `T^*` in §LER.2.1 (line 157): the `Λ`-dual `Hom_Λ(T, Λ)` is what the dual frame `e^*_{i,n}` needs, and it differs from the `ℤ_p`-dual integrally when `Λ ≠ ℤ_p`. `J_n^[q]` in step 1 of §LER.2.2 (line 214) is the `q`-th divided power of the kernel of the level-`n` period algebra onto `O_(K̄)/p^n`, which §LER.1.1 constructs but does not name. Also "are norm compatible" (line 196) is part of what is to be proved, as it is in Proposition 10.12; "prove that … are norm compatible" would say so.

## C04 — The degree-`h` Galois symbol stated inside §LER.2.1 is a general statement about fields whose relation to KTheoryFiniteLocalFields §3.0a is not said

§LER.2.1 (lines 145–152) constructs `K_h^M(L)/p^n → H^h(L, ℤ/p^n(h))` and asks for the Steinberg relation and compatibility with the Milnor transfer and corestriction. KTheoryFiniteLocalFields §3.0a, on main, owns the norm-residue comparison `ℤ/m(i) ≃ τ≤i Rε_* μ_m^⊗i` with "finite-extension transfer compatibility" and checks that its degree-two map is `{a,b} ↦ κ(a) ∪ κ(b)`. The two are not the same statement (here only the elementary map and its transfer compatibility, there the isomorphism theorem through motivic cohomology), so nothing is duplicated; but a reader of both will ask. One sentence in "Scope and ownership" would do: the symbol map of §LER.2.1 is the elementary cup-product construction, needs none of §3.0a, and agrees with the diagonal map there.

## N01 — The reference for Kato 1999 locates the theorem by a manuscript page

"Theorem 4.3.1 on manuscript p. 23" (line 277) is a page of a manuscript that the reference does not identify, in an article printed on pp. 57–126; a reader with the journal cannot use it. The theorem and section numbers suffice; if they differ between the manuscript and the printed article, say which the README follows.

## N02 — The transfer compatibility of the Galois symbol has no locator

The paragraph on the symbol in §LER.2.1 (lines 145–152) names the route (Bass–Tate residues and Galois residues) but cites no source; the section's source line covers Kato 1999 only. A textbook locator for the compatibility of the Galois symbol with norms would complete it.

## Questions for the author

- Does Kato 1999 define `λ_m^s` with the same cup order, the same orientation `x₁ ∧ ⋯ ∧ x_(h−1) ∧ ỹ` of the determinant and the same direction of dualisation as §LER.2.1, and does step 1's factor `(−1)^q` appear in §§5.1.11–5.1.13 with that sign? I could not read the article.
- Are "§§4.2.5–4.2.7 and 4.4.5" the places where the isomorphism for `j ≥ r + 1` is proved for general `Λ`, or only for `Λ = ℤ_p`? The dimension count supports it for general `Λ` (the components away from the tangent embedding have `Fil¹ = 0` and contribute nothing), but the source could not be opened.

## Verified sound

Previous findings at this head: R01 (comparisons given by equation number only) repaired: §LER.1.2 now states `D = (B_K ⊗ V)^(G_K)`, the de Rham condition, the `H⁰`/`H¹`/vanishing statement with "the cocycle `g ↦ log χ_cyc(g) · x`", the cokernel target of the dual exponential and the comparison for `V_pG`; §LER.2.1 states the determinant comparison with its orientation; a Check pins `exp*(log χ) = 1`. What remains of it is C01. R02 (Milnor groups cited to `K₂` sections) repaired: "K2SymbolsBrauer §§5.4–5.8, 10.5–10.6, 10.24–10.25", `K_h^M(Y_n) = ∏_L K_h^M(L)`, and the symbol stated as a target. C01 (no Lean file) partly: the reason is now in the README and the description, the file is still absent (C02). C02 (itinerary through §5) repaired: three stated steps. C03 (link to a third party's copy) repaired: the link is gone; the numbering note is N01. N01, N02 repaired.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, `Ω̂^i_K` | κ perfect; κ = `F_p(q)` | `dim Ω̂¹ = log_p[κ:κ^p]` = 0; 1 (Kato2004 line 2884, p. 190) | both Checks of LER.1.1 true | none |
| LER.1.1 exact sequence | general `i ≤ j`; e = 0 | terms `Ω̂^q ⊗ Fil^(i−q)B_K/Fil^(j−q)B_K`, as (10.1.1) p. 191; e = 0 gives `B_0 = B_K` | supported | none |
| LER.1.2 `H⁰`, `H¹`, vanishing | V trivial; i = j; i ≤ 0 < j | `D_dR(ℚ_p) = K`, `Fil⁰ = K`, `Fil¹ = 0`: `Filⁱ/Filʲ = K` iff `i ≤ 0 < j`; 0 if i = j | matches (10.4.1)–(10.4.2), p. 192 | none |
| LER.1.2 `H^(e+1)` as cokernel | spectral sequence, rows 0,1, columns 0..e | `E_2^(e,1) = coker(H¹(Ω̂^(e−1)⊗…) → H¹(Ω̂^e⊗…))`; i = 0 gives Kato's `Ω̂^(e−1)⊗D^(1−e) → Ω̂^e⊗D^(−e)` (p. 193) | agrees for all `i ≤ j` | none |
| LER.1.2 e = 0 case | e = 0 | `coker(0 → Fil⁰D) = Fil⁰D`; PadicHodgeRegulators §1.4: `H¹(K,V) → Fil⁰D_dR(V)`, "traditional indexing `exp*_{K,V^*(1)}`" | agree | none |
| LER.1.2 Check (sampled) | κ perfect, V = ℚ_p, y = log χ | `log χ = 1 ∪ log χ`, inverse of the cup gives 1; §1.4: unique x with `[log χ] ∪ x = y` is 1 | true; excludes `−log χ` and rescalings | none |
| LER.1.2 Hodge sequence of `V_pG` | Kato 10.3 | `D⁰ = coLie(G*)`, `D/D⁰ = Lie(G)`, `D⁻¹ = D`, `D¹ = 0` | README's `Fil⁰`, degree −1 match | R01 (supplier) |
| LER.2.1 rank count | h = 1, 2, general | `dim Fil⁰D^♯ = h−1`, `dim Ω̂¹⊗Lie = e`; e = h−1; h = 1: 0 ≅ 0 | consistent; Kato 10.6 has e = 1 at h = 2 | none |
| LER.2.1 determinant comparison | dimensions and weights | `det D^♯ ≅ Ω̂^(h−1) ⊗ Lie^(⊗h)`; dual: `coLie^(⊗h) ≅ Ω̂^(h−1) ⊗ det(D^*)^♯`, both lines | correct | none |
| LER.2.1 filtration of `D_dR(U)^♯` | `Fil¹D(V^*) = (Fil⁰D)^⊥ = coLie` | `Fil^(r+1)D(U)^♯ = coLie^(⊗r) ⊗ det`, `Fil^(r+2) = 0`, `Fil¹ = all` | "lands in `Fil^(r+1)`" true | none |
| LER.2.1 cokernel indices | i = h, cutoff h+j, e = h−1 | target `Ω̂^(h−1) ⊗ Fil¹D(U)/Fil^(j+1)D(U)`, as displayed | match | none |
| LER.2.1 isomorphism for `j ≥ r+1` | h = 1; h = 2, r = k−2; h = 3, r = 1, 2; j = r | h=1: `Fil¹/Fil^(j+1) = coLie^(r+1)`; h=2: dims k−1 minus k−2 = 1; h=3: 3−2, 6−6+1; j = r kills `Fil^(r+1)`: map 0 | bound `j ≥ r+1` is sharp; other embeddings contribute 0 | question |
| LER.2.2 formula | h=1, s=r_c−1; h=2, s=(k−j−1, j−1) | `+p^(−m r_c)/(r_c−1)!`, order r_c; `−p^(−mk)/(k−2)!`, orders k−j, j | h=1 equals NonordinaryCMSpecialValues §2.5; h=2 equals Prop. 10.12 up to sign | C01 |
| LER.2.2 Check 1 | ω ↦ cω | product scales `c^(−(h+r))`, `ω^(⊗(h+r))` by `c^(h+r)` | invariant | none |
| LER.2.2 Check 2 | h = 1, r = 0 | `(−1)^0 = +1`, one factor of order 1 | true to the formula | none |
| Sign in the sources (sampled) | Kato 2004 Prop. 10.12, page image of p. 198 | prints `p^(−km)/(k−2)!` with no minus sign; "special case of [KK3, Thm. 4.3.1]" | the 2004 half verified; the 1999 half not readable | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| LER.1.1 | DerivedDeRhamCohomology §0.23 | yes | yes | p-bases, `dim Ω¹ = log_p[k:k^p]` |
| LER.1.1 | PadicPeriodRings §§3.1–3.3 | yes | yes | `B_dR^+`, topology, `t`, filtration; the crystalline site is not cited: R01 |
| LER.1.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.8–R07.1.9, R07.1.12–R07.1.14 | yes | yes for Tate module, connected–étale sequence, formal Lie group, dimension | Dieudonné module, Hodge sequence, dual: R01 |
| LER.1.2 | PadicHodgeRegulators §1.4 | yes | yes | cup with `log χ`, `dualExp`, indexing |
| LER.2.1 | SelmerIwasawaCohomology §§0.8–0.11 | yes | yes | Kummer classes, limits, cup, corestriction against norm |
| LER.2.1 | K2SymbolsBrauer §§5.4–5.8 | yes | yes | Milnor ring of a field in all degrees |
| LER.2.1 | K2SymbolsBrauer §§10.5–10.6, 10.24–10.25 | yes | yes | Bass–Tate sequence, simple transfer, Kato's norm, base change |
| LER.2.2 | EtaleDualityAndPerverseSheavesPartII §1.3 | yes | yes | Epp's theorem over a perfect-residue base |
| LER.2.2, Downstream consumers | KatoEulerSystems §3a.1 | yes (this pull request) | yes | specialises at `Λ = ℤ_p`, `h = 2`, carries a sign ε |
| Downstream consumers | NonordinaryCMSpecialValues §2.5 | yes (this pull request) | yes | `h = 1`, `s_1 = r − 1`, plus sign |

- Source locators checked against the text: Kato 2004 §§10.1, 10.2, 10.3, 10.4, 10.5, 10.9 and Proposition 10.12 (7 places, pp. 189–198, three from page images); Kato 1999: 0 of 24.
- Library declarations opened: none needed; the pinned Tau Ceti was searched for the carriers (`RingTheory/Perfectoid/BDeRham`, `FieldTheory/MilnorK`, `FieldTheory/Frobenius/PBasis`; no `p`-divisible group).
- Cross-roadmap citations resolved: 10 of 10 exist and state what is used; three owners are not cited (R01).
- Dependency check: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line. All seven suppliers are on main.
- Elaboration: no Lean file in the folder; nothing to elaborate, no `#check` comparison and no one-tactic probe (C02).
- Headline: §LER.2.2 alone; not statable at the pins (carriers above).
- Pull request text: the three paragraphs on this roadmap agree with the head (new roadmap, no Lean statement, the sign left to the formalization); no correction.
- Downstream use: Kato 2004 Proposition 10.12 via §LER.2.2 (from "Downstream consumers" and KatoEulerSystems §3a.1), 8 clauses: K with finite p-basis → Conventions; `G`, `Λ`, `T_pG` → FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.8, R07.1.14; `D_dR`, Fil, ∇ → LER.1.1–1.2; `D_dR(V_pG)` and Hodge sequence → LER.1.2, supplier of `D(G)` uncited (R01); connection isomorphism → LER.2.1 hypothesis; `Y_n`, `K_h^M(Y_n)`, norms → LER.2.1 with K2SymbolsBrauer §§5.4–5.8, 10.24; `λ_m^s` → LER.2.1; right-hand side and sign → LER.2.2, sign open (C01).
- Downstream use: height-one law of NonordinaryCMSpecialValues §2.5, same clauses at `h = 1`, e = 0: all provided; sign pinned by the second Check of LER.2.2.

Overlap check: read ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues, KatoEulerSystems; nothing shared (KatoEulerSystems §3a.1 owns the modular specialisation and the comparison with Proposition 10.12, NonordinaryCMSpecialValues §2.5 the CM specialisation, both citing §LER.2.2; ModularIwasawaMainConjecturesPartII owns elliptic units and states neither the period rings nor the local law). Beyond those three: KTheoryFiniteLocalFields §3.0a owns the norm-residue isomorphism, not the elementary symbol map of §LER.2.1 (C04). Ownership against open pull requests was checked only through the search of their heads for imperfect-residue period rings and Kato's 1999 theorem: none.

Source independence: 7 passages compared with 1 source (Kato 2004 §§10.1–10.5, 10.9, Proposition 10.12), none shared beyond formulas; largest share Kato 1999, 24 of 29 locators; contents compared with Kato 1999: not possible, its text and table of contents could not be read. From the locators alone, Layer LER.1 covers its §2 and Layer LER.2 its §§3–5 (two layers against four sections, §4.4 taken before §4.3), in the order the needs lines LER.1.1 → LER.1.2 → LER.2.1 → LER.2.2 force.

Research link: §LER.2.2 is Theorem 4.3.1 of Kato (1999); Kato (2004), §10, uses its `h = 2` case as Proposition 10.12 to prove the explicit reciprocity law (Theorem 9.5) for the zeta elements of modular forms. Rests on Kato 2004 pp. 189 and 198 as read and on the README's Downstream consumers.

## Not verifiable

- Kato 1999, every locator (§§2.1–2.4, 3.1–3.2, 4.1–4.4, Theorems 4.3.1 and 4.3.4, §§5.1–5.5 and their subsections): the sources service finds no legal copy and the article's journal is not openly archived. This covers the sign `(−1)^(h−1)` and the constant of the headline formula, the hypotheses of §LER.2.1, and the factor `(−1)^q` of step 1.
- That the `h = 1` case has the plus sign was checked against the definitions and against the classical form used in NonordinaryCMSpecialValues §2.5, not against Kato 1999.

Automatic checks set aside as false positives: none. The one check that failed (the folder lacks its Lean file) is real and is C02.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kato 1999 carries 24 of the 29 source locators of `TauCetiRoadmap/LocalExplicitReciprocity/README.md` and could not be read: wording and arrangement were not compared with it, and the headline's sign and constant were not checked against it.
- **Scope.** The main source's journal (Adv. Stud. Contemp. Math. (Pusan)) is not openly archived, and the README's numbering follows an unidentified "paginated manuscript" (line 276); the theorem is restated and used in Kato 2004 (Astérisque 295, §10), which was read.
- **Merge order.** The candidate merge order lists LocalExplicitReciprocity after KatoEulerSystems and NonordinaryCMSpecialValues, which both cite it as a supplier in this pull request; its own suppliers are all earlier.
