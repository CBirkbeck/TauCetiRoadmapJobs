# Review of DiophantineApproximationAndTranscendence (pull request #3027 at f9436a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 71 lines changed since `61d121e`. The one small correction of the previous review is repaired: `adelicHeight` of `Suggested.lean` is now an abbreviation of Tau Ceti's `Matrix.adelicHeight`, §2.5a names the four library theorems that realise its statements on vectors, and the "From Tau Ceti" contract names the file; each was compared with the declaration at the pin and the file elaborates. There is no finding. Two format notes of the previous review are repeated, none blocking. For the humans: BGS94 was not read.

## N01 — Two locators lack their page

Bost 2001's "proof of (4.29)" in §1.3a (line 624) is on p. 207. Gaudron's Prop. 4.12, cited in §2.5c (line 1424), is on p. 53.

## N02 — The *Needs:* line of §2.5a cites GlobalNumberFields without a layer

"GlobalNumberFields's adeles and local extensions" (line 1400) is Layer 8, "finite extensions of adeles and ideles", of that roadmap, which states `adeleExtension`; naming the layer lets a reader find it.

## Questions for the author

- Untouched text, also on `main`: three library names of the README (the independence of the coordinate forms, `TauCeti.linearIndependent_coordForms`, and two names of the `Baker` group, `Baker.schneiderLang` and `Baker.linearIndependent_cons_one_of_linearIndependent_rat`) do not occur as written in the sources of the pinned Mathlib and Tau Ceti; `TauCeti.coordForms` exists, a lemma of that name does not. Are they names from before a rename? I searched the sources only. This is outside the change and for a separate pull request.

## Previous findings

The previous review had no finding. Its remarks, for the record:

- C01 (the pinned Tau Ceti already defines the adelic height of vectors) — repaired: "`abbrev adelicHeight … := Matrix.adelicHeight A x`"; §2.5a carries "*In Tau Ceti:* `Matrix.adelicHeight`, `Matrix.GeneralLinearGroup.adelicHeight_smul`, …"; the contract names `TauCeti/NumberTheory/Height/Adelic/Basic.lean`.
- N01 (two locators without their page) — not repaired: "Bost 2001 … proof of (4.29), for (iii)" and "Gaudron, Prop. 5.3, p. 64, with Prop. 4.12"; repeated as N01.
- N02 (GlobalNumberFields cited without a layer) — not repaired: "GlobalNumberFields's adeles and local extensions"; repeated as N02.
- Question on the description — settled: the full description says "DiophantineApproximationAndTranscendence gains §1.3a …, with BanachSpaceTheory B7 … as a new supplier, and §§2.5a–2.5c" and that it "receives the four adelic-height declarations".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| `adelicHeight` as abbreviation | a probe `example : adelicHeight A x = Matrix.adelicHeight A x := rfl`; body at the pin against the formula of §2.5a | `rfl` closes; pin: Euclidean norm with exponent mult(w)/(2·[L:ℚ]) on squares, max norm with exponent 1/[L:ℚ], through `adeleExtension` | same object, same formula |
| §2.5a scalar invariance ↔ `Matrix.GeneralLinearGroup.adelicHeight_smul` | ℚ, n=1, A=1, x=1, a=2 | \|2\|_∞·\|2\|₂ = 2·½ = 1 = H(1); lemma: A ∈ GL, a ≠ 0, as the README | agrees |
| §2.5a value at A=1 ↔ `adelicHeight_one_eq_absoluteHeight2`, `adelicHeight_one_algebraMap` | ℚ, x=(1,1); ℚ(i)/ℚ, x=(1,1) | √2 = √2; over ℚ(i): (√2)^{2/2} = √2 = `height2` over ℚ of (1,1) | agrees |
| §2.5a change of basis ↔ `adelicHeight_mul_map_algebraMap` | lemma: H_{A·g}(x) = H_A(g·x), g any matrix over K; put x ↦ g⁻¹x; ℚ, n=1, g=2 | H_{A·g}(g⁻¹x) = H_A(x); H_{(2)}(½) = \|1\|·1 = 1 = H_1(1) | gives the README's form |
| `adelicSubspaceHeight` (uses the abbreviation) | U=⊥; elaborated type | empty minor 1, height 1; type unchanged: `Matrix ι ι (AdeleRing (𝓞 K) K) → Submodule L (ι → L) → ℝ` | unchanged |
| `adelicSubspaceHeight_one` with the new import | `rfl`; `simp [adelicSubspaceHeight]` | `rfl` fails; `simp` leaves `adelicHeight (minors of 1) (plucker …) = U.subspaceHeight` | not closed by the library's new simp lemmas |
| Contract sentence "this roadmap does not define them again" | `adelicHeight`, `height2`, `subspaceHeight` in `Suggested.lean` | all three are `abbrev` of the Tau Ceti definition | true at this head |

The rows for the untouched statements stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.5a | GlobalNumberFields (adeles and local extensions) | yes, Layer 8 of the completed roadmap | yes | untouched *Needs:* line; states `adeleExtension`; cited without its layer (N02) |

- Changed passages: the `*In Tau Ceti:*` line of §2.5a (one line, five names), two clauses of the "From Tau Ceti" contract, the import, the module docstring and the body of `adelicHeight`. `PROGRESS.md` and `STATUS.md` are generated files.
- Tau Ceti declarations opened at the pin, all in `TauCeti/NumberTheory/Height/Adelic/Basic.lean`: `Matrix.adelicHeight`, `Matrix.adelicHeight_one`, `Matrix.adelicHeight_one_algebraMap`, `Matrix.adelicHeight_one_eq_absoluteHeight2`, `Matrix.adelicHeight_mul_map_algebraMap`, `Matrix.GeneralLinearGroup.adelicHeight_smul`.
- Source locators: the change adds none. Seeded sample: none of the fifteen targets falls in the changed passages.
- Elaboration: `Suggested.lean` elaborates with exit code 0; 48 warnings, all `declaration uses sorry`; no `set_option`, no sorried data. `#check @name` of the four adelic-height declarations: every binder of the signatures kept.
- Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`. The automatic checks all passed. Against `main` the pull request changes only its own roadmap folders.
- The roadmap as a record: 0 headings removed, 4 added against the merge base; no layer added, removed or renamed by the change since `61d121e`.
- Pull request text: title and description read against this head; the description names §1.3a, the supplier BanachSpaceTheory B7, §§2.5a–2.5c and the four declarations.

Overlap check: read SubspaceTheorem, HeightsAndUnits, LinearFormsInLogarithms and AdelicHeightsAndSuccessiveMinima (on main, the last also at this head), EffectiveDiophantineMethods and SuccessiveMinima (open); nothing shared. The height of vectors is Tau Ceti's and is now cited, not defined again; the other open pull request that touches this folder (the marking of core roadmaps) merges cleanly.

Source independence: changed passages only. 2 passages compared (the `*In Tau Ceti:*` line and the docstring of `adelicHeight`) with the docstrings of the pinned library file; they cite no source and share only names and formulas. No layer added, removed or reordered, so the arrangement was not compared again. BGS94 was not read.

Research link: §1.3a is the local height at infinite places of Philippon 1991 and Bost–Gillet–Soulé 1994, used for heights of Chow forms; §§2.5a–2.5c are the twisted heights of Roy–Thunder 1996 with the submodularity and finiteness of Gaudron 2008, inputs of Bost's slope method (2001). Rests on the README and the four sources read.

## Not verifiable

- BGS94 (J. Amer. Math. Soc. 7, 1994), Corollary 1.4.3 and (1.4.10): no copy was read; untouched by this change.

## Source issues

- none

## For the human reviewers

- BGS94, cited in §1.3a (README line 624) for (iii), was not read; the cited corollary was checked only through its quotation in Bost 2001, p. 207.
- The decision on sections leaving the family was applied to the four adelic-height declarations that leave AdelicHeightsAndSuccessiveMinima: §2.5a here states them in full, and that roadmap's §2.5a cites it.
