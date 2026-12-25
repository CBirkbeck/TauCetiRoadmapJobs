# Review of BarnesWallLattices (pull request #3380 at 4bd02d2)

**Verdict:** accepted

**Summary.** Accepted: no finding. The change since the head last reviewed adds no statement: it credits three further public Lean developments beside the one already described, adds one sentence of credit to each of 1.1, 1.3, 1.4 and 1.5, and sets `core = true`. Every new sentence was checked against the named files of those repositories at the commits the pull request's description gives, and the comparisons of models (indexing, scaling by `φ⁻ⁿ`, the two notions of dual, the parity `l = n + 1`) were recomputed; all hold. There is one small correction and one format note, neither blocking; one fact about licences is recorded for the human reviewers.

## C01 — The README's claims about four repositories name no commit

The paragraph "Prior formalization" of Scope and ownership (README lines 428–485) says what four public repositories prove, that none has a `sorry`, and what they lack ("none of the four has the affine symmetries of 2.1, …"). Such sentences are true of a repository at a commit only; the earlier text gave one ("read at commit `487d55985d`") and this head removed it, so a reader a year on cannot tell which state of each repository was read, and a later commit can make "does not have" false. The pull request's description already gives the four commits (`704d409a`, `c35046c6`, `8b31ad79`, `6bb031d7`), at which I confirmed the sentences. Adding each commit to its bullet, as the earlier text did, would make them checkable.

## N01 — Stray runs of spaces inside two code spans

In the small-radii step of 3.3 (README lines 339–340) the radii still read `1/2 −   δ` and `1/2 −   ε` with three spaces; a single space is meant. (The third instance, in the prior-formalization paragraph, is gone.)

## Previous findings

- The previous report (of `4c04b14`) had no finding (R-numbered remark) and no small correction.
- N01 (format note) — partly repaired: `⊆ ℚ^(2^l)` now has one space; `1/2 −   δ` and `1/2 −   ε` in 3.3 are unchanged. Written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1, new sentence: formal-papers-2026 proves it "for the same lattice on recursively indexed coordinates" | `n = 1`: columns of `[[1, 0], [1, φ]]`, left summand ↔ first coordinate `0` | columns `(1, 1)` and `(0, φ)` = `bwGenerator 1 ∅`, `bwGenerator 1 {0}`; their theorem reads `v = Sum.elim u (u + φ•w)`, i.e. `(u, u + φv)` | true | none |
| 1.3, new sentence: first claim proved in a rescaled model (`(1 − i)ⁿ ⟨u, v⟩ ∈ ℤ[i]`) | `u = w/φⁿ`, `v = z/φⁿ`; `n = 1`, `w = z = (1, 1)` | `⟨u, v⟩ = h(w, z)/2ⁿ`; `(1 − i)ⁿ/2ⁿ = φ⁻ⁿ` since `2 = (1 − i)φ`; `n = 1`: `(1 − i)·2/2 = 1 − i`, and `h/φ = 2/φ = 1 − i` | true; the norm claim is indeed not in that file | none |
| 1.4, new sentence: lower bound in the rescaled model is `‖v‖ ≥ 1` | minimum of `φ⁻ⁿ BW_n` | `2ⁿ / |φ|^(2n) = 2ⁿ/2ⁿ = 1` | true | none |
| 1.5, new sentence and Scope bullet: the Hermitian `ℤ[i]`-dual equals the dual for `Re h`, "because `Re h(iy, w) = −Im h(y, w)`" | `y = 1`, `w = i` at `n = 0`, with `h(w, z) = Σ w conj z` | `h(y, w) = −i`, `Im = −1`; `h(iy, w) = i·(−i) = 1`, `Re = 1 = −(−1)` | true; sign right for the README's convention | none |
| Scope: formal-papers-2025's lattice "is `φ⁻ⁿ BW_n` after complementing every coordinate" | `n = 1` | `φ⁻¹ BW_1 = span{(1, 1)/φ, (0, 1)}`; complemented: `(1, 1)/φ` and `(1, 0)` = `(1+i)⁻¹(|0⟩+|1⟩)` and `|0⟩` | true | none |
| Scope: formal-papers-2026's dual result "is weaker than 1.5" | `φ⁻ⁿ` as scalar | `φ⁻ⁿ = 2^(−n/2)·e^(−iπn/4)`: a scaling by `2^(−n/2)` times one specific unitary; their statement leaves the unitary a named map `dualUnitaryVec` that is not the scalar | true | none |
| Scope: trureturing's result "is the even unimodularity for even `n ≥ 2` that follows from 1.3 and 1.5" | `l = 3`, `n = 2` | `l` odd ↔ `n` even, `l ≥ 3` ↔ `n ≥ 2`; `n = 2`: form `Re h/2`, `det = 2⁸/2⁸ = 1` (1.2), norms `4 ∣ ‖w‖²` so `‖w‖²/2` even (1.3) | true | none |
| Scope: `ketTilde_linearIndependent` "gives the independence half of 1.2" | `ℂ`-independent `g_S` | `Σ (a_S + i b_S) g_S = 0` with `a, b` real forces `a_S = b_S = 0`: the `2N` vectors `g_S, i g_S` are `ℝ`-independent | true | none |

The rows for the eleven statements themselves stand as in the previous review, of `4c04b14`: the diff changes none of them, and `Suggested.lean` is unchanged.

- Repository files read at the commits of the pull request's description (9 files, 5780 lines, no `sorry` in any): formal-papers-2026 `LatticeEquivalence.lean` (`barnesWallGenerator`, line 593), `DualDistance.lean` (`mem_barnesWallLattice_succ_iff` 201, `two_pow_le_gaussianVecNormSq_of_mem_barnesWallLattice` 221, `exists_mem_barnesWallLattice_gaussianVecNormSq_eq_two_pow` 309, `mem_barnesWallDualLattice_iff` 795), `CodeDistance.lean` (`barnesWallDualLattice_eq_scaled_unitary_image` 257); formal-papers-2025 `Defs.lean` (`ketTilde` 864, `barnesWallLattice` 874, `bwCliffordGroup` 204), `BarnesWall.lean` (`ketTilde_linearIndependent` 247, `mem_barnesWallLattice_iff_dual` 353, `one_sub_I_pow_mul_inner_mem_gaussianInt` 381, `bwCliffordGroup_mapsTo_barnesWallLattice` 739, `norm_ge_one_of_mem_barnesWallLattice` 944); trureturing `TensorGram.lean` (`gram_diagonal_even` 292), `TensorGramDet.lean` (`gram_det_one` 115), `Rank128Lattice.lean`; formal-math `BWGroup.lean` (`isExtraspecial_pauli` 121, `two_modular` 255, `unimodular` 265, `even_unimodular_three` 271). Each statement is as the README describes it.
- Source locators: none added or changed; the 16 of the previous review stand.
- Cross-roadmap citations: none are made; no changed section cites another roadmap, so no citation table is owed. No other roadmap on main or at an open head mentions Barnes–Wall lattices (searched at this index).
- Overlap check: read OddUnimodularLatticesAndShadows, SphericalCodesAndKissingNumbers, LatticePackingsAndPerfectForms; nothing shared.
- Dependency check: `depcheck: 138 roadmaps, 677 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. The pull request changes nothing outside the roadmap folder against its merge base.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (11, one per theorem). Automatic checks: all passed on this head. `metadata.toml` now has `core = true` under `math.MG`.
- The pull request's title and description were read against this head: the four developments, their commits, `core = true`, the import list and the counts (11 theorems, 4 definitions) agree with the files; nothing to correct.
- Filed text: none found.

Source independence: changed passages only; 5 passages (the new sentences of 1.1, 1.3, 1.4, 1.5 and the prior-formalization paragraph) compared with the 2 sources and with the 9 repository files, none shared (the passages describe Lean files and quote only declaration names); largest share Grigorescu–Peikert, 13 of 16 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 3 states the combinatorial theorems of Grigorescu–Peikert (2012) on list decoding Barnes–Wall lattices; Layers 1 and 2 are the invariants and symmetries studied by Barnes–Wall (1959) and Nebe–Rains–Sloane (2001). Rests on the README's references and both sources as read.

Scope: mainstream mathematics — headline targets are stated in Grigorescu–Peikert, Computational Complexity 26 (2017) 365–392 (and IEEE CCC 2012, 316–325), and Nebe–Rains–Sloane, Designs, Codes and Cryptography 24 (2001) 99–122; both venues verified in Crossref's records. No cited author or repository owner matches the pull request's author. The lowest rung rests on Tau Ceti's integral lattices and `E₈`.

## Filed text

Filed text: none found.

## Not verifiable

- That the first two developments lack the Gram determinant `2^(n·2ⁿ)` and the norm divisibility, and that none of the four has affine symmetries, an `E₈` isometry or list bounds, was checked only in the files the README names (no theorem about a determinant of the lattice or about lists occurs in them), not in the rest of each repository.
- The Lean version stated for formal-math (4.34.1) and the licence lines (Apache-2.0) of the four repositories were not opened.
- Barnes–Wall (1959) is cited only through the two sources and was not read.

## Source issues

- none

## For the human reviewers

- **Licence.** The README credits four Apache-2.0 Lean developments. `Suggested.lean`'s `mem_barnesWall_succ_iff` states the same theorem as formal-papers-2026's `mem_barnesWallLattice_succ_iff` (`DualDistance.lean`), on other carriers (`Fin.cons` and a `Submodule`, against `Sum.elim` and a `Set`); no other declaration is close.
- **Core key.** `metadata.toml` sets `core = true` (topic `math.MG`): Layers 1 and 2 are lattice geometry; Layer 3 bounds the number of lattice points in balls, results published as list decoding (coding theory, which by itself leaves the key out).
