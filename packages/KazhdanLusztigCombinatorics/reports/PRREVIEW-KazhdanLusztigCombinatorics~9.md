# Review of KazhdanLusztigCombinatorics (pull request #5472 at f956573)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 63 changed lines since `d39b787`. Accepted: no finding. Every statement of the new §1.4 (local nilpotence of `B=P−δ`, the two-sided inverse J, the two signed identities for Q, the strict-chain formula, `Q(0)=1`, the coefficient bound, the cover and S₃ checks) was derived by hand from §§1.1–1.3 and recomputed on all comparable pairs of S₃ and S₄; the previous review had no finding to repair. Two small corrections and one format note, none blocking; the book carrying most of the locators could not be read, which is left to the human reviewers.

## C01 — §1.4 is statable against the definitions `Suggested.lean` already has, yet it has no Lean statement, unlike §§1.1–1.3

Every other unit of Layer 1 has its acceptance statement in `Suggested.lean` (`interval_finite`, `exists_unique_R`, `exists_unique_P`, `P_constant`), so an implementer of §1.4 has prose only and nothing fixes the sign convention formally; the last sentence of the section's `*Needs:*` paragraph ("Suggested.lean remains unchanged; …", line 180) says the omission is deliberate but gives no reason, and the module docstring does not name the inverse family as not statable. It is statable: on a scratch copy of the file the following elaborates under the existing header, with `sorry` the only warning.

```lean
def QConditions (cs : CoxeterSystem M W) (P Q : W → W → Polynomial ℤ) : Prop := by
  classical
  exact (∀ u v, ¬ cs.BruhatLE u v → Q u v = 0) ∧
    (∀ u v, cs.BruhatLE u v → intervalConvolution cs
        (fun a b => (-1) ^ (cs.length b - cs.length a) * P a b) Q u v = if u = v then 1 else 0) ∧
    (∀ u v, cs.BruhatLE u v → intervalConvolution cs Q
        (fun a b => (-1) ^ (cs.length b - cs.length a) * P a b) u v = if u = v then 1 else 0)
theorem exists_unique_Q (cs : CoxeterSystem M W) (R P : W → W → Polynomial ℤ)
    (hR : RConditions cs R) (hP : PConditions cs R P) :
    ∃! Q : W → W → Polynomial ℤ, QConditions cs P Q := by sorry
```

The constant coefficient and the bound (`(Q u v).coeff i = 0` when `u ≠ v` and `ℓ(v) − ℓ(u) ≤ 2i`) elaborate the same way. The smallest repair is to add such declarations at the end of the namespace body, or to say in the module docstring that §1.4 is stated in the README only.

## C02 — The ownership paragraph and the opening sentence still list only the R/P families

"This roadmap owns … R/P families and their finite-Weyl comparison, distinguished masks, …" (the ownership paragraph, line 304) and the opening sentence (line 3) do not mention the inverse family, so a reader checking who owns inverse Kazhdan–Lusztig polynomials finds the owner only by its heading. No other roadmap, on main or open, states them. A clause "and the inverse family of §1.4" appended to the ownership sentence would do.

## N01 — Process sentences and one plain-letter ring in §1.4

The `*Needs:*` paragraph of §1.4 ends with two sentences about the state of the work rather than the mathematics: "No uninspected affine inversion paper or numbered inverse-KL theorem is credited with this derivation" and "Suggested.lean remains unchanged; the added native definitions and proofs are unimplemented and UNRUN" (lines 178–181). A reader a year on cannot use them; "the derivation above is self-contained and cites no inverse-KL theorem" says what is needed. In the first line of the section `Z[q]` would be `ℤ[q]`, as elsewhere in the README.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.4 `B^{*m}(u,v)=0` for `m>d(u,v)` | general; `e<s₁s₂` | B has zero diagonal, so terms are strict chains with m edges; each edge raises ℓ by ≥1, so `m≤d`. `e<s₁s₂`: `B²=2`, `B³=0` | true | none |
| §1.4 `P*J=δ`, `J*P=δ` | general; all 24²pairs of S₄ | `(δ+B)Σ_(m≤d)(−1)^m B^m = δ+(−1)^d B^(d+1) = δ`; S₄: 0 violations | true | none |
| §1.4 two signed identities for `Q=εJ` | general; S₃, S₄ all comparable pairs | `Σε(u,x)P_(u,x)ε(x,v)J(x,v)=ε(u,v)(P*J)(u,v)=δ`; same on the right; S₃, S₄: 0 violations in both | true; agrees with the convention `Q_(u,v)=P_(w₀v,w₀u)` on S₃, S₄ (computed, not claimed) | none |
| §1.4 sign `ε(u,x)ε(x,v)=ε(u,v)` | `u≤x≤v` | `d(u,x)+d(x,v)=d(u,v)`; `f↦εf` preserves convolution and δ | true | none |
| §1.4 strict-chain formula | `e<s₁s₂`; S₄ | one-edge chain `(−1)^(2+1)·1=−1`, two two-edge chains `+1` each: total 1; S₄ recursion over chains reproduces Q everywhere | true | none |
| §1.4 `J(0)=μ`, `Q(0)=1` | S₃, S₄; wrong model `Q=J` | `P(0)=ζ` gives `J(0)=ζ⁻¹=μ=ε`, `Q(0)=ε²=1`; S₄: constant coefficient 1 on all pairs. `Q=J` would give `−1` on covers | true; the sign convention is pinned by the cover check | none |
| §1.4 coefficients with `2i≥d(u,v)` vanish, `u<v` | covers; S₄ `1324<3412` (d=3) | edge bounds `2deg P_e≤d_e−1` sum to `d−m≤d−1`; cover: `Q=P=1`, degree 0, `2·0<1`; `Q_(1324,3412)=1+q`, `2·1<3` | true | none |
| §1.4 covers and S₃ have `Q=1` | all covers of S₄; S₃ | cover: single chain, `(−1)^(1+1)P=1`; S₃: `P=ζ` so `J=μ`, `Q=1`; S₄ has 6 pairs with `Q=1+q`, so the check is not vacuous | true | none |
| §1.3 `P_(2134,4231)=P_(1324,3412)=1+q` (cited by the computation) | S₄ | both recomputed from the R recursion and truncation: `1+q` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | no other roadmap | n/a | n/a | its `*Needs:*` names §§1.1–1.3 of this roadmap and Mathlib only |

- Source locators checked against the text: 0; §1.4 gives two section references into Björner–Brenti (§5.1, §2.7), not readable; its own statements are derived in the section from §§1.1–1.3, and each derivation was redone above.
- Library declarations opened at the pin: `IncidenceAlgebra`, `IncidenceAlgebra.mu`, `mu_mul_zeta`, `zeta_mul_mu` in `Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean` (multiplication needs `[Preorder α] [LocallyFiniteOrder α]`; no general inverse of a unit-diagonal element there, so J is not a duplicate); `CoxeterSystem.bruhatPartialOrder` in `TauCeti/GroupTheory/Coxeter/Bruhat.lean` (a `def`, not an instance; §1.1 supplies local finiteness).
- Cross-roadmap citations resolved: none added. No roadmap on main or at an open head cites §1.4 or states inverse Kazhdan–Lusztig polynomials.
- Record: the head keeps all three layers and every unit of the README at the merge base; 63 insertions, 0 deletions; §1.4 stands after §1.3 at the end of Layer 1 with the next free id.
- Dependency check: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: six `sorry` warnings, nothing else; the file is unchanged since the merge base, so the one-tactic probe and the comparison of elaborated types stand.
- Pull request text: read against this head; "Only README.md changes", the description of §1.4 and its exclusions agree with the diff. No file changed outside the folder. The other open pull request touching this folder merges cleanly with this one.
- Downstream use: existence and uniqueness of Q with both signed identities, constant coefficient 1 and the bound, 5 clauses: Bruhat order → `CoxeterSystem.BruhatLE`; P → `PConditions` (§1.3); convolution → `intervalConvolution`; finiteness → `interval_finite` (§1.1); Möbius function → §1.2 with Mathlib `IncidenceAlgebra.mu`. The scratch statement of C01 elaborates.
- Overlap check: read RootSystems, MatroidKazhdanLusztigPolynomials, SpringerResolutionAndCharacteristicCycles; nothing shared with the change (the matroid polynomials are a different family on lattices of flats; the finite-Weyl KL basis stays with SpringerResolutionAndCharacteristicCycles §11.3, cited in §1.3 and untouched).

Source independence: changed passages only; 0 passages compared with sources (the added section derives its statements and cites Björner–Brenti by section only; D93 is not cited in it); largest share Björner–Brenti 2005, 21 of 25 locators; its text and table of contents could not be read; the diff adds a unit to an existing layer and adds, removes and reorders no layer.

Research link: Layer 1 constructs the R and P polynomials of Kazhdan–Lusztig 1979 and now their incidence inverses; Layer 2 is Deodhar 1985 and Dyer 1993; Layer 3 the lattice-path formula of Brenti 1998, as the README's references give them. SpringerResolutionAndCharacteristicCycles §11.3 on main uses `P_(x,y)(1)` (its README).

## Not verifiable

- The section references of §1.4 into Björner–Brenti, *Combinatorics of Coxeter Groups* (§5.1, §2.7): the text is not among the sources held for this roadmap and no legal copy was found. The statements of §1.4 do not rest on them: they follow from §§1.1–1.3 as checked above.
- Wording and arrangement against that book, for the same reason.
- Ownership against open pull requests was checked only for the open roadmaps whose heads were available to this review.

## Source issues

- none

## For the human reviewers

- **Not tested.** Björner–Brenti (2005) carries 21 of 25 locators and could not be read legally: the wording of §1.4 was not compared with it. §1.4 credits no source for the inverse family and derives it in place.
