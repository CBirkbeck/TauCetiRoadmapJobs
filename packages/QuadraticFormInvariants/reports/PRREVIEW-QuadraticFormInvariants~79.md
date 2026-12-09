# Review of QuadraticFormInvariants (pull request #4811 at ac43bb3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `7d85c93`. The change adds one target to Layer 9, the exact cyclic sequence `W(K) → W(K) → W(L) → W(K) → W(K)` of a quadratic extension `L = K(√a)` (multiplication by `⟨1, −a⟩`, restriction, transfer along a functional with `s(1) = 0`); the folder is unchanged since the previous review, which had no findings. I recomputed the three exactness clauses, the three vanishing composites, the change of functional and both Checks (over `ℂ/ℝ`, `𝔽₉/𝔽₃`, `ℚ(√2)/ℚ`), read the statement against Elman–Karpenko–Merkurjev §34, and wrote it in Lean against the pinned Tau Ceti: it is correct and statable as written. Accepted; two small corrections and two format notes, none blocking and all four carried over unrepaired from the previous review. One point is left for the human reviewers: the theorem's only cited source, Lam, has no legal copy here.

## C01 — Two unchanged sentences say every milestone is discharged by a Tau Ceti declaration, and the new target is not

A reader who trusts them will search for the declaration that proves the new exact sequence and find none, or conclude that the roadmap has no open work. Scope and ownership (lines 20–22) says "Every layer is implemented in Tau Ceti … The layers state each milestone and cite the declaration that discharges it"; the build guide (line 402) says each milestone states "which Tau Ceti declaration discharges it".

In the pinned Tau Ceti, `TauCeti/LinearAlgebra/QuadraticForm/Transfer/Witt/Basic.lean` and `Transfer/Witt/BaseChange.lean` declare the transfer on Witt rings, its linearity and its compatibility with base change, and no statement about the kernel or range of `TauCeti.WittRing.baseChange` or `TauCeti.WittRing.scharlauTransfer`; a search of the whole library for such a statement finds none.

An exception in each sentence repairs it, for example "Every layer is implemented in Tau Ceti except Layer 9's exact sequence of a quadratic extension, which the pinned library does not prove", and in the build guide "… which Tau Ceti declaration discharges it (Layer 9's exact sequence of a quadratic extension has none) …".

## C02 — The description names the textual conflicts in other READMEs but not the one in this README's Layer 9

The description's notes for review detail the conflicts with #4396, #4628 and #4629 in EllipticCurves and other folders and say "whichever merges second is rebased on the other"; they do not say that the same three pull requests conflict in this README. At their heads Layer 9's units are headed 9A–9D, and 9D ends with a new line `*Needs:* §§9A–9C; Layers 7 and 8; …` directly before Layer 9's Examples, which is where this pull request inserts its unit.

Whichever merges second gives the new unit the next letter (9E), after that *Needs:* line. The consumer cites "QuadraticFormInvariants Layer 9", so no citation breaks. One sentence would cover it: "In QuadraticFormInvariants the new Layer 9 unit conflicts with #4396, #4628 and #4629, which letter Layer 9's sections 9A–9D; on rebase it becomes §9E."

## N01 — The new theorem cites only Lam, which cannot be read here, though a source in the README's References states the same result

The citation is "(Lam VII Theorem 3.5, cited by locator only)", lines 2699–2700. Elman–Karpenko–Merkurjev, Corollary 34.12, p. 141, states the same exact triangle under the same hypotheses (characteristic not 2, `K(√a)/K` a quadratic field extension, `s` nontrivial with `s(1) = 0`, multiplication by `⟨⟨a⟩⟩`); Theorem 34.4, p. 139, is exactness at `W(L)` and Theorem 34.7, p. 140, exactness at the target of the transfer. Adding these locators lets a reader check the statement and gives an implementer a route. "Cited by locator only" is bookkeeping, not mathematics, and could go.

## N02 — The new theorem is statable at the pins and is the README's one open target, but `Suggested.lean` does not state it

In a scratch file importing `TauCeti.LinearAlgebra.QuadraticForm.Transfer.Witt.Basic` and `TauCeti.LinearAlgebra.QuadraticForm.Witt.BaseChange`, the three clauses elaborate with `sorry` as the only warning:

- `RingHom.ker (WittRing.baseChange (K := K) (L := L)) = Ideal.span {oneFoldPfisterClass a}`;
- `(WittRing.scharlauTransfer s hs).ker = (WittRing.baseChange (K := K) (L := L)).range.toAddSubgroup`;
- `(WittRing.scharlauTransfer s hs).range = (AddMonoidHom.mulLeft (oneFoldPfisterClass a)).ker`.

They need `[FiniteDimensional K L]`, the proof `hs : s ≠ 0` as an argument, and `W(L)` formed with `TauCeti.invertibleTwoOfBaseField K L`. The README does not call the theorem a headline, so stating it is the author's choice; if it is one, the module docstring and the build guide would count six headline theorems, one of them open.

<details><summary>What was checked</summary>

- The previous review (at efa4dca) had no findings; its two small corrections and two format notes are not repaired (the folder is identical at this head) and are restated above after rechecking each.
- The change: the new Layer 9 unit (README lines 2697–2733), in full. Unchanged text it touches: the Scharlau transfer bullets it relies on (regularity, Frobenius reciprocity, change of functional, descent to Witt rings), the trace-form bullet its second Check cites, Layer 9's Dependencies, the scope and build-guide sentences of C01, and the consumer's contract in GeometryOfNumbersAndQuadraticArithmeticPartII (§5.3 and its QuadraticFormInvariants paragraph).
- The README at the merge base against the head: 37 lines inserted, none deleted; no layer or item removed, renumbered or retitled.
- Seeded sample: none of the 13 targets lies in the changed or affected text (they are in Layers 2, 3, 5, 6C, 6E, 7 and Layer 9's Evens-norm unit); not rechecked.
- Automatic checks: all passed at this head; the one note (a bare `import Mathlib`) is not a remark. The dependency check reports no problem. `Suggested.lean` is unchanged against `main` and elaborates with no output.
- Ownership of the new object: QuadraticFormInvariantsPartII (§2.4 is transfer in characteristic two), GlobalQuadraticForms and ProfiniteCohomology (index-two sequence in Galois cohomology, not Witt rings) do not state it; a search of every open head and of main for the sequence finds only this unit and its consumer.
- Not verifiable: Lam, VII Theorem 3.5 (settled as uncertified).

</details>

## Verified sound

| # | Statement | Instances | Values computed | Result |
|---|---|---|---|---|
| A1 | `ker r = ⟨1,−a⟩·W(K)` | `ℝ`, `a=−1`; `𝔽₃`, `a=−1` | `ℝ`: `r` is `ℤ→ℤ/2`, kernel `2ℤ=⟨1,1⟩ℤ`. `𝔽₃`: `W=ℤ/4`, `r(2)=⟨1,1⟩=⟨1,−1⟩=0` in `W(𝔽₉)`, kernel `{0,2}` | holds |
| A2 | `ker s_* = r(W(K))` | `ℂ/ℝ`; `𝔽₉/𝔽₃` | `ℂ`: `r` onto, `s_*=0`. `𝔽₉`: `|W(𝔽₉)|=4`, `|im r|=2`, so kernel of order 2 forces image of order 2 | holds |
| A3 | `s_*(W(L)) = ann⟨1,−a⟩` | `ℝ`; `𝔽₃` | `ℝ`: `ann(2)=0` in `ℤ`, image 0. `𝔽₃`: `ann(2)={0,2}` in `ℤ/4`, order 2 = order of image | holds |
| A4 | `s_*` induces a `W(K)`-isomorphism `W(L)/r(W(K)) ≅ ann⟨1,−a⟩` | module structure through `r` | `s_*` is `W(K)`-linear (`TauCeti.WittRing.scharlauTransferLinear`); kernel and image from A2, A3 | holds |
| A5 | every nonzero `s` with `s(1)=0` is `c·s₀`, `c∈Kˣ` unique | basis `1, √a` | `s` kills `K·1`; `c=s(√a)`, nonzero iff `s≠0` | holds |
| A6 | `r∘m=0` | any `a` | `⟨1,−a⟩_L ≅ ⟨1,−1⟩` since `a=(√a)²`; `TauCeti.WittRing.baseChange_oneFoldPfisterClass`, `oneFoldPfisterClass_eq_zero_iff` | holds |
| A7 | `s_*∘r=0` | `s₀` | `s₀((u+v√a)²)=2uv`: regular, isotropic at `(1,0)`, hyperbolic; `s_*(r x)=s_*⟨1⟩·x` | holds |
| A8 | `m∘s_*=0` | projection formula | `⟨1,−a⟩·s_*(z)=s_*(r⟨1,−a⟩·z)=s_*(0)=0` | holds |
| A9 | `c·s` multiplies `s_*` by the unit `⟨c⟩` | `c∈Kˣ` | `(cs)(q(v))=c·s(q(v))`; `⟨c⟩²=⟨c²⟩=1`, so kernel and image unchanged | holds |
| A10 | Check 1 (`ℂ/ℝ`, `s(x+iy)=y`) | as stated | `s((x+iy)²)=2xy`; `ker r=2ℤ`; `⟨1,−a⟩=⟨1,1⟩=2`; `ann(2)=0` | true |
| A11 | Check 2 (trace) | `ℚ(√2)/ℚ` | `Tr((u+v√2)²)=2u²+4v² ≅ ⟨2,1⟩`, signature 2, nonzero in `W(ℚ)`; so `Tr_*(r⟨1⟩)≠0` | true |
| A12 | hypotheses and sign against EKM Cor. 34.12 | char ≠ 2, `a` nonsquare, `s≠0`, `s(1)=0` | identical; `⟨⟨a⟩⟩=⟨1,−a⟩` is `TauCeti.oneFoldPfisterClass` (`1+⟨−a⟩`) | match |
| A13 | Lean statability (N02) | scratch probe at the pins | three clauses elaborate, `sorry` the only warning; binders `FiniteDimensional K L`, `hs`, `invertibleTwoOfBaseField K L` | statable |
| A14 | C01, "Every layer is implemented in Tau Ceti" | search of the pinned library | no kernel, range or exactness statement for `WittRing.baseChange` or `WittRing.scharlauTransfer` | out of date |

- Downstream use: GeometryOfNumbersAndQuadraticArithmeticPartII §5.3, 5 clauses: field of characteristic not 2 → Mathlib `ℚ_[2]`; `a=−3` nonsquare → computed (`−3 ≡ 5 mod 8`); `E=F(√a)` → `x²=a`, `finrank=2`; restriction and transfer along `s(1)=0` → `TauCeti.WittRing.baseChange`, `TauCeti.WittRing.scharlauTransfer`; exactness → this unit.
- Source locators checked against the text: 4 (EKM Theorem 34.4 p. 139, Theorem 34.7 p. 140, Corollary 34.12 p. 141, the note on `s′_* = a·s_*` before Theorem 34.4; ekm2008 lines 7533–7545, 7592–7600, 7657–7672, 7528–7530); 1 not readable (Lam).
- Library declarations opened at the Tau Ceti pin: 6 (`TauCeti.oneFoldPfisterClass`, Witt/FundamentalIdeal.lean:89; `TauCeti.WittRing.baseChange`, Witt/BaseChange.lean:210; `TauCeti.WittRing.baseChange_oneFoldPfisterClass`, :233; `TauCeti.invertibleTwoOfBaseField`, Transfer/Witt/Basic.lean:66; `TauCeti.WittRing.scharlauTransfer`, :147; `TauCeti.WittRing.scharlauTransfer_baseChange_mul`, :186).
- Cross-roadmap citations resolved: 5 (the consumer's §5.3 *Needs:* line and its QuadraticFormInvariants contract at this head; QuadraticFormInvariantsPartII §2.4; ProfiniteCohomology's index-two sequence; the 9A–9D headings at the heads of #4396, #4628, #4629).
- Dependency check: `depcheck: 48 roadmaps, 177 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output, exit 0; the file is unchanged against `main`, and the elaborated types of its 4 declarations keep every binder (no change).
- Overlap check: read QuadraticFormInvariantsPartII, GlobalQuadraticForms, ProfiniteCohomology; nothing shared (the new exact sequence is owned here and consumed by GeometryOfNumbersAndQuadraticArithmeticPartII §5.3).

Source independence: changed passages only; 5 passages (statement, composites, change of functional, two Checks) compared with 1 source (ekm2008 §34; Lam not readable), none shared; largest share Lam, about 33 of the README's locators, not readable; contents not compared (no layer added, removed or reordered).

Research link: The new sequence is the Witt-ring exact triangle of a quadratic extension (Elman–Karpenko–Merkurjev 2008, Corollary 34.12), the base case of their exact sequences for powers of the fundamental ideal; Layer 9's main result is Kahn's relative Stiefel–Whitney formula (Kahn 1984). Rests on ekm2008 §34 and the README's References.

## Not verifiable

- Lam, *Introduction to Quadratic Forms over Fields* (2005), VII Theorem 3.5: settled as uncertified, no legal copy; the statement was checked against EKM Corollary 34.12 instead.

## Source issues

- none

## For the human reviewers

- Not tested: the new Layer 9 theorem (README lines 2699–2700) cites only Lam (2005), VII Theorem 3.5, settled as uncertified; its wording was compared only with ekm2008 Corollary 34.12. Lam also has the largest share of the README's locators.
