# Review of DGAInfinity (pull request #3364 at b26555b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 70 lines changed since `f0f8d83`. Accepted: the previous report had no findings, and its three small corrections and two format notes are all repaired at this head without a new problem; the added bar-resolution paragraph of §11.2a, the weight-preserving transfer of §11.3, the split of §11.2b into arbitrary and locally finite modules, and the bounded comparison were recomputed and read against Mazorchuk–Ovsienko–Stroppel and Beilinson–Ginzburg–Soergel, and none is false. There is one format note, not blocking, and nothing is left for a human to decide.

## N01 — Four of the changed lines run well past the README's line width

The overview's Koszul sentence (line 36), the opening of §11.2b (line 1859), its "Verify that both functors preserve …" sentence (line 1871) and the `S ⊗_k Sym_k(V)` example (line 1950) are 105 to 148 characters long where the surrounding text wraps at 100; a reflow of those paragraphs would do.

## Previous findings

The previous report (of `f0f8d83`) had no findings; its small corrections, format notes and question are accounted for here.

- C01 — repaired: §11.1a now needs "§11.1 and `TauCeti.PathAlgebra` for path algebras, Layer 1 for opposites"; §11.2a builds the normalized relative bar resolution itself; §11.3 states that transfer preserves total weight.
- C02 — repaired: the overview reads "Let `S` be a finite-dimensional semisimple algebra over a field", with `V` "finitely generated projective on the side used for the dual"; the example no longer asks for a separable base.
- C03 — repaired: §11.2b states the adjunction for "complexes `X^p_q` of arbitrary graded modules" and restricts the shift formulas and the Koszul criterion to "complexes whose terms have finite-dimensional graded pieces at every object".
- N01 — repaired: the entries of the References now open with `[BGS]`, `[MOS]` and `[LPWZ]`.
- N02 — repaired: §11.3 ends with one `*Needs:*` line, "§§3.3–3.4, 4.1–4.2, 5.1 and §11.2a …"; the doubled blank line in the layer's opening is gone.
- Question (Koszulity in the bounded comparison) — answered: §11.2b now says "Assume that `A` is Koszul and finitely generated over `A₀` on both sides and that `A!_L` is left Noetherian", which is the hypothesis list of the source (below).

## Verified sound

| Statement | Instances tried | Values computed (README / source or own computation) | Result |
|---|---|---|---|
| §11.2a normalized relative bar resolution (added) | `A = k[x]/(x²)`, `S = k`; general semisimple `S` | term `n`: `k·x^{⊗n} ⊗ A = A⟨−n⟩`; differential `x^{⊗n}⊗a ↦ x^{⊗(n−1)}⊗xa`; homotopy `x^{⊗n}⊗x ↦ x^{⊗(n+1)}⊗1` gives `ds+sd = 1`; terms `N ⊗_S C`, `N` projective over `S` | exact, projective; true |
| §11.2a weight in length `p` (cited by the addition) | `p` factors from `C_{>0}` | each factor weight ≥ 1, so weight-`p` part of length `p` has only weight-one factors; length `p+1` has none | consistent with the new paragraph |
| §11.3 transfer preserves weight (added) | trees with 2 and 3 leaves (§3.3); `k[x]/(x³)` | `p m₂(i,i)`: weights add; `p m₂(h m₂(i,i), i)`: `w₁+w₂+w₃`, since `i, p, h` have weight 0; `m₃(u,u,u) = v`: `1+1+1 = 3`, degree `3 + (2−3) = 2` | true; matches bidegree `(2,3)` of the example |
| §11.3 `E^{p,q} = 0` for `q < p` (rewritten) | bar term of length `p` | weights of `(C_{>0})^{⊗p}` are ≥ `p`, so cochains of length `p` live in weight ≥ `p` | true |
| §11.2b adjunction on arbitrary graded modules (changed) | MOS2009 lines 1265–1277, 1333–1342, 1357–1358 | Proposition 20(i),(iv),(v): `(F′, F)` adjoint on `C-gMod`, supports `↓`/`↑`, acyclics preserved; (5.6) defines `K`, `K′` on `D↓(C-gMod)`, `D↑(C!-gMod)`; Theorem 22(i) | matches the three locators |
| §11.2b shift formulas and criterion on locally finite modules (changed) | MOS2009 lines 1359–1364, 1542–1551, 517 | Theorem 22(ii),(iii) and Theorem 30(b) are stated on `gfmod`, locally finite-dimensional graded modules; `K(X⟨j⟩[i]) = (KX)⟨−j⟩[i+j]` | matches |
| §11.2b bounded comparison (rewritten) | BGS lines 551–553, 889–893; `A = kQ/(ba)` for `1→2→3`; `A = k[x]` | Definition 2.8.1: left dual `A! = T(V*)/(R^⊥)`; Theorem 2.12.6: Koszul, finitely generated `A₀`-module on both sides, `A!` left noetherian, `D^b(A-mof) ≃ D^b(A!-mof)`; `kQ/(ba)`: dual 6-dimensional, noetherian; `k[x]` excluded (not finite over `k`) | matches; hypotheses complete |
| §11.2b opposite transport (added) | `V` as a left `Sᵒᵖ`-module | left `Sᵒᵖ`-linear forms on `V` are right `S`-linear forms: `(Aᵒᵖ)!_L = (A!)ᵒᵖ` for the right dual `A!`; left noetherian `(A!)ᵒᵖ` is right noetherian `A!` | true |
| Overview, fourth headline (changed) | `S` a purely inseparable field extension, `V = S`; `S = k²`, `V` the arrow of `1→2` | `A = S[x]`: resolution `0 → A(−1) → A → S` linear, `A! = S ⊕ Sξ`, `ξ² = 0`; `kQ`: `A!` reversed quiver, dimension 3 | true without separability; agrees with §§11.1–11.2 |
| Example `S ⊗_k Sym_k(V)` (changed) | `dim V = 1, 2`; `S` noncommutative semisimple | generators `S ⊗ V`, right dual `Hom_k(V,S) = S ⊗ V*`; `dim V = 2`: `R` of rank 1 in rank 4, `R^⊥` of rank 3, weight-two part of the dual of rank 1 `= S ⊗ Λ²`; Koszul complex base-changed | right dual is `S ⊗_k Λ_k(V*)`; true |
| §11.1a (sampled; *Needs* line changed) | pinned Tau Ceti | `namespace TauCeti.PathAlgebra` in `TauCeti/RepresentationTheory/Quiver/PathAlgebra/`; Layer 1 has the opposite conventions, no path algebra | pointer now correct |

The rows for untouched statements stand as in the previous review, of `f0f8d83`; the other sampled targets (0.1, 0.3, 1.3, 1.4, 3.1–3.3, 6.3, 7.4, 10.1–10.4, 11.4) lie in text the change does not touch.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.2a | GrothendieckEulerForms §3.7 | yes, on main ("3.7 Linear resolutions and the Koszul boundary") | yes: linear resolutions and the diagonal Ext criterion | citation unchanged in substance; only the *Needs* line was reworded |

- Source locators checked against the text: 5 (MOS Proposition 20, (5.6), Theorem 22(i) with (ii)–(iii), Theorem 30; BGS Definition 2.8.1 and Theorem 2.12.6), in 2 texts.
- Library declarations opened at the pin (Tau Ceti `2fd255d`): `TauCeti.PathAlgebra` (namespace, `TauCeti/RepresentationTheory/Quiver/PathAlgebra/`), `TauCeti.GradedProjectiveResolution` linearity lemmas (`TauCeti/Algebra/Category/GradedModuleCat/Idempotent/MinimalResolution.lean`); the change adds no other library name.
- Internal pointers resolved: §3.3 (tree formulas), §3.4 (Kadeishvili), §4.1 (bar construction on the augmentation ideal), §§4.2, 5.1, 5.2 exist under those ids and state what §§11.2a–11.3 take from them.
- Record against the merge base: 12 layers before and after, no layer or item removed or retitled; headings added by the pull request: 11.1a, 11.2a, 11.2b; none by this change.
- Dependency check: `depcheck: 37 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks on this head: all pass; nothing outside the folder is changed; trial merge with `main` is clean, and the three other open pull requests touching the folder merge cleanly.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the three `sorry` warnings (lines 101, 114, 125). The change does not touch the file, so the one-tactic probe and the `#check` comparison of the earlier review stand.
- Pull-request text against the head: the title and every sentence of the description agree with the head (README only; the paragraph on arbitrary graded modules, finite-dimensional pieces and the BGS left dual describes this change).

Overlap check: read LocalizationOfDGCategories, HochschildHomologyAndHKR, ZigzagPreprojective; nothing shared: HochschildHomologyAndHKR §4.2 owns the bimodule bar resolution of an algebra over a commutative ring, a different object from the one-sided bar resolution of the augmentation modules relative to a semisimple `S` that §11.2a builds; ZigzagPreprojective Layer 5 instantiates Layer 11 and names it as owner; LocalizationOfDGCategories §6.1 uses the two-sided bar resolution `B(C, C, C)` of a DG category over a commutative ring, again not the relative one-sided resolution, and states no quadratic or Koszul duality.

Source independence: changed passages only; 5 passages compared with 2 sources (the adjunction and local-finiteness paragraphs of §11.2b with MOS §5.1, the bounded comparison with BGS §§2.8 and 2.12, the bar-resolution paragraph and the transfer paragraph, which have no source wording), none shared beyond the hypothesis list of BGS Theorem 2.12.6, which the mathematics forces. Largest share among the locators the change adds: MOS2009, 3 of 5. The change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: The added sections state the quadratic duality of Mazorchuk–Ovsienko–Stroppel (2009) for positively graded categories, extending the Koszul duality of Beilinson–Ginzburg–Soergel (1996), and the higher products on Ext of Lu–Palmieri–Wu–Zhang; ZigzagPreprojective and McKaySkewGroup consume Layer 11. Rests on the README (Layer 11, Downstream consumers) and on the texts read.

## Not verifiable

- The published numbering of Mazorchuk–Ovsienko–Stroppel (Trans. AMS 361) was not compared with arXiv v3; the References now say that the locators follow arXiv v3, so nothing depends on it.
- The extension of the adjunction and of the linear-complex equivalence from split to semisimple vertex rings remains a target of the roadmap with no source.

## Source issues

- none

## For the human reviewers

- none
