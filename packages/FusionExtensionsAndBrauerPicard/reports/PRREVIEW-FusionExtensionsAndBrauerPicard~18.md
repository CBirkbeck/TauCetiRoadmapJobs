# Review of FusionExtensionsAndBrauerPicard (pull request #6862 at 7c57c2a)
**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `0171cef`; accepted, with no finding, no small correction and no format note. The source line of 1.7 now gives the locators in [DN] §3.3 for the twisted action and the crossed-module axioms, which I read at those places, and the Check of 1.9 now assumes even order, which `q=χ^(n/2)` needs; the description now states the order between this change and the open revision that adds §§0.4–0.5 and 1.3–1.6. One fact, carried from the previous review, is left for the human reviewers.

## Previous findings

- C01 — repaired: "Source: [DN] §3.3, Definition 3.8, Theorem 3.10 and equation (36); §5.1, Proposition 5.5, Corollary 5.6 and Remark 5.7." Each locator holds what 1.7 uses (table below).
- C02 — repaired: the description now says the other revision "owns FusionExtensionsAndBrauerPicard §§0.4–0.5 and 1.3–1.6", that the two conflict in `README.md` and `Suggested.lean`, and that it merges first, this branch being rebased after.
- N01 — repaired: "For each cyclic group of even order n, let χ(a)=ζ^a for a primitive n-th root ζ, set q=χ^(n/2)".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.7 source line: twisted action `X⋅_h m=h⁻¹(X)⋅m` and boundary equivariance | [DN] §3.3 read at each locator | Definition 3.8 has axioms (33) `∂(gc)=g∂(c)g⁻¹`, (34) `∂(c)c′=cc′c⁻¹`; action `X⊙M=g⁻¹(X)∗M` precedes Theorem 3.10; (36) gives `∂(gM)≅g∘∂M∘g⁻¹` | locators right; README's twist and equivariance are the source's | none |
| 1.9 Check, `q=χ^(n/2)` needs n even | n=2, 4, 6; n odd | `q(a)=ζ^(an/2)=(−1)^a`, a character only for n even; n odd: `n/2` is not an integer | qualifier needed and now present | none |
| 1.9 Check, congruence `pm²≡(n/2)pm mod n` | n=2: p=0,1; n=4: p=0..3; n=6: p=0..5 | n=2: `pm(m−1)` even, both p; n=4, m=1: `−p≡0`, p=0 only; n=6, m=1: `2p≡0`, p∈{0,3}, and p=3 gives `3m(m−1)≡0 mod 6` | P=C₂, 1, C₂: order 2 exactly when ⟨q⟩ is a summand of the dual (n=2, 6), as the Check says against [DN] Example 5.16(iii) | none |

Rows for untouched statements stand as in the previous review, of `0171cef`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7 | ConcreteFusionCategories §§2.1, 2.3 | yes, at this head (2.1 on `main`) | yes: `O(A,q)` with gauge kernel; pairs `(B,β)` and both α-induction characters | needs line unchanged by this round |
| 1.9 | ConcreteFusionCategories §2.4 | yes, at this head | yes: second embedding and transpose | needs line unchanged by this round |
| 1.9 | CohomologyOfGroups §6.1 | yes, on `main` | yes | needs line unchanged by this round |

- Source locators checked against the text: 4 new ones in [DN] arXiv v1 (§3.3 heading at DN line 680; Definition 3.8 with (33)–(34) at 681–685; the action at 698–701; Theorem 3.10 at 704; (36) at 709); the 4 kept ones of the same line (§5.1 at 1063, Proposition 5.5 at 1167, Corollary 5.6 at 1211, Remark 5.7 at 1218).
- Library declarations opened: none new (the diff touches no Lean statement and no library name).
- Cross-roadmap citations resolved: those of 1.7 and 1.9, as in the table; the diff changes no needs line.
- Section check: `sections: 0 finding(s)`; no CYCLE, UNRESOLVED or HELD line.
- Dependency check: `depcheck: 180 roadmaps, 1074 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside this folder the pull request changes only ConcreteFusionCategories (nothing since `0171cef`).
- Elaboration: `Suggested.lean`, unchanged since `0171cef`, elaborates with no warning; no `set_option`, no sorried data. All automatic checks passed at this head.
- Record and text: no layer or item of the README at the merge base is removed or retitled; no fingerprint changes. Title and description read against this head: no sentence contradicted, no change left unstated (the description names both changes of this round).
- Overlap check: read BrauerPicardHomotopyAndExtensionClassification, ConcreteFusionCategories, TensorMoritaAndCentres; nothing shared. The open revision of this roadmap that adds §§0.4–0.5 and 1.3–1.6 conflicts with this head; the description states the order.
- Filed text: none found.

Source independence: 2 passages compared with 1 source (changed passages only), none shared beyond locators and a formula; largest share DN, all locators of the changed passages; contents not compared (the diff adds, removes and reorders no layer).
Research link: Sections 1.7–1.10 are the computation of the Picard crossed module of a pointed braided fusion category in Davydov–Nikshych (2013), §5, an instance of the Brauer–Picard theory of Etingof–Nikshych–Ostrik (2010) that the roadmap is built on; rests on the README's sources and on DN v1 as read.
Scope: mainstream mathematics — the added sections are stated in Davydov–Nikshych, Algebra & Number Theory 7 (2013), 1365–1403 (venue verified on the publisher's page); the roadmap's base in Etingof–Nikshych–Ostrik, Quantum Topology 1 (2010), 209–273 (as DN's bibliography gives it). Author matches no cited author.

## Filed text

Filed text: none found.

## Not verifiable

- The published version of [DN] (Algebra & Number Theory 7 (2013)): its text was not read, so the journal pages 1399 and 1401–1402 given in 1.9 and 1.10, and the description's sentence that the article retains the two discrepancies, are not checked. The arXiv v1 locators are right.

## Source issues

- **Error** in DN at Example 5.16(iii), printed page 29 of arXiv v1: the source says the symmetric non-Tannakian group is H² when ⟨q⟩ is a direct summand of the dual and H²×ℤ/2 otherwise; it should be the reverse on the instances computed: sVec and C₆ give order 2 (summand), C₄ with q(a)=(−1)^a gives order 1 (not a summand); affects a stated result.
- **Error** in DN at Proposition 5.18, printed pages 30–31 of arXiv v1: the source says that for a Tannakian symmetric centre the kernel of coker ∂ → Aut(A⊥) is Hom(A/A⊥, A⊥); it should allow a proper quotient: for C₄ with q(a)=i^(a²) the cokernel is trivial while the Hom group has order 2; affects a stated result.

## For the human reviewers

- Section 1.9 (symmetric presentation) and 1.10 (exact sequence) replace two statements of [DN] that fail on small instances (see Source issues) by the contributor's own formulations; the published version was not read to see whether it states them.
