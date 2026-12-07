# Review of ClassFieldTheory (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `f141f54`. The change splits the *Prerequisites:* paragraph of 8.1. The openness remark and its pointer to FunctionFieldArithmetic §4.2, a section that itself needs Layer 8, therefore no longer read as a need of 8.1. This breaks the cycle without changing any statement, citation or Lean declaration. The five Milne locators of 8.1, the dependency check and the elaboration were checked. There is no finding and no small correction; two format notes on untouched text are carried over from the previous review, and neither blocks. Nothing is left for a human to decide.

## N01 — Untouched text: README, Exact supplier contracts, "From Tau Ceti": the Layer 8 row omits `LocalNormSubgroups`, `localNormOpenSubgroup` and `localNormSubgroup_le_iff_of_isAbelian`

The Galois-insertion target of 8.1 consumes all three, and they exist at the pinned Tau Ceti in `LocalExistence/Correspondence.lean`, but a reader who looks up 8.1's inputs in the row "local existence and the local correspondence (Layer 8)" does not find them there. Adding them to that row would fix this. For a separate pull request.

## N02 — Untouched text: `Suggested.lean`, docstring of `localClassField_galoisConnection`: "`V` lies in the class field of `N`" reads, on fields, as the reverse inclusion

The statement is `V ≤ (localClassField N).1` in the order of open normal subgroups, so the fixed field of `V` contains the class field of `N`. "The fixed field of `V` contains the class field of `N`" would remove the ambiguity. For a separate pull request.

## Previous findings

The previous report had no finding. Its two format notes were both on untouched text:

- N01 (the Layer 8 supplier row): not repaired. The row still lists `localAbelianExistence`, …, `injective_artinMap` without the three names. It is written again as N01 above.
- N02 (the docstring of `localClassField_galoisConnection`): not repaired. The docstring still reads "`V` lies in the class field of `N`". It is written again as N02 above.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 8.1: a subgroup of index `n` contains `(Kˣ)ⁿ`, open when `n` is invertible in `K` | `ℚ_p`, `n = p` odd; `𝔽_p((t))`, `n = 2`, `p` odd | `[ℚ_pˣ:(ℚ_pˣ)^p] = p·1·p = p²`, `(ℚ_pˣ)^p ⊇ U(ℚ_p,2)`, so open; `𝔽_p((t))ˣ² ⊇ U(K,1)` (Hensel), index `2·2 = 4` | holds | none |
| 8.1: fails for `p ∣ n` in characteristic `p` | `K = 𝔽_p((t))`, `n = p`; `H ⊇ ⊕ℤ_p` of index `p` in `U(K,1) ≅ ∏ℤ_p` | `(Kˣ)^p = 𝔽_p((t^p))ˣ`, `U¹/(U¹)^p` infinite over `𝔽_p`, so not open; `H` is dense, so not closed; Milne ADT I §2 fn 6, p. 26, agrees | holds | none |
| 8.1 *Prerequisites:* against Layer 8 Dependencies and FunctionFieldArithmetic §4.2 | the base and the head | Prerequisites: Layers 4–7; Dependencies: "Layers 4–7"; FFA §4.2 needs CFT Layers 4, 6, 7, 8. At the base the paragraph named FFA §4.2, a cycle; the head has no such edge | cycle broken, nothing lost | none |
| 8.1 citation of Milne CFT III Thm 5.1, p. 115 | source at its locator | source: every open finite-index subgroup is a norm group, proved there only in characteristic 0; README: "proved there in characteristic zero" | agrees | none |
| `localClassField_galoisConnection` | `V = ⊤`; `N = Kˣ`; antitone variant | `l ⊤ = Kˣ` (`localNormSubgroup_top`): `Kˣ ≤ N ⇔ N = Kˣ ⇔ ⊤ ≤ (localClassField N).1`; at `N = Kˣ` both sides are true for every `V`; the antitone variant fails at `V = ⊤`, `N ≠ Kˣ` | holds, direction pinned | none |
| `localClassField_localNormOpenSubgroup`, with the S₃ Check | `p ≡ 2 mod 3`, `L = ℚ_p(ζ₃, p^{1/3})` | `Gal = S₃`, unique index-2 subgroup, so maximal abelian subfield `ℚ_p(ζ₃)`, unramified; norm group `p^{2ℤ}×ℤ_pˣ` for both, index 2; `V < V.maximalAbelianLayer`, index 3 | holds | none |
| 8.1: finite Galois `L ⊇` class field of `N` iff `N_{L/K}(Lˣ) ≤ N` (Milne CFT I Cor 1.2(b), 1.5, pp. 20, 22; III Thm 3.5, p. 108) | `L` as above, `N = Nm ℚ_p(√p)` | `Nm(Lˣ) = p^{2ℤ}×ℤ_pˣ ≠ N`, both of index 2, so `Nm(Lˣ) ⊄ N`; `ℚ_p(√p) ⊄ L` (its only quadratic subfield is `ℚ_p(ζ₃)`) | both sides false | none |

- Source locators checked against the text: 5, all in 8.1. They are milne-adt Ch. I §2 footnote 6, p. 26 (milne-adt line 1078); milne-cft III Theorem 5.1, p. 115 (line 5186); I Corollary 1.2(b), p. 20 (line 1209); I Corollary 1.5, p. 22 (line 1277); and III Theorem 3.5, p. 108 (line 4901). Page numbers were read from the running heads. The other seeded targets (0.1–7.1, 9.1–14.1) lie outside the change and were not re-read.
- Library declarations opened at the Tau Ceti pin: 8 of them. In `LocalExistence/Correspondence.lean`: `LocalNormSubgroups`, `localNormOpenSubgroup`, `localClassField`, `localClassField_normSubgroup`. In `LocalExistence/NormSubgroup.lean`: `localNormSubgroup_top`, `localNormSubgroup_maximalAbelianLayer`. In `Formation/AbelianLayer.lean`: `maximalAbelianLayer`, `isAbelianClassFieldLayer_maximalAbelianLayer`. The interface folder named in the changed paragraph exists, and it proves no Galois connection or insertion.
- Cross-roadmap citations resolved: FunctionFieldArithmetic §4.2, on main and at the heads of the two open revisions that change FunctionFieldArithmetic: the heading is unchanged and the section still needs ClassFieldTheory Layers 4, 6, 7 and 8. The resolver reports nothing unresolved.
- Automatic checks: all passed at this head. Dependency check, verbatim: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`. It prints no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassFieldTheory/Suggested.lean` gives ten ``declaration uses `sorry` `` warnings (lines 90, 106, 139, 153, 163, 176, 187, 201, 221, 234) and nothing else. The file is unchanged since the merge base. The elaborated types of the two Layer 8 theorems agree with 8.1, including `[CharZero K]` and the order.
- Merge-base comparison: 15 layers at the base, none removed or retitled; 0 headings removed; 0 Lean declarations removed or added. No file outside the pull request's own folders changed.
- Other open pull requests changing this roadmap: there are five (the GRH and LMFDB goals, the generated lists, and the id-resolution and layer-division revisions). All carry the same split of 8.1 and merge cleanly with this one.
- The pull request's text was read against the head. The ClassFieldTheory clause ("a forward pointer or consumer note leaves the *Needs:* paragraph") and "no mathematical statement is added or dropped" both agree with the diff.

Overlap check: read LocalAnabelianGeometry, FunctionFieldArithmetic, ArithmeticGaloisDuality (open), and LocalGaloisGroups, FilteredLocalGaloisGroups, LocalFieldsRamification (main). Nothing is shared with the changed passage, which adds no object. Local existence in characteristic zero and prime to `p` belongs to this roadmap's Layer 8; the `p`-primary case in characteristic `p` belongs to FunctionFieldArithmetic §4.2, which cites Layer 8. FilteredLocalGaloisGroups, LocalAnabelianGeometry and ArithmeticGaloisDuality consume Layers 5, 7 and 8.

Source independence: changed passages only. One passage (the 8.1 interface paragraph, re-separated, wording unchanged) was compared with one source, milne-adt Ch. I §2 footnote 6. The only shared run is "product of countably many copies of ℤ_p" (6 words, a standard phrase). The largest share of locators is milne-cft (24 citations by author and title, against 20 for artin-tate). Contents were not compared, since no layer is added, removed or reordered.

Research link: Layer 8's local correspondence is the base that FunctionFieldArithmetic §4.2 extends to `p`-primary norm subgroups in characteristic `p`. The roadmap as a whole is class field theory as in Artin–Tate (2009) and Milne's *Class Field Theory* (2020), with Lubin–Tate theory outside its scope. This rests on the README's overview and supplier sections and on milne-cft III §5.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
