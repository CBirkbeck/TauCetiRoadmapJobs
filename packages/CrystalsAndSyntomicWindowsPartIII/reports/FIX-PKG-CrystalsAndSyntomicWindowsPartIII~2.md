# FIX-PKG-CrystalsAndSyntomicWindowsPartIII~2

Review answered: REV-PKG-CrystalsAndSyntomicWindowsPartIII (one finding F01, small corrections C01 and C02,
format notes N01–N03). Files changed: `packages/CrystalsAndSyntomicWindowsPartIII/README.md`,
`packages/CrystalsAndSyntomicWindowsPartIII/Suggested.lean` (a docstring) and
`packages/CrystalsAndSyntomicWindowsPartIII/additions/weakly-complete-cech-comparison.md` (one sentence).
`design/plan.json`, `additions.json`, `metadata.toml` and `sources.toml` are unchanged.

## F01 (P1) — applied differently

Verified. SchemeAndStackFoundations on main ends Layer 4 at §4.25 and does not contain the word Jouanolou.
TransferToTheTorus has a triage only and is not in the merge order. The finding allows a second repair: "If
instead an earlier package of the family … writes the unit first, cite that unit's id". That case holds.
The package of CrystalsAndSyntomicWindows (open board pull request 48300, head 2056722) writes the unit
*Jouanolou's device: affine torsors under vector bundles* at the end of SchemeAndStackFoundations Layer 4
(slug `jouanolou-device`, id 4.26). CrystalsAndSyntomicWindows is earlier in this roadmap's merge order. I
read the unit; it states everything 1.1(a) uses:
- the hypothesis: finitely many sections of invertible sheaves whose non-vanishing loci are affine and
  cover `X`, which a quasi-compact scheme with an ample invertible sheaf satisfies;
- an affine total space;
- a torsor under the vector group of a finite locally free module, Zariski-locally `U × 𝔸^m`, so affine,
  smooth and surjective;
- lifting of every morphism from an affine scheme.

Writing a second unit of the same statement here would plan another roadmap's planned work again.

Changes (old → new):
- **1.1(a) route.** "the section on it that TransferToTheTorus adds to SchemeAndStackFoundations Layer 4" →
  "the section on it that CrystalsAndSyntomicWindows adds at the end of SchemeAndStackFoundations Layer 4".
  The route now also says how the hypothesis is met: `A` is closed in `ℙ^ι_K`, and the coordinates `x_j`
  are sections of `O(1)|_A` with affine non-vanishing loci covering `A`.
- **Needs line of 1.1 and Layer 1 Dependencies.** "which TransferToTheTorus adds" → "which
  CrystalsAndSyntomicWindows adds". `SchemeAndStackFoundations Layer 4` is now kept on one line.
- **Scope and ownership.** The Jouanolou bullet now names CrystalsAndSyntomicWindows as the roadmap that
  adds the section.
- **Exact supplier contracts.** "From TauCetiRoadmap.TransferToTheTorus" deleted, as the finding asks. Its
  content now stands under "From TauCetiRoadmap.SchemeAndStackFoundations", restated from the unit as
  written, together with how 1.1(a) applies it.

Why "differently": the unit is cited by its layer and title, not by "§4.26". Five board packages give a
unit the id 4.26 in SchemeAndStackFoundations Layer 4:
- CrystalsAndSyntomicWindows (Jouanolou);
- AbelianDualityAndLiftingPartII (embedded deformations);
- DivisorClassesOnSurfacesOverFiniteFieldsPartII;
- ResolutionInPositiveCharacteristic;
- TwistedBundlesAndHermitianPencilsPartII and V.

Which of them keeps 4.26 is fixed only when they merge. A citation "§4.26" could then point at another
section, and the worker's renumbering follows only this package's own additions.

On *Needs:* lines a signed id of a section that is not on main is refused (C01's probe, below), so the
layer form there is needed in any case.

The plan's prerequisite string for 1.1a still reads "… added by TransferToTheTorus". The brief allows no
change to `plan.json` except removing a `gaps` entry, so it stays as the accepted design has it.

## C01 (small correction) — not actionable in this package: the signed forms are refused by the section check until the unit is ported and the family roadmaps can be read; the review itself places the correction at the port

The review says so itself: "Both reports are true of the present state … The correction is for the port."

I reproduced it on a scratch copy of the README. I signed two family citations on the *Needs:* line of 1.5
(`AbelianDualityAndLifting §1.1; AbelianDualityAndLiftingPartII §1.1`) and wrote `AdicSpacesPartIV §F1.19`
on the *Needs:* line of 1.1. The section check then reported `sections: 14 finding(s)`:
- `UNRESOLVED: … AdicSpacesPartIV §F1.19: not in the README`;
- thirteen `… no roadmap has that name` lines for AbelianDualityAndLifting and
  AbelianDualityAndLiftingPartII.

Signing a citation puts the name in the reader's unknown set, so its bare ids elsewhere are flagged too.
The present form loses no edge: the depcheck gives 1072 edges, the same as at the review. Nothing changed.

## C02 (small correction) — disputed

The supplier's unit now has an id, but it is the id of this package's own unit. The package of
AbelianDualityAndLiftingPartII (open board pull request 48255, head b14b5e8) writes *weak completeness
relative to a subring* as `AdicSpacesPartIV` F1.19, in Layer F1 (its `additions.json`, slug
`addition-5-weak-completeness-relative`). This package's Čech comparison also carries F1.19.

Writing `AdicSpacesPartIV §F1.19` in 3.3(c), on its *Needs:* line and in the contract would give one
citation to two different sections. When one of the two is renumbered at its port (the second to merge),
the worker rewrites this package's `§F1.19` citations to the new id, and that rewrite would carry the
3.3(c) citation along with them. So 3.3(c) keeps the description "the section on weak completeness
relative to a subring that AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1".

I checked the unit as written: clause (c) is the statement 3.3(c) uses. For `R` weakly complete at `p`,
Noetherian, with `p` a nonzerodivisor, and every finite flat `R/pR`-module free, every finite flat
`R`-module is free. The contract's summary of clauses (a)–(c) matches the unit. Nothing changed.

## Format notes

- **N01, applied.** In the unit, "Prove:" → "Prove the clauses (i) and (iii) below; the companion clause
  (ii), for all rings, is the library's and is recorded after them."
- **N02, applied.** In the contract for §F1.19, "Status, as filed:" → "Status:".
- **N03, applied.** The docstring of `IsTestRing` in `Suggested.lean` now says it is not Tau Ceti's
  `TauCeti.IsTestRing`, which is another notion. I opened that class at the pin: it asks for an absolutely
  integrally closed reduced ring in which any two elements are comparable for divisibility after splitting
  along an idempotent. A short clause says the same in the Conventions bullet that names `IsTestRing`.

## Questions and notes for the human reviewers

These are not findings, and nothing changed for them.
- The review's question on noetherianity of `B†` for `p` not prime, in the route of §F1.19, is left as it
  stands.
- The question on "abelian scheme" in 1.1 is an offer; the filed wording stays.
- The order of CrystalsAndSyntomicWindowsPartVI and this roadmap in the merge order is a decision for the
  intake.

## Checks

**Elaboration.** `lake env lean packages/CrystalsAndSyntomicWindowsPartIII/Suggested.lean`, run from the
content checkout: no errors and six warnings, all `declaration uses 'sorry'`, at lines 140, 150, 201, 210,
219 and 228. Line numbers moved by 2 after the docstring. I also elaborated a scratch copy with
`#check @name` for all 18 declarations. The elaborated types are those of the round before: only a
docstring changed, and no binder was lost. For example, `TangentBasis.exists_isWeakLog` takes
`Nat.Prime p`, `IsArcLiftable G p`, `IsTestRing p R` and `IsTrivialMod x ↑p`.

**Dependency check.**

```
depcheck: 179 roadmaps, 1072 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

**Section check.**

```
sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Package check.** The worker tool's `additions.package_problems` on the package with its plan gives `[]`.
The gate's text scans:
- `readme_identifiers_missing` → `[]`;
- `lean_text_hits` → all empty;
- `scan_process_residue` on the README and the unit → `[]`;
- `scan_private_paths` → `[]`.

**Citation leads.** `roadmaps resolve` lists the same five leads as before:
- the four family roadmaps, which are board packages earlier in the merge order;
- `AdicSpacesPartIV §F1.19`, this package's own unit.

No Lean name is unresolved.

**Changed supplier citations** (section 1.1):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SchemeAndStackFoundations Layer 4 (its section on Jouanolou's device, which CrystalsAndSyntomicWindows adds) | yes, as the unit of the CrystalsAndSyntomicWindows package (board, head 2056722) | yes: affine total space, torsor under a vector group, Zariski-locally `U × 𝔸^m`, lifting from affine schemes; hypothesis met by the coordinates of `ℙ^ι_K` on `A` | cited by layer and title (id 4.26 shared by five packages) |

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a): the coordinates meet the device's hypothesis | `A` closed in `ℙ^ι_K`; `A = Spec K` in `ℙ^0_K`; Weierstrass `E ⊂ ℙ²_K` | `A ∩ D_+(x_j)` is closed in `D_+(x_j) ≅ 𝔸^(#ι−1)_K`, hence affine, and the `D_+(x_j)` cover; for `ι` a point there is one section, `m = 0`, so `F = 0` and `Ã = A`; for `E` there are 3 sections, `m = 2`, and `Ẽ → E` has fibres `𝔸²` | holds; the `m = 0` case agrees with the Check "`Spec K` is a probe of itself" | route sentence added |
| the covering condition | `E ⊂ ℙ²` with the single section `Z` | `Z` vanishes at `O = [0:1:0]`; the device gives `E ∖ {O}`, and `Spec K → E` at `O` does not factor | the cover is needed; with it `π` is onto | none (the unit's own Check covers it) |
| lifting from affine schemes, and the retraction `B → K` | `T = K` at the zero section; `T = 0` | torsor class in `H¹(Spec T, M~) = 0` for a finite projective `M`; at `T = 0` the empty scheme lifts trivially | holds | none |
| relative dimension of the probe | `A` of relative dimension `g` in `ℙ^ι_K` | `Ã` is smooth of relative dimension `g + #ι − 1`; for `A = Spec K`, `ι` a point: `0 + 1 − 1 = 0` | consistent | none |
| geometric integrality of `B ⊗_K k` | `k` a field over `K` | the fibres of `Ã_k → A_k` are `𝔸^m_k(x)` (a torsor under a vector group over a field is trivial), hence connected; `Ã_k` is connected and smooth with a rational point over `0` | holds | none |
| SSF contract statement | `X = ℙ¹_A`, `L_j = O(1)`, `s_j = x_j` | over `[1:0]`, `λ_0·1 + λ_1·0 = 1` gives `λ_0 = 1` with `λ_1` free, a fibre `𝔸¹`; `m = 1 = #ι − 1` | matches the unit | contract rewritten from the unit |
| `IsTestRing` vs `TauCeti.IsTestRing` | `ℤ_p`; `ℚ̄`; `O_(ℂ_p)` at a prime `p` | `ℤ_p` is ours (complete, `p` regular) but not Tau Ceti's (`X² − p` has no root); `ℚ̄` is Tau Ceti's but not ours (`⋂ pⁿℚ̄ = ℚ̄ ≠ 0`); `O_(ℂ_p)` is both | the notions differ in both directions; the docstring is true | docstring clause |
| N01 sentence in §F1.19 | — | wording only: (i) and (iii) are the clauses proved; (ii) follows the list | true | sentence added |

## Beyond the filed text

- In the route of 1.1(a), how the hypothesis of the device is met (coordinates of `ℙ^ι_K` on `A`).
- The contract under SchemeAndStackFoundations restating the device as the CrystalsAndSyntomicWindows unit
  states it.
- The sentence distinguishing `IsTestRing` from `TauCeti.IsTestRing` (docstring and Conventions).

## Maintainer notes

- The citation of Jouanolou's device now depends on the CrystalsAndSyntomicWindows package's unit reaching
  SchemeAndStackFoundations. When that unit is on main with its final id, the port can sign the citation
  (`SchemeAndStackFoundations §<id>`) in 1.1(a), on the *Needs:* line of 1.1, in the Layer 1 Dependencies
  and in the contracts.
- Two adders of one id. AdicSpacesPartIV F1.19 is claimed both by this package (Čech comparison) and by
  AbelianDualityAndLiftingPartII (weak completeness relative to a subring). The second to merge renumbers
  its addition and its citations.
- The plan's prerequisite for 1.1a still names TransferToTheTorus, as the accepted design has it.
- No name that other roadmaps cite changed.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Owned elsewhere: "Jouanolou's device: Addition (4)(ii) in the Needs of TransferToTheTorus §2, at SchemeAndStackFoundations §4.1 (Part I §2(i) states what is used)" | Scope and ownership; contract "From TauCetiRoadmap.SchemeAndStackFoundations" | moved. The citation follows the text to where the board now places it: the section CrystalsAndSyntomicWindows adds at the end of SchemeAndStackFoundations Layer 4, the layer of §4.1. Part I §1.2(i) is still cited for what is used. |
| §1(a) route and §1 Needs: "TransferToTheTorus §2, Addition (4)(ii), at SchemeAndStackFoundations §4.1 (through Part I §2(i))" | 1.1(a) route, *Needs:* of 1.1, Layer 1 Dependencies | moved, as above; the statement of (a) is unchanged |
| §1 Needs: the addition at AdicSpacesPartIV §F1.8 | AdicSpacesPartIV §F1.19 | same statements; wording only (N01, N02) |
