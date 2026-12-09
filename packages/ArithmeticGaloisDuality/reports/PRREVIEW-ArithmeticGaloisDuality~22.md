# Review of ArithmeticGaloisDuality (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 160 changed lines since `a0d9a08`. The change adds three units, the cyclic Hasse norm theorem for global function fields (§R02.3.6), cyclic extensions of degree `a` with local degree `a` on a finite set of places (§R02.4.7), and the Euler characteristic and amplitude of `ℤ_p`-lattice cohomology of `G_{F,S}` at every `p` (§D7.8), together with their Dependencies and Downstream-consumer lines. Every statement, proof step and Check was recomputed and holds; in particular §R02.4.7's dyadic lemma and §D7.8's real-place factor at `p = 2` are right. Accepted with no finding, two small corrections (the three units cite no source; one sentence of the description understates §D7.8) and one format note; nothing is left for a human to decide.

## C01 — The three new units state classical theorems without a source locator

A reader cannot check §R02.3.6, §R02.4.7 or §D7.8 against the literature. Each unit has a complete proof sketch built from this roadmap's own sections and from ClassFieldTheory, but none names a published statement. For example, the heading of §R02.3.6 (line 2403) is the Hasse norm theorem, and the unit gives no reference. §R02.4.7 (line 4350) is the statement BorelRegulators §3.1 attributes to a published theorem, and it cites nothing here either. §D7.8 (line 6420) is derived from the inputs of Milne, *Arithmetic Duality Theorems*, I, Theorem 4.10(c), pp. 56–57, and Theorem 5.1, p. 67 (both checked: Theorem 5.1 uses ordinary `H⁰(G_v, M)` and the normalised `|#M|_v`, as the derivation of (1) needs). A parenthetical locator after each statement would fix this: the two Milne theorems for §D7.8, and whichever published statements the author used for §R02.3.6 and §R02.4.7.

## C02 — The description says §D7.8 is for `G_{ℚ,S}`, but the head states it over every number field

Under "Gaps that stay declared" the description says "ArithmeticGaloisDuality §D7.8 is for `G_{ℚ,S}`". The head states §D7.8 for `G_{F,S}` with `F` any number field, `r₂` complex places and every real place contributing its own factor. `F = ℚ` is only the remark "For `F = ℚ` the right side is `−dim V^{c=−1}`" (line 6443). Corrected text: "ArithmeticGaloisDuality §D7.8 is for `G_{F,S}` over a number field `F` (the consumer uses `F = ℚ`); the `j_*` lattice form and the duality sequence are not stated."

## N01 — The *Owned here* paragraph of Scope and ownership does not list the three new statements

Lines 7369–7392 list what this roadmap owns. The function-field cyclic Hasse norm theorem, cyclic extensions with full local degrees, and the lattice Euler characteristic at every `p` are not among them. A reader who checks ownership there will not find them. Adding them to the list in one clause each would do.

## Verified sound

| Statement | Instance | Computed: one side | Computed: other side | Result |
|---|---|---|---|---|
| §R02.3.6, global ⇒ local | `F = 𝔽_q(t)`, `L = F(√t)`, `y = √t`, `v = (t)` | `N_{L/F}(√t) = −t` | `−t = N_{F_v(√t)/F_v}(√t)` lies in the local norm group | holds; independence of `w` by `G`-conjugacy |
| §R02.3.6, local ⇒ global | cyclic `G`, idele `b` = `y_v` at chosen `w`, `1` elsewhere | `(N_G b)_v = ∏_{w′∣v} N(b_{w′}) = x`; `b ∈ J_L` since `x ∈ O_vˣ ⇒ f·ord_w y_v = 0` | `Ĥ^{−1}(G,C_L) ≅ Ĥ¹ = H¹(G,C_L) = 0` makes `Ĥ⁰(Lˣ) → Ĥ⁰(J_L)` injective | holds |
| §R02.3.6, Check 2 | `q` odd, `c` nonsquare, `v = 0, ∞` | `F_vˣ/F_v^{×2} = {1,c,t,ct}`; norm group `⟨squares, −t⟩` of index 2 omits `c` | Hilbert symbols `(t,c)_0 = (t,c)_∞ = −1`, all others `1`; invariants `½+½ = 0` | holds |
| §R02.3.6, Check 3 | `L = 𝔽_{q²}F` | `N: 𝔽_{q²}ˣ → 𝔽_qˣ` onto (kernel order `q+1`) | unramified everywhere, `c` a unit: a local norm everywhere | holds |
| §R02.4.7 statement, Check 1 | `F = ℚ`, `a = 8`, `S = {2}` | `s = 2`, `b = 2`, `a₀ = 16`; `χ_un(16) = ζ₈⁴ = −1`; `χ′ = (2↦i, −1↦1, 5↦ζ₈)`: `χ′(16) = 1`, order `lcm(4,1,8) = 8` | `ℚ(ζ₃₂)⁺`: `(ℤ/32)ˣ/±1 ≅ C₈` via `5`, total ramification 8 at 2 | holds; `χ′ = χ_un²ψ`, the lemma's `ε = 1` branch |
| §R02.4.7 lemma (i) | `K = ℚ₂`, `s = 2` | `{±1, 2^s±1} = {1,7,5,3} = (ℤ/8)ˣ`; `σ₅(ζ₈) = −ζ₈` flips `η₃`; `σ₋₁` flips `i` | `16 ∉ ℚ₂^{×8}` (`v₂ = 4`), `16² = 2⁸ ∈ ℚ₂^{×8}` | holds |
| §R02.4.7 lemma (ii), count | `K = ℚ₂`, `j = 1, 2` | `#Kˣ/K^{×2^j} = 2^j·2·2^{jd}`: 8, 32 | `#O_Kˣ/O_K^{×2^j} = 2^{1+jd}`: 4 = `{±1,±5}`, 8 = `2·#(1+4ℤ₂)/(1+16ℤ₂)` | holds; strict growth gives exponent `2^k` |
| §R02.4.7, Checks 3–4 | `a` odd; `a = 1` | complex conjugation would have order 2 in a group of odd order | `L = F` | hold |
| §D7.8 (1) | `F = ℚ`, `p = 2`, `S = {2,∞}`, `T = ℤ₂(1)`, `n = 1` | formula: `2^{−1}·#H¹(G_ℝ,T) = 2^{−1}·2 = 1` | direct: `#H⁰ = 2`, `#H¹ = #⟨−1,2⟩/squares = 4`, `#H² = #Br(ℤ[1/2])[2] = 2`; `2·2/4 = 1` | agree |
| §D7.8 (1), `n = 2` | same | `2^{1−2} = 1/2` | Tate: `#μ₄(ℝ)/4 = 2/4` | agree |
| §D7.8 (2), `i ≥ 3` | `F = ℚ`, `p = 2`, `T = ℤ₂` and `ℤ₂(1)` | `H³(C₂,ℤ₂) = 0`, `H⁴ = ℤ/2`; sign module: `H³ = ℤ/2` | killed by 2, finite; for `p` odd all vanish (`cd_p = 2`) | holds |
| §D7.8 (3), Check 2 | `V = ℚ₂(1)` over `ℚ` | `h⁰ = 0`, `h¹ = 1` (`H¹(T) = {±1}×ℤ₂`), `h² = 0` (bounded orders `2`) | `−dim V^{c=−1} = −1` | agree |
| §D7.8 (3), independent | `F = ℚ`, `p` odd, `V = ℚ_p` | `h⁰ = 1`, `h¹ = 1` (cyclotomic `ℤ_p`), `h² = 0` (Leopoldt for `ℚ`) | `−dim V^{c=−1} = 0` | agree |
| §D7.8 route (2) | profinite `H = lim Hⁱ(T/pⁿ)`, finite levels | `Y` = lifts of generators of `H/p`: compact, `Y + pⁿH = H` | `H` pro-`p` ⇒ every open subgroup contains some `pᴺH` ⇒ `Y` dense ⇒ `Y = H` | holds |
| Downstream lines | BorelRegulators §3.1; LogicAndDefinabilityInNumberTheoryPartII §0.7; CMRankZeroConverse §§1.2–1.3 | §3.1 *Needs* cites §§R02.4.6–R02.4.7; §0.7 *Needs* cites §§R02.3.2, R02.3.6 | §§1.2–1.3 use the Kato duality contract, which now names §D7.8 | all three hold at this head |

Downstream use: BorelRegulators' contract (cyclic `L/F` of degree `a`, local degree `a` on finite `S`, `R` complex, `R = ∅` for odd `a`), 5 clauses: number field, `a`, `S`, `R` → §R02.4.7 hypotheses; cyclic degree `a`, full local degree, `R` complex → §R02.4.7 conclusion (the same quantifiers).
Downstream use: LogicAndDefinabilityInNumberTheoryPartII's contract (global norm iff local norm everywhere, cyclic `L/K` of global function fields), 3 clauses: global function field → §R02.3.2 *Function-field places*; cyclic separable `L/K` → §R02.3.6 hypothesis; the equivalence at every place → §R02.3.6 conclusion.

- Previous review of this folder: no finding and no small correction, so nothing to repair.
- Record: 8 layers at the merge base, same ids and titles at the head; 160 insertions, 0 deletions; the new ids are unused on `main` and at the other open heads changing this README (#3027 adds only §D7.6a).
- Citations resolved at this head: 9 internal targets (§R02.3.2 ×2, §R02.4.6, Layer R02.4 ×3, Layer R02.1 ×3) and ClassFieldTheory Layers 0, 2, 5, 11, 12 on `main`; 3 consumer sections.
- Library declarations opened at the pin: 2, `Rep.FiniteCyclicGroup.periodicIso` (`TauCeti/RepresentationTheory/Homological/TateCohomology/Periodic.lean`) and `cyclicHasseNorm` (`TauCeti/NumberTheory/ClassFieldTheory/Global/HasseNorm/Basic.lean`, number fields only, so no duplication); no Grunwald–Wang declaration in Tau Ceti.
- Source locators checked: 2, Milne ADT I Theorem 4.10(c) (MilneADT line 2139–2151) and Theorem 5.1 (MilneADT line 2501–2507); none of the 15 seeded targets falls in changed or affected text.
- Dependency check: `depcheck: 48 roadmaps, 189 edges, 0 problem(s)`; the new *Needs* name only ClassFieldTheory (on `main`) and earlier layers here, all listed in the layers' Dependencies.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticGaloisDuality/Suggested.lean`: 12 `sorry` warnings, nothing else; file unchanged and no headline added, so no probe or `#check` rerun.
- Changes outside the folder: none beyond the pull request's own roadmap folders.

Overlap check: read SelmerIwasawaCohomology (on `main` and at the open heads that carry it), InverseGaloisAndArithmeticFundamentalGroups and ArithmeticGaloisRepresentations. Their nearest objects are different statements: the Iwasawa rank formula of SelmerIwasawaCohomology §3.13, ArithmeticGaloisRepresentations' *Finite-order character globalisation*, and InverseGalois's *Wang's cyclic-eight local obstruction*, which consumes §R02.4.5b. Nothing is shared. None of the open new-roadmap checkouts mentions these objects. This roadmap owns all three new units, which the consumers had requested from it.

Source independence: 7 passages compared (changed passages only: the three statements, the three proof sketches and the lemma of §R02.4.7) with 1 source (Milne ADT, Theorems 4.10 and 5.1), none shared beyond formulas; the new units quote no source. Largest share Milne ADT, 45 citations. The contents were not compared, since the change adds, removes or reorders no layer.

Research link: Poitou–Tate duality, Tate's Euler characteristic formula and Grunwald–Wang (Milne, *Arithmetic Duality Theorems*), which give the Greenberg–Wiles numerics of Taylor–Wiles and Khare–Wintenberger patching (Darmon–Diamond–Taylor 2007). The new units serve Rumely's definability of global fields, a period–index input and the rational duality behind a rank-zero converse. Rests on the README's summary, references and Downstream consumers, and the consumers' cited sections.

## Not verifiable

- No published source for §R02.3.6 or §R02.4.7 was opened. The units cite none, and their proofs were checked step by step against this README and ClassFieldTheory instead.

Automatic checks set aside as false positives: the TeX-syntax hits at README lines 4387–4388 lie inside a single inline code span that continues across a line break, and those at lines 6432 and 6440 lie inside fenced text blocks indented under a numbered list item; all are already code.

## Source issues

- none

## For the human reviewers

- none
