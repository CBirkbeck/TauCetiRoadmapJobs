# Review of QuasiHopfAlgebrasAndTwists (pull request #5372 at 3e66231)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 220 changed lines since `21a025e`. Changes are needed: the new 4.3 applies the Dong–Lin–Ng congruence and Galois theorem as if a supplier provided it, and no roadmap on `main` does; the new 4.4 rests its group-order bound and group-table coverage on a part of HopfBraidingAndDoubles that `main` does not contain. The mathematics the change itself states was recomputed (the two-twist gauge algebra of 2.2 by hand; the cocycle, block-isomorphism, equivariance and `S`/`T` identities of 4.3 numerically on `S₃`, `D₄`, `C₃` and `C₂³`) and holds, and its corrections of the printed formulas of [GM] and [CGR] are right. There are five small corrections (one on untouched text) and three format notes; the unread [Kassel] locators and the printed pages of Dong–Lin–Ng are left to the human reviewers.

## R01 (P2) — 4.3 applies the congruence and Galois theorem for modular categories, and no layer, supplier section or library declaration provides it

An implementer of 4.3 is told to "apply Theorem II with its actual-category hypotheses to obtain Γ(ordT)⊆kerρ" and that "the generic theorem and certificate suppliers retain their owners" (lines 390–397), but there is no owner to take the theorem from, so the stated conclusion (the kernel of the `S`/`T` representation of the twisted double contains `Γ(ord T)`, and the signed-permutation Galois laws) cannot be reached from what the repository plans. On `main`, BraidedFusionAndModularData §3.2 says in terms that it does not assert a congruence-kernel theorem; ModularDataClassificationCertificates §2.1 and ModularRepresentationCertificates §§4.1–4.2 take kernel containment and the Galois laws as hypotheses; no roadmap on `main` or in an open pull request states Theorem II of Dong–Lin–Ng as a target (the open QuantumGroupModularData also only cites the paper). The source itself is as described: Theorem II(i) gives a congruence kernel of level `ord ρ(t)`, and with `p⁺ = p⁻ = |G|` the pair `(S/|G|, T)` is one of its modular representations (arXiv:1201.6644v7, Theorem II and §1.3), so the specialization is correct once the theorem is available.

The smallest change: state the congruence and Galois conclusions of 4.3 as conditional, in the form the two certificate roadmaps already use (this section proves that the twisted double's centre category, its `S` and its `T` satisfy the hypotheses of Theorem II; kernel containment follows when that theorem is supplied), and replace "retain their owners" by a sentence saying that the general theorem is outside this roadmap and owned by none on `main`. Alternatively name the roadmap and section that owns it, if one is intended.

## R02 (P2) — 4.4 takes its group-order bound and its group-table coverage from HopfBraidingAndDoubles, which does not state them on `main`

"Reuse HopfBraidingAndDoubles' class-equation order proof with k(G)≤Q to obtain `|G|≤Q^(2^(Q−1))`. Combine its bounded Fin n group-table coverage …" (lines 427–429) points at no section, and HopfBraidingAndDoubles on `main` (Layers 0–3, §§0.1–3.2) contains neither a class-equation bound nor any statement about group structures on `Fin n`. Both exist only in an open revision of that roadmap (an unnumbered section "Effective rank bound and finiteness of the finite-group family"), which this roadmap, being on `main`, cannot take as a supplier and which neither the description nor its dependency list names. The finiteness theorem of 4.4 therefore rests on an input nobody on `main` provides.

The bound itself is right and short: with centralizer orders `d₁≤…≤d_k=|G|` and `Σ1/d_i=1`, induction gives `d_j≤k^(2^(j−1))`, and `k≤Q` gives `|G|≤Q^(2^(Q−1))` (values: `Q=1`: 1; `Q=2`: 4 ≥ 2; `Q=3`: 81 ≥ 6; `Q=4`: 65536 ≥ 42). The smallest change is to state it in 4.4 itself with its two-line route from Mathlib's `sum_conjClasses_card_eq_card` (`Mathlib/GroupTheory/ClassEquation.lean`) and the finiteness of group structures on a fixed finite type, with a sentence saying that the untwisted case belongs to HopfBraidingAndDoubles; the citation by section can replace it once that section is on `main`.

## C01 — 4.4 never states its finiteness theorem with its quantifiers, and its boundary case `R=0` has no value of the bound

The section says "Combine … with all μ_n cocycles and the exact projective-rank filter. Prove both retained-candidate validity and coverage" (lines 428–431), which describes a filtering procedure but leaves the theorem to be inferred. What the argument proves is: for each `R≥1`, every pair (finite `G`, class in `H³(G,U(1))`) with `r_α≤R` is isomorphic to a group structure on `Fin n` with `n≤Q^(2^(Q−1))`, `Q=⌊(R+1)/2⌋`, carrying a normalized `μ_n`-valued 3-cocycle, so there are finitely many up to isomorphism and cohomology. Saying that in one sentence would fix the target. "Include R=0" (line 433) then needs its own clause: at `R=0` no group qualifies (`r_α≥1`), while `Q=0` makes `Q^(2^(Q−1))` meaningless (exponent `2^(−1)`; in natural-number arithmetic `0^1=0`).

## C02 — 4.2 now takes its multiplication coefficient from 4.3, which is stated only over ℂ with `U(1)` values

4.2 constructs `D^ω(G)` for `ω∈Z³(G,k×)` over any field, and the changed sentence (lines 305–307) defines its product by "the explicit corrected CGR transgression of §4.3", a section that opens "Specialize this example to finite G over ℂ and normalized ω:G³→U(1)" and that itself builds on 4.2; 4.2's *Needs:* line does not list it. The formula for `b_a` and its twisted cocycle identity are purely algebraic and hold over any `k×` (checked numerically for generic phases), so nothing is false; a reader of 4.2 alone cannot tell that. Either display `b_a` and the identity in 4.2 at its own generality and let 4.3 refer back, or add to 4.2 that the formula of 4.3 is used verbatim with values in `k×`.

## C03 — 4.3 and 4.4 name several suppliers only generically

"PivotalSpherical and modular category/certificate suppliers retain their owners" (lines 447–448), "the required bijective-antipode and rigid-category suppliers" (2.2, line 210) and "The ordinary R/ribbon dictionary is consumed from HopfBraidingAndDoubles" (line 221) give no section, and 4.3–4.4 have no *Needs:* line, so an implementer cannot tell what is taken from where. What the text uses exists on `main`: HopfBraidingAndDoubles §§1.1 and 2.2 (R-matrix and ribbon dictionaries), BraidedFusionAndModularData §2.3 (the centre of a spherical fusion category over ℂ is modular) and §3.1 (Gauss sums), PivotalSpherical §8.1 (`Vec_G^ω`), 1.2 here (bijective antipode). Naming them, and listing BraidedFusionAndModularData in the supplier contracts, would close this.

## C04 — The description does not name the supplier the change adds

The description says the extension "uses the existing native positive-degree cohomology annihilation theorem and the previous class-equation group bound". The head adds a supplier subsection for CohomologyOfGroups (§6.1, normalized cochains) and narrows the InductionRestriction contract from Layer 7 to §§7.2–7.3; neither is stated, and "the previous class-equation group bound" refers to text that is in an open revision of HopfBraidingAndDoubles, not on `main` (R02). Text that would be right: "Adds CohomologyOfGroups §6.1 as a supplier and narrows the InductionRestriction contract to §§7.2–7.3; the class-equation bound is stated in 4.4."

## C05 — Untouched text: NonsymmetricTannakaReconstruction is named as a supplier (`README.md`, 2.2, 2.3 and the supplier contracts) but is not on `main`

Unchanged since the previous review: the citations of NonsymmetricTannakaReconstruction §4.2 in 2.2 and 2.3 and its contract subsection resolve only in an open pull request, where §4.2 does state what is used. The change does not touch these sentences and nothing is asked of this pull request.

## N01 — Process wording in the new text

"All new native maps and coherence diagrams remain unimplemented and unverified by Lean; this is their exact acceptance contract" (2.2), "These new implementation and connecting targets remain UNRUN" (4.4), "Optional group/cochain and matrix quotients", "kernel-checked certificates" and "printed formulas are not imported without comparison" (References) describe the state of the work rather than the mathematics; a reader a year on cannot use them.

## N02 — Terms used without definition

"non-CT twists" ([CGR]'s abbreviation for twists whose `b_a` are not all coboundaries), "VVMF backedge", "Δ=|G|" (the positive square root of the global dimension), "transgression" for the map `α↦b_a`, the capitalised "SAME", and "DLN" (the Dong–Lin–Ng reference entry carries no key; "[GM] v1" is also written "GMv1" in the description). Define each at first use or use the standard name.

## N03 — Missing spaces and one missing page

"−1 versus1", "sum−2 instead of2", "degree3", "at least1", "at most20", "reference35", "Appendix(A.2)", "and(ST)³", "trivialG". Equation (5.15) and the phase-free (5.12) of [CGR] are on printed p. 24 and (5.23) on printed p. 26, should pages be wanted beside the equation numbers.

## Questions for the author

- In 3.2 (untouched) Proposition XV.3.6 to Theorem XV.3.9 of [Kassel] are placed on printed p. 376, while the new paragraph of 2.2 gives "XV.3.4–XV.3.9, pp.375–376". Which range is right? The book is behind the publisher's paywall and could not be opened.
- Are Theorem II and §1.3 of Dong–Lin–Ng on printed pp. 2124 and 2128 of Algebra & Number Theory 9? Only the arXiv version (v7; Theorem II on its p. 3, §1.3 on its p. 7) could be read; its statements agree with the use made of them.

## Verified sound

Earlier findings: the previous review (at `8c8c842`) had no finding; its one small correction (untouched text, NonsymmetricTannakaReconstruction) is not repaired and stays C05; its question on [Kassel] p. 376 stays.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.2 gauge: `J₂=Δ(t)J₁(t⁻¹⊗t⁻¹)` is a cocycle | both sides expanded; `t` grouplike in `k[S₃]`, `J₁=1` | sides `Δ²(t)(id⊗Δ)(J₁)(1⊗J₁)t⁻¹^{⊗3}` and `Δ²(t)(Δ⊗id)(J₁)(J₁⊗1)t⁻¹^{⊗3}`; grouplike: `J₂=1` | equal iff `J₁` cocycle; holds |
| 2.2: `f(h)=t⁻¹ht:Hᴶ₂→Hᴶ₁` is a bialgebra map | `Δᴶ₂(h)=J₂⁻¹Δ(h)J₂` | `=(t⊗t)Δᴶ₁(t⁻¹ht)(t⁻¹⊗t⁻¹)`, so `(f⊗f)Δᴶ₂=Δᴶ₁f` | holds |
| 2.2: `η=π(t):F₂L⇒F₁` monoidal | tensorators `J₂⁻¹`, `J₁⁻¹` | `(f⊗f)(J₂⁻¹)=J₁⁻¹Δ(t⁻¹)(t⊗t)`; `Δᴶ₁(t)·` that `=J₁⁻¹(t⊗t)`; `π(t)π(t⁻¹ht)=π(h)π(t)` | holds |
| 2.2: composition with second unit `u` | `J₃`, Hopf maps, components | `J₃=Δ(ut)J₁((ut)⁻¹)^{⊗2}`; maps compose to `Ad((ut)⁻¹)`; `π(t)π(t⁻¹ut)=π(ut)` | holds |
| 2.2: `Rᴶ₂=(t⊗t)Rᴶ₁(t⁻¹⊗t⁻¹)`, `v₂=v₁` | `Rᴶ=J₂₁⁻¹RJ`, `Δᵒᵖ(t⁻¹)R=RΔ(t⁻¹)` | `(t⊗t)(J₁)₂₁⁻¹RΔ(t⁻¹)Δ(t)J₁(t⁻¹⊗t⁻¹)`; `tv₁t⁻¹=v₁` by centrality | holds |
| 4.2/4.3: [GM] printed θ fails, corrected `b_a` holds | `S₃` with ±1 coboundary; generic coboundaries on `S₃`, `D₄`; `C₃`, `C₂³` | printed θ: associativity ratio `−1` on `S₃`, `D₄`, `1` on abelian groups; `b_a`: defect `<2·10⁻¹⁵` everywhere | README's correction right |
| 4.3: `b_x(g,h)b_x(gh,l)=b_x(g,hl)b_{g⁻¹xg}(h,l)`, normalized, `b_1=1` | same five cocycles | defects `≤1.3·10⁻¹⁵`; `b_1≡1` | holds; equals [CGR] (5.16) |
| 4.3: `u(x,g)u(y,h)b_a(c,d)=b_x(g,h)u(x,gh)` | same; all `(x,g,h)` | defect `≤10⁻¹⁵`; `u(x,x)=1` | block isomorphism multiplicative |
| 4.3: `χ(tat⁻¹)=η(t,a)χ(a)`; column sum `η|C_H(a)|` | `ρ(t)ρ(a)ρ(t⁻¹)=b(t,a)b(ta,t⁻¹)ρ(tat⁻¹)`, `ρ(t)⁻¹=b(t,t⁻¹)⁻¹ρ(t⁻¹)`; `S₃`, `b=δγ`, `γ(a)=1`, `γ(z)=−1` | `η=b(t,t⁻¹)/(b(t,a)b(ta,t⁻¹))`; `S₃`: sum `−2`, `|C(a)|=2` | holds; [CGR] (5.12) lacks the phase |
| 4.3: equivariance law, `σ`, `τ` | function space on commuting pairs, five cocycles | dimension 8 (`S₃`), 9 (`C₃`), 22 (`C₂³` type III, `D₄`); stable; unitary; `S⁴=1`, `(ST)³=S²` to `10⁻¹⁵` | holds; equals [CGR] (5.27) |
| 4.3: `b_a(a,h)=b_a(h,a)`, `T^(se)=1`, `C₃` has `ord T=9` | five cocycles; `C₃`: `ρ(1)³=b₁(1,1)b₁(2,1)=ζ₃` | both `=α(a,h,a)`; `ord T`: 9 (`C₃`, `se=9`), 12 (`S₃` sign twist, `se=12`), 4 (`C₂³`, `D₄`) | holds; agrees with [CGR] (6.3) |
| 4.3: Theorem II applies with `ρ(s)=S/|G|`, `ρ(t)=T` | `p⁺=p⁻=|G|`, `ζ=1` in `ρ_ζ` | `s=s̃/p⁺`, `t=t̃`; level `ord T` | correct, but unowned: R01 |
| 4.4: `μ_n`-valued representative | `α′=α·δγ`, `γⁿ=d⁻¹`, `αⁿ=δd` | `α′ⁿ=δd·δ(d⁻¹)=1`; `δ` of normalized is normalized | holds; [CGR]'s `αγ` is the slip |
| 4.4: `r_α≥2k(G)−1`, `k(G)≤Q` | `S₃`: 8 ≥ 5; `C₂³` type III: 22 ≥ 15; `R=1,2`: `Q=1`; `R=0`: `Q=0` | `r_α≥2k−1` in each; `R=3`: `Q=2`, and `C₂` has `r=4>3`, so only the trivial group | bound true; `R=0` undefined: C01 |
| 4.4: `|G|≤Q^(2^(Q−1))` | `Q=1..5` against the class-equation maxima 1, 2, 6, 42, 1806 | 1, 4, 81, 65536, `5¹⁶` | holds; supplier missing: R02 |
| `normalized_twist`, `twistedAssociator_eq_one_iff` (file unchanged) | one-tactic probe: `simp` with the definitions, `rfl` | none closes either | not padding |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 (gauge comparison) | HopfBraidingAndDoubles (ordinary R/ribbon dictionary, no section) | on main, §§1.1, 2.2 | yes | section not named: C03 |
| 4.2 | §4.3 of this roadmap | head | yes, over ℂ only | C02 |
| 4.2 | HopfBraidingAndDoubles §§1.2, 3.1–3.2 | on main | yes: §1.2 recovers `R` from the braiding on the regular module; §3.1 the coordinate `D(H)`, its centre identification and the opposite/inversion adapters of the half-braiding convention; §3.2 `Rep_fd(D(H)) ≃ Z(Rep_fd(H))` braided, for the `ω=1` comparison with `D(kG)` | untouched `*Needs:*` line; ordinary finite-dimensional Hopf case over any field, which covers `kG` |
| 4.3 | InductionRestriction §§7.2–7.3 | on main (under RepresentationTheory) | yes: factor sets, projective representations, twisted group algebra, same convention `ρ(g)ρ(h)=α(g,h)ρ(gh)` | projective characters are targets here |
| 4.3 | "generic congruence/Galois theorem … owners" | nowhere on main or in an open pull request | no | R01 |
| 4.3, 4.4 | PivotalSpherical, "modular category/certificate suppliers" (no section) | on main: PivotalSpherical §8.1, BraidedFusionAndModularData §§2.3, 3.1 | yes | not named: C03 |
| 4.4 | CohomologyOfGroups §6.1 | on main | yes: normalized cochains, inclusion a quasi-isomorphism | |
| 4.4 | Tau Ceti `groupCohomology.natCard_nsmul_eq_zero` | pin, `RepresentationTheory/Homological/GroupCohomology/Corestriction.lean` | yes: `groupCohomology A (n+1)` killed by `Nat.card G` | |
| 4.4 | HopfBraidingAndDoubles class-equation order proof, `Fin n` group-table coverage | not on main; open revision only | no | R02 |

- Downstream use: `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)` with its `S`/`T` (README summary; TensorFibreFunctorsAndReconstruction §2.3 cites §§3.1, 4.2 here), 5 clauses: product coefficient → 4.3 `b_a` (C02); simples → 4.3 block isomorphism, InductionRestriction §§7.2–7.3; `S`,`T` carrier → 4.3; modularity → BraidedFusionAndModularData §2.3 (unnamed, C03); congruence kernel → no provider (R01). Ids §§3.1, 4.2 kept.
- Source locators checked against the text: 12 ([CGR] (5.12), (5.15), (5.16), (5.23)–(5.24), (5.27), Theorem 4, the `2k(G)−1` bound, (6.1)–(6.3), (A.1)–(A.2), (A.5), page ranges 22–28 and 35–36; [GM] §2 p. 3; Dong–Lin–Ng Theorem II and §1.3 in the arXiv version). CGR line 1069, 1047, 1181; GM line 92.
- Library declarations opened: 2 (`groupCohomology.natCard_nsmul_eq_zero`; Mathlib `sum_conjClasses_card_eq_card`).
- Cross-roadmap citations resolved: 9 (table above).
- Record: no layer, section or item removed, renumbered or retitled; the six removed lines are source or contract sentences, each kept and extended. Nothing changed outside the folder. `Suggested.lean` unchanged.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)` (no UPWARD or CYCLE line; the two unresolved suppliers of R01 and R02 are named in prose only, which the check does not read).
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (lines 73 and 82); the elaborated types of its six declarations were compared with 0.1, 2.1 and 2.2 and are unchanged.
- Overlap facts: one other open pull request touches this roadmap (the core-roadmap marking) and merges cleanly; no cited id dropped.

Overlap check: read HopfBraidingAndDoubles (main and its open revision), TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared on main. The open revision of HopfBraidingAndDoubles owns the untwisted finite-group simples, CGR `S`/`T` and rank bound; 4.3–4.4 here own the twisted family, which restricts to it at `α=1` (a comparison to state once that revision is on main).

Source independence: changed passages only; 10 passages compared with 3 sources ([CGR], [GM], Dong–Lin–Ng), none shared beyond formulas the mathematics forces; largest share [Kassel], about 19 of 51 locators, not readable; arrangement not compared (no layer added, removed or reordered; 4.3 draws on [CGR] §§5.1–5.3 and its appendix together, 4.4 is the roadmap's own).

Research link: Drinfeld's quasi-Hopf algebras and gauge twists (Etingof–Gelaki–Nikshych–Ostrik 2015; Kassel 1995); the twisted double of Dijkgraaf–Pasquier–Roche 1990 and its modular data as in Coste–Gannon–Ruelle 2000, with the congruence property of Dong–Lin–Ng 2015; consumed by finite quasi-Hopf reconstruction. Rests on the README's sources and the three texts read.

## Not verifiable

- [Kassel] Lemma XV.3.4 to Theorem XV.3.9, pp. 375–376 (new in 2.2), and the earlier Chapter XV locators: the book is behind the publisher's paywall.
- Dong–Lin–Ng, printed pp. 2124 and 2128: the journal's page is on a host the sources service does not classify; the arXiv version was read instead.
- The description's statement that the hosted build passed at this head: the run was not opened; the local elaboration passes.

## Source issues

- **Misprint** in GM at §2, printed p. 3: the source says the denominator of θ is the cocycle at (x, g, y conjugated by g); it should be the cocycle at (x, g conjugated by x, y), as in Dijkgraaf–Pasquier–Roche; affects a stated result.
- **Error** in CGR at equation (5.12), printed p. 24: the source says the column sum of projective characters at a and any conjugate b is the centralizer order with no phase; it should carry the factor η(t,a) when b = tat⁻¹; affects a stated result.
- **Misprint** in CGR at §5.2, printed p. 24: the source says the root-of-unity representative is the 3-cocycle times a 2-cochain γ; it should be the 3-cocycle times the coboundary of γ; affects nothing.
- **Misprint** in CGR at equation (A.2), printed p. 35: the source says the output vector carries the input coset representative x_j; it should carry x_k, determined by x·x_j = x_k·h; affects nothing.

## For the human reviewers

- Not tested: [Kassel] Chapter XV has the largest share of the locators (about 19 of 51) and could not be read; its numbers, pages and wording were not compared.
- Scope: `README.md` 2.2, 2.3 name NonsymmetricTannakaReconstruction, an open pull request; 4.4 (line 427) relies on an open revision of HopfBraidingAndDoubles. Whether this revision waits for them is a merge-order decision.
- Scope: 4.4 (lines 428–445) describes a bounded enumeration with filters and "kernel-checked certificates"; it disclaims a runtime claim. Whether this is background or a computational procedure is yours to judge.
