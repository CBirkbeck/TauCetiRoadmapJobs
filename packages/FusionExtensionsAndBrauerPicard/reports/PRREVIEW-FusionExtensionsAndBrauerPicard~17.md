# Review of FusionExtensionsAndBrauerPicard (pull request #6862 at 0171cef)
**Verdict:** accepted

**Summary.** An incremental re-review of the 99 lines changed since `770e4e7`; accepted, with no finding. Sections 1.7–1.10 now rest on §§0.3 and 1.1 of this roadmap, which the head has, and state themselves the pointed tensor trivialization, the module twist, the boundary restriction and transparent induction that they use; the Check of 1.9 now gives the congruence that 1.8 yields, which I recomputed. There are two small corrections and one format note, none blocking, and one fact is left for the human reviewers.

## C01 — The module twist and the crossed-module axioms that 1.7 and 1.9 now state have locators in [DN] that the source lines do not give

Section 1.7 now defines the action of `h∈O(A,q)` by `X⋅_h m=h⁻¹(X)⋅m` and asks for boundary equivariance (lines 160–165), and 1.9 asks for the Peiffer identity (lines 220–221); the source line of 1.7 cites only §5.1 and that of 1.9 only §§4.3 and 5.3–5.4. An implementer looking for the general statement finds it in neither place. It is in [DN] §3.3: the twisted action in the paragraph before Theorem 3.10, the two axioms as Definition 3.8, equations (33)–(34), and the equivariance of `∂` as equation (36) in the proof of Theorem 3.10 (DN lines 680–716). Adding "§3.3, Definition 3.8, Theorem 3.10 and equation (36)" to the source line of 1.7 would do.

## C02 — The description states no order between this change and the open revision that adds §§0.4–0.5 and 1.3–1.6, although the two heads conflict

"The general finite-tensor extension retains its separate scope in #6860." The two revisions change the same `README.md` and `Suggested.lean` and do not merge together, and Layer 1 of this head goes from 1.2 to 1.7, a jump that only the other revision explains. The description would be right with one more sentence: which of the two is rebased on the other, and that the numbers 1.3–1.6 are left free here for the sections the other revision adds.

## N01 — The Check of 1.9 says "for each cyclic group of order n" where `q=χ^(n/2)` needs n even

Line 247: write "of even order n". The two cases computed, n=2 and n=4, are even.

## Previous findings

- R01 — repaired: needs lines now read "§0.3; ConcreteFusionCategories §§2.1, 2.3", "§§0.3, 1.1", "§§1.7–1.8", "§§1.7–1.9"; every id is a heading of this head, and 1.7–1.10 state the pointed comparisons they use.
- R02 — repaired: "The character condition from §1.8 is pm²≡(n/2)pm mod n for every m … For n=4, m=1 forces p≡2p mod 4, hence p=0"; recomputed below.
- N01 — repaired: one subsection "From ConcreteFusionCategories" remains, with the paragraph on §§2.3–2.4 at its end.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.9 Check, general congruence | `φ=mχ`, `f(mχ)=pm`, `q=χ^(n/2)` | `φ(fφ)=ζ^(pm²)`; `q(fφ)=ζ^((n/2)pm)`; `σ̃=0` so no invertibility condition | `pm²≡(n/2)pm mod n`, as printed | none |
| 1.9 Check, n=2 (sVec) | `p=0,1`; `m=0,1` | `pm²−pm=pm(m−1)` even for all four pairs | `P=C₂` | none |
| 1.9 Check, n=4 | `p=0..3`, `m=1` | `p−2p=−p≡0 mod 4` only for `p=0`; at `p=2`: `χ(2)=i²=−1`, `q(2)=(−1)²=1` | `P=1`; `p=2` fails as stated | N01 (n even) |
| 1.7 twist `X⋅_h m=h⁻¹(X)⋅m` gives `(hB,hβ)` and is boundary-equivariant | general `g=∂(B,β)`, `g′=hgh⁻¹` | stabiliser `{x: h⁻¹x∈B}=hB`; `g′a−a=h(g h⁻¹a−h⁻¹a)∈hB`; `(hβ)(b,g′a−a)=b_q(h⁻¹b,h⁻¹a)⁻¹=b_q(b,a)⁻¹` | holds; agrees with [DN] (36) | C01 (locator) |
| 1.9 restriction of `α_f` to `a↦(a,−σ̃a)` | general | `α_f(a,−σ̃a)=(a−fσ̃a, −σ̃(a−fσ̃a))`, the image of `(id−fσ̃)a` | `∂f=id_A−fσ̃` | none |
| 1.9 boundary against 1.7 | `g=id−fσ̃`, `β(x,fφ)=φ(x)` | `ga−a=−fσ̃a∈B`; `β(b,−fσ̃a)=(σ̃a)(b)⁻¹=b_q(b,a)⁻¹` | the two boundaries agree | none |
| 1.9 Peiffer identity `(∂f)·g=f⋄g⋄f⁻¹` | general, `h=id−fσ̃`, `h*=id−σ̃f*`, `f⁻¹=f*` | `f⋄g⋄f*=(f⋄f*)+(id−fσ̃)g(id−σ̃f*)=0+h g h*` | holds; the form of `TauCeti.CrossedModule` (`∂ x • y = x * y * x⁻¹`) | none |
| 1.8 trivialization on `i₊` | `F` fixing labels of `A⊕0` | `F∘i₊` is a braided functor inducing `id_A`; by the kernel statement of ConcreteFusionCategories §2.1 it is isomorphic to `i₊` | consistent with [DN] Definition 2.1 and Theorem 4.3 (classes, not pairs) | none |
| 1.10 `j(N)=C⊠_(C_R)N` lands in `ker ∂` | sVec inside itself (`R=A`); `C₄`, `q=i^(a²)` | `R=A`: `j=id`, `∂=1`; `C₄`: `R={0,2}`, `Pic(C_R)=1`, `ker ∂=1` since `∂P={1,3}` is injective on `P={0,1}` | agrees with [DN] (61) and Proposition 5.17 | none |

Rows for untouched statements stand as in the previous review, of `770e4e7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7 | own §0.3 | yes | yes: Pic of a braided fusion category, `α±`, `∂_M=(α⁻_M)⁻¹α⁺_M` | |
| 1.7 | ConcreteFusionCategories §§2.1, 2.3 | yes, at this head (2.1 on `main`) | yes: `O(A,q)` classification with gauge kernel; pairs `(B,β)`, the exact sequence, both α-induction characters | |
| 1.8 | own §§0.3, 1.1 | yes | yes: one-sided modules; `Φ:BrPic(C)→Aut_br(Z(C))` and its inverse | |
| 1.8 | ConcreteFusionCategories §§2.1, 2.4 | yes | yes: `Â`, `σ̃`, `Q`, embedding `a↦(a,1)` | |
| 1.9 | ConcreteFusionCategories §2.4 | yes | yes: second embedding `a↦(a,σ̃(a)⁻¹)`, transpose | |
| 1.9 | CohomologyOfGroups §6.1 | yes, on `main` | yes | |
| 1.10 | ConcreteFusionCategories §§2.2, 2.4 | yes | yes: `rad(b_q)` as symmetric centre, dual exact sequence | |

- Source locators checked against the text: 11 new ones in [DN] arXiv v1 (Definition 2.1 at DN line 120; §4.2 and Theorem 4.3 with (49) at 832–847; (50)–(54), (56) at 858–915; §4.3, Lemma 4.4 at 936, Lemma 4.7 at 981, Corollary 4.9 at 998; §4.4 with (61), (62) at 1036–1057); the action and (36) at 698–709.
- Library declarations opened: `TauCeti.CrossedModule` in `TauCeti/Algebra/Group/CrossedModule/Basic.lean` at the pin (Peiffer identity as above).
- Cross-roadmap citations resolved: ConcreteFusionCategories §§2.1–2.4 and CohomologyOfGroups §6.1; own §§0.3, 1.1, 1.7–1.9 all headings of this head.
- Section check: `sections: 0 finding(s)`; no CYCLE, UNRESOLVED or HELD line.
- Dependency check: `depcheck: 158 roadmaps, 820 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside this folder the pull request changes only ConcreteFusionCategories (since `770e4e7`: two link targets).
- Elaboration: `Suggested.lean`, unchanged since `770e4e7`, elaborates with no warning; no `set_option`, no sorried data. All automatic checks passed at this head.
- Record: no layer or item of the README at the merge base is removed or retitled. Pull request's text read against this head: no sentence contradicted; one omission (C02).
- Overlap check: read BrauerPicardHomotopyAndExtensionClassification, ConcreteFusionCategories, TensorMoritaAndCentres; nothing shared. The open revision of this roadmap that adds §§0.4–0.5 and 1.3–1.6 conflicts with this head (C02).
- Filed text: none found.

Source independence: 6 passages compared with 1 source (changed passages only), none shared beyond formulas; largest share DN, all locators of the changed passages; contents not compared (the diff adds, removes and reorders no layer).
Research link: Sections 1.7–1.10 are the computation of the Picard crossed module of a pointed braided fusion category in Davydov–Nikshych (2013), §5, an instance of the Brauer–Picard theory of Etingof–Nikshych–Ostrik (2010) that the roadmap is built on; rests on the README's sources and on DN v1 as read.
Scope: mainstream mathematics — the added sections are stated in Davydov–Nikshych, Algebra & Number Theory 7 (2013), 1365–1403 (venue verified on the publisher's page); the roadmap's base in Etingof–Nikshych–Ostrik, Quantum Topology 1 (2010), 209–273 (as DN's bibliography gives it). Author matches no cited author.

## Filed text

Filed text: none found.

## Not verifiable

- The published version of [DN] (Algebra & Number Theory 7 (2013)): its text was not read, so the journal pages 1399 and 1401–1402 given in 1.9 and 1.10, and the description's sentence that the article retains the two discrepancies, are not checked. The arXiv v1 pages 29 and 30–31 are right.

## Source issues

- **Error** in DN at Example 5.16(iii), printed page 29 of arXiv v1: the source says the symmetric non-Tannakian group is H² when ⟨q⟩ is a direct summand of the dual and H²×ℤ/2 otherwise; it should be the reverse on the instances computed: sVec gives order 2 (summand), C₄ with q(a)=(−1)^a gives order 1 (not a summand); affects a stated result.
- **Error** in DN at Proposition 5.18, printed pages 30–31 of arXiv v1: the source says that for a Tannakian symmetric centre the kernel of coker ∂ → Aut(A⊥) is Hom(A/A⊥, A⊥); it should allow a proper quotient: for C₄ with q(a)=i^(a²) the cokernel is trivial while the Hom group has order 2; affects a stated result.

## For the human reviewers

- Section 1.9 (symmetric presentation) and 1.10 (exact sequence) replace two statements of [DN] that fail on small instances (see Source issues) by the contributor's own formulations; the published version was not read to see whether it states them.
