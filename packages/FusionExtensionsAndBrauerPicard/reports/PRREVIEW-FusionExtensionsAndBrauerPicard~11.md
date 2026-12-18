# Review of FusionExtensionsAndBrauerPicard (pull request #6862 at 93fc6e5)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 192 changed lines since `0d4dfa0`. The four new sections 1.7–1.10, the new overview paragraph, the new supplier subsection, the reference entry and the six Lean declarations were checked against Davydov–Nikshych (arXiv v1, §§4.4 and 5.1–5.5), against the suppliers they cite and against the pinned libraries; every formula of 1.7–1.10 was recomputed and holds. Changes are needed for two findings: the new sections rest on §§0.4, 0.5 and 1.3–1.6 of this roadmap, which this head does not contain, and 1.10 asks for a computational procedure instead of a statement. There are two small corrections and one format note, none blocking, and one fact is left for the human reviewers.

## R01 (P1) — Sections 1.7–1.10 rest on §§0.4, 0.5, 1.4, 1.5 and 1.6 of this roadmap, and this head has no such sections

The needs lines of the new sections cite "§§0.4, 1.5" (1.7, line 169), "§1.4" (1.8, line 194), "§§0.5, 1.5" (1.9, line 228) and "§§1.6" (1.10, line 271), and the text uses them: `Pic(C)` and its boundary `∂`, "§1.4's prescribed centre transport", the crossed module that 1.9 is to be isomorphic to, and the map of which 1.10 is "a pointed strengthening of §1.6". In the README at this head Layer 0 ends at 0.3 and Layer 1 goes from 1.2 straight to 1.7, so an implementer who opens any of these citations finds nothing, and the four sections have no definition of the objects they compute. The new subsection "Finite and pointed Picard suppliers" (lines 475–483) says where they are: in another open revision of this roadmap (pull request #6860), which is not on `main`, whose last review asked for changes, and whose head conflicts with this one in both `README.md` and `Suggested.lean`. A roadmap on `main` can rest only on what `main` has or on what its own head states. The same holds for the α-induction maps that 1.7 compares: `TensorMoritaAndCentres` on `main` has no section on α-induction, so the only general statement of them is the absent §0.4.

The smallest change: put this change on top of the revision that adds §§0.4–0.5 and 1.3–1.6 (rebase the branch on it, which also settles the conflict), so that the head carries the sections it cites, and say in the description that it is stacked on that revision; the subsection at lines 475–483 then reduces to its sentence on `ConcreteFusionCategories §§2.3–2.4`. If this change is meant to merge first, 1.7–1.10 must instead state here what they use: the group `Pic(C)`, the boundary to `Aut_br(C)`, the action, the centre comparison and the kernel map `j`.

## R02 (P2) — The second paragraph of 1.10 asks for a terminating procedure with outputs, not for a mathematical statement

In 1.10 (lines 252–258): "Provide a terminating finite-coordinate construction of P, I, G, the restriction map, equivalence classes and quotient multiplication for any finite A … It must output the actual image and kernel … code the finite scalar equations in ZMod(2N) … no enumeration of k× is used." This specifies an algorithm (termination, outputs, an encoding, a constraint on how the search is done); an implementer cannot tell what theorem is to be proved, and a roadmap states mathematics, with the background of a computation welcome and the procedure not.

The mathematics behind it is sound and is worth keeping as a statement. I checked that for `N` the exponent of `A` every value of `q` is a `2N`-th root of unity (`q(a)² = b_q(a,a)` and `b_q(a,a)^N = 1`) and every character value an `N`-th root. The smallest change is to replace those sentences by the statement: after a choice of primitive `2N`-th root `ζ`, write `q = ζ^{q̄}` with `q̄ : A → ZMod(2N)` and characters as maps to `ZMod(N)`; then `P(A,q)`, `O(A,q)`, the image of `∂` and the restriction to `O(R,q|_R)` are the solution sets and maps defined by the congruences of §§1.8–1.9, and the resulting groups and sequence do not depend on `ζ` or on the elementary-divisor decomposition. The `C₄` example that follows already shows the computation in a small case.

## C01 — The [DN] locators in 1.7–1.10 are labels of the TeX source, which a reader of the paper cannot look up, and one section number is off

The source lines of 1.7–1.10 (lines 166–167, 190–192, 225–227, 266–267) and the reference entry (lines 496–498) cite "Proposition `B,beta`", "Corollary `Alexei's list`", "equations `our alpha`, `introducing P(a,q)`, `diamond`, `f inverse`", "Remark `comparing 2 parameterizations`" and so on. These names are not printed in the paper. In arXiv v1 they are: for 1.7, Proposition 5.5, Corollary 5.6 and Remark 5.7; for 1.8, Proposition 5.11 with equation (72), equations (76), (77) and (79), Proposition 5.12, Remark 5.13 and Corollary 5.14; for 1.9, Remark 5.15 with equation (84), equations (86) and (87), and Example 5.16; for 1.10, Proposition 5.17 with the map (61). In 1.10 "the canonical cokernel restriction from §4.3" is equation (62) of §4.4 (§4.3 is the characterisation of the crossed module). Replacing the labels by these numbers makes every locator checkable.

## C02 — Two of the four new Lean theorems close with one tactic, and none of the four is a theorem about `P(A,q)`

`pointedDiamond_zero` closes with `simp [pointedDiamond]` and `zmod_four_boundary_surjective` with `decide`; `pointedDiamond_assoc` and `pointedTriangular_comp` close with `ext`, `simp` and `abel` (I ran all four on a copy). They are stated for arbitrary additive groups `A`, `D` and an arbitrary `σ`, with no quadratic form, so they ask an implementer for nothing and do not test 1.8, as the module docstring itself half says. If they are kept as sanity checks of the composition order, mark them so in their docstrings. What would test 1.8 and is statable on native carriers: for a finite abelian `A`, a quadratic `q : A → kˣ` and `σ̃` its polar map to the character group, the set of `f` with `id − σ̃f` bijective and `φ(fφ) = q(fφ)` is closed under `pointedDiamond`, and the inverse of `f` is its transpose. The module docstring would then also name the headline that is not statable, `P(A,q) ≃ Pic(C(A,q))`, and its missing carrier.

## N01 — The supplier subsection names a pull request and a commit

Lines 477–478 ("specified in PR #6860 at `b6fbffa8…`") are a process reference that means nothing once merged; with R01 repaired the sentence goes. In the needs line of 1.9, "Tau Ceti crossed-module API" would better name `TauCeti.CrossedModule`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.7 invertible iff β nondegenerate; boundary `β(b,g(a)−a)=b_q(b,a)⁻¹` | `C₄`, `q=i^{a²}`, `B=A`, `β(x,y)=i^{xy}` | `β(x,x)=i^{x²}=q(x)`; `g=−1`: `β(b,−2a)=(−1)^{ab}=b_q(b,a)⁻¹`; `β(b,−c)=β(c,b)⁻¹` | agrees with [DN] Prop. 5.5, Cor. 5.6, Rem. 5.7 (DN lines 1167, 1211, 1218) | none |
| 1.7 action `(hβ)(x,y)=β(h⁻¹x,h⁻¹y)` and equivariance | general, via 1.9 | `h*σ̃=σ̃h⁻¹`, so `∂(hfh*)=h(1−fσ̃)h⁻¹`; `β'(x,hfh*φ)=φ(x)` | holds (DN line 1226) | none |
| 1.8 `α_f` is a `Q`-isometry iff `φ(fφ)=q(fφ)` | general | `Q(α_f(a,φ))=Q(a,φ)·φ(fφ)/q(fφ)` using `b_q(x,x)=q(x)²` | holds (DN Prop. 5.11, line 1272) | none |
| 1.8 `f⋄g=f+g−fσ̃g`, `α_{f⋄g}=α_f∘α_g`, inverse `(fσ̃−1)⁻¹f=−f(1−σ̃f)⁻¹`, inverse = transpose | general; `C₄`: `1⋄1` | composition expands to `(a+(f+g−fσ̃g)φ, φ−σ̃(f+g−fσ̃g)φ)`; `1⋄1=2−2=0`; polarisation gives `ψ(f⁻¹φ)=φ(fψ)` | holds (DN (77), (79), Rem. 5.13) | none |
| 1.9 `β(x,fφ)=φ(x)` well defined, `B=im f` | general | `f(χ)=0` ⇒ `χ(fψ)=1` for all `ψ` by polarisation; left kernel trivial | holds (DN Rem. 5.15, (84)) | none |
| 1.9 `∂f=1−fσ̃`, `ʰf=h∘f∘h*` | `C₄`, `q=i^{a²}`; general conjugation `g̃α_f g̃⁻¹` | `P={0,1}`, `∂={1,3}`; `g̃α_f g̃⁻¹(a,φ)=(a+g f(φ∘g),…)` | holds; README's typed form is what DN (87) means | none |
| 1.9 symmetric presentation `b_ij b_ji=1`, `b_ii=∏ b_ij^{q_j}` | `sVec`; `C₄`, `q=(−1)^a`; odd cyclic `q=1` | `sVec`: `b₁₁²=1` free, `P=C₂`; `C₄`: `b₁₁=b₁₁²=1`, `P=1`; odd: `P=1`; sufficiency: `b(φ,φ)=∏b_ii^{m_i²}=∏b_ii^{m_i}` | holds; Checks true | none |
| 1.10 `ker ∂ ≃ P(R,q|_R)`, `σ̃f=0` from `fσ̃=0` | general; `sVec` | transpose of `fσ̃=0` is `σ̃f⁻¹=0`, so `σ̃f(1−σ̃f)⁻¹=0`; `sVec`: `ker ∂=P=C₂` | holds (DN Prop. 5.17) | none |
| 1.10 `I≤ker ρ`, exact sequence, `C₄` control | `C₄`, `q=i^{a²}` | `R={0,2}`, `q(2)=1`; `p≡p² mod 4` ⇒ `P={0,1}`; `∂P={1,3}=O`; coker `=1`; `Hom(A/R,R)=C₂` | holds; contradicts DN v1 Prop. 5.18 (source issue) | none |
| 1.10 root coding | general | `q(a)^{2N}=b_q(a,a)^N=1`; characters have `N`-th root values | mathematics holds; the request is a procedure | R02 |
| `pointedDiamond_assoc`, `_zero`, `pointedTriangular_comp`, `zmod_four_boundary_surjective` | probe copy | `simp` closes `_zero`; `decide` closes the `ZMod 4` one; `ext; simp; abel` the other two | true, padding | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7 | own §§0.4, 1.5 | no | — | R01 |
| 1.7 | ConcreteFusionCategories §§2.3–2.4 | yes, at this head (added by this pull request) | yes: pairs `(B,β)`, the exact sequence, both α-induction characters; `Q`, `σ̃`, embeddings | 2.3 itself cites a TensorMoritaAndCentres §1.3 that `main` lacks (that folder's review) |
| 1.8 | own §1.4 | no | — | R01 |
| 1.8 | ConcreteFusionCategories §§2.1, 2.4 | yes (2.1 on `main`) | yes: abelian cocycles and gauge classification; `Â`, `σ̃`, `Q`, transpose | |
| 1.9 | own §§0.5, 1.5 | no | — | R01 |
| 1.9 | ConcreteFusionCategories §2.4 | yes | yes | |
| 1.9 | CohomologyOfGroups §6.1 | yes, on `main` | yes: normalized cochains for `H²(Â,k×)`; the comparison with alternating bicharacters is 1.9's own target | |
| 1.10 | own §1.6 | no | — | R01 |
| 1.10 | ConcreteFusionCategories §§2.2, 2.4 | yes (2.2 on `main`) | yes: `rad(b_q)` as the Müger centre; duality and annihilators | |

- Previous review on file is of another revision of this folder (pull request #6860); its findings concern text this head does not carry and do not apply.
- Source locators checked against the text: 14 ([DN] v1 Prop. 5.5, Cor. 5.6, Rem. 5.7, Prop. 5.8, Prop. 5.11, (76), (77), Prop. 5.12, Rem. 5.13, Cor. 5.14, Rem. 5.15, Ex. 5.16, Prop. 5.17, Prop. 5.18 with (61)–(62)).
- Library declarations opened: `TauCeti.CrossedModule` (`TauCeti/Algebra/Group/CrossedModule/Basic.lean`), with its Peiffer and equivariance fields.
- Cross-roadmap citations resolved: 4 sections of ConcreteFusionCategories (2.1 and 2.2 on `main`, 2.3 and 2.4 added here) and CohomologyOfGroups §6.1; own-roadmap citations unresolved: 5 ids (R01).
- Record: the README at the merge base has 5 layers; the head removes or retitles none, and no item is removed.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; the six elaborated types were compared with 1.8 and 1.10 (no binder lost). No `set_option`, no sorried data.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside this folder and ConcreteFusionCategories; the head merges cleanly with `main`.
- Overlap check: read BrauerPicardHomotopyAndExtensionClassification, ConcreteFusionCategories, TensorMoritaAndCentres; nothing shared (the first consumes this roadmap; ConcreteFusionCategories §§2.3–2.4 own the coordinates, §§1.7–1.10 here the Picard computation, as both say).
- Downstream use: `P(A,q) ≃ Pic(C(A,q))` as crossed modules over `O(A,q)`, 5 clauses: `C(A,q)` → ConcreteFusionCategories §2.1; `Â`, `σ̃`, `Q` → ConcreteFusionCategories §2.4; `P(A,q)` and `⋄` → 1.8; `Pic`, `∂`, action → no provider at this head (R01); crossed-module carrier → `TauCeti.CrossedModule`.

Source independence: 6 passages compared with 1 source (changed passages only), none shared beyond formulas; largest share DN, all locators of the changed passages; contents not compared (the diff adds, removes and reorders no layer).
Research link: Sections 1.7–1.10 are the computation of the Picard crossed module of a pointed braided fusion category in Davydov–Nikshych (2013), §5, an instance of the Brauer–Picard theory of Etingof–Nikshych–Ostrik (2010) that the roadmap is built on; rests on the README's sources and on DN v1 as read.
Scope: mainstream mathematics — the added sections are stated in Davydov–Nikshych, Algebra & Number Theory 7 (2013), 1365–1403 (venue verified on the publisher's page); the roadmap's base in Etingof–Nikshych–Ostrik, Quantum Topology 1 (2010), 209–273 (as DN's bibliography gives it). Author matches no cited author.

## Not verifiable

- The published version of [DN] (Algebra & Number Theory 7 (2013)): its text was not read, so whether its numbering agrees with arXiv v1 and whether it corrects the two v1 statements under Source issues is not known. Looked: the arXiv page (one version only) and the publisher's abstract page.

## Source issues

- **Error** in DN at Example 5.16(iii), printed page 29 of arXiv v1: the source says the symmetric non-Tannakian group is H² when ⟨q⟩ is a direct summand of the dual and H²×ℤ/2 otherwise; it should be the reverse on the instances computed: sVec gives order 2 (summand), C₄ with q(a)=(−1)^a gives order 1 (not a summand); affects a stated result.
- **Error** in DN at Proposition 5.18, printed pages 30–31 of arXiv v1: the source says that for a Tannakian symmetric centre the kernel of coker ∂ → Aut(A⊥) is Hom(A/A⊥, A⊥); it should allow a proper quotient: for C₄ with q(a)=i^(a²) the cokernel is trivial while the Hom group has order 2 (the proof infers im f ⊂ A⊥ from im(fσ̃) ⊂ A⊥); affects a stated result.

## For the human reviewers

- Section 1.9 (symmetric presentation) and 1.10 (exact sequence) replace two statements of [DN] arXiv v1 that fail on small instances (see Source issues) by the contributor's own formulations; the published version was not read to see whether it states them.
