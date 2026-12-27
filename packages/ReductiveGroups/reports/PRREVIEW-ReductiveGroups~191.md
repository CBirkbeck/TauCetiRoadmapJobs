# Review of ReductiveGroups (pull request #9588 at 025b615)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 73 changed lines since `7517a90`. Checked §10E's statements, proof routes, prerequisites, examples and citations, the bibliography changes, the previous review, ownership and the automatic checks. The earlier generality finding is repaired; one P2 finding remains because the new determinant Check asserts a nonzero character even for `GL₀`. There are no small corrections or format notes; comparison with the unavailable published Part II of Jantzen remains unverified.

## R01 (P2) — The determinant Check needs `n≥1` for its assertion that `μ≠0`

The second Check of §10E, in `TauCetiRoadmap/ReductiveGroups/README.md`, lines 7183–7184, gives a false boundary case: it concludes that the restriction is simple “although `μ≠0`” for `GL_n`, imposing only `r≥1`. At `n=0`, `X(T)=ℤ⁰=0`, so `(1,…,1)` is the empty tuple and equals zero. The determinant is the constant character `1`, and its restriction is indeed simple, but `μ≠0` is false. The roadmap explicitly includes this case immediately above, in §10D, lines 7121–7122. The calculation also agrees with Mathlib's `Matrix.det_isEmpty`, in `Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`, line 96; both the empty-tuple equality and the determinant value elaborated in a scratch Lean proof.

Change the start of this Check to “`GL_n` with `n≥1` and `r≥1`”. This preserves its intended example of a nonzero central character without restricting any theorem of §10E.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `G_r=ker F^r`, infinitesimal and normal | `G=𝔾_m`, `p=2`, `r=1`, dual numbers | `(1+ε)²=1`; `1+ε≠1`; `O(G₁)=k[u]/u²`, dimension 2 | Scheme kernel retains infinitesimals | none |
| Rational `G_r`-modules equal `Dist(G_r)`-modules | `μ₂` in characteristic 2; trivial group | `Dist(μ₂)=k[H]/(H²−H)`, dimension 2; weight 0/1 gives `H=0/1`; trivial case both `k`-modules | Finite Hopf duality applies, including infinite-dimensional modules | none |
| Definition of `X_r(T)` | `SL₂`, `p=2,r=1`; `PGL₂`, `p=2,3`; torus | `0≤m<2`: `{0,1}`; `0≤2m<p`: `{0}`, `{0,α}`; no roots: `X_r=X` | Correct inequalities and full character lattice | none |
| Existence of weight decomposition with simply connected derived group | `SL₂`, `λ=5,p=2,r=2`; `PGL₂`, `λ=α,p=2` | `5=1+4·1`; adjoint case would require `1=2m`, impossible in `ℤ` | Existence hypothesis is necessary | earlier R01 repaired |
| Ambiguity of decomposition is central | `GL₂`, `p=2`, `λ=(2,2)` | `(λ⁰,μ)=(0,(1,1))` or `((2,2),0)`; difference in `λ⁰` is `2(1,1)` | Difference is `p^rν`, with `ν` annihilating every coroot | none |
| Root datum on `X+P` and central isogeny | `PGL₂`; `GL₂`; root-free torus | `ℤα+(ℤα/2)=ℤα/2`, index 2; `ℤ²+ℤ(1/2,−1/2)`, index 2; `P=0`, index 1 | Finite extension; coroot pairings integral; fundamental weights present | none |
| Frobenius compatibility and pullback in Curtis's reduction | `SL₂→PGL₂`, torus coordinate `s=t²`, `p=2` | `(t²)²=(t²)²=t⁴`; `π*α=2ω`; both coroot pairings equal 2 | No surjectivity on kernel points is used | none |
| Twist multiplies weights and kills `G_r` | `𝔾_m` over `𝔽₂(t)`, weight −1, `r=2` | Weight `−1→−4`; on `μ₄`, `z^(−4)=1`; scalar `t` remains `t` | Pinned-form pullback is meaningful over nonperfect fields | none |
| Twist equivalence and contraction inverse | `𝔾_m`, `p=3`; zero module | Weight `1→3→1`; `binom(3−1,2)=1`; weight `1` alone contracts to 0; `0→0→0` | Inverse is restricted to the kernel-trivial subcategory | none |
| Twisted simple has highest weight `p^rμ` | `SL₂`, `p=2`, `μ=1` | Weights `±1→±2`; `dim L(2)=2=dim L(1)` | Simplicity follows from quotient equivalence | none |
| Curtis simplicity and scalar endomorphisms | `SL₂`, `p=2`, weight 1; `PGL₂`, `p=3`, weight α; torus | `E,F` connect both basis vectors; adjoint brackets connect `e,h,f`; endomorphism dimensions `1,1,1` | Holds for restricted weights; scalar extension gives arbitrary-field descent | earlier R01 repaired |
| Steinberg tensor product | `SL₂`, `p=2`, weight 3; `p=3`, weight 5; trivial group | `dim L(3)=4=2·2`; `dim L(5)=6=3·2`; `1=1·1` | General statement survives small primes and rank zero | none |
| Evaluation argument in Steinberg's proof | `SL₂`, `p=2`, `L(1)⊗L(1)^[1]` | Over `G₁`: `L(1)⊕L(1)`; Hom multiplicity space dimension 2; evaluation dimension `2·2=4` | `End_(G₁)=k` identifies the multiplicity space with the simple twist | none |
| Iterated tensor product | `SL₂`, `p=2`, `λ=5=1+0·2+1·4` | Factors have dimensions `2,1,2`; product 4 equals binary-digit dimension 4 | Finite restricted expansion gives the stated iteration | none |
| Restriction multiplicity and simplicity iff coroot pairings vanish | `SL₂`, `p=2`, weights 2 and 3; `GL₂`, `det²` | Two trivial lines; two copies of `L(1)`; one line, with `⟨(1,1),α∨⟩=0` | Both directions distinguish noncentral and central weights | none |
| First Check: `SL₂`, `p=2` | Weights 2 and 3 | Weights `±2`, dimension 2; `dim L(3)=(1+1)(1+1)=4`; multiplicities both 2 | Agrees with §10C | none |
| Second Check: determinant | `n=0,1,2`, `p=2,r=1` | `μ=(),(1),(1,1)`; `μ=0` only at `n=0`; all restrictions have dimension 1 | Nonzero-character claim fails at rank zero | R01: add `n≥1` |
| Third Check: `PGL₂`, `p=3` | `λ=4α`, pulled back to `SL₂` | `4α→8ω=2ω+3·2ω`; `dim L(8)=3·3=9`; `L(α)` has dimension 3 | Tensor formula and adjoint example agree | none |
| Third Check: `PGL₂`, `p=2` | `λ=2α`; missing decomposition of α | Weights `±2α`, dimension 2 on both sides; `α/2∉ℤα` | Positive example and negative control agree | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 10E | No external roadmap in its Needs clause | yes | yes | Internal inputs read: Layer 1; §§9B.2, 9C, 10A, 10A.1, 10A.2, 10B; §10C for the Check. |

- Earlier review: R01 repaired: “Let `G` be a split connected reductive group” (line 7126), with simple connectedness confined to existence (7133–7134, 7170). C01 repaired: “1985 preprint, §§8.4 and 8.6” and the Remark of §9.5 and §9.9 replace whole-chapter pointers (7131, 7142). N01 not applied: the optional consumer-list entry remains absent; the description explains that the consumer is not on main and will add its entry on submission. No repeated remark.
- Sources: five Part I locators read in `jantzen`/`jantzen-1985`: §§8.4, 8.6, 9.5 Remark, 9.6(1), 9.9, printed pp. 167–170, 195–196, 200–202; two corroborating theorems read in `riche`: Chapter 1, Theorem 2.12, p. 32, and Chapter 4, Theorem 2.2, p. 180. None of the 15 seeded sections changes or is affected by this addition; no sampled locator was reopened as a new target.
- Pinned declarations opened: `TauCeti.Bialgebra.iterateFrobeniusPoints` and its value equation, `TauCeti/Algebra/AlgebraicGroup/Frobenius/Points.lean:66,82`; `ComoduleCat.isFG`, `TauCeti/Algebra/Coalgebra/Comodule/Finite/Basic.lean:64`; `TauCeti.SpecialLinear.finrank_binaryFormsSocle_eq_prod_digits`, `TauCeti/Algebra/AlgebraicGroup/SpecialLinear/BinaryForm/Basic.lean:749`; `Matrix.det_isEmpty`, `Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:96`. No general rational highest-weight or distribution-module carrier for §10E was found at the pins.
- Record and ownership: all 27 base layers and every existing item retained; only three bibliography lines replaced by extensions preserving their old references. No file outside the folder changes; no fingerprint transition; `core = true`. Object searches covered main, available open heads and board packages; quantum tensor products and finite-group Serre weights are distinct from §10E's rational group-scheme theorem.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check. Independent reruns: `depcheck: 180 roadmaps, 1082 edges, 0 problem(s)`; `sections: 0 finding(s) against 7517a90cb069 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: `lake env lean` on `Suggested.lean` passed with 15 `sorry` warnings only; the two rank-zero calculations passed without warnings. The file and its 26 declarations are unchanged; no new binder or padding issue arises from this diff. Its module docstring names Layer 10's missing highest-weight modules and distribution actions (lines 138–139), covering the new Curtis and Steinberg targets.
- Overlaps and description: the seven listed concurrent revisions introduce no second §10E or dropped cited id. The two reported conflicting heads, #3027 and #6682, leave this addition's insertion point and Jantzen entry unchanged; their differences concern other text. The title and description accurately state the addition, generality repair, internal inputs and consumer status.
- Filed text: none found.

Downstream use: §10E's restriction formula for a dominant weight of `GL_n`, 5 clauses: rational modules → Layer 1; `G_r` and its distributions → §9C; `L(λ)` and absolute simplicity → §10B; `λ=λ⁰+p^rμ` and restricted simplicity → §10E's opening and Curtis item; multiplicity `dim L(μ)` and the central-character criterion → §10E's tensor-product and restriction items. These are the new results serving the README's rational highest-weight programme; their missing Lean carriers are identified above.

Overlap check: read GroupSchemesOverABase (main and #8589, #6810, #7673), ChevalleyGroups (main and #6810), ReductiveGroupsPartIII (main and #6810), and FiniteReductiveGroups on main; group-scheme foundations belong to GroupSchemesOverABase, pinned reductive models and central isogenies to ReductiveGroups §9B, arithmetic conjugacy quotients to Part III, and finite-group character theory to FiniteReductiveGroups and its named suppliers. None duplicates §10E. Also read QuantumEnvelopingAlgebras §6.2: its quantum-group tensor theorem is a different statement.

Source independence: changed passages only. Eight mathematical passages compared with two sources, Jantzen Part I and Riche; no nonstandard wording or source expression reproduced. Jantzen has all eight distinct numbered locators in §10E (ranges expanded); published Part II was unavailable, so its wording was not compared directly. Arrangement comparison is inapplicable: no layer was added, removed or reordered.

Research link: The addition supplies Curtis restriction and Steinberg tensor factorization for the README's rational highest-weight programme. Riche's Chapter 4, §2 uses these results in the theory of tilting modules, citing Jantzen (2003), II.3.15–3.16. This connection rests on the README's Layer 10 and the source text read.

Scope: mainstream mathematics — §10E states Curtis's and Steinberg's theorems, in J. C. Jantzen, Representations of Algebraic Groups, 2nd ed., Mathematical Surveys and Monographs 107, American Mathematical Society, 2003; venue read in the bibliography of Riche's lectures, not in a copy of the book. Not the contributor's own statements.

## Filed text

Filed text: none found.

## Not verifiable

- Jantzen 2003, Part II, §§3.15–3.17: no legal text of the published edition was available in the supplied sources; Riche explicitly corroborates II.3.15–3.16, but II.3.17's exact wording and numbering were not directly certified.
- The nonperfect-field and iterated forms are justified by the pinned-form, base-change and iteration arguments; the opened Jantzen Part I and Riche passages do not directly state all of that generality together.

## Source issues

- none

## For the human reviewers

- Jantzen 2003 Part II, the headline source cited in §10E, was unavailable for direct wording comparison. The statements were checked against Riche and the explicit arguments; the published text comparison remains untested.
