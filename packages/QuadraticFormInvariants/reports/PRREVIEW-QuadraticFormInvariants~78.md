# Review of QuadraticFormInvariants (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `7d85c93`. The change adds one target to Layer 9: the exact sequence `W(K) → W(K) → W(L) → W(K) → W(K)` of a quadratic extension `L = K(√a)`, built from multiplication by `⟨1, −a⟩`, restriction and the transfer along a functional with `s(1) = 0`. I checked its three exactness clauses, the induced module isomorphism, the three vanishing composites, the change of functional and both Checks by computation (over `ℂ/ℝ`, `𝔽₉/𝔽₃` and `ℚ(√2)/ℚ`). I also checked the statement against Elman–Karpenko–Merkurjev, Corollary 34.12, and wrote it in Lean against the pinned Tau Ceti names. It is correct and can be stated as written, and it is exactly what GeometryOfNumbersAndQuadraticArithmeticPartII §5.3 consumes. Nothing blocks: there are two small corrections (two unchanged sentences still say every milestone is proved in Tau Ceti, and the description does not mention the conflict in Layer 9 with three open pull requests) and two format notes. One point is left for the human reviewers: the theorem's only cited source, Lam, has no legal copy here.

## C01 — Two unchanged sentences say every milestone is proved by a Tau Ceti declaration, and the new target is not

A reader who trusts them will look for the declaration that proves the new exact sequence and not find it, or will conclude that the roadmap has no open work. Scope and ownership (lines 20–22) says "Every layer is implemented in Tau Ceti … The layers state each milestone and cite the declaration that discharges it". How to read the build (line 402) says each milestone states "which Tau Ceti declaration discharges it".

The pinned Tau Ceti has no statement about the kernel or image of `TauCeti.WittRing.baseChange` or `TauCeti.WittRing.scharlauTransfer`. The only kernel results under `TauCeti/LinearAlgebra/QuadraticForm/` are `TauCeti.WittRing.ker_mk`, the fundamental ideal as the kernel of dimension mod 2, and `I²` as the kernel of the signed discriminant.

An exception in each sentence would fix both. For example: "Every layer is implemented in Tau Ceti except Layer 9's exact sequence of a quadratic extension, which the pinned library does not prove". In the build guide: "… which Tau Ceti declaration discharges it (Layer 9's exact sequence of a quadratic extension has none) …".

## C02 — The description details conflicts only in EllipticCurves, but in this README the new unit is inserted exactly where three open pull requests edit Layer 9

The description's general sentence, "whichever merges second is rebased on the other", does not tell the author that this rebase also changes this README's content. #4396, #4628 and #4629 do three things here:

- they label Layer 9's units 9A–9D;
- they add a closing line, `*Needs:* §§9A–9C; Layers 7 and 8; …`, to 9D directly before Layer 9's Examples, which is the spot where this pull request inserts the new unit;
- they rewrite the Layer 9 Dependencies paragraph section by section ("§9A, the transfer half, uses Layers 1 to 4 …").

Whichever pull request merges second must letter the new unit §9E, place it after 9D's new *Needs:* line, and add it to that Dependencies paragraph. The consumer cites "QuadraticFormInvariants Layer 9", so no citation breaks. One sentence in the notes for review would cover it: "In QuadraticFormInvariants the new Layer 9 unit conflicts with #4396, #4628 and #4629, which letter Layer 9's sections 9A–9D; on rebase it becomes §9E and joins their section-by-section Dependencies paragraph."

## N01 — The new theorem cites only Lam, which readers of the project cannot check, though a source in the README's References proves the same statement

The citation is "(Lam VII Theorem 3.5, cited by locator only)", lines 2699–2700. Elman–Karpenko–Merkurjev, Corollary 34.12, p. 141, states the same exact triangle under the same hypotheses: characteristic not 2, `K(√a)/K` a quadratic field extension, `s ≠ 0`, `s(1) = 0`, with `⟨⟨a⟩⟩ = ⟨1, −a⟩`.

- Theorem 34.4, p. 139, gives exactness at `W(L)`.
- Theorem 34.7, p. 140, gives exactness at the image of the transfer.
- The inductions on dimension in the proofs of Propositions 34.1 and 34.6 are the route that the item leaves to "the content of the theorem".

Adding these locators would let a reader check the statement and would give an implementer a route. "Cited by locator only" records the project's source bookkeeping, not mathematics, and could be dropped.

## N02 — The new theorem can be stated at the pins and is the README's only open target, but `Suggested.lean` does not state it

In a scratch file importing `TauCeti.LinearAlgebra.QuadraticForm.Transfer.Witt.Basic`, the three clauses elaborate with only the `sorry` warning, as:

- `RingHom.ker (WittRing.baseChange (K := K) (L := L)) = Ideal.span {oneFoldPfisterClass a}`;
- `(WittRing.scharlauTransfer s hs).ker = (WittRing.baseChange (K := K) (L := L)).range.toAddSubgroup`;
- `(WittRing.scharlauTransfer s hs).range = (AddMonoidHom.mulLeft (oneFoldPfisterClass a)).ker`.

They need `[FiniteDimensional K L]`, the proof `s ≠ 0` as an argument, and `W(L)` formed with `TauCeti.invertibleTwoOfBaseField K L`. The README does not call the theorem a headline, so including it is the author's choice. If it is meant as one, the module docstring and the build guide would count six headline theorems, one of them open.

<details><summary>What was checked</summary>

- The change: the new Layer 9 unit (README lines 2697–2733), all of it. Unchanged text it touches: the Scharlau transfer bullets it relies on (regularity, Frobenius reciprocity, change of functional, descent to Witt rings), the Layer 9 Dependencies and the build guide, Layer 4's base change and `TauCeti.oneFoldPfisterClass`, the Pfister sign convention, the scope sentences of C01, and the consumer's contract in GeometryOfNumbersAndQuadraticArithmeticPartII (§5.3 and its QuadraticFormInvariants paragraph), which now cites this unit in place of its declared gap.
- The README at the merge base against the head: 37 lines inserted, none deleted. No layer or item was removed or renumbered, and no id changed.
- Seeded sample: none of the 13 targets falls in the changed or affected text. They lie in Layers 3, 5, 6C, 6E and in Layer 9's Evens-norm section, all unchanged and unaffected, and were not checked again.
- Automatic checks: the worker's run passes; its one note (the bare `import Mathlib`) is not a remark. The dependency check reports no problem. `Suggested.lean` is unchanged and elaborates with no output. The pull request changes nothing outside its own folders.
- Ownership of the new object: QuadraticFormInvariantsPartII (§2.4, transfer in every characteristic), GlobalQuadraticForms, ProfiniteCohomology (whose index-two sequence is in Galois cohomology) and OrthogonalSpinGroups do not state it. Among the open heads whose files were given, only its consumer mentions it.
- Not verifiable: Lam, VII Theorem 3.5, which is settled as uncertified.
- There was no previous AI review of this folder.

</details>

## Verified sound

| # | Statement | Instances | Values computed | Result |
|---|---|---|---|---|
| A1 | `ker r = ⟨1,−a⟩·W(K)` | `ℝ`, `a=−1`; `𝔽₃`, `a=−1` | `ℝ`: `r` is reduction `ℤ→ℤ/2`, kernel `2ℤ = ⟨1,1⟩ℤ`. `𝔽₃`: `W=ℤ/4`, `r(⟨−1⟩)=⟨1⟩` in `W(𝔽₉)`, kernel `{0,2} = 2·ℤ/4` | holds |
| A2 | `ker s_* = r(W(K))` | `ℂ/ℝ`; `𝔽₉/𝔽₃` with `s₀` | `ℂ`: `r` onto, `s_*=0`. `𝔽₉`: `im r={0,⟨1⟩}`; `s₀_*⟨1⟩=2xy=0`; `s₀_*⟨1+i⟩ = x²+2xy−y² ≅ ⟨1,1⟩ ≠ 0` | holds |
| A3 | `s_*(W(L)) = ann⟨1,−a⟩` | `ℝ`; `𝔽₃` | `ℝ`: `ann(2)=0=im`. `𝔽₃`: `ann(2)={0,2}`, image `{0,⟨1,1⟩=2}` | holds |
| A4 | Induced `W(K)`-isomorphism `W(L)/r(W(K)) ≅ ann⟨1,−a⟩` | module structure via `r` | `s_*` is `W(K)`-linear (`TauCeti.WittRing.scharlauTransferLinear`); kernel is `r(W(K))`, image is `ann` | holds |
| A5 | Every nonzero `s` with `s(1)=0` is `c·s₀`, `c ∈ Kˣ` unique | `dim_K L = 2`, basis `1, √a` | `s` vanishes on `K`; `c = s(√a)`, nonzero iff `s ≠ 0` | holds |
| A6 | `r∘m = 0` | any `a` | `⟨1,−a⟩_L ≅ ⟨1,−1⟩` as `a = (√a)²` | holds |
| A7 | `s_*∘r = 0` via `s_*(r x) = s_*⟨1⟩·x` | `s₀` | `s₀((u+v√a)²) = 2uv`, regular isotropic binary, hyperbolic; `TauCeti.WittRing.scharlauTransfer_baseChange_mul` with `x=1` | holds |
| A8 | `m∘s_* = 0` | projection formula | `⟨1,−a⟩·s_*(z) = s_*(r⟨1,−a⟩·z) = s_*(0)` | holds |
| A9 | Replacing `s` by `c·s` multiplies `s_*` by unit `⟨c⟩` | `c∈Kˣ`; consumer's `±λ` over `ℚ₂(√−3)` | `(cs)(q(v)) = c·s(q(v))`; `⟨c⟩² = ⟨c²⟩ = 1`; along `−λ`, `⟨−1,3⟩ = ⟨−1⟩·⟨1,−3⟩` | holds |
| A10 | Check 1 (`ℂ/ℝ`, `s(x+iy)=y`) | as stated | `s((x+iy)²) = 2xy`; `ker r = 2ℤ`; `ann(⟨1,1⟩)=0` in `ℤ` | true |
| A11 | Check 2 (trace breaks exactness) | `ℚ(√2)/ℚ` | `Tr((u+v√2)²) = 2u²+4v² ≅ ⟨1,2⟩`, signature 2, so `Tr_*∘r ≠ 0`. `s(1)=0` is sufficient, not necessary: `s₀((1+√a)²·)` has `s(1)=2`, same `s_*` | true |
| A12 | Hypotheses and convention against EKM Cor. 34.12 | char ≠ 2, `a` nonsquare, `s≠0`, `s(1)=0` | identical; EKM `⟨⟨a⟩⟩_b = ⟨1,−a⟩` = `TauCeti.oneFoldPfisterClass` (`1 + ⟨−a⟩`) | match |
| A13 | Lean statability (N02) | scratch probe at the pins | three clauses elaborate; need `FiniteDimensional K L`, `hs : s ≠ 0`, `invertibleTwoOfBaseField K L` | statable |
| A14 | C01: "Every layer is implemented in Tau Ceti" | search of pinned `TauCeti/LinearAlgebra/QuadraticForm/` | kernels only: `WittRing.ker_mk`, fundamental ideal, `I²`; no exactness for `baseChange`/`scharlauTransfer` | outdated |

- Downstream use: GeometryOfNumbersAndQuadraticArithmeticPartII §5.3, 5 clauses: field `ℚ₂` with 2 invertible → Mathlib `ℚ_[2]`; `−3` nonsquare → computed (`−3 ≡ 5 mod 8`); `E = ℚ₂(√−3)` → `x² = a`, `finrank = 2`; restriction and transfer along `λ(1)=0` → `TauCeti.WittRing.baseChange`, `TauCeti.WittRing.scharlauTransfer`; exactness → this unit.
- Source locators checked against the text: 4 (EKM Theorem 34.4 p. 139, Theorem 34.7 p. 140, Corollary 34.12 p. 141, and the note on `s′_* = a·s_*` p. 139; ekm2008 lines 7533–7545, 7592–7608, 7657–7672, 7528–7530); 1 not readable (Lam).
- Library declarations opened at the Tau Ceti pin: `TauCeti.oneFoldPfisterClass` (Witt/FundamentalIdeal.lean:89), `TauCeti.WittRing.baseChange` (Witt/BaseChange.lean:210), `TauCeti.WittRing.baseChange_oneFoldPfisterClass` (:233), `TauCeti.WittRing.scharlauTransfer` (Transfer/Witt/Basic.lean:147), `TauCeti.WittRing.scharlauTransfer_baseChange_mul` (:186), `TauCeti.WittRing.scharlauTransferLinear` (:204), `TauCeti.WittRing.ker_mk` (Witt/Ring.lean:260).
- Cross-roadmap citations resolved: 6 (the consumer's §5.3 *Needs:* line and QuadraticFormInvariants contract at this head; main's `gap:quadratic-extension-witt-exactness` text; QuadraticFormInvariantsPartII §2.4; ProfiniteCohomology's index-two sequence; the 9A–9D headings of Layer 9 at the heads of #4396, #4628, #4629). The two names the citation tool could not find (`LocalFieldsRamification.map_norm_unitFiltration_zero`, `ProfiniteCohomology.f2Pairing`, untouched lines 327 and 369) are declared in those roadmaps' `Suggested.lean` on main.
- Dependency check: `depcheck: 48 roadmaps, 177 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (exit 0); the file is unchanged, and the elaborated types of its 4 declarations keep every binder the README states. Scratch probe: the exact-sequence statement elaborates with only the `sorry` warning.
- Overlap check: read QuadraticFormInvariantsPartII, GlobalQuadraticForms, ProfiniteCohomology and OrthogonalSpinGroups. The one new object, the Witt-ring exact sequence of a quadratic extension, is shared with none of them; its owner is QuadraticFormInvariants, and GeometryOfNumbersAndQuadraticArithmeticPartII consumes it.

Source independence: changed passages only; 5 passages (statement, composites, change of functional, two Checks) compared with 1 source (EKM §34; Lam not readable), none shared beyond forced phrasing ("the binary form … is isotropic, hence", 5 words); largest share of the README's locators Lam, about 32 of roughly 140, not readable; arrangement not compared (no layer added, removed or reordered).

Research link: The new exact sequence is the base case (Corollary 34.12) of the exact sequences of powers of `I` for a quadratic extension that EKM §40, Theorem 40.3, derive from the Milnor conjecture after Orlov–Vishik–Voevodsky; Layer 9's main result is Kahn's relative Stiefel–Whitney formula (Kahn 1984). Rests on ekm2008 §§34, 40 and the README's References.

## Not verifiable

- Lam, *Introduction to Quadratic Forms over Fields* (2005), VII Theorem 3.5: settled as uncertified, with no legal copy. The statement was checked against EKM Corollary 34.12 instead.

## Source issues

- **Misprint** in ekm2008 at Theorem 34.9, proof, p. 140: the source says that for nonzero `w ∈ W` the vector `xw` lies in `KW` but that the scalar `x` is not in `W`; it should be `xw ∉ W`; affects nothing.
- **Misprint** in ekm2008 at Remark 34.11, p. 140: the source refers to "Proposition 34.9"; it should be Theorem 34.9; affects nothing.

## For the human reviewers

- Not tested: the new Layer 9 theorem (README lines 2699–2700) cites only Lam (2005), VII Theorem 3.5, which is settled as uncertified. Its wording was compared only with EKM Corollary 34.12. Lam also has the largest share of the README's locators.
