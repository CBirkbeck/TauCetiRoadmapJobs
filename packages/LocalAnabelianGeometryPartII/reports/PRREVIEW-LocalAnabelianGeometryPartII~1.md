# Review of LocalAnabelianGeometryPartII (pull request #2867 at 7f99720)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings, all P2. The index `b_K` of 11.2 is defined with the Herbrand function in the wrong direction, so its exact sequence is false as written; the formal-sum module `ℳ_{K∞}` of 4.1 is not a submodule of `ℳ̄_{K ur}`, so "special admissible" in 4.2 is not a well-formed condition; and the absolute form 6.5 in characteristic `0` is the theorem LocalAnabelianGeometry §6.4 already owns, while the Scope says the two roadmaps share no target. There are four small corrections and no format note. The locators into [Abrashkin 2000], [Abrashkin 1998] and [Deligne 1984] could not be read, which is left to the human reviewers.

## R01 (P2) — In 11.2 the index `b_K` is defined by `φ_{K_M/K}(b_K) = w_K`, which is the inverse of the function the exact sequence needs

An implementer who takes the definition literally gets an index larger than `a_K`, and the sequence "induced by (1)" (line 1096–1097) is then not a quotient of (1) and its kernel is not `𝒢_𝒦(p)/𝒢_𝒦(p)^{(w_K)}`.

The roadmap's convention is Serre's (11.1, line 1081: `ι(𝒢_𝒦^{(x)}) = ι(𝒢_𝒦) ∩ G_K(φ_{K̃/K}(x))`; FilteredLocalGaloisGroups 2.2: `G_L(w) = G_K(φ_{L/K}(w)) ∩ G_L`). So the index on `K` matching `w_K` on `K_M` is `b_K = φ_{K_M/K}(w_K)`, that is `ψ_{K_M/K}(b_K) = w_K`, exactly as `ψ_{K_M/K}(a_K) = v_K` in Lemma 1. Computed: the upper breaks of `K_M/K` are `e_K(p/(p−1) + j)`, `0 ≤ j < M`, and `ψ_{K_M/K}` of the last one is `e_Kp^M/(p−1) < w_K`, so `b_K = e_K(p/(p−1) + M − 1) + (w_K − e_Kp^M/(p−1))/p^M = e_K(M + 1) < a_K`. At `K = ℚ_3(ζ_3)`, `M = 1`: `w_K = 6`, `a_K = 5`, and the correct value is `b_K = φ(6) = 3 + (6 − 3)/3 = 4`; the README's equation gives `b_K = ψ(6) = 3 + 3·3 = 12 > a_K`.

Smallest change: in 11.2 write "`b_K = φ_{K_M/K}(w_K) = e_K(M + 1)`". A Check with the values above would pin the direction.

## R02 (P2) — The formal-sum module `ℳ_{K∞}` of 4.1 is not contained in `ℳ̄_{K ur}`, so 4.2's "special admissible: `f_ur(ℳ_{K∞}) ⊆ ℳ_{K'∞}`" does not typecheck

This answers the first open question of the description: the formal-sum reading is the one that makes Prop. 3.2 true, but it cannot be combined with 4.2 as written. `f_ur` is a map on `ℳ̄_{K ur} = lim ℳ̄_{Ks}`, and a formal sum need not define an element there: `Σ_{n ≥ 0} D^∞_{1,n}` would have image `Σ_{n ≥ 0} D^{(s)}_{1, n mod N_s}` at level `s`, where each of the `N_s` generators with first index `1` occurs infinitely often with coefficient `1`, and the span of those generators is a finite-dimensional space over the discrete field `k(p)`. The sentence "on which a compatible system acts through its coefficient matrices" (line 560) does not repair this for a general compatible system: the limit coefficients `α^∞_{a,b,−m}` exist only once the vanishing of Prop. 3.3 is known, so the definition presupposes its own characterization. The other reading, the convergent sums inside `ℳ̄_{K ur}`, makes 4.2 well-formed but makes Prop. 3.2 (1) false: `Σ_{n ≥ 0} t^{p^n − 1}dt` has no preimage, since the only candidate is the divergent sum above.

Smallest change, keeping the formal-sum module: define special admissibility on generators. For example: "admissible, and for every `a`, `f_ur(D^∞_{a0})` is a convergent sum `Σ_{b, m ≥ 0} α_{a,b,−m} D'^∞_{b,−m}` in `ℳ̄_{K' ur}` with `α_{a,b,−m} = 0` for `b/p^m < a`" (the form of the Remark after Prop. 3.3, p. 19). Then say that `f` acts on formal sums by this matrix, which is well defined because for fixed `b` only finitely many `(a, m)` have `a ≤ b/p^m`, and that `π'_{K'∞} ∘ f = f_∞ ∘ π_{K∞}` holds on formal sums. Prop. 3.3 then reads as stated.

## R03 (P2) — The absolute form 6.5 in characteristic `0` is LocalAnabelianGeometry §6.4, which is on main, and the Scope's "shares no target with it" is false

LocalAnabelianGeometry §6.4 (`TauCetiRoadmap/LocalAnabelianGeometry/README.md`, line 832) states, for `K, K'` finite over `ℚ_p`, that a `[0, ∞)`-filtered `α : G_K ≃ₜ* G_{K'}` is conjugation by a ring isomorphism `θ` of the algebraic closures with `θ(K) = K'`, unique (its (2) ⇒ (4)). That is 6.5, 9.2 and `exists_ringEquiv_conj_of_filtered_absoluteGaloisGroup` restricted to characteristic `0`, with the same carriers and the same index set. The README cites only [Abrashkin 2000, 2010] for it, and the Scope (line 1230) says this roadmap "shares no target" with LocalAnabelianGeometry. One theorem then has two owners.

Smallest change: in 6.5 and 9.2 say that for `E` of characteristic `0` the statement is LocalAnabelianGeometry §6.4 and is cited, that the new case is characteristic `p`, and that the gluing from Theorem A is a second route in characteristic `0`; add LocalAnabelianGeometry §6.4 to the supplier contracts; replace "shares no target with it" by what is true (Theorem A for `Γ_E(p)` is not there; the absolute form in characteristic `0` is). The docstring of the Lean statement would say the same in a clause.

## C01 — Prop. 5.7 in 3.3 is displayed with the shift `b − δ(p)`, which is undefined for `b ≤ δ(p)`

Line 531 writes `α_{b, b+r, 0}(f) = α_{b−δ(p), b+r−δ(p), 0}(f)` under the hypothesis `b + r + δ(p) < p^{N₀−2}`, and the next sentence says the statement is the shift by `+δ(p)`. For `b = 1` the displayed right side has a negative index. Write the formula the sentence means: `α_{b, b+r, 0}(f) = α_{b+δ(p), b+r+δ(p), 0}(f)`.

## C02 — "The Remark after it [Abrashkin 2010, p. 26]" in the conventions points the wrong way

In the bullet on `v = 0` (line 150–151), Remark a) stands before Theorem B, on p. 26; Theorem B is on p. 27. "The Remark a) before it (p. 26)" is right; 2.2 already cites it correctly.

## C03 — `classTwoMul` and `classTwoMul_assoc` serve no headline stated in the Lean file

The file's own docstring says the content of 0.3, `F/C₃(F) ≅ G(L₂)`, is not stated, so the definition is used by nothing there, and its associativity closes by `simp`. It is already marked as a check. If it is kept, the README's 0.3 could say that the Lean file carries only this sanity check; otherwise the product can live in 0.3 as prose.

## C04 — The description describes an earlier state in two places

"**The §0 Corollary** is stated for `K, K' ∈ 𝒜_M`, with a source-correction note": 11.5 at the head assumes `K ∈ 𝒜_M` only, concludes `K' ≅ K`, and carries no note marked as a source correction. Right text: "is stated for `K ∈ 𝒜_M` and any `K'` satisfying the hypothesis of Theorem B, with `K' ∈ 𝒜_M` as a consequence".

The Dependencies and Boundaries paragraphs name FilteredLocalGaloisGroups, FieldOfNorms, FunctionFieldArithmetic and LocalAnabelianGeometry by pull-request number as open work. All four are on main; cite them by name and section. After R03 the sentence "No shared target" needs the same correction as the Scope.

## Questions for the author

- Does [Abrashkin 2000, §6.3] itself print `φ_{K_M/K}(b_K) = w_K`? If so it is a source correction to record beside R01. I could not read that paper: the publisher's page refuses automated access and no open copy was found.
- [Abrashkin 2010]'s own bibliography (ref. 3, p. 49) gives the 2000 paper as Int. J. Math. 11 (2000), 3–43; the README gives no. 2, 133–175, and all its page locators (135–174) lie in that range. Which pagination did the copy you read carry? I could not open the journal.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 profinite Magnus algebra | [Abrashkin 2010, §1.2, p. 4] | source: `𝒜_k = lim_{C,M} W_M(k)[[D_{an}, a ≤ C]]`, `D_{an} ↦ 0` for `a > C`; README: `lim_{S,n}` of truncated algebras | agree | none |
| 0.3 class-two law and checks | rank 2 commutator; `x + y` formula; rank 1 `log θ` | `θ([x,y]) = 1 + X₁X₂ − X₂X₁`; `x∘y∘(−½[x,y]) = x + y`; `log(1+X) = X − X²/2 ∉ ℤ_pX` | true | none |
| 1.2 liftings | §1.1, p. 4 | `O_M(L) = W_M(σ^{M−1}L)[t]`, flat, mod `p` is `L`; `O_M(K) = W_M(k)((t))`; `σ − id` onto | agree | none |
| 1.3 trace example | `p = 3`, `k = 𝔽₉` | Teichmüller traces: `2, −2, 0, ±√−2`; none equals `1` | true | none |
| 1.3 Schmid–Witt normalization | `Res(c t^{−a} dlog E(w, t^a))` | `dlog E(w,t^a) = a Σ σⁿ(w) t^{apⁿ} dt/t`; residue `a·cw` | true | none |
| 1.4 Magnus algebra of `K` | §§1.2–1.3, pp. 4–5 | `D_a^{(r)} = Σ σⁿ(β_r)D_{an}`, `D_{0n} = σⁿ(α₀)D₀`, `e = 1 + Σ_{a ∈ ℤ⁰(p)} t^{−a}D_{a0}` | agree | none |
| 1.5 solution of `σf = fe` | Prop. 1.1, pp. 5–6 | induction on `n`, `S_{CM1} = {1}`, finite sets, inverse limit | agree | none |
| 1.6 homomorphism and sign | `ψ(τ) = (τ⁻¹f)f⁻¹` vs `(τf)f⁻¹`; `k = 𝔽_p` | first: `ψ(τ₁τ₂) = ψ(τ₁)ψ(τ₂)`; second: `ψ(τ₂)ψ(τ₁)`; `τ₀⁻¹f₀ = f₀ − 1` gives `1 − D₀` | true | none |
| 2.1–2.5 `F_γ` checks | `F₁`; `F₂` for `p` odd and `p = 2`; `F_{1+1/p}` | `D_{10}`; `2D_{20} − D_{10}²`; `2D_{11} − D_{10}²`; `−[D_{10}, D_{1,−1}]` | true | none |
| 2.2 abelian level | conductor `1 + max a p^{M−v(c_a)−1}` | trivial on `G_K(v)` iff `v(c_a) ≥ M − s(a,v)`; dual: coordinate in `p^{s(a,v)}ℤ_p` | true | none |
| 2.3 finite levels | Props. 4.1, 4.3, p. 26; `γ ≥ 2v₀` | product terms sum `< 2v₀`; bracket terms `< 2v₀`; so `F̃_γ(v₀) = γD_{a_γv_γ}` or `0` | agree | none |
| 3.2 field automorphisms | Props. 2.1–2.7, pp. 9–13; `η(t) = αt` | hypotheses of 2.5, 2.6, 2.7 identical; `η⁻¹(t)^{−a} = α^a t^{−a}`, so `α_{aa0}(η^*) = α^a` | agree | none |
| 3.3 ramification ideals | Props. 5.1–5.9, pp. 36–41; `ℱ_γ(v)` at `γ = ap^m` | `F_{ap^m} = p^mσ^mF_a − Σ_{n<m}`, so `n = m` terms are in `Δ_{am}`; bounds of 5.4, 5.6, 5.9 identical | agree; 5.7 display | C01 |
| 4.1 modules, 4.2 | §§3.1–3.3, pp. 14–17; `Σ_{n≥0} D^∞_{1,n}` | formal sum: no image at level `s`; convergent sums: `Σ t^{p^n−1}dt` not in image of `π` | 4.2 ill-formed | R02 |
| 4.x Cartier and sign of `π` | `C(c t^{apⁿ}dt/t)`; `dlog E(1,t^a)^{−1/a}` | `σ⁻¹(c)t^{ap^{n−1}}dt/t`, `0` at `n = 0`; `−Σ t^{ap^i}dt/t` | true | none |
| 5.5 uniqueness | kernel of `K^× → K̂^×`; `ν` on `U^{(1)}` | kernel `μ_{q−1}`; `ν(u)/u ∈ μ_{q−1} ∩ U^{(1)} = 1`; `ν(πx) = πx` | true | none |
| 6.3 the proof | §7, pp. 47–49 | same steps; source's full faithfulness replaced by FieldOfNorms 4.3; Herbrand functions equal | agree | none |
| 6.5 absolute form | `μ' = ḡ(τ)⁻¹μ_Fτ`; char `0` | `μ'xμ'⁻¹ = g_F(x)`, `μ'(F) = F'`; char `0` case equals LocalAnabelianGeometry §6.4 (2) ⇒ (4) | true; two owners | R03 |
| 6 Check, `ℚ_p` | swap of basis `x, y` | maps `⟨⟨y⟩⟩` to `⟨⟨x⟩⟩ ≠` inertia; rank `2` free | true | none |
| 7.2, 7.3 (sampled) | `v = 1`; `v = 2 + 1/p` | no bracket term at `v = 1`; `ℱ^{(v)}_v = −2[Δ_{20}, Δ_{1,−1}]` (the `a₁ = 1` term fails `p + 1 < v`) | consistent; source unread | none |
| 9.1 (sampled) | direction of `RF(i)`; `FPG` condition | `i⁻¹τi` fixes `K₁` when `i(K₁) ⊆ K₂`; condition equals `G_L(ψ(v)) = G_K(v) ∩ G_L` | consistent; source unread | none |
| 10.2 (sampled), 10 Checks | `ℚ_p(ζ_{p²})`; `x ↦ λx` | upper jumps `0, 1`, in `(ext)^f` iff `f > 1`; extension `y ↦ μy` has order `N²` | consistent; source unread | none |
| 11.1 Lemma 1 | `ψ_{K_M/K}(a_K)`, general `M` | `e p/(p−1) + e(p + ⋯ + p^M) = e p^{M+1}/(p−1) = v_K` | true | none |
| 11.2 `b_K` | `K = ℚ_3(ζ_3)`, `M = 1` | README: `b_K = ψ(6) = 12 > a_K = 5`; needed: `φ(6) = 4 = e_K(M+1)` | false | R01 |
| 11.3 (sampled) | `v_K mod p^{2M}`; `p = 3` | `p^{M−1}(p−1) ∣ e_K` gives `p^{2M} ∣ v_K`; `M ≥ 2` gives `v_K ≥ 81 > 10` | consistent; source unread | none |
| 11.5 (sampled), 11 Checks | `π_L`-valuation of `p^{1/(p−1)}`; `p = 3, M = 2` | `p^{M−1}`; `e_K = 6`, `v_K = 81`, `a_K = 21`, `w_K = 54`, `f_K = 12` | consistent; source unread | none |
| Lean Theorem A | elaborated type; `simp` | binders `p`, both `CharP 𝓀[·] p`; conclusion `∃ e e₀`, continuity, conjugation; `simp` leaves the goal | matches 5.4, 6.4 | none |
| Lean absolute form | elaborated type; `simp`; unequal residue characteristics | no `p`, no `CharP`; wild inertia nontrivial pro-`p` on both sides forces equal `p` | matches 6.5 | R03 |
| Lean Witt theorem | `infer_instance`; pin's `…_of_not_mu` | not closed; pin's theorem needs `NeZero (p : K)`, so no duplicate | matches 1.1 | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | GeometricTopology §4.12.1 | yes | yes | truncated Magnus algebra, finite `I`, any commutative `R` |
| 0.2 | ProfiniteProPGroups Layer 10 | yes | yes | `freeProCPointed`, `completedGroupAlgebra` at the pin |
| 1.3 | FunctionFieldArithmetic 3.1, 3.2, 4.3 | yes | yes | duality at infinite length, reduced representatives, Schmid–Witt formula |
| Layer 2 | FunctionFieldArithmetic 3.1–3.2, 4.3–4.4 | yes | yes | `aswConductor_eq`, `aswUpperRamification` |
| Layer 4 | ClassFieldTheory Layer 7 | yes | yes | `map_artinMap_unitFiltration_eq_upper`, `artinMap_congr` |
| 5.0, 5.2 | FilteredLocalGaloisGroups 1.5, 2.2 | yes | yes | restriction, `ψ_H = ψ_{L/K}` |
| 5.6 | FilteredLocalGaloisGroups 2.4 | yes | yes | map to `Out_Filt`, composite with `G_K(p)` |
| 6.1 | FieldOfNorms 2.2, 3.3 | yes | yes | `ι_{L/K}`, absolute form of 3.3 |
| 6.2, 6.3 | FieldOfNorms 0.6, 4.3, 4.4 | yes | yes | 4.3's hypothesis is on `L/K` only |
| 6.5 | FilteredLocalGaloisGroups 1.3, 1.5, 2.2 | yes | yes | `map_proPKernel_eq`, `exists_isFiltered_restrict` |
| Layer 7 | FunctionFieldArithmetic 4.4; ClassFieldTheory Layer 7 | yes | yes | |
| Layer 9 | FilteredLocalGaloisGroups 1.4, 1.5, 2.2; ClassFieldTheory Layer 7 | yes | yes | tower law in 1.4 |
| Layer 10 | RamificationOfCompleteDiscretelyValuedFields §§4a.1–4a.2 | yes | yes | perfect residue field, non-Galois `ψ` |
| 10.2 | PadicExtensionFamilies 2.1–2.2 | yes | yes | read-through only |
| Layer 11 | FieldOfNorms 1.4, 2.2, 3.3 | yes | yes | `r(K_M) = e_{K_M} = w_K` computed |
| 11.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.3 | yes | yes | `u ↦ (π_n)` for `p` odd |
| Lemma 1 of 11.1 | RamificationOfCompleteDiscretelyValuedFields §4a.2 | yes | yes | |

- Source locators checked against the text: about 40 into [Abrashkin 2010], read in the journal version (printed pages); all agree except the one of C02.
- Library declarations opened at the pin: 14 (among them `RamificationIndexDomain` in `TauCeti/NumberTheory/LocalField/RamificationGroup.lean`, `absoluteGaloisGroupProP`, the pointed Serre theorem, `map_proPKernel_eq`, `artinMap_congr`, `isTopologicallyFinitelyGenerated_absoluteGaloisGroupProP`, `cohomologicalDimensionAt_absoluteGaloisGroupProP_le_one_of_not_mu`).
- Cross-roadmap citations resolved on main: 17 rows above, none missing.
- Dependency check: `depcheck: 27 roadmaps, 117 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else. `#check @name` on every declaration: the binders match the README; the absolute form drops `p` and both `CharP` instances, as its docstring says.
- One-tactic probes: `simp` on both anabelian theorems and `infer_instance` on Witt's theorem leave the goals open; `classTwoMul_assoc` is proved in the file (C03).
- Downstream use: Theorem A, 6 clauses: local fields `E, E'` of residue characteristic `p` → conventions; `Γ_E(p)` → Tau Ceti `absoluteGaloisGroupProP`; `Γ_E(p)^{(v)}` → FilteredLocalGaloisGroups 2.1 with the copied definition; filtered `g` for `v ≥ 0` → FilteredLocalGaloisGroups 1.2; `μ` with `μ(E) = E'` and `μ^* = g` → 5.4, 6.4; uniqueness → 5.5.
- Downstream use: absolute form, 4 clauses: `G_E` → Mathlib; filtration → the copied definition; filtered `G` → FilteredLocalGaloisGroups 1.2; conjugation by `ẽ` → 6.5 (characteristic `0`: LocalAnabelianGeometry §6.4, R03). Theorem B of 11.4 is named in the module docstring as not stated; its quotient of `Γ_K(p)` by the image of `G_K(a_K)` needs a normality instance the pins do not supply, so the reason stands.

Overlap check: read FieldOfNorms, FilteredLocalGaloisGroups, LocalAnabelianGeometry; lifting of isomorphisms and cofinal systems: FieldOfNorms 4.3–4.4 (cited); filtrations and restriction: FilteredLocalGaloisGroups (cited); the filtered theorem for `G_K` in characteristic `0`: LocalAnabelianGeometry §6.4 (not cited, R03). Deligne's truncated equivalence, the profinite Magnus algebra and nilpotent Artin–Schreier theory have no other owner on main or in the open pull requests searched.

Source independence: 11 passages compared with 1 source ([Abrashkin 2010]), none shared beyond formulas; largest share Abrashkin2010, 50 of 105 locators; contents compared with Abrashkin2010: independent (Layer 1 ↔ §1, Layer 2 ↔ §4, Layer 3 ↔ §§2 and 5, Layer 4 ↔ §3, Layers 5–6 ↔ §§6–7; the order differs and Layer 3 merges two sections, forced by Layer 3's use of Theorem B). [Abrashkin 2000], [Abrashkin 1998] and [Deligne 1984] could not be read.

Research link: Theorem A is the main theorem of Abrashkin (2010), the pro-`p` and all-`p` form of the local Grothendieck conjecture proved by Mochizuki (1997) in characteristic `0` and Abrashkin (2000) for `p ≠ 2`; Abrashkin (2003, 2007) extend it to higher local fields. Rests on the README's references and on [Abrashkin 2010], introduction.

## Not verifiable

- [Abrashkin 2000], every locator (the sampled 7.2, 7.3, 9.1, 11.3, 11.5 and Layers 8, 11): the publisher's page refuses automated access, and a search by title returned an unrelated paper.
- [Deligne 1984], every locator (the sampled 10.2 and Layer 10): a book chapter with no open copy found.
- [Abrashkin 1998], pages 865–892 of the English translation: the translation is paywalled; the Russian original is open but paginated 3–48 and was not compared.
- [Abrashkin 2010]'s source corrections inside the proof of Prop. 2.7 for `p = 2` (3.2) were read but not recomputed in full.

Automatic checks set aside as false positives: the scan for TeX-only syntax flagged the display of `F_γ` in 2.1, which stands in a fenced block indented under a list item, and four code spans that run over a line break (Checks of Layers 4 and 10); all of them render as code.

## Source issues

- **Error** in Abrashkin2010 at Theorem B and Remark a) of §4.2, pp. 26–27: the source says the ideals agree for every `v ≥ 0`, with `F₀ = D₀`; it should be `v > 0`, since at `v = 0` the explicit ideal contains `D₀` and the ramification ideal does not; affects a stated result.
- **Gap** in Abrashkin2010 at the deduction of Theorem B from Theorem B′, p. 27: the source says the induction applies Theorem B′ at the infimum of the set where equality holds; it should be the infimum of the `w` with the whole ray `[w, ∞)` in that set; affects the proof.
- **Misprint** in Abrashkin2010 at §4.5, property (2), p. 32: the source says the series `𝓔_r(b, T)` begins `p^rT`; it should be `p^r bT + p^r T² g_r(T)`; affects nothing.
- **Misprint** in Abrashkin2010 at §5.1, definition of `ℱ_γ(v)` for `γ = ap^m`, p. 36: the source says the product sum runs over all `n ≥ 0`; it should be `0 ≤ n < m`, the terms with `n = m` being part of `Δ_{am}`; affects a stated result.
- **Gap** in Abrashkin2010 at §3.1, definition of `ℳ_{K∞}`, p. 14: the source says the submodule of `ℳ̄_{K ur}` topologically generated by the `D^∞_{an}`; it should be specified, since the closed span is everything and convergent sums do not map onto the differentials; affects a stated result.
- **Misprint** in Abrashkin2010 at §3.6, definition of locally analytic, p. 20: the source says `η_s` is an isomorphism of `K` and `K'` trivial on `k`; it should be of `K_s` and `K'_s`, as the proof of Prop. 3.4 uses; affects a stated result.
- **Misprint** in Abrashkin2010 at §6, definition of `μ_{LL'}`, p. 45: the source says the Frobenius factor is that of the uniformizer of `K'`; it should be that of `L'`, as in the proof of Prop. 6.1; affects nothing.
- **Misprint** in Abrashkin2010 at §7.2, p. 48: the source says the filtration of `Γ_E(p)` meets `Γ_{E_α}(p)` in the step indexed by the Herbrand function `φ_α(v)`; it should be its inverse `ψ_α(v)`, in the convention of §4.3.3; affects nothing.

## For the human reviewers

- Not tested: [Abrashkin 2000] carries 40 of the README's 105 source locators (Layers 7–9, 11) and could not be read; wording and arrangement were compared with [Abrashkin 2010] only.
- Not tested: [Deligne 1984] (Layer 10, 8 locators) is a book chapter with no open copy found; its statements were checked for internal consistency only.
- Licence: the package's source manifest records one text, the arXiv v1 of [Abrashkin 2010]; the README cites the journal's page numbers, which agree with the journal copy read for this review.
