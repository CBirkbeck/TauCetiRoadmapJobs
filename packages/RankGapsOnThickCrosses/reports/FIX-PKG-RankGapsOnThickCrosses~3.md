# FIX-PKG-RankGapsOnThickCrosses~3

Repair of the review REV-PKG-RankGapsOnThickCrosses~2 (three findings, one small correction).
Files changed: `packages/RankGapsOnThickCrosses/README.md` and
`packages/RankGapsOnThickCrosses/additions/ample-line-bundle-regularity.md`. `Suggested.lean`,
`metadata.toml`, `sources.toml`, `additions.json`, `design/plan.json` and the other units are
unchanged.

## F01 (P2) — applied

Verified. Mathlib `SheafOfModules.GeneratingSections` is generation of the sheaf, and the reviewer's
instance is right: on `ℙ¹` with `d = 2`, `C₀ = 4`, the sheaf generators `x⁴, y⁴` and `x⁵, y⁵` give
products spanning 2 of the 5 dimensions of `H⁰(O(4))` and 6 of the 7 of `H⁰(O(6))` (`x³y³`
missed), so the kernel `K` of `O(−4)² ⊕ O(−5)² → O` has `H¹(K(6)) = coker(6 → 7) = k`.

Old → new (AMAG addition 1.8, *Regular resolutions*): "finitely many generating sections of
`M ⊗ L^c`" → "finitely many generators of the finite `A`-module `H⁰(X, M ⊗ L^c)`
(SchemeAndStackFoundations §2.6), which generate the sheaf by (b)"; spanning stated over `A`; kernel
regularity derived from the long exact sequence. The reviewer's instance is added as a Check.

Pattern search: every other use of global generation in the README and the eleven units (§2.6
readiness, §6.2(iii) jointly injective morphisms, §6.4 frames at the marked points, AMAG 1.10(b))
uses generation of the sheaf or of a fibre, never spanning of `H⁰`; nothing else changed.

## F02 (P2) — applied

Verified. The filed Conventions (ii) and §1(a) present functions as families of germs, line bundles
as submodules of families, and impose the three pointwise normalisations; OAI26lib
`SurfaceFlags/Basic.lean`, `BFlag`, has exactly the fields `normalize_z`, `normalize_y`,
`normalize_x`, `reg_mark`, and `SurfaceFlags/Board.lean`, `Panel.Tilt`, states the tilt conditions as
equalities of families (`raw_x`, …, `line_H`). The design and the package had neither the
presentation nor a comparison, and no earlier report has a `corrected:` row for it.

Old → new: new section §1.5 *Presentation by families of germs*: germ line bundles in `Π_X`
(SchemeAndStackFoundations §2.5), normalised flags with the filed normalisation, tilts in families;
targets (i) existence (unique when `H_x = H`), (ii) pull-backs, (iii) tilts in families = tilts with
`φ_x = φ`; two Checks. Pointers added in Convention (ii), Dependencies, Scope and contracts.

The comparison of tilts is stated where it is true. A tilt of §1.3 carries two isomorphisms; on a
flag with `H_x = H` it is a tilt in families exactly when `φ_x = φ` (route: the frames are `z`, `y`
or `x` at each point and `T` preserves the three loci, so the frame equations give `ε_p = 1`). The
Check on `𝔸²_{𝔽₃}` (`t ↦ 2t³`, `v ↦ v³`, `φ_x = 2·id`, `φ = id`) shows a tilt of §1.3 that is no
tilt in families, so the converse without `φ_x = φ` would be false. The filed tilts are thus the
special case `φ_x = φ` of the README's, and every theorem about tilts and boards applies to them.

## F03 (P1) — applied

Verified. The filed text gives T1/T2 statuses and "proved in the collection's Lean development" for
§§1(d), 2(c), 2(e), 2(h), 3(b)–(c), 4, 5(a)–(b), 6(b)–(d), 7(b), the loom statement as T1, §3(a) as
"applied from the home", and §2(g) as an outline with a partial Lean counterpart. The package had
only the blanket "Lean forms of most definitions and statements … its proofs are not relied on".
The witness holds: `UniformRankGap/Approx.lean`, `eventually_approx`, has a proof term ending with
`(ha e).row_eq`.

Old → new: *Provenance* → *Provenance and status*, defining T1, T2, "proved in OAI26lib", outline,
definitions and applied, and restoring that OAI26lib supplies (EB) by its own term. Every section's
Locator paragraph gains a `Status:` line as filed, e.g. §4.2 "T2; proved in OAI26lib … by
eventually_approx"; §2.7 "outline", with the restricted AbsClass assertions.

The status lines, section by section: definitions for 1.1–1.3, 2.1, 2.2, 2.4, 2.6, 4.1, 6.1 and
7.1; T2 and proved for 1.4, 2.3, 2.5, 2.8, 3.2, 3.3, 4.2, 5.1, 6.2 and 6.3; T1 (and proved) for 5.2
(given 5.1) and 6.4; 7.2 mixed ((i), (v) T2; (ii)–(iv), (vi) T1); 2.9 definitions with the loom
statement T1; 3.1 applied from AlgebraicModuliForArithmeticGeometry §1.8; 1.5 and 2.10 written
here. Where a section is more general than OAI26lib's form, the paragraph says the status describes
OAI26lib's presentation.

Other places carrying the same blanket wording: none besides the provenance paragraph.

## Checks run

- `lake env lean packages/RankGapsOnThickCrosses/Suggested.lean` (from the pinned content checkout):
  exit 0, no output. `Suggested.lean` is unchanged and declares nothing (its docstring names the
  headlines not statable at the pins), so the `#check @name` comparison has no declaration to
  compare; the unchanged AMAG addition `.lean` was not re-elaborated (F01 changed prose only).
- Dependency check: `depcheck: 66 roadmaps, 235 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS
  and UNSECTIONED (a roadmap new to main) block)`.
- `roadmaps resolve` on the README (main now at 09c836b): the five leads are SSF §§2.26–2.29 and
  HRPO §2.30, this package's own additions; no Lean name found nowhere. On main 09c836b SSF Layer 0
  still ends at 0.31, Layer 2 at 2.25, and AMAG Layer 1 at 1.7a, so the additions' ids 0.32–0.34,
  2.26–2.29 and 1.8–1.10 are still the next free ones.
- Ownership of the new §1.5: `roadmaps grep` for families of germs, germ line bundles and normalised
  flags on main and the open heads, and a grep of the board packages, find no other owner; the sheaf
  of families is cited as the Godement term of SSF §2.5.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| AMAG 1.8 resolutions, spanning | `ℙ¹_k`, `M = O`, `a = 0`, `d = 2`, `C₀ = 4`; sheaf generators `x⁴,y⁴,x⁵,y⁵` | deg 4: span 2 vs `h⁰ = 5`; deg 6: span 6 vs 7; `H¹(K(6)) = 7 − 6 = 1` | old step false | repaired |
| AMAG 1.8 repaired step | same, `k`-bases (5 and 6 monomials) | deg 4: 5 = 5; deg 5: 6 = 6; deg 6: every `x^a y^b`, `a + b = 6`, is `x^i y^{4−i}` times a quadric: 7 = 7 | spans every degree ≥ 4 | Check added |
| AMAG 1.8, base ring | `ℙ¹_ℤ`, `M = O` | `H⁰(O(4)) = ℤ⁵`, 5 generators; `M = 0`: no generator, `K = 0` | finite generation used | none |
| §1.5 normalisation | `Spec ℚ`, `H_x = H = O`, `x = y = w = 1` | trivial frame `z = 2 ≠ 1`; frame `z`: `x = y = w = 1/2`, `z = 1` | presentation is a choice | Check |
| §1.5 no common zero | point with `y, w ∈ 𝔪` | `z = y + w ∈ 𝔪`, so `normalize_x` forces `x(p) = 1` | normalisation ⇒ no common zero | stated |
| §1.5(i) uniqueness | `Spec ℚ`, `H_x`, `H` two copies of `O`; then `H_x = H` | `x(p)` may be 1 or 2 (frame free); with `H_x = H`, `x(p) = 1/2` forced | unique iff `H_x = H` (up to marks off `U_z`) | stated |
| §1.5(ii) pull-back | closed point `κ(p) ← O_{X,p}` | unit ↦ unit, `𝔪` ↦ 0 | conditions pass | none |
| §1.5(iii) tilts | `𝔸²_{𝔽₃}`, `x = t`, `y = 1`, `w = 0`, `T^#: t ↦ 2t³, v ↦ v³` | rank 9 = 3²; `φ_x(T^*x) = 2·2t³ = t³`; `T^♮x = 2t³ ≠ t³` | tilt of §1.3, not in families | Check; `φ_x = φ` in (iii) |
| §1.5(iii) Frobenius | same flag, `T = F` (`t ↦ t³`) | `F^♮x = t³ = x³`, `F^♮y = 1`, `F^♮H = H³` | tilt in families | none |
| §1.5(iii) degenerate | `X = ∅`; `T = id`, `r = 1` | vacuous; `id` is a tilt in families iff `φ_x = φ = id` | consistent with §1.3 Checks | none |
| §2.7 status | AbsClass, `exists_class`, `zero_iff`, `br_zero_iff` | `br_zero_iff`: image `= 0 ↔ ∃ T, curv T = g` on `X` (applied at `η` for (iii)) | restricted counterpart only | stated |
| §4.2 status | `eventually_approx` | statement `∀ᶠ n, Approx n (n³ − c)` for `[PerfectField k]`; term present | proved, perfect field | stated |
| §5.1/5.2 status | `RankOneProof` instance; `barrier [Slab.RankOne]` | threshold `2·cd + 2·cx + ct`, matching the route's `C = 2c_D + 2c_X + c_⊗` | T2; T1 given 5.1 | stated |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Conventions (ii) (functions as families of germs, line bundles of families, equalities of families) | Convention (ii) and §1.5 | reworded: the presentation is §1.5's definitions; Convention (ii) points to it |
| Scope, "What the statuses mean" | Scope and ownership, *Provenance and status* | reworded |
| Conventions (iii) (EB as a class, supplied by the library's own term) | *Provenance and status*, first bullet | same (the supplied term restored) |
| §1 (a)–(c) flags with normalisation; tilts as equalities of families; statuses | §§1.1–1.3 (intrinsic form) and §1.5 (filed form, with comparison) | reworded; the intrinsic tilt is more general (`φ_x ≠ φ` allowed), the filed tilt is its case `φ_x = φ` by §1.5(iii) |
| §1 (d) status T2, proved | §1.4 Status line | same |
| §2 statuses ((a), (b), (d), (f), (i) definitions; loom T1; (c), (e), (h) T2 proved; (g) outline with the restricted Lean assertions) | Status lines of §§2.1–2.9 | same; the filed "sign of the weight not decided" is not repeated, since §2.7 decides the sign with LIE08, as in the accepted design |
| §3 statuses ((a) applied; (b), (c) T2 proved) | §§3.1–3.3 | same |
| §4 status (statement T2, proved) | §4.2 | same |
| §5 statuses ((a) T2, (b) T1 given (a), both proved) | §§5.1–5.2 | same |
| §6 statuses ((b), (c) T2, (d) T1, all proved) | §§6.1–6.4 | same |
| §7 statuses ((b)(i), (v) T2; (ii)–(iv), (vi) T1; all proved, (v), (vi) in the forms located) | §§7.1–7.2 | same |

## Beyond the filed text

- §1.5's comparison targets (i)–(iii) and its two Checks.
- The status vocabulary *outline*, *applied* and "written here" for §§1.5 and 2.10.
- The F01 Check in the AMAG addition.

## Doubts about the filed text

- The statuses stay as filed. The proof terms were seen for the declarations named in the new
  status lines. The cached OAI26lib files of the folder contain no `sorry`; the word "admit" occurs
  only in comments. Files not opened here (Gerbes/SheafMap.lean, Gerbes/SheafTensor.lean,
  UniformRankGap/EvalLift.lean) were not checked. OAI26lib was read as text, not compiled.

## For the maintainer

- C01 (number collision of SSF §§0.32–0.34 with the open revision #4629) is right and needs no edit
  here: the second to merge renumbers its additions and their citations.
- New section §1.5 in this roadmap; no section or name other roadmaps cite changed. The filed
  consumers TwistedBundlesAndHermitianPencils Parts II–III cite §§1.1–1.2 and Convention (ii), whose
  meaning is unchanged.
- No untrusted text asked for any action.
