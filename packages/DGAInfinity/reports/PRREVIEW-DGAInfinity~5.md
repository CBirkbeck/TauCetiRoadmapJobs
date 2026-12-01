# Review of DGAInfinity (pull request #3364 at f0f8d83)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 153 changed lines since `b8a3244`. Accepted: every statement the change adds to Layer 11 (quadratic approximation, the many-object dual, diagonal Ext, linear complexes, the quadratic-duality adjunction with its supports and shifts, truncation, the diagonal projection of the minimal Ext model, the four new examples) was recomputed and, where it cites Mazorchuk–Ovsienko–Stroppel or Lu–Palmieri–Wu–Zhang, read against the source; none is false and no hypothesis is missing. There are three small corrections and two format notes, none blocking, and one question about a locator in Beilinson–Ginzburg–Soergel that could not be read. Nothing is left for a human to decide beyond the numbering note below.

## C01 — Three *Needs* pointers of the new sections name things their target sections do not contain

An implementer who follows the pointers finds no statement to build on. In §11.1a (line 1800) "the path-algebra construction … of Layer 1": Layer 1 (§§1.1–1.4) has the opposite conventions but no path algebra or free category; path algebras enter only through Tau Ceti's `TauCeti.PathAlgebra` in §11.1. In §11.2a (line 1848) and §11.3 (line 1906) "§4.1 (normalized bar)": §4.1 defines the bar construction `B∞A = Tᶜ(sĀ)` on the augmentation ideal; it does not use the word "normalized", states no bar resolution of the augmentation module, and has no weight grading. In §11.3 (line 1906) "§3.4 (weight-preserving transfer)": §3.4 states Kadeishvili's theorem with no second grading; nowhere in Layer 3 is it said that transfer along a weight-homogeneous contraction gives weight-homogeneous operations.

The smallest change: in §11.1a cite §11.1 and Tau Ceti's path algebra for the construction and Layer 1 only for opposites; in §§11.2a and 11.3 say "the bar construction of §4.1 on the augmentation ideal `A_{>0}`, relative to `S`, and the bar resolution of the augmentation module built from it here"; and state in §11.3 itself, as part of its target, that transfer along a contraction homogeneous for the weight preserves weights (or add that sentence to §3.3 and cite it).

## C02 — The overview's fourth headline still assumes a separable base, which §11.1 no longer does

The overview (line 34) says "Let `S` be a finite-dimensional separable semisimple algebra over a field", while §11.1 (line 1763) now reads "Let `S` be a finite-dimensional semisimple algebra over a field" and the new inseparable example (`S = 𝔽ₚ(t)[u]/(uᵖ − t)`, line 1952) is there to show that the classical statements hold without separability. The overview's statement remains true, but it is no longer the statement the layer makes, and a reader of the overview alone would think separability is needed for `Ext ≅ A!`. Either drop "separable" in the overview, with `V` finitely generated on the side the dual uses, or keep it and add a clause that §11.1–§11.2 need only semisimplicity. The same holds for "Repeat over a finite separable semisimple base" in the Examples (line 1930), which can stay as it is.

## C03 — §11.2b does not say on which module categories the adjunction and the Koszul criterion are stated

The section writes "`K' : D↑(C!-modules) ⇄ D↓(C-modules) : K`" (line 1859) and then cites Mazorchuk–Ovsienko–Stroppel, Theorems 22 and 30, for the shift formulas and for "the unit and counit are isomorphisms exactly in the Koszul case". In the source the functors are defined on all graded modules (MOS2009 lines 1297–1310), but the shift formulas, the values on simples and the equivalence criterion are stated for complexes of locally finite-dimensional graded modules (MOS2009 lines 1335–1343 and 1546–1552), and the proof of the criterion uses that finiteness. An implementer cannot tell which of the two the target is. Say "graded modules with finite-dimensional graded pieces at each object" for the shift formulas and the criterion, or state that the larger category is intended and that the source's argument is to be extended.

## N01 — The new source keys `[MOS, …]`, `[LPWZ, …]` and `[BGS, …]` are not attached to their entries in the References

The rest of the README cites by author name ("Keller, Introduction, Section 3.5"); the three bracketed keys appear only in Layer 11 and the reference entries do not carry them. Writing the authors' names at the first use, or adding the key to each entry, would do.

## N02 — In §11.3 the two added paragraphs follow the section's *Needs:* line, and their own needs are written as a plain sentence

Lines 1890–1907: the existing `*Needs:*` line now sits in the middle of the section, and the added dependencies ("Needs: §11.2a and §§3.4, 4.1 …") are run into the last paragraph without the italic form the other sections use. There is also a doubled blank line before the new opening paragraph of the layer (line 1747).

## Questions for the author

- §11.2b (line 1865) uses "the bounded comparison of [BGS, Theorem 2.12.6]" with the hypotheses "finite over the degree-zero base on both sides" and the dual noetherian. Is Koszulity of the algebra also a hypothesis of that theorem as you use it? The sentence does not say so, and the text of Beilinson–Ginzburg–Soergel could not be read here (the publisher's page refused the request), so neither the hypotheses nor the number were checked.

## Verified sound

| Statement | Instances tried | Values computed (README / source or own computation) | Result |
|---|---|---|---|
| Layer 11 opening: the graded category `C` | MOS2009 lines 447–456 (Definition 1) | (C-i)–(C-iv): nonnegative, `C₀(λ,λ) = k`, finite-dimensional pieces, finitely many in/out per weight; README the same with `S(i,i)` semisimple | matches; split case as cited |
| §11.1 (sampled; changed hypothesis) | `S` a purely inseparable field extension, `V = S`; `R ⊆ V ⊗_S V` | right dual of a f.g. right module over semisimple `S`: restriction to `R` surjective, `V⊗V/R` torsionless, so `R^⊥⊥ = R` needs no bimodule splitting | true without separability |
| §11.1a quadratic approximation | `A = k[x]/(x³)`; corner of `k(1→2→3)`; `A` quadratic | `R₂ = 0`, `qA = k[x]`, map onto `A`, not injective; corner: `A₁ = 0`, `qA = k²`, image misses the weight-two path; quadratic: `R₂ = R` | true in both directions |
| §11.2 (sampled; affected by §11.1) | semisimple `S`, relative bar complex | `Hom_A(Ā^{⊗p} ⊗_S A, S) = Hom_S(Ā^{⊗p}, S)`: the right dual; resolution terms projective since `S` semisimple | no separability used |
| §11.2a shift conventions | `S⟨−q⟩` against a linear resolution; MOS2009 lines 566–567, 729–731 | `(S⟨−q⟩)_q = S₀`; term in position `−p` generated in weight `p`; nonzero only for `q = p`; linear complex: `P⟨i⟩` in position `i`, generated in weight `−i` | matches (MOS2009 lines 785–787) |
| §11.2a diagonal Ext without Koszulity | bar cochains of length `p`, weight `p` | `C^{p,p} = (A₁^{⊗p})^∨`, `C^{p+1,p} = 0`, `C^{p−1,p}` = duals with one `A₂` factor; cokernel = `(V^∨)^{⊗p}` modulo images of dual multiplication = `(A!)_p` | true; MOS2009 lines 1192–1196 (Proposition 17) |
| §11.2a linear complexes | MOS2009 lines 1003–1005, 441 | Theorem 12: linear complexes of projectives ≃ locally finite graded `C!`-modules; shift category `C^ℤ((λ,i),(μ,j)) = C_{j−i}(λ,μ)` | matches |
| §11.2b supports (sampled) | MOS2009 lines 745, 752 | `↓`: zero for `i > N₁` and `i+j < N₂`, so `p ≤ b`, `p+q ≥ a`; `↑`: `p ≥ a`, `p+q ≤ b` | matches |
| §11.2b adjunction and shifts (sampled) | MOS2009 lines 1297–1310, 1333–1343 | `K : D↓(C) → D↑(C!)`, `K'` back, `(K', K)` adjoint; `K(X⟨j⟩[i]) = (KX)⟨−j⟩[i+j]`, same for `K'` | matches; module class: C03 |
| §11.2b Koszul criterion (sampled) | MOS2009 lines 1546–1552; `A = k[x]/(x³)` | Theorem 30 (a)⇔(b); non-Koszul instance: `Ext^{2,3} ≠ 0`, so no equivalence | matches |
| §11.2b truncation (sampled) | `k(1→2→3)`, retain 1, 3; general degree-two computation; MOS2009 lines 1482–1484, 1498–1512 | `(eAe)! = k²`; `A!` = reversed quiver, `a*b* = 0`, modulo `e₂`: `k²`; in general relations of the quotient = projection of `R^⊥` = annihilator of `ker(eA₁e ⊗ eA₁e → eA₂e)` | true; Lemma 27, Theorem 28 as cited |
| §11.3 diagonal projection | `m_n` of degree `(2−n, 0)`; `n = 2, 3`; `k[x]/(x³)` | output defect `Σ(qᵢ−pᵢ) + n − 2`; `n=2`: additive; `n ≥ 3`: `≥ 1`; `E^{p,q} = 0` for `q < p` from `p` factors of weight `≥ 1` | strict morphism; true |
| Example: infinite line | `C_n(i, i+n) = k` | each object and weight: one outgoing, one incoming space; `R = 0`, `R^⊥` everything, dual = reversed line with zero length-two paths | true |
| Example: `k[x]/(x³)` | resolution `A ← A(−1) ← A(−3) ← A(−4)`; LPWZ2009 Theorem A (lines 64–74), Example 6.3 | Ext in bidegrees `(1,1)`, `(2,3)`, `(3,4)`: `Λ(u) ⊗ k[v]`; `m₂(u,u) = 0` (`R₂ = 0`), `m₃(u,u,u) = v` (`R₃ = k·x³`); source has `k[x]/(xᵖ)`, `m_p(y₁,…,y₁) = y₂` | true; "cf." is accurate |
| Example: inseparable base | `k = 𝔽ₚ(t)`, `S = k[u]/(uᵖ−t)` | `S` a field, purely inseparable over `k`: semisimple, not separable; `A = T_S(S)`, resolution `0 → A(−1) → A → S`; dual `S ⊕ Sξ`, `ξ² = 0` | true |
| §11.4 added sentences | `A = k[x]`, weight 1 on `x` | weight-graded double dual: `k[x]`; after forgetting weights the product `Π k·xⁿ = k⟦x⟧` (the section's existing Check) | consistent |

- Source locators checked against the text: 11 (MOS: Definition 1, §2.4, Lemma 6, Theorem 12, Proposition 17, Proposition 20, Theorem 22, Lemma 27, Theorem 28, Theorem 30; LPWZ: Theorem A with Example 6.3), in 2 texts read from arXiv.
- Library declarations opened at the pin: `TauCeti.PathAlgebra.quadraticOrthogonal_quadraticOrthogonal` (`RepresentationTheory/Quiver/PathAlgebra/Quadratic/Orthogonal.lean` line 98); the change adds no library name.
- Cross-roadmap citations: the change adds none; GrothendieckEulerForms §3.7 (cited by the new §11.2a) is on main. The consumers McKaySkewGroup §3.3 and ZigzagPreprojective §5.2 cite Layer 11 with a separable semisimple base, which the head still supplies.
- Record against the merge base: 12 layers before and after, no layer or item removed or retitled; §§11.1–11.4 keep their ids and subjects; three sections added (11.1a, 11.2a, 11.2b).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks on this head: all pass; nothing outside the folder is changed.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the three `sorry` warnings (lines 101, 114, 125). The pull request does not change the file, so the one-tactic probe and the `#check` comparison of the previous review stand; Koszul duality is named in the module docstring as not statable, and the new statements need the same missing carriers.
- Pull-request text against the head: the title and each sentence of the description agree with the diff (README only, three added sections, four added examples, no Lean change).

Earlier findings: the previous review (of the text now on `main`) had no findings; its small correction on §5.1 and its two format notes lie in text this change does not touch and are not raised again.

Overlap check: read ZigzagPreprojective, HochschildHomologyAndHKR, StablePeriodicCurved (main) and searched McKaySkewGroup, GrothendieckEulerForms and every open head (among them DerivedInfinityCategories, GeneralAlgebraicKTheory, TiltingTheory) for quadratic duals, quadratic approximation, linear complexes of projectives and Koszul dual functors; nothing shared: ZigzagPreprojective §5 and McKaySkewGroup §3.3 instantiate Layer 11 and name it as owner, and no other roadmap states the many-object dual, the adjunction or the truncation squares.

Source independence: 8 passages compared with 2 sources, changed passages only (the opening paragraph of Layer 11, §11.1a, the three paragraphs of §11.2a, the two of §11.2b, the `k[x]/(x³)` example); none shared beyond what the mathematics forces (the two support inequalities, the shift formula). Largest share among the locators the change adds: MOS2009, 8 of 10. The change adds no layer, so the arrangement was not compared. Beilinson–Ginzburg–Soergel could not be read.

Research link: The added sections state the quadratic duality of Mazorchuk–Ovsienko–Stroppel (2009) for positively graded categories, extending the Koszul duality of Beilinson–Ginzburg–Soergel (1996), and the higher products on Ext of Lu–Palmieri–Wu–Zhang; ZigzagPreprojective and McKaySkewGroup consume Layer 11. Rests on the README (Layer 11, Downstream consumers) and on the two texts read.

## Not verifiable

- Beilinson–Ginzburg–Soergel, Theorem 2.12.6 (§11.2b) and Section 2 (§11.2): the publisher's page refused the request and no other legal copy was looked for; the hypotheses quoted in §11.2b were not compared with the text.
- The published numbering of Mazorchuk–Ovsienko–Stroppel (Trans. AMS 361) and of Lu–Palmieri–Wu–Zhang was not compared with the arXiv versions read (v3 and v1).
- The extension of the linear-complex equivalence and of the adjunction from split to semisimple vertex rings is a target of the roadmap with no source; only the diagonal-Ext and double-orthogonal steps were computed over a non-split base.

## Source issues

- **Misprint** in MOS2009 at Lemma 27, proof (arXiv v3, page 35): the source says the degree-one identification yields an identification with the quadratic dual of the quotient category; it should be with the quotient of the quadratic dual, as the statement has it; affects nothing.

## For the human reviewers

- Numbering: the README cites Mazorchuk–Ovsienko–Stroppel by the published article, and the locators were checked in arXiv v3 only (MOS2009); whether the theorem numbers agree with the journal version was not checked.
