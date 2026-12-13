# Review of ProductsOfSubspaces (pull request #5536 at dd27355)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired: §2.2 now states the linear Kneser inequality for every field extension, with the saturation and kernel route of Bachoc, Serra and Zémor checked step by step against their text, and `Suggested.lean` states the three headline bounds and elaborates. Every statement, proof step and Check was recomputed and is correct. There is one small correction (the field property of the kernels needs the linear functional to vary) and two format notes, none blocking. Three points are left for the human reviewers: the preprint [H], the linked formalization [L], and the link called "Author's copy" for [HLX].

## C01 — The duality of §2.2 is set up with one chosen functional, but the field property of the later kernels is proved by changing it

An implementer who fixes `ℓ` once, as "Choose a nonzero linear functional `ℓ : M → K`" (§2.2, line 145) asks, cannot carry out the step "the field property" for the successive kernels (line 171) by the cited route. In [BSZ, Proposition 21] the argument supposes `xFᵢS ⊄ FᵢS` and then picks a functional vanishing on `FᵢS` and not on `xFᵢS`, with duality taken for that functional (BSZ lines 446–453; the remark after the proof, BSZ lines 464–467, says the freedom is essential). This is consistent because boundaries, saturation and the kernels do not depend on the functional: a kernel is finite-dimensional and saturated, and `X★★ = sat(X)` for every choice.

The smallest change: say in the duality paragraph that the statements hold for every nonzero functional and that boundary, saturation and kernels are independent of it, and in the kernel paragraph that the field property uses a functional chosen to vanish on `FᵢS`.

## N01 — "A space of least dimension with this boundary" does not say among which spaces

In the kernel paragraph of §2.2 (lines 160–162) the minimum is meant over the family fixed two paragraphs earlier, the saturated finite-dimensional spaces and their duals, and the boundary values are those of that family ([BSZ, §3]). Saying so there would remove the reading "among all subspaces of `M`", for which the stated properties are not what the source proves.

## N02 — The docstring of `prime_degree` gives the reason and not the statement

In `Suggested.lean` the docstring of `prime_degree` says which stabilizers occur; it would state the bound `min(d, dim A + dim B − 1) ≤ dim AB` for prime `d = [L : K]`.

## Earlier findings

- R01 of the previous review (Kneser inequality stated only for infinite `K` and finite separable `L/K`): repaired. §2.2 now reads "Prove the linear Kneser inequality for every extension `L/K`", cites [BSZ, Theorem 3], keeps the covering argument as the special case, and `kneser` takes `[FiniteDimensional K A] [FiniteDimensional K B]` only.
- R02 (no `Suggested.lean`): repaired. The file states `kneser`, `prime_degree` and `gain`; it elaborates with `sorry` as the only warning.
- N01 and N02 (LaTeX delimiters; the Lean block in the README): repaired. The README has no `$` and no Lean block.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `dim aA = dim A`, `(aA)B = a(AB)`, `max(dim A, dim B) ≤ dim AB`, `dim HA = [H:K]·dim_H span_H A` | lines `Kx`, `Ky`; `H = K`; `H = L`, `A ≠ 0` finite `L` | `K(xy)`: 1 = 1; `dim A = 1·dim A`; `d = d·1` | true | none |
| 1.2 `H(C)` = `C / C` = left order | `C = 0`; `C = F`; `C = F + Fα` in `𝔽₆₄`; infinite `L`, `C = span{1,t,t²}` | `L`; `F`; degree divides 4 and 6, contains `F`, not `L`: 2; `K` | true; `mem_leftOrder_iff` and `mem_div_iff_forall_mul_mem` both read `∀ m, x*m ∈ C` | none |
| 1.2 `H(C) = L ⇔ C ∈ {0, L}`; `[H(C):K]` divides `dim C` and `d` | `C = 0`; `C = L`; `C ≠ 0` | `C` is an `L`-subspace; `c·H(C) ⊆ C` gives finiteness, `C` an `H(C)`-space gives divisibility | true | none |
| 2.1 transform (sampled) | `dim A = 1`; first case; second case | `x/a ∈ K`, first case: `m ≤ [H(B):K]`, `b ≤ dim C`; `ua = y ∈ B`, `ux ∉ B`, `uA′ = uA ∩ B`, `dim A′ + dim B′ = m + b`, `A′B′ ⊆ AB` | true; needs no hypothesis on `K` or separability | none |
| 2.2 covering argument | `K` infinite, `L/K` finite separable | cover of `A` by the subspaces `{a : H·aB ⊆ C}`, finitely many `H`; one is `A`; `HC = C`, `[H:K] ≤ [H(C):K]` | true | none |
| 2.2 form of BSZ Theorem 3 | `dim S = 1`; `H(S) ≠ K`; all small products `= M`; remaining case | `dim T + 1 < 1 + dim T` false; `F = H(S)`; `F = M ⊋ K` as `dim S ≥ 2`; smallest kernel | equivalent to BSZ Theorem 3 (BSZ lines 75–84) | none |
| 2.2 saturation, boundary, duality | `X ⊆ sat X`, `sat(X)S = XS`; submodularity; `X★★`; `∂X★` | `∂ sat X = dim XS/sat X ≤ ∂X`; exact sequence gives equality with `XS ∩ YS`; `yS ⊆ (XS)⊥⊥ = XS`; `X★S ⊆ X⊥`, `dim X⊥/(XS)⊥ ≤ ∂X` | true; BSZ Prop. 5, Lemmas 9–11, 13 | C01 |
| 2.2 properness criterion | `∂X < dim S`, `x ∈ X ∩ Y`, `dim X ≤ dim Y★` | `dim XS/xS = dim X + ∂X − dim S < dim X ≤ dim Y★`; kernel `(X+Y)★ ≠ 0` | true; hypotheses equal BSZ Lemma 12 | none |
| 2.2 kernels and conclusion in `M` | `∂ sat T = 0`; `0 < ∂ sat T ≤ ∂T < dim S − 1` | zero boundary puts `S`, hence `M`, in the stabilizer: `sat T = M`, `ST = M`, excluded; kernel for the largest value lies in every kernel | true; BSZ Theorem 15, §4 | N01 |
| 2.2 return to `L` | `Tₜ = t⁻¹(T ∩ tM)`, complement `W` | `W ∩ tM = 0`, `dim ST ≥ dim STₜ + dim T − dim Tₜ`; `T = Σₜ (T ∩ tM)` | true | none |
| 2.2 base change to `E = H(C)` and Kneser | `A = B = F`; `A = B = span{1,t}` in `K(t)`; lines | `2[F:K] = [F:K] + [F:K]`; `2 + 2 = 3 + 1`, stabilizer `K`; `1 + 1 ≤ 1 + 1` | true, both Checks sharp | none |
| `kneser` (Lean) | elaborated; `simp`, `omega` | `sorry` only warning; `simp` no progress, `omega` fails | same generality as §2.2; not padding | none |
| 3.1 rounding; prime `d` (sampled) | `h = 1`; `h = d`; `m = b = 1` | `m + b − 1`; `d(1 + 1 − 1) = d`; `1 ≥ 1`; `(HA)(HB) = HC = C` | true; EKL lines 93–124 and 40–43 | none |
| `prime_degree` (Lean) | `m, b ≥ 1` | truncated subtraction exact; `simp` leaves goals | equals §3.1 | N02 |
| 3.2 generating factor (sampled) | `𝔽₂ ⊂ 𝔽₄ ⊂ 𝔽₆₄`, `A = F + Fα`, `B = F`; `m = 1`; `K(t)`, `A = B = span{1,t}` | `h = 2`: `2(2 + 1 − 1) = 4 = dim C`; `h = 1`: 5; `h = 3`: 6; `b + ⌈m/2⌉ = 4`; `m = 1` forces `L = K = AB`; `3 ≥ 2 + 1` | true; gain `≥ max(h, m − h) ≥ ⌈m/2⌉` | none |
| `gain` (Lean) | infinite `L`; `simp` | `A*B ≠ ⊤` automatic; `(m+1)/2 = ⌈m/2⌉`; `simp` no progress | equals §3.2 | none |
| Summary and description | prime degree; degree six | `min(d, m + b − 1)`; `4, 2, 4` with `AB = A` | agree with the layers and the head | none |

- Downstream use: gain bound of §3.2 (the statement [H] uses, README Scope), 5 clauses: `1 ∈ A` → Mathlib membership; `K(A) = L` → `IntermediateField.adjoin`; `B ≠ 0`, `AB ≠ L` → `Submodule` product; finite dimension → `FiniteDimensional` instances; conclusion → `Module.finrank`. Stated as `gain`.
- Downstream use: linear Kneser inequality of §2.2, 4 clauses: `A`, `B` nonzero finite-dimensional → `Submodule K L` with instances; `AB` → `Submodule.mul`; stabilizer → `Submodule.div`; degree → `Module.finrank`. Stated as `kneser`.
- Source locators checked against the text: 11 of 14 (BSZ Theorem 3 twice, §2, Lemma 12, §3, Theorem 15, Propositions 20–22, §4; EKL Theorem 3.1, proof of Theorem 1.1 in §3, §1); HLX Lemma 2.1, HLX Theorem 2.4 and H Lemma 4 not read.
- Library declarations opened at the pin (19): Mathlib `Submodule.span_mul_span`, `mul_le`, `mem_div_iff_forall_mul_mem`, `le_div_iff_mul_le` (`Algebra/Algebra/Operations.lean`), `Submodule.FG.mul`, `Module.finrank_mul_finrank`, `Submodule.finrank_sup_add_finrank_inf_eq`, `Submodule.submoduleOf`, `LinearMap.BilinForm.orthogonal`, `Subalgebra.toIntermediateField`, `Field.exists_primitive_element`, `Field.finite_intermediateField_of_exists_primitive_element`, `Subspace.exists_eq_top_of_iUnion_eq_univ`; Tau Ceti `Submodule.mul_map_mulLeft`, `leftOrder`, `mem_leftOrder_iff`, `le_leftOrder_iff`, `leftOrder_smul`, `pointwise_smul_eq_of_le`. All exist in the files the README names.
- Duplication: no linear Kneser theorem and no stabilizer field of a subspace in the pinned Mathlib or Tau Ceti, on main or in an open roadmap (searched by object). No cross-roadmap supplier citation, so no table of supplier citations; FourierAnalyticAdditiveCombinatorics is named as a scope boundary only and is on main.
- Overlap check: read ConsecutiveCubeLayers, TameSzpiro, RadicalPairs, PrimeProductIntervals, FourierAnalyticAdditiveCombinatorics; nothing shared.
- Dependency check output: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the folder: none. The automatic checks all passed on this head.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning; the three elaborated types were compared with §2.2, §3.1 and §3.2 and no binder is lost; one-tactic probes close none of the three.
- Source independence: 7 passages compared with 2 sources (BSZ, EKL), none shared beyond formulas; largest share BSZ, 8 of 14 locators; contents compared with BSZ (4 sections): independent, the layers do not correspond to its sections; inside §2.2 the proof route runs boundary and duality, kernels, ambient field as its §§2–4 do, an order the dependencies force. HLX and H could not be read.
- Research link: §2.2 is the theorem of Hou, Leung and Xiang (2002) in the generality of Bachoc, Serra and Zémor (2018), who proved Hou's conjecture; §3.1 is the lower bound of Eliahou, Kervaire and Lecouvey (2008); §3.2 is used by Henriksson's preprint [H]. Rests on BSZ and EKL as read and on the README's references.

## Not verifiable

- [HLX] Lemma 2.1 and Theorem 2.4: the DOI resolves only to a paywalled page, and the linked copy is on a host that could not be shown to be an author's page; the theorem's statement was read as quoted in EKL Theorem 3.1 and BSZ Theorem 2, the two numbers were not. The transform of §2.1 was verified from the README's own argument.
- [H] Lemma 4, pp. 2–3: the Zenodo record is on a host the sources service does not classify; the bounds of §3.2 were verified from the README's derivation.

## Source issues

- none

## For the human reviewers

- Scope: the only source for §3.2 is [H], a Zenodo preprint dated 12 December 2026 by the pull request's author, which the README says credits an AI model for the main contributions to its proof. §§2.2 and 3.1 rest on refereed papers.
- Licence: [L] is the author's own repository; its licence file at the cited commit is CC BY 4.0. `Suggested.lean` shares the names `kneser` and `gain` and the binders `h1`, `hgen` with its `Solution.lean`; the statements differ (arbitrary extension here, subfields of a number field over `ℚ` there).
- Licence: the README links an "Author's copy" of [HLX] on a university-hosted file URL that names no author; whether that copy is an author's own posting could not be settled.
- Not tested: wording and arrangement were not compared with [HLX] or [H], whose texts could not be read.
