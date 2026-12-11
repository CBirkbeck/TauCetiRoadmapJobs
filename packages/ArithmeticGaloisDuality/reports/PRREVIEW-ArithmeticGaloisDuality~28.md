# Review of ArithmeticGaloisDuality (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 91 changed lines since `d2ef351`. The change is one new section, §D7.6a (duality of the `Ш` kernels of a `ℤ_p`-lattice), with two sentences of the Layer D7 opening and of the scope paragraph and two reference entries; its four parts, its two Checks, its four source locators and its supplier citation were recomputed and read, and no layer, item or Lean declaration of `main` is removed or renumbered. Accepted with no finding and no small correction; one format note (a page number) is carried over from the previous review. Nothing is left for a human to decide.

## N01 — In §D7.6a (line 6207) Milne's Theorem 4.10 (a) is cited at p. 56; only the theorem's opening line is on printed p. 56, and part (a) is on printed p. 57, the page §R02.4.4 already gives for part (c).

## Previous findings

- N01 (format note; the previous report had no finding and no small correction) — not repaired: "Theorem 4.10 (a), p. 56" still stands in the source list of §D7.6a; written again above as N01.

## Verified sound

| Statement | Instances tried | Computed: one side | Computed: other side | Result |
|---|---|---|---|---|
| §D7.6a definition, `T^D = V′/T′` | `T` free of rank `r`; `T = ℤ_p(i)` | `Hom(T, ℚ_p/ℤ_p)(1) = Hom(T, ℤ_p)(1) ⊗ ℚ_p/ℤ_p`; for `ℤ_p(i)`: `ℚ_p/ℤ_p(1−i)` | `T′ = ℤ_p(1−i)`, `V′/T′ = ℚ_p/ℤ_p(1−i)` | agree |
| §D7.6a (a), limits | `S` finite; kernels under filtered colimit and under inverse limit of finite groups | `ker(colim H¹ → ∏_{v∈S} colim H¹_v) = colim ker` (finite product, exact colimit) | `ker(lim H² → lim ⊕ H²_v) = lim ker`; `lim¹` of finite `H¹(T/pⁿ)` is `0` | holds |
| §D7.6a (b), finite-level dual | `M = T^D[pⁿ] = Hom(T/pⁿ, μ_{pⁿ})` | `M^D = Hom(Hom(T/pⁿ, μ_{pⁿ}), μ_{pⁿ}) = T/pⁿ`; `#M` a power of `p`, a unit in `R_{F,S}` as `S ⊇ {v | p}` | transition maps: inclusion `T^D[pⁿ] ⊂ T^D[pⁿ⁺¹]` has dual the reduction `T/pⁿ⁺¹ → T/pⁿ`; naturality of §R02.4.3 applies | `Ш²_S(T) = lim Ш¹(T^D[pⁿ])^* = Ш¹_S(T^D)^*` |
| §D7.6a (b) and (d) | `F = ℚ`, `p = 3`, `S = {3, ∞}`, `T = ℤ₃(1)` | `H²(G_S, μ_{3ⁿ}) = 0` (`Pic ℤ[1/3] = 0`, `Br(ℤ[1/3])[3ⁿ] = 0`), so `Ш² = H² = 0` | `Ĥ²(ℚ₃, ℤ₃(1)) = ℤ₃`, real term `0`, `H⁰(G_S, ℚ₃/ℤ₃)^* = ℤ₃`; `Ш¹_S(ℚ₃/ℤ₃) = 0` | `0 → 0 → 0 → ℤ₃ → ℤ₃ → 0` exact; (b) reads `0 ≅ 0^*` |
| §D7.6a (c), structure | `H²(G_S, T)`, `H¹(G_S, W)` | `H²(T)/p ↪ H²(T/p)` finite, `H²(T)` compact: finitely generated | `H¹(W)[p]` a quotient of `H¹(W[p])`, finite: cofinitely generated; finiteness equivalence is duality of (b) | holds |
| §D7.6a (d), end of sequence | finite level `M = T/pⁿ`, `M^D = T^D[pⁿ]` | last row of §R02.4.3 (b), all terms finite, `P² = ⊕_{v∈S} H²` | `lim H⁰(G_S, T^D[pⁿ])^* = (colim H⁰)^* = H⁰(G_S, T^D)^*`; limits of finite groups exact | holds |
| First Check (real place, `p = 2`) | `T = ℤ₂(e+1)`, `e` even and odd | `T^D = ℚ₂/ℤ₂(−e)`, `c` acts by `(−1)^e`; `e` even: `ker(1+c) = A[2]`, `(c−1)A = 0`, `H¹ = ℤ/2` | `e` odd: `1 + c = 0`, `(c−1)A = 2A = A`, `H¹ = 0` | as stated |
| Second Check | `S = {3, 61, ∞}`, cubic character of conductor `61` | `3⁵ = 243 ≡ −1 mod 61`, so `3¹⁰ ≡ 1` and `3²⁰ ≡ 1`: `3` is a cube, character trivial at `3` | ramified at `61`, so nonzero on inertia there: not in `Ш¹_S`; `Ш¹_S = 0` as `ℚ` has no unramified extension; independently `Ш²_S(ℤ₃(1)) = 0` since `Pic ℤ[1/183] = 0` | holds |
| Kolster–Movahhedi case of (d) | `T = ℤ_p(i)`, `i ≥ 2` | README: kernel, `H²(G_S, ℤ_p(i))`, `⊕ H²(F_v, ℤ_p(i))`, `H⁰(G_S, ℚ_p/ℤ_p(1−i))^*` | source p. 41: wild kernel, étale `K_{2i−2}`, same local sum, dual of `H⁰(F, ℚ_p/ℤ_p(1−i))`; `p` odd or `√−1 ∈ F` assumed in §1 | agree |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §D7.6a | DerivedModuleAlgebra §1.M.1 | yes, on `main` | yes | biduality for finitely generated and for Artinian modules over a complete Noetherian local ring with finite residue field; `R = ℤ_p` is its own Check |

- Source locators checked against the text: 4. MilneADT line 2139 (Theorem 4.10 opens on printed p. 56) and lines 2141–2144 (part (a), printed p. 57); Lim2012 lines 1293–1300 (Theorem 4.2.6, with the real places at `p = 2` treated by Theorem 4.2.5, line 1178) and line 47 (Nekovář's Proposition 5.4.3 (i) as quoted in the introduction); KolsterMovahhedi2000 lines 224 and 234–240 (printed p. 41) and line 128 (the hypothesis on `p`).
- Seeded sample: none of the fifteen sampled targets lies in the changed section or in a passage it affects; the README flags no locator as unverified in the changed text.
- Cross-roadmap citations resolved: DerivedModuleAlgebra §1.M.1 on `main`; inward, §D7.6a as cited by HeckeIdealsAndTaylorWilesRelations 10.1 and BernoulliBoundsForClassGroupEigenspaces 6.17 at this head. Internal citations opened: §R02.4.2 (restricted products and `Ш^r_S`), §R02.4.3 (parts (a), (b) and naturality), §R02.4.4 (finiteness), §D7.6.
- Record of layers: 8 layers at the merge base, the same ids and titles at the head; one heading added (§D7.6a), none removed; Lean declarations unchanged.
- Changes outside the folder: all lie in the pull request's other roadmap folders or the two family index folders, which have reviews of their own.
- Dependency check: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/ArithmeticGaloisDuality/Suggested.lean`: 12 `sorry` warnings and no other message; no declaration changed, so no signature was re-compared.
- The pull request's text: the readable part of the description names §D7.6a as the general theorem of which HeckeIdealsAndTaylorWilesRelations 10.1 (b), (c) and the case `Σ = S` of (a) are corollaries; the head agrees (10.1 carries that `*Corollary of:*` line).

Overlap check: read SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, InverseGaloisAndArithmeticFundamentalGroups; one object shared with a roadmap outside those lists: the `Ш` kernels of a lattice, owner ArithmeticGaloisDuality §D7.6a, with HeckeIdealsAndTaylorWilesRelations 10.1 (same pull request) citing it as a corollary and keeping only the kernels with `Σ ≠ S` and the lengths. No open pull request drops an id this README cites; the conflicts listed with other open pull requests are in other folders.

Source independence: 4 passages compared with 3 sources (changed passages only), none shared; largest share MilneADT, 47 of the README's citation lines; contents not compared, since the change adds, removes and reorders no layer.

Research link: §D7.6a is the kernel form of Poitou–Tate duality for `ℤ_p`-lattices: Tate's finite-level theorem (Milne 2006, I.4.10) passed to the limit, the statement on kernels of the derived duality of Nekovář (2006) and Lim (2012); for `T = ℤ_p(i)` its sequence (d) is the étale wild kernel sequence of Kolster–Movahhedi (2000). Rests on README §D7.6a and the three texts read.

## Not verifiable

- Nekovář, *Selmer complexes*, Proposition 5.4.3 (i): not opened; read only as Lim's introduction quotes it, which is how §D7.6a cites it.
- The pull request's description beyond the point where its quotation was cut: not read, so whether it says elsewhere that this roadmap gains §D7.6a (one section, nothing removed, no new supplier, `Suggested.lean` unchanged) was not checked.

## Source issues

- none

## For the human reviewers

- none
