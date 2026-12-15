# Review of LocalAnabelianGeometryPartII (pull request #2867 at 00352bb)

**Verdict:** accepted

**Summary.** Accepted: no finding. The two findings and four small corrections of the review of `7f99720` are all repaired, and a full second pass over the statements, the supplier citations and the sampled locators found nothing false. There are two small corrections (a copied definition that the Tau Ceti pinned on main now declares, and one stale clause of the description) and two format notes, none blocking. [Abrashkin 2000] and [Deligne 1984] still could not be read legally, so Layers 8–11 and the statements of Layer 7 taken from them were checked for internal consistency only; that is left to the human reviewers.

## C01 — `Suggested.lean` copies a definition that the Tau Ceti pinned on main now declares

The branch pins Tau Ceti `2fd255d`, where no absolute upper filtration exists, so the copy `localAbsoluteUpperRamificationGroup` (and the sentence of the conventions, line 99, "It is ClassFieldTheory's `localAbsoluteUpperRamificationGroup`, of which `Suggested.lean` keeps a copy") is right at this head. Main now pins Tau Ceti `f98bd9c`, which declares `TauCeti.localAbsoluteUpperRamificationGroup` in `TauCeti/NumberTheory/LocalField/Herbrand/AbsoluteFiltration.lean`, with the same body (the infimum over finite Galois intermediate fields of the preimages of the finite upper groups), and `TauCeti.GroupFiltration` with `IsFiltered` in `TauCeti/Topology/Algebra/Group/Filtration/`. Once main is merged into the branch the copy is a second definition of a library object, and a reader of the two headline theorems cannot tell that they are about the library's filtration.

When main is merged: delete the copy, import `TauCeti.NumberTheory.LocalField.Herbrand.AbsoluteFiltration`, state the two theorems with the library's declaration, and change the sentence of the conventions and the first bullet of the module docstring to name it.

## C02 — The description's clause on the filtration statement of Layer 10 gives the earlier list of inputs

The description says the filtration statement for `0 < f ≤ e` is "derived from 1.5.1, 1.5.4, 2.8 and the proof of 3.5". At this head 10.4 (line 1103) cites it as "from 1.5.4, 2.1.1 (iii), 2.8 and the proof of 3.5", with 1.5.1 entering only through 2.1.1 (iii). Text that would be right: "derived from 1.5.4, 2.1.1 (iii), 2.8 and the proof of 3.5".

## N01 — In Prop. 5.3 of 3.3 (line 532) the symbols `n₁₂`, `n₂₁` are used and not defined; they are the residues of `n₁ − n₂` and `n₂ − n₁` in `[0, N₀)` (condition (2) of adm2 in §5.2 of the source). One clause would do.

## N02 — The conventions (line 125) cite "[Abrashkin 2010, §1.4, p. 8]" for `t` and `E(β_r, t^a)^{1/a}`; that sentence is at the foot of p. 7 and only the statement for the `D_{an}` is on p. 8. 1.3 already writes "pp. 7–8".

## Earlier findings (review of 7f99720)

- R01, range of `m` in Props. 5.6 and 3.3 and `r* < v₀` in the criterion: repaired. 3.3 now reads "whenever `0 ≤ m < N₀` and `b/p^m < a`"; 4.2 reads "`a, b < v_s`, `0 ≤ m < N_s` and `b/p^m < a`", with a source-correction note; 2.4 reads "if `r* < v₀`, then `ℬ^{(v₀)}` is the smallest ideal …".
- R02, `b_K`: repaired. 11.2 reads "`b_K = φ_{K_M/K}(w_K) = e_K(M + 1)`", with the source correction and a Check (`18 < 21`).
- C01, Prop. 5.7: repaired ("`α_{b, b+r, 0}(f) = α_{b+δ(p), b+r+δ(p), 0}(f)`").
- C02, `ℳ_{K∞}`: repaired. Special admissibility is now defined on the generators `D^∞_{a0}`, and the matrix, having finite columns, acts on formal sums.
- C03, description of the Corollary: repaired. C04, Lazard's locator: repaired ("Ch. II, (3.1.3)–(3.1.4), for finite `I`").
- N01–N03: addressed (0.3 says the associativity is a check; pp. 26–28; "in `K`").

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 0.1 profinite Magnus algebra | Abrashkin2010 line 173 (§1.2, p. 4); finite level against GeometricTopology §4.12.1 | source `lim_{C,M}` with `D_{an} ↦ 0`; `R⟨X_S⟩/𝒥ⁿ` has words of length `≤ n − 1`, the truncation at `d = n − 1` | sound |
| 1.3 decomposition, reciprocity | `x ∈ tW(k)[[t]]`; `c t^{−ap^n}`; `p = 3`, `k = 𝔽₉` | `(σ − 1)(−Σσ^m x) = x`; `σ(σ⁻¹c·t^{−ap^{n−1}})`; Teichmüller traces `0, ±2, ±√−2`; Abrashkin2010 line 284 (p. 7) | sound |
| 1.6 Magnus embedding | `k = 𝔽_p`, `σf₀ = f₀ + 1`; Abrashkin2010 line 244 (Prop. 1.2, p. 6) | `τ₀⁻¹f₀ = f₀ − 1`, so `ψ(τ₀) ≡ 1 − D₀`; source has `1 + D₀` for `(τf)f⁻¹` | sound |
| 2.1 `F_γ` | `γ = 1`; `2` (`p` odd, `p = 2`); `1 + 1/p`; Abrashkin2010 lines 1039–1052 (p. 26) | `D_{10}`; `2D_{20} − D_{10}²`, `2D_{11} − D_{10}²`; `−[D_{10}, D_{1,−1}]`; `n₂ = v_p(γ)` | sound |
| 2.2 abelian level | length-`M` class with coefficients `c_a`; `v ∈ (0, 1]` | `a p^{M−1−v(c_a)} < v ⟺ v(c_a) ≥ M − s(a, v)`; all `s(a, v) = 0` and `D₀` drops | sound |
| 2.3 finite levels | `v₀ = 1`, `γ = 2`; Props. 4.1, 4.3 at Abrashkin2010 lines 1029, 1066 (p. 26) | `F̃₂(1) = 2D_{20}`; the printed 4.3 a) defines no ideal | sound |
| 2.5 Theorem B | `v ≤ 1`; `inf S`; Abrashkin2010 lines 1073–1105 (p. 27) | `𝒜(v)` is the ideal of all `D_{an}`, the inertia ideal; source applies B′ at `inf S` | sound |
| 3.3 Prop. 5.3 | `v ∈ ℕ`, `n₁ = n₂ = 0` | `d(v) = 1`, `v/p^{N₀} ≤ 1` for `v < p^{N₀}`; `n₁₂` defined only in the source | N01 |
| 4.1–4.2 formal sums, Prop. 3.3 | `Σ_{n ≥ 0} D^∞_{1n}`; identity system at `m = N_s`; column `(b, n′)` | no image at level `s`; printed `m ≥ 0` would kill `α_{aa0} = 1`; finitely many `(a, m)` with `ap^m ≤ b` | sound |
| 5.0 subfields | `N ⊆ G_L`; `L` finite | `G_E(v)N ∩ G_L = (G_E(v) ∩ G_L)N`; open in a pro-`p` group, hence subnormal | sound |
| 5.2 open subgroups | FilteredLocalGaloisGroups 1.5, 2.2 | `G_L(w) = G_K(φ_{L/K}(w)) ∩ G_L`; `ψ_{H′} = ψ_H` for a filtered `α` | sound |
| 5.3 construction | Abrashkin2010 lines 1753–1890 (§6, pp. 44–47) | `g⁰ = Fr^{n_s*} ∘ g`, `μ = Fr^{−n̄} ∘ η`; `Fr(t_{K′})` printed in `μ_{LL′}`; `N₀p^s ≥ 3` | sound |
| 5.5 uniqueness | kernel of `K^× → K̂^×`; `ν` on `1 + πx` | `π^ℤ × μ_{q−1} × U^{(1)} → ℤ_p × U^{(1)}`; `ν` fixes `π = (1 + π) − 1`, then `x` | sound |
| 6.5 absolute form | `μ′ = ḡ(τ)⁻¹μ_Fτ`; LocalAnabelianGeometry §6.4 | `μ′xμ′⁻¹ = g_F(x)`, `μ′(F) = F′`; §6.4 (2) ⇒ (4) for finite `K/ℚ_p`, every `p` | sound |
| 6.5 Check on `Γ_{ℚ_p}(p)` | `p` odd, basis `x, y` | inertia is the normal closure of `y`; the swap sends it to that of `x ∉ I` | sound |
| 7.3 ideals modulo `C₃` | Abrashkin 1998 §§1.5, 1.6, 2.5, 4, 5.3; `v = 1`; `v = 2 + 1/p`; `F_{a,−N}` | criterion `J′_{qv₀−b*}(X)` with `0 < r* < v₀`; `γΔ`; `−2[Δ_{20}, Δ_{1,−1}]`; extra `−aσⁿ(α₀)[D_{a0}, D₀]` | route sound; [2000] not verifiable |
| 8.3 Remark of §4.1 | none possible | [Abrashkin 2000] unreadable | not verifiable |
| 9.1 categories | `i(K₁) ⊆ K₂`; `K₂/i(K₁)` | `i⁻¹τi` fixes `K₁`; an algebraic extension of local fields is finite, so `RF(i)` is open | sound; source not verifiable |
| 10.2 bounded ramification | `ℚ_p(ζ_{p²})/ℚ_p` | upper breaks `0, 1`, lower `0, p − 1`; `C^f` iff `f > 1` | Check sound; source not verifiable |
| 10.4 compatibilities | bounds on `ψ(e)`; `F = ℚ_p(ζ_p)` | `e ≤ ψ_{E/F}(e) ≤ re`; `𝒪_F/p = 𝒪_F/𝔪^{p−1}` | consistent; source not verifiable |
| 11.1–11.2 | general `M`; `p = 3`, `M = 2`, `e_K = 6` | `ψ(a_K) = v_K`, `φ(w_K) = e_K(M + 1)`; `81, 21, 54, 18`; `r(K_M) = e_{K_M} = w_K` | sound |
| Lean Theorem A | binder `0 ≤ v`; `e` extending `μ` | both `CharP 𝓀[·] p` in scope; `τ′ = eτe⁻¹`, `g(qτ) = q′τ′` | matches 5.4, 6.4 |
| Lean absolute form | section binders; residue characteristics `p ≠ ℓ` | statement mentions no `p`, so no `CharP` binder; nontrivial pro-`p` `G_K(v)` is not pro-`ℓ` | matches 6.5 |
| Lean Witt theorem | `K` finite; `K` separably closed | `ℤ_p`, `cd = 1`; trivial group, `cd = 0`; library has only the case without `μ_p` | sound |
| Lean copy of the filtration | Tau Ceti at `2fd255d` and at `f98bd9c` | absent; `TauCeti.localAbsoluteUpperRamificationGroup` present | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | GeometricTopology §4.12.1 | yes | yes | basis of words, truncation, deletion, universal property |
| 0.2 | Completed/ProfiniteProPGroups Layers 9, 10 | yes | yes | `completedGroupAlgebra`, `freeProCPointed` |
| 1.3, Layer 2 | FunctionFieldArithmetic 3.1, 3.2, 4.3, 4.4 | yes | yes | all ten names in its README; conductor `1 + max i·p^{n−v(c_i)−1}` |
| Layer 4, 5.5, Layers 7, 9 | ClassFieldTheory Layer 7 | yes | yes | `artinMap_congr`, `map_artinMap_unitFiltration_eq_upper` |
| 5.0, 5.2, 6.5, Layer 9 | FilteredLocalGaloisGroups 1.3, 1.4, 1.5, 2.2 | yes | yes | `map_proPKernel_eq`, `exists_isFiltered_restrict` |
| 5.6 | FilteredLocalGaloisGroups 2.4 | yes | yes | composite with `G_K(p)` stated there |
| 6.1 | FieldOfNorms 2.2, 3.3 | yes | yes | absolute form for `u ≥ −1` |
| 6.2, 6.3 | FieldOfNorms 0.6, 4.3, 4.4 | yes | yes | hypothesis on `L/K` only |
| 6.5 | LocalAnabelianGeometry §6.4 | yes | yes | (2) ⇒ (4), no restriction on `p` |
| Layer 10 | RamificationOfCompleteDiscretelyValuedFields §§4a.1–4a.2 | yes | yes | perfect residue field |
| 10.2 | PadicExtensionFamilies 2.1–2.2 | yes | yes | breaks of non-Galois `L/K` |
| Layer 11 | FieldOfNorms 1.4, 2.2, 3.3 | yes | yes | `r(E) = ⌈(p − 1)i(L/E)/p⌉` |
| 11.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.3 | yes | yes | `kummerFieldOfNorms`, general `K` |
| 11.1 | RamificationOfCompleteDiscretelyValuedFields §4a.2 | yes | yes | `ψ_{L/K}` for non-Galois `L/K` |

- Source locators checked against the text: 31 in [Abrashkin 2010] on the journal's open copy (printed pages), 9 in [Abrashkin 1998] (sections and statements; the pages of the English translation could not be read).
- Library declarations opened: 27 names at the branch's Tau Ceti pin `2fd255d` and at main's `f98bd9c`; the four imported modules exist at `2fd255d`; no declaration of Witt's theorem, a Magnus algebra, a field of norms or Deligne's triples at either.
- Cross-roadmap citations resolved on main: 14 rows above, 0 missing.
- Dependency check: `depcheck: 32 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration was not available in this run (`lake exe cache get` exited 1). The Lean declarations are unchanged since `7f99720` (docstrings only), the pins are unchanged, and that head elaborated with three `sorry` warnings and nothing else; the one-tactic probe closed none of the three sorried theorems.
- No change outside the folder; the folder holds the README, `Suggested.lean` and a one-line topic file. No process word, path or pull-request number in either file.
- Headline theorems: Theorem A and its absolute form are stated; Theorems B and B′ of [Abrashkin 2010], Theorem B of [Abrashkin 2000] and Deligne's Theorem 2.8 are named in the module docstring with the missing carriers.

Downstream use: Theorem A (5.4, 6.4), 5 clauses: local fields of residue characteristic `p` → Tau Ceti `IsNonarchimedeanLocalField`, `CharP 𝓀[K] p`; `Γ_E(p)` → Tau Ceti `absoluteGaloisGroupProP`; quotient filtration → FilteredLocalGaloisGroups 1.3, 2.1; filtered for `v ≥ 0` → FilteredLocalGaloisGroups 1.2; conjugation by `μ` with `μ(E) = E′`, unique → 5.4, 6.4, 5.5. Stated in Lean.

Downstream use: the absolute form (6.5), 4 clauses: `G_E` → Mathlib `Field.absoluteGaloisGroup`; upper filtration → FilteredLocalGaloisGroups 2.1; filtered `G` → 1.2; conjugation by `ẽ` → 6.5 in characteristic `p`, LocalAnabelianGeometry §6.4 in characteristic `0`. Stated in Lean.

Downstream use: Theorem B of [Abrashkin 2000] (11.4), 5 clauses: `K/ℚ_p` finite with `ζ_M` → Tau Ceti `FinitePadicExtension`; `a_K`, `v_K`, `f_K ≥ 2 log_p(p²v_K)` → Layer 11 opening; `Γ_K(p)/Γ_K(p)^{(a_K)}` with its filtration → FilteredLocalGaloisGroups 1.3, 2.1; filtered isomorphism for `v ≤ a_K` → 1.2 (the readings `v ≤ a_K` and `0 ≤ v ≤ a_K` agree: the steps below `0` are the whole group or inertia); `κ` → 11.3. Not in Lean, named in the docstring.

Overlap check: read FieldOfNorms, FilteredLocalGaloisGroups, LocalAnabelianGeometry, RamificationOfCompleteDiscretelyValuedFields, PadicExtensionFamilies, SmallRamificationAndAbelianVarietyBaseCasesPartII; the absolute form in characteristic `0` is LocalAnabelianGeometry §6.4's (cited); lifting of isomorphisms and cofinal systems are FieldOfNorms 4.3–4.4's (cited); the finite Magnus levels are GeometricTopology §4.12.1's (cited); the "filtered truncated valuation ring" of SmallRamificationAndAbelianVarietyBaseCasesPartII §1.1 is Fontaine's `𝒪_E/𝔟(E)`, another object than Deligne's triples; LocalAnabelianGeometry leaves the positive-characteristic theorems to no roadmap; nothing else shared. HigherLocalClassFieldTheory (open) was not read: no file of it was available.

Source independence: 14 passages compared with 2 sources (Abrashkin 2010; Abrashkin 1998 in its preprint and Russian original), none shared beyond formulas and forced lists of hypotheses; largest share Abrashkin 2010, 50 of 106 locators; contents compared with Abrashkin 2010: independent (Layer 1 ↔ §1, Layer 2 ↔ §4, Layer 3 ↔ §§2 and 5, Layer 4 ↔ §3, Layer 5 ↔ §6, Layer 6 ↔ §7: not in the source's order, §§2 and 5 merged, and 3.3 needs Theorem B of Layer 2). [Abrashkin 2000] and [Deligne 1984] could not be read.

Research link: the headline targets are Theorem A of Abrashkin (2010) and Theorems A′ and B of Abrashkin (2000), the local analogue of the Grothendieck conjecture, with Deligne's (1984) truncated equivalence as input; they extend Mochizuki (1997). Rests on Abrashkin 2010, printed p. 2, and the README.

## Not verifiable

- [Abrashkin 2000] (sampled targets 8.3 and 9.1, the statements of 7.1, 7.3 and 7.4, all of Layers 8, 9 and 11, the formula for `F_{γ, −N}` and the README's source corrections to it): the publisher refuses access and no open copy was found.
- [Deligne 1984] (sampled targets 10.2 and 10.4, all of Layer 10, A.6.3–A.6.4 in 11.5): no open copy was found.
- [Abrashkin 1998], printed pages 865–900 of the English translation: read in the author's institute preprint and in the Russian original, whose section numbering agrees with the README's; the translation's page numbers were not seen.
- [Koch 1970], Serre's two books, [Berthelot–Messing 1990], [Lazard 1965] (0.2, 1.1, 1.2): not reopened in this round; the statements cited are standard.

Automatic checks set aside as false positives: the scan for TeX syntax flagged the displayed formula for `F_γ` in 2.1, which stands in a fenced block indented under a list item, and two code spans that wrap across a line break (the Check on the sign of `π` in Layer 4 and the Check on `𝒪_F/p` in Layer 10). The targeted build did not start: preparing the package directory failed before any Lean file was read, which says nothing about `Suggested.lean`.

## Source issues

- **Misprint** in Abrashkin2010 at Prop. 3.3, printed p. 18: the source says the coefficients vanish for all `m ≥ 0` with `b/p^m < a`; it should be `0 ≤ m < N_s`, as in the proof of Prop. 3.1; affects a stated result.
- **Gap** in Abrashkin2010 at §3.1 and Prop. 3.2, printed pp. 14–16: the source says `ℳ_{K∞}` is the submodule topologically generated by the `D^∞_{an}` and maps onto the completed differentials; it should be the module of formal sums, since the only candidate preimage of `Σ t^{pⁿ−1}dt` does not converge; affects a stated result.
- **Error** in Abrashkin2010 at Theorem B, Prop. 4.2 and Remark a) of §4.2, printed pp. 26–27: the source says the two filtrations agree modulo `𝒥³` for all `v ≥ 0`, with `F₀ = D₀`; it should be for `v > 0`, since the ideal at `0` is then the whole augmentation ideal; affects a stated result.
- **Gap** in Abrashkin2010 at the deduction of Theorem B from Theorem B′, printed p. 27: the source takes `v₀ = inf S` and applies B′, which needs every `v > v₀` in `S`; it should take the infimum of the `w` with `[w, ∞) ⊆ S`; affects the proof.
- **Misprint** in Abrashkin2010 at Prop. 4.3 a), printed p. 26: the source's sentence defines no ideal; it should be that modulo `𝒥³` the ideal of level `v₀` is the smallest closed `σ`-invariant ideal containing the truncated elements; affects a stated result.
- **Misprint** in Abrashkin2010 at §5.1, printed p. 36: the source sums the products in `ℱ_γ(v)`, `γ = ap^m`, over all `n ≥ 0`; it should be `0 ≤ n < m`, the terms with `n = m` being inside `Δ_{am}`; affects a stated result.
- **Misprint** in Abrashkin2010 before Prop. 6.1, printed p. 45: the source defines `μ_{LL′}` with the Frobenius of `t_{K′}`; it should be that of `t_{L′}`, as in the preceding paragraph; affects nothing.

## For the human reviewers

- **Not tested.** [Abrashkin 2000] (40 of 106 locators; Layers 7–9 and 11) and [Deligne 1984] (8 locators; Layer 10) could not be read legally: their locators, wording and arrangement were not checked.
- **Licence / sources.** The README corrects printed statements of [Abrashkin 2000] (the special basis by the factors `a`, the dependence of `F_{γ, −N}` on `N`, `b_K` in §6.3, a sign on p. 152). The computations are consistent; the printed text was not seen.
- **Scope.** The absolute form in characteristic `p` for `p = 2` (6.5) is the README's own deduction from Theorem A and 5.5; Abrashkin 2010, printed p. 2, says only that Theorem A "implies easily" such a statement.
- **Scope.** The scope section says the proof of Wintenberger's 1980 full faithfulness on `p`-adic Lie extensions "is not in print" and routes Layer 6 through FieldOfNorms 4.3; that claim about the literature was not checked.
- **Arrangement inside layers.** 4.1–4.4 run through Abrashkin 2010 §§3.1–3.7 in order, 8.2 lists Abrashkin 2000 §§4.2–4.12 one by one, and 10.1–10.4 run through Deligne §§1–3.
