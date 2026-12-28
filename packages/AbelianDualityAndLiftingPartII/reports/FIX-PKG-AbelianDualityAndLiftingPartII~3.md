# FIX-PKG-AbelianDualityAndLiftingPartII~3

This round repairs the package after REV-PKG-AbelianDualityAndLiftingPartII~2. That review has two findings,
F01 (P2) and F02 (P2). Its summary and its adversarial table call them "R01" and "R02". It also has two small
corrections, C01 and C02, and no format notes.

Files changed:
- `additions/addition-1-rigidity-jacobson.md`: one sentence (F02).
- `Suggested.lean`: one bullet of the module docstring (C02).

`README.md`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the other units are
unchanged.

## F01 (P2) — not actionable in this package: AbelianDualityAndLifting (Part I) is neither on content main nor in a content pull request, so the signed ids the finding asks for are UNRESOLVED blocking lines of the section check (9 of them); only the board's acceptance and porting of Part I's package makes them resolvable

**What the finding asks.** Sign the nine Part I citations on the *Needs:* lines of 1.1, 1.2, 2.3, 2.4 and 3.5
and in the three Dependencies paragraphs. Delete the Conventions bullet that describes the unsigned form.
Report that Part I is unavailable separately.

**State this round.**
- `roadmaps show AbelianDualityAndLifting` prints "no roadmap AbelianDualityAndLifting on main or in an open
  roadmap pull request".
- `roadmaps list` has no line for it, and the job's `open-pull-requests.md` does not name it.
- Content main (eff9ee24a) has no `TauCetiRoadmap/AbelianDualityAndLifting/`.
- Part I is still only the board package "[Package] AbelianDualityAndLifting: submission" (head 738bf9c86).

**The signed form, tested.** I made a scratch copy of this README with every
`AbelianDualityAndLifting <id>` written as `AbelianDualityAndLifting §<id>`; nothing else changed. I ran the
brief's section check on that copy:

```text
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:211: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:328: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:329: AbelianDualityAndLifting §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:441: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:561: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:561: AbelianDualityAndLifting §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:561: AbelianDualityAndLifting §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:670: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:671: AbelianDualityAndLifting §2.4: no roadmap has that name
sections: 9 finding(s) against eff9ee24a0a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Why signing is not a repair.** The brief calls each `UNRESOLVED:` line a defect of the README. The worker's
gate refuses a package that has them. The message "no roadmap has that name" says nothing about whether
§§1.1, 1.2 and 2.4 exist or state what is used. So the signed form validates nothing either: it only adds nine
blocking lines. The review agrees that the citations are right. It says the bare citations "still select
exactly the groups, lower bound and duality statements intended", and it read them at Part I's head (its
§§1.1, 1.2 and 2.4, lines 140, 305 and 472).

**What makes them validatable.** Only Part I's text in a content pull request or on main makes the check read
them. In either case it reads them in the present form too. The previous repair showed this in a clone with
Part I's package README added:
- the section check gave 9 Part I edges;
- a bogus `AbelianDualityAndLifting 2.97` gave `UNRESOLVED … not in the README`;
- this roadmap's own edges stayed at 11, so the bare ids are not read as this roadmap's own.

**The order level sees the dependency today.** I ran two controls with scratch order files only:

| order file | output |
|---|---|
| the board's main `merge-order/ORDER.txt` (Part I at 552, this roadmap at 553) | `depcheck: 178 roadmaps, 1064 edges, 0 problem(s)`: one edge more than the worker's order file, which lacks Part I (1063) |
| the same with this roadmap moved above Part I | `moved: AbelianDualityAndLiftingPartII moved in the merge order from #552 to #553, right after its last supplier AbelianDualityAndLifting` |

So the unsigned form does not hide Part I as a supplier: the dependency check finds it and orders this roadmap
after it.

**The Conventions bullet stays.** "Needs lines and Dependencies" describes the form the lines use, and the
description is true. Deleting it while the form stays would make the README harder to read and fix nothing.

**What only the board can do.** It must accept Part I's package and open its roadmap pull request (or port it).
The rule recorded under "For the maintainer" then applies: sign the nine ids and recheck with a bogus id. The
review says it requests no edit of Part I or of the merge order. With those excluded, no edit of this folder
gives citations that are both signed and resolvable. I list Part I's availability separately, as the finding
asks, under "For the maintainer" below.

## F02 (P2) — applied

Old → new, in `additions/addition-1-rigidity-jacobson.md`, the last sentence of the route of (2).

Old:
> Tau Ceti has the injectivity of restriction along a surjective base change (…); the reduction `Spec R/I → Spec R`
> is not surjective, which is why (1) passes through (J).

New:
> … along a surjective base change, for a source `A` over `S` with `Γ(V, O_S) → Γ(A_V, O_A)` bijective for every
> affine open `V ⊆ S` (…); the reduction has image `V(I)`, so it is surjective only when `I` lies in the
> nilradical of `R` (`Spec 𝔽_p → Spec ℤ_p` misses the generic point), which is why (1) passes through (J).

**Is the finding right?** Yes. For `R = k[ε]/(ε²)` and `I = (ε)`, both spectra are one point, so the reduction is
surjective. The old sentence was false there.

**Why not the review's wording.** The review offers "need not be surjective". That is true, but I stated the
exact condition instead, `V(I) = Spec R` if and only if `I ⊆ nil(R)`. It covers both examples and says when the
pinned theorem would apply.

**The clause I added.** The pinned theorem has a hypothesis, `hA`: `IsIso (A.toOver.hom.app V)` for every affine
open `V` (`TauCeti/AlgebraicGeometry/AbelianScheme/InfinitesimalRigidity.lean`, line 33). The old sentence did not
state it. The new clause states it in words, so that the sentence describes the theorem accurately.

**Other places with the same claim.** None. I searched `README.md`, `Suggested.lean` and every unit under
`additions/` for "surjective". Every other occurrence is a true statement about a different map:
- the structure morphism `X → Spec R` in the same unit;
- `RingHom.henselianRing_of_surjective`;
- `TauCeti.henselianRing_iff_forall_comp_surjective`.

The rigidity statement, its proof route, its *Needs:* line and the `.lean` declaration of the unit are unchanged.

## Small corrections

- **C01: no edit, as the correction itself says.**
  - On content main eff9ee24a the last units are still §A1.9, §1.34, §4.25, §5.13, §F1.18 and §RD.3.55. So the
    ids this package's units carry (§A1.10, §§1.35, 4.26, 4.27, 5.14, §F1.19, §RD.3.56) are the ones main takes
    now.
  - The other adders the overlap report lists are open content pull requests #7690, #7915, #8268, #8589, #6898
    and #8113. They are also board packages: Part I, DivisorClassesOnSurfacesOverFiniteFieldsPartII,
    ResolutionInPositiveCharacteristic, TwistedBundlesAndHermitianPencilsPartII, Part III and Part V, and
    DonaldsonThomasTheoryDictionary.
  - The second to merge renumbers its addition and its citations.
- **C02: applied.** The `Suggested.lean` module docstring bullet for README 3.9 said that the product `A × D` is
  the reduction of the model. It now states the theorem's actual conclusion: a projective `B` over `R` with
  `H¹(B, O_B)` free, and `A` a retract of `B_(R/pR)` through `i`, `r` with `r ∘ i = id_A`. This matches the
  theorem's own docstring and README 3.9. No signature changed.

## Adversarial pass

The changed statements are the corrected sentence of A1.10 and the docstring bullet. The values are computed
below.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| image of `Spec R/I → Spec R` is `V(I)`; surjective iff `I ⊆ nil(R)` | `R = k[ε]/(ε²)`, `I = (ε)` | `nil(R) = (ε) ⊇ I`; `V(I) = {(ε)} = Spec R`: surjective | agrees (the old sentence said "not surjective": false) | F02 |
| same | `R = ℤ_p`, `I = (p)` (Noetherian, `I = Jac(ℤ_p)`) | `nil(ℤ_p) = 0 ⊉ (p)`; `V(I) = {(p)}`, missing `(0)`: not surjective | agrees | F02 |
| same | `I = 0` | `0 ⊆ nil(R)`; image all of `Spec R` | agrees | none |
| same | `R = ℤ_(5) × ℤ_(5)`, `I = (5) × (5)` (in the Jacobson radical `(5) × (5)`) | `nil(R) = 0`; `V(I)` = the two closed points, missing the two generic points `(0) × ℤ_(5)` and `ℤ_(5) × (0)` | agrees; non-local Noetherian case | none |
| the clause on the Tau Ceti hypothesis | `A` an elliptic curve over a field `S = Spec K` | `Γ(S, O) = K → Γ(A, O_A) = K` bijective (proper, geometrically integral); the theorem applies along every surjective `T → S` | clause matches `hA` | F02 |
| same, failing case | the group `𝔾_a = Spec K[t]` over `Spec K` (not proper, so not an abelian scheme) | `K → K[t]` is not surjective, so `hA` fails | the clause excludes such sources. For an abelian scheme, `π_*O_A = O_S` holds, since `π` is proper and flat with geometrically integral fibres; so the clause records the theorem's hypothesis and does not narrow it on abelian schemes | none |
| C02 docstring vs signature | `R = ℤ_p`, `k = 𝔽_p`, `A = D = E` an elliptic curve with the Poincaré class | signature: `B` projective, `H¹(B, O_B) ≅ ℤ_p²` free, `i : E → B_k`, `r : B_k → E`, `r ∘ i = id`; old bullet also claimed `B_k ≅ E × E`, which the signature does not state; new bullet claims only the retract | agrees | C02 |
| C02, degenerate | `p = 1` | `k = 0`, `Spec k = ∅`; `A`, `D`, `B_k` empty; the hypothesis `HenselianRing R ⊤` forces `R = 0`; the retract is the identity of the empty scheme | both sides vacuous alike | none |
| F01 citation form (unchanged) | signed copy vs present README, same targets | signed: 9 UNRESOLVED ("no roadmap has that name"); present: 0; depcheck with Part I in the order: 1064 edges, and a `moved:` line naming Part I when misplaced | the bare form keeps the order edge; signing blocks | none |

## Checks

**Elaboration.** I ran `lake env lean packages/AbelianDualityAndLiftingPartII/Suggested.lean` from the content
checkout. Exit 0:

```text
packages/AbelianDualityAndLiftingPartII/Suggested.lean:107:8: warning: declaration uses `sorry`
packages/AbelianDualityAndLiftingPartII/Suggested.lean:121:8: warning: declaration uses `sorry`
packages/AbelianDualityAndLiftingPartII/Suggested.lean:141:8: warning: declaration uses `sorry`
```

The lines moved down by one because the docstring bullet grew by a line. No `TauCeti.*` object file was missing.

**Binder check.** I put `#check @name` for all seven declarations at the end of a scratch copy of the file and
elaborated it once. All seven elaborated types are identical to the worker's `signatures.md` (diff: 0 lines on
the elaborated side). No binder was lost, and nothing changed.

**Dependency check** (the brief's command, after the edits):

```text
depcheck: 178 roadmaps, 1063 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. With the board's main `merge-order/ORDER.txt` (Part I listed), the result is
`depcheck: 178 roadmaps, 1064 edges, 0 problem(s)`.

**Section check** (the brief's command, after the edits):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against eff9ee24a0a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Gate failures

None were listed for this round.

## For the maintainer

- **Part I's availability (the separate report F01 asks for).** AbelianDualityAndLifting is still only a board
  package (head 738bf9c86). It has no content pull request and is not on content main. The board's main
  `merge-order/ORDER.txt` lists it directly before this roadmap; the worker's copy of the order lags and lacks it.
  - Its §§1.1, 1.2 and 2.4 state what this roadmap uses. Both the review and the previous repair checked this.
  - When Part I reaches a content pull request or main, sign the nine ids on the *Needs:* lines and in the three
    Dependencies paragraphs: `AbelianDualityAndLifting §1.1`, `§§1.1 and 1.2`, `§§1.1, 1.2 and 2.4`,
    `§§1.1 and 2.4`.
  - Then rewrite the Conventions bullet "Needs lines and Dependencies" to drop the exception, and recheck with a
    bogus id.
  - If a later review raises the same request while Part I is still board-only, a human should decide it.
- **Two adders of AbelianSchemesAndArithmeticModuli §A1.10.** Part I's package and this one both add an §A1.10.
  Part I comes first in the order, so this unit is the likelier to become §A1.11 at its port. Its citations in
  2.4, the Layer 2 Dependencies, the scope and the supplier contract would follow.
- No name that other roadmaps cite changed, and no Lean name changed.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §5(e) (H2, models), through README 3.9 | `Suggested.lean` module docstring bullet for 3.9 | same; the docstring now describes the retract conclusion the filed (H2) and 3.9 state ("A itself is not asserted to lift") |
| Addition 1 (ASAM §A1.2, clause (7), last sentence: "Tau Ceti has the injectivity of (6) along a surjective base change") | `additions/addition-1-rigidity-jacobson.md`, end of the route of (2) | same; the filed sentence stays, with the Tau Ceti theorem's hypothesis spelled out. The corrected clause on surjectivity of the reduction is package text beyond the filed one (F02) |

No other filed section was touched.

## Beyond the filed text

- One clause in A1.10. It says that the reduction `Spec R/I → Spec R` is surjective exactly when `I` lies in the
  nilradical, with the example `Spec 𝔽_p → Spec ℤ_p`. It also states the hypothesis of the pinned Tau Ceti
  theorem it mentions.
- Nothing else.

## Doubts about the filed text

None new.
