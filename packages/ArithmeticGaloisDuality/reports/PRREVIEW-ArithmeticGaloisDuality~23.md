# Review of ArithmeticGaloisDuality (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 160 changed lines since `a0d9a08`. The change adds three units and their Dependencies and Downstream-consumer lines: the cyclic Hasse norm theorem for global function fields (§R02.3.6), cyclic extensions of degree `a` with local degree `a` on a finite set of places (§R02.4.7), and the Euler characteristic and amplitude of lattice cohomology of `G_{F,S}` at every `p` (§D7.8). Every statement, proof step and Check of the three was recomputed and holds, including the dyadic lemma of §R02.4.7 and the real-place factor of §D7.8 at `p = 2`. Accepted with no finding, two small corrections (the new units carry no source locator; one sentence of the description understates §D7.8) and one format note; nothing is left for a human to decide.

## C01 — The three new units state classical theorems without a source locator

A reader cannot set §R02.3.6, §R02.4.7 or §D7.8 beside the literature: each has a complete proof sketch from this roadmap's own sections and ClassFieldTheory, but none names a published statement, while the neighbouring units all do (§R02.4.6 cites Conrad's Appendix A and Boxer–Calegari–Gee–Newton–Thorne §5.3). §R02.3.6 (line 2403) is headed as the Hasse norm theorem and cites nothing; §R02.4.7 (line 4350) likewise; §D7.8 (line 6420) is derived from two results this README already cites from Milne, *Arithmetic Duality Theorems*, Chapter I: Theorem 4.10(c) and Theorem 5.1 (both opened: Theorem 5.1 uses ordinary `H⁰(G_v, M)` over the normalised `|#M|_v`, exactly what step (1) of the sketch uses).

A parenthetical locator after each statement would do: the two Milne theorems for §D7.8, and for §R02.3.6 and §R02.4.7 the published statements the author has in mind.

## C02 — The description says §D7.8 is for `G_{ℚ,S}`; the head states it over every number field

Under "Gaps that stay declared" the description reads "ArithmeticGaloisDuality §D7.8 is for `G_{ℚ,S}`". At the head §D7.8 is stated for `G_{F,S}` with `F` any number field, with `r₂` complex places and a factor for each real place; `F = ℚ` appears only as the remark "For `F = ℚ` the right side is `−dim V^{c=−1}`" (line 6443). Text that would be right: "ArithmeticGaloisDuality §D7.8 is for `G_{F,S}` over a number field `F` (the consumer uses `F = ℚ`); the `j_*` lattice form and the duality sequence are not stated."

## N01 — The *Owned here* paragraph of Scope and ownership does not name the three new statements

The paragraph (lines 7369–7392) lists what the roadmap owns, down to Grunwald–Wang and the function-field class formation, but not the function-field cyclic Hasse norm theorem, cyclic extensions with full local degrees, or the lattice Euler characteristic at every `p`. One clause each would let a reader checking ownership find them.

## Verified sound

| Statement | Instance | Computed: one side | Computed: other side | Result |
|---|---|---|---|---|
| §R02.3.6, local ⇒ global | cyclic `G`; idele `b` = `y_v` at the chosen `w`, `1` elsewhere | `(N_G b)_v = ∏_{w′∣v} N(b_{w′}) = x`; `x ∈ O_vˣ ⇒ f·ord_w(y_v) = 0`, so `b ∈ J_L` | `Ĥ⁻¹(G,C_L) ≅ Ĥ¹(G,C_L) = 0`, so `Ĥ⁰(G,Lˣ) → Ĥ⁰(G,J_L)` injective | holds |
| §R02.3.6, Check 2 | `F = 𝔽_q(t)`, `q` odd, `L = F(√t)`, `c` nonsquare | at `0`: norms `x² − t y²` = squares ∪ `−t`·squares, index 2; `c` has even valuation and is no square: not a norm | at `∞`, `u = 1/t = t·t⁻²`: same group; elsewhere unramified, units are norms; §R02.3.2 gives invariants `½, ½` | holds |
| §R02.3.6, Checks 1, 3 | `L = F`; `L = 𝔽_{q²}F` | norm is the identity | `N : 𝔽_{q²}ˣ → 𝔽_qˣ`, `y ↦ y^{q+1}`, image of order `(q²−1)/(q+1) = q−1`: onto | hold |
| §R02.4.7, statement | outside the special case; `S ≠ ∅` | unramified `χ_v` of order `a` (`π ↦ ζ_a`), sign at `R`: lcm `= a` (`2 ∣ a` when `R ≠ ∅`) | §R02.4.6 gives `χ` of order `a`; decomposition group at `v` = image of `F_vˣ`, order `a` on `S`, `2` on `R` | holds |
| §R02.4.7, lemma (i) | `u ∈ (ℤ/2^{s+1})ˣ` fixing `η_s` | `ζ^{2u} = ζ^{±2}` iff `u ≡ ±1 mod 2^s`: `{±1, 2^s ± 1}`; `ζ^{2^s+1} = −ζ`; `2^{s−1}(2^s+1) ≡ 2^{s−1} mod 2^{s+1}` for `s ≥ 2` | `b = (ζ+ζ⁻¹)² = 2 + η_s`; `a₀ = x^a ⇒ (b x⁻²)^{a/2} = 1 ⇒ ±b` a square, i.e. `η_{s+1}` or `√−1·η_{s+1} ∈ K` | holds |
| §R02.4.7, lemma (ii) | `K = ℚ₂`, `j = 1, 2` | `#Kˣ/K^{×2^j} = 2·2^j·2^{jd}`: 8, 32 | `#O_Kˣ/O_K^{×2^j} = 2^{1+jd}`: 4, 8; strictly increasing, so exponent `2^k`; order of `χ_un²ψ` = `lcm(2^{k−1}m, 2^k) = a` | holds |
| §R02.4.7, Check 1 | `F = ℚ`, `a = 8`, `S = {2}` | `s = 2`, `a₀ = 2⁴ = 16`; unramified: `ζ₈⁴ = −1`; given character: `i⁴ = 1`, order `lcm(4,1,8) = 8` | `5` has order 8 mod 32 and `−1 ∉ ⟨5⟩`: `(ℤ/32)ˣ/±1 ≅ C₈`; total ramification at 2 gives local degree 8 | holds |
| §R02.4.7, Checks 2–4 | `ℚ₂ˣ/ℚ₂^{×2}`; `a` odd; `a = 1` | `2^{1+1+1} = 8` | classes `±1, ±5, ±2, ±10`: 8; no order-2 element in odd order; `L = F` | hold |
| §D7.8 (1) | real `v` | `#(T/pⁿ)^{c_v} = p^{n dim V⁺}·#H¹(G_v,T)`; factor `p^{n(dim V⁺ − d)}·#H¹ = p^{−n dim V⁻}·#H¹` | complex `v`: `#M/(#M)² = p^{−nd}`; Milne I 5.1 | holds |
| §D7.8, Check 1 | `ℚ`, `p = 2`, `S = {2,∞}`, `T = ℤ₂(1)`, `n = 1` | formula `2^{1−1} = 1` | direct: `#H⁰ = 2`, `#H¹ = #⟨−1,2⟩ = 4`, `#H² = #Br(ℤ[1/2])[2] = 2`: `2·2/4 = 1` | agree |
| §D7.8, Check 1 | same, `n = 2` | `2^{1−2} = ½` | Tate: `#μ₄(ℝ)/4 = 2/4` | agree |
| §D7.8 (2) | `i ≥ 3`, `p = 2`, `T = ℤ₂`, `ℤ₂(1)` | `H³(C₂,ℤ₂) = 0`, `H⁴ = ℤ/2`; twisted: `H³ = ℤ/2` | Poitou–Tate (c) at each level, limit by finiteness of levels; killed by 2 | holds |
| §D7.8 (3), Check 2 | `V = ℚ₂(1)` over `ℚ` | `h⁰ = 0`; `H¹(T) = lim ℤ[1/2]ˣ/2ⁿ = {±1} × ℤ₂`, `h¹ = 1`; `H²` levels of order 2, `h² = 0` | `−dim V^{c=−1} = −1` | agree |
| §D7.8 (3), further | `ℚ`, `p` odd, `V = ℚ_p` | `h⁰ = 1`, `h¹ = 1` (cyclotomic `ℤ_p`-extension only), `h² = 0` | `−dim V^{c=−1} = 0` | agree |
| §D7.8 (3), route | levels `0 → Hⁱ(T)/pⁿ → Hⁱ(T/pⁿ) → H^{i+1}(T)[pⁿ] → 0` | `log_p # = n r_i + O(1)` for `i ≤ 2` (torsion of `H³(T)` finite) | coefficient of `n` in (1): `−Σ dim V^{c_v=−1} − r₂d` | holds |
| Downstream-consumer lines | BorelRegulators §3.1; LogicAndDefinabilityInNumberTheoryPartII §0.7; CMRankZeroConverse | §3.1 *Needs* names §§R02.4.6–R02.4.7; §0.7 *Needs* names §§R02.3.2, R02.3.6 | CMRankZeroConverse's Kato-duality contract names §D7.8 | all three hold at this head |

Downstream use: BorelRegulators' contract (cyclic `L/F` of degree `a`, full local degree on finite `S`, places of `R` complex, `R = ∅` for odd `a`), 5 clauses: number field, `a ≥ 1`, finite `S` of finite places, `R` → hypotheses of §R02.4.7; cyclic of degree `a` with `[L_w:F_v] = a` and `R` complex → its conclusion.
Downstream use: LogicAndDefinabilityInNumberTheoryPartII's contract (global norm iff local norm at every place, cyclic `L/K` of global function fields), 3 clauses: global function field → §R02.3.2 *Function-field places, ideles and `S`-units*; cyclic `L/K` → hypothesis of §R02.3.6; the equivalence → its conclusion.

- Previous review (same head, accepted): no finding; its two small corrections and one format note stand unrepaired, since the head has not moved, and are restated above as C01, C02, N01.
- Record: 8 layers at the merge base with the same ids and titles at the head; 160 insertions, 0 deletions; 3 headings added, none removed; no id this roadmap cites is dropped by an open pull request and none it defines is dropped here.
- Citations resolved at this head: 12 internal targets (§R02.3.2 ×2, §R02.4.6, Tate's formula, finiteness, Poitou–Tate (c), Tate's inverse-limit theorem, long exact sequences, rationalisation, and the `(t, c)` Check) and 3 consumer sections; ClassFieldTheory Layers 0, 2, 5, 11, 12 are on `main`.
- Library declarations opened at the pin: 2, `cyclicHasseNorm` (`TauCeti/NumberTheory/ClassFieldTheory/Global/HasseNorm/Basic.lean`, under `[NumberField K] [NumberField L]`, so no duplication of §R02.3.6) and `Rep.FiniteCyclicGroup.periodicIso` (in use at the pin); no Grunwald–Wang declaration in Tau Ceti.
- Source locators checked: 2, Milne ADT I Theorem 4.10 (MilneADT line 2139) and Theorem 5.1 (MilneADT line 2501–2507). Of the 15 seeded targets one, *Cyclic extensions with full local degrees*, lies in the changed text; it carries no locator (C01) and was checked by recomputing its proof.
- Dependency check: `depcheck: 47 roadmaps, 186 edges, 0 problem(s)`; the new *Needs* lines name only ClassFieldTheory (on `main`) and earlier sections here.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticGaloisDuality/Suggested.lean` gives 12 `sorry` warnings and nothing else; the file is unchanged by the pull request, no headline is added, so no probe was rerun.
- Changes outside the folder: none beyond the pull request's own roadmap folders.

Overlap check: read SelmerIwasawaCohomology, InverseGaloisAndArithmeticFundamentalGroups and ArithmeticGaloisRepresentations; nothing shared. On `main` the function-field Hasse norm theorem appears only as LogicAndDefinabilityInNumberTheoryPartII's request to this roadmap, and the full-local-degree statement only as BorelRegulators' request; this roadmap is the owner of all three new units.

Source independence: 7 passages compared (changed passages only: the three statements, the three proof sketches and the lemma of §R02.4.7) with 1 source (Milne ADT, Theorems I.4.10 and I.5.1), none shared beyond formulas; largest share Milne ADT; contents not compared, since the change adds, removes or reorders no layer.

Research link: Poitou–Tate duality, Tate's Euler characteristic formula and Grunwald–Wang (Milne, *Arithmetic Duality Theorems*; Conrad's appendix on lifting global characters), the numerical inputs of Taylor–Wiles patching. The new units serve definability in global fields, a period–index input and the rational duality behind a rank-zero converse. Rests on the README's summary, references and Downstream consumers.

## Not verifiable

- §R02.3.6 and §R02.4.7 against a published statement: the units cite none, so there was no locator to open; their proofs were checked step by step instead.

Automatic checks set aside as false positives: the TeX-syntax hits at README lines 4387–4388 lie inside one inline code span that runs over a line break, and those at lines 6432 and 6440 lie inside fenced text blocks indented under a numbered list; all are already code.

## Source issues

- none

## For the human reviewers

- none
