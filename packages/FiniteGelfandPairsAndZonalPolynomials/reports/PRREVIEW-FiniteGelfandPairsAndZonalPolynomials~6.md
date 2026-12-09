# Review of FiniteGelfandPairsAndZonalPolynomials (pull request #4806 at 2aa82be)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 20 lines changed since ccf75e1 found no false or unsupported statement. §3.2 now carries its own uniqueness argument (induction on dominance against the orthogonal `P_μ`), which was checked to be valid for the partial order and to use only what MacdonaldPolynomials §3.1 states; the isometry sentence of §3.1 and the n=2 norms were recomputed. There are no small corrections and one format note. Macdonald's book still could not be read legally, so its locators remain unchecked; that is left to the human reviewers.

## N01 — The isometry of §3.1 does not name the form on its target

"Prove that `|H_n|⁻¹ch'` is an isometry for Macdonald’s counting pairing" (§3.1, line 157) names the pairing on the functions only; the form on the symmetric-function side, `⟨p_μ,p_ν⟩_2=δ_(μν)2^(ℓ(μ))z_μ`, first appears in §3.2. Adding "onto degree n with the form `⟨·,·⟩_2` of §3.2" would make the sentence self-contained.

## Previous findings

The previous review (at ccf75e1) accepted with no finding (no R-numbered remark). Its small correction and format notes, at this head:

- C01 — repaired: "Orthogonality and this triangularity determine `Z_λ/c_λ(2)` as `P_λ^(2)` by the triangular Gram–Schmidt argument, using positive definiteness at α=2 from MacdonaldPolynomials §3.1. Own the uniqueness argument here".
- N01 — repaired: "Not statable at the pins: neither library has a Jack basis, so the headline Z_λ = J_λ^(2) requires the stable ring of SchurWeyl §7.5, the Jack basis of MacdonaldPolynomials §3.1".
- N02 — repaired: the repeated sentence is gone ("Prove that `|H_n|⁻¹ch'` is an isometry …"); the lower coefficients are `d_(λμ)`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.2 uniqueness argument (changed) | monic triangular pairwise-orthogonal `Q_λ`; dominance a partial order (incomparable pairs from n=6) | `Q_λ−P_λ ∈ span{m_μ: μ<λ} = span{P_μ: μ<λ}`; orthogonal to each `P_μ=Q_μ`, `μ<λ`; norms nonzero ⇒ difference 0 | valid; uses pairwise orthogonality of all `P_μ`, triangularity and nonzero norms only | none |
| §3.2 inputs from MacdonaldPolynomials §3.1 | α=2 | supplier states monic, dominance-triangular, orthogonal `P_λ^(α)`; no poles and positive definite for real α>0; form `z_λ α^ℓ(λ)` | matches `⟨p_μ,p_ν⟩_2=2^ℓ z_μ` here | none |
| §3.2 triangular display with `d_(λμ)` and the norm | λ=(2), (1,1) | `p_1²+2p_2=3m_2+2m_11`, c=3; `p_1²−p_2=2m_11`, c=2; norms 8+4·4=24, 8+4=12; `4!/1`, `4!/2` | correct; P_(2)=m_2+(2/3)m_11 ⊥ m_11-multiple: 8−2·4=0 | none |
| §3.1 isometry of `|H_n|⁻¹ch'` (changed sentence) | `f=1_(D_μ)`, general μ; n=2 | `|D_μ|=|H_n|²/(2^ℓ z_μ)`; `(|D_μ|/|H_n|)²·2^ℓ z_μ=|D_μ|`; n=2: 8 and 16 | isometry for the counting pairing; probability pairing differs by (2n)! as stated | N01 |
| Module docstring "neither library has a Jack basis" | pinned Mathlib and Tau Ceti | no Jack declaration in either (no file of Tau Ceti contains the word) | true | none |

Rows for untouched statements stand as in the previous review, of ccf75e1.

- Source locators checked against the text: 0 (see Not verifiable); the seeded sample (§§1.1–3.2) rests on Macdonald's book.
- Library at the pins: search for Jack declarations in Mathlib and Tau Ceti, none; `Suggested.lean` statements unchanged (the diff touches only the module docstring).
- Cross-roadmap citations resolved: MacdonaldPolynomials §3.1 at its open head (construction, `c_λ(α)`, positive definiteness; no uniqueness theorem is needed from it any more); SchurWeyl §7.5 as before.
- Dependency check: `depcheck: 48 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder.
- Automatic checks: all passed on this head. Elaboration: seven `sorry` warnings and nothing else; no `set_option`, no sorried data; the eleven elaborated signatures are those of ccf75e1.
- Pull request text: "Section 3.2 now owns the triangular Gram–Schmidt uniqueness argument", "lower monomial coefficients have a distinct label", "documentation only" and the dependency on MacdonaldPolynomials agree with the head.

Overlap check: read MacdonaldPolynomials, DoubleAffineHeckeAlgebras, SymmetricFunctions as in the previous review, and MacdonaldPolynomials §3.1 again for the changed passage; Jack functions and the α-Hall form: MacdonaldPolynomials §3.1; the uniqueness step for the zonal comparison, the matching pair and the zonal characteristic: this roadmap. Ownership was checked against the open pull requests whose files were available.

Source independence: changed passages only; 0 passages compared with 0 sources (Macdonald's text could not be read legally); largest share Macdonald 1995, all layer locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: The target is Macdonald 1995, Ch. VII §2: the zonal polynomials of (S_2n, H_n) are the Jack functions at α = 2; it consumes the Jack construction of MacdonaldPolynomials §3.1 (Macdonald; Stanley 1989). Rests on the README and the MacdonaldPolynomials README.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed.: every locator of the sampled sections (VII.1–2 with pages, and the I.5, I.7, I.8 examples of §2.2). No legal copy is available, as in the previous reviews; the mathematics was computed, the locators were not checked.
- The description's statement that these locators were checked in the author's copy.

## Source issues

- none

## For the human reviewers

- **Not tested.** Every locator is to Macdonald 1995 (Ch. VII §§1–2, and I.5, I.7, I.8 examples with printed pages 77, 117, 138), unreadable here; wording and arrangement were not compared with the text.
- **Scope.** The roadmap formalises two sections of one textbook chapter; README "References" lists no research article. The link to Jack functions runs through MacdonaldPolynomials, an open pull request by the same author.
- **Licence.** README "Authorship and sources" and the description say the author's own copy of Macdonald was checked; this review could not confirm any locator.
