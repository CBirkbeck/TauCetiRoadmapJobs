# Review of ProductsOfSubspaces (pull request #5536 at df43ac8)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. The linear Kneser theorem of §2.2, and with it Layer 3, is stated only for a finite separable extension of an infinite field, which is narrower than the theorem the README cites (no infinite base field, no finite degree) and than the published theorem with no separability hypothesis; and the folder has no `Suggested.lean`, although all three headline theorems can be stated against the pinned Mathlib. Every statement, proof route and Check that is in the README was recomputed and is correct under its stated hypotheses. There are two format notes, and three points for the human reviewers about the unpublished preprint [H] and the linked formalization.

## R01 (P2) — The linear Kneser inequality is stated for infinite `K` and finite separable `L/K`, which is narrower than the theorem it cites and than what is known

A library built from §2.2 would not cover finite fields, transcendental extensions or inseparable ones, although the theorem holds in all three; the restriction comes from the route of §2.2, not from the mathematics. The Conventions (lines 30 and 36) fix a finite extension and assume in Layers 2 and 3 "that $K$ is infinite and $L/K$ is separable". The theorem cited at line 100, as [EKL, Theorem 3.1] states it with attribution to Hou, Leung and Xiang, is for an arbitrary field extension in which every algebraic element of `L` is separable over `K`, and nonzero finite-dimensional `A`, `B`: there is no hypothesis that `K` is infinite or that `L/K` is finite. So `K = 𝔽_q`, `L = 𝔽_{q^d}` and `K = ℚ`, `L = ℚ(t)` are inside the cited theorem and outside §2.2. The separability hypothesis is not needed either: Bachoc, Serra and Zémor, *Revisiting Kneser's theorem for field extensions* (arXiv:1510.01354), Theorem 3 and the paragraph before it, prove the inequality for every field extension, settling the conjecture recorded as [EKL, Conjecture 8.1]. The two hypotheses are used only by the covering argument of §2.2 (finitely many intermediate fields, and a finite cover of a space over an infinite field); the transform of §2.1 as written uses neither.

The smallest change: state §2.2 for an arbitrary field extension `L/K` and nonzero finite-dimensional subspaces `A`, `B`, with no hypothesis on `K` and none of separability, citing Bachoc–Serra–Zémor, Theorem 3 beside [HLX] and [EKL], and say that the covering route of §2.2 proves the case of an infinite base field and a finite separable extension, the remaining cases going by the cited proof. The Lean statement then takes `[FiniteDimensional K A] [FiniteDimensional K B]` in place of the three instance hypotheses (it elaborates in that form; the stabilizer of a nonzero finite-dimensional `C` is still a finite-dimensional subfield, so §1.2 needs only that reading). §§3.1 and 3.2 use nothing but §2.2 and follow at the same generality, the minimum of §3.1 being over the degrees of the finite-dimensional intermediate fields, as in [EKL, §1]; drop the standing hypotheses from the Conventions and the Summary accordingly.

## R02 (P2) — The folder has no `Suggested.lean`, and the three headline theorems are statable at the pins

The acceptance test of the roadmap is missing: the only formal statement is the `example` inside the README at §2.2 (lines 113–123), which no build checks, and the prime-degree bound of §3.1 and the gain `dim AB ≥ dim B + ⌈dim A / 2⌉` of §3.2 have no formal statement at all. All three are statable with Mathlib alone. The following, with imports of `Mathlib.Algebra.Algebra.Operations`, `Mathlib.FieldTheory.Separable`, `Mathlib.FieldTheory.IntermediateField.Adjoin.Defs`, `Mathlib.LinearAlgebra.FiniteDimensional.Defs` and `Mathlib.LinearAlgebra.Dimension.Finrank`, elaborates at the pin with `sorry` as the only warning (shown with the README's present hypotheses, abbreviated `[…]`; after R01 they shrink):

```lean
theorem prime_degree […] (hd : (Module.finrank K L).Prime)
    (A B : Submodule K L) (hA : A ≠ ⊥) (hB : B ≠ ⊥) :
    min (Module.finrank K L) (Module.finrank K A + Module.finrank K B - 1) ≤
      Module.finrank K (A * B : Submodule K L) := by sorry

theorem gain […] (A B : Submodule K L) (h1 : (1 : L) ∈ A)
    (hgen : IntermediateField.adjoin K (A : Set L) = ⊤) (hB : B ≠ ⊥)
    (hC : A * B ≠ ⊤) :
    Module.finrank K B + (Module.finrank K A + 1) / 2 ≤
      Module.finrank K (A * B : Submodule K L) := by sorry
```

The smallest change: add `TauCetiRoadmap/ProductsOfSubspaces/Suggested.lean` in the namespace `TauCetiRoadmap.ProductsOfSubspaces`, with a module docstring, those imports, and the three theorems (the inequality of §2.2 as the README block has it, as a `theorem` with a docstring, and the two above), and let the sentence of the Conventions "The Lean block in §2.2 gives a suggested statement" point to that file. The truncated subtraction in `prime_degree` is harmless because `A` and `B` are nonzero; the additive form the Conventions ask for is equally good.

## N01 — Mathematics is written with LaTeX delimiters

The README writes its mathematics with `$…$` and `$$…$$` throughout (from line 3 on). The house style is Unicode, with ASCII in code spans and displays as indented code blocks.

## N02 — The README's Lean block imports all of Mathlib and states the theorem as an `example`

Once the statement lives in `Suggested.lean` (R02) the block at lines 113–123 can go or shrink to the statement; `open scoped Pointwise` is not what provides the product of submodules.

## Source issues

- none

## For the human reviewers

- Scope: the only source for §3.2 is [H], a Zenodo preprint dated 12 December 2026 by the pull request's author, which the README says credits an AI model for the main contributions to its proof. The argument of §3.2 is complete in the README and was checked there; §§2.2 and 3.1 rest on refereed papers.
- Licence: [H] (Zenodo) and [L] (the author's GitHub repository) could not be read through the project's sources service, and the licence of [L] was not read. The folder has no Lean file yet, so nothing could be compared with [L]; compare once `Suggested.lean` exists.
- Not tested: [HLX] is behind a paywall, so its Lemma 2.1 and Theorem 2.4 were checked only through the statements that [EKL, Theorem 3.1] and Bachoc–Serra–Zémor, Theorem 2 attribute to it; wording and arrangement were not compared with [HLX].

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `dim aA = dim A`, `(aA)B = a(AB)`, `dim A ≤ dim AB`, `dim HA = [H:K]·dim_H span_H A` | `B = 0`; `A = Kx`, `B = Ky`; `H = K`; `H = L` | `B=0`: `AB=0`, bound excluded by `B≠0`; lines: `K(xy)`, 1 = 1; `H=L`, `A≠0`: `d = d·1` | true | none |
| 1.2 stabilizer `C/C` | `C = 0`; `C = L`; `C = F`; `C = F+Fα` in degree 6 | `0/0 = L` by `x·y ∈ 0` for no `y`; `L`; `F` (as `1 ∈ F`); degree divides 6 and 4, contains `F`, not `L`: 2 | true; Mathlib `x ∈ I / J ↔ ∀ y ∈ J, x*y ∈ I` | none |
| 1.2 `H(C)=L ⇔ C ∈ {0, L}`; degree divides `d` and `dim C` | `C=0`: `d ∣ 0`; `d = 1` | `C` is an `L`-subspace of `L`; `C` an `H(C)`-space | true | none |
| 2.1 transform | `dim A = 1`; `B = 0`; second case | `A=Ka`: `x/a ∈ K`, first case, `1 + b ≤ dim C + [H(B):K]`; `B=0`: `H=L`, `m ≤ d`; `a∈A'`, `x∉A'`, `uA' = uA∩B`, sum of dimensions kept | true; uses neither infinite `K` nor separability | R01 |
| 2.2 Kneser inequality | `A=B=F`; `A=B=L`; lines; `K=𝔽_q` (excluded by README, inside EKL 3.1) | `2[F:K] = [F:K]+[F:K]`; `2d = d+d`; `2 ≤ 1+1`; route fails for finite `K`, theorem holds | true as stated, narrower than cited | R01 |
| 2.2 Lean block | elaborated; `simp` | `sorry` only warning; `simp` makes no progress | not padding | R02 |
| 3.1 rounding; prime `d` | `h=1`; `h=d`; `m=b=1` | `m+b−1`; `d(1+1−1)=d`; `1 ≥ 1`; `(HA)(HB)=HAB=C` | true; EKL §3 gives the same bound | R01 (generality) |
| 3.2 generating factor | degree 6 example; `d=1`; `h` and `m−h` | `h=2`: `2(max(2,2)+1−1)=4 = dim C`; `h=1`: `max(2,4)+2−1=5 > 4`; `d=1` forces `C=L`; `max(h,m−h) ≥ ⌈m/2⌉` | true, Check sharp | R02 (statement absent) |
| Summary and description | prime degree; degree six | `min(d, m+b−1)`; `4,2,4` with `AB=A` | agree with layers | none |

- Downstream use: gain bound of §3.2 (the statement [H] uses, README Scope), 5 clauses: `1 ∈ A` → Mathlib membership; `K(A) = L` → `IntermediateField.adjoin`; `B ≠ 0`, `AB ≠ L` → `Submodule` product; conclusion → `Module.finrank`, natural division; standing hypotheses → instances (R01). Statable, absent from Lean (R02).
- Downstream use: linear Kneser inequality of §2.2, 4 clauses: `A`, `B` nonzero → `Submodule K L`; `AB` → `Submodule.mul`; stabilizer → `Submodule.div` (`mem_div_iff_forall_mul_mem`); degree → `Module.finrank`. Statable.
- Source locators checked against the text: 3 of 5 (EKL Theorem 3.1 at EKL line 88, EKL proof of Theorem 1.1 in §3 at EKL lines 93–124, the prime-degree value at EKL line 42); HLX Lemma 2.1 and Theorem 2.4 and H Lemma 4 not read.
- Library declarations opened at the pin (10): `Submodule.span_mul_span`, `Submodule.mul_le`, `Submodule.mem_div_iff_forall_mul_mem`, `Submodule.le_div_iff_mul_le` (`Mathlib/Algebra/Algebra/Operations.lean`), `LinearMap.mulLeft`, `Module.finrank_mul_finrank`, `Submodule.finrank_sup_add_finrank_inf_eq`, `Subspace.exists_eq_top_of_iUnion_eq_univ` (`Mathlib/GroupTheory/CosetCover.lean`), `Field.exists_primitive_element`, `Field.finite_intermediateField_of_exists_primitive_element`.
- Duplication: no linear Kneser theorem or stabilizer field of a subspace in the pinned Mathlib or Tau Ceti (search by object: `Submodule` division and products, "Kneser"); no roadmap on main or open states it. No cross-roadmap citations in the README, so there is no table of supplier citations; the README's mention of FourierAnalyticAdditiveCombinatorics is a scope boundary and that roadmap is on main.
- Overlap check: read ExpanderGraphsPartII, TameSzpiro, FourierAnalyticAdditiveCombinatorics; nothing shared.
- Dependency check output: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the folder: none.
- Elaboration: no `Suggested.lean` to build; a probe copy holding the README block and the three headline statements elaborates with `sorry` as the only warning.
- Source independence: 6 passages compared with 2 sources (EKL, Bachoc–Serra–Zémor), none shared beyond formulas; largest share HLX and EKL, 2 of 5 locators each; contents compared with EKL (8 sections; only §3.1 of the roadmap corresponds to its §3): independent; HLX could not be read.
- Research link: §2.2 is the theorem of Hou, Leung and Xiang (2002); §3.1 is the lower bound of Eliahou, Kervaire and Lecouvey (2008); Bachoc, Serra and Zémor (arXiv:1510.01354) removed separability; §3.2 is used by Henriksson's preprint [H]. Rests on the README's references and on EKL and Bachoc–Serra–Zémor as read.

## Not verifiable

- [HLX] Lemma 2.1 and Theorem 2.4: the DOI resolves only to a paywalled page; the theorem's statement was read as quoted in EKL Theorem 3.1 and Bachoc–Serra–Zémor Theorem 2, the theorem number and the transform of Lemma 2.1 were not.
- [H] Lemma 4: the Zenodo record is on a host the sources service does not classify; the bound of §3.2 was verified from the README's own derivation instead.
- [L]: not opened.
