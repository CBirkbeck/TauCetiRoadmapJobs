# FIX-RT-CrystalsAndSyntomicWindowsPartIV~2: repair of red-team round 2 (passes a and b)

Pass a accepted with four small corrections and one note. Pass b raised one finding (F01, P2), one
small correction and two notes. The findings overlap: 2b/F01 and 2a/C03 both ask for the frame
sections of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII that own the tilde module and base
change; 2a/C01 and 2b/C01 are the same Check; 2a/C04 and 2b/N02 are the same needs line; 2a/N01 and
2b/N01 are the same note. Each is settled once below. No stated result changed.

## RT-CrystalsAndSyntomicWindowsPartIV~2b/F01, RT-CrystalsAndSyntomicWindowsPartIV~2a/C03 (P2) — applied

The finding holds. On main, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.8 is the invariant tilde
module (`φ*L ⊕ φ*T` in normal coordinates), §0.9 is the strict base change of tilde modules, and §0.12
is the base change of displays along a strict frame map. Before this round the README cited only §§0.3,
0.6 and 0.11, and 3.7(b) cited only Lau for base change.

Changes:
- 3.4(d): "out of Tau Ceti's tilde module `τ M₁` (`TauCeti.DisplayFrame.Tilde`; …)" → "out of the
  tilde module `τ M₁` (FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.8, read over `F_σ`; Tau
  Ceti `TauCeti.DisplayFrame.Tilde`; …)".
- 3.7(b): "the base change of `Δ_X(s, σ)` along it" now adds "(FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII
  §0.12, its displays read over `F_σ` as above)". The Lau14 locator stays as the source of the matrix
  rule.
- 3.7 route (b): new opening. The base-changed pair is `(M(T′), D·M(T′))`, and `Ψ` is transported
  through the §0.9 isomorphism, which sends `1 ⊗ [e]₁` and `1 ⊗ [e]` to the symbols of `M(T′)`, so the
  matrix of `Ψ` becomes `φ(P)`.
- *Needs:* lines and the Layer 3 Dependencies:
  - 3.4: "§§0.3, 0.6 and 0.11" → "§§0.3, 0.6, 0.8 and 0.11".
  - 3.7: "§0.11" → "§§0.9, 0.11 and 0.12".
- Scope bullet on frames: it now names the tilde module and its base change, and the display and its
  base change, citing §§0.3, 0.6, 0.8, 0.9, 0.11 and 0.12.
- Contracts: new bullets for §0.8, §0.9 and §0.12, placed in id order.

Pattern. Three more places name the tilde module: the Conventions bullet *Acceptance test*, the module
docstring of `Suggested.lean`, and `### From Tau Ceti`. All three say what Tau Ceti has at the pin
(`TauCeti.DisplayFrame.Tilde`), which is true, so they stay unchanged.

No other sentence uses base change of a display. 3.4(i)(6) speaks of the base change of a crystal,
and its owner is AbelianSchemesAndArithmeticModuli.

No new roadmap edge: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII was already a supplier.

Both open revisions of that roadmap keep §§0.8, 0.9 and 0.12 under the same headings at their heads.

## RT-CrystalsAndSyntomicWindowsPartIV~2a/C01, RT-CrystalsAndSyntomicWindowsPartIV~2b/C01 (small correction) — applied

Second Check of 2.2(b): "when `p` is regular on `T`: its weak logarithm `v` has `p·v = 0` (additivity
and uniqueness)" → "when `T` is a good test ring: `x` has a weak logarithm `v` (`E` is arc-liftable,
CrystalsAndSyntomicWindowsPartIII §§4.4(d) and 4.4(f)), `p·v` is one of `p·x = 0`, and so is `0`, so
`p·v = 0` (additivity and uniqueness over a test ring), `v = 0` as `p` is regular on `T`".

Existence in §4.4(f) needs `p` prime, `G` arc-liftable and a test ring. The supplier's design text
confirms this, and the existing (S5) already cites §§4.4(d) and 4.4(f).

Pattern. The other arguments from uniqueness of the weak logarithm are (S3) and (S5) of 2.2(b) and
Steps 3–5 of 2.2(d). All of them already sit at a test ring.

## RT-CrystalsAndSyntomicWindowsPartIV~2a/C02 (small correction) — applied

Last Check of 3.4(d): "unlike Zink's frame, whose constant `2 − [4]` differs from `2`" → "unlike
Zink's frame over `ℤ_2`, whose constant `2 − [4]` has ghost components `2 − 4^(2ⁿ)`, that is `−2, −14,
−254, …`, and differs from `2` (Zink's frame over a ring `R` has constant `2` exactly when `4R = 0`, as
for `R = ℤ/4` or `𝔽_2`: …§0.3, Checks)".

Pattern: no other sentence mentions Zink's frame or `2 − [4]`.

## RT-CrystalsAndSyntomicWindowsPartIV~2a/C04, RT-CrystalsAndSyntomicWindowsPartIV~2b/N02 (small correction) — applied

Changes:
- The 3.4 *Needs:* line gains "AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7 and A4.CR.7.2 (for
  the comparison of (i) only)".
- The Layer 3 Dependencies for 3.4 gain "and, for the comparison of (i) only,
  AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7 and A4.CR.7.2".
- `## Exact supplier contracts` has a new subsection, `### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli`.
  It says what the four sections state and that only 3.4(i) uses them, by no route.

This carries the filed needs line of §4 ("comparison only"). All four headings exist on main (A4.2,
A4.6, A4.7, A4.CR.7.2). The 3.6 needs line already uses the same "(for … only)" form.

The contract subsection reverses the round-1 answer to 1a/N03. That answer held only while no
*Needs:* line named this roadmap. Now that one does, a supplier on a needs line with no contract entry
would be inconsistent.

The depcheck gains exactly this one edge (1040 → 1041). AbelianSchemesAndArithmeticModuli is on main and
earlier in the order.

## RT-CrystalsAndSyntomicWindowsPartIV~2a/N01, RT-CrystalsAndSyntomicWindowsPartIV~2b/N01 (format note) — not actionable in this package: the four family suppliers are not readable roadmaps yet, so their signed ids are refused on a *Needs:* line; the change belongs to the port

Both notes ask that the signed ids of the Dependencies paragraphs go on the six *Needs:* lines "when
they are readable as roadmaps". Both say the reason for waiting still holds.

The four suppliers are CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII,
CrystalsAndSyntomicWindowsPartIII and AbelianDualityAndLiftingPartII:
- none is on content main;
- none appears in the open roadmap pull requests listed for this job;
- `roadmaps resolve` reports all four as "no roadmap … on main or in an open pull request".

Probe on a scratch copy: adding "CrystalsAndSyntomicWindows §2.3(b)" to the 3.7 *Needs:* line gives
`UNRESOLVED: …:1049: CrystalsAndSyntomicWindows §2.3: no roadmap has that name`, and the section check
reports 1 finding. Nothing was changed.

## Checks

Elaboration: `lake env lean` on `packages/CrystalsAndSyntomicWindowsPartIV/Suggested.lean`, from the
content checkout, exits 0 with no messages. The file is unchanged. It declares nothing, so there is no
`#check @name` to compare.

Dependency check (final README):

    depcheck: 161 roadmaps, 1041 edges, 0 problem(s)

There is no UPWARD, CYCLE or moved line. The README before this round, run at the same index, gives
`161 roadmaps, 1040 edges, 0 problem(s)`. One run in between gave `160 roadmaps, 1035 edges` for the
final README; that drift came from the open-PR index, not from the README.

Section check:

    sections: 0 finding(s) against 9ba955ae56d7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The new signed citations are read. A scratch copy with "§§0.9, 0.11 and 0.99" on 3.7 and "A4.77" on 3.4
gave two lines:
- `UNRESOLVED … FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.99: not in the README`
- `UNRESOLVED … AbelianSchemesAndArithmeticModuli §A4.77: not in the README`

Full gate, run on a scratch clone of content with the package as `TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIV`:
every count is 0 and the result is OK (set_option, latex, prnum, residue, private-paths, imports,
statement-hygiene, readme-ids-missing, layer-ids, target-ids, depcheck, gaps, metadata,
outside-folder, section-needs, section-check, …).

## Adversarial pass (statements written or changed)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 2.2(b) Check, kernel of `κ` | `T = ℚ`; `T = ℤ_p` (good test ring), `x` trivial mod `p`, `p·x = 0`; `p = 0` in `T` | `ℚ`: no nonzero ring under `ℚ` kills a power of `p`, so §4.4(a) is vacuous and uniqueness fails; the argument does not run. `ℤ_p`: `v` exists (§§4.4(d), (f)); `v+…+v` (`p` times) is a weak logarithm of `p·x = 0`, and `0` is one; by uniqueness `p·v = 0` in `ℤ_p^Idx`, so `v = 0` and `κ(x) = vec(0) = 0`. `p = 0` in `T`: `x = 0` (first Check) | true as restated; the old hypothesis was too weak | restated |
| 3.4(d) Check, `p = 2` | `R = ℤ_2`, `ℤ/4`, `𝔽_2`; `F_σ` over `ℤ_2`, `σ = id` | `w_n([4]) = 4^(2ⁿ)`: `4, 16, 256`; ghost of `2 − [4]` is `−2, −14, −254 ≠ 2`. `ℤ/4`, `𝔽_2`: `4 = 0`, so `[4] = 0` and `θ = 2`. `F_σ`: `σ(2a) = 2σ(a) = 2·σ_div(2a)`, so `θ = 2` | true over `ℤ_2` only, as restated | bounded to `ℤ_2` |
| 3.4(d), map `τ M₁ → M` (citation only) | `n = 1`, `p = 3`, `P = [[0,1],[1,0]]`, `σ = id` | `[e_vec]₁ ↦ F₁(De_vec) = Pe_vec = (1, 0)`; `[e_Lie] ↦ F(e_Lie) = PEe_Lie = Pe_Lie = (0, 1)`: matrix `P`. §0.8's normal coordinates `φ*L ⊕ φ*T` ↔ `[e]₁`, `[e]` | unchanged; §0.8 states the object | citation added |
| 3.7(b), base change | `φ = id`, `T′ = T`; strictness of `F_σ → F_σ′`; extended filtration | `φ(σ_div(pa)) = φσ(a) = σ′φ(a) = σ′_div(φ(pa))`, so the map is strict. Pair: `T′⊗L + pT′·M(T′) = T′_vec ⊕ pT′_Lie = D·M(T′)`. `Ψ′([e′]) = 1 ⊗ Σ P_ie e_i = Σ φ(P_ie) e′_i`, so its matrix is `φ(P) = P_(φ∘s,σ′)` (3.4(d)(iv)). At `φ = id`: `P′ = P`, the §0.12 Check "identity base change preserves `Ψ`" | true | §0.12 cited, route through §0.9 |
| 3.4 Needs, AbelianSchemesAndArithmeticModuli | ids on main; a bogus `A4.77` | headings at A4.2, A4.6, A4.7, A4.CR.7.2 found; `A4.77` refused | the citations resolve | needs line and Dependencies |
| contract §§0.8, 0.9, 0.12 | the text on main | §0.8: functorial in a normal pair, `φ*L ⊕ φ*T`. §0.9: natural, compatible with successive strict maps. §0.12: `Ψ′` through the inverse of the §0.9 isomorphism, functorial on display morphisms | match | three bullets |
| contract AbelianSchemesAndArithmeticModuli | §A4.2 on main | "`Lie E(A)` is the dual of `H¹_dR(A/S)`", "`0 → ω_A → H¹_dR → Lie(A^∨) → 0`"; §A4.CR.7.2 "contravariant crystalline Dieudonné crystal" | match | new subsection |

## Citation table

These are the citations of the changed sections:
- 2.2: one Check;
- 3.4: (d), a Check, the *Needs:* line, the Dependencies;
- 3.7: (b), its route, the *Needs:* line, the Dependencies.

FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and AbelianSchemesAndArithmeticModuli were read on
main. CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartIII were read in their design texts
on the board.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | CrystalsAndSyntomicWindowsPartIII §§4.4(d), 4.4(f) (Check) | yes (board design) | yes | (f): existence for `p` prime, `G` arc-liftable, a test ring; additivity; uniqueness over a test ring. (d): the total space is arc-liftable |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.8, 0.11 | yes (main) | yes | §0.8: tilde module of a normal pair over any frame; §0.3 Check: `2 − [4] = 2` iff `4R = 0` |
| 3.4 | AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7, A4.CR.7.2 | yes (main) | yes, for the comparison of (i) | no route uses them |
| 3.4 | the four family suppliers (via the Dependencies pointer) | yes (board designs) | yes | unchanged this round; both reviews re-verified every clause |
| 3.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.9, 0.11, 0.12 | yes (main) | yes | §0.12: a strict frame map sends `(M, M₁, Ψ)` to the base-changed display, functorially |
| 3.7 | CrystalsAndSyntomicWindows §2.3(b) | yes (board design) | yes | `Fr_B∘f = f^(p)∘Fr_A`; `V∘Fr = p`, `Fr∘V = p` |

## For the maintainer

- New roadmap edge: AbelianSchemesAndArithmeticModuli. It is on main and earlier in the order, and only
  the comparison of 3.4(i) uses it.
- New citations of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII: §§0.8, 0.9 and 0.12. Both open
  revisions of that roadmap keep these ids.
- No section id, clause letter, label or Lean name of this roadmap changed. `Suggested.lean`,
  `sources.toml`, `metadata.toml`, `additions.json` (empty) and `design/plan.json` are unchanged. No
  source was added.
- At the port: put the signed ids of the Dependencies paragraphs on the six *Needs:* lines (2a/N01,
  2b/N01).

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §4, needs line: AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7, A4.CR.7.2 (comparison only) | 3.4 *Needs:* line and Layer 3 Dependencies | same: the filed citation, now on the needs line, "(for the comparison of (i) only)" |
| §4, needs line: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.11 | 3.4 *Needs:* line | same; §0.8 added beside them |
| §4 (d), the display | 3.4(d) | same statement; a citation added to one sentence; one Check bounded to `ℤ_2` |
| §2 (b), the shell of a lifting | 2.2(b) | same statement; one Check's hypothesis corrected |

## Beyond the filed text

- The FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.8, 0.9 and 0.12 citations in 3.4(d), 3.7(b)
  and its route, the *Needs:* lines, the Dependencies, Scope and the contracts.
- The contract subsection for AbelianSchemesAndArithmeticModuli.
- 3.7 is not a filed section.

## Doubts about the filed text

- None.
