# Review of DoubleAffineHeckeAlgebras (pull request #4805 at 29391e0)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 61 lines changed since 36ddf2f finds no finding, no small correction and no format note. The alcove-walk expansion of §3.3, false at the previous head, now returns the `E_(1,0)` and `E_(2,0)` of §2.1: I rebuilt both from §2.1's recurrences and recomputed every walk of the two Checks, and the fold signs and multipliers agree with Ram–Yip's own rank-one example after the stated inversion of q, t and v. The two Macdonald books still could not be read, which is left to the human reviewers.

## Previous findings

- R01 — repaired: "`E_a=C_a⁻¹Σ_p x^(wt(p))v^(-ℓ(φ(p))) ∏_(k∈f⁺(p)) v⁻¹(1-t)c_k/(1-c_k) ∏_(k∈f⁻(p)) v⁻¹(1-t)/(1-c_k)`", with `C_a=v^(-ℓ(m_a))` and a walk-by-walk Check for (1,0) and (2,0); all values recomputed (table below).
- C01 — repaired: "for a positive finite coroot γ, the positive side of `H_(γ,j)` is `⟨x,γ⟩>j` … A fold is positive when the walk remains on that side", and the walk starts "at the alcove of g".
- N01 — repaired: "obtain `b_λ=H_λ⁻¹=∏_(s∈λ)b_λ(s)`, distinguishing the scalar b_λ from each local factor b_λ(s)"; the product of the local ratios of line 135 is the inverse of `H_λ` of line 140.
- N02 — repaired: the References entry now reads "translated by explicit inverse parameters and fold signs in §3.3", and the sentence on opaque stand-ins is gone.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.3 parameter adapter (sample) | identity in v, t, c with `t=v²` | `v(1-t⁻¹)/(1-c⁻¹) = v⁻¹(1-t)c/(1-c)`; times `c⁻¹` gives `v⁻¹(1-t)/(1-c)`; `v_RY^ℓ = v^(-ℓ)` | holds | none |
| 3.3 Check, a=(1,0) | `r s_0·0`; fold term; q=3/7,t=5/2 and q=−2/3,t=7/5 | `r s_0·0=(1,0)`; `v⁻¹·v⁻¹(1-t)qt/(1-qt)=q(1-t)/(1-qt)`: 9 and 4/29; §2.1 recurrences give 9 and 4/29 | holds | none |
| 3.3 Check, a=(2,0): endpoints and `c_k` | action on compositions; root sequence | `r²s₁s₀·0=(2,0)`, `r²s₀·0=(0,2)`, `r²s₁·0=r²·0=(1,1)`; `β_1=-α_1+2δ`, `β_2=-α_1+δ`, so `(c_1,c_2)=(q²t,qt)` | holds | none |
| 3.3 Check, a=(2,0): four contributions | each row from the displayed formula | row 2: `v⁻²(1-t)q²t/(1-q²t)`; row 3: `v⁻²(1-t)qt/(1-qt)`; row 4: `v⁻²(1-t)²q²t/((1-q²t)(1-qt))`; equal to the table | holds | none |
| 3.3 Check, a=(2,0): total against §2.1 | `E_(2,0)` built by cyclic then rank-one recurrence from `E_0=1`; same two (q,t) | `x₁x₂`: −90/53 = −90/53, 4/17 = 4/17; `x₂²`: −27/53, −8/17 both sides; `Y_1E=q²E` | holds | none |
| 3.3 fold signs against the source | Ram–Yip §4.1, expansion of `E_(-2ω)` (RamYip2008 lines 430–436), then `q,t↦q⁻¹,t⁻¹` | source: single folds without `c`, double fold `(1-t)/(1-q²t)·(1-t)qt/(1-qt)`; inverted: the three table coefficients | agrees: pos, pos, (pos, neg) | none |
| 3.3 `C_a=v^(-ℓ(m_a))` | a=(1,0), (2,0), (0,1); Remark 3.2 | crossing walk has direction id, `C=1`; (0,1): sum `v⁻¹x₂`, `C=v⁻¹`; source top term `t^(ℓ(m)/2)` | holds | none |
| 3.2 `b_λ=H_λ⁻¹=∏_s b_λ(s)` | termwise; λ=(1) | `∏(1-q^a t^(l+1))/(1-q^(a+1)t^l)` is `H_λ⁻¹`; λ=(1): `(1-t)/(1-q)` | holds | none |

The rows for the untouched statements stand as in the previous review, of `36ddf2f`.

Overlap check: read MacdonaldPolynomials, AffineHeckePolynomialRepresentations, FiniteGelfandPairsAndZonalPolynomials (their scope as in the previous review; the change adds no object); `E_a`, alcove walks, closed evaluation, Pieri and norm formulas: owner DoubleAffineHeckeAlgebras; `P_λ`, `D_N^r`, Hall form: owner MacdonaldPolynomials; `X,T` generators and the Demazure–Lusztig action: owner AffineHeckePolynomialRepresentations.

Source independence: changed passages only; 3 passages compared with 1 source (RamYip2008 at (2.20), Theorem 3.1, Remark 3.2), none shared; largest share Macdonald2003, about 22 of 36 locators; the change adds, removes or reorders no layer, so the arrangement was not compared again; the text and contents of Macdonald2003 could not be read.

Research link: Layers 1–3 are the `GL_N` case of Cherednik's double affine Hecke algebra proof of Macdonald's evaluation, duality and norm conjectures (Macdonald 1995, 2003), and §3.3 is the Ram–Yip (2008) alcove-walk formula; rests on the README's references and the text of RamYip2008.

- Source locators checked against the text: 4 (Ram–Yip (2.20), Theorem 3.1, Remark 3.2, and the type `A_1` example of §4.1 used as the sign witness).
- Library declarations opened at the pin: none new; the change touches no Lean statement and no library citation.
- Cross-roadmap citations resolved: none added or changed by the diff; the tools report no citation found nowhere and no dropped id.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged since 36ddf2f): two `sorry` warnings and nothing else; the four elaborated signatures lose no binder.
- Automatic checks: all passed; no file changed outside the folder.
- The title and description were read against the head: the adapter, fold multipliers, the two Checks and the `b_λ` clause are as described; no sentence contradicted.

## Not verifiable

- Which side of a wall a "positive fold" stays on is defined in Ram–Yip by pictures that the text extraction does not carry; the signs were checked against the multipliers of the source's worked `A_1` example instead, which they match.
- Macdonald, *Affine Hecke Algebras and Orthogonal Polynomials* (2003) and *Symmetric Functions and Hall Polynomials* (1995): no legal copy in the sources cache; the diff changes none of their locators.
- Yip's 2010 thesis, Chapter 2: not in the sources cache; cited as supplementary only.

## Source issues

- none

## For the human reviewers

- Not tested: Macdonald2003, the source with the largest share of locators (about 22 of 36), could not be read; wording and section-level arrangement were not compared with it. The description says its pages were read from the author's own copy.
- Scope: `TauCetiRoadmap/DoubleAffineHeckeAlgebras/README.md` lines 297–299 credit the original drafting to an AI system ("sol 6.1"); the subject has a refereed literature (Macdonald 1995, 2003; Sahi, Annals 1999; Ram–Yip).
