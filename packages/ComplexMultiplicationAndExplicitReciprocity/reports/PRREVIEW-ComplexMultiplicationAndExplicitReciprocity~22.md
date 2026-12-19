# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #4629 at 7bbc75a)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d6ad8f0` (0 lines), so this round reads the pull request's title and description against the folder's change and this head. They agree with it: the folder's whole change against the base is seven citations of AutomorphicGaloisRepresentationsPartII that name §AG2.0.4 in place of the layer AG2.0, which the description's general sentence on citations states, and the section is on `main` with the three names cited. Accepted: no finding, no small correction, two format notes carried on untouched text; nothing is left for a human to decide.

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposed name for a declaration. "which we call the CM Serre tensor", or the name without code font, would fix it.

## N02 — Untouched text: README, lines 79 and 107 (§0.2) and 158–175 (§1.2): target titles are used as lower-case noun phrases

"a non-galois quartic CM type and its reflex supplies …", a sentence opening "the conductor-three Gaussian order is …", and several times "serre tensoring by a CM ideal". Each would read correctly with the title quoted or capitalised as in its heading.

## Previous findings

The previous review had no finding and no small correction. Its other remarks at this head:

- N01 — not repaired: `cmSerreTensor M A` stands in code font at line 154. Untouched text, carried as N01.
- N02 — not repaired: the lower-case title phrases stand at lines 79, 107 and 158–175. Untouched text, carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1 (cited by the changed citations, itself unchanged): `r_{l,η}(χ⁻¹)` of §AG2.0.4 has arithmetic Frobenius value `j(ψ_A(v))` | `y²=x³−x` over `ℚ(i)`, prime `(−1+2i)` above 5; variant without the inverse | Points over `𝔽₅`: x=0,1,4 one each, x=2,3 two each, plus ∞: 8, so `a₅=5+1−8=−2`. `π=−1+2i`: trace −2, norm 5. Without inverse: `π⁻¹+π̄⁻¹=−2/5` | Pass: the inverse is needed | None |
| Lines 452, 536, 719, 837: `galoisChar`, `galoisChar_local`, `galoisChar_mul` are §AG2.0.4's | API list of §AG2.0.4 on `main` (`ead5979`) | Heading at line 433 of the supplier's README; the three names at lines 441, 442, 445 | Pass | None |
| The description's counts for the section checker and its merge base | checker run on the whole tree and against `05dde72` at this head | Whole tree: 10 CYCLE, 702 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED, 1800 SLUG. Against base: 1 CYCLE (EllipticCurveModularity R29.3.2), 1 UNRESOLVED (DiamondsAndVStacksPartII, AdicSpacesPartIV §R4.10), 1 NO-NEEDS (IntegralLattices 7A). 91 READMEs changed; merge base `05dde72`; last merge of `main` 16 December 2026 | Pass: each equals the description's figure | None |

No statement of the folder changed since `d6ad8f0`; the rows for untouched statements stand as in the previous review, of `d6ad8f0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 (lines 444, 450, 452), Layer 4 Dependencies (536), Scope and ownership (719), Exact supplier contracts (837, 867) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on `main`; this pull request does not change that folder | yes: the `l`-adic character of an algebraic Hecke character, its local comparison at `v∤l` and multiplicativity | no section changed since `d6ad8f0`; the row is for the folder's change against the base |

- Folder against `d6ad8f0`: 0 lines. Folder against the base: 7 lines replaced by 7 in the README, all citations of §AG2.0.4; no heading, layer or Lean declaration removed, added or retitled.
- Title and description: the title's division of layers touches no layer of this roadmap, and the description (as far as the copy read goes) has no entry for it. Its general sentence, that citations naming a single section's title or object now name that section and the rest stay layer citations, describes this folder's change exactly. The ten unsectioned layers it lists are the ten the checker prints. The README's citations of EllipticCurves Layer 3, which this pull request divides into §§3.1–3.6, are bare layer citations in *Needs:* lines and one contract naming objects of several sections (line 860), so they rightly stay layer citations; the headings of EllipticCurves Layers 1–5, to which the README links, are unchanged by the pull request. No supplier is added or dropped.
- Changes outside the folder: the pull request changes only `README.md` and `Suggested.lean` files of roadmap folders that are its own. Since `d6ad8f0`: `TauCetiRoadmap/DiamondsAndVStacksPartII/README.md` and the two files of `TauCetiRoadmap/EllipticCurveModularity/`, neither a supplier section this roadmap cites.
- `Suggested.lean` elaborates with `sorry` warnings only (lines 72 and 95).
- Automatic checks: all passed for this folder. Dependency check output: `depcheck: 51 roadmaps, 188 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check output: `sections: 0 finding(s) against 05dde72c24b2 (CYCLE, UNRESOLVED and HELD block)`.
- Overlaps: no other open pull request changes this roadmap; no id is dropped on either side. ReductiveGroups §3A.8 is added by this pull request and by another open one (the second to merge renumbers its addition and its citations); it concerns that folder's review, and this roadmap does not cite it.
- Seeded sample: no sampled target lies in a changed passage (there is none); the sample stands as read in the earlier full review.

Overlap check: read ComplexMultiplicationAndExplicitReciprocityPartII, NonordinaryCMSpecialValues, AbelianVarietiesOverFiniteFields; nothing shared by the change. The one object it touches, the Galois avatar of an algebraic Hecke character, is owned by AutomorphicGaloisRepresentationsPartII §AG2.0.4 and cited here.

Source independence: changed passages only; no passage changed since `d6ad8f0` and the change against the base alters a supplier citation only, so 0 passages needed comparison; largest share MilneCM; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: Layer 4's attached character, `L(E/K)=L(ψ)L(ψ̄)` and the Tate-module splitting are inputs of Burungale–Tian's rank-zero `p`-converse (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1); Layers 2–3 state explicit CM reciprocity (MilneCM §9). Rests on the README's References and on BT read at p.6.

Scope: mainstream mathematics — number theory. Verified through Crossref and Numdam: Shimura, Acta Math. 141 (1978); Gross–Zagier, Invent. Math. 84 (1986); Yang, Math. Ann. 329 (2004); Kato, Astérisque 295 (2004). Streng's reciprocity law is an arXiv preprint resting on Shimura's refereed law. No cited author matches the pull request's author.

## Not verifiable

- The description is cut in the copy read; its entries after the cut (from KloostermanMomentsAndPotentialAutomorphy on) were not checked.
- The description's counts for the tree of the merge base (9, 702, 70, 1423, 49, 1800) were not recomputed; only those at this head were.

## Source issues

- none

## For the human reviewers

- none
