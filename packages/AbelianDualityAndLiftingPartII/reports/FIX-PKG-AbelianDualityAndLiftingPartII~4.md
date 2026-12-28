# FIX-PKG-AbelianDualityAndLiftingPartII~4

This round repairs the package after REV-PKG-AbelianDualityAndLiftingPartII~3. That review has one finding,
F01 (P2), re-raised from the previous round, and one small correction, C01. It has no format notes. The worker's
package gate also listed two failures, on the ids of two supplier units.

Files changed:
- `README.md`: one Conventions bullet and the Part I citations of eight paragraphs (F01); the ids of the two
  SchemeAndStackFoundations units wherever the README cites them (gate).
- `additions/addition-2-embedded-deformations.md`, `additions/addition-3-hilbert-smoothness.md`: the unit
  ids, and the citations between the units (gate).
- `additions/addition-1-rigidity-jacobson.md`: its citations of those two units (gate).
- `additions.json`: the two ids (gate).

`Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and the other units are unchanged.

## F01 (P2) — applied

Part I now has a roadmap pull request (#9810), so signed ids resolve. The nine Part I ids on the *Needs:* lines of
1.1, 1.2, 2.3, 2.4 and 3.5, and in three Dependencies paragraphs, are signed: `AbelianDualityAndLifting §1.1`,
`§§1.1 and 1.2`, `§§1.1, 1.2 and 2.4`, `§§1.1 and 2.4`. The Conventions bullet loses its exception.

## Evidence for F01

**What changed since the last round.** Last round, AbelianDualityAndLifting (Part I) was only a board package.
Every signed id then gave a blocking `UNRESOLVED … no roadmap has that name` line, and the finding was marked not
actionable. Since then, Part I has an open roadmap pull request that adds its folder: #9810, a draft at head
`f3fbafb`. `roadmaps list` lists it as `AbelianDualityAndLifting (new)`. The section check now reads Part I's
citations at that head, so the edit the review asks for can be made. A human decision is not needed.

**Part I's sections at that head.** I read `roadmaps show AbelianDualityAndLifting --pr 9810`.

| Part I id | heading at head `f3fbafb` | what this roadmap uses, found there |
|---|---|---|
| Conventions | "Instance arguments" | (Rig): `Γ(S, O_S) → Γ(A, O_A)` bijective for every abelian scheme over a locally Noetherian `S` |
| §1.1 | "Groups over a base, pairings, rows, adjoint pairs and tangent modules" | (a3) projective abelian schemes = the formal library's; (b) pairings, biadditivity, duality by `P`, dual pairs; (c) rows; (d) same row, faithful; (f) duality is faithful, `rdim = dim G` over a field |
| §1.2 | "`h¹(A, O_A)` and the dimension" | (b) the lower bound `rdim_x(A) ≤ h¹(A, O_A)`; `h¹ = dim A` |
| §2.4 | "The dual" | the sixteen statements, among them (existence), (pair), (swap) and (polar) |

These are the ids and contents that the review read in the board package at `738bf9c86`. Part I names this roadmap
only in its Summary and under its Downstream consumers, never on a *Needs:* line, so there is no cycle.

**The Conventions bullet.** Old: "They cite the sections of the other roadmaps by number after a section sign,
except those of AbelianDualityAndLifting, …, which they cite by the roadmap's name before each number, with no
sign." New: "They cite the sections of the other roadmaps, AbelianDualityAndLifting included, by the roadmap's name
and the section's number after a section sign." The bullet is kept, since it still describes the form the lines use.

**Old → new, every place.**
- 1.1, *Needs:*: `AbelianDualityAndLifting 1.1` → `AbelianDualityAndLifting §1.1`.
- 1.2, *Needs:*: `AbelianDualityAndLifting 1.1; AbelianDualityAndLifting 1.2` → `AbelianDualityAndLifting §§1.1 and 1.2`.
- 2.3, *Needs:*: `… 1.1` → `AbelianDualityAndLifting §1.1`.
- 2.4, *Needs:*: three bare ids → `AbelianDualityAndLifting §§1.1, 1.2 and 2.4`.
- 3.5, *Needs:*: two bare ids → `AbelianDualityAndLifting §§1.1 and 2.4`.
- Layer 1 Dependencies: `§1.1` for 1.1, and `§§1.1 and 1.2` for 1.2.
- Layer 2 Dependencies: `§1.1 (Cartesian arrows)` for 2.3, and `§§1.1, 1.2 and 2.4` for 2.4.
- Layer 3 Dependencies: `§§1.1 and 2.4` for 3.5.

A search for `AbelianDualityAndLifting [0-9]` in `README.md`, `Suggested.lean` and the units now finds nothing.
The prose citations already had a sign and are unchanged.

**The check validates them.** These are the brief's section check, run on the edited README and on a probe
copy. The probe changes the two `AbelianDualityAndLifting §1.1.` *Needs:* citations (1.1 and 2.3) to `§9.99`.

| copy | output |
|---|---|
| edited README | `0 finding(s)`; Part I "read against the head of the open pull request … (#9810 at f3fbafb)" |
| probe with `§9.99` | `UNRESOLVED: …:210: AbelianDualityAndLifting §9.99: not in the README` and the same at line 440, so `2 finding(s)` |

So a wrong Part I id is now reported. The review's concern is met.

## Small corrections

C01 is not disputed and asks for no edit now: "the second to merge renumbers its addition and its citations".
The gate made this package renumber two of the ids C01 names anyway (below). The others, §A1.10, §1.35, §5.14,
§F1.19 and §RD.3.56, are still the next free ids on main, both at the checked-out main `b48419d` and at the newer
main `12753bc` that `roadmaps show` reads. The new collisions are listed under "For the maintainer".

## Gate failures

Both failures came from one change on main: SchemeAndStackFoundations gained §4.26 ("Ideal sheaves monomial along
a strict normal crossings support") at the end of Layer 4. So this package's two units move up by one.

- **addition-2-embedded-deformations: 4.26 → 4.27.** The unit heading now reads `### 4.27 Embedded deformations
  of regularly immersed subschemes`, and its `additions.json` id is `4.27`. Every citation of it now says
  `SchemeAndStackFoundations §4.27`:
  - README 2.3(c) and 2.4(a) (three places), the 2.4 Status, the Layer 2 Dependencies;
  - Scope, the SchemeAndStackFoundations contract, References;
  - addition 1 (§4.27(c), and its *Needs:*);
  - addition 3 ((a), and its *Needs:* `§4.27`).
- **addition-3-hilbert-smoothness: 4.27 → 4.28.** The heading now reads `### 4.28 Smoothness of Hilbert schemes at
  a point and lifting over henselian pairs`, and its `additions.json` id is `4.28`. Every citation of it now says
  `SchemeAndStackFoundations §4.28`:
  - README 2.3(c) (three places), the 2.3 and 2.4 Status, the Layer 2 Dependencies;
  - Scope, the contract, References;
  - addition 1 (§4.28(b), and its *Needs:*).

The swap went through a placeholder, so no 4.26 was turned into a 4.28. After it, the package has no `4.26` at all.
Every `4.27` and `4.28` names the intended unit:
- §4.27(a) is the obstruction;
- §4.27(b) is the comparison with §4.6;
- §4.27(c) is naturality;
- §4.28(a) is pointwise smoothness, and §4.28(b) is henselian lifting.

Main's "4.28" occurs only in de Jong locators ("de Jong 1996, … 4.28, p. 76"; "de Jong, §§4.22–4.28"). Those are
no reason to skip an id, and the gate itself names 4.28.

**Check.** I ran the worker's `additions.package_problems` with its own Python, against the content checkout and
the accepted plan:

| package | result |
|---|---|
| before this round (scratch copy) | the two problems the brief lists, word for word |
| after this round | `0 problems` |

The *Needs:* lines of 2.3 and 2.4 name these units by layer and title, so they did not change.

## Adversarial pass

This round changes no statement, hypothesis or Lean signature. It changes citation forms and supplier ids. So each
row checks that a changed citation still points at a text that states what the citing step uses, with the values
computed.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.4(c1) through Part I §§1.1 (f), 2.4 (pair), (swap) at head `f3fbafb` | `E` elliptic, `D = E`, `P` the Poincaré class transported along the positive self-duality | Mumford map of `P` on `E × E` is `[[0,1],[1,0]]`, determinant `−1`, kernel `0`, so `K(P)[p] = 0` for every `p`; the restriction of `P` to `E × 0` is trivial, so `P` is not ample | agrees with 2.4(c1) and its Check | none |
| 2.4(c2) through Part I §2.4 (existence), (polar) | `L = H = O(0)` on `E`, `p = 2` | `φ_(L+2H) = [3]`, `K = E[3]`, `E[3][2] = E[gcd(3,2)] = 0`; with `L + H = O(2·0)`: `K = E[2]`, `E[2][2] = E[2] ≠ 0` | agrees with the Check of 2.4 | none |
| 2.4(d2) through Part I §§1.1 (f), 1.2 | `E ⊆ ℙ²` by `|3·0|`, char `k = 2` | `dim Lie E = 1`, `h¹(E, O) = 1` (Part I §1.2 Check), `K(L) = E[3]` has `E[3][2] = 0`; `β` is injective between two lines, hence bijective | agrees | none |
| Part I §1.2 (b), the lower bound, as the Conventions describe it | `A = 𝔾_a` (not proper), `A = E` | `𝔾_a`: `h¹ = 0 < 1 = rdim`, so the bound needs properness and Part I states it for abelian varieties; `E`: `1 ≤ 1` | the Conventions' wording ("every abelian variety over a field") matches | none |
| 2.3(c) → SSF §4.28(a), (b) (was §4.27) | origin `Z` in `Y = 𝔸¹_k`, `B = k[ε]/(ε²) → A = k` | `N = k`, `H¹(Z, N) = 0`; lifts `(x − aε)`, `a ∈ k`, form a torsor under `H⁰(N) ⊗ J = k`; the condition of §4.28(a) holds, and (b) gives a flat lift | the renumbered ids point at the pointwise criterion and the henselian lifting | ids |
| 2.4(a), steps (2) and (3) → SSF §4.27(c), (b), (a) (was §4.26) | `Z` an elliptic curve in `ℙ²`, `T_Z = O_Z` | step (2) needs naturality, which is §4.27(c). Step (3) needs `∂(ob) = o`, which is §4.27(b), and `ob = 0 ⇒ lift`, which is §4.27(a). Main's §4.26 is about monomial ideals and states neither | each id names the clause used | ids |
| addition 3 (a) → §4.27(a) | regular immersion with `H¹(Z, N) = 0` | `ob(U) ∈ H¹(Z, N) ⊗ J = 0`, so every embedded deformation lifts, which is the lifting condition of (a) | agrees | ids |
| addition 1, route of (2)(b) → §4.27(c), §4.28(b) | graph `Γ′ ⊆ X³` of the law on `X_k × X_k`, `X_k` elliptic | `H¹(X_k × X_k, O) = k²` restricts injectively to the two axes, where `ob` vanishes, so `ob(Γ′) = 0` (naturality, §4.27(c)); the henselian step is §4.28(b) | agrees | ids |
| supplier numbering | SSF Layer 4 on main `b48419d` and `12753bc` | last unit §4.26; the next ids are 4.27 and 4.28; `package_problems`: 2 problems before, 0 after | agrees with the gate | ids |

## Supplier citations

These are the citations of the sections whose *Needs:* lines changed (1.1, 1.2, 2.3, 2.4, 3.5), and of the two
supplier units whose citations changed (§A1.10, and §RD.3.56 as the worker's tables list it). The heads read are
the ones the section check reads: Part I at #9810 `f3fbafb`, DivisorClassesOnSurfacesOverFiniteFieldsPartII at
#8589 `b7db0ce`, DivisorClassesOnSurfacesOverFiniteFields at #8015 `a9f7fc6`, and main `b48419d` for the rest.
Between the main the previous review read (`0be5673`) and `b48419d`, none of the supplier sections cited here
changed. In AbelianSchemesAndArithmeticModuli, the changes are §A4.1's *Needs:* paragraph (not cited), the Layer A4
Dependencies (a sentence on §A4.1), Scope and its EtaleCohomologyFoundations contract. SchemeAndStackFoundations only gained
appended units (§0.32, §4.26 and others).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AbelianDualityAndLifting §1.1 | yes, #9810 `f3fbafb` | yes | (a) groups over `Spec k`, `Spec l`; Cartesian arrows |
| 1.1 | AdicSpacesPartIV §F1.5 | yes, main | yes | weak completion over a complete DVR, presentation |
| 1.1 | AdicSpacesPartIV Layer F1 (§F1.19) | addition 5 | yes | relative weak completeness, clauses (a)–(c) |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, #8589 | yes | points, `Pic`, `H¹(O)` |
| 1.2 | AbelianDualityAndLifting §§1.1 and 1.2 | yes, #9810 | yes | groups and pairings; lower bound, `h¹ = dim` |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.3, A2.1, A4.2 and A4.4 | yes, main | yes | functions, `ω_A`, dual, `E(A)`, `R^iπ_*O_A` |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, #8589 | yes | `Pic`, `H¹(O)` on native carriers |
| 1.2 | JacobianChallenge §C.2 | yes, main | yes | perfect complex, base change |
| 1.2 | SchemeAndStackFoundations §§1.15, 2.3, 2.6, 2.9 and 2.10 | yes, main | yes | torsors, `H¹` as torsor classes, affine vanishing, topology comparison |
| 1.2 | SchemeAndStackFoundations Layer 1 (§1.35) | addition 7 | yes | torsors under smooth groups are smooth |
| 2.3 | AbelianDualityAndLifting §1.1 | yes, #9810 | yes | Cartesian arrows |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes, #8015 | yes | projective morphisms |
| 2.3 | SchemeAndStackFoundations §§0.14, 1.31, 4.2 and 4.14 | yes, main | yes | henselian pairs, stack lifting, Artinian category, Hilbert schemes |
| 2.3 | SchemeAndStackFoundations Layer 4 (§§4.27 and 4.28) | additions 2, 3 | yes | obstruction; pointwise smoothness, henselian lifting |
| 2.4 | AbelianDualityAndLifting §§1.1, 1.2 and 2.4 | yes, #9810 | yes | §1.1 (b), (f); §1.2; §2.4 (existence), (pair), (swap), (polar) |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.3, A3.6 and A4.4 | yes, main | yes | Mumford additivity, `K(L)`, exterior cohomology |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A1 (§A1.10) | addition 1 | yes | Jacobson rigidity, lifting of group laws |
| 2.4 | SchemeAndStackFoundations Layers 4 and 5 (§§4.27, 4.28 and 5.14) | additions 2–4 | yes | obstruction, naturality, lifting; Euler sequence |
| 3.5 | AbelianDualityAndLifting §§1.1 and 2.4 | yes, #9810 | yes | dual pairs (§1.1 (b)); (existence), (pair) |
| 3.5 | AdicSpacesPartIV Layer F1 (§F1.19) | addition 5 | yes | Noetherian, domain, free flat clauses |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main | yes | relative very ampleness of fixed twists |
| 3.5 | JacobianChallenge §C.2 | yes, main | yes | acyclicity after base change |
| 3.5 | PadicDifferentialEquationsAndRigidCohomology Layer RD.3 (§RD.3.56) | addition 6 | yes | henselian along `pA` |
| 3.5 | SchemeAndStackFoundations §§0.14 and 2.6 | yes, main | yes | permanence; Serre vanishing |
| A1.10 | SchemeAndStackFoundations §§3.8, 4.1, 4.27 and 4.28 | main (3.8, 4.1); additions 2, 3 | yes | invariant differentials, lifts, naturality, henselian lifting |
| A1.10 | JacobianChallenge §C.2 | yes, main | yes | semicontinuity of `h⁰` |
| A1.10 | EllipticSurfacesAndUniruledness §0.4 | yes, main | yes | coherent Künneth |
| RD.3.56 | AdicSpacesPartIV §F1.19 | addition 5 | yes | linear growth, sums, Jacobson membership |
| RD.3.56 | SchemeAndStackFoundations §0.14 | yes, main | yes | root criterion, smooth lifting |

## Checks

**Elaboration.** I ran `lake env lean packages/AbelianDualityAndLiftingPartII/Suggested.lean` from the content
checkout. Exit 0. The output has three warnings, all `sorry`:

```text
packages/AbelianDualityAndLiftingPartII/Suggested.lean:107:8: warning: declaration uses `sorry`
packages/AbelianDualityAndLiftingPartII/Suggested.lean:121:8: warning: declaration uses `sorry`
packages/AbelianDualityAndLiftingPartII/Suggested.lean:141:8: warning: declaration uses `sorry`
```

No `TauCeti.*` object file was missing. The file is unchanged this round.

**Binder check.** I put `#check @…` for all seven declarations at the end of a scratch copy and elaborated it
once. All seven elaborated types are identical to the worker's `signatures.md`, and nothing changed.

**Dependency check** (the brief's command, on the edited README):

```text
depcheck: 168 roadmaps, 1155 edges, 0 problem(s)
```

The same command on the pre-round README gives the same line. A first run on the edited README printed
`167 roadmaps, 1140 edges, 0 problem(s)`; that was drift in the shared board state, and a rerun gave the line
above. With board main's `merge-order/ORDER.txt` (Part I at 552, this roadmap at 553), the result is also
`168 roadmaps, 1155 edges, 0 problem(s)`. No run printed an UPWARD or CYCLE line.

**Section check** (the brief's command, on the edited README):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); AbelianDualityAndLifting (#9810 at f3fbafb); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against b48419d20088 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations.** `roadmaps resolve` lists only the two lines the worker found, `SchemeAndStackFoundations §1.35` and
`PadicDifferentialEquationsAndRigidCohomology §RD.3.56`. Both are this package's own units, so they cannot be
found on main or at any open head. It lists no Lean name.

## For the maintainer

- **Part I's availability.** AbelianDualityAndLifting is in roadmap pull request #9810 (a draft, head `f3fbafb`).
  Its §§1.1, 1.2 and 2.4 and its instance-argument paragraph state what this roadmap uses. This roadmap's signed
  citations are read at that head and validated there. #9810 must merge before this roadmap's port, or with it.
  - Board main's ORDER lists Part I directly before this roadmap. The worker's branch copy of the order lacks it.
  - The dependency check gives 0 problems with either copy.
- **Ids shared with other additions** (the second to merge renumbers its addition and its citations):
  - AbelianSchemesAndArithmeticModuli §A1.10 is also added by #9810, Part I's own §A1.10 (an isomorphism-locus
    statement). If #9810 merges first, this unit becomes §A1.11 at the port. Its citations then follow: the 2.4
    route and Status, the Layer 2 Dependencies, Scope and the contract.
  - SchemeAndStackFoundations §4.27 is also added by #7915 and #9840, and by four board packages
    (DivisorClassesOnSurfacesOverFiniteFieldsPartII, ResolutionInPositiveCharacteristic,
    TwistedBundlesAndHermitianPencilsPartII and TwistedBundlesAndHermitianPencilsPartV).
  - SchemeAndStackFoundations §4.28 is also added by the TwistedBundlesAndHermitianPencilsPartII package.
  - SchemeAndStackFoundations §5.14 is also added by #6898 and #8113, and by the DonaldsonThomasTheoryDictionary
    and TwistedBundlesAndHermitianPencilsPartIII packages.
  - SchemeAndStackFoundations §1.35 is also added by the DonaldsonThomasTheoryDictionary package.
  - AdicSpacesPartIV §F1.19 is also added by #9802.
- **Names that changed.** The two SchemeAndStackFoundations units this package adds now carry the ids 4.27 and
  4.28. No other roadmap or package cites them: every other `SchemeAndStackFoundations §4.26` or `§4.27` in the
  board packages cites that package's own addition. No Lean name changed, and no section id of this roadmap
  changed.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §§1–5, their *Needs:* citations of Part I ("Part I §1", "Part I §§1, 2", "Part I §§1, 2, 4") | *Needs:* lines of 1.1, 1.2, 2.3, 2.4, 3.5 and the three Dependencies paragraphs | reworded: as before, the citations follow Part I's text to its numbering (§§1.1, 1.2, 2.4). They now carry a section sign, as the filed citations do |
| Addition 2 (filed as a paragraph of SSF §4.6, on embedded deformations) | SchemeAndStackFoundations §4.27, a new section at the end of Layer 4 | moved, as in earlier rounds; the id changes from 4.26 to 4.27 because main gained a §4.26 |
| Addition 3 (filed as a paragraph of SSF §4.14) | SchemeAndStackFoundations §4.28, a new section at the end of Layer 4 | moved, as in earlier rounds; the id changes from 4.27 to 4.28 for the same reason |

No other filed section was touched.

## Beyond the filed text

Nothing new. The Conventions bullet on the citation form was reworded, and it states no mathematics.

## Doubts about the filed text

None new.
