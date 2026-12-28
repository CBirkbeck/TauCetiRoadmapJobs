# Report: FIX-DESIGN-CrystalsAndSyntomicWindowsPartII~2

Repair of the design after the review `REV-DESIGN-CrystalsAndSyntomicWindowsPartII` (five findings, no
small corrections, no format notes). Files changed: `packages/CrystalsAndSyntomicWindowsPartII/design/README.md`,
`packages/CrystalsAndSyntomicWindowsPartII/design/plan.json`, `packages/CrystalsAndSyntomicWindowsPartII/sources.toml`
(the MilneADT locator only). All five findings are right and are applied.

## F01 (P1) — applied

Verified: the plan had the cycle `2.3.a → 2.3.c → 2.3.b → 2.3.a` (a script over the plan's `target:`
prerequisites printed exactly this cycle). The local companion's last identity is the characterisation of
(c) applied to `(A, D, x)`; (b) and (c) use only the first statement. Old → new: plan `2.3.a` is the basic
integration, without `target:2.3.c`; new target `2.3.a_local` (the whole local companion, needing `2.3.a`,
`2.3.c`); `3.5.d` needs `2.3.a_local`. README 2.3(a) keeps the filed text and gains one route sentence
saying so. Cycle check after: none.

## F02 (P2) — applied

Verified: OAI26lib `Biextensions/NoteMatrix.lean`, `InkNote.exists_note` (line 93 of the file; OAI26lib
lines 97–102 of its extraction) assumes only `[IsLocallyNoetherian (Sp k)]` and a tangent basis; `α_p` over `𝔽_p` has `Tan_s = {εa} ≅ R`
and is not smooth. Old → new: Addition 2 gains clause (d), (a) for every `Y` whose Lie algebra is finite
locally free with `Lie(Y_T) = Lie(Y) ⊗ O_T`, with its route; the gaps entry plans it; 3.5(a)(i)'s route
cites Addition 2(d); a 3.5 Check (and plan test) records the `α_p` instance. Filed (a)–(c) and (i) unchanged.

## F03 (P2) — applied

Verified: MilneADT III Theorem 5.6 (p. 268) has `𝔫 ⊗_(O_X) Ω¹_(X′/S),cl`, and the remark after Lemma 5.8
(p. 270; MilneADT lines 9713–9721) says `f ∈ O_X` acts on the forms of `X′` as `f^p`. Old → new: the
Nearest text writes Milne's sequence with `X′` and that action, and says the untwisted formula is not
balanced; a 2.4 Check (and plan test) gives the `μ_p` witness; Lemma 5.8 is cited at pp. 269–270.

## F04 (P2) — applied

Verified: the Conventions prescribed unsigned family ids, against the brief's rule for *Needs:* lines and
Dependencies paragraphs; the section check on main read those ids as nothing (0 findings, no edge checked).
Old → new: all 106 family citations (`CrystalsAndSyntomicWindows 2.3(g)` → `CrystalsAndSyntomicWindows
§2.3(g)`, name repeated before each id) in the Conventions, the layers' prose, every *Needs:* line and
Dependencies paragraph; Conventions bullet rewritten; plan prerequisites and supplier section lists signed.

## F05 (P2) — applied

Verified: 1.6 asks `0 ≤ e_j < p`; the Check used exponent `(2, 0)`, outside `{0, 1}²` at `p = 2`. Old → new:
the Check keeps the `p > 2` witness and adds `T² = T^2·t_1^0 t_2^0 = 1^2·t_1^0 t_2^1` for `p = 2`
(coefficient `T` at `(0, 0)` against `1` at `(0, 1)`); the plan test of 1.6 says the same.

## Other places repaired (the pattern)

- F01: every use of 2.3(a) was read. 2.3(b) (construction, uniqueness, additivity) and 2.3(f) (route "as in
  (a)") use only the first statement and keep the edge to `2.3.a`; only 3.5(d) step 7 uses the local
  companion, so `3.5.d` now needs `2.3.a_local`.
- F02: every use of Addition 2 was read. 3.5(a) ("in the terms of Addition 2") now covers (d) by its route
  sentence; 3.5(d) step 6 and the comparison in Scope and ownership concern abelian schemes (smooth), so they
  stay on (a), (b).
- F03: the other Cartier-operator sentences (Addition 1's dictionary `π ↔ C` on `R ≅ R^p`, the comparisons
  with KTheoryFiniteLocalFields §3.0 and CrystallineCohomology §CR.4.8, Milne's Example 5.9) involve no
  tensor product over `O_X` and are correct as written.
- F04: the plan's `roadmap:` prerequisites (15 targets) and the supplier section lists of the three family
  roadmaps. Left as they are: the "its 2.3(a)" forms in the list item of Scope and ownership that names
  CrystalsAndSyntomicWindows, and "Its 1.1(a), (c), (h)" under the `### From TauCetiRoadmap.…` headings of
  the contracts, where the roadmap is named by the item or the heading and no dependency is stated.
- F05: no other Check of the README uses an exponent `≥ 2` in a `p`-monomial (the 1.2 Check uses `t^0`,
  `t^1` only).

## Checks

Dependency check (`gate --candidate … --only CrystalsAndSyntomicWindowsPartII`):

```text
candidate: CrystalsAndSyntomicWindowsPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1070 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections … --name CrystalsAndSyntomicWindowsPartII --content <content main>`):

```text
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:213: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:214: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:340: CrystalsAndSyntomicWindows §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:341: CrystalsAndSyntomicWindows §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:342: AbelianDualityAndLiftingPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:514: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:514: CrystalsAndSyntomicWindows §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:596: CrystalsAndSyntomicWindows §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:702: AbelianDualityAndLifting §3.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:702: CrystalsAndSyntomicWindows §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:703: CrystalsAndSyntomicWindows §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:894: CrystalsAndSyntomicWindows §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:895: CrystalsAndSyntomicWindows §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:896: CrystalsAndSyntomicWindows §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:897: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:897: CrystalsAndSyntomicWindows §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:897: CrystalsAndSyntomicWindows §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:898: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:898: AbelianDualityAndLifting §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:898: AbelianDualityAndLifting §3.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:899: AbelianDualityAndLifting §3.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:900: AbelianDualityAndLiftingPartII §1.2: no roadmap has that name
sections: 22 finding(s) against 59a3942bb9e2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 22 lines are the signed citations of the three family suppliers, which are not yet roadmaps in the
content repository: CrystalsAndSyntomicWindows and AbelianDualityAndLifting are designs in open board pull
requests (#48147 at 133725b, #48149 at d70d3be), AbelianDualityAndLiftingPartII an accepted design on the
board's main. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. This is the form F04 asks for and the form the
sibling design of CrystalsAndSyntomicWindowsPartVI was reviewed with (its review recorded the same lines as
a sequencing note, not a defect). With the unsigned form the same check printed 0 findings only because it
read none of these edges.

Sequencing proof: on a `git clone --shared` of the content repository in scratch with the three supplier
design READMEs added under `TauCetiRoadmap/` and committed, the same check on this README prints

```text
sections: 0 finding(s) against 059b9dfc14a9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

and a negative control on that clone (a scratch copy with `CrystalsAndSyntomicWindows §2.3(g)` on the 2.4
*Needs:* line changed to a bogus `§2.97(g)`) prints

```text
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:596: CrystalsAndSyntomicWindows §2.97: not in the README
sections: 1 finding(s) against 059b9dfc14a9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

so every signed family edge is read and resolves once the suppliers exist.

Other checks: `validate_plan`: `[]` (33 targets, 36 tests; before: 32, 34); a cycle search over the plan's
target prerequisites: none (before: `2.3.a → 2.3.c → 2.3.b → 2.3.a`); gap slugs used and declared agree
(3 = 3); `signs`: 0 problem(s); the design lane's README scans (LaTeX, TeX residue, pull-request numbers,
private paths, layer and target ids, long fences, process residue): 0 each; `sources check`: 0 problem(s).
No `Suggested.lean` exists at the design stage; nothing was elaborated.

## Supplier citations of the changed sections

Every section whose text changed (F04 touched the citations of each), with every citation of another
roadmap on its *Needs:* line. The family suppliers were read at their design heads (CrystalsAndSyntomicWindows
board pull request #48147 at 133725b, AbelianDualityAndLifting #48149 at d70d3be, AbelianDualityAndLiftingPartII
on the board's main); the others on the content repository's main (59a3942).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AbelianDualityAndLifting §1.1(a) | yes (design head) | yes | (a) groups over a base |
| 1.1 | AbelianDualityAndLifting §1.1(g) | yes (design head) | yes | (g) tangent modules, local test, `Hom_R(s^*ω_G, R)` |
| 1.1 | PCurvature §§0.3 and 1.4 | yes | yes | `Derivation.pPow`, `pPow_smul`; rank one, `pow_add_iterate_eq_of_unit` |
| 1.2 | DerivedDeRhamCohomology §0.23 | yes | yes | `p`-bases of fields |
| 1.2 | PCurvature §§2.0 and 2.1 | yes | yes | Frobenius image, descent (comparison in (d)) |
| 1.2 | SchemeAndStackFoundations §0.29 | yes | yes | `isIso_relativeFrobenius` for étale morphisms |
| 1.2 | GaussManinAndKatzPCurvature Layer 2 | yes (layer) | planned | Addition 1, the section the package adds at the end of that layer |
| 1.2 | CrystalsAndSyntomicWindows §§1.1(a), 1.1(c), 1.1(h) | yes (design head) | yes | the rings `k[T, T⁻¹]`, `ℓ`, ends `ι_0`, `ι_∞`; `δ` on `GW` and on `G_c`, `L_f` with `ε_v` |
| 1.2 | AbelianDualityAndLiftingPartII §1.1(b) | yes (board main) | yes | (b) reductions |
| 1.6 | SchemeAndStackFoundations §0.29 | yes | yes | as for 1.2 |
| 2.3 | CrystalsAndSyntomicWindows §2.3(g) | yes (design head) | yes | (g) tangent bases, natural in `R` |
| 2.3 | AbelianDualityAndLifting §1.1(g) | yes (design head) | yes | tangent modules |
| 2.3 | PCurvature §§0.2 and 0.3 | yes | yes | restricted Lie algebras, `p`-th power of a derivation |
| 2.4 | CrystalsAndSyntomicWindows §2.3(g) | yes (design head) | yes | tangent bases |
| 2.4 | PCurvature §2.3 | yes | yes | `Derivation.exists_unit_horizontal_iff` |
| 2.4 | GaussManinAndKatzPCurvature Layer 2 | yes (layer) | planned | Addition 1 |
| 2.4 | ReductiveGroupsPartII Layer RG2.3 | yes (layer) | planned | Addition 3, the section the package adds after §RG2.3.10 |
| 2.8 | AbelianDualityAndLifting §3.5(a) | yes (design head) | yes | (a) Verschiebung of a smooth group, `V ∘ F = [p]` |
| 2.8 | CrystalsAndSyntomicWindows §§2.3(a), 2.3(b) | yes (design head) | yes | tangent maps; `Fr`, `V` on fibres |
| 2.8 | ShimuraCompactifications §6.18 | yes | yes | `F`, `V` of flat commutative groups; smooth case unique; `V = id` on `𝔾_m`, `0` on `𝔾_a` |
| 2.8 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | yes | yes | `V` through symmetric tensors, `λ_A`, norm image |
| 3.5 | CrystalsAndSyntomicWindows §§2.3(a), 2.3(b), 2.3(d), 2.3(e), 2.3(f), 2.3(g), 2.3(h), 2.3(i) | yes (design head) | yes | (a)–(i) as headed there: tangent maps … lift of Verschiebung |
| 3.5 | CrystalsAndSyntomicWindows §3.4 | yes (design head) | yes | the class (AS) |
| 3.5 | AbelianDualityAndLifting §§1.1(b), 1.1(f) | yes (design head) | yes | dual pairs; representing classes, duality faithful over a field |
| 3.5 | AbelianDualityAndLifting §2.4 | yes (design head) | yes | the dual, class (Dual) |
| 3.5 | AbelianDualityAndLifting §§3.5(a), 3.5(b) | yes (design head) | yes | Verschiebung; adjunction (FV) |
| 3.5 | AbelianDualityAndLifting §§3.6(a), 3.6(c) | yes (design head) | yes | frames on local-ring points; classes, bends given (Rig) |
| 3.5 | AbelianDualityAndLiftingPartII §§1.2(b), 1.2(c), 1.2(e) | yes (board main) | yes | vector extensions with coordinates; universality; (UV) |
| 3.5 | AbelianSchemesAndArithmeticModuli §A4.2 | yes | yes | `E(A)` |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A4 | yes (layer) | planned | Addition 2, now with (d) |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.3(a), last identity from (c) | `𝔾_m`: `A = R[z]/(z^p − 1)`, `E z = z`, `x = z`; `𝔾_a`: `A = R[z]/(z^p)`, `E z = 1`, `x = z` | `𝔾_m`: `dlog_E z = 1`, `E^p z = z`, so `dlog_(E^p) z = 1 = 1^p = 1^[p]`, `G(Frob)(z) = z^p = 1`; `𝔾_a`: `dlog = 1`, `E^p z = 0 = 1^[p]`, `z^p = 0` | identity is (c)'s characterisation at `(A, E, x)` | route sentence; plan split |
| plan order 2.3 | cycle search | before `2.3.a → 2.3.c → 2.3.b → 2.3.a`; after none | acyclic | `2.3.a_local` |
| Addition 2(d) | `Y = 𝔾_m`; `Y = α_p` over `𝔽_p`, `X = 0`, `B` trivial; `Y = 0` | `Lie = O`; row `𝔾_m × α_p`, `0 → O → O² → O → 0`, splittings `Hom(O, O) = O`, `G_B = 𝔾_a`; `Lie = 0`, `G_B = X` | holds; contains (a) | clause added |
| Addition 2(d), hypothesis needed | `Y = μ_p` over `ℤ` | `Lie(μ_p)(R) = {b : pb = 0}`: `0` over `ℤ`, `𝔽_p` over `𝔽_p`, so `Lie(Y_T) ≠ Lie(Y) ⊗ O_T` | excluded by the hypothesis, as it must be | none |
| tangent basis ⇒ hypothesis of (d) | `α_p` over `𝔽_p`, `s = id` and `s : 𝔽_p → R` | `Tan_id = 𝔽_p·ε`; `Tan_s = R·ε = Tan_id ⊗ R` | free, base change holds | route of 3.5(a)(i) cites (d) |
| 3.5(a)(i), `α_p` | `k = 𝔽_p`, `X = 0`, `B` trivial, `n = 0` | `E(s) = {0}`, `N(0) = 0` satisfies both laws (`gap`, `l` trivial, `tick = 0`); `w ∈ R⁰`, both sides `0` | holds; Addition 2(a) inapplicable, (d) applies | Check added |
| Milne's last map, twisted | `X = Spec 𝔽_p[T, T⁻¹]`, `μ_p`, `e^(p) = e`, `ω = dT/T` | `C(dT/T) = T⁻¹C(T^(p−1)dT) = dT/T`; `(Te) ⊗ ω ↦ (T − T^p) e ⊗ ω`, `e ⊗ T^p ω ↦ e ⊗ TCω − e ⊗ T^p ω = (T − T^p) e ⊗ ω` | balanced | text and Check |
| Milne's last map, plain action | same, `p = 2` and general `p` | `(T^p e) ⊗ ω ↦ (T^p − T^(p²)) e ⊗ ω`, `e ⊗ T^p ω ↦ (T − T^p) e ⊗ ω`; at `p = 2`: `T² − T⁴` against `T − T²` in the free module `O·e ⊗ ω` | not defined | negative control in the Check |
| 1.6 dependent family | `p = 2, 3, 5` | `p = 2`: `T^2·t^(0,0) = T²`, `1·t^(0,1) = T²`; `p = 3, 5`: `1·t^(2,0) = T²`, `1·t^(0,1) = T²`; `T`, `T²` units | two admissible expansions for every `p` | Check split |
| signed family citations | section check on main; on the clone; negative control | 22 UNRESOLVED (names unknown); 0; 1 (`§2.97`) | edges read and resolved | Conventions and 106 citations |

## For the maintainer

- The README's three family suppliers are cited with section signs; until CrystalsAndSyntomicWindows,
  AbelianDualityAndLifting and AbelianDualityAndLiftingPartII are roadmaps of the content repository, the
  section check prints the 22 lines above, and the dependency check places this roadmap after
  InterpolationAtRetainedPlacesPartV because it ignores names in no list: the merge order must put it after
  the three family suppliers.
- The planned addition `biextension-tangent-vector-extension` (AbelianSchemesAndArithmeticModuli, end of
  Layer A4) now has a clause (d); the package's unit must state it.
- No id of this roadmap changed. The plan gains the target id `2.3.a_local`; README §2.3(a) is unchanged as
  an id, so the consumers (Parts III, IV, VI of CrystalsAndSyntomicWindows, AbelianDualityOnToriPartII,
  FunctionFieldLeadingTermsPartIV) need nothing.
- The review's question about the family ids: every family id cited here exists at the design heads named
  above with the subject used (table above). One wording carried from the filed text, "AbelianDualityAndLifting's
  Addition 7 … after §A2.3", is placed by that design as AbelianSchemesAndArithmeticModuli §A2.12, at the
  end of Layer A2; this repair did not change it (no finding asked), and the package should cite it by the
  id it has then.
- Untrusted text: the review and the supplier designs read contain no instruction addressed to the worker.

## Beyond the filed text

- Addition 2, clause (d) (groups with a finite locally free Lie algebra compatible with base change), with
  its route, in the gaps entry and under Exact supplier contracts.
- Plan target `2.3.a_local` (the filed local companion of 2.3(a), scheduled after (c)); plan tests
  `milne_twist` (2.4) and `alpha_p` (3.5.a).
- Checks: the twisted action in Milne's sequence (2.4); 3.5(a)(i) for `Y = α_p`; the `p = 2` branch of the
  1.6 Check (1.6 is itself beyond the filed text).

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| "Owned elsewhere" and the *Needs* of §§1–5 (Part I §3(g), ADL §1(g), … as mapped by the design) | Conventions; layers' prose, *Needs:* lines, Dependencies | same ids, now written with a section sign (`CrystalsAndSyntomicWindows §2.3(g)`) |
| §3(a) Integration after an extension | 2.3(a) | same; a route sentence says its last identity is (c)'s characterisation; the plan schedules it after (c) |
| §4 Nearest text | 2.4, Nearest text | corrected: F03; filed "`0 → R¹f_*N → 𝔫 ⊗ Ω¹_closed → 𝔫 ⊗ Ω¹ → 0`" with the plain action → "`𝔫 ⊗_(O_X) Ω¹_(X′/S),closed → 𝔫 ⊗_(O_X) Ω¹_(X/S)`", `f` acting on the forms of `X′` as `f^p` |
| §5(a), route of (i) | 3.5(a) | corrected: F02; filed "a point of G_B (Addition 2 (a))" → "(Addition 2(d) …; `Y` need not be smooth)"; statements (i), (ii) same |
| Addition 2 | Exact supplier contracts, From AbelianSchemesAndArithmeticModuli; gaps entry | (a)–(c) same; clause (d) added (beyond the filed text) |
