# Review of ComplexMultiplicationAndExplicitReciprocityPartII (pull request #4811 at dbb3079)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 12 changed lines since `7d85c93`. The change replaces `gap:quantitative-hermitian-lattice-balancing` by a citation of GeometryOfNumbersAndQuadraticArithmetic §2.11, and that is sound: §2.11.1 states the contract it replaces clause for clause, and the Checks of §13.3 still compute correctly against it. One finding (P2) remains, in an untouched passage that the pull request affects. The same pull request adds ClassFieldTheory §13.3, which proves three of the four clauses of `gap:narrow-cm-norm-different` and names this roadmap as its consumer, but §4.4 and the ClassFieldTheory contract still ask for all four. There are two format notes, one of them on untouched text, and neither blocks. Two board-side points are left for the human reviewers.

## R01 (P2) — `gap:narrow-cm-norm-different` still asks ClassFieldTheory for the norm image and the parity of g, which ClassFieldTheory §13.3, added by this pull request, already proves

The gap is announced on the supplier's job with its full contract sentence. As things stand, ClassFieldTheory would be asked to prove again what its new §13.3 already proves. The new consumer line of ClassFieldTheory (its README, line 2041) says that this roadmap consumes "the norm image of §13.3", but this README cites §13.3 nowhere. The passage is untouched in this folder. It is still in scope because it cites ClassFieldTheory Layer 13, which this pull request changes.

The contract in "From TauCetiRoadmap.ClassFieldTheory" (line 1032) asks for: "identify Nm Cl(E) in Cl⁺(F) as all of Cl⁺(F) if some finite place ramifies and as ker χ_E/F otherwise, and in the latter case prove g even and χ_E/F(d_F)=(-1)^(g/2)". ClassFieldTheory §13.3 at this head takes F totally real of degree g and E/F quadratic with E totally imaginary. It proves:
- the norm induces Cl(E)→Cl⁺(F);
- this map is onto when a finite prime ramifies;
- otherwise its image is ker χ_E/F, of index 2;
- in that case g is even.

The only clause it lacks is the different identity χ_E/F(d_F)=(−1)^(g/2) ([A], Lemma 9.5.4, p. 525, after Armitage). The description says the same.

The smallest change is in three places: §4.4's *Needs* (line 604), the Dependencies of Layer 4 (line 634) and the contract (line 1032). In each, cite ClassFieldTheory §13.3 for the norm map, its image and the parity of g. Then restate the gap as only: "when no finite prime of F ramifies in E, χ_E/F(d_F)=(−1)^(g/2) for the class of the different of F in Cl⁺(F)".

## N01 — The changed sentences keep locators that point into a text extraction

Lines 851 and 1056 (in §13.3 and in the GeometryOfNumbersAndQuadraticArithmetic contract) keep three locators of this kind: "(PT lines 353–379)", "(PT lines 362–385)" and "(PT lines 213–284)". A reader of the preprint cannot resolve them. The lemma numbers and printed pages beside them already locate the passages, so these parentheses could simply go.

## N02 — Untouched text: README, Layers 0–13 and the supplier contracts, further extraction-line locators

About seventy more locators of the same kind appear in untouched text, for example "A line 5642" in §4.3, "A line 5648" in §4.4 and "PT line 160" in the statement of §13.3 (line 847). Each already has a theorem and a printed page beside it. This is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §13.3 route: balancing of a block by GeometryOfNumbersAndQuadraticArithmetic §2.11 (changed) | E=ℚ(i), R=ℤ[2i], L=ℤ[i], ψ=Im(x̄y), ζ=i, N=[O_E:R]=2 | q=2Re(x̄y), Gram diag(2,2), det 4; formula N²·\|Nm i\|·det Gram ψ=4·1·1=4; D=max(2,16,2,4)=16; v₁=1: h=½, index 2 | Agree; Nζ=2i∈R, q(x,y)=ψ(x,Nζy)∈ℤ |
| GeometryOfNumbersAndQuadraticArithmetic contract (line 1054) against §2.11.1 at this head | Clause by clause; E=ℚ(i), R=L=ℤ[i], h=k·x̄y, N=1 | 9 of 9 clauses identical (CM degree 2n, stable order, R-stable L, positivity, N, D, E-independence, entry and index bounds); D=4k², h(1,1)=k, index 1 | Supplier states what is consumed |
| §13.3 Check with ζ=i (affected) | ψ=Im(x̄y), H_ψ=−i x̄y/2 on ℤ[i] | Tr(−i x̄y/2)=Im(x̄y); det Gram q=1, det Gram ψ=1, \|Nm i\|=1; ζ=−i gives q(1,1)=−1 | True |
| §13.3 Checks 1–2 against §2.11 | R=ℤ[i]; L=ℤ[i] with h=m x̄y; L=2ℤ[i] with h=x̄y | diag(2m,2m), det 4m²; diag(8,8), det 64; v₁=2: h(2,2)=4, [L:R·2]=1 | True |
| §13.3 genus-one Check | M≥1 | (Z−M) sends M+i to i, h₀=√(M²+1); −1/Z sends i/M to iM, h₀=max(1/M,M)=M | True |
| §4.4 / gap narrow-cm-norm-different against ClassFieldTheory §13.3 (R01) | F=ℚ(√3), E=ℚ(ζ₁₂), g=2 | disc 144=12²·1, unramified; h⁺(F)=2 (Nm(2+√3)=1), h(E)=1: image trivial=ker χ, index 2; d_F=(2√3), norm −12, not totally positive, χ(d_F)=−1=(−1)^(2/2) | §13.3 gives three clauses; the last is not in it |
| §4.4 locator (sample) | [A] Prop. 9.5.2, Lemmas 9.5.3–9.5.4 | Prop. 9.5.2, Lemma 9.5.3 and the norm-image claim on printed p. 524 (A lines 5688–5722); Lemma 9.5.4 on p. 525 (A line 5725) | README pp. 523–525 covers them |
| [PT] locators of the changed lines | Lemmas 3.4, 3.5, 3.7; bounded ζ | Lemma 3.4 p. 6 (PT line 213), 3.5 p. 7 (line 272), 3.7 p. 9 (line 362), ζ with −iφ(ζ)>0 p. 9 (line 357) | Agree |
| 10.1 `relative_class_number_growth`, 10.2 `distant_cm_isogenies` (headlines, Lean) | Elaborated at this head | `Suggested.lean` identical to merge base; two `sorry` warnings at lines 50, 72 | Unchanged |

- Source locators checked against the text: 6 (PT pp. 6, 7, 9 twice; A pp. 524, 525).
- Library declarations opened at the pins: none; the diff changes no Lean statement and no library citation.
- Cross-roadmap citations resolved at this head: GeometryOfNumbersAndQuadraticArithmetic §2.11 (line 648) and §2.7 (line 508); ClassFieldTheory §13.3 (line 1926) and its consumer line 2041. §2.11 is absent from main and from every other open head, so the id does not collide.
- Dependency check: `depcheck: 48 roadmaps, 194 edges, 0 problem(s)`, with no UPWARD or CYCLE line. GeometryOfNumbersAndQuadraticArithmetic is on main and earlier in the merge order.
- Automatic checks: all passed; the one note (bare `import Mathlib`) is not a remark. No change outside the folder other than the pull request's own folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else.
- Previous review: it had no findings. Its C01 (§4.2a) is repaired; line 525 reads "at every neat level that stabilizes L⊗Ẑ and acts trivially on L∨/L".
- Pull request text read against the head: the gap paragraph on ClassFieldTheory §13.3 and the new-sections table agree with the head; nothing needs correcting.

Downstream use: §13.3 block balancing, 6 clauses: CM block field → AbelianSchemesAndArithmeticModuli §§A6.22, A6.25; stable acting order → §12.1; positive h=ζH_ψ → [PT] p. 9 element, §13.3; integral q with N=[O_E:R] → §13.3; independent vectors with entry and index bound → GeometryOfNumbersAndQuadraticArithmetic §2.11.1; Siegel reduction → GeometryOfNumbersAndQuadraticArithmetic §2.7 (declared gap).

Overlap check: read GeometryOfNumbersAndQuadraticArithmetic, ClassFieldTheory, ArakelovGeometryAndAbelianHeights, FaltingsFinitenessAndIsogenyTheoremsPartII, GrossZagierAndArithmeticHeightsPartII and ComplexMultiplicationAndExplicitReciprocity. Shared objects and their owners:
- Hermitian balancing over CM orders: owned by GeometryOfNumbersAndQuadraticArithmetic §2.11, now cited.
- Norm image and parity: owned by ClassFieldTheory §13.3, not yet cited (R01).
- Different identity: owned by nobody, declared gap.
Nothing else is shared.

Source independence: changed passages only. 4 passages compared with 1 source (PT §3, pp. 6–9: the route sentence of §13.3, the general-lattice paragraph, the contract and its source sentence); none shares wording beyond formulas and standard names. Largest share: A, with 42 of 80 bracketed locators. The diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 0–9 prove the averaged Colmez formula of Andreatta–Goren–Howard–Madapusi Pera (2018). Layers 10–12 are Tsimerman's (2018) Galois-orbit bounds for CM points, which feed André–Oort for A_g. Layer 13 gives the bounded-degree CM finiteness that Masser–Zannier (2020) use. This rests on the README summary and on A, T, PT and MZ as read.

## Not verifiable

- Armitage's theorem behind [A] Lemma 9.5.4 is in a text not in the cache; only A's restatement and a computed instance were checked.
- The other targets of the seeded sample (0.1, 0.4, 1.2, 2.2, 2.5, 2.8, 3.2, 3.6, 4.2–4.3, 4.5, 10.3) fall outside the changed and affected passages and were not re-opened.

## Source issues

- **Misprint** in PT at the proof of Lemma 3.4, printed p. 7: the source says the completed matrix γ₁ lies in Sp₄(ℤ); it should be Sp_2g(ℤ), since the lemma is stated for every genus g; affects nothing.

## For the human reviewers

- The board plan (`packages/ComplexMultiplicationAndExplicitReciprocityPartII/design/plan.json`) still declares `gap:quantitative-hermitian-lattice-balancing`. The README at this head cites GeometryOfNumbersAndQuadraticArithmetic §2.11 for it instead. The plan also still declares the three gaps of the removed Layers 5–8.
- If R01 is applied, the plan's `needs` sentence for `gap:narrow-cm-norm-different` would still list all four clauses; that sentence is on the board, not in this pull request.
