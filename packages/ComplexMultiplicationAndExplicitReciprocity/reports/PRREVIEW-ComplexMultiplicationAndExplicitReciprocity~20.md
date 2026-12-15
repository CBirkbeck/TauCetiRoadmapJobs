# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #4629 at c60dbbb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `0c812c7`, with the title and description read against this head. The four changed lines (§4.1 twice, the first contract under "From the geometric and arithmetic roadmaps", and the GlobalNumberFields Layers 9–10 contract) now cite AutomorphicGaloisRepresentationsPartII §AG2.0.4 in place of its layer AG2.0, which repairs the previous small correction; the section exists on `main` and declares the three names cited, and the Frobenius value §4.1 derives from it was recomputed. The title and description agree with the folder's change. Accepted: no finding, no small correction, two format notes on untouched text; nothing is left for a human to decide.

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposed name for a declaration. "which we call the CM Serre tensor", or the name without code font, would fix it.

## N02 — Untouched text: README, lines 79 and 107 (§0.2) and 158–175 (§1.2): target titles are used as lower-case noun phrases

"a non-galois quartic CM type and its reflex supplies …", a sentence opening "the conductor-three Gaussian order is …", and several times "serre tensoring by a CM ideal". Each would read correctly with the title quoted or capitalised as in its heading.

## Previous findings

The previous review had no finding. Its other remarks at this head:

- C01 (two citations of §AG2.0.4 naming the layer) — repaired: line 452 reads `AutomorphicGaloisRepresentationsPartII:AG2.0.4/AlgHeckeChar.galoisChar`, line 837 `AutomorphicGaloisRepresentationsPartII:AG2.0.4`; lines 444 and 867 now read "§AG2.0.4" as well. No citation of the bare layer AG2.0 remains in the README.
- N01 — not repaired: `cmSerreTensor M A` stands in code font at line 154. Untouched text, carried as N01.
- N02 — not repaired: the lower-case title phrases stand at lines 79, 107 and 158–175. Untouched text, carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1 line 444 (changed): each coefficient embedding is compared with its rank-one Tate summand using §AG2.0.4 | `y²=x³−x` over `ℚ(i)`, `P=(−1+2i)∣5`, both `j` | Points over `𝔽₅`: x=0,1,4 one each, x=2,3 two each, plus ∞: 8; `a₅=−2`. Summand values `−1±2i`: trace −2, product 5 | Pass | None |
| §4.1 line 450/452 (Needs changed): `r_{l,η}(χ⁻¹)` has arithmetic Frobenius value `j(ψ_A(v))` under §AG2.0.4's geometric Artin map | same prime; variant without the inverse | With inverse: geometric Frobenius ↦ `τ(ψ)⁻¹`, arithmetic `−1±2i`. Without: `(−1∓2i)/5`, trace `−2/5 ≠ a₅` | Pass: the inverse is needed | None |
| Line 837 (changed): unramified value `c` at a uniformizer gives arithmetic Frobenius value `ι⁻¹(c⁻¹)` | `‖·‖` over `ℚ`, `p≠l` | `c=p⁻¹`; arithmetic value `p`; `ε_l(Frob_arith)=p`, so `r(‖·‖)=ε_l`, as §AG2.0.4 states | Pass | None |
| Lines 452, 536, 719, 837: `galoisChar`, `galoisChar_local`, `galoisChar_mul` are §AG2.0.4's | API list of §AG2.0.4 on `main` | 3 of its 8 API bullets (lines 441, 442, 445 there); no other section of Layer AG2.0 declares them | Pass | None |
| Line 867 (changed): "the §AG2.0.4 contract above" | position of the contract | The §AG2.0.4 contract is at line 837, 30 lines above | Pass | None |

The rows for untouched statements stand as in the previous review, of `0c812c7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 opening paragraph (line 444) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on `main` (the pull request leaves that folder unchanged) | yes: the unique `r_{l,ι}(χ)` of an algebraic `χ` with `ι∘r∘Art_{F_v}=χ_v` for `v∤l` | — |
| §4.1 "One-dimensional CM components of the Tate module", *Needs:* (line 452) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 with `AlgHeckeChar.galoisChar`, `galoisChar_local`, `galoisChar_mul` | yes | yes: all three in its API list; uniformisers ↦ geometric Frobenius | the inverse of an algebraic character is algebraic |
| same *Needs:* line (452), other items, unchanged | ArithmeticGaloisRepresentations §§6.1–6.2, 6.4; GlobalNumberFields Layers 9, 10; AbelianSchemesAndArithmeticModuli §A6.11 | yes (resolved in the previous review; the diff does not touch them) | yes | as in the review of `0c812c7` |
| Exact supplier contracts, first geometric contract (line 837) | AutomorphicGaloisRepresentationsPartII §AG2.0.4, by its title | yes; the heading's title matches | yes | — |
| Exact supplier contracts, GlobalNumberFields Layers 9–10 (line 867) | AutomorphicGaloisRepresentationsPartII §AG2.0.4; GlobalNumberFields Layers 9–10 | yes | yes: Hecke characters and infinity types (Layers 9–10); the Galois avatar (§AG2.0.4) | — |

- Changed lines read: 4 of 4 (444, 452, 837, 867); the three lines changed earlier in the pull request (450, 536, 719) agree with them. The README has 7 citations of AG2.0, all of §AG2.0.4.
- Supplier section opened: AutomorphicGaloisRepresentationsPartII §AG2.0.4 on `main` at `05d124a`, statement and API list.
- Seeded sample: only 4.1 falls in the changed passages; its source lines are not changed by the diff and stand as read in the previous review (MilneCM Proposition 7.3, Theorem 9.10 and footnote 25; BT p.6).
- `Suggested.lean` is unchanged by the pull request and since `0c812c7`; it elaborates with `sorry` warnings only (lines 72 and 95).
- Automatic checks: all passed. Dependency check output: `depcheck: 32 roadmaps, 135 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The README as a record: against the merge base no heading is removed, retitled or added, the 6 layers are the same, no Lean declaration changes; the folder's change is 7 lines replaced by 7.
- Title and description: the title's division of layers touches no layer here, and the description has no entry for this roadmap; its general sentence ("Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise") describes exactly this folder's change, now without exception. No supplier is added or dropped, no section or declaration removed.
- Overlaps: another open pull request changes this README and its head conflicts with this one; the second to merge is rebased on the first, and no id is dropped on either side. Nothing else listed concerns this folder.

Overlap check: read ComplexMultiplicationAndExplicitReciprocityPartII, NonordinaryCMSpecialValues, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared by the change. The one object it touches, the Galois avatar of an algebraic Hecke character, is owned by AutomorphicGaloisRepresentationsPartII §AG2.0.4 and cited here.

Source independence: changed passages only; the 4 changed lines alter a supplier citation and no prose taken from a source, so 0 passages needed comparison; largest share MilneCM; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: Layer 4's attached character, `L(E/K)=L(ψ)L(ψ̄)` and the Tate-module splitting are inputs of Burungale–Tian's rank-zero `p`-converse (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1); Layers 2–3 state explicit CM reciprocity (MilneCM §9). Rests on the README's References and on BT read at p.6.

## Not verifiable

- The seeded-sample targets other than 4.1 lie outside the changed passages and were not re-read.
- The description is cut in the copy read; its entries after the cut, and its counts for other folders, were not checked.

## Source issues

- none

## For the human reviewers

- none
