# Review of FusionExtensionsAndBrauerPicard (pull request #6862 at 770e4e7)
**Verdict:** needs changes

**Summary.** An incremental re-review of the 142 lines changed since `93fc6e5`. The procedure in 1.10 is now a congruence presentation, which I recomputed and found correct, the [DN] locators are the paper's own numbers and all resolve, and the Lean checks are proved and marked as sanity checks. Changes are still needed for two findings: sections 1.7–1.10 still rest on §§0.4, 0.5, 1.4, 1.5 and 1.6 of this roadmap, which this head does not contain, and the Check of 1.9 now states a congruence for `C₄` that contradicts the value `P=1` it is meant to justify. There is one format note, not blocking, and one fact is left for the human reviewers.

## R01 (P1) — Sections 1.7–1.10 still rest on §§0.4, 0.5, 1.4, 1.5 and 1.6 of this roadmap, and this head has no such sections

The needs lines are unchanged: "§§0.4, 1.5" (1.7, line 161), "§1.4" (1.8, line 185), "§§0.5, 1.5, 1.7–1.8" (1.9, line 221) and "§§1.6, 1.8–1.9" (1.10, line 278). At this head Layer 0 still ends at 0.3 and Layer 1 still goes from 1.2 to 1.7, so `Pic(C)`, its boundary and action, "§1.4's prescribed centre transport" and the map of which 1.10 is "a pointed strengthening of §1.6" have no definition here, and the README's needs cannot be scheduled: six citations resolve to nothing. The repair moved the statement of where they are from the README to the description ("#6860 supplies FusionExtensionsAndBrauerPicard §§0.4–0.5 and 1.3–1.6 … must land before this one"). That is an honest account, but it does not change the head: a revision of a roadmap on `main` rests on what `main` has or on what its own head states, not on another open revision of the same folder, and the two heads still conflict in `README.md` and `Suggested.lean`.

The smallest change is the one asked before: rebase this branch on the revision that adds §§0.4–0.5 and 1.3–1.6, so that the head carries the sections it cites (this also settles the conflict); the description's dependency paragraph then describes a stacked branch. If this change is to merge first, 1.7–1.10 must state here what they use: the group `Pic(C)`, the boundary to `Aut_br(C)`, the action, the centre comparison and the kernel map `j`.

## R02 (P2) — The Check of 1.9 gives the condition for `C₄` as `p(p−2)=0 mod 4`, which has the solutions 0 and 2 and so contradicts `P=1`

In the Check of 1.9 (lines 224–227): "the condition on f(φ)=pφ in cyclic coordinates is p(p−1)=0 mod 2 for sVec and p(p−2)=0 mod 4 for C₄". For `A=C₄`, `q(a)=(−1)^a`, a generator `φ(a)=i^a` and `f(mφ)=pm`, the condition `φ(fφ)=q(fφ)` of 1.8 reads `i^(pm²)=(−1)^(pm)`, that is `pm² ≡ 2pm mod 4` for all `m`; `m=1` gives `p ≡ 2p`, so `p ≡ 0 mod 4` and `P=1`, as the Check says. The printed congruence is a different one: `p=2` satisfies `2·0=0`, while `φ(f φ)=i²=−1 ≠ 1=q(2)`. A reader who uses the printed congruence gets `|P|=2`, which is the very value of [DN] Example 5.16(iii) that the sentence says it refutes. The sVec congruence `p(p−1)=0 mod 2` is true only because it holds for every `p`.

The smallest change: write the conditions as they come from 1.8 or from the relation `b₁₁=b₁₁^(q₁)` of the same section, namely `p ≡ q₁p mod n` with `q₁=1`, `n=2` for sVec (no condition, `P=C₂`) and `q₁=2`, `n=4` for `C₄` (so `p ≡ 0 mod 4`, `P=1`).

## N01 — Two subsections of the supplier contracts carry the heading "From ConcreteFusionCategories"

Lines 455 and 482. The second, added here, would read better as a paragraph at the end of the first; the two headings give the same anchor.

## Previous findings

- R01 — not repaired: needs lines still read "§§0.4, 1.5", "§1.4", "§§0.5, 1.5", "§§1.6"; the head has no such sections; only the description now names the open revision. Written again as R01.
- R02 — repaired: 1.10 now states "the following congruence presentation of this sequence" with `q̄`, `D=Hom(A,ZMod(N))`, `E` and `S`; recomputed below. No procedure remains.
- C01 — repaired: "Proposition 5.5, Corollary 5.6 and Remark 5.7", "Proposition 5.11 and equations (72), (76)–(79)", "Proposition 5.17 … §4.4, equations (61)–(62)"; each found at its place in arXiv v1.
- C02 — repaired: the four theorems are proved and their docstrings say "Sanity check"; the module docstring names `P(A,q) ≃ Pic(C(A,q))` and its missing carriers.
- N01 — repaired: the pull-request number and commit are gone and 1.9 names `TauCeti.CrossedModule`; the renamed subsection duplicates a heading (N01 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.9 inverse of `∂` for nondegenerate `q`: `h↦(id_A−h)∘σ̃⁻¹` | general; `C₄`, `q=i^(a²)` has `σ̃=2`, not invertible, so excluded as it should be | `∂f=id−fσ̃=h` gives `fσ̃=id−h`, `f=(id−h)σ̃⁻¹` | holds | none |
| 1.9 note on (87): `ʰf=h∘f∘h*`, `h*φ=φ∘h` | conjugation by `(a,φ)↦(h a,φ∘h⁻¹)` | `g̃α_f g̃⁻¹(a,φ)=(a+h f(φ∘h), …)` | holds | none |
| 1.9 Check, sVec | `p∈{0,1}`, all `m` | `(−1)^(pm²)=(−1)^(pm)` for both `p`: `P=C₂`; `σ̃=0` so `∂=1` | value true; stated congruence holds for every `p` | R02 |
| 1.9 Check, `C₄`, `q=(−1)^a` | `p=0,1,2,3`, all `m` | in `P`: only `p=0`; `p(p−2)≡0 mod 4`: `p=0,2`; at `p=2`: `φ(fφ)=−1`, `q(fφ)=1` | `P=1` true; printed congruence false | R02 |
| 1.10 root bounds | general | `b_q(a,a)=q(2a)/q(a)²=q(a)²`; `b_q(a,a)^N=b_q(Na,a)=1`; so `q^{2N}=1`, characters and `b_q` in `μ_N` | holds | none |
| 1.10 congruence presentation: `S`, `R=ker S`, `P`, product, `G`, `I`, `ρ` | general; `C₄`, `q=i^(a²)`, `N=4` | `ζ^{2t(ft)}=ζ^{q̄(ft)}` iff `E(t(f t))=q̄(f t)`; `C₄`: `q̄=2a² mod 8`, `S(a)=2a`, `R={0,2}`; `p≡p² mod 4` gives `P={0,1}`; `1−2p∈{1,3}=G`; `(id−fS)r=r` | holds; agrees with the example and with the proved `ZMod 4` check | none |
| 1.10 `im σ̃=Ann(R)` | general | `im σ̃⊆Ann(R)`; `|im σ̃|=|A|/|R|=|Ann(R)|` | holds | none |
| `pointedDiamond_assoc`, `_zero`, `pointedTriangular_comp`, `zmod_four_boundary_surjective` | elaborated at this head | proofs close; no `sorry`, no warning | true, marked as sanity checks | none |

Rows for untouched statements stand as in the previous review, of `93fc6e5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7 | own §§0.4, 1.5 | no | — | R01 |
| 1.7 | ConcreteFusionCategories §§2.3–2.4 | yes, at this head (added by this pull request) | yes: pairs `(B,β)`, exact sequence, α-induction characters; `Q`, `σ̃(a)(x)=b_q(a,x)`, embeddings | |
| 1.8 | own §1.4 | no | — | R01 |
| 1.8 | ConcreteFusionCategories §§2.1, 2.4 | yes (2.1 on `main`) | yes | |
| 1.9 | own §§0.5, 1.5 | no | — | R01 |
| 1.9 | ConcreteFusionCategories §2.4 | yes | yes | |
| 1.9 | CohomologyOfGroups §6.1 | yes, on `main` | yes: normalized cochains | |
| 1.10 | own §1.6 | no | — | R01 |
| 1.10 | ConcreteFusionCategories §§2.2, 2.4 | yes (2.2 on `main`) | yes: `rad(b_q)`, duality and annihilators | |

- Source locators checked against the text: 17 in [DN] arXiv v1 (Example 2.2 at DN line 158; §4.4 with (61), (62) at lines 1002–1055; Prop. 5.5, Cor. 5.6, Rem. 5.7; Prop. 5.11 with (72); (76)–(79); Prop. 5.12, Rem. 5.13, Cor. 5.14; Rem. 5.15 with (84); Example 5.16; (85)–(87); Prop. 5.17; Prop. 5.18).
- Library declarations opened: `TauCeti.CrossedModule` in `TauCeti/Algebra/Group/CrossedModule/Basic.lean` at the pin.
- Cross-roadmap citations resolved: ConcreteFusionCategories §§2.1–2.4 and CohomologyOfGroups §6.1; own citations unresolved: 5 ids, 6 places (R01).
- Section check: six lines, all real, `UNRESOLVED` for own §0.4, §1.5 (line 161), §1.4 (line 185), §0.5, §1.5 (line 221), §1.6 (line 278); no cycle.
- Dependency check: `depcheck: 154 roadmaps, 795 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside this folder and ConcreteFusionCategories.
- Elaboration: `Suggested.lean` elaborates with no warning; no `set_option`, no sorried data; six elaborated types compared with 1.8 and 1.10, no binder lost.
- Record: no layer or item of the README at the merge base is removed or retitled. Pull request's text read against this head: no sentence contradicted.
- Overlap check: read BrauerPicardHomotopyAndExtensionClassification, ConcreteFusionCategories, TensorMoritaAndCentres; nothing shared.
- Filed text: none found.

Source independence: 5 passages compared with 1 source (changed passages only), none shared beyond formulas; largest share DN, all locators of the changed passages; contents not compared (the diff adds, removes and reorders no layer).
Research link: Sections 1.7–1.10 are the computation of the Picard crossed module of a pointed braided fusion category in Davydov–Nikshych (2013), §5, an instance of the Brauer–Picard theory of Etingof–Nikshych–Ostrik (2010) that the roadmap is built on; rests on the README's sources and on DN v1 as read.
Scope: mainstream mathematics — the added sections are stated in Davydov–Nikshych, Algebra & Number Theory 7 (2013), 1365–1403 (venue verified on the publisher's page); the roadmap's base in Etingof–Nikshych–Ostrik, Quantum Topology 1 (2010), 209–273 (as DN's bibliography gives it). Author matches no cited author.

## Filed text

Filed text: none found.

## Not verifiable

- The published version of [DN] (Algebra & Number Theory 7 (2013)): its text was not read (the publisher's page could not be fetched as an open copy), so the journal pages 1399 and 1401–1402 given in 1.9 and 1.10, and the description's sentence that the article retains the two discrepancies, are not checked. The arXiv v1 pages 29 and 30–31 are right.

## Source issues

- **Error** in DN at Example 5.16(iii), printed page 29 of arXiv v1: the source says the symmetric non-Tannakian group is H² when ⟨q⟩ is a direct summand of the dual and H²×ℤ/2 otherwise; it should be the reverse on the instances computed: sVec gives order 2 (summand), C₄ with q(a)=(−1)^a gives order 1 (not a summand); affects a stated result.
- **Error** in DN at Proposition 5.18, printed pages 30–31 of arXiv v1: the source says that for a Tannakian symmetric centre the kernel of coker ∂ → Aut(A⊥) is Hom(A/A⊥, A⊥); it should allow a proper quotient: for C₄ with q(a)=i^(a²) the cokernel is trivial while the Hom group has order 2; affects a stated result.

## For the human reviewers

- Section 1.9 (symmetric presentation) and 1.10 (exact sequence) replace two statements of [DN] that fail on small instances (see Source issues) by the contributor's own formulations; the published version was not read to see whether it states them.
