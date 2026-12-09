# Review of FiniteGelfandPairsAndZonalPolynomials (pull request #4806 at ccf75e1)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 82 lines changed since af78b91 found no false or unsupported statement. The broadened hypotheses (algebraically closed with `|G|` invertible for the fixed-dimension criterion, every field for the matching pair and for counting-convolution closure), the new spherical comparison of §1.3, the definition of `ch'` in §3.1 and the triangularity statement of §3.2 were each recomputed on small cases. There is one small correction and two format notes, none blocking. Macdonald's book still could not be read legally, so the new page locators of §2.2 are unchecked; that is left to the human reviewers.

## C01 — §3.2 appeals to a "supplied Jack uniqueness theorem" that MacdonaldPolynomials §3.1 does not state

In §3.2 (lines 173–175) "orthogonality and this full triangularity allow the supplied Jack uniqueness theorem". At its open head, MacdonaldPolynomials §3.1 constructs the monic, dominance-triangular, orthogonal `P_λ^(α)` and proves the form positive definite for real α>0; it states no uniqueness theorem, so an implementer looking for one there finds nothing. The step is elementary and belongs here: if `Q_λ = m_λ + Σ_(μ<λ)(…)m_μ` are pairwise orthogonal for a form that is nondegenerate on each `P_μ`, then by induction on dominance `Q_λ ⊥ P_μ` for `μ<λ`, hence `Q_λ = P_λ`. Write, for instance, "orthogonality and this triangularity determine `Z_λ/c_λ(2)` as `P_λ^(2)` by the triangular Gram–Schmidt argument, using the positive-definiteness at α=2 of MacdonaldPolynomials §3.1".

## N01 — The module docstring no longer says plainly that `Z_λ = J_λ^(2)` is not statable

"needs the stable ring … and the Jack basis … pending constructions" (lines 13–15 of `Suggested.lean`) leaves the reader to infer it, and "pending" describes a moment. "Not statable at the pins: neither library has a Jack basis" says it.

## N02 — Two leftovers of the §3 repairs

In §3.1 the sentence "The ch' isomorphism sends his averaging basis φ_μ to p_μ" (line 157) now repeats the definition two lines above, and "his" has no antecedent. In §3.2 the coefficients `z_(λμ)` (line 171) reuse the letter of `z_μ`; another letter would avoid the clash.

## Previous findings

The previous review (at af78b91) accepted with no finding (no R-numbered remark). Its small corrections and format notes, at this head:

- C01 — repaired: docstring "Normalization sanity check: counting and probability predicates agree"; §1.2 "is the normalization sanity check for that nonzero-order adapter".
- C02 — repaired: `gelfand_iff_fixed_dimension [IsAlgClosed k] … (hcard : (Fintype.card G : k) ≠ 0)`; `matching_isGelfandPair` concludes `IsGelfandPair (k := k)`; Conventions say "algebraically closed field in which |G| is invertible".
- C03 — repaired: §1.3 "these functions satisfy SpecialFunctionsGroupModels §5.2 `IsSphericalFunction` with the discrete topology and uniform probability measure on K"; §5.3 named.
- C04 — repaired: §3.1 "Define `ch'(f)=Σ_(g∈S_(2n)) f(g)p_(type(g))` … Set `φ_μ=1_(H_n g_μ H_n)/|H_n g_μ H_n|`" (leftover sentence: N02).
- C05 — repaired: "the stable ring of SchurWeyl §7.5, the Jack basis of MacdonaldPolynomials §3.1" in both files.
- C06 — repaired: "`Z_λ=c_λ(2)m_λ+Σ_(μ<λ) z_(λμ)m_μ`, `c_λ(2)=∏_(s∈λ)(2a(s)+l(s)+1)`" (the appeal to uniqueness: C01).
- N01 — repaired: closure stated for `rawConvolution`; `{k : Type u} {G : Type v}`; §1.2 "states commutativity against the irreducible fixed-dimension condition".
- N02 — repaired: "pp. 388–390", "2nd ed., 1995", "Chapters 2–3", "shapes (4), (2,2)"; "awaits" and "elaboration baseline" are gone ("pending": N01).
- Question on §2.2 — answered in the text: I.5 Example 5(a) is now cited beside I.8 Examples 5 and 6(a), with printed pages (not checkable here).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `gelfand_iff_fixed_dimension` (alg. closed, `|G|` invertible) | trivial G; C₂, K=1, char 3; S₃, K=1, char 5; S₃, K=1, char 3 (hypothesis dropped) | both sides true; commutative, dims 1,1; noncommutative, dim 2; noncommutative but irreducibles trivial, sign: dims 1,1 | iff holds; `hcard` is needed (char 3 instance) | none |
| same, universes | `V : Type u`, `k : Type u`, `G : Type v` | every irreducible is ≅ one on `Fin d → k : Type u` | quantifier over `Type u` loses nothing | none |
| `matching_isGelfandPair` over every field | n=0; n=1, char 2; general | trivial group; constants c, c′: `c*c′ = 2cc′ = 0` both ways; `x⁻¹ ∈ HxH` (same coset type) then `gelfand_trick`, no division | true in every characteristic | none |
| `convolution_biinvariant` for counting convolution | y = y′b; one-tactic probes | `Σ_y f(axby⁻¹)g(y) = Σ_y′ f(xy′⁻¹)g(y′)`; `simp` with definitions and `aesop` leave the sum reindexing open | true; not padding; implies the normalized form (scalar multiple) | none |
| `gelfand_iff_normalized` | `simp [IsGelfandPair, convolution, funext_iff, hcard]` | closes | holds by unfolding; now marked as a sanity check | none |
| §1.3 `|K|⁻¹Σ_k ω_π(xky)=ω_π(x)ω_π(y)` | C₂, K=1; K=G; general | `sign(xy)=sign(x)sign(y)`; 1=1·1; `tr(π(x)P_Kπ(y)P_K)=ω(x)ω(y)` as `P_K` has rank 1 | is the §5.2 functional equation for uniform ν on K | none |
| §3.1 `ch'`, `φ_μ`, `|H_n|⁻¹ch'(ω_λ)=Z_λ`, isometry | general μ; n=2 | `ch'(φ_μ)=p_μ`; `|D_μ|/|H_n| = 2^(n−ℓ)n!/z_μ`; `(2^(n−ℓ)n!/z_μ)²·2^ℓ z_μ = |D_μ|`; n=2: 8/8=1, 16/8=2 | consistent with the display and the Examples | N02 |
| §3.2 triangularity and `c_λ(2)` | λ=(2), (1,1) | `p_1²+2p_2 = 3m_2+2m_11`, c=3·1; `p_1²−p_2 = 2m_11`, c=2·1 | correct | C01, N02 |
| §3.2 uniqueness step | monic triangular orthogonal `Q_λ`, induction on dominance | `Q_λ ⊥ P_μ (μ<λ)` ⇒ `Q_λ=P_λ`, given `⟨P_μ,P_μ⟩≠0` | elementary; not a theorem of the supplier | C01 |

Rows for untouched statements stand as in the previous review, of af78b91.

- Source locators checked against the text: 0 (see Not verifiable); the seeded sample (§§1.1–3.2) rests entirely on Macdonald's book.
- Library at the pins: `Representation.IsIrreducible` (`Mathlib/RepresentationTheory/Irreducible.lean`); no Gelfand-pair and no Jack declaration in Mathlib or Tau Ceti (the word "Jack" occurs in Mathlib only in author lines).
- Cross-roadmap citations resolved: SpecialFunctionsGroupModels §5.2 (`IsSphericalFunction K ν φ`: continuous, bi-invariant, `φ(1)=1`, `∫_K φ(xky)dν(k)=φ(x)φ(y)`) and §5.3 (fixed-unit-vector coefficients) on main; SchurWeyl §7.5 (stable ring `Λ_R`) on main; MacdonaldPolynomials §3.1 at its open head (`c_λ(α)=∏(αa+l+1)`; its *Needs:* takes the stable ring from SchurWeyl §§7.5, 7.9).
- Dependency check: `depcheck: 48 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder.
- Automatic checks: all passed on this head. Elaboration: `Suggested.lean` gives seven `sorry` warnings and nothing else; no `set_option`, no sorried data. `#check @name` on the three changed theorems matches the README (field and group in independent universes; `hcard` and `[IsAlgClosed k]` present; `matching_isGelfandPair` keeps only `[Field k]`). One-tactic probes on the changed theorems: only the marked sanity check closes.
- Pull request text: pins (Tau Ceti 2fd255d, Mathlib 1b1ccf4, Lean 4.36.0-rc2), "seven `sorry` targets", the repair paragraph and the dependency on MacdonaldPolynomials agree with the head.

Overlap check: read MacdonaldPolynomials, DoubleAffineHeckeAlgebras, SymmetricFunctions as in the previous review, and SpecialFunctionsGroupModels §§5.2–5.3 again for the changed passage; Jack functions: MacdonaldPolynomials §3.1; spherical-function predicate and unitary coefficients: SpecialFunctionsGroupModels §§5.2–5.3 (now cited); the finite criterion, the matching pair and the zonal characteristic: this roadmap. Ownership was checked against the open pull requests whose files were available.

Source independence: changed passages only; 0 passages compared with 0 sources (Macdonald's text could not be read legally); largest share Macdonald 1995, all layer locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: The target is Macdonald 1995, Ch. VII §2: the zonal polynomials of (S_2n, H_n) are the Jack functions at α = 2; it consumes the Jack construction of MacdonaldPolynomials §3.1 (Macdonald; Stanley 1989). Rests on the README and the MacdonaldPolynomials README.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed.: every locator of the sampled sections, and the locators added to §2.2 (I.7 Example 4, p. 117; I.8 Examples 5 and 6(a), p. 138; I.5 Example 5(a), p. 77). No legal copy is available, as in the previous review; the mathematics was computed, the locators were not checked.
- The description's statements about what the author's copy shows at (2.12), (2.23) and on the pages above.

## Source issues

- none

## For the human reviewers

- **Not tested.** Every locator is to Macdonald 1995 (Ch. VII §§1–2, and now I.5, I.7, I.8 examples with printed pages 77, 117, 138), unreadable here; wording and arrangement were not compared with the text.
- **Scope.** The roadmap formalises two sections of one textbook chapter; README "References" lists no research article. The link to Jack functions runs through MacdonaldPolynomials, an open pull request by the same author.
- **Licence.** README "Authorship and sources" and the description say the author's own copy of Macdonald was checked, with page images for the I.5/I.7/I.8 examples; this review could not confirm any locator.
