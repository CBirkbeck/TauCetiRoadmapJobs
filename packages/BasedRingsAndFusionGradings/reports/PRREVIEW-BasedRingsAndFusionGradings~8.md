# Review of BasedRingsAndFusionGradings (pull request #6418 at c41bff4)

**Verdict:** accepted

**Summary.** Accepted: the 142 changed lines add dual-positive rings (0.3), the explicit positive-module bound (2.3) and the Gelaki–Nikshych central-series and divisibility targets (3.4–3.6), and each new statement, proof route and Check was recomputed and holds; the four new Lean theorems elaborate and say what the README says. There is no finding. There are two small corrections (source locators given as TeX labels, and one garbled sentence on the lower central series) and three format notes, none blocking. Three points are left for the human reviewers.

## C01 — The new locators for Gelaki–Nikshych and Etingof–Ostrik are labels of the TeX source, which a reader of the paper cannot find, and the reference entry names the wrong sections

The Source lines of 3.4, 3.5 and 3.6 (lines 142, 153, 162) and of 0.3 (line 44) cite, for example, "Lemma `coad in adco`; Theorem `upp=low`" and "labels `tensprod` and `tensprod1`". These names appear nowhere in the arXiv PDF or the published article, so the locators cannot be checked without downloading the TeX source. The reference entry for [GN] (line 218) gives "§§4 and 6.2" and speaks of "positive modular comparison proofs", but 3.5 and 3.6 cite §5 and nothing in this roadmap uses §6.2; the same paper is also listed a second time, at line 213.

In the arXiv text (v2 read; the README cites v1) the statements are: Definition 4.8 and Remark 4.9 (commutator and its span), Definition 4.10 (categorical commutator), Definitions 4.12–4.13 (lower central series), Lemma 4.15, Theorem 4.16 for 3.4; Proposition 5.1 with equation (12) for 3.5; Theorem 5.2 for 3.6. In Etingof–Ostrik, §2.1 fixes the Grothendieck ring and the two duals and §2.2 holds Propositions 2.1–2.2. Replacing the labels by these numbers, changing the [GN] entry to "§§4–5", and merging the two entries for the paper would make every locator checkable.

## C02 — The sentence contrasting the categorical lower series with "the group upper central series with the same name" does not say what it means

In 3.4 (line 140): "it is not the group upper central series with the same name". The two series named do not share a name, so a reader cannot tell which confusion is being warned against. What the source shows (Gelaki–Nikshych Examples 4.3 and 4.14) is that for `Rep(G)` the descending series `C^(n)` is `Rep(G/Z_n(G))` and the ascending series `C_(n)` is `Rep(G/L_n(G))`, with `Z_n`, `L_n` the upper and lower central series of `G`. So the ascending categorical series is called *lower* although ascending series of groups are called *upper*. A sentence saying that (for instance: "for `Rep(G)` it is `Rep(G/L_n(G))` for the lower central series `L_n` of `G`, although it ascends") would carry the intended warning.

## N01 — Process wording in 0.3

"The literal EGNO §3.8 weak-based-ring definition remains a source-review task" (line 44) describes work in progress. The definition was read for this review: EGNO §3.8 keeps the involution and asks `τ(b_i b_j) = d_i δ_(i,j*)` with positive integers `d_i`; the interface of 0.3 is weaker (no involution, no vanishing off the dual), so the earlier sentence "it is not claimed to reproduce the literal weak-based-ring definition" is accurate and this one can go. One could add that `ℤ[x]/(x²−2)` is a weak fusion ring in the sense of §3.8 with `d_x = 2`.

## N02 — The module docstring and the Summary do not mention the new Layer 3 targets

The docstring of `Suggested.lean` lists "central-series comparisons" among the targets without signatures but not the component action and the divisibility theorem of 3.5–3.6; the Summary still describes Layer 3 as gradings only. One clause in each would tell a reader that these are README targets.

## N03 — Small points of form in the changed sections

In 3.4, 3.5 and 3.6 the `Source:` and `*Needs:*` lines are not separated by a blank line and render as one paragraph. The *Needs:* line of 1.2 does not list §0.3, which the changed text of 1.2 now refers to for dual invariance (no cycle: 0.3 needs only §§0.1, 1.1). In 3.4, "without a modular or positivity assumption" would read more clearly as "pseudo-unitarity", since nonnegativity of the coefficients is used two sentences earlier.

## Previous findings

The previous review (of `949015e`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.3 right/left transitivity (`dualPositive_right_transitive`, `_left_transitive`) | general; `ℤ[x]/(x²−2)`; zero ring | `b_j(b_d(j)b_l) ≥ c·b_l`, `c>0`; rows of `x`: `x·1=x`, `x·x=2`; zero ring has no `unitIndex` | true | none |
| 0.3 `dualPositive_character_dual` | `ℤ[C₃]`, `d(g)=g⁻¹`; `ℤ[x]/(x²−2)` | `χ∘D` nonnegative ring map to commutative `ℝ`; uniqueness (`existsUnique_ringHom_nonneg`, needs `hb`, `ht`, `Nonempty ι`) gives `χ(g⁻¹)=χ(g)=1` | true | none |
| 0.3 Check | `ℤ[x]/(x²−2)` | `x(1+√2x)=2√2+x`, `χ(x)r=√2+2x`; true eigenvector `√2+x`; `z_+ ↦ 1−2=−1` | true | none |
| 0.3 categorical unit coefficients | left dual `X*` in a finite tensor category | `coev: 𝟙→S⊗S*` nonzero, `𝟙` simple ⇒ monic; `ev` epic; `[S⊗S*:𝟙], [S*⊗S:𝟙] ≥ 1`; `(X⊗Y)*=Y*⊗X*` | true | none |
| 2.3 `positive_ring_module_explicit_bound` | `ℤ`; `ℤ[C₂]` trivial module; `M₂(ℤ)` on `ℤ²`; `ℤ[x]/(x²−2)` rank 2; zero ring | `N=1`, `d=1`; `N=2`, `d=1`; `s=J`, `s²=2J`, `N=2`, `d=2`, entries `≤1`; `N=3`, `P=[[1,2],[1,1]]`, `P²=[[3,4],[2,3]] ≤ 3P`; `n=0` forced, excluded by `0<n` | true; route `P≥I`, `P²≤NP`, `d≤λ≤N`, `P_ab≤N²` rechecked | none |
| 2.3 Check | `ℤ[x]/(x²−2)` | `s²=3+2x`, `N=3`; `M_x²=2I`; `M_x ≠ M_xᵗ`; `2≤3`, entries `≤2≤9` | true | none |
| 0.2 changed sentences | `Gr(M)` over nonsemisimple `Gr(C)` | 2.3 needs no duality or trace law; irreducibility from EGNO 7.7.2 | consistent | none |
| 3.4 span is a based subring; `(S^co)_ad⊆S⊆(S_ad)^co` | commutative `R`; `ℤ[A]`; Fibonacci | `cc* ≤ (ab)(ab)* = (aa*)(bb*)`; `R_(1)=R_pt`; Fibonacci `R_ad=R`, `R_(n)=ℤ𝟙` | true (GN 4.9, 4.15) | none |
| 3.4 `R^(n)=ℤ𝟙 ⇔ R_(n)=R`, `R^(j)⊆R_(c−j)` | both inductions written out | `R^(j+1)⊆((R_(c−j−1))^co)_ad⊆R_(c−j−1)`; `R^(j)⊆((R^(j))_ad)^co⊆R_(c−j)` | true (GN 4.16) | none |
| 3.5 action of `U(R)` and equal masses | `ℤ[C₂]` regular; Ising regular | components `{1},{g}` swapped, masses 1,1; components `{1,ψ},{σ}`, masses `1+1`, `2` | true (GN 5.1); well-definedness via `b'cb*∈R_ad` | none |
| 3.6 integer ratios | Ising; Fibonacci; transitive `G`-set of size `d` | `2/1, 2/1, 2/2`; `(2+φ)/(1+φ)=3−φ≈1.38`; `d` | true (GN 5.2); the class-0 base case is covered | none |
| 1.1, 1.2 changed sentences | `ℤ[x]/(x²−2)` | regular formula fails there (row 3), so restricting it to fusion rings is right | true | none |

The rows for untouched statements stand as in the previous review, of `949015e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | FiniteTensorAndExactModuleCategories §§0.5, 1.1–1.2 | yes | yes | ordinary Grothendieck ring from `AbelianK0`, actions, algebra-object modules |
| 0.2 | FiniteTensorAndExactModuleCategories §2.1 | yes | yes | exactness and indecomposable components |
| 0.3 | FiniteTensorAndExactModuleCategories §§0.1–0.2 | yes | yes | simple representatives; duality as an exact contravariant equivalence |
| 0.3 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes | simple-class basis, `N_ij^l=[S_i⊗S_j:S_l]`, dual index `d(j)` with explicit left/right conventions |

- Source locators checked against the text: Gelaki–Nikshych Definition 4.8, Remark 4.9, Definitions 4.10, 4.12, 4.13, Example 4.14, Lemma 4.15, Theorem 4.16 (GN lines 443–501), Proposition 5.1 and Theorem 5.2 (GN lines 515–572); Etingof–Ostrik §§2.1–2.2 (EO lines 100–134); EGNO §3.8 (EGNO lines 3503–3521). All support the statements as written.
- Library declarations opened: `Module.Basis.existsUnique_ringHom_nonneg` and `spectralRadius_leftMulMatrix` in `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean`; their transitivity hypothesis is the conclusion of `dualPositive_right_transitive` verbatim.
- Cross-roadmap citations resolved: the four rows above; inward citations of §§3.4 and 3.5–3.6 from BraidedFusionAndModularData §4.5 and FusionArithmeticAndLifting resolve to the new sections.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (15 theorems). `#check @name` on the six new declarations: every binder present, types equal the README statements. One-tactic probe (`simp`, `rfl`, `infer_instance`, `aesop`) closes none of the four new theorems. No sorry'd data, no `set_option`.
- Dependency check: `depcheck: 40 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. Internal: 0.2→0.3→1.1→0.1 and 0.2→2.3→0.1, no cycle.
- Automatic checks: all passed; none set aside. No change outside the pull request's own folders. Pull request text: it names dual-positive transitivity, positive-module bounds, the `ℤ[x]/(x²−2)` control and 16 based-ring targets (16 sections at this head); nothing contradicts the head.
- Overlap check: read PivotalSpherical, FiniteTensorAndExactModuleCategories, ConcreteFusionCategories, BraidedFusionAndModularData, FusionArithmeticAndLifting; ring-level central series and divisibility → this roadmap (§§3.4–3.6); modular centraliser duality of the two series → BraidedFusionAndModularData §4.5 (cites §3.4 here); categorical transport → FusionArithmeticAndLifting (cites §§3.5–3.6); nothing owned twice.
- Source independence: changed passages only; 6 passages compared with 3 sources (Gelaki–Nikshych, Etingof–Ostrik, EGNO), none shared beyond formulas and standard names; largest share EGNO, 12 of 16 section source lines; no layer added, removed or reordered, so the arrangement stands as in the previous review: independent.
- Research link: the ring-level theory behind Etingof–Nikshych–Ostrik 2005 (cyclotomic characters), Gelaki–Nikshych 2008 (universal grading, central series, Theorems 4.16 and 5.2, read) and Ostrik 2009 (formal codegrees); rests on the README's references and those texts.

## Not verifiable

- The TeX labels cited in 0.3 and 3.4–3.6 could not be matched to statements from the PDFs; the statements were located by content (see C01).
- arXiv v1 of Gelaki–Nikshych, which the README cites, was not read; v2 was.

## Source issues

- **Misprint** in GN at equation (2), §2, printed page 4: the source says the pairing sums `m_j n_j` over an index written `i ∈ J`; it should be summed over `j ∈ J`; affects nothing.

## For the human reviewers

- Scope/licence: twelve of the sixteen section source lines are to one textbook (EGNO, read from an author's page carrying the AMS notice); Etingof–Nikshych–Ostrik 2005 is listed in the References and cited at no target.
- Arrangement: Layers 1–4 follow the order of EGNO §§3.2–3.7 with two merges; judged independent because the *Needs:* lines force Layers 0–3; the place of Layer 4 is not forced.
- Scope: §§0.3 and 2.3 (README lines 44 and 100) state "derived" generalisations that no cited source states (dual-positive rings; the module bound without duality). Their proofs were checked here, but no refereed statement backs them.
