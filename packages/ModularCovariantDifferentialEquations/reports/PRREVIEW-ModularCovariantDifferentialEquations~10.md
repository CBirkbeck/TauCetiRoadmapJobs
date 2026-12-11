# Review of ModularCovariantDifferentialEquations (pull request #5350 at 6ae34b1)

**Verdict:** accepted

**Summary.** An incremental re-review of the 109 lines changed since `660f85f`. The one finding of the previous review is repaired: `Suggested.lean` now states the frame-existence theorem of §3.6 as `exists_weak_frame`, it elaborates with `sorry` as its only warning, and it says what the README says (recomputed on d=0, d=1 and the parity hypothesis). No finding remains, so this folder is ready for a human's final approval; there are one small correction (the pull request's description) and one format note, neither blocking, and two points for the human reviewers.

## C01 — The description describes the last repair, not what the pull request changes on `main`

The description opens "Repairs review … by adding `exists_weak_frame` to Suggested.lean" and goes on to speak of notation and page ranges, so a reader who starts from it does not learn what the pull request does to the roadmap on `main`: it revises that roadmap by adding one section, §3.6 "Weakly holomorphic frames at every compatible weight" (no section removed or renumbered), one sentence in the opening summary and one declaration, `exists_weak_frame`; it adds no supplier. A first sentence saying that would make the text right; the rest of the description agrees with the head.

## N01 — Two leftovers of the retypesetting

The dependency paragraph after the ownership table still reads "§3.6 consumes sections1.3,2.1 and3.1" where the rest of the README now writes "§§1.3, 2.1 and 3.1". In the *Needs* line of §3.6, "implementation targets, with proofs still omitted" describes the state of the work; "implementation targets of this roadmap" says the same timelessly.

## Previous findings

- R01 — repaired: `Suggested.lean` declares `exists_weak_frame` under the Layer 3 statements with a docstring; the interface table carries the name, and the module docstring says the scalar targets include compatible-weight weak-frame existence.
- C01 — repaired: the opening summary now says that for the full group, semisimple unit-circle ρ(T) and ρ(−I)=(−1)^w I give weakly holomorphic frames of weight w with determinant not identically zero (§3.6).
- C02 — repaired: the *Needs* line of §2.2 reads "VectorValuedModularFunctions §1.2" and the first row of the ownership table "VectorValuedModularFunctions §1.2 and ModularFormsPartII §7.3 (main, narrower hypotheses)".
- N01 — partly repaired: §3.6 writes ρ, Δ, E₄, ≥, code-span formulas, names `E₄`, `E₆`, `discriminant_ne_zero` with their files, and cites PrincipalPartsOfVectorValuedModularForms §1.2a; one "sections1.3,2.1 and3.1" remains (N01 above).
- N02 — repaired: the reference entry reads "§§3.1–3.4 (pp. 9–20), Theorems 3.3, 3.10–3.11 (pp. 10, 16–17)", and §3.6 carries the Check `E₄³/Δ = j`.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| `exists_weak_frame`, d=0 | empty ρ, any w | both hypotheses hold (0×0 matrices); G empty; determinant is the constant 1 ≠ 0 | true; README says so ("At d=0 the empty determinant is 1") |
| `exists_weak_frame`, d=1, trivial ρ | w=0; w=1 | w=0: G=1 (or j) is holomorphic, invariant, bounded, nonzero. w=1: hypothesis reads 1=−1, false, statement vacuous | true; parity hypothesis excludes the odd weight |
| `exists_weak_frame`, parity is necessary | γ=−I in the covariance clause | left: `G∣[w](−I) = (−1)^w G`; right: ρ(−I)G; without the hypothesis every frame has determinant 0 on the wrong-sign summand | hypothesis needed and correctly signed |
| `exists_weak_frame`, wrong model | the zero frame G=0 | satisfies holomorphy, covariance (0=0) and growth; determinant 0 for d>0 | excluded by the determinant clause only; clause is present |
| `exists_weak_frame`, index convention | compared with `wronskian_slash` | both: `F_i∣[k]γ = Σ_l ρ(γ)_{il} F_l`, first index the component; second index of G the column | same convention as §1.1 and the README's `ρ(γ)F = F∣_kγ` |
| `exists_weak_frame`, growth clause against the README's columns | `G_j=E₄^a E₆^b Δ^(−m) ∂_k^[j]F`, real exponents μ | components of F bounded as Im τ→∞ since `|q^μ|=exp(−2πμ·Im τ)`, μ+n ≥ 0; `Δ^(−m)=O(exp(2πm·Im τ))` | the constructed frame satisfies the clause with C=2πm |
| README sentence: growth clause with semisimple unit-circle T gives finite principal parts in an eigenbasis | component H with H(τ+1)=cH(τ), c=e^{2πiμ} | `q^(−μ)H` is holomorphic in q on the punctured disc and `O(|q|^(−N))`: a pole of order ≤ N | true as stated; left as an obligation, not asserted in Lean |
| Check of §3.6 | trivial character, w=0, F=E₄, k=4, m=1 | K=12, K−k=8=4·2+6·0, `G₀=E₄²·E₄/Δ=E₄³/Δ=j` with Mathlib's Δ (leading coefficient 1), weight 4·2−12+4=0 | true |
| Summary sentence on frames | against §3.6 and the Lean statement | same three hypotheses (full group, semisimple unit-circle ρ(T), ρ(−I)=(−1)^w I), same conclusion | agrees |

The rows of the previous review for the untouched statements (the weight semigroup, the column weight, the determinant identity, the Knopp–Mason input, §3.1 at d=2) stand as in the previous review, of `660f85f`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | VectorValuedModularFunctions §1.2 | yes, on main: "Central compatibility on the value span" | yes: value span U is ρ-stable and ρ(−I) acts by (−1)^k on U, without assuming F spans | only the words "(open supplier)" were removed |
| 2.2 | ModularFormsPartII §7.3 | yes, on main: "Vector-valued modular forms" | yes, as the narrower specialisation the line says | unchanged citation |
| 2.2 | QSeriesPartitionsAndMockModularForms §8.1 | yes, on main: "real-analytic modular spaces" | yes, as the carrier | unchanged citation |
| Dependencies paragraph (not a *Needs* item) | PrincipalPartsOfVectorValuedModularForms §1.2a | yes, at its open head: "Three-puncture special realization with no apparent pole" | named as what §3.6 does not feed; no supplier edge | boundary sentence only |

- Source locators checked against the text: 4, in KnoppMason2009 (§3.1 heading on p. 9, line 456; Theorem 3.3 on p. 10, line 526; Theorems 3.10 and 3.11 on p. 16, lines 817 and 829, the proof of 3.11 running onto p. 17; §4 begins on p. 20, line 984). The corrected ranges agree.
- Seeded sample: it falls in the changed passages only at §2.2 (its *Needs* line) and §3.6; both read in full.
- Library declarations opened at the pin: none new; `E₄`, `E₆`, `discriminant_ne_zero` and their files were opened in the previous review and are named as found there.
- One-tactic probe: `simp` does not close `exists_weak_frame` (the goal is returned unchanged up to `≠`); it is not padding.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ModularCovariantDifferentialEquations/Suggested.lean`: seven `sorry` warnings, nothing else; no `set_option`, no sorried data. The elaborated type of `exists_weak_frame` carries every binder of its source text. Automatic checks: all passed on this head.
- Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: against the merge base the folder has one heading added (§3.6), none removed or retitled, one declaration added, none removed; nothing changed outside the folder. The one other open pull request touching this folder (a metadata marking of core roadmaps) merges cleanly with this head.
- The pull request's text: title and description read against the head (live text, same head); nothing contradicted; one omission (C01).
- Overlap check: read VectorValuedModularFunctions, PrincipalPartsOfVectorValuedModularForms, ModularFormsPartII, ModularRepresentationCertificates; the compatible-weight frame is owned here and consumed by PrincipalPartsOfVectorValuedModularForms §1.2e; the Riemann–Hilbert frame, index and obstruction theorems are owned there; nothing owned twice.
- Source independence: changed passages only; 3 passages compared with 1 source (KnoppMason2009), none shared; largest share Gannon2013, 11 of 15 lines naming a source; no layer added, removed or reordered, so the contents were not compared again.
- Research link: §3.6 rests on the existence theorem of Knopp–Mason (2009), Theorem 3.11, and feeds the principal-part surjectivity step of the vector-valued theory in Gannon (2013); Layers 2–3 are the modular Wronskian of Gannon's Lemma 2.2. Rests on the two texts as read and on the README.

## Not verifiable

- The published version of Knopp–Mason: the README cites the arXiv v1 preprint only, and that is the version read; its numbering was not compared with a journal version.
- The description's closing sentence on who selected the scope and how the text was drafted: a credit, not checkable against the files.

## Source issues

- none

## For the human reviewers

- Sourcing: §3.6 cites only the preprint arXiv:0910.3976v1 for its existence input; the frame assembly (derivatives, E₄/E₆/Δ weight adjustment) is the roadmap's own argument with no published source (README §3.6 and References).
- Scope: §3.6 makes this roadmap the owner of the matrix-valued Poincaré series construction and its convergence proof (Knopp–Mason §§3.1–3.3), a substantial analytic target stated in one paragraph inside a roadmap about differential operators.
