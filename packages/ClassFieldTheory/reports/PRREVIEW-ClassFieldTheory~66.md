# Review of ClassFieldTheory (pull request #3462 at 4a4c878)

**Verdict:** accepted

**Summary.** An incremental re-review of the 17 lines changed since `235da23`. The previous report had no finding; its two format notes on the changed text are repaired (the cubic Check now carries an LMFDB locator, which was opened and agrees, and item 9 of Scope and ownership now matches the target of 13.1), and the repairs introduce no defect. No finding and no small correction; two format notes on untouched text are carried over, neither blocking. One question of licence is left for a human.

## N01 — Untouched text: the Layer 8 row of "From Tau Ceti" omits three names that 8.1 consumes

`LocalNormSubgroups`, `localNormOpenSubgroup` and `localNormSubgroup_le_iff_of_isAbelian` appear in 8.1 but not in the supplier row. For a separate pull request.

## N02 — Untouched text: "`V` lies in the class field of `N`" in the docstring of `localClassField_galoisConnection`

`Suggested.lean` line 151 reads, on fields, as the reverse inclusion; "the fixed field of `V` contains the class field of `N`" would remove the ambiguity. For a separate pull request.

## Previous findings

The previous report had no finding (R); its format notes are accounted for here.

- N01 — repaired: "`Cl(O_K)≅(ℤ/2)²` (LMFDB number field 3.3.26569.1, defined there by `x³−x²−54x+169`)"; the note on how the value was computed is gone.
- N02 — repaired: item 9 now reads "the extension of automorphisms of a number field to its Hilbert class field and the conjugation equivariance of its Artin isomorphism".
- N03 — not repaired: untouched text; written again as N01 above.
- N04 — not repaired: untouched text; written again as N02 above.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Cubic Check: LMFDB 3.3.26569.1 is the field of `x³+x²−54x−169` | substitute `x→−x` in the LMFDB polynomial | `(−x)³−(−x)²−54(−x)+169 = −(x³+x²−54x−169)`: same field; LMFDB page: disc `26569=163²`, conductor 163, Galois group `C₃` | same field | none |
| Cubic Check: `Cl(O_K)≅(ℤ/2)²` | LMFDB page opened | page gives class group `C₂×C₂`, order 4; README says `(ℤ/2)²` | agree | none |
| Cubic Check: "`Gal(H/ℚ)`, an extension of `ℤ/3` by `(ℤ/2)²` on which σ acts with order 3, is `A₄`" | groups of order 12 with normal `(ℤ/2)²` | coprime orders, so split; `Aut((ℤ/2)²)=S₃` has one subgroup of order 3; `(ℤ/2)²⋊ℤ/3=A₄`; trivial action would give `ℤ/2×ℤ/6` | holds | none |
| Cubic Check: order-3 action and exclusion of the contravariant variant | c≠1 | fixed class: `c³=c·σc·σ²c=1` in a 2-group, so c=1; `σc=σ⁻¹c ⇔ σ²c=c ⇔ c=1`; so `Art(σ⁻¹c)≠Art(σc)` | holds, non-vacuous | none |
| Scope item 9 against 13.1 and `Suggested.lean` | the two Lean statements | `exists_ringEquiv_hilbertClassField_extends` and `hilbertClassArtinEquiv_conj`, both for `σ : K ≃+* K`, no base field; item 9 names exactly these two, no "Galois extension of the base" | agree | none |

The rows for untouched statements stand as in the previous review, of `235da23`.

- Source locators checked against the text: 1 (the LMFDB page of number field 3.3.26569.1: polynomial, discriminant, conductor, Galois group, class group), agreeing with the Check. The seeded sample falls in the changed text only at 13.1; the Sharifi locators there are unchanged and were checked in the previous review.
- Library declarations opened at the pin: none new; the diff changes no name and no Lean statement.
- Cross-roadmap citations resolved: the change adds none; the resolver reports none unresolved; no open pull request changes this roadmap or drops an id it cites.
- Automatic checks: all passed at this head. Dependency check, verbatim: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassFieldTheory/Suggested.lean` gives ten ``declaration uses `sorry` `` warnings (lines 90, 106, 139, 153, 163, 176, 187, 201, 221, 234) and nothing else; the file is unchanged since `235da23`.
- Merge-base comparison: 15 layers at the base, 0 removed or retitled; 0 headings removed; 0 Lean declarations removed, 2 added; no file changed outside the folder.
- Pull request's text read against the head: title and description agree; the description states the LMFDB locator and the alignment of the scope item.

Overlap check: read LocalAnabelianGeometry, ArithmeticGaloisDuality, QuadraticFormInvariants, ArtinRepresentations, GlobalNumberFields (open), LocalGaloisGroups, FilteredLocalGaloisGroups, IdelicReciprocityCountsAndCyclotomicClassGroups (main) as listed; nothing shared with the changed passages (a Check and a scope sentence, which add no object).

Source independence: changed passages only: 2 passages (the cubic Check, scope item 9) compared with 1 source (the LMFDB page of 3.3.26569.1), none shared, only the field's label, polynomial and class group taken as facts; largest share of locators milne-cft; contents not compared, since no layer is added, removed or reordered.

Research link: the equivariant Artin isomorphism `Cl(O_K) ≅ Gal(H_K/K)` is the input by which class groups of cyclotomic fields are read as Galois modules in Iwasawa theory (Sharifi's notes, §1.3) and in CyclotomicClassGroupsAndStickelberger §§0.1, 2.5; the roadmap as a whole is class field theory after Artin–Tate (2009) and Milne. Rests on the README and the source read.

## Not verifiable

- Whether the class group on the LMFDB page is unconditional: the page gives it with no qualifier; it was not recomputed here (no number-field software on this machine). Everything the Check derives from it was verified.
- Whether `isGalois_hilbertClassFieldOver` exists on a later Tau Ceti `main`, as the description says: only the pinned revision was read. The roadmap does not depend on it.

## Source issues

- none

## For the human reviewers

- **Licence.** The conjugation target's only source is Romyar Sharifi's lecture notes *Iwasawa Theory*, unpublished, read from the author's own page and listed in References. The statement is standard (a consequence of the Frobenius description of the Artin map).
