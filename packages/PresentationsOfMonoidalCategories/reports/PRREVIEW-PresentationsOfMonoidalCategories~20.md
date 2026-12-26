# Review of PresentationsOfMonoidalCategories (pull request #7930 at 9b8dc5c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 209 changed lines since `19322f3`. Accepted: this head repairs the one finding and both small corrections of the previous review, and I found no new finding, small correction or format note. Part (a) of 3.7 is now a statement about `Aut(N)` (the fusion matrices `N_a` and `N_{σa}` are conjugate by one permutation, and duals go to duals) instead of a search procedure. I recomputed it together with the statements and Checks of 3.5, 3.6 and 3.8, read the new source locators in EGNO and Kitaev, and read the three cited sections of ClassicalArithmeticCompletion on `main`. Nothing is left for a human to decide beyond the final approval.

## Previous findings

- R01 (3.7 (a) was a search procedure) — repaired. Part (a) now reads "Invariants. For `a ∈ ι` let `N_a` be the matrix `(N_{ab}^c)_{b,c}` … `N_{σa}` is `N_a` with its rows and its columns permuted by `σ`", with the consequence for the trace, the characteristic polynomial and the sum of the entries, and for duals. The enumeration, its pruning sentence and its correctness claim are gone; the first Check now computes with (a) ("`N_a` has trace 0 and `N_b` has trace 1, so `Aut(N)` is trivial"), and the description says "states the invariants they preserve".
- C01 (supplier contracts) — repaired. `## Exact supplier contracts` has "### From ClassicalArithmeticCompletion" with §§3.40, 3.22 and 3.24 and what is used of each, and a Mathlib entry "Hermitian forms (3.8)" naming `StarRing`, `Matrix.conjTranspose`, `Matrix.IsHermitian` and `Matrix.PosDef`.
- C02 (sources of 3.5–3.8) — repaired. 3.5, 3.6 and 3.7 each say "No source is cited for" their lettered statements; 3.5 cites [Kitaev] §E.6.1, (239)–(242) for the gauge; the `ℤ/5` Check of 3.7 cites [EGNO] (2.31), Prop. 2.6.1 (iii) and Ex. 2.6.4; 3.8 opens with [EGNO] Remark 9.4.7, pp. 283–284, and says that the statements over `k` have no source.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.7 (a) conjugacy of `N_a`, `N_{σa}` | general `σ`; labels `u, a, b` with `a² = b`, `ba = a`, `ab = b² = 0` | `N_{σa}[σb,σc] = N_{σa,σb}^{σc} = N_{ab}^c`; diagonal of `N_a`: `0,0,0`; of `N_b`: `0,1,0`; traces 0, 1 | True; `Aut(N)` trivial | none |
| 3.7 (a) duals | `b` with `N_{σa,b}^u ≠ 0` | `N_{σa,b}^u = N_{a,σ⁻¹b}^u`, nonzero iff `σ⁻¹b = ā` | True | none |
| 3.7 Check, non-associative rules | `(aa)a`, `a(aa)` | `ba = a`; `ab = 0` | True | none |
| 3.7 Checks, `Aut(N)` | Fibonacci; `(ℤ/2)²` | two labels with `u` fixed: trivial; `GL₂(𝔽₂)`, order 6 | True | none |
| 3.7 `ℤ/5` Check | `R ⊇ μ₅`, `m = 2`, `m = −1` | `H³(ℤ/5, Rˣ) = Rˣ[5]`, order 5; `m` acts by `m²`: `4`, `1`; `4[ω] ≠ [ω]` | True; EGNO (2.31), Ex. 2.6.4 | none |
| 3.5 (a) substitution | `x∘A = c`, `y = x∘P⁻¹` | `y∘D = c∘Q`; `c'_j = ∏_k c_k^{Q_{kj}}`; `A = (1 1)`, `Q` second column `(−1,1)`: `c'_2 = −1` | True | none |
| 3.5 (a) torsor | `x² = 1` in `ℝˣ`; characteristic 2 | `{±1}`; `(x−1)² = 0`, so `{1}`; `Hom(ℤ/2, M) = M[2]` | True | none |
| 3.5 `C₂ × C₂` Check | `t = x(g)y(h)` | `δt = 2x(g)y(l)(x(h) − y(h))`; exponents at `(g,g,h), (g,h,g), (h,g,g)`: `1, 0, 0`; on `δβ`: `(β(g,h)/β(h,g))²` | True | none |
| 3.5 Fibonacci Check | entry `[(1,0,0),(τ,0,0)]` | `G_L = g^{ττ}_1`, `G_R = (g^{ττ}_τ)²`; symmetry needs `(g_1 g_τ⁻²)² = φ` | True | none |
| 3.5 (c) normal forms | gauge between two normal forms on `S` | fixes the entries of `S`, so lies in `Hom(coker A_S, Rˣ)`; trivial on the rest gives equality | True | none |
| 3.6 (a) | Fibonacci block; `F = 1`, `G_L = [[1,1],[1,2]]` | row `(a², a)`, `φ⁻² + φ⁻¹ = 1`; `F̄' = [[2,−1],[−1,1]]`, `p[1,1]`: 1, then 2 | True | none |
| 3.6 (b) | `[[1,1],[1,2]]`, `[[1,1],[1,3]]` | closed walk products `(1/1)(2/1) = 2` and `3` | True | none |
| 3.8 (a) | gauge `g` | `F'H'_R F'^* = G_L F H_R F^* G_L^* = H'_L` | True | none |
| 3.8 (b) | `ℚ(i)`, `ℚ`; `diag(2,2)`, `diag(3,3)` | `2 = (1+i)(1−i)`; `hhᵀ = diag(2,2)` for `h = [[1,1],[1,−1]]`; `3 ≠ p² + q²` | True | none |
| 3.8 Fibonacci, Yang–Lee Checks | block `τττ → τ`, `H_R = diag(h_1, h_τ²)` | entries `a²(h_1 + h_τ²)`, `ah_1 − a²h_τ²`, `h_1 + a²h_τ²`; all give `h_1 = ah_τ²`; `N(φ⁻¹) = −1`; `−φ < 0` | True | none |
| 3.8 `ℤ/4` Check | `t(3) = −1` | `H_L = t(a)t(b)t(c)/t(d) = H_R`; entries `1` at `(1,1)`, `−1` at `(1,2)` | True | none |
| 3.8 (c) | minors of a Hermitian matrix; `ℚ(√2)` | minors fixed by `*`, positive under `ε`; `LDL^*` over `k`; both embeddings real, so no `ε` | True | none |
| Layer 4 Dependencies | *Needs:* of 4.1–4.4 | 4.1: 1.2; 4.2: 4.1 and Layer 2; 4.3: 4.1, 3.3; 4.4: 4.1, 1.4 | Agrees; editorial | none |
| Sample 3.5 (gauge) | Kitaev §E.6.1 | (239)–(242) on pp. 90–91 (Kitaev2006 lines 5190–5228) | Locator holds | none |
| Sample 3.7 | EGNO §2.6 | (2.31) and start of Prop. 2.6.1 on p. 33; (iii) and Ex. 2.6.4 on p. 34 (EGNO2015 lines 2064–2111) | Locator holds | none |
| Sample 3.8 | EGNO Remark 9.4.7 | begins p. 283, ends p. 284 (EGNO2015 line 14309); `k = ℂ`, as the README says | Locator holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.5 | ClassicalArithmeticCompletion §3.40 | yes, main | yes | any `m × n` integer matrix, `P ∈ GL_m(ℤ)`, `Q ∈ GL_n(ℤ)`, positive chain; indexed from 0 there |
| 3.5 | ClassicalArithmeticCompletion §3.22 | yes, main | yes | `r` and the invariant factors do not depend on the decomposition |
| 3.5 | ClassicalArithmeticCompletion §3.24 | yes, main | yes | `ℤᵐ/Aℤⁿ ≅ ⊕ ℤ/d_i ⊕ ℤ^{m−r}` induced by `P`, which gives `Hom(coker A, M)` |

- Source locators checked against the text: 7 (Kitaev (239)–(242) with §E.6.1; EGNO (2.31), Prop. 2.6.1 with its part (iii), Ex. 2.6.4, Remark 9.4.7). Of the seeded sample, 3.5–3.8 lie in changed text; 3.6 cites no source. The other sampled sections are untouched and unaffected.
- Library declarations opened at the pin: Mathlib `Matrix.PosDef` (`LinearAlgebra/Matrix/PosDef.lean`), `Matrix.IsHermitian` (`LinearAlgebra/Matrix/Hermitian.lean`), `Matrix.conjTranspose` (`LinearAlgebra/Matrix/ConjTranspose.lean`), `StarRing` (`Algebra/Star/Basic.lean`). The pinned Tau Ceti `CategoryTheory/Monoidal/FSymbols/` has no gauge test, `Aut(N)` or unitary data.
- Record of the roadmap: no layer or item of the README at the merge base is removed, renumbered or retitled; five headings are added (3.5–3.8 and the supplier entry).
- Automatic checks: all passed. Dependency check: `depcheck: 153 roadmaps, 788 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 19322f3f9c5b (CYCLE, UNRESOLVED and HELD block)`. Citation signs: `signs: 0 problem(s)`. Nothing changes outside the folder but the pull request's own fingerprint record.
- Lean: `Suggested.lean` is unchanged by the pull request and elaborates with five `sorry` warnings only. The change adds no headline that has a statement over existing carriers: the gauge action, `Aut(N)` and form families are README targets with no carrier at the pins.
- Fingerprints: 34 units, all recorded `editorial`. Their text changes only through the overview's guide sentence and the Dependencies paragraphs of Layers 3 and 4, and the new Layer 4 paragraph agrees with the *Needs:* lines of 4.1–4.4, so no unit requires more or loses a result. `metadata.toml` has `core = true`.
- Pull request text: title and description agree with this head (3.5–3.8 added, 3.7 by invariants, the supplier contracts, the sources, Layer 4's Dependencies, the other open revision of this roadmap).
- Filed text: none found.

Overlap check: read OcneanuRigidity, PivotalSpherical, ConcreteFusionCategories; nothing shared. OcneanuRigidity and PivotalSpherical leave unitary structures out of their scope, and PivotalSpherical's pseudo-unitarity is a different notion (it agrees with the Yang–Lee Check of 3.8). The other open revision of this roadmap adds 1.5, 2.5, 2.6, 4.5–4.8 and Layer 7, none of the ids added here; the two conflict textually and the description says whichever merges second is rebased.

Source independence: changed passages only; 5 passages compared with 2 sources (3.5 (b) and the gauge of Kitaev (239)–(242); the `ℤ/5` Check of 3.7 with EGNO (2.31), Prop. 2.6.1 and Ex. 2.6.4; the opening of 3.8 with EGNO Remark 9.4.7), none shared beyond a four-word run of standard terms; largest share Kitaev, 17 of 29 bracketed citations; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: 3.5–3.7 turn the classification up to gauge and relabeling (Kitaev 2006, §E.6.1; EGNO 2015, §4.10 and Proposition 2.6.1) into explicit tests and say which fusion-rule symmetries are realized (EGNO, Example 2.6.4); 3.8 gives coordinates for unitary fusion categories (EGNO, Remark 9.4.7). Rests on the README and the sources read.

Scope: mainstream mathematics — the additions rest on Kitaev, Annals of Physics 321 (2006) 2–111 (verified on the arXiv abstract page), and EGNO, AMS Mathematical Surveys and Monographs 205 (2015) (verified in the text), with the Smith normal form from ClassicalArithmeticCompletion; no cited work is the author's.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
