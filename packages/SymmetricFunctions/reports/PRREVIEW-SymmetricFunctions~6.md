# Review of SymmetricFunctions (pull request #6060 at 4610b53)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 1263 changed lines since `04537b0`. Both findings of the previous review are repaired (the box formula is again stated over antitone maps with no roadmap import, and §1.7 no longer cites SymmetricPolynomialsAndBinaryForms), and every added or changed passage of `README.md` and `Suggested.lean` was read, computed on small cases and elaborated; the mathematics of the new statements is sound. Changes are needed for one finding, about the record and not about an identity: §5.2, a section of the roadmap on `main` that its own status page records as done, now hands its definitions and the fundamental theorem of P-partitions to a roadmap this pull request adds. There are two small corrections, one format note and one question; the humans are told that Stanley's second volume could not be read.

## R01 (P1) — §5.2 gives the definitions and the fundamental theorem of P-partitions, which it owns on `main`, to a roadmap this pull request adds

On `main`, §5.2 defines labelled posets, `(P, γ)`-partitions and linear extensions and has the item "Prove the fundamental theorem of P-partitions: the set of `(P, γ)`-partitions is the disjoint union, over the linear extensions w, of the sets of `(w, γ)`-partitions". `TauCetiRoadmap/SymmetricFunctions/STATUS.md` at this head says "§5.2 is done", and `PROGRESS.md` names the library theorem. The head replaces the definitions and that item by one sentence ending "are those of LabelledPosetsAndRankSelection §§1.1–1.2" (README line 1290), adds that roadmap to the *Needs:* line of §5.2, to the Dependencies of Layer 5 and to the supplier contracts, drops Stanley's first volume, §3.15, from the citations and the references, and writes in the scope section that labelled posets, linear extensions, `(P, γ)`-partitions and "their decomposition by linear extensions ... belong to LabelledPosetsAndRankSelection". LabelledPosetsAndRankSelection §§1.1–1.2 then plans the same objects again ("Define `LinExt P`, the predicate ...", "the fundamental lemma"). A completed item of a roadmap on `main` stays in its section with its statement, and a new roadmap cites the roadmap on `main` for what that one owns, not the reverse; as it stands, work the library has done under §5.2 is planned a second time under another name, §5.2 is reopened for it, and OrderAndChainPolytopes on `main`, which cites §5.2 for P-partitions, has to be repointed.

The smallest repair restores the item under its id: put back in §5.2 the definitions of `main` (labelled poset, `(P, γ)`-partition, linear extension with its descent composition) and the sentence proving the decomposition, with the citation of *Enumerative Combinatorics* 1, §3.15, and its reference entry. Everything the head adds to §5.2 can stay (the sum over one word, the quasisymmetry and compatibility of the components, the new Checks). Then remove LabelledPosetsAndRankSelection from the *Needs:* line of §5.2, from the Dependencies of Layer 5, from the opening overview and from the supplier contracts, and turn the scope sentence round: §5.2 owns these notions and the decomposition, and LabelledPosetsAndRankSelection §§1.1–1.2 cites SymmetricFunctions §5.2 for them and keeps what is new there (the translation from the order-reversing convention, the complementary labelling, the parametrisation of the cone of w). The sentence of the module docstring of `Suggested.lean` about "the labelled posets and linear extensions of LabelledPosetsAndRankSelection §1.1" changes with it.

## C01 — The description leaves out three things the change does to this roadmap

The bullet for SymmetricFunctions lists the new sections and the new supplier. It does not say that `Suggested.lean` loses `IsQuasisymmetric` and `isQuasisymmetric_of_isSymmetric` (now the library's `MvPolynomial.IsQuasisymmetric` and `MvPolynomial.IsSymmetric.isQuasisymmetric`, named in §5.1), that §2.2 gains the multiplication form of the rim-hook rule and §3.5 the size shift of the equivalence with rectangular tableaux, or that §5.2 hands definitions and a theorem to the new supplier. One sentence for each of the first two would do; after the repair of R01 the words "New supplier: LabelledPosetsAndRankSelection, for §5.2" go, and the opening sentence that each roadmap "leaves what existing roadmaps ... own to them" becomes true of §5.2.

## C02 — The locator "Adin and Roichman, §14.2" in §2.6 does not lead to the descents of a tableau

The *Source:* line of §2.6 (line 649) marks this locator as not checked. In the authors' arXiv version (arXiv:1408.4497v2) the descent set, descent number and major index of a standard tableau are Definition 10.4 in §10.2, "Statistics on tableaux" (`AdinRoichman` line 2597); section 2 is "Preliminaries" and has no descents. In the Handbook's numbering that is presumably §14.10.2, which I could not read. Cite "arXiv:1408.4497v2, §10.2, Definition 10.4", and add the arXiv number to the reference entry.

## N01 — Fifteen hidden comments `<!-- UNVERIFIED: ... -->` remain in the README

They mark locators nobody has checked (Comtet p. 207; Sagan §§3.11 and 4.8; Fulton §4.3; Macdonald I.2 (2.4)–(2.8), I.3 Examples 4 and 5, I.5 Example 13, the appendices; Kung–Rota–Yan p. 232; Bressoud, Chapter 1; Bergeron–Labelle–Leroux pp. 87 and 314; James–Kerber §§4.1–4.3 and 5.4; the second edition's Theorem A2.2.3). A reader of the rendered page sees the locators as settled. Check each and drop the comment, or cite the work without a locator.

## Questions for the author

- `PROGRESS.md` of this folder records that the library, after the pinned commit, proves Gessel's expansion for skew shapes in each finite alphabet (`TauCeti.skewSchurPoly_eq_sum_fundamentalQuasisymmetric`) and has `TauCeti.fundamentalQuasisymmetric`. That proof needs descents of standard skew tableaux. Does the library already define them, so that the new §2.6 should name those declarations and the new Lean statement of §5.3 is one the library has? At the pin none of these exist, so I could not compare.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| §1.4 added Check | three variables equal to 1 | `e = (3, 3, 1)`, `h_3 = 27 − 18 + 1 = 10 = C(5, 3)` | true |
| §1.6 kernels; Lean `cauchyKernel`, `coeff_cauchyKernel`, `killCompl_*` | `x_0 x_1 y_0 y_1`; `x_0² y_0²`; odd degree; `d = e = 1` | 2 matrices = `1 + 1`; 1 in `K`, 0 in `K′`; 0 = 0; `(1 − x_0 y_0)⁻¹`, `1 + x_0 y_0` | true |
| §1.7 `ω_d`, bases; Lean `finiteOmega_*`, `exists_basis_*` | `d = 2, k = 2`; `d = 1, k = 2`; `d = 1` degree 2 | `ω_2(e_1² − e_2) = h_1² − h_2 = e_2`; `ω_1(h_2) = x² ≠ 0`; only `(1,1)`, `e_1² = x²` | true; bounds needed |
| §2.2 `s_μ p_r` | `μ = (1)`, `r = 2` | `s_1 s_2 − s_1 s_11 = s_3 − s_111`; heights 0, 1 | true |
| §2.5 `s_ν h_μ`, `s_ν e_μ` | `ν = (1)`, `μ = (2)` | `s_3 + s_21`, `K = 1, 1, 0`; `s_21 + s_111` | true |
| §2.6 dichotomy; Lean `mem_skewDescents_iff_col_le` | both below and right; neither | cell `(r, col′)` would hold an entry strictly between i and `i + 1`; cell `(r′, col)` forces `T(c′) < T(c)` | exactly one holds |
| §2.6 transposition; Lean `skewDescents_transpose` | `(2,2)`; `n = 0, 1` | `{1}` and `{0, 2}`, majors `2 + 4 = 6 = 4·3/2`; `range (0 − 1) = ∅` | true |
| §2.6 Checks | `(2,1)/(1)` both fillings | one descent; none | true |
| §3.5 equivalence and size shift; Lean `exists_equiv_boundedSSYT_rect` | `a = 2, b = c = 1`; general | columns `0 1`, `0 2`, `1 2`, sums `1, 2, 3 = |π| + 1`; `T ≥ i`, `T ≤ c + i`, shift `b · C(a, 2) = n(λ)` | true |
| §3.5 box formula; Lean `sum_planePartition_mul_prod` | `a = b = c = 1`; `a = 0` | `(1 + q)·1 = [2]`; `1 · 1 = 1` | true; over antitone maps, as on `main` |
| §3.6 `m_μ(1ⁿ)`; Lean `eval_one_msymm_mul` | `(2,1), n = 3`; `μ = ∅` | `6 · 1 · 1 = 6`; `1 · n! · 1` | true |
| §3.6 content polynomial | `(2,1)`, `n = 1, 2, 3` | `X(X+1)(X−1)/3 = 0, 2, 8` | true |
| §3.6 Aitken | `(2,1)/(1)`; `μ = ∅` | `det [[1, 1/6], [0, 1]] = 1`, `2`; `1/2 − 1/6 = 1/3`, `3!/3 = 2`; wrong reading `5/6` | true |
| §3.6 `ex_q` | `h_2`, `e_2` | `(1−q)² t²/((1−q)(1−q²)) = t²/(1+q)`; `q t²/(1+q)` | true |
| §4.8 (sampled) | rotations of a square, `c = 2`; `S_2 ≀ S_2` | `16 + 2 + 4 + 2 = 24 = 4·6`; classes `1, 2, 3, 2` give `(p_1⁴ + 2 p_1² p_2 + 3 p_2² + 2 p_4)/8 = (h_2² + ψ_2 h_2)/2` | true |
| §5.1 (sampled) library names | at the pin | `MvPolynomial.IsQuasisymmetric`, `.aeval_snoc_zero`, `TauCeti.quasisymmetricSubalgebra`, `TauCeti.monomialQuasisymmetric` found | names exist |
| §5.2 (sampled) one word, expansion | `P = {r < s, r < t}`, labels `1, 0, 2`; antichain | words `1 0 2`, `1 2 0`, subsets `{1}`, `{2}`: `F_(1,2) + F_(2,1)`; sets `f(r) < f(s) ≤ f(t)`, `f(r) ≤ f(t) < f(s)` disjoint, cover; constant map once | true; see R01 |
| §5.3 (sampled) labelling of the route | cover down a column; along a row | label decreases, strict; increases, weak; word descends iff `i + 1` in a lower row | true |
| §5.3 added Check; Lean `skewSchurPoly_eq_sum_fundamentalQuasisymmetric` | `(2,1)/(1)` | `F_(1,1) + F_(2) = s_2 + s_11 = h_1²` | true |
| §5.6 | `n = 3`; `h_2`; `M_(2,1)` | ranks 4, 3; `⟨h_2, h_2⟩ = 1`, `⟨h_2, e_2⟩ = 0`; coordinates 1, 0 | true |
| §6.1 cycle type, normalizer | `k = m = 2`, v swap, `f = (1, swap)`; `|κ| = 1` | `0→3→1→2→0`, product the swap, part `2·2`; order 8 = normalizer of `⟨(0 1), (2 3)⟩`; both sides everything | true |
| §6.2 (sampled) character, base sum | D trivial, `dim M = 2`, swap; one cycle of length ℓ | trace 2, not 4; product map `|D|^(ℓ−1)`-to-one | true |
| `IsPlethysm`, `existsUnique_isPlethysm` | uniqueness; `P(p_n, 2 p_1)` | ring maps into torsion-free `Λ_ℤ` fixed by values on the `p_m`; `2 p_n` | determines plethysm |
| §6.3 Theorem A2.8 | `k = m = 2`; `m = 1` | `h_2[e_2] = s_22 + s_1111`, dimension `3 = 24/8`; `p_1[G] = G` | true |
| §6.4, Layer 6 Examples | `h_2[p_2]`; sum of four | `m_4 + m_22 = s_4 − s_31 + s_22`; dimensions `1+3+4+3+1 = 12 = 24/2` | true; hypotheses needed |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.4 | SchurWeyl §7.5 | yes, on `main` | yes | `Σ (−1)^i e_i h_(r−i) = δ_(r,0)` and Newton's recursion between the `e_r` and the `p_r`, both stated there |
| §1.6 | SchurWeyl §7.7 | yes, on `main` | yes | Δ against splitting the alphabet |
| §1.7 | SchurWeyl §7.5 | yes, on `main` | yes | stable ring, ω, specializations |
| §2.2 | SchurWeyl §§7.1, 7.2, 7.5, 7.7 | yes, on `main` | yes | untouched citations of a changed section |
| §2.3 | SchurWeyl §7.5 | yes, on `main` | yes | dual Jacobi–Trudi built there; the `h` form through `TauCeti.schurPoly_eq_det_hsymmInt`, which it uses for `ω(s_λ) = s_(λᵗ)` |
| §2.6 | SchurWeyl §7.1 | yes, on `main` | yes | standard skew tableaux with entries in `Fin k` |
| §3.6 | SchurWeyl §7.1 | yes, on `main` | yes | standard skew tableaux |
| §5.1 | SchurWeyl §§7.5, 7.7 | yes, on `main` | yes | construction of the stable ring `Λ_R` by compatible families (§7.5); Δ, ε, S on the `e_n` (§7.7) |
| §5.2 | LabelledPosetsAndRankSelection §1.1 | yes, in this pull request | yes | `LinExt P`, `(P, γ)`-partitions, dependence on covers; direction of ownership is R01 |
| §5.2 | LabelledPosetsAndRankSelection §1.2 | yes, in this pull request | yes | `(w, γ)`-partitions, the fundamental lemma; R01 |
| §5.3 | SchurWeyl §7.1 | yes, on `main` | yes | standard skew tableaux |
| §6.3 | SchurWeyl §7.6 | yes, on `main` | yes | stable `ch`, cycle-type formula, integral lattice |
| §6.4 | SchurWeyl §§7.2, 7.6 | yes, on `main` | yes | Littlewood–Richardson, `ch(χ^λ) = s_λ` |

- Previous review: R01 repaired ("∑ π ∈ (univ : Finset (Fin a × Fin b → Fin (c + 1))).filter Antitone", no roadmap import); R02 repaired (no citation of SymmetricPolynomialsAndBinaryForms remains; the *Needs:* line of §1.7 names the pinned declarations); C02 and N01 repaired; C01 superseded by C01 here.
- Record against `main`: 5 layers and every heading kept, 1 layer and 15 headings added; one item moved out, R01.
- Source locators read at the text: 17 in Grinberg–Reiner (Theorems 2.5.1, 2.7.1, 5.2.11, 5.4.10(b), 2.4.6; Propositions 2.5.15, 5.2.9, 5.2.10; Remarks 2.3.9(c), (f), 6.6.52(a); Exercises 2.7.10, 2.7.12, 2.9.14; Lemma 5.2.17; Corollaries 5.2.22, 5.4.3; Definition 5.1.1), all support the statements; 1 in Adin–Roichman, C02.
- Library declarations at the pins: 23 names of the added *Needs:* lines and contracts looked up, all found; no `PPartition` file, no fundamental quasisymmetric polynomial and no stable QSym at the pin.
- Elaboration of `Suggested.lean`: 33 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`) on a copy: none of the 33 closes. Elaborated types against the README: no binder lost.
- Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 04537b094da9`.
- Seeded sample: §§2.3, 4.8, 5.1, 5.2, 5.3 and 6.2 lie in the change (rows above; §2.3 gains only a citation); the other nine sampled targets are untouched and were not read again.
- Downstream use, as in the previous review: Theorem A2.8, 6 clauses: `Sₖ ≀ Sₘ` → `TauCeti.WreathProduct`; block embedding → `imprimitiveToPerm` with `finProdFinEquiv`; `σ ≀ τ` → `Representation.wreathTensor`, `Representation.tprod`; induction → `Subgroup.indClassFunction`; `ch` → `TauCeti.stableFrobeniusCharacteristic`; plethysm → §4.3 through `IsPlethysm`.

Overlap check: read PSHAlgebras (`main`; §3.3 owns the classification of `Irr(G ≀ S_n)`, cited in the scope section), SchurWeyl (`main`, Layer 7), NonintersectingPathsAndLGV, and of this pull request LabelledPosetsAndRankSelection, PlanePartitions, TableauAlgorithms, TableauEnumeration and ClassicalGroups; descents of standard skew tableaux, the box formula, plethysm and its positivity: owner this roadmap, the others cite it; P-partitions and their decomposition: owner this roadmap on `main`, handed to LabelledPosetsAndRankSelection at this head (R01).

Source independence: changed passages only: 10 passages compared with 2 sources (Grinberg–Reiner for §§1.6, 1.7, 2.5, 2.6, 5.2, 5.6; Adin–Roichman for §2.6), only formulas shared; largest share of the locators the change adds: Stanley, *Enumerative Combinatorics* 2; contents compared with it for the new Layer 6: not possible, the book could not be read.

Research link: Layer 6 states Theorems A2.7 and A2.8 of Stanley (1999, Appendix 2 to Chapter 7), the character form of plethysm of Macdonald (1995, I.8) and James–Kerber (1981); ClassicalGroups §4.4 of this pull request uses plethysm for composites of polynomial representations. Rests on the README.

Scope: mainstream mathematics — the added targets are stated in Stanley, *Enumerative Combinatorics* 2 (Cambridge Studies in Advanced Mathematics 62, Cambridge University Press, 1999) and Macdonald, *Symmetric Functions and Hall Polynomials* (2nd ed., Oxford University Press, 1995), venues read in the bibliography of Grinberg–Reiner; no cited manuscript is the pull request author's.

## Not verifiable

- Stanley, *Enumerative Combinatorics*, vol. 2: no legal copy; looked in the sources the worker holds. Its numbers in the added sections were not read.
- The fifteen locators marked as unchecked in the README (N01), except Adin–Roichman: the books are not among the sources held, and no open copy was looked for further.
- The library after the pinned commit: what `PROGRESS.md` and `STATUS.md` report of it (the P-partition theorem, skew Gessel) was not opened.

Automatic checks set aside as false positives: one. The check that a pull request changes nothing outside its roadmap folders flags the file under `goals/fingerprint-changes/`; the repository's own rule for changing an existing section requires that file in the same pull request.

## Source issues

- none

## For the human reviewers

- **Not tested.** Stanley, *Enumerative Combinatorics* 2 carries most source locators of the added sections; its text and contents page could not be read, so wording and the arrangement of the new Layer 6 were not compared with it.
- **Licence.** Layer 6 of `Suggested.lean` has names parallel to the Axiom formalisation (Apache-2.0, cited under Provenance), for example `sum_prod_cycleProduct` beside its `sum_prod_wreathCycleProduct`; the statements are on different carriers.
