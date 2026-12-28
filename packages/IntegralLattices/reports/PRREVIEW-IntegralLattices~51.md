# Review of IntegralLattices (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 45 lines changed since `e08abbd`: accepted, with no finding. The change repairs both small corrections on the pull request's own text: B3 and B8 now carry one closing *Needs:* paragraph each (B3's holds the library inputs that stood inline, B8's adds §B4), and the Dependencies rows of B4 and B8 agree with them. One small correction remains, in text this pull request does not touch (two successor roadmaps named as owners that exist nowhere), and there are no format notes. For the human reviewers there is only what was already recorded on this folder.

`README.md` means `TauCetiRoadmap/IntegralLattices/README.md`.

## C01 — Untouched text: `README.md`, Layers 5, 6 and 8 and the closing sections, assign results to `IntegralLatticesPartII` and `IndefiniteThetaAndSiegelWeil`, which exist nowhere

This text is not part of the change, and a repair of this review leaves it alone. Lines 2111, 2323, 2728, 3445, 3478, 3486, 3554, 3583 and 3889 name `IntegralLatticesPartII`, and lines 3103, 3489, 3569, 3592 and 3613 name `IndefiniteThetaAndSiegelWeil`. Several state ownership or consumption in the present tense (line 3486: "`IntegralLatticesPartII` consumes Layers 1, 3, 4 and 5 here"), but neither roadmap is on `main`, in an open roadmap pull request, in a board package or in the merge order, so a reader who looks for the owner finds nothing. The overview already says it correctly ("planned for a Part II that would build on both"). A separate pull request would say the same at each of these places and keep what each planned roadmap would consume.

## Previous findings

The previous report (at `e08abbd`) had no finding; its three small corrections are accounted for here.

- C01 (two *Needs:* lists in B3 and B8) — repaired: B3's inline list is gone and line 1356 reads "*Needs:* §3C, §3F, §B2, §B4, §B6; Tau Ceti … ; Mathlib `jacobiSym.quadratic_reciprocity` (step 1) …"; B8 closes with "*Needs:* §B1, §B4; Tau Ceti `properMass`, …" after its worked example.
- C02 (B4's row) — repaired: the row reads "native (…); L B1, B2 for the statement", and B8's row "L B1, B4".
- C03 (successor roadmaps that exist nowhere) — not repaired: untouched text, C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| B3, merged *Needs:* (line 1356) | the removed inline list; row B3; cycle test | every name of the removed list is in the new paragraph (5 Mathlib, 10 Tau Ceti); sections §3C, §3F, §B2, §B4, §B6 as the row; B6→3A, B4; B4→B1, B2; B2→B1: acyclic | pass | none |
| B8, closing *Needs:* (line 1638) | B8's text; row B8 | text cites B1 (order) and B4 twice (`\|SO(M)\| = w`, `\|O(M)\| = 2w`); line and row both give B1, B4; 5 Tau Ceti names as the removed inline list | pass | none |
| B8 mass `m = h⁺/(2w)` | `A₂`; genus of `!![4,1;1,6]` | `A₂`: `Δ=−3`, `w=6`, `h⁺=1`, `m=1/12=1/\|O\|`, `\|O\|=12`; other: `Δ=1−24=−23`, `w=2`, `h⁺=3`, `a=1`, `h=(3+1)/2=2`, `m=1/4+1/2=3/4=3/(2·2)`; `h/(2w)=1/2` | pass | none |
| B4 row against B4's *Needs:* (line 1430) | statement `[O:SO]=2 ⟺ [𝔞_f]²=1` | uses `𝔞_f`, `Pic`, `NarrowPic` of B2 and `𝒪(L)` of B1; line "§B1, §B2", row "L B1, B2" | pass | none |
| Characteristic signature, `w² ≡ r − s (mod 8)` (Layer 6, sampled; its label line was rejoined) | rank 0; `I₁`; `E₈`; `U`; `J = L ⊕ ⟨1⟩ ⊕ ⟨−1⟩` | `(w,1,1)·(x,a,b) = B(w,x)+a−b ≡ x²+a²−b²` mod 2, norm `w²+1−1`; all-odd vector in `I_{r+1,s+1}`: `(r+1)−(s+1)=r−s` mod 8; rank 0: `0≡0`; `I₁`: `1≡1`; `E₈`: `0≡8`; `U`: `0≡0` | pass | none |
| Signature-neighbour corollary (same passage) | `I₂`, `I₄`, `I₈` | norm of `w/2` is `w²/4`: `I₂`: `1/2`, non-integral (`r−s≡2` mod 4); `I₄`: `1`, odd unimodular (`≡4` mod 8); `I₈`: `2`, and `w/2+e` has `2+1+1=4`, even unimodular (`E₈`) | pass | none |

The rows of the previous review, of `e08abbd`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| B3 | no other roadmap | — | — | the merged *Needs:* holds ids of this README, Tau Ceti and Mathlib names only |
| B8 | no other roadmap in *Needs:*; "the successor's 7H" in prose (OrthogonalTamagawaAndLatticeMass) | on main | yes | untouched sentence, as in the previous review |

- Source locators checked against the text: none could be opened (see Not verifiable); the sampled statement was recomputed instead (table).
- Library declarations opened at the pins: the 14 names moved into B3's paragraph and the 5 of B8's. Mathlib: `jacobiSym.quadratic_reciprocity` (`NumberTheory/LegendreSymbol/JacobiSymbol.lean`), `Nat.forall_exists_prime_gt_and_eq_mod` (`NumberTheory/LSeries/PrimesInAP.lean`), `isCyclic_subgroup_units` (`RingTheory/IntegralDomain.lean`), `Subgroup.dense_or_isCyclic` (`Topology/Algebra/Order/ArchimedeanDiscrete.lean`). Tau Ceti: `NumberTheory/BinaryQuadraticForm/Ideal/Reflection.lean`, `NumberTheory/IntegralLattice/Binary/NormOne.lean`, `NumberTheory/Multiquadratic/Quadratic/` (`GenusCharacter/PrincipalGenus`, `TwoRank`, `AmbiguousClassNumber`), `NumberTheory/NumberField/Global/Orders/Maximal.lean`, `NumberTheory/IntegralLattice/` (`Mass`, `ClassNumber`, `ProperClassNumber`). All present.
- Record against the merge base: 0 headings removed, 8 added (B1–B8, the ids and titles of main's labels); no layer removed or retitled; `Suggested.lean` unchanged. `metadata.toml` gained `core = true` through the merge of `main`, which is right for a number-theory roadmap.
- Dependency check: `depcheck: 179 roadmaps, 1068 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s)`. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` exits with 15 warnings, all "declaration uses `sorry`"; no `set_option`. The 36 elaborated signatures show no lost binder; the file is unchanged since the merge base.
- Outside the folder: beyond the pull request's own roadmap folders, only its fingerprint-change record file.
- Pull request text: the IntegralLattices entry ("B3 needs the later B4 and B6. In the Dependencies table B4's row adds B1 and B2, and B8's row adds B4") agrees with this head. No open pull request drops an id this README cites; the conflict with #7831 lies in another folder.
- Filed text: none found.

Overlap check: read OrthogonalTamagawaAndLatticeMass, ThetaSeries and OrthogonalSpinGroups; nothing shared. The change adds no object; OrthogonalTamagawaAndLatticeMass owns the statements this roadmap labels 7H, 7I and 4D and consumes Layer B by id, and ThetaSeries takes only 6D from here.

Source independence: changed passages only: 4 changed passages (two *Needs:* paragraphs, two table rows, lists of ids and library names) and one rejoined label line compared with the 2 sources the label cites (Serre, Milnor–Husemoller), whose texts could not be read; the change adds no prose. Largest share Nikulin 1979, 57 mentions, not in the cache. Contents not compared: no layer added, removed or reordered.

Research link: Layer B is the Gauss–Dirichlet theory of binary forms through quadratic orders (Cox 1989; `cohen1993` §5), whose rank-2 mass in the Conway–Sloane (1988) normalization OrthogonalTamagawaAndLatticeMass consumes; the headline targets are the classification of indefinite unimodular lattices and Nikulin's (1979) discriminant-form theory. Rests on the README's overview and References.

Scope: mainstream mathematics — the diff adds no section, target or source to a roadmap on main. Headlines: Serre, *A Course in Arithmetic* (Springer GTM 7, 1973) and Milnor–Husemoller (Springer Ergebnisse 73, 1973), publisher read from the manifest's DOIs; Nikulin (Izv. Akad. Nauk SSSR 43, 1979) as the README gives it, not opened. No cited work is the author's.

## Not verifiable

- Serre, *A Course in Arithmetic*, V.2.1 Theorem 2 with its corollaries, and Milnor–Husemoller, Chapter II (the sampled target of Layer 6): both uncertified, no text in the sources cache. The statement and its route were recomputed (table).
- `conway-sloane-mass1988` equation (1) and §6 (B8): waived; B8's values were recomputed.
- The kinds in the pull request's fingerprint-change record: the worker's fingerprint report could not be made, so they were not compared with the change.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of the README's locators is Nikulin 1979 (57 mentions), then O'Meara (`omeara1963`, 51). Neither text could be read, so wording and arrangement were not compared against them. The change adds no prose from any source.
