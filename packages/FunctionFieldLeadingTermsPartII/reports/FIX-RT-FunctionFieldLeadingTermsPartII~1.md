# FIX-RT-FunctionFieldLeadingTermsPartII~1: red-team round 1 repaired

Reviews: `RT-FunctionFieldLeadingTermsPartII~1a` (needs_changes: F01, C01, C02, N01, N02) and
`RT-FunctionFieldLeadingTermsPartII~1b` (accepted: C01, C02, C03, N01, N02, one question). Overlaps settled
once: 1a/C01 with 1b/C03 (the id 6.16), 1a/C02 with 1b/C02 (the route of 3.10), 1a/N01 with 1b/N01
(Check-only needs). Files changed: `packages/FunctionFieldLeadingTermsPartII/README.md` only.
`Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, the unit under `additions/` and
`design/plan.json` are unchanged.

## RT-FunctionFieldLeadingTermsPartII~1a/F01 (P2) — applied differently

Old → new: `Name (its section §id, clauses)` → `Name §id (clauses)` for the 26 *Needs:* citations of the
five suppliers that are open roadmap pull requests (CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnTori,
AbelianDualityOnToriPartII, AbelianDualityAndLifting, NeronModelsAndHeightsPartII), on 17 *Needs:* lines.
The three board-only suppliers keep the parenthetical form; the Conventions bullet names only them.

Why differently. The review is right that the parenthetical form is not read (its own control, and mine
below). For the five open-PR suppliers the signed form is read at their heads with no finding. For the three
others, which are board packages with no README on the content repository's main or in an open roadmap pull
request, the signed form makes the section check refuse the README: the probe below signs one of them and
gets `UNRESOLVED: … FunctionFieldLeadingTerms §1.27: no roadmap has that name`, which blocks submission
(the check's own summary lists UNRESOLVED as blocking). This is the treatment FunctionFieldLeadingTerms
itself received in its rounds 1 and 2; the supplier edges stay visible to the dependency check, which reads
the signed citations of the Dependencies paragraphs and the contracts.

Method. A script parsed each `Name (its section(s) …)` with balanced parentheses and rewrote it as
`Name §a (clauses) and Name §b (clauses)` (two sections of one roadmap: the name repeated before each, as
the review asks; `AbelianDualityOnTori §§2.14 and 3.9` where no clause follows); each of the 17 changed
*Needs:* paragraphs was re-wrapped without breaking inside a code span, between a name and its sign, or
after `Layer`. Every change was read line by line. The Conventions example was rewritten by hand.

Evidence that the new form is read (probe copy, `gate --sections`): six controls added to the edited README —
`FunctionFieldLeadingTerms §1.27 (clause (a))` signed on 1.1, and the bogus ids
`CrystalsAndSyntomicWindowsPartVI §9.93` (1.2), `AbelianDualityOnTori §9.97` (1.5),
`NeronModelsAndHeightsPartII §9.96` (2.7), `AbelianDualityOnToriPartII §9.95` (3.12),
`AbelianDualityAndLifting §9.94` (4.14). Result, exactly six lines and nothing else:

    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:192: FunctionFieldLeadingTerms §1.27: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:245: CrystalsAndSyntomicWindowsPartVI §9.93: not in the README
    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:400: AbelianDualityOnTori §9.97: not in the README
    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:559: NeronModelsAndHeightsPartII §9.96: not in the README
    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:836: AbelianDualityOnToriPartII §9.95: not in the README
    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:974: AbelianDualityAndLifting §9.94: not in the README

Before the change the check read only NeronModelsAndHeights and DivisorClassesOnSurfacesOverFiniteFieldsPartIII
at their heads; after it, all seven open-PR suppliers (output under Checks).

## RT-FunctionFieldLeadingTermsPartII~1a/C01, RT-FunctionFieldLeadingTermsPartII~1b/C03 (small correction) — not actionable in this package: the unit must carry main's next free id, and which of the two 6.16 additions is renumbered depends on which pull request merges first, which the worker settles at the port

Both remarks are true: Layer 6 of NeronModelsAndSemistableAbelianVarieties ends at `### 6.15` on main, this
package's unit and the unit of DivisorClassesOnSurfacesOverFiniteFieldsPartIII (open roadmap PR 8864 at
f01f9a3, *The localization description over a Dedekind scheme of finite type over `ℤ`*) both take 6.16, and
neither review asks for an edit. The rule fixes the id to main's next free one (the worker refuses another;
`additions.apply_package` on main gives no remap), and the second to merge renumbers its addition and its
citations. This README cites the other unit by its title only, so nothing here points at the wrong section.

## RT-FunctionFieldLeadingTermsPartII~1a/C02, RT-FunctionFieldLeadingTermsPartII~1b/C02 (small correction) — applied

Old → new (3.10 route): "The same identification is the abelian-scheme case, clause (d), of … §6.16" →
"The route rests on that clause; NeronModelsAndSemistableAbelianVarieties §6.16 … is the general form beside
it, for the identity component of the Néron model over any dense open, and its abelian-scheme clause (d)
derives the same identification from that form." The *Needs:* item and the Layer 3 Dependencies now say
"whose clause (d) derives that window clause from the connected form".

Evidence: DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3(b) at f01f9a3 states, for a window `U` and an
abelian scheme over `U`, injectivity of `H¹(U, G_U) → H¹(K, A)` with image the classes trivial at the places
of `U`, and `Ш(A/K)` as the classes trivial outside `U`: the step of 3.10(a) exactly; 3.10(b) and 3.12(b)
use §2.3 alone. The unit stays on the *Needs:* line of 3.10 because the filed §10 lists it there ("the case
used here"); the new wording makes it the source of that clause in the case read, not a second input.
Pattern: Scope ("whose abelian-scheme clause 3.10 reads") and the contracts ("its clause (d), for 3.10")
agree with the new route and are unchanged.

## RT-FunctionFieldLeadingTermsPartII~1a/N01, RT-FunctionFieldLeadingTermsPartII~1b/N01 (format note) — applied differently

Old → new: added to *Needs:* lines, marked: 1.2 `AbelianDualityOnTori §1.5 (clauses (a) and (c), for the
Check only)`; 1.3 `AbelianDualityOnTori §2.8 (clause (c), for the first Check only)`; 3.12
`AbelianDualityOnTori §2.8 (clause (c), for the Check only)`; 4.18 CrystalsAndSyntomicWindowsPartVII §2.2,
clause (f), "for the Check only"; 4.25 gains 4.14 (a route need). Layers 1, 3, 4 Dependencies say the same.

Differently for 4.13: its Checks used 4.16 and 4.17(b), later sections of the same layer; listing them would
hold the definitions of 4.13, which FunctionFieldLeadingTermsPartIII consumes, behind 4.17. The Checks are
made self-contained instead: the exponent Check counts `2j − 1` indices per coordinate (with the values at
`j = 1` and `j = 0`), and the constant-family Check computes the index of the points trivial modulo `u^j`
directly (`4·3^(j−1)`: reduction onto `E₀(𝔽_3)`, then one factor `3` per step). 4.25 is listed as a route
need because its route uses 4.14(d), not only its Check. Pattern (a scan of every section for supplier and
own ids its body names but its *Needs:* line lacks): 4.17's Check and 4.25's Check named "the constant
family of 4.13" for their set-up only; both now describe the family themselves, so no hidden reverse edge
to 4.13 arises. Other hits are forward pointers ("the instance is 3.12", "1.23 proves (HS)") and the
comparisons of 2.7(c), 4.14 (§2.11) and 4.21(a), none a prerequisite. No cycle: 4.14 needs no section of
this roadmap.

## RT-FunctionFieldLeadingTermsPartII~1a/N02 (format note) — applied differently

Old → new (Summary, fourth bullet), appended: "A lemma on the way to that package, it is the one headline of
this part that the pinned libraries can state, and the acceptance test states it."

Differently: the review's wording "the one statement of this part statable at the pins" would be false — the
coinvariants lemma 1.5(a), Lang for units 1.5(b) and the counting lemma 4.15(a) are statable at the pins too
(the module docstring of `Suggested.lean` says they stay in the README as lemmas); it is the one *headline*
that is.

## RT-FunctionFieldLeadingTermsPartII~1b/C01 (small correction) — applied

Old → new: "end classes" in 1.2(a), 1.2(b), the 1.2 route and the 1.3(b) route → the classes of the points
in `H⁰(Spec L_p, A)`: `Δ` sends `[y]` to the connecting map's image of the classes of the `y_v`; in 1.3(b)
`y` is the class of `(x, (res_v(x) − f(u_v))_v)`, `z` that of `(u_v)_v`, and `−∂ b = δ z`.

Evidence: CrystalsAndSyntomicWindowsPartVI §1.1(i) at 9fd16aa defines the end classes as the map
`∏_v A(tip_v) → H¹(C)`, the isomorphism with `H⁰(L_v)` followed by `δ`. Its boundary clause (j) asks
`y ∈ H⁰(S′)` and `z ∈ H⁰(T₀)` with `H⁰(d′) y = H⁰(i) z`: here `H⁰(d′)(x, e) = (res_v x − e_v)_v = (f(u_v))_v`
for `e_v = res_v(x) − f(u_v) ∈ ar_v(D₂)`, which is the image of `z`. The Conventions, Scope and contracts use
"end classes" in the supplier's sense and are unchanged.

## RT-FunctionFieldLeadingTermsPartII~1b/N02 (format note) — applied

Old → new (4.14 only): the rational `v` of `Cost(v, H, K)` is `μ`, the subgroup `K ⊂ Tan` is `W`, in the
definition, (c), (d), the route and the cell Check (`μ = p/p = 1`). While there, the first Check's slip
`(#𝔾_m(𝔽_p)/#Tan)·[Tan : u·Tan]` (`#Tan` is infinite) is corrected to `#Tan_t 𝔾_m`, with the value
`((p − 1)/p)·p = p − 1`. `D` keeps its two meanings, which the README already separates.

## The questions of the reviews

- 1b (1.23 against 3.12(a)): the first reading is meant. The assembly file (OAI26lib, at commit 25d68c0)
  applies `OAI.AlgebraicGeometry.FunctionFieldBSD.HS.functionBSD` (OAI26lib assembly file lines 185, 279,
  287, 328, 490) and declares no theorem of that name; it comes from a file the assembly file imports. 1.23
  now says so in one clause: "its assembly file applies the term HS.functionBSD of that class, declared in a
  file the assembly file imports and this roadmap does not read".
- 1a (CrystalsAndSyntomicWindowsPartVII §1.10 and projectivity): at the head of its package (board pull
  request 48443 at 0b65900), §1.10 defines families over a window with projective abelian schemes, the
  notion of FunctionFieldLeadingTerms §1.27(a). So the Conventions sentence ("in particular a family … in the
  sense of … §1.10") holds, and the Scope sentence "the same families without the projectivity … are those
  of … §1.10" was false; it now reads "CrystalsAndSyntomicWindowsPartVII §1.10 states the same notion of a
  family over a window, the projectivity of the abelian schemes included".

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2(a), restriction to the ends | `A = 𝔾_m` | `A(𝕋_p) = G_p^× = H⁰(𝕋_p, 𝔾_m)`; `cT^i ↦ c·u^i` at `0`, `c·u^(−i)` at `∞`, in `L_p^× = H⁰(Spec L_p, 𝔾_m)` | square commutes | wording only |
| 1.2(b), `Δ` | unit condition, `y = (u, 1)` | class `(1, 0) ∈ Q(D) ≅ ℤ²`; `δ(y)` = class of `(0, −y)`; `H¹(D) ≅ ℤ` by `a + b`, value `1`; `ker Δ = loc(G_p^×) = {(i, −i)}` | exact, sign as Conventions | wording only |
| 1.3(b) route | `w ∈ A₁(𝕋_p)`, `u_v = res_v w`, `x = f(w)` | `e_v = 0`, `H⁰(d′)(x, 0) = (f(u_v))_v = H⁰(i)(u)`; `left(g x) = g f w = 0 = inc(b)` for `b = 0`; `δ z = Δ([u]) = 0` | `−∂ 0 = 0` | precise `y`, `z` |
| 3.10 route | constant `E₀ × 𝕋_3`; the torsor `z² = T` of the unit's Check | §2.3(b): `ker H¹(diffMap) ≅ Ш = 0`; unit (a)+(d) with `U = 𝕋_3`: injective, classes trivial at `0`, `∞` ↔ `Ш = 0`; the class of `z² = T` has odd valuation at `0`, not in the kernel | both sources agree | role stated |
| 4.13 Check, exponent | `j = 0, 1, 2`, `d = 1, 2` | `(2j − 1)d` with natural subtraction: `0`, `d`, `3d`; indices `−j < i < j`: none, `{0}`, `{−1, 0, 1}` | agree | self-contained |
| 4.13 Check, constant family | `E₀ : y² = x³ − x` over `𝔽_3` | points `(0,0), (1,0), (2,0), ∞`: `4`; index of level `j`: `4·3^(j−1)` (`j = 1`: `4`); product `16·3^(2j−2)`; `volume·3^(2j−1) = (16/3)·3^(2j−1) = 16·3^(2j−2)` | agree | self-contained |
| 4.14, renamed | `𝔾_m`, `p = 2, 3`; `𝔾_a`, grid `u⁻¹` | `μ = (p − 1)/p`, `[Tan : u·Tan] = p`, `μ·p = p − 1 = [𝔽_p[[u]]^× : 1 + u𝔽_p[[u]]]` (`p = 2`: `1`; `p = 3`: `2`); `μ = p/p = 1`, both indices `p^(j+1)` | agree | `#Tan_t` slip fixed |
| 4.17 Check | same `E₀` | `vol_v = 4/3`, `#Q_v(j) = 3^j`, index `4·3^(j−1)` | agrees with 4.13's Check | self-contained |
| 4.25 needs and Check | `γ = 0, 1`, `j = 7` | 4.14(d): index `vol_v·#Q_v(j) = (4/3)·3^7 = 4·3^6` for both | agree; 4.14 needs no own section, no cycle | 4.14 on Needs |
| 1.23, HS.functionBSD | the assembly file | uses at lines 185, 279, 287, 328, 490; no declaration of that name | "declared in a file it imports" | one clause |
| Summary, fourth bullet | the statable statements | headlines: 3.9(b), 2.7(b), 4.13(b) not statable (docstring); 1.5(c) stated; lemmas 1.5(a), (b), 4.15(a) statable but not headlines | "one headline" true, "one statement" false | wording |
| Scope, §1.10 | CrystalsAndSyntomicWindowsPartVII §1.10 at 0b65900 | dual pair "whose abelian schemes are projective" | same notion as FunctionFieldLeadingTerms §1.27(a) | sentence corrected |

The citation rewrite changes no mathematics: every signed citation names the same section and clauses as
the parenthetical one it replaces (script output read line by line).

## Supplier citations of the changed sections

Heads read: CrystalsAndSyntomicWindowsPartVI 9fd16aa (PR 9837), AbelianDualityOnTori 3f6cbd8 (PR 9832),
AbelianDualityOnToriPartII a882d7d (PR 9800), AbelianDualityAndLifting 71c17c1 (PR 9810),
NeronModelsAndHeightsPartII ec8eeec (PR 9835), NeronModelsAndHeights 2acd001 (PR 9780),
DivisorClassesOnSurfacesOverFiniteFieldsPartIII f01f9a3 (PR 8864); content main ece7efb; board packages:
FunctionFieldLeadingTerms at c99fcde, CrystalsAndSyntomicWindows at 489a134, CrystalsAndSyntomicWindowsPartVII
at 0b65900. Every heading below was found at that copy; the clause contents were read for the rows marked
"read", and agree with both reviews' tables (same heads) for the rest.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FunctionFieldLeadingTerms §1.27 | package c99fcde | yes | families over a window, read |
| 1.1 | NeronModelsAndHeights §1.1 | open 2acd001 | yes | line, torus window, ends |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | open 9fd16aa | yes | clause (g) conditions, sound, read |
| 1.1 | CrystalsAndSyntomicWindowsPartVII §1.1 | package 0b65900 | yes | clauses (d), (g) |
| 1.1 | CrystalsAndSyntomicWindowsPartVII §1.10 | package 0b65900 | yes | families over a window, projective, read |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §0.8 | open 9fd16aa | yes | clause (a), fibre and sign, read |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §1.1 | open 9fd16aa | yes | clauses (h)–(j), read |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open f01f9a3 | yes | clause (a) |
| 1.2 | SchemeAndStackFoundations Layer 2 | open (RankGapsOnThickCrosses' section) | yes | Godement cochains, by title |
| 1.2 | FunctionFieldLeadingTerms §5.18 | package c99fcde | yes | clause (b) |
| 1.2 | AbelianDualityOnTori §1.5 | open 3f6cbd8 | yes | (a) unit condition, (c) `Pic` trivial and `H¹(Spec R, 𝔾_m) = 0`, read; Check only |
| 1.3 | CrystalsAndSyntomicWindowsPartVI §1.1 | open 9fd16aa | yes | clauses (c), (e), (j), read |
| 1.3 | FunctionFieldLeadingTerms §5.17 | package c99fcde | yes | clause (b) |
| 1.3 | FunctionFieldLeadingTerms §5.18 | package c99fcde | yes | clauses (b), (d) |
| 1.3 | AbelianDualityOnTori §2.8 | open 3f6cbd8 | yes | (c): `endPair(x) = 0` iff a global point restricts to `x`, read; first Check only |
| 1.4 | CrystalsAndSyntomicWindows §1.1 | package 489a134 | yes | clause (a) returning elements |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1 | open 9fd16aa | yes | clauses (e), (i), read |
| 1.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open f01f9a3 | yes | clauses (a), (c) |
| 1.4 | FunctionFieldLeadingTerms §5.17 | package c99fcde | yes | clause (b) |
| 1.5 | CrystalsAndSyntomicWindowsPartVI §1.1 | open 9fd16aa | yes | clause (g), read |
| 1.5 | CrystalsAndSyntomicWindowsPartVII §2.3 | package 0b65900 | yes | (a) fixed, (b) returning points |
| 1.5 | AbelianDualityOnTori §1.5 | open 3f6cbd8 | yes | clause (a), read |
| 1.5 | ReductiveGroupsPartII §RG2.3.7 | main | yes | Lang's theorem, pro-algebraic form |
| 1.23 | CrystalsAndSyntomicWindowsPartVI §0.8 | open 9fd16aa | yes | clause (c), goodness as unique divisibility, read |
| 1.23 | CrystalsAndSyntomicWindowsPartVI §1.1 | open 9fd16aa | yes | clauses (a), (e), (i) |
| 1.23 | SchemeAndStackFoundations Layer 2 | open (RankGapsOnThickCrosses' section) | yes | Godement cochains, by title |
| 1.23 | GaloisActionOnEtaleCohomology Layer 2 | open (DivisorClassesOnSurfacesOverFiniteFieldsPartIII's section) | yes | Frobenius fibre sequence, clause (a), by title |
| 1.23 | FunctionFieldLeadingTerms §5.17 | package c99fcde | yes | clause (b) |
| 2.7 | FunctionFieldLeadingTerms §1.27 | package c99fcde | yes | families, generic triple |
| 2.7 | AbelianDualityAndLifting §3.6 | open 71c17c1 | yes | (a)–(d) frames, bends, classes, row extensions, read |
| 2.7 | AbelianDualityOnTori §1.5 | open 3f6cbd8 | yes | clause (c), read |
| 2.7 | AbelianDualityOnTori §3.9 | open 3f6cbd8 | yes | clause (a), extensions at a point |
| 2.7 | NeronModelsAndHeights §2.3 | open 2acd001 | yes | identity models |
| 2.7 | NeronModelsAndHeightsPartII §3.3 | open ec8eeec | yes | (b) heights, read |
| 2.8 | AbelianDualityOnTori §1.5 | open 3f6cbd8 | yes | clause (a), orders onto `ℤ`, read |
| 2.8 | AbelianDualityOnTori §2.8 | open 3f6cbd8 | yes | (a) extensions onto on local-ring points, read |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1 | open 9fd16aa | yes | clause (g) |
| 2.24 | NeronModelsAndHeights §2.2 | open 2acd001 | yes | Néron models, sections |
| 2.24 | NeronModelsAndHeights §2.3 | open 2acd001 | yes | clauses (b), (c) |
| 2.24 | NeronModelsAndHeightsPartII §3.3 | open ec8eeec | yes | clause (b) |
| 2.24 | HeightsRationalPointsAndObstructions Layer 1 | open (NeronModelsAndHeightsPartII's §1.20) | yes | by title; clauses (a), (e) |
| 2.24 | SchemeAndStackFoundations §3.4 | main | yes | excision clause |
| 2.24 | AbelianDualityAndLifting §3.6 | open 71c17c1 | yes | (d) lifting criterion, read |
| 2.24 | AbelianDualityOnTori §1.5 | open 3f6cbd8 | yes | (b) PID, (c) trivial Picard group, read |
| 2.24 | AbelianDualityOnTori §3.9 | open 3f6cbd8 | yes | clause (a) |
| 2.24 | CrystalsAndSyntomicWindowsPartVII §1.1 | package 0b65900 | yes | clause (g) |
| 3.9 | FunctionFieldLeadingTerms §1.27 | package c99fcde | yes | families |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | open 9fd16aa | yes | frames, cup, conditions |
| 3.9 | AbelianDualityOnTori §2.6 | open 3f6cbd8 | yes | (b) `Splits`, read |
| 3.9 | NeronModelsAndHeightsPartII §3.3 | open ec8eeec | yes | clause (b) |
| 3.9 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open f01f9a3 | yes | `Ш(A/K)` |
| 3.10 | FunctionFieldLeadingTerms §1.27 | package c99fcde | yes | families |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open f01f9a3 | yes | sheaf of points, `Ш` |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | open f01f9a3 | yes | (b) the window clause, read |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §1.1 | package 0b65900 | yes | clause (c) the ends |
| 3.10 | NeronModelsAndHeights §1.1 | open 2acd001 | yes | clause (b) |
| 3.10 | NeronModelsAndSemistableAbelianVarieties §6.16 | the unit of this package | yes | by title on the line; (a), (d) give the window clause, read |
| 3.10 | SchemeAndStackFoundations Layer 2 | open (RankGapsOnThickCrosses' section) | yes | Godement cochains, by title |
| 3.11 | FunctionFieldLeadingTerms §5.18 | package c99fcde | yes | clause (d) |
| 3.11 | AbelianDualityOnTori §2.6 | open 3f6cbd8 | yes | clause (b) |
| 3.12 | FunctionFieldLeadingTerms §5.18 | package c99fcde | yes | clause (c) |
| 3.12 | AbelianDualityAndLifting §3.6 | open 71c17c1 | yes | (c) existence of a biextension, read |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes | clause (1) |
| 3.12 | AbelianDualityOnTori §2.14 | open 3f6cbd8 | yes | the top class |
| 3.12 | AbelianDualityOnTori §3.9 | open 3f6cbd8 | yes | trace, calibration, duality class |
| 3.12 | AbelianDualityOnToriPartII §3.12 | open a882d7d | yes | (b) given (RE), read |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | open f01f9a3 | yes | the class on `Ш` |
| 3.12 | SchemeAndStackFoundations Layer 2 | open (DivisorClassesOnSurfacesOverFiniteFieldsPartIII's section) | yes | torsion above the non-torsion locus, by title |
| 3.12 | AbelianDualityOnTori §2.8 | open 3f6cbd8 | yes | (c), read; Check only |
| 4.13 | CrystalsAndSyntomicWindowsPartVI §1.1 | open 9fd16aa | yes | clause (g) |
| 4.13 | CrystalsAndSyntomicWindowsPartVII §1.1 | package 0b65900 | yes | clause (h) deep condition |
| 4.13 | CrystalsAndSyntomicWindows §2.3 | package 489a134 | yes | clause (g) |
| 4.13 | NeronModelsAndHeights §3.4 | open 2acd001 | yes | volumes |
| 4.14 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open f01f9a3 | yes | finitely many points over finite local rings |
| 4.14 | CrystalsAndSyntomicWindowsPartVII §1.1 | package 0b65900 | yes | clauses (e), (f) |
| 4.14 | CrystalsAndSyntomicWindowsPartVII §2.2 | package 0b65900 | yes | (b), (c), (e), (f); (f) levels, lattices, cells, read |
| 4.14 | AbelianDualityAndLifting §1.1 | open 71c17c1 | yes | clause (g) tangent modules |
| 4.14 | NeronModelsAndSemistableAbelianVarieties Layer 1 | open (NeronModelsAndHeights' §1.13) | yes | Lie bundle, by title |
| 4.16 | FunctionFieldLeadingTerms §1.27 | package c99fcde | yes | families |
| 4.16 | CrystalsAndSyntomicWindowsPartVII §1.1 | package 0b65900 | yes | clauses (a), (f), (g) |
| 4.16 | CrystalsAndSyntomicWindowsPartVII §2.2 | package 0b65900 | yes | clauses (e), (f) |
| 4.16 | AbelianDualityAndLifting §1.1 | open 71c17c1 | yes | clause (g) |
| 4.16 | NeronModelsAndHeights §3.4 | open 2acd001 | yes | Lie bundle, `χ` |
| 4.16 | CrystalsAndSyntomicWindows §2.3 | package 489a134 | yes | clause (g) |
| 4.17 | FunctionFieldLeadingTerms §1.27 | package c99fcde | yes | families |
| 4.17 | NeronModelsAndHeights §2.2 | open 2acd001 | yes | clause (b)(4) |
| 4.17 | NeronModelsAndHeights §3.4 | open 2acd001 | yes | `vol_v`, `volume` |
| 4.17 | CrystalsAndSyntomicWindowsPartVII §1.1 | package 0b65900 | yes | clauses (c), (g) |
| 4.18 | FunctionFieldLeadingTerms §1.27 | package c99fcde | yes | families |
| 4.18 | CrystalsAndSyntomicWindowsPartVI §1.1 | open 9fd16aa | yes | clause (g) |
| 4.18 | CrystalsAndSyntomicWindowsPartVII §1.1 | package 0b65900 | yes | ends, disks |
| 4.18 | CrystalsAndSyntomicWindowsPartVII §2.3 | package 0b65900 | yes | (b)–(e) returning points, disks, descent, Lang on disks, read |
| 4.18 | CrystalsAndSyntomicWindowsPartVII §2.2 | package 0b65900 | yes | (f) `n·level(l) ≤ level(2l)` for `(n : k) = 0`, read; Check only |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §1.1 | package 0b65900 | yes | clause (h) |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §2.3 | package 0b65900 | yes | disks |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §3.9 | package 0b65900 | yes | deep tails for every admissible slack |

## Checks

- **Elaboration.** `lake env lean packages/FunctionFieldLeadingTermsPartII/Suggested.lean` (from the content
  checkout): exit 0, one warning, `declaration uses 'sorry'` at line 78 (`unitCondition_sound`); the file
  is unchanged.
- **Signatures.** A scratch file with `#check @geomFrob`, `#check @geoUnits`, `#check @unitCondition_sound`
  before the closing `end`: the three elaborated types are those of the worker's record (binders
  `(p : ℕ) [Fact p.Prime]`, no lost section variable) and match README 1.5(c); nothing changed.
- **Dependency check** (`gate --depcheck … --movable`) on the final README:
  `depcheck: 164 roadmaps, 1105 edges, 0 problem(s)` (an earlier run in this job, before the merge order
  grew, gave 162 roadmaps and 1092 edges, also 0 problems); no UPWARD, CYCLE or `moved:` line.
- **Section check** (`gate --sections`), before the repair:
  `sections: citations of roadmaps not on main read against the head of the open pull request that adds
  each: NeronModelsAndHeights (#9780 at 2acd001); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at
  f01f9a3)` and `sections: 0 finding(s) against ece7efb6978e`. After the repair:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 2acd001); CrystalsAndSyntomicWindowsPartVI (#9837 at 9fd16aa); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); AbelianDualityOnTori (#9832 at 3f6cbd8); AbelianDualityAndLifting (#9810 at 71c17c1); NeronModelsAndHeightsPartII (#9835 at ec8eeec); AbelianDualityOnToriPartII (#9800 at a882d7d)
      sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  These two lines are the output for the final README. The probe copy with six controls gave exactly the
  six lines quoted under F01, exit 1.
- **Full gate on a scratch copy** of `README.md`, `Suggested.lean` and `metadata.toml`: every check 0
  (`latex`, `tex`, `residue`, `readme-ids-missing`, `layer-ids`, `target-ids`, `depcheck`, `metadata`, …)
  except `git=1`, which is the scratch directory not being a repository; its section check is skipped
  there (no content scripts in that copy) and was run as above.
- **The worker's report and README checks**, run locally: `depgraph.sign_problems` 0,
  `additions.package_problems` 0, `replies.parse_findings` 7 sections, `replies.coverage_problems` 0,
  `additions.citation_table_problems` 0, `board.file_problems` 0 for the README and this report; the
  README scans clean (the `no-imports` scan, meant for Lean files, hits line 1 as always).
- **Supplier addition.** `additions.apply_package` against main: the unit
  `nm-connected-neron-localization-open-curve` applies under 6.16 with no remap and 0 problems.

## For the maintainer

- When FunctionFieldLeadingTerms, CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartVII become
  roadmap pull requests (or reach main), their parenthetical citations on the *Needs:* lines and the
  Conventions bullet "Citations of other roadmaps" can take the signed form; the Dependencies paragraphs and
  the contracts already use it.
- NeronModelsAndSemistableAbelianVarieties §6.16 is added by this package and by
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII (PR 8864) under the same id, with different contents; the
  second to merge renumbers its unit and its citations (here: 3.10's route, the Statuses bullet, Provenance
  (iv), Scope, the Layer 3 Dependencies, the contracts and the references).
- No name another roadmap cites changed; `Suggested.lean` is unchanged. Ownership against open pull requests:
  no new object is stated; the sources of every changed citation were read at the heads listed above.

## Beyond the filed text

Check-only needs on 1.2, 1.3, 3.12 and 4.18 and the need 4.14 of 4.25; the self-contained Checks of 4.13,
4.17 and 4.25; the clause of 1.23 on where HS.functionBSD is declared; the sentence of Scope on
CrystalsAndSyntomicWindowsPartVII §1.10; the clarified route of 3.10 and the precise `y`, `z` of 1.3(b).
Sources: none added; the statements cited are those the README already cites.

## Doubts about the filed text

None new. The filed statuses of §§7, 12 and 21 ("proved in the collection's Lean development") stay as
filed; the assembly file declares the three theorems they name, HeightCalibration.functionBSD,
Sel.Arithmetic.functionBSD and Depth.Package.functionBSD (OAI26lib assembly file lines 317, 323, 402), and
contains no `sorry`.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 Points near zero | 1.1 | reworded: *Needs:* citation form only |
| §2 The low-degree sequence | 1.2 | reworded: "end classes" replaced by the classes in `H⁰(Spec L_p, A)` (the statement and its maps unchanged); Check-only need added |
| §3 Maps of conditions; boundary against cup | 1.3 | reworded: route of (b) names `y`, `z` exactly; Check-only need added |
| §4 Base change and goodness of compact frames | 1.4 | reworded: *Needs:* citation form only |
| §5 The unit condition is sound | 1.5 | reworded: *Needs:* citation form only |
| §7 Height calibrations | 2.7 | reworded: *Needs:* citation form only |
| §8 Bands, strips and local lifts | 2.8 | reworded: *Needs:* citation form only |
| §9 The package and its class | 3.9 | reworded: *Needs:* citation form only |
| §10 Ш from the frame | 3.10 | reworded: the route says it rests on the window clause; the filed addition stays on the *Needs:* line ("the case used here") with its role |
| §11 The assembler | 3.11 | reworded: *Needs:* citation form only |
| §12 The instance | 3.12 | reworded: *Needs:* citation form; Check-only need added |
| §13 Good depths and the depth package | 4.13 | same statements; its Checks made self-contained |
| §14 The index of a deep cell | 4.14 | reworded: letters `μ`, `W` for `v`, `K`; a Check's `#Tan` slip corrected to `#Tan_t 𝔾_m` |
| §16 Euler characteristic of the Lie bundle | 4.16 | reworded: *Needs:* citation form only |
| §17 Volumes of the deep conditions | 4.17 | same statements; its Check self-contained |
| §18 Soundness and bijectivity | 4.18 | reworded: *Needs:* citation form; Check-only need added |
