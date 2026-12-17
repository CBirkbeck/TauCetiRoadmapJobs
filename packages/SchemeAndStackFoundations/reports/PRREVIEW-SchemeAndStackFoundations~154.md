# Review of SchemeAndStackFoundations (pull request #6898 at 53b9c92)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 97 changed lines since `8643c41`. I checked the two added sections (§1.33 on good moduli spaces and §5.14 on Segre classes) against Alper 2013 at every locator, and computed the Segre-class statements and Checks directly. I also checked ownership against main and the open pull requests, the dependency order, and the elaboration of `Suggested.lean`. There are three findings, all in §1.33:
- *affineQuotient* does not assume the group is separated, and its route states a diagonal step that is false for non-affine linearly reductive groups.
- The universal property is stated for every algebraic space, but the cited theorem covers only quasi-separated ones.
- Coherent modules on stacks are used but never defined.

§5.14 is sound. There are two small corrections and no format notes, and nothing is left for the human reviewers.

## R01 (P2) — *IsGoodModuliSpace.affineQuotient* does not assume that `G` is separated, and its route says the diagonal of `[Spec A/G]` becomes a morphism of affine schemes, which is false for non-affine linearly reductive groups

**Why it matters.** The conclusion needs `[Spec A/G]` to meet the section's standing hypothesis, a quasi-compact separated diagonal. The route's step for that hypothesis fails when `G` is not affine, so an implementer following the route gets stuck. Without separatedness, the hypothesis can fail outright.

**How I know.**
- §1.22a defines *Groups.IsLinearlyReductive* for any flat, finitely presented group scheme, and Convention 3 asks for no separatedness.
- Alper's fppf group schemes are separated by convention (Alper 2013, §2, p. 2354), and Example 12.9 is stated for those.
- Base change of the diagonal of `[Spec A/G]` to `Spec A ×_R Spec A` is `G × Spec A → Spec A ×_R Spec A`. So the diagonal is separated exactly when `G → Spec R` is.

A counterexample to the statement as written:
- Take `R` a DVR with `2` invertible and fraction field `K`, and let `H` be two copies of `Spec R` glued along `Spec K`.
- `H` is an étale, finitely presented group scheme that is not separated. Its special fibre is `ℤ/2` and its generic fibre is trivial.
- A representation of `H` is an `R`-module `M` with an involution `σ` that is the identity on `M ⊗ K`. The invariants are the image of `(1 + σ)/2`, an exact functor, so `H` is linearly reductive in §1.22a's sense.
- With `A = R` and the trivial action, the statement asserts that `BH → Spec R` is a good moduli space. But `BH` has a non-separated diagonal, so it lies outside the setting in which §1.33 defines and uses good moduli spaces.

Separately, the route's sentence (lines 4456–4457) that the base-changed diagonal is "a morphism of affine schemes" is false for an abelian scheme `G`. Abelian schemes are linearly reductive (Alper 2013, Example 12.4(3), p. 2393), and `G × Spec A` is not affine, although the conclusion still holds there.

**Smallest change.** Add "separated" to the hypotheses on `G`. In the route, replace "a morphism of affine schemes" by "which is quasi-compact and separated because `G → Spec R` is". Alternatively, assume `G` affine, which keeps the route as written and covers the consumer's general linear groups.

## R02 (P2) — *IsGoodModuliSpace.universal* is stated for morphisms to every algebraic space, but the cited theorem proves it only for quasi-separated ones

**Why it matters.** The roadmap's algebraic spaces (§1.3, the Stacks definition) need not be quasi-separated; §1.12's `𝔸¹_ℚ/ℤ` is not. So the item (line 4446) claims more than its only citation supports.

**How I know.** Alper 2013, Theorem 6.6 (p. 2375) is stated under the conventions of §2 (p. 2353), where every algebraic space has a quasi-compact diagonal. Its targets are therefore quasi-separated.

**Smallest change.** Write "every morphism from `X` to a quasi-separated algebraic space". This covers the consumer's uses, which are maps to `𝔸¹` and to schemes. Alternatively, cite a source that proves the statement for arbitrary targets.

## R03 (P2) — *IsGoodModuliSpace.pushforward_coherent* uses coherent modules on algebraic stacks and spaces, which the roadmap never defines

**Why it matters.** §1.11 and §1.22 define only quasi-coherent modules on spaces and stacks, and no section of the README defines coherence for them. So the item at line 4444, "`φ_*` carries coherent modules to coherent modules", cannot be written against the roadmap's carriers.

**Smallest change.** Define the notion in the item. For example: on a locally Noetherian algebraic stack, a quasi-coherent module is coherent when its pullback to one (equivalently every) smooth atlas by a scheme is coherent. Alternatively, cite the section that defines it.

## C01 — The Check that the coarse space of a tame stack is a good moduli space (line 4473) needs the section's standing hypotheses

§1.23's tame stacks carry no quasi-compactness of the diagonal. `𝔸¹_ℚ/ℤ` (§1.12) is tame: its inertia is trivial, it is its own coarse space, and `ρ_*` is the identity. But it is not quasi-separated, so §1.33's setting excludes it. Alper's Remark 4.2 relies on his convention that every stack has a quasi-compact separated diagonal. Write "of a tame stack with quasi-compact separated diagonal and quasi-separated coarse space".

## C02 — The first two Checks (lines 4465–4472) apply *points_bijective* over an arbitrary field `k`, but the item is stated for algebraically closed `k`

Say "for `k` algebraically closed" in the sentences that count `k`-points. The good-moduli-space conclusions themselves need no condition on `k`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Definition of *IsGoodModuliSpace* (lines 4430–4435) | `[𝔸¹/𝔾_m] → Spec k`; `[ℙ¹/𝔾_m] → Spec k`; `B(ℤ/p)/𝔽_p`; `Spec k[x] → Spec k` | unit `k → k[x]^{𝔾_m} = k` iso; unit iso but not cohomologically affine; `N ↦ p = 0`; affine but `k → k[x]` not iso | each clause needed | none |
| *surjective*, *.universallyClosed* | `[𝔸¹/𝔾_m] → Spec k`; `[𝔸¹/μ_2] → 𝔸¹_{x²}` (char ≠ 2) | image is the point; `|𝔸¹|/±1 → 𝔸¹` surjective and closed | holds | none |
| *points_bijective* | `[𝔸¹/𝔾_m]`, `[ℙ¹/𝔾_m]` over `k = k̄` | 2 classes, one ∼-class ↔ 1 point; `0 ∼ η ∼ ∞`, `0 ≁ ∞`, not transitive | holds; detects the non-example | C02 |
| *isLocallyNoetherian*, *.pushforward_coherent* | `[𝔸¹/𝔾_m]`, `φ_*` of the shifted module `k[x](n)` | degree-zero part has dimension ≤ 1, coherent; coherence on stacks undefined in the README | true; no carrier | R03 |
| *universal* | invariant maps `[𝔸¹/𝔾_m] → 𝔸¹`; target `𝔸¹_ℚ/ℤ` | `k[x]^{𝔾_m} = k`, maps are constant; non-quasi-separated targets lie outside Alper §2 | source covers quasi-separated targets only | R02 |
| *affineQuotient* | `𝔾_m` on `𝔸¹`; `μ_2` on `𝔸¹` (char ≠ 2); doubled-point `H` over a DVR; abelian scheme | `k[x]^{𝔾_m} = k`; `k[x]^{μ_2} = k[x²]`; `BH` cohomologically affine, diagonal not separated; `G × Spec A` not affine | separatedness missing; route step false | R01 |
| Check `[ℙ¹/𝔾_m]` | fixed points `[0:1]`, `[1:0]`; global functions | `Γ = k`, unit iso; both fixed points closed, both in the closure of the open orbit | holds | none |
| Check on tame stacks | `Bμ_p`, `B(ℤ/p)` over `𝔽_p`; `𝔸¹_ℚ/ℤ` | `Γ = 𝔽_p`, degree-0 part exact; invariants not exact; tame but not quasi-separated | outside the setting | C01 |
| *segreClassCone* definition | zero cone `C = X`; `C = 𝔸¹_X`; wrong model `ℙ(C)` | `ℙ(C ⊕ 1) = X`, `s = [X]`; `ℙ¹_X`, `s = 0 + [X]`; `ℙ(X) = ∅` gives `0` | holds; the `⊕ 1` is needed | none |
| finiteness of the sum | `i > dim ℙ(C ⊕ 1)` | term lies in `CH_{<0} = 0` | holds | none |
| *segreClassCone_vectorBundle* | `E = O_{ℙ¹}(1)`; rank 0 | `s₀ + s₁` of `E ⊕ O` gives `[ℙ¹] − [pt] = c(E)^{-1} ∩ [ℙ¹]`; `E = 0` gives `[X]` | holds | none |
| *segreClass_regular* and Checks | `κ[t]/(t²) ⊂ 𝔸¹`; node origin; identity; smooth point | cone `𝔸¹_Z`, `[ℙ¹_Z] = 2[ℙ¹]`, `s = 2[pt] = [Z]`; node `2[pt] ≠ [pt]`; `s(Y, Y) = [Y]`; `[P]` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| DonaldsonThomasTheoryDictionary 0.2 | SchemeAndStackFoundations §5.14 | yes, at this head | yes: `s(Z, Y)` for a closed immersion of finite-type schemes | |
| DonaldsonThomasTheoryDictionary 4.2 | SchemeAndStackFoundations §1.33 | yes | yes (definition, universal property for maps to `𝔸¹`) | existence is cited externally |
| DonaldsonThomasTheoryDictionary 4.4, 5.4, 8.2 | SchemeAndStackFoundations §1.33 | yes | yes (definition; points of the good moduli space) | |
| §1.33, §5.14 (*Needs:*) | internal only: §§1.18–1.23; §0.3, §§5.1–5.5 | yes | yes | no other roadmap cited |

- Downstream use (DonaldsonThomasTheoryDictionary 0.2): Euler obstruction, 3 clauses: Segre class of `μ⁻¹(P) ⊂ Ṽ` → §5.14; Chern classes → §5.4; degree on proper `μ⁻¹(P)` → §5.2.
- Downstream use (DonaldsonThomasTheoryDictionary 4.2): semistable quiver moduli, 2 clauses: good moduli space → §1.33; descent of `Tr(W)` to `M` → §1.33 *universal* (quasi-separated target `𝔸¹`).
- Alper 2013 locators: 7 of 7 in the changed text matched at the printed page (§2; Def. 4.1; Rem. 4.2; Thm. 4.16 (i), (ii), (iv), (x); Thm. 6.6; Ex. 8.2, 8.4; Ex. 12.9). Also opened: Def. 12.1, Ex. 12.4(3), the fppf convention on p. 2354.
- Library searched at the pins: no good moduli space or Segre class of a cone in Mathlib or Tau Ceti (`TauCeti/AlgebraicGeometry/Chow/` has none).
- Cross-roadmap citations of the new sections resolved: 8 (consumer README at this head). The new ids are added by no other open pull request, and the old README never used them.
- Main equals the merge base for this folder; nothing changed outside the declared folders.
- Automatic checks: all passed. Dependency check: `depcheck: 40 roadmaps, 163 edges, 0 problem(s)`.
- Elaboration of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` (unchanged by the diff): no errors, and 66 warnings, all "declaration uses `sorry`".
- Seeded sample: none of the 15 targets falls in the changed text (all are in untouched sections the change does not affect).
- Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII and EtaleCohomologyFoundations (the vocabulary lists; the results list is empty), plus VirtualFundamentalClass and EquivariantIntersectionTheory on main and WeightedBlowUps (open) for both objects. Nothing is shared. WeightedBlowUps proves only the diagonalizable affine case and leaves general good moduli spaces outside its scope.

Source independence: changed passages only. 6 passages compared with 1 source (Alper 2013); none shared beyond forced terms. Largest share in the changed text: Alper 2013, 7 of 8 locators. Arrangement not compared (no layer added, removed or reordered). Fulton 1998 is unreadable here.

Research link: §1.33 is Alper's theory of good moduli spaces (Alper 2013), the frame for moduli of semistable objects used by DonaldsonThomasTheoryDictionary 4.2. §5.14 is Fulton's Segre class (Fulton 1998, §4.1), the input of the local Euler obstruction behind Behrend's function (BEH09). This rests on the README and the consumer's README.

## Not verifiable

- Fulton 1998, §4.1 (the cone and Segre class definitions of §5.14): no legal copy is in the roadmap's sources cache, and the book is paywalled. I verified the statements by computation instead.

## Source issues

- **Misprint** in alper-2013 at Example 12.9, p. 2395: the good moduli space's target is written as the sheaf `p_*O` of the quotient stack; it should be the relative spectrum of that sheaf; affects nothing.

## For the human reviewers

- none
