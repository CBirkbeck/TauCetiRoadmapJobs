# Review of GenericQuantumGroupTensorCategories (pull request #6789 at 17ce21f)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 54 lines changed since `a9a79e2` finds no finding. Section 0.3 now consumes QuantumTypeAWebs §3.4 for the permutation-module/tensor-space identification instead of building it a second time, and the type-A sentence of 0.2 names the right section; both earlier points are repaired. One small correction remains (the generator comparison between the supplier's Hecke action and the native one should be written out, because the supplier's own identification of the two algebras is not it), and no format note. The book locators that could not be read earlier are still for the human reviewers.

## C01 — The generator comparison that transports the supplied permutation module is left unnamed, and the supplier's own identification of the two Hecke algebras is the wrong one for it

Section 0.3 (README lines 198–203) asks to transport QuantumTypeAWebs §3.4's map to the "native finite-colour generator" by "proving the actual generator, tensor-basis and carrier comparisons", and then treats the result as Mathas's induced trivial module (lines 206–209, `g_i=qT_i` with eigenvalue Q on it). An implementer who takes the algebra identification that §3.4 itself states gets the opposite module.

The supplier writes `(τᵢ+q)(τᵢ−q⁻¹)=0`, identifies its algebra with the native one by `τᵢ ↦ −T(i−1)`, and its Check gives `τ₁(v₁⊗v₁)=q⁻¹ v₁⊗v₁`; so `X_α` is the character `τᵢ ↦ q⁻¹`, which under `τᵢ=−Tᵢ` is `Tᵢ ↦ −q⁻¹`, that is `g_i=−1`: Mathas's sign character, not the trivial one. The native operator behaves differently: `TauCeti.KnotTheory.jimboGenerator` (TauCeti/KnotTheory/Jimbo/Basic.lean) multiplies a word with equal letters by q, in agreement with this section's `E_2`, which is 0 on `T_1=q`. On two letters the two actions are matched by `Tᵢ=τᵢ⁻¹` together with reversal of the colour order: `τ(v₁⊗v₂)=v₂⊗v₁`, `τ(v₂⊗v₁)=v₁⊗v₂+(q⁻¹−q)v₂⊗v₁`, while `T⁻¹(e₂₁)=e₁₂`, `T⁻¹(e₁₂)=e₂₁−(q−q⁻¹)e₁₂`. Relative to the supplier's identification this is the algebra automorphism `Tᵢ ↦ −Tᵢ⁻¹` (it preserves the quadratic relation: `(−T⁻¹−q)(−T⁻¹+q⁻¹)=−T⁻²(T+q⁻¹)(T−q)=0`), and it sends `X_α` to `Tᵢ ↦ q`, `g_i=Q`, as the Mathas step needs. With the other reading, content (3,0) at N=2 would produce the shape (1,1,1), contradicting the stated kernel.

Nothing stated is false, since the comparison is a target. Adding one sentence after "carrier comparisons" would remove the trap, for instance: "On tensor space the native generator is the inverse of the supplier's `τᵢ` after reversing the colour order, so `X_α` becomes the character `Tᵢ↦q`; this differs from the supplier's abstract identification `τᵢ=−Tᵢ` by the automorphism `Tᵢ↦−Tᵢ⁻¹`."

## Previous findings

- R01 — repaired: "consume QuantumTypeAWebs §3.4's right-module isomorphism from the parabolic permutation module `M(α)=X_α⊗_(H_α)H_n` to the tensor-word weight space" (lines 194–197); §3.4 is on the Needs line (327) and in the supplier contracts and scope.
- C01 — repaired: "For the standard type-A datum of §0.3, d_i=1 and the readings agree." (line 157).

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result | Change |
|---|---|---|---|---|
| 0.2: datum sentence now points to §0.3 | type A, d_i=1; d_i=2 | d=1: q^(2d²)=q²=q^(2d); d=2: q⁸ versus q⁴ | Agree for the type-A datum of 0.3 only | None |
| 0.3: supplied content/coset identification | N=2, n=3, α=(2,1), (3,0), (1,2) | supplier: rank M(α)=3!/(2!1!)=3, 1, 3; content word counts 3, 1, 3; Σ over Λ(2,3): 1+3+3+1=8=dim V³ | Supplier §3.4 (4-12) states it | None |
| 0.3: base change to the field k | k=ℂ, q=−2; k=𝔽₂(t), q=t² | A→k, q↦q is a ring map since q∈kˣ; iso of free A-modules stays an iso after ⊗k | Covered by supplier's commutative A-algebra clause | None |
| 0.3: generator comparison | equal letters; v₁⊗v₂, v₂⊗v₁ | supplier τ: q⁻¹; native T: q; T⁻¹: q⁻¹. τ=−T would give T=−q⁻¹ | Comparison is T=τ⁻¹ with colour reversal, not τ=−T | C01 |
| 0.3: X_α after transport versus Mathas trivial | parabolic generator | T↦q, g=qT=q²=Q (trivial); under τ=−T: g=−1 (sign) | Trivial only with T=τ⁻¹ | C01 |
| 0.3: automorphism T↦−T⁻¹ | quadratic relation | (−T⁻¹−q)(−T⁻¹+q⁻¹)=−T⁻²(T+q⁻¹)(T−q)=0 | Well defined | None |
| 0.3: right to left conversion | two-letter word | g₁g₂ ↦ g₂g₁ (fixes generators), not g₂⁻¹g₁⁻¹ | Agrees with lines 210–212 | None |
| 0.3: Young multiplicities after the repair | α=(2,1); α=(3,0); N=2 | Kostka: K_((3),α)=1, K_((2,1),α)=1, sum of dims 1+2=3; (3,0): 1; sign reading would give (1,1,1) | Stated kernel needs the trivial reading | C01 |
| 0.3: commutant and kernel (unchanged conclusion) | N=2, n=3 | 8=1·4+2·2; commutant 1²+2²=5; kernel 6−5=1 | Agree | None |

The rows of the untouched statements stand as in the previous review, of `a9a79e2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | QuantumTypeAWebs §3.4 | Yes, main | Yes | M(λ)=X_λ⊗_(H_λ)H_r, maps f_λ of (4-11), ⊕M(λ)≅V^(⊗r) (4-12) over A; route extends to commutative A-algebras; right action. Generator convention differs from native (C01) |
| 0.3 | QuantumGroupsAtRootsOfUnity §§1.8, 3.3 | Yes, main | Yes | Unchanged since `a9a79e2` |
| 0.3 | SchurWeyl §§7.3, 8.1 | Yes, main | Yes | Unchanged |
| 0.3 | TypeAHeckeAlgebras §§1.1–1.3, 2.1–2.2, 2.4 | Yes, main | Yes | §2.4 uses `TauCeti.TypeAHeckeAlgebra.jimbo`, T=q on equal letters |
| 0.2 | QuantumGroupsAtRootsOfUnity §§1.2, 1.7, 3.1–3.3; QuantumEnvelopingAlgebras §2.3; KacMoodyPartII §§1.2–1.3 | Yes, main | Yes | Needs line unchanged; only the datum sentence changed |

- Source locators: the change adds none; the supplier's Brundan locators were not re-read. Seeded sample: of the seven sampled sections only 0.2 and 0.3 have changed passages, checked above.
- Library declarations opened at the pin: `TauCeti.KnotTheory.jimboGenerator` (TauCeti/KnotTheory/Jimbo/Basic.lean:95) and `TauCeti.TypeAHeckeAlgebra.jimbo` (TauCeti/Algebra/TypeAHeckeAlgebra/Jimbo/Basic.lean:56).
- Cross-roadmap citations resolved: 5 rows above; QuantumTypeAWebs is on main and does not cite this roadmap, so the new edge creates no cycle.
- Dependency check: `depcheck: 144 roadmaps, 735 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against be860fc9a9fe (CYCLE, UNRESOLVED and HELD block)`.
- All automatic checks passed at this head, including the targeted build and the supplier-gap check. Independent elaboration of `Suggested.lean` succeeded with no message; it has no declaration, so no `#check @name` comparison and no one-tactic probe applies.
- Record audit: no heading or layer removed since the merge base; `### From QuantumTypeAWebs` is the only heading added since `a9a79e2`. Fingerprints: 10 transitions, 8 editorial and 2 strengthened, none unclassified; Layer 0 and 0.2, where this change lies, are recorded as strengthened. No change outside the pull request's own folders and record; `core = true` present.
- The pull request's text: its "Current revision" paragraph states the new QuantumTypeAWebs §3.4 supplier and what 0.3 retains; no sentence contradicts the head.
- Filed text: none found.

Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists and QuantumTypeAWebs (main), with the open heads of HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, TypeAFusionReconstruction and SUTypeUnitaryReconstruction as in the previous review; the tensor-space permutation modules are owned by QuantumTypeAWebs §3.4 and now cited from it; their transport to the native generator, the Mathas adapter and the arbitrary-field commutant are owned here. Nothing else shared. The other open change to this folder merges cleanly.

Source independence: changed passages only; 3 passages compared with 2 sources (Mathas §4.1 as read in the previous review, and the supplier's own wording of §3.4), none shared. Jantzen has the largest locator share (at least 16 named locators; its text was unavailable). Arrangement not compared again: no layer added, removed or reordered.

Research link: the new commutant and determinant interfaces support the SL-type tensor-category reconstruction discussed by Pinzari–Roberts (2011), §8; the coefficient Hopf algebra and equivalence are the quantum function-algebra construction of EGNO (2015), §5.8. This connection rests on the README and those sources as read.

Scope: mainstream mathematics — added representation-theory targets use Mathas, Advanced Studies in Pure Mathematics 40 (2004), and Pinzari–Roberts, Communications in Mathematical Physics 306 (2011); venues verified through Project Euclid and institutional publication metadata. These repairs serve tensor reconstruction and use native Hecke/Schur APIs. No cited source is by jcguu95.

## Filed text

Filed text: none found.

## Not verifiable

- Brundan (4-11)–(4-13) and Lemma 4.4, cited by the supplier section that 0.3 now consumes: not read in this round; the supplier's statement was taken as it stands on main.
- Jantzen, Lusztig §6.2 and Kassel Proposition XV.2.2: no legal readable copy was obtained in the previous review; not attempted again, since the change touches none of their locators.
- Tanisaki (2.5)–(2.6): the exponent discrepancy the README describes was seen only in extracted text; the typeset page was not inspected.

## Source issues

- none

## For the human reviewers

- **Not tested.** Jantzen supplies the largest share of locators; its text and contents could not be read, so wording and arrangement were not compared with it.
