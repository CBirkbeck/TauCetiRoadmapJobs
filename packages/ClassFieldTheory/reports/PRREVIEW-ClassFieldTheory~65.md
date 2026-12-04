# Review of ClassFieldTheory (pull request #3462 at 235da23)

**Verdict:** accepted

**Summary.** An incremental re-review of the 93 lines changed since `fd52519`. The one finding of the previous report is repaired (the two names absent from the pinned Tau Ceti are gone and the extension of automorphisms is now part of the open target), as are its three small corrections and three of its format notes; the repairs introduce no mathematical defect, and the new cubic Check and the generalised Lean statements were recomputed and hold. No finding and no small correction remain; there are four format notes, two of them on untouched text. One question of licence is left for a human.

## N01 — The cubic Check says how it was computed rather than where a reader can confirm it

In the last Check of 13.1 (README lines 1634–1635) the parenthesis "Computed with PARI/GP 2.19: class group certified by `bnfcertify`, …" is a note about the making of the text, and a reader cannot check it from it. The only input the Check needs from outside is the class number 4 of the cyclic cubic field of conductor 163: the structure `(ℤ/2)²`, the action of order 3 and `Gal(H/ℚ)≅A₄` then follow by the argument the Check already gives (a class fixed by σ has `c³=1` in a 2-group, and `ℤ/4` has no automorphism of order 3). A locator into a published table of cyclic cubic fields for that class number would replace the parenthesis.

## N02 — Item 9 of Scope and ownership still describes the conjugation target "for a Galois extension of the base"

README lines 2165–2166. The target and both Lean statements are now for any ring automorphism of K and include the extension of automorphisms; "the extension of automorphisms of a number field to its Hilbert class field and the conjugation equivariance of its Artin isomorphism" would match 13.1.

## N03 — Untouched text: the Layer 8 row of "From Tau Ceti" omits three names that 8.1 consumes

`LocalNormSubgroups`, `localNormOpenSubgroup` and `localNormSubgroup_le_iff_of_isAbelian` appear in 8.1 (README lines 1164–1172) but not in the supplier row. For a separate pull request.

## N04 — Untouched text: "`V` lies in the class field of `N`" in the docstring of `localClassField_galoisConnection`

`Suggested.lean` line 151 reads, on fields, as the reverse inclusion; "the fixed field of `V` contains the class field of `N`" would remove the ambiguity. For a separate pull request.

## Previous findings

- R01 — repaired: "Prove `exists_ringEquiv_hilbertClassField_extends`: σ extends to a ring automorphism τ of `hilbertClassField K`"; `*Needs:*` lists only `hilbertClassArtinEquiv`, `isArithFrobAt_rayClassArtinMap_idealClass` and two Mathlib names, all at the pins.
- C01 — repaired: "This direct computation is the semilinear analogue of Mathlib's `IsArithFrobAt.conj`, which needs the conjugating element to fix the base ring and so does not apply when `σ≠1`."
- C02 — repaired: the opening of 13.1, the module docstring and the paragraph on `Suggested.lean` ("The one exception, `exists_ringEquiv_hilbertClassField_extends`, is a genuine existence theorem") now name the conjugation target.
- C03 — repaired: both statements take `(σ : K ≃+* K)` with no F; the README says "the Lean statements need no F".
- N01 — repaired: References has "R. Sharifi, *Iwasawa Theory*, lecture notes, author's page … Propositions 1.3.1–1.3.2, pp. 14–15".
- N02 — repaired: the README names `exists_ringEquiv_hilbertClassField_extends` at the extension statement.
- N03 — repaired: a Check on the cyclic cubic field of conductor 163, σ of order 3, "the contravariant version `Art(σ⁻¹c)=τArt(c)τ⁻¹` fails here".
- N04 — not repaired: untouched text; written again as N03 above.
- N05 — not repaired: untouched text; written again as N04 above.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| `exists_ringEquiv_hilbertClassField_extends`, now for `σ : K ≃+* K` | σ=1; `K=ℚ(√−23)`, σ conjugation; general σ | σ=1: τ=1. `ℚ(√−23)`: 3 lifts in `S₃`. General: an extension of σ to `Kˢ` maps H to the Hilbert class field of `σK=K`, which is H | holds | none |
| "equivalently, for `K/F` Galois, H is Galois over F" | count of automorphisms | lifts of all σ∈G give `|G|·[H:K]=[H:F]` automorphisms of H over F; converse by normality | holds; Sharifi 1.3.1 states the Galois form | none |
| `hilbertClassArtinEquiv_conj`, now for `σ : K ≃+* K` | elaborated type; `K=ℚ(√−23)` | `RingOfIntegers.mapRingEquiv` takes `K ≃+* L` (pin); left `Art(g⁻¹)=ρ⁻¹`, right `τρτ⁻¹=ρ⁻¹` | holds; covariant as before | none |
| Route: `τφτ⁻¹` is a Frobenius at `τ𝔓` | x in `𝓞_H`, `y=τ⁻¹x` | `τφτ⁻¹(x)−x^q=τ(φ(y)−y^q)`, `φ(y)−y^q∈𝔓`; `N(σ𝔭)=N𝔭` since σ induces `𝓞_K/𝔭≅𝓞_K/σ𝔭`; `τ𝔓∩K=σ𝔭` | holds | none |
| Check `ℚ(√−5)` | `(2,1+√−5)` | `a²+5b²=2`: a²∈{0,1,4,…}, no solution; `1−√−5=2−(1+√−5)` so fixed by c; class nontrivial, both sides the nonidentity element of `ℤ/2` | true, non-vacuous | none |
| Check, cyclic cubic of conductor 163 | `x³+x²−54x−169` | disc `=2916+629856+676−771147+164268=26569=163²`; no rational root (±1, ±13, ±169 give −221, −115, ±1495, …); `4·163=25²+27`, constant `(163·28−1)/27=169` | cyclic cubic, conductor 163 | none |
| Same: `Cl≅(ℤ/2)²`, order-3 action | given h=4 | fixed class: `c³=N(c)=1` in a 2-group, so c=1; `Aut(ℤ/4)` has order 2, so `Cl≠ℤ/4`; `(ℤ/2)²⋊ℤ/3=A₄`, order 12 | follows from h=4 (h=4 itself not recomputed) | N01 |
| Same: contravariant variant excluded | c≠1 | `σc=σ⁻¹c` ⇔ `σ²c=c` ⇔ `σc=c` ⇔ c=1; so `Art(σ⁻¹c)≠Art(σc)=τArt(c)τ⁻¹` | variant fails, as the Check says | none |
| Names in `*Needs:*` | pinned Tau Ceti and Mathlib | `hilbertClassArtinEquiv` (`ClassFields/RayClassField.lean`), `isArithFrobAt_rayClassArtinMap_idealClass` (`Global/AdmissibleModulus/Reciprocity.lean`), `RingOfIntegers.mapRingEquiv` (`NumberTheory/NumberField/Basic.lean`) present; `isGalois_hilbertClassFieldOver`: 0 occurrences in README and Lean | consistent | none |

The rows for untouched statements stand as in the previous review, of `fd52519`.

- Source locators checked against the text: 1 (sharifi-iwasawa line 338, Proposition 1.3.1; line 361, Proposition 1.3.2), both stating what the README attributes to them, for `E/F` finite Galois; the generalisation to any automorphism is the README's own and was checked above.
- Library declarations opened at the pin: 4 (the three of the last row and `hilbertClassField`, an intermediate field of `SeparableClosure K`).
- Cross-roadmap citations resolved: the change adds none; the worker's resolver reports none unresolved.
- Automatic checks: all passed at this head. Dependency check, verbatim: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassFieldTheory/Suggested.lean` gives ten ``declaration uses `sorry` `` warnings (lines 90, 106, 139, 153, 163, 176, 187, 201, 221, 234) and nothing else. Elaborated types of the two changed theorems compared with the README: `{K} [Field K] [NumberField K] (σ : K ≃+* K)`, all binders explicit, generality equal to the prose.
- One-tactic probe on a copy of the two changed theorems: `simp`, `rfl`, the identity witness and `aesop` all fail; neither is padding.
- Merge-base comparison: 15 layers at the base, 0 removed or retitled; 0 headings removed; 0 Lean declarations removed, 2 added; no file changed outside the folder.
- Pull request's text read against the head: title and description agree (four Checks, item 9, the `Suggested.lean` paragraph, References, both statements for any automorphism with no base field, no citation of the later Tau Ceti name).

Overlap check: read LocalAnabelianGeometry, ArithmeticGaloisDuality, QuadraticFormInvariants, ArtinRepresentations, GlobalNumberFields (open), LocalGaloisGroups, FilteredLocalGaloisGroups, FunctionFieldArithmetic (main) as in the previous review; nothing shared with the changed passages; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 3 passages (the restated target, the direct Frobenius computation, the two docstrings) compared with 1 source (sharifi-iwasawa lines 334–366), none shared; largest share of locators milne-cft; contents not compared, since no layer is added, removed or reordered.

Research link: the equivariant Artin isomorphism `Cl(O_K) ≅ Gal(H_K/K)` is the input by which class groups of cyclotomic fields are read as Galois modules in Iwasawa theory (Sharifi's notes, §1.3) and in CyclotomicClassGroupsAndStickelberger §§0.1, 2.5; the roadmap as a whole is class field theory after Artin–Tate (2009) and Milne. Rests on the README and the source read.

## Not verifiable

- The class number 4 of the cyclic cubic field of conductor 163: no number-field software on this machine, and no table was opened; everything the Check derives from it was verified.
- Whether `isGalois_hilbertClassFieldOver` exists on a later Tau Ceti `main`, as the description says: only the pinned revision was read. The roadmap no longer depends on it.

## Source issues

- none

## For the human reviewers

- **Licence.** The new target's only source is Romyar Sharifi's lecture notes *Iwasawa Theory*, unpublished, read from the author's own page and now listed in References. The statement is standard (a consequence of the Frobenius description of the Artin map).
