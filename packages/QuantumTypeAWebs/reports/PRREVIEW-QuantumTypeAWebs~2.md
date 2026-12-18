# Review of QuantumTypeAWebs (pull request #6767 at 92a989d)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 131 lines changed since `8aadf14`, and all three earlier findings are repaired without new defects. The Summary now states the skew Howe functor on the N-bounded quotient, `Suggested.lean` has no `set_option`, and the coproduct and counit of `O_q(n)` rest on two named targets. There is one small correction (a docstring that points at an identity §3.2 does not state), no format note, and three facts for the human reviewers, as before.

## C01 — The docstring of `Oq.comulFree_rel` cites an identity "of §3.2" that §3.2 does not state, and that identity is not the `cross` case for the coproduct

The docstring (line 199 of `Suggested.lean`) says: "for `n = 2` the `cross` case is the coaction identity `(1 − q²) bc + q (ad − da) = 0` of §3.2". An implementer who opens §3.2 finds no such identity: its Checks give the eigenvalues of `c_(V,V)` and `v₁ ∧ v₂ ↦ v₁ ∧ v₂ ⊗ det_q`.

The identity is true, but it is `q` times the `cross` relation itself (with `bc = cb`), and it arises when one checks that the coaction on `Λ(V)` respects `v₂v₁ = −q v₁v₂`: the coefficient of `v₁v₂` in `η(v₂)η(v₁) + q η(v₁)η(v₂)` is `bc + q ad − q da − q² cb`. The `cross` case of this theorem is another equation, in `O_q(2) ⊗ O_q(2)`: `Δ(d)Δ(a) = Δ(a)Δ(d) − (q − q⁻¹)Δ(c)Δ(b)`.

Either write that equation in the docstring, or add the identity to §3.2 as a Check of the coaction on `Λ²` and say in the docstring that it is the analogous check for the coaction.

## Previous findings

- R01 — repaired: "from the quotient of Lusztig's idempotented U̇(gl_m) by the idempotents of the weights outside [0, N]^m, restricted to the N-bounded weights, to OWeb_N over ℚ(q)"; agrees with §5.1's `U̇^N_b(gl_m)`.
- R02 — repaired: no `set_option` in `Suggested.lean`; the file elaborates under the defaults.
- R03 — repaired: `Oq.comulAlgHom` is `RingQuot.liftAlgHom _ ⟨Oq.comulFree n, Oq.comulFree_rel n⟩`, and the counit likewise; the two obligations are the theorems `Oq.comulFree_rel` and `Oq.counitFree_rel`. The docstring of the first is C01.
- C01 (earlier) — repaired: "Brundan's numbering is cited throughout; the arrangement is this roadmap's own."
- C02 (earlier) — repaired: the Hopf-link `example` is proved from `jimboWeightedTrace_skein`; `jimboTrace_one_colour` is marked "sanity check `N = 1`, not a milestone".
- C03 (earlier) — repaired: `Oq.free` is replaced by `Oq.normalMonomial`, `Oq.linearIndependent_normalMonomial` and `Oq.span_normalMonomial`.
- C04 (earlier) — repaired: "That roadmap does not consume this one: it takes the HOMFLY polynomial of braid closures and its sl(N) specializations from Tau Ceti."
- N01 (earlier) — repaired: §5.1 and the Layer 5 *Dependencies* cite SpidersAndWebs §§5.1–5.4; §6.2 and the Layer 6 *Dependencies* cite SpidersAndWebs §2.3; the table row has QuantumGroupsAtRootsOfUnity §1.1.
- N02 (earlier) — repaired: the four declarations have docstrings, and the module docstring says the q-Schur algebra needs a `Coalgebra` structure on the degree-`r` part of `Oq n`.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, skew Howe (R01) | `m = N = 2`, `λ = (2,0)` | in the quotient `E1_(2,0)` has target `(3,−1)`, so `FE1_(2,0) = 0`; image `0`; §5.1's last Check agrees | sound | none |
| `Oq.comulFree_rel` | `n = 1`; `n = 2`, `row` case `ab = q ba` | `n = 1`: no relation. `Δ(a)Δ(b) − qΔ(b)Δ(a)`: `a²⊗(ab − q ba) = 0`, `b²⊗(cd − q dc) = 0`, middle `ab⊗(ad + q⁻¹cb − q bc − da) = 0` | true; not closed by `rfl`, `simp`, `exact?` | C01 (docstring only) |
| `Oq.counitFree_rel` | `n = 2`, all four cases | `cross`: `1·1 = 1·1 − (q−q⁻¹)·0·0`; `row`, `col`: `0 = q^(∓1)·0`; `comm`: both diagonal needs `j = i < k = l < j`, so `0 = 0` | true; `cases h <;> simp` leaves goals | none |
| `Oq.normalMonomial` | `n = 0, 1, 2`, elaborated | `1`; `x_(1,1)^M`; `x_(2,1)^· x_(1,1)^· x_(2,2)^· x_(1,2)^·`: `j` increasing, `i` decreasing within a column | equals README §3.1 and Brundan (3.10) (Brundan line 580), (3.14) (line 598) | none |
| `Oq.linearIndependent_normalMonomial`, `Oq.span_normalMonomial` | `n = 0`; `n = 1`; `n = 2` degree 2; wrong model `q ↦` commutative | `A` with basis `{1}`; `A[x]` with basis `x^m`; 10 exponent matrices of total 2, the rank in §3.1's Check; the zero algebra fails independence, which `Oq.free` did not see | true by Brundan (3.10); neither closes with one tactic | none |
| §6.4 Hopf-link `example` | general `N`; `N = 1` | proof elaborates; `N = 1`: `1 + (q − q⁻¹)q = q²`, and `q⁻²·q² = 1` | sound, proved | none |
| `jimboTrace_one_colour` | `N = 1`, `β = σ₁²` | weighted trace `q²`, writhe factor `q⁻²`, value `1` | true; marked a sanity check | none |
| §5.1 *Needs*, rungs route | SpidersAndWebs §5.2 | states the weight space of `λ` is `Λ^(λ₁) ⊗ ⋯ ⊗ Λ^(λ_m)` | citation supports the route | none |
| §6.2(9) *Needs* | SpidersAndWebs §2.3 | defines ladders and rungs as images of `E_i^(r)1_λ`, `F_i^(r)1_λ` | citation supports the use | none |

The rows of the previous review, of `8aadf14`, stand for every statement the change does not touch.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1 | SpidersAndWebs §§5.1–5.4 | yes | yes | quotient `U̇^n(gl_m)`; weight spaces (§5.2); action `Φ` (§5.3); `Ψ^n_m`, bijective for equal totals (§5.4) |
| 5.1 | QuantumEnvelopingAlgebras §5.3 | yes | yes | the modified algebra; unchanged citation |
| 6.2 | SpidersAndWebs §§1.2, 1.3, 2.3, 3.2, 3.3, 5.5, 6.2 | yes | yes | §2.3 rungs, new; §5.5 braiding over `A[s]`, `sⁿ = q` |
| 6.2 | QuantumGroupsAtRootsOfUnity §§2.1–2.3 | yes | yes | unchanged citation |
| Downstream consumers | EquivariantGlNLinkHomology §§2.2, 2.4 | yes | yes | crossing complexes of ladder webs; Euler characteristic as `homflySpecialization` of `MarkovBraid.homfly`; not a supplier |
| supplier table (for §3.7) | QuantumGroupsAtRootsOfUnity §1.1 | yes | yes | the category `Rep_q(G)` |

- Source locators checked against the text: 2, Brundan (3.10) and (3.14) in arXiv v4, for the new `Oq.normalMonomial`.
- Cross-roadmap citations resolved on main: the six rows above; the anchors `#22-crossing-complexes` and `#11-the-category-rep_qg` match the headings.
- Elaboration: `Suggested.lean` elaborates with eight `sorry` warnings (`eraseZero_flip`, `eraseZero_eraseZero`, `Oq.comulFree_rel`, `Oq.counitFree_rel`, `Oq.comul_coassoc`, the two basis theorems, `jimboTrace_one_colour`) and no other message. `#check @name` on the eleven changed or new declarations: each type mentions `n` explicitly; no binder is lost.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on the eight `sorry` theorems: none closes.
- Automatic checks: all pass; the targeted build passes. Dependency check: `depcheck: 41 roadmaps, 138 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- No file outside the roadmap folder is changed.
- The pull request's title and description agree with this head: the paragraph on `Suggested.lean` names the two relation targets, the basis of normally ordered monomials, the proved Hopf-link value and the sanity check at `N = 1`.

Overlap check: read SpidersAndWebs, TwoKacMoodyAlgebras and EquivariantGlNLinkHomology on main; the change adds no object; the upward `gl_N` web category stays with SpidersAndWebs §6.1, cited from §5.2; EquivariantGlNLinkHomology shares nothing and is no longer named a consumer. Ownership against the open revisions of SpidersAndWebs and QuantumGroupsAtRootsOfUnity was not checked beyond the overlap facts, which list no dropped id.

Source independence: changed passages only; 4 passages compared with 1 source (Brundan, arXiv v4, at (3.5), (3.6), (3.10), (3.14)), none shared; largest share Brundan, 67 of 122 locators, as in the previous review; no layer added, removed or reordered, so the contents were not compared again. The published version of Brundan could not be read.

Research link: Layers 1–5 state the web presentation theorems of Cautis–Kamnitzer–Morrison (2014), Tubbenhauer–Vaz–Wedrich (2017), Elias (2015) and Brundan (2025) integrally for `gl(N)`; Layer 6 gives the coloured `gl(N)` link invariants and HOMFLYPT specializations that functorial `gl(N)` link homology decategorifies to. Rests on the README's sources, as read in the previous review.

Scope: mainstream mathematics — Cautis–Kamnitzer–Morrison, Math. Ann. 360 (2014); Tubbenhauer–Vaz–Wedrich, Algebr. Geom. Topol. 17 (2017); Brundan, Pacific J. Math. 336 (2025); Lacabanne–Tubbenhauer–Vaz, J. Comb. Algebra 7 (2023), which asserts the integral planar theorem. Venues verified from the publishers' DOI records. Elias is a preprint, used beside these.

## Not verifiable

- Brundan, published version (Pacific J. Math. 336): not readable legally. (3.10) and (3.14) were read in arXiv v4, where they are numbered with dots; the hyphenated numbers and the page numbers of the published version were not checked.
- The items of the previous review stand: the equation-number shift between arXiv v4 and the published Brundan, the page numbers of Lacabanne–Tubbenhauer–Vaz, and the sources cited through Brundan, TVW or LTV.

## Source issues

- none

## For the human reviewers

- Not tested: Brundan's paper carries 67 of the README's 122 source locators. Its published text could not be read; wording and arrangement were compared with arXiv v4 only.
- Licence: [Baumann] is an unpublished preprint on its author's page, used as a dictionary of conventions in §3.6. [WW] (arXiv:2610.29748) is a preprint, cited once in *Scope and ownership*.
- Scope: the README ends with a `## Contributors` section naming three people, one of them a coauthor of the refereed source [TVW], and the description asks for expert review of Layer 3 and of §4.3.
