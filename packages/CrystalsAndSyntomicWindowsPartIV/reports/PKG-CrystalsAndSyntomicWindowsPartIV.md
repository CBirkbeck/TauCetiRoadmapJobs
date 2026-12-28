# PKG-CrystalsAndSyntomicWindowsPartIV

Package of the accepted design of `CrystalsAndSyntomicWindowsPartIV` (design accepted by
REV-DESIGN-CrystalsAndSyntomicWindowsPartIV~3, 0 findings, two small corrections and five format
notes, all applied below). Content main at eb0509922; pins of `lake-manifest.json` (Mathlib 9a422c5,
Tau Ceti f98bd9c).

Files written: `packages/CrystalsAndSyntomicWindowsPartIV/README.md`, `Suggested.lean`,
`metadata.toml` (`topic = "math.AG"`, `core = true`, as the family's other parts),
`additions.json` (`{"additions": []}`), `sources.toml` (one field changed, below) and this report.
`design/plan.json` is unchanged: its `gaps` list is empty, so there is no entry to realise or
remove, and the package writes no supplier addition.

**This run.** The earlier attempt was refused four times with `section-needs=27`, every line
`UNRESOLVED … no roadmap has that name` for a signed id of CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartII, CrystalsAndSyntomicWindowsPartIII or AbelianDualityAndLiftingPartII
on a *Needs:* line. It changed nothing and argued in its report. None of the four is on content main
or in a roadmap pull request (`roadmaps list`), so signed ids of theirs on a *Needs:* line cannot pass
the check. This run puts those citations back in the form of the accepted design (change 2 below):
each *Needs:* line names the family roadmaps it uses and points to the layer's Dependencies, which
list the ids, signed, section by section. Result: section check 0 findings (from 27), dependency
check unchanged (`179 roadmaps, 1071 edges, 0 problem(s)`), `depgraph.supplier_edges` the same five
suppliers with the same number of citing lines, full gate on a scratch clone OK. Nothing else in the
README changed; `Suggested.lean`, `metadata.toml`, `sources.toml` and `additions.json` are unchanged.

## Headline theorems

| headline | README | Lean |
|---|---|---|
| The lifted case: for a prime `p` and a group with a universal vector extension with coordinates that stays universal at every map into a test ring, the quotient `H_Λ` of `E(s) × M(T)` by the vector points and the weak logarithms of the points trivial modulo `p` is an initial shell | 2.2(d) | not statable: no groups given by points over a base with universal vector extensions with coordinates, no homomorphisms of fibres modulo `p`, no weak logarithm, no shells or initiality clause at the pins |
| Models: given the class of weak universality, the base of every model has an initial shell | 2.3(c) | not statable: the same carriers, plus the class of weak universality and models |
| The crystal: `VΦ = ΦV = p`, the unique `P` with `ΦP = D`, `P` invertible, `V = PE`, `P` the matrix of a display over the `p`-frame of `σ`, and `∇(d q) = θ(q) − V(σ∘θ(q))` under `δσ = pσδ` | 3.4(b)–(d) | not statable: the matrices exist only through an initial shell; Tau Ceti has `TauCeti.DisplayFrame.ofFrobeniusLift` and normal pairs but no display or window over a frame |
| Crystal theories: given weak universality there is a crystal theory | 3.4(g), (h) | not statable: packages, comparisons and the class rest on the carriers above |

`Suggested.lean` states nothing. Its module docstring names the four headlines with what each lacks,
and says that the lifting lemmas of 1.1(f) are statable but are lemmas on arbitrary matrices, not
headlines; the accepted design decided this (REV-DESIGN~2 C02, applied in FIX-DESIGN~3). The file has
`module`, two Mathlib imports (`Mathlib.LinearAlgebra.Matrix.NonsingularInverse`,
`Mathlib.RingTheory.Jacobson.Ideal`, the modules of the matrix and Jacobson-radical facts the README
uses), the docstring and an empty namespace, so the gate's `no-imports` check passes.

**Signature check.** `Suggested.lean` declares nothing, so there was no `#check @name` comparison to
make and no binder could be lost. Instead I elaborated a scratch file with `#check @` for every Mathlib
name the README cites (`RingHom.map_det`, `Ring.mem_jacobson_iff`, `Ideal.isUnit_of_sub_one_mem_jacobson`,
`RingHom.isLocalHom_iff_ker_le_jacobson`, `Matrix.isUnit_iff_isUnit_det`,
`Matrix.mulVec_surjective_iff_isUnit`, `DualNumber`, `Derivation`): all exist at the pin with the
statements the contracts give. The Tau Ceti names (`TauCeti.DeltaRing.IsFrobeniusLift`,
`TauCeti.DisplayFrame.ofFrobeniusLift`, `isPFrame_ofFrobeniusLift`, `Hom.ofFrobeniusLift`,
`TauCeti.NormalPair`, `Submodule.NormalDecomposition`) were checked in the source at the pin
(RingTheory/DeltaRing/Basic.lean line 148; RingTheory/DisplayFrame/FrobeniusLift.lean lines 85, 132,
148; RingTheory/DisplayFrame/NormalPair.lean lines 97, 420). Their object files are not built in this
checkout, and the Lean file does not import them. The frame needs `IsRegular (p : S)` and
`(p : S) ∈ Ring.jacobson S`, which 3.4(d) supplies, and no display structure exists under
RingTheory/DisplayFrame.

## Elaboration

`lake env lean packages/CrystalsAndSyntomicWindowsPartIV/Suggested.lean`, run from the content
checkout, re-run this run on the unchanged file: exit 0, **0 `sorry` warnings**, no other message.
No docstring line begins with a declaration keyword.

## What the README could not support

Nothing of the design is dropped. The display of 3.4(d) and the morphisms of displays of 3.7 are
stated in prose, in matrix form, because Tau Ceti has frames and normal pairs but no display
structure. The identification with the divided-power crystal (AbelianSchemesAndArithmeticModuli
§§A4.6, A4.7, A4.CR.7.2) is a list of what a comparison would need (3.4(i)), as filed; nothing states
it.

## Notions moved down from later roadmaps

None. No section cites a roadmap later in the merge order. The later parts appear only under
Downstream consumers and in Scope.

## Duplication sweep

I searched by object: `roadmaps grep -i --fixed --readme-only` for "initial shell", "crystal theor",
"universal vector extension", "display matrix" and "weakly complete" on main and at the open heads,
and grepped the pinned Tau Ceti and Mathlib for universal vector extensions, displays over frames,
matrix lifting along the Jacobson radical, and weak completion.

- "initial shell": two hits, both OperatorAlgebraDynamics, an unrelated use (a shell of a volume
  bound). "crystal theor": hits are crystal bases (FockSpacesAndUglovCanonicalBases) and crystalline
  comparison theory (CohomologyComparisons); neither has the object. "display matrix": no match.
- Universal vector extensions are owned by AbelianDualityAndLiftingPartII §1.2(c) (cited), with the
  scheme form in AbelianSchemesAndArithmeticModuli §A4.2 (comparison only). Tau Ceti has no universal
  vector extension. Its weak completion (`TauCeti.Dagger.weakCompletion`) is the family's through
  AbelianDualityAndLiftingPartII §1.1(a) and CrystalsAndSyntomicWindows §1.1(c).
- Frames, `p`-frames, strict maps, normal pairs and display laws: cited from
  FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.11 and from Tau Ceti, as in the
  design.
- 1.1(f): Mathlib has the pieces (`RingHom.map_det`, `Ideal.isUnit_of_sub_one_mem_jacobson`,
  `Matrix.isUnit_iff_isUnit_det`, `RingHom.isLocalHom_iff_ker_le_jacobson`) but neither statement:
  `Mathlib/LinearAlgebra/Matrix/Ideal.lean` has only the Jacobson radical of a matrix ring, and no
  lifting of idempotent factorisations along a surjection. Both stay as filed targets, with the
  Mathlib steps cited in the route.

**Removals: none.** Ownership: shells, responses, initial shells, `Q`, packages and crystal theories
have no other owner on main, in the open roadmap pull requests or on the board. The family's
designs and packages cite this part for them (FunctionFieldLeadingTermsPartIII's filed text cites
this part's §4(g), (h); FunctionFieldLeadingTermsPartIV's cites `Crystal.Theory`).

## Changes from the design

The mathematics is the design's. Changes:

1. **Review notes applied** (REV-DESIGN~3):
   - C01: the first Check of 3.4(b) now says that the block shapes give `VΦ ≡ 0` and that `ΦV ≡ 0` is
     the further relation `b·Tan V + M·a ≡ 0`. It adds the reviewer's instance (`n = 1`,
     `Tan V = b = 1`, `a = M = 0`, `ΦV ≡ [[0, 0], [1, 0]]`), and cites `L_Fr` to
     CrystalsAndSyntomicWindows §2.3(e), where the linear part is defined.
   - C02: the first Example of Layer 3 is now "a display on `(M(ℤ_p), D·M(ℤ_p))` with `F = V`,
     `F₁(Dx) = Px` and normal representation `P`", with the reviewer's `p = 3` computation showing
     that `P` is not `F₁`.
   - N01: in the Check "the swapped formula fails", the sign-of-`G′` Check and the third Example of
     Layer 3, the test ring is `GW` and `T` is said to be its coordinate.
   - N02: the Needs line of 3.7 reads `1.1, 3.4; …`, and the Dependencies follow.
   - N03: the crystal bullet of the Summary defines `θ`, `∇ = δ + G` and `d` before the identity.
   - N04, applied differently: the reviewer's `p = 2` witness is not written. It needs the `2`-torsion
     point of the formal group of an ordinary elliptic curve over `ℤ_2` to lift to a `2`-torsion
     point of the universal vector extension that is trivial modulo `2`. Lifting the point gives
     `2x = i(u)` with `u ∈ 2ℤ_2`, and a vector correction changes `u` only by `4ℤ_2`, so the lift
     exists only when the extension class allows it. I could not verify this, and the reviewer
     marked the witness as recalled. Instead the Check states the kernel inclusion as a fact. A new
     Check gives a plausible wrong model that fails: with the vector points alone in `Rel(s)` (the
     pushout), (S5) fails at `ℤ_p` for `n ≥ 1`.
   - N05: 1.5(a) says that `u_(c∘s)` (not `u_s`) carries `jet(v)` to `jet′(U_s v)`.
2. **Family suppliers on the Needs lines: the design's pointer form.** The four family suppliers
   (CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII, CrystalsAndSyntomicWindowsPartIII,
   AbelianDualityAndLiftingPartII) are board texts with no roadmap pull request. On the six *Needs:*
   lines that use them (1.1, 2.2, 2.3, 3.4, 3.6, 3.7), the clause names the roadmaps the section uses
   and ends "that the Dependencies of this layer list for this section" (3.6: "and, for the Checks
   only, the section of CrystalsAndSyntomicWindows that …"). Each layer's `### Dependencies` lists the
   ids, signed, section by section and clause by clause. Those lists are the design's, and every id
   the earlier run had moved onto a Needs line is in them. The Conventions bullet "The family's
   suppliers" now ends with a sentence saying so. The design's N01 had settled this form at the
   design stage. The earlier run's signed form gave 27 UNRESOLVED lines at every run. The signed ids
   go back on the Needs lines once these roadmaps are roadmap pull requests, at the latest at the
   port.

   For comparison, AbelianDualityAndLiftingPartII's repair round (head b14b5e8) cites its own board-only
   supplier in the bare form (`AbelianDualityAndLifting 1.1` on Needs lines). That repair reports that
   the content repository's stated graph has section-level edges for the bare form once the supplier
   is present, and none for the pointer form. This roadmap keeps the pointer form, as the family's
   other packages do (CrystalsAndSyntomicWindows, Parts II and VI): the brief asks for a sign before
   every id on a Needs line, and the bare form has none.
3. **Derivations made visible.** In 1.1(f), "`1 − pa` is a unit" now carries its two-line proof from
   the definition of AbelianDualityAndLiftingPartII §1.1(a): `(aⁿ)` has linear growth, its sum `b`
   satisfies `(1 − pa)b ≡ 1` modulo every `pⁿ`, and `⋂ pⁿT = 0`. That package's §1.1(a) defines weak
   completeness and does not state the unit fact itself. The route also cites
   `Ideal.isUnit_of_sub_one_mem_jacobson`, the exact Mathlib step.
4. **Check-only needs.** 3.6's last Check uses the rank-zero model of 2.3(c), and its Checks use `GW`
   of CrystalsAndSyntomicWindows §1.1(c). The Needs line now ends
   `2.3 (for the last Check only); CrystalsAndSyntomicWindows §1.1(c) (for the Checks only)`, with a
   matching Dependencies sentence. There is no cycle: 2.3 is earlier, and 3.4 already needs it. The
   forward id "(2.2(a))" in a Check of 1.1(a) became "the base of a lifting has this form".
5. **3.7(b)** now cites Lau14, Section 2.1 (arXiv numbering; printed p. 11), for base change of
   windows along a strict frame homomorphism, which applies `φ` to the matrix of the normal
   representation (Lau14 lines 538–541). `sources.toml` already lists Lau14 for 3.7.
6. **Timeless wording.** "the planned FunctionFieldLeadingTermsPartIII" became
   "FunctionFieldLeadingTermsPartIII"; "plans to use" became "uses"; Scope says the later parts
   "state" what is not in this part; "nothing was built for it" became "this roadmap reads that
   development as text"; the convention on family ids no longer speaks of needs lines without ids.
7. **Contracts.** AbelianDualityAndLiftingPartII §1.1(a) is described as it is (separatedness and sums
   of sequences of linear growth), with the unit fact as this roadmap's use. Mathlib
   `Ideal.isUnit_of_sub_one_mem_jacobson` was added.
8. **`sources.toml`:** OAI26lib's `cited_for` is now `["1.1", "2.2", "2.3", "3.4"]`: 1.5 and 3.6
   cite no OAI26lib locator, since their routes are written here. Nothing else changed;
   `gates.manifest_text_problems` returns `[]`.

## Adversarial pass (statements written or changed)

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 1.1(f): `1 − pa` a unit in a weakly complete ring | `ℤ_3`, `a = 1`; `ℤ` at `p = 3`; `p = 0` | `b = Σ 3ᵏ = −1/2`, `(1 − 3)(−1/2) = 1`; in `ℤ` the sum `−1/2` does not exist and `−2` is no unit; `p = 0`: `1 − 0 = 1` | holds where stated | derivation added |
| 1.1(f)(i) via `Ideal.isUnit_of_sub_one_mem_jacobson` | `ℤ → 𝔽_p`, `A = (1 + p)`; `ℤ_p` | `det A − 1 = p ∉ Jac(ℤ) = 0`, `1 + p` no unit; in `ℤ_p`, `p ∈ Jac`, `1 + p` a unit | hypothesis needed | none |
| 3.4(b) Check (C01) | `n = 1`, `Φ ≡ [[0,0],[b,M]]`, `V ≡ [[t,0],[a,0]]`; `t = b = 1`, `a = M = 0` | `VΦ ≡ 0`; `ΦV ≡ [[0,0],[bt + Ma, 0]] = [[0,0],[1,0]]` | the shapes give one product only | reworded |
| Layer 3 Example 1 (C02) | `p = 3`, `σ = id`, `P = [[0,1],[1,0]]`, `x = (1,1)` | `V = PE = [[0,3],[1,0]]`; `F₁(3,1) = P(1,1) = (1,1)`, `P(3,1) = (1,3)`; `F(Dx) = V(3,1) = (3,3) = 3·F₁(Dx)` | display laws hold with `F₁(Dx) = Px` | reworded |
| 2.2(b) Check: kernel of `κ` (N04) | `p` regular, `x` trivial mod `p`, `px = 0`; `p = 0` in `T` | `p·v = wlog(px) = 0` gives `v = 0`, `κ(x) = vec(0)`; `p = 0`: only `x = 0` | holds | restated as an inclusion |
| 2.2(b) new Check: pushout fails (S5) | `T = ℤ_p`, `n = 1`, `y` over a nonzero point of `A(s)` dying mod `p`; `n = 0` | `H°(ρ)κ°(y) = κ°(E(ρ)y) = κ°(0) = 0`; `κ°(y) = vec°(w)` forces `y = i(u)`, `q(y) = 0 ≠ q(y)`; `n = 0`: `E = 0`, no such `y` | holds as stated ("as soon as") | added |
| 1.5(a), `u_(c∘s)` on jets (N05) | rescaled shell, `p = 5`, `N₀ = 2`, `s(1 + pN₀) = 11` | `u = id`, `jet_s(v) = jet′_s(v/11) = jet′_s(U_s v)`, `U_s = 1/11`; `u_s` has domain `H(s)`, while `jet(v) ∈ H(c∘s)` | holds for `u_(c∘s)` | reworded |
| Summary crystal bullet (N03) | `d` against 3.4(d)(vi) | `vec(Φ·d(q)) = (Fr_s)_*(q) − H(σ)(q)`; `∇(v) = δ∘v + Gv` (3.4(c)(iii)) | agrees with the layers | reworded |
| 3.6 Checks (N01), `GW` with coordinate `T` | `U = (1 + pT)·1`, `σ(U) = (1 + pT^p)·1`, `δ = T d/dT` | `V′Φ″ = p((1 + pT)/(1 + pT^p))² ≠ p` (`GW` a domain, `p` regular); `G′ = G − pT(1 + pT)⁻¹`; `δσ(T) = pT^p = pσδ(T)` | holds | notation only |
| 3.7(b), base change along a strict frame map | `u = 1` in Lau14's formula | `Ψ′(s′ ⊗ t) = σ′(s′) ⊗ Ψ(t)`, `Ψ′(s′ ⊗ l) = σ′(s′) ⊗ Ψ(l)`: matrix `φ(P)` in the base-changed basis | agrees with `φ(P_(s,σ)) = P_(φ∘s,σ′)` | citation added |
| 3.7(a) Check (unchanged, recomputed) | `n = 1`, `C = [[a, b],[c, d]]`, `D = diag(p, 1)` | `D⁻¹CD = [[a, b/p],[pc, d]]`; integral iff `p ∣ b`; 1.1(e) gives `b ≡ 0` mod `p` | holds | none |
| 3.4(e) complex (unchanged, recomputed) | composite at `x` | `∇(Dx − Pσx) − ∇(Dx) + PEσ∇(Dx) = −∇(Pσx) + Vσ∇(Dx) = 0` by (L7) | holds | none |
| ADL-II §1.1(a) contract | `p = 0`; `ℤ_(5)` | every ring with `p = 0` is a test ring (`pⁿA = 0`); `ℤ_(5)`: `1 − 5a` a unit but not weakly complete (that roadmap's Check) | contract as stated, the unit fact derived | reworded |
| 3.6 Needs, Check-only items | section order | 2.3 < 3.6 and 3.4 → 2.3 already; no edge back into 3.6 | no cycle (sim: 0 findings) | added |
| Needs pointers of 1.1, 2.2, 2.3, 3.4, 3.6, 3.7 against the Dependencies lists (change 2) | each family id the earlier run's Needs lines carried, matched against the `k.n uses …` clause of its layer's Dependencies; roadmaps named in each pointer | 1.1: 12 of 12 listed (CSW, CSW-II, ADL-II named); 2.2: 15 of 15 (CSW, CSW-III, ADL-II); 2.3: 7 of 7 (CSW, CSW-III, ADL-II); 3.4: 14 of 14 (all four); 3.6: 1 of 1 (CSW, Checks only); 3.7: 1 of 1 (CSW); family ids left on Needs lines: 0 | no need lost; each pointer names exactly the roadmaps its clause lists | rewritten |

## Dependency check

```text
depcheck: 179 roadmaps, 1071 edges, 0 problem(s)
exit=0
```

No UPWARD, CYCLE or `moved:` line. The suppliers CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartII, CrystalsAndSyntomicWindowsPartIII and AbelianDualityAndLiftingPartII
stand on lines 556, 557, 558 and 553 of ORDER.txt, before this roadmap at line 559;
FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII is on main.

## Section check

```text
sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. Before the edit of change 2 the same
command gave 27 lines, all `UNRESOLVED: … <Name> §<id>: no roadmap has that name`, on the Needs
lines of 1.1, 2.2, 2.3, 3.4, 3.6 and 3.7.

Edges kept (`depgraph.supplier_edges` with the worker's python, before → after):
AbelianDualityAndLiftingPartII 8 → 8 citing lines, CrystalsAndSyntomicWindows 13 → 13,
CrystalsAndSyntomicWindowsPartII 6 → 6, CrystalsAndSyntomicWindowsPartIII 6 → 6,
FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII 5 → 5; `sign_problems` `[]` both times.

Supplier heads read this run (all four in ORDER.txt before this roadmap, none on content main, none
in a roadmap pull request):

- CrystalsAndSyntomicWindows: package board branch `chris-x64/PKG-CrystalsAndSyntomicWindows` at
  2056722. Every cited clause (1.1(c), (l); 1.2(a), (i); 2.3(a), (b), (d), (e), (g), (h), (i)) is
  there with what this roadmap uses. That package cites AbelianDualityAndLiftingPartII in the same
  pointer form.
- CrystalsAndSyntomicWindowsPartII: package board branch `chris-x23/PKG-CrystalsAndSyntomicWindowsPartII`
  at a935059. 1.1(c)–(e) and the paragraph *Dual numbers* of 1.2 are there, and its Downstream
  consumers list says "CrystalsAndSyntomicWindowsPartIV uses 1.1(c)–(e) and the paragraph *Dual
  numbers* of 1.2".
- CrystalsAndSyntomicWindowsPartIII: package board branch at f4d8e2d (unchanged).
- AbelianDualityAndLiftingPartII: package board branch at b14b5e8. Its repair round since 7e5f4c2
  changed only how it cites AbelianDualityAndLifting; 1.1(a)–(c), 1.2(b), (c) and 3.5(e) are
  unchanged.

## Citation table

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindows §1.1(l) | board package, 2056722 | yes | Frobenius lifts at every `p`; `D`, `E`, `DE = ED = p`, fixed by ring maps, `x ↦ Dx` injective for `p` regular |
| 1.1 | CrystalsAndSyntomicWindows §1.2(a) | board package, 2056722 | yes | dual numbers of a weakly complete ring (a test ring) are one, every `p` |
| 1.1 | CrystalsAndSyntomicWindows §2.3(a) | board package, 2056722 | yes | tangent maps of homomorphisms of fibres, additive, functorial |
| 1.1 | CrystalsAndSyntomicWindows §2.3(d) | board package, 2056722 | yes | universal lifting problem (used through (e)) |
| 1.1 | CrystalsAndSyntomicWindows §2.3(e) | board package, 2056722 | yes | unique lift `f̃` with `q′f̃ = fq`, `f̃(i v) = i′(L_f v)`, additive, functorial, base change |
| 1.1 | CrystalsAndSyntomicWindows §2.3(g) | board package, 2056722 | yes | coordinates: first block = image in `Tan A`, `i(εv)` has coordinates `(0, v)` |
| 1.1 | CrystalsAndSyntomicWindowsPartII §1.2 | board package, a935059 | yes | paragraph *Dual numbers*: `p ∣ a + bε` iff `p ∣ a, b`; `r[ε]` a reduction when `r` is |
| 1.1 | AbelianDualityAndLiftingPartII §1.1(a) | board package, b14b5e8 | yes | weak completeness (separated, sums of linear-growth sequences), test rings; the unit fact is derived in 1.1(f) |
| 1.1 | AbelianDualityAndLiftingPartII §1.1(b) | board package, b14b5e8 | yes | reduction: onto, kernel `pR` |
| 1.1 | AbelianDualityAndLiftingPartII §1.1(c) | board package, b14b5e8 | yes | homomorphisms after base change: group, composition, base change |
| 1.1 | AbelianDualityAndLiftingPartII §1.2(b) | board package, b14b5e8 | yes | vector extensions with coordinates, `q` onto |
| 1.1 | AbelianDualityAndLiftingPartII §1.2(c) | board package, b14b5e8 | yes | universality for a class; universal vector extensions (abelian scheme, rank `n`, all rings) |
| 2.2 | CrystalsAndSyntomicWindows §1.2(i) | board package, 2056722 | yes | `E(s) → E(φ∘s)` onto for `φ` onto with kernel in the radical of `pR`, `R` weakly complete |
| 2.2 | CrystalsAndSyntomicWindows §2.3(d) | board package, 2056722 | yes | the problem and its unique solution for a class of test rings |
| 2.2 | CrystalsAndSyntomicWindows §2.3(e) | board package, 2056722 | yes | lifts `f̃_j` |
| 2.2 | CrystalsAndSyntomicWindows §2.3(g) | board package, 2056722 | yes | tangent basis of `E`; `τ(0, w) = i(εw)` |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §2.2(b) | board package, f4d8e2d | yes | jets and tiny points, additive and natural |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §2.2(c) | board package, f4d8e2d | yes | trivial modulo `a`: subgroup; modulo `0` only `0`; criterion by a surjection with kernel in `aR` |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §2.2(f) | board package, f4d8e2d | yes | `δ∘s = 0`, `x` trivial modulo `d` ⇒ `d ∣ cLog_δ(x)` (Step 4) |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §4.4(a) | board package, f4d8e2d | yes | weak logarithm |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §4.4(c) | board package, f4d8e2d | yes | arcs `(S, ι, λ, ρ, t, δ, L)` with `p·L(δx) = ρ(x) − λ(x)` over good test rings, `p` prime |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §4.4(d) | board package, f4d8e2d | yes | `E` arc-liftable at every `p` |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §4.4(e) | board package, f4d8e2d | yes | `y` trivial mod `p`, `G(λ)y = 0`, `G(ρ)y = p·x` |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §4.4(f) | board package, f4d8e2d | yes | existence (`p` prime, arc-liftable, test ring); `0`, sums, naturality; uniqueness over test rings |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §4.4(g) | board package, f4d8e2d | yes | (ii) `ε·v` for `jet(v)`, (iii) `(0, v)` for `i(v)` when `p ∣ v` |
| 2.2 | AbelianDualityAndLiftingPartII §1.2(b) | board package, b14b5e8 | yes | as for 1.1 |
| 2.2 | AbelianDualityAndLiftingPartII §1.2(c) | board package, b14b5e8 | yes | universality at `s` for the class of test rings (field of a lifting) |
| 2.3 | CrystalsAndSyntomicWindows §2.3(a) | board package, 2056722 | yes | functoriality of tangent maps (`ba = 1`) |
| 2.3 | CrystalsAndSyntomicWindows §2.3(e) | board package, 2056722 | yes | functoriality of lifts |
| 2.3 | CrystalsAndSyntomicWindows §2.3(g) | board package, 2056722 | yes | tangent matrices in coordinates |
| 2.3 | CrystalsAndSyntomicWindowsPartIII §1.1 | board package, f4d8e2d | yes | weak universality on test rings for dagger-finite `K`, every `p` |
| 2.3 | CrystalsAndSyntomicWindowsPartIII §3.3(c) | board package, f4d8e2d | yes | coordinates of `U` and `U_B` for a model |
| 2.3 | AbelianDualityAndLiftingPartII §1.1(b) | board package, b14b5e8 | yes | reductions |
| 2.3 | AbelianDualityAndLiftingPartII §3.5(e) | board package, b14b5e8 | yes | model: `p` prime, `R` weakly complete, `p` regular, dagger-finite, `π` reduction, `k` a PID, `B`, `i`, `r`, `r∘i = id` |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.3 | main | yes | frames with `I + pS ⊂ Jac`, constant, `p`-frames, strict maps |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.6 | main | yes | normal pairs |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11 | main | yes | display laws (read over the frame of `σ`, as the README says) |
| 3.4 | CrystalsAndSyntomicWindows §1.1(l) | board package, 2056722 | yes | `D`, `E`, Frobenius lifts, `π(σx) = π(x)^p` |
| 3.4 | CrystalsAndSyntomicWindows §1.2(a) | board package, 2056722 | yes | `T[ε]` a test ring |
| 3.4 | CrystalsAndSyntomicWindows §2.3(a) | board package, 2056722 | yes | tangent maps |
| 3.4 | CrystalsAndSyntomicWindows §2.3(b) | board package, 2056722 | yes | `Fr`, `V`, `V∘Fr = p`, `Fr∘V = p`, tangent map of `Fr` zero |
| 3.4 | CrystalsAndSyntomicWindows §2.3(e) | board package, 2056722 | yes | lifts, `L_f` |
| 3.4 | CrystalsAndSyntomicWindows §2.3(g) | board package, 2056722 | yes | coordinates |
| 3.4 | CrystalsAndSyntomicWindows §2.3(h) | board package, 2056722 | yes | `i(pc x) = E(Frob)x − F̃r(x)` |
| 3.4 | CrystalsAndSyntomicWindows §2.3(i) | board package, 2056722 | yes | `ṽ`, `Ṽ` kills vector points |
| 3.4 | CrystalsAndSyntomicWindowsPartII §1.1(c) | board package, a935059 | yes | `edge_D` |
| 3.4 | CrystalsAndSyntomicWindowsPartII §1.1(d) | board package, a935059 | yes | fixed points; for `Spec k`, `D∘s = 0` |
| 3.4 | CrystalsAndSyntomicWindowsPartII §1.1(e) | board package, a935059 | yes | `dlog_D`, additive and natural |
| 3.4 | CrystalsAndSyntomicWindowsPartIII §1.1 | board package, f4d8e2d | yes | class of weak universality (3.4(h)) |
| 3.4 | AbelianDualityAndLiftingPartII §1.1(b) | board package, b14b5e8 | yes | reductions |
| 3.4 | AbelianDualityAndLiftingPartII §3.5(e) | board package, b14b5e8 | yes | models |
| 3.6 | CrystalsAndSyntomicWindows §1.1(c) | board package, 2056722 | yes | `GW`, its Frobenius lift `T ↦ T^p`, `δ = T d/dT`, `δσ = pσδ`, good test ring (Checks only) |
| 3.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11 | main | yes | display laws for morphisms, read over `F_σ` |
| 3.7 | CrystalsAndSyntomicWindows §2.3(b) | board package, 2056722 | yes | `Fr∘g = g^(p)∘Fr`, `V∘g^(p) = g∘V` |

"board package, <sha>" is the head of that supplier's package branch on the board (Section check,
above). Every row was re-read at these heads this run. In the README these citations stand signed in
the Dependencies of each layer, and the Needs lines point to them (change 2).

## Sources and classical citations

OAI26lib locators are those of the accepted design, unchanged; REV-DESIGN~3 read them against the
library at commit 25d68c0. I re-read `CrystallineCohomology/Theory.lean` (OAI26lib lines 32–93:
`Model.Pt`, `FamilyData`, `Comparison` with `map_id`, `map_comp`, `reduction`, `map_versch`, and the
class `Theory` with two fields) against 3.4(g). I also re-read Lau14 Section 2.1 (lines 508–549,
printed p. 11) for the display paragraph and 3.7(b). No source was fetched: the three manifest entries
cover every citation, and `needs-references.toml` was not written.

Classical facts are cited to Mathlib (determinants, the Jacobson radical, matrices), Tau Ceti and
FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (frames, normal pairs, displays) and Lau14 (windows,
normal representations, `V♯`, base change). Statements I take to be new with OAI26lib (the collection's
own construction, cited to its files): bases, arrows, shells, responses, initial shells and `Q` (1.1);
the shell of a lifting and its initiality (2.2); retracts and models (2.3); and the crystal of an
initial shell with `Φ`, `V`, `θ`, `∇`, `P`, `d`, packages and crystal theories (3.4). The routes of 1.5,
3.6 and 3.7 are written in the README.

## Other checks

- Full gate on a scratch clone of content main eb0509922 with this folder added and committed
  (`gate <clone> CrystalsAndSyntomicWindowsPartIV --base eb0509922`): `set_option=0 blob=0 latex=0
  tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0
  lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0
  round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0
  dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`. The content
  checkout stayed clean.
- `additions.package_problems` → `[]`; `board.file_problems` for README.md, Suggested.lean,
  metadata.toml, sources.toml, additions.json and this report → `[]` each; `depgraph.sign_problems` → 0.
- `gates.scan_*` on the README: all clean. The only hit is `scan_no_imports` at line 1, which is a
  Lean-file scan with no meaning for a README.
- The Summary has no Lean identifiers and no section locators. The README has no backticked
  declaration of this roadmap's own, and none is needed, since `Suggested.lean` declares nothing.
- Own ids that a section's body mentions but its Needs line omits are forward pointers in prose:
  1.1 → 3.4(c); 2.3(c) → 1.5, as "1.5 relates any two such"; 3.4(f) → 3.6. (A naive scan also reports
  `2.3` for 1.1; that hit is the signed `CrystalsAndSyntomicWindows §§2.3(g) and 2.3(e)` of the route
  of 1.1(e).) 3.6's Check-only items are listed on its Needs line.
- Ownership against open pull requests was checked with `roadmaps grep` at the open heads (above).
  The overlap report lists no pull request that changes this roadmap and no dropped id.

## Filed text

| filed section | where | status |
|---|---|---|
| §1 Bases, arrows, shells, responses, initial shells and the group Q, (a)–(g), with (S1)–(S13), (R1)–(R4) | 1.1(a)–(g) | reworded; (f) carries the filed general form (any ring, surjection with kernel in the Jacobson radical), with the weakly complete case as the instance; statuses as filed |
| §2 The lifted case, (a)–(d) | 2.2(a)–(d) | reworded; Steps 1–5 kept; statuses as filed (definition; T2) |
| §3 Retracts, and the initial shell of a model, (a)–(c) | 2.3(a)–(c) | reworded; the filed `P_s` is written `pr_s` (`P` is the display matrix); statuses as filed |
| §4 Frobenius, Verschiebung and connection; the package; the class of crystal theories, (a)–(i), with (L1)–(L7), (D1)–(D4), (M1)–(M3), (N), (C1)–(C4) and the three-term complex | 3.4(a)–(i) | reworded; the headline (g), (h) as filed; the frame form of (d) as filed, with Lau14 added for windows over every frame; statuses as filed (3.4(h): T1 given the class, the closed term in the assembly file by the repository's account) |

Citations as filed, followed to the ids the board's texts give the filed sections, by the README's
numbering convention:

- Part I `§§1(l), 2(a), 2(i), 3(a), (b), (d), (e), (g), (h), (i)` → CrystalsAndSyntomicWindows
  §§1.1(l), 1.2(a), 1.2(i), 2.3(a)–(i).
- Part II `§1(c)–(e)` and `§2` (dual numbers) → CrystalsAndSyntomicWindowsPartII §§1.1(c)–(e) and §1.2,
  its paragraph on dual numbers.
- Part III `§§1, 2(b), (c), (f), 3(c), 4(a), (c)–(g)` → CrystalsAndSyntomicWindowsPartIII §§1.1,
  2.2(b), (c), (f), 3.3(c), 4.4(a), (c)–(g).
- AbelianDualityAndLiftingPartII `§§1(a), (b), (c), 2(b), (c), 5(e)` → §§1.1(a)–(c), 1.2(b), (c), 3.5(e).
- AbelianSchemesAndArithmeticModuli and FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII sections as
  filed. The filed "display of a `p`-divisible group (§0.11 there)" is cited at §0.13, where main
  states it (§0.11 on main is the contravariant Dieudonné display).

Mathlib names as filed: `Ring.mem_jacobson_iff`, `Matrix.isUnit_iff_isUnit_det` and
`Matrix.mulVec_surjective_iff_isUnit`, with `RingHom.map_det` and `Ideal.isUnit_of_sub_one_mem_jacobson`
added.

Filed text: 4 sections compared; NOT CARRIED: none; corrected: none.

The end goal as filed (finite `Ш` and the rank and leading-coefficient formula for abelian varieties
over global function fields, stated in DivisorClassesOnSurfacesOverFiniteFields given named inputs)
opens the Summary in the README's own words.

## Beyond the filed text

- Sections 1.5 (uniqueness of initial shells on one base, at test rings), 3.6 (transport of the
  crystal between initial shells) and 3.7 (functoriality of the display), with routes written here.
- Checks and Examples throughout, including the new 2.2(b) Check (the pushout fails (S5)) and the
  reworded 3.4(b) Check and Layer 3 Example.
- The comparison with Lau14 (windows over every frame, `V♯`, base change along strict frame maps) in
  3.4(d) and 3.7(b).
- The Tau Ceti frame, normal pairs and strict frame maps named in 3.4(d) and 3.7.
- The derivation of the unit fact in 1.1(f), and the Mathlib step `Ideal.isUnit_of_sub_one_mem_jacobson`.

## Doubts about the filed text

- None about the statements. The filed status of 3.4(h) (the class of weak universality proved by a
  term without hypotheses, and one crystal theory defined in the assembly file) rests on the
  repository's account. OAI26lib was read as text and not built, so the README carries that status
  as filed, as "by the repository's own account".
