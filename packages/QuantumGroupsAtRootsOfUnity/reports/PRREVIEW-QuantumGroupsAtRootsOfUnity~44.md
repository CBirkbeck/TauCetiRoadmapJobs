# Review of QuantumGroupsAtRootsOfUnity (pull request #10235 at 4e93485)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `86d392c`. I checked the corrected coset decomposition of §1.7, the new supplier citations in §§1.4 and 2.1 (with the Dependencies of Layers 1 and 2, Milestone A and the Scope paragraph), the untouched sections that cite 1.7, the fingerprint record and the description. Accepted: the direct-sum statement is correct and the product statement it replaces is false whenever `X/ℤΦ` is infinite; the cited sections exist on main and state what is used; the Scope sentence the previous review asked about now names 6.1. One small correction (10.3 and 10.7 still say "`ℤ`-graded objects" without "finitely supported"), no format note, nothing for a human to decide.

## C01 — 10.3 and 10.7 describe `Rep_q(GL₂)` by "the `ℤ`-graded objects of `Rep_q(SL₂)`", which read literally is the product that 1.7 now excludes

The new sentence of 1.7 (lines 487–489) says that for `GL₂` the category is not the product of the coset pieces, and the fourth bullet of 1.7 says "finitely supported `X̄`-graded objects" (line 505). But 10.3 (line 1783) says that 1.7 identifies `Rep_q(GL₂)` with "the `ℤ`-graded objects of `Rep_q(SL₂)` whose degree-`c` part has weights congruent to `c` mod `2`", and the Summary (line 57) and 10.7 (line 1977) speak of the "parity-matched `ℤ`-graded objects". A `ℤ`-graded object of a category is ordinarily a family indexed by `ℤ` (Mathlib's `CategoryTheory.GradedObject β C` is `β → C`, in `Mathlib/CategoryTheory/GradedObject.lean`), and the family with `D^⊗d` in every even degree `2d` is such an object that no finite-dimensional `GL₂`-module gives. An implementer who takes 10.3 at its word would build the category 1.7 says is wrong. The Check of 1.7 (line 526) avoids this by writing `M = ⊕_c M_c` with `M` in `Rep_q(SL₂)`. It would be enough to write "finitely supported `ℤ`-graded objects" at line 1783 (and, if wanted, at lines 57 and 1977).

## Previous findings

The previous review raised no finding. Its one small correction:

- C01 (the Scope paragraph listed only 5.1, 5.3 and 7.1 as the parts of QuantumEnvelopingAlgebras Layers 5–7 consumed). Repaired: lines 2073–2076 now read "of those layers only 5.1, 5.3, the simple heads `L_ζ(λ)` of 6.1 (for the comparison in 1.4) and the weight laws of 7.1 are consumed". Every citation of those layers in the README is of 5.1, 5.3, 6.1 or 7.1, so the sentence is now true.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.7: `Rep_q(G)` is the direct sum of the `Rep_q(G)_c` | torus `X = ℤ`, `Φ = ∅`; `GL₂`; `SL₂`; `PGL₂` | `X/ℤΦ` = `ℤ`; `ℤ` (by `(a,b) ↦ a+b`); `ℤ/2`; `0`. Finite-dimensional `M = ⊕_c M_c` has finitely many `M_c ≠ 0`; product has `(k)_(c∈ℤ)`, of infinite dimension | direct sum true; product false exactly for infinite `X/ℤΦ` | none |
| 1.7: `Hom`, `Ext` vanish across summands | `GL₂`: `Δ(ε₁)` (coset 1), `k` (coset 0) | maps preserve weights, so `Hom = 0`; an extension `E` splits as `E_0 ⊕ E_1` since `Eᵢ^(n)1_λ`, `Fᵢ^(n)1_λ` shift by `±nαᵢ`; `Ext¹ = 0` | holds | none |
| 1.7: `Rep_q(G')_X` is a direct sum of coset summands | `PGL₂ → SL₂`, `α ↦ 2ω`; `GL₂ ⊂ ℤω ⊕ ℤζ` | `ι(X) = 2ℤω = ℤα'`, one coset of two; `{nω + cζ : n ≡ c mod 2}` is stable under `+ℤ·2ω`, a union of cosets | holds; agrees with the Checks of 1.7 | none |
| 1.7: statements "about each coset summand" reduce to `G_sc` | `GL₂`: `Δ(ε₁)`, determinant | `Δ(ω)` in degree 1, unit in degree 2; each lies in one summand | consistent with bullet 1 | none |
| 1.4: `L(λ)` is `L_ζ(λ)` of QuantumEnvelopingAlgebras 6.1 | `A₁`, `ℓ = 3`, `λ = 3ω` | `Δ(3ω)` has dimension 4; head of dimension 2 on both sides (`Fr^*L(ω)` there; image of `Δ → ∇` here) | agrees | none |
| 2.1: integrality through the root vectors of QuantumEnvelopingAlgebras §2.2 | `A₁`, `n = 1`; `A₂`, word `121` | `Θ^L_α = −(v − v⁻¹)F⊗E`, so `Θ_α = (v − v⁻¹)F⊗E`, `c₁ = q − q⁻¹ ∈ A`; `β = α₁, α₁+α₂, α₂`, each once; `E_β^(n) ∈ U_A` by `Tᵢ`-stability (§3.1, cited) | holds | none |
| Scope: parts of QuantumEnvelopingAlgebras Layers 5–7 consumed | every citation of that roadmap in the README | cited: 5.1, 5.3, 6.1, 7.1; listed: 5.1, 5.3, 6.1, 7.1 | equal | none |
| 10.3: `Rep_q(GL₂)` as `ℤ`-graded objects of `Rep_q(SL₂)` | family `(D^⊗d)` in degrees `2d`, `d ∈ ℤ` | a graded object in the family sense, of infinite total dimension; not in `Rep_q(GL₂)` | wording admits the product | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | QuantumEnvelopingAlgebras 6.1 | yes | yes | after an embedding `R → ℂ`, `L_ζ(λ)` is the unique simple quotient of `Δ_ζ(λ) = R ⊗ V_A(λ)`; 1.4 claims the comparison over subfields of `ℂ` only |
| 1.7 | QuantumEnvelopingAlgebras §0.1 | yes | yes | maps `X' → X`, `Y → Y'` respecting roots, coroots and pairing induce a map of data |
| 1.7 | QuantumEnvelopingAlgebras §5.3 | yes | yes | the modified algebra and its presentation |
| 2.1 | QuantumEnvelopingAlgebras §1.2 | yes | yes | coproduct, counit, antipode |
| 2.1 | QuantumEnvelopingAlgebras §1.4 | yes | yes | braided halves and the pairing |
| 2.1 | QuantumEnvelopingAlgebras §2.2 | yes | yes | `E_β`, `F_β` by `Tᵢ` along a reduced word of `w₀`, divided powers in `v_β`, each positive root once |
| 2.1 | QuantumEnvelopingAlgebras §3.1 | yes | yes | `U_A`, stable under `Δ`, `ε`, `S` and every `Tᵢ` |
| 2.1 | QuantumEnvelopingAlgebras §5.3 | yes | yes | `U̇_A` |
| 2.1 | KacMoodyPartII §0.1 | yes | yes | Kashiwara's generators and the involutions on `U` |
| 2.1 | KacMoodyPartII §7.5 | yes | yes | unique `Θ` with `Θ₀ = 1⊗1`, `Δ(u)Θ = ΘΔ̄(u)`, `Θ_(αᵢ) = −(vᵢ − vᵢ⁻¹)Fᵢ⊗Eᵢ`, `ΘΘ̄ = 1` |

- Supplier citations: 10 rows, resolved in QuantumEnvelopingAlgebras and KacMoodyPartII on main (`97eb933`); both READMEs are identical there and in this branch.
- Seeded sample: none of the fifteen sampled targets lies in changed text. 7.1 cites the coset decomposition of 1.7 for the reduction to `G_sc`, which uses the direct sum only; the other sections citing 1.7 (4.1, 7.2, 7.3, 9.3, 9.5, 10.1, 10.3, 10.7) use single cosets, finite sums or simple factors of the datum. The change adds or alters no source locator, so none was re-read.
- Automatic checks: all passed at this head; none set aside. Rerun: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`; `sections: 0 finding(s) against 86d392c87988 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` is unchanged since the merge base; `lake env lean` exits 0 with 19 warnings, all `declaration uses sorry`. No declaration changed, so the signature and one-tactic probes were not repeated.
- Fingerprints: 80 transitions, all recorded `editorial` and read so by the check. Own text changes in Layer 1, 1.4, 1.7, Layer 2 and 2.1; the rest change through Milestone A. In 1.4, 2.1 and the two Dependencies only citations of sections the text already used are added. In 1.7 the work required (the components, their finite number, vanishing of `Hom` and `Ext`) is what the old sentence required wherever it was true; the old conclusion was unprovable for infinite `X/ℤΦ`, so no completion can carry to an unproved statement. `editorial` stands.
- Pull-request text: every sentence of the description agrees with the diff (the three "factor" → "summand" edits, the four places that gain 6.1 including Scope and ownership, the two that gain 2.2). No heading, layer or Lean declaration removed; no file changed outside the folder except the pull request's own fingerprint record. `core = true` is present.
- Overlaps: one other open pull request conflicts in this README and one merges cleanly; neither touches the lines changed here, and no cited id is dropped.
- Filed text: none found.

Downstream use: reduction of statements about `Rep_q(G)` to `G_sc` (1.7, used by 4.1, 7.1, 9.3, 9.5, 10.3), 3 clauses: every module is a finite direct sum of coset components → 1.7 bullet 1; blocks identified along `ι` → 1.7 bullet 2 with QuantumEnvelopingAlgebras §§0.1, 5.3; `G̃ = G_sc` × torus as finitely supported graded objects → 1.7 bullet 4.

Overlap check: read TemperleyLieb, SpidersAndWebs, KacMoodyPartII and QuantumEnvelopingAlgebras; the root vectors and `L_ζ(λ)` are owned by QuantumEnvelopingAlgebras §§2.2 and 6.1 and cited here; nothing shared.

Source independence: changed passages only; 6 passages compared (the three edited bullets of 1.7, the two edited *Needs:* lines, the Scope sentence) with the 2 supplier READMEs they cite; they cite no external source and none is shared; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 8–9 are the tilting-module construction of fusion categories of Andersen 1992 and Andersen–Paradowski 1995, with Sawin 2006's bound. Layer 7 is Andersen 2003's strong linkage principle. This rests on the README's Summary and References.

Scope: mainstream mathematics — headline targets stated in Andersen, Comm. Math. Phys. 149 (1992); Sawin, J. Knot Theory Ramifications 15 (2006); Andersen, J. Algebra 260 (2003), these three venues verified by Crossref DOI records; also Andersen–Paradowski, Comm. Math. Phys. 169 (1995) and Lusztig, Birkhäuser 1993. The change adds no target.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
