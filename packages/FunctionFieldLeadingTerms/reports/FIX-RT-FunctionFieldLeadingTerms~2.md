# FIX-RT-FunctionFieldLeadingTerms~2: red-team round 2 repaired

Reviews: `RT-FunctionFieldLeadingTerms~2a` (needs_changes: F01, C01, N01) and
`RT-FunctionFieldLeadingTerms~2b` (accepted: C01, C02, N01). 2a/F01 and 2b/C01 are the same finding and
are settled once. Files changed: `packages/FunctionFieldLeadingTerms/README.md` and
`packages/FunctionFieldLeadingTerms/Suggested.lean` (two section comments only).

## RT-FunctionFieldLeadingTerms~2a/F01, RT-FunctionFieldLeadingTerms~2b/C01 (P2) — applied

Old → new: the five *Needs:* citations of AbelianDualityAndLifting in the form "AbelianDualityAndLifting
(its section §1.1, …)" (1.26, 1.27, 1.5, 4.13, 4.23) are written `AbelianDualityAndLifting §1.1 (…)` and
`AbelianDualityAndLifting §2.3 (the clause on étale multiplication)`, with the clauses kept in
parentheses; the Conventions bullet "Citations" no longer names that roadmap.

Pattern. The reason the round-1 repair gave for keeping the parenthetical form (no README the section
check can read) has since failed for three more suppliers: AbelianDualityOnTori, NeronModelsAndHeightsPartII
and CrystalsAndSyntomicWindowsPartVI are now open roadmap pull requests whose heads the section check
reads. Their 23 parenthetical citations on the *Needs:* lines of 1.26, 1.5, 2.6, 2.7, 2.25, 3.9, 4.12,
4.13, 4.14, 4.15, 4.23, 5.16, 5.17, 5.18, 5.19 and 5.20 are converted the same way (28 citations on the
*Needs:* lines in all, converted by a script that parses the parentheses, each change read line by line). Only
CrystalsAndSyntomicWindows keeps the parenthetical form (four citations: 2.7, 2.8, 2.25 and the example in
the Conventions), because it has no README on main or in an open roadmap pull request, and the bullet
"Citations" now names it alone. The Dependencies paragraphs had three citations that put a bare second id
after another roadmap's name; the roadmap is now named before each: "NeronModelsAndHeights §1.1 (…) and
NeronModelsAndHeights §2.2 (…)" (Layer 1), "AbelianDualityOnTori §1.3 (…) and AbelianDualityOnTori §1.13
(…)" (Layer 2) and "DeligneWeightsAndPurity §0.10 (…) and DeligneWeightsAndPurity §1.10 (…)" (Layer 4).
The section check does not read those paragraphs (control below), so this is a form fix only.

Evidence that the new form is read: on a scratch copy with control ids added
(`AbelianDualityAndLifting §§1.1 and 9.97` on 1.26, `AbelianDualityAndLifting §§2.3 and 9.96` on 4.13,
`AbelianDualityOnTori §§1.2 and 9.97` on 2.6, `NeronModelsAndHeightsPartII §§1.6 and 9.97` on 4.14,
`CrystalsAndSyntomicWindowsPartVI §§1.1 and 9.97` on 5.16, `DeligneWeightsAndPurity §§1.10 and 9.95` on
4.15), the section check reported exactly these six controls as UNRESOLVED and nothing else, reading the
four suppliers at their heads:

    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:358: AbelianDualityAndLifting §9.97: not in the README
    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:518: AbelianDualityOnTori §9.97: not in the README
    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:1146: AbelianDualityAndLifting §9.96: not in the README
    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:1180: NeronModelsAndHeightsPartII §9.97: not in the README
    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:1235: DeligneWeightsAndPurity §9.95: not in the README
    UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:1376: CrystalsAndSyntomicWindowsPartVI §9.97: not in the README

Controls put in the Dependencies paragraphs (`NeronModelsAndHeights §9.98`, `DeligneWeightsAndPurity
§9.99`, written with the roadmap's name) gave no line: the check reads *Needs:* lines only. I read every
cited clause at the heads: AbelianDualityAndLifting (#9810 at 71c17c1) Conventions (commutative groups,
Cartesian arrows, good groups), §1.1 (a3) and (b), §2.3 (étale multiplication); AbelianDualityOnTori
(#9832 at 3f6cbd8) §§1.1, 1.2 (a), 1.3 (a)–(e), 1.13 and 2.7 (b); NeronModelsAndHeightsPartII (#9835 at
ec8eeec) §1.1 (a)–(d) and §1.6; CrystalsAndSyntomicWindowsPartVI (#9837 at 9fd16aa) §1.1 (a)–(j). Each
states what the citing section uses (table below).

## RT-FunctionFieldLeadingTerms~2a/C01 (small correction) — applied

Old → new: the Part II entry of "Downstream consumers" named only 5.17(b) and 5.18(b)–(d); it now also
names the families over the window of the line with their Néron models and generic triples (1.27(a),
(b)). The Part IV entry now also names trace sums and L-fractions (1.26) and families over windows
(1.27).

Evidence: the contracts with this roadmap in the Part II package (accepted on the board since the
reviews) and in the Part IV package (submitted) list exactly these: Part II "§1.27, clauses (a) and (b)
… for the Conventions and every layer; §5.17, clause (b) … and §5.18, clauses (b)–(d)"; Part IV
"§1.1 (a), (b), (c), §1.2, §1.3 (a), §1.5 (b), §1.26 …, §1.27 …". The entries are true of the texts as
they now stand; the port aligns them again if the Part IV package changes.

## RT-FunctionFieldLeadingTerms~2a/N01 (format note) — applied

Old → new: the *Needs:* line of 4.23 read "§§1.1, 1.2, 1.26 and 1.27; …"; it now reads "§§1.1, 1.2, 1.5,
1.26 and 1.27; …", and Layer 4's Dependencies say "for (d) 1.5 (the class it proves), 1.26, 1.27 and
AbelianDualityAndLifting §1.1".

No cycle: 1.5 needs §§1.3, 1.26 and 1.27 only. Pattern: a script listing the own sections that a
section's text names but its *Needs:* line omits found one more statement-level use, 4.13(a), whose
statement uses the fibre trace at level `n` of 2.7(b); 2.7 is added to its *Needs:* line and to Layer
4's Dependencies (2.7 needs no section of Layer 4, so no cycle). The other hits are supplier ids (the
`§1.3` of AbelianDualityOnTori in 2.7), forward pointers (3.22 to 5.20, 1.3 to 1.5) and Checks (4.14
comparing with the Check of 1.5), none a prerequisite.

## RT-FunctionFieldLeadingTerms~2b/C02 (small correction) — applied

Old → new: 4.15(b)(ii) said "the Euler product of a constructible finite-model coefficient sheaf"; it
now glosses the word: finite-model in the sense of DeligneWeightsAndPurity §5.2, a lisse integral
lattice over the ring of integers of a finite extension of `ℚ_ℓ` on each stratum where the sheaf is
lisse, with `T_ℓA` as the lattice of `V_ℓA` (the route of 4.23(b)).

The gloss is the one the filed §15(b)(ii) gives, in my words. I checked it at main: DeligneWeightsAndPurity
§1.10 uses "constructible finite-model coefficient sheaf" and does not define it; its §5.2 (Weil sheaves
and étale descent) treats lisse sheaves admitting a global lisse integral lattice over a finite
coefficient field, and DeligneWeightsAndPurity's own later sections cite "§5.2 (Weil descent and finite
models)".
Pattern: DeligneWeightsAndPurity §5.2 is added to the *Needs:* line of 4.15 (as "§§1.10 and 5.2"), to
4.15 in Layer 4's Dependencies, to the supplier contract "From TauCetiRoadmap.DeligneWeightsAndPurity"
(the word was used alone there too, as the review notes) and to the line on DeligneWeightsAndPurity in
`## Scope and ownership`. The route of 4.23(b) already states the property it uses ("a lisse
`ℚ_ℓ`-sheaf with the integral lattice `T_ℓA` on all of `X`") and is unchanged.

## RT-FunctionFieldLeadingTerms~2b/N01 (format note) — applied

Old → new: `Suggested.lean` had no section comments; it now has `/-! ## Layer 1: Fractions and the two
classes on the torus -/` before `Fraction` and `/-! ## Layer 3: Lattices and lengths over `ℤ_ℓ` -/`
before `ellLength` (the definition 3.22 needs), in README order. No declaration changed.

## Adversarial pass on the changed text

No stated result changed; the pass covers the statements whose text or *Needs:* line changed.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.23(d) ⇒ 1.5(a) (N01) | constant `E` over `𝔽_p`, `#E(𝔽_p) = p + 1 − a`, `A = E × 𝕋_p` | `L(𝕋_p, A) = ((1 − α⁻¹X)(1 − β⁻¹X), (1 − αX)(1 − βX))`; `gh_n = −(α^(−n) + β^(−n)) + (α^n + β^n) = (p^n − 1)(α^n + β^n)/p^n`, the trace sum over the `p^n − 1` points of `𝕋_p(𝔽_(p^n))`; at `p = 2`, `y² + xy = x³ + x² + 1` (`a = 1`): `gh₁ = 1/2 = tr(E)` | `IsL(p, A_f, L)` holds for the family `E × 𝕋_p`, as 1.5(a) asks | 1.5 on 4.23's *Needs:* |
| 4.13(a) uses 2.7(b) | `A = 0`; constant `E`, a point of degree `r` | fibre trace at level `n` of the zero model `0`, `t = 0`; for `E`, `t = (α^r + β^r)/p^r ∈ ℤ_ℓ` (`p` a unit), reduced mod `ℓ^n` | the statement reads the trace of 2.7(b) | 2.7 on 4.13's *Needs:* |
| finite-model gloss (C02) | `V_ℓA` on `𝕋_p`; the constant `ℚ_ℓ`; a rank-one pro-étale `ℚ_ℓ`-local system on a nodal cubic over `k̄` with monodromy `ℓ` around the loop | `T_ℓA` is a global lattice (stalks `ℤ_ℓ^(2g)`); `ℤ_ℓ` for the constant sheaf; a lattice `ℓ^k ℤ_ℓ` would need `ℓ·ℓ^k ℤ_ℓ = ℓ^k ℤ_ℓ`, false | the gloss admits the first two and excludes the third, which is not normal, as §5.2's remark on normal schemes predicts | gloss added |
| consumer entries (C01) | Part II, Part IV contracts | Part II: 1.27(a), (b), 5.17(b), 5.18(b)–(d); Part IV: 1.1(a)–(c), 1.2, 1.3(a), 1.5(b), 1.26, 1.27 | entries now list each | entries extended |
| citation form (F01) | 29 rewritten citations | each new form names the same sections and clauses as the old (script output read line by line); six controls flagged, none else | no edge lost, none added | form only |

## Supplier citations of the changed sections

The heads read: AbelianDualityAndLifting #9810 at 71c17c1, AbelianDualityOnTori #9832 at 3f6cbd8,
NeronModelsAndHeightsPartII #9835 at ec8eeec, CrystalsAndSyntomicWindowsPartVI #9837 at 9fd16aa,
NeronModelsAndHeights #9780 at 2acd001 (its README identical to the head f376c6a the reviews read),
DivisorClassesOnSurfacesOverFiniteFieldsPartIII #8864 at f01f9a3. The roadmaps on main are at ece7efb;
none of the cited ones changed between the reviews' main (8c4420f) and ece7efb (`git diff --stat` empty),
so the statements the reviews read there stand; the section check resolves every id. CrystalsAndSyntomicWindows
is read in its board package (no README on main or in an open roadmap pull request).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.26 | NeronModelsAndHeightsPartII §1.1 | yes, open head | yes | clause (a): trace is minus the next coefficient, `0` in degree `0` |
| 1.26 | AbelianDualityAndLifting §1.1 | yes, open head | yes | with its Conventions: commutative groups, Cartesian arrows |
| 1.26 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes, open head | yes | clause (c): finitely many points with values in a finite local ring |
| 1.27 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes, open head | yes | windows, clause (c) |
| 1.27 | AbelianDualityAndLifting §1.1 | yes, open head | yes | (a3) good projective groups = projective abelian schemes; (b) dual pairs on fibres |
| 1.27 | NeronModelsAndHeights §1.1 | yes, open head | yes | clause (b), `Line_p` |
| 1.27 | NeronModelsAndHeights §2.2 | yes, open head | yes | clause (a), Néron models with a Cartesian arrow along `η` |
| 1.5 | NeronModelsAndHeights §1.1 | yes, open head | yes | the torus and its window |
| 1.5 | NeronModelsAndHeightsPartII §1.1 | yes, open head | yes | the trace of a fibre |
| 1.5 | AbelianDualityAndLifting §1.1 | yes, open head | yes | abelian schemes over `𝕋_p`, (a3) |
| 2.6 | AbelianDualityOnTori §1.2 | yes, open head | yes | clause (a): finite locally constant underlying sheaf of sets |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | clause (e): banks, cospans, pockets, `C` the fibre |
| 2.7 | CrystalsAndSyntomicWindows §1.1 | yes, board package | yes | clause (a): `k_p`, `φ`, `G_p^g`, `L_p^g`; parenthetical form kept |
| 2.7 | AbelianDualityOnTori §§1.1, 1.3 and 1.13 | yes, open head | yes | pockets recalled; pulling (a); the comparison over `𝔽_p` |
| 2.7 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T2 | yes, main | yes | finite-coefficient trace formula |
| 2.7 | EtaleCohomologyFoundations §§0.7, F.2.5, F.3.0 and F.3 | yes, main | yes | excision, compact supports, dimension bound, finiteness |
| 2.7 | EtaleDualityAndPerverseSheaves §0.6 | yes, main | yes | clause (b), affine `H⁰_c = 0` |
| 2.7 | SchemeAndStackFoundations §§2.11 and 2.15 | yes, main | yes | finite direct images; limits, Gabber, fields |
| 2.7 | DefectOfValuedFields §4.1 | yes, main | yes | Krasner over a henselian field |
| 2.25 | NeronModelsAndHeights §1.1 | yes, open head | yes | clause (b), the torus in the line |
| 2.25 | CrystalsAndSyntomicWindows §1.1 | yes, board package | yes | clause (a); parenthetical form kept |
| 2.25 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | clause (e) |
| 2.25 | AbelianDualityOnTori §§1.3 and 1.13 | yes, open head | yes | pulling; route of the comparison (its step 3 cites the unit EtaleCohomologyFoundations §F.9 that its pull request adds) |
| 2.25 | EtaleCohomologyFoundations §§0.7, F.2.5, F.3, F.6 and F.10.2 | yes, main | yes | |
| 2.25 | EtaleCohomologyFoundations Layer EC.5 | the layer on main; the section at the AbelianDualityOnTori head as §F.9 | yes | any field, proper `X`, discrete valuation local rings, torsion stalks |
| 2.25 | DefectOfValuedFields §4.1 | yes, main | yes | |
| 2.25 | SchemeAndStackFoundations §2.15 | yes, main | yes | étale cohomology of a field as Galois cohomology |
| 3.9 | AbelianDualityOnTori §1.2 | yes, open head | yes | clause (a) |
| 3.9 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | yes, main | yes | remark only |
| 3.9 | EtaleCohomologyFoundations §F.4.1 | yes, main | yes | remark only |
| 4.12 | AbelianDualityOnTori §§1.1, 1.3 and 2.7 | yes, open head | yes | 1.3 (b)–(e), tameness of every abelian scheme in (e); 2.7 (b) |
| 4.12 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | clause (f): the pocket and geometric pocket of a group, `φ∘c = c` |
| 4.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | the sheaf of points |
| 4.12 | AbelianSchemesAndArithmeticModuli §A0.1 | yes, main | yes | |
| 4.13 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | yes, open head | yes | (b)(iv), (d); 1.6 for every good group |
| 4.13 | AbelianDualityAndLifting §2.3 | yes, open head | yes | (étale multiplication): every `S`, smooth commutative `G`, `n` invertible |
| 4.13 | AbelianDualityOnTori §§1.3 and 2.7 | yes, open head | yes | |
| 4.13 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | |
| 4.14 | NeronModelsAndHeightsPartII §1.6 | yes, open head | yes | every good group over every finite field |
| 4.15 | FunctionFieldArithmetic §§5.1 and 5.7 | yes, main | yes | remark |
| 4.15 | NeronModelsAndHeightsPartII §1.1 | yes, open head | yes | clauses (b), (d) |
| 4.15 | DeligneWeightsAndPurity §§1.10 and 5.2 | yes, main | yes | 1.10: the coefficient form; 5.2: lattices over a finite coefficient field (the gloss, C02) |
| 4.15 | EtaleCohomologyFoundations §§F.4.1, F.4.2, F.4.4, F.4.5 and F.10.2b | yes, main | yes | remark |
| 4.15 | AbelianSchemesAndArithmeticModuli §A3.2 | yes, main | yes | |
| 4.23 | DeligneWeightsAndPurity §§0.10 and 1.10 | yes, main | yes | |
| 4.23 | EtaleCohomologyFoundations §§F.4.1, F.4.5, F.10.1 and F.10.2b | yes, main | yes | |
| 4.23 | AbelianSchemesAndArithmeticModuli §§A0.1, A3.2, A4.1 and A6.11 | yes, main | yes | |
| 4.23 | WeightsInEtaleCohomology §2.1 | yes, main | yes | geometric Frobenius is the inverse of the Frobenius endomorphism |
| 4.23 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | yes, open head | yes | |
| 4.23 | AbelianDualityAndLifting §1.1 | yes, open head | yes | clause (a3) |
| 5.16 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | clause (a): frames, `W`, goodness |
| 5.17 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | clauses (a), (c): the two cases of goodness |
| 5.18 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | clauses (c)–(i): point frames (d), conditions (g), frames (h), compact frame (i) |
| 5.19 | AbelianDualityOnTori §2.7 | yes, open head | yes | clause (b) |
| 5.19 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | |
| 5.20 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | |
| 5.20 | AbelianDualityOnTori §1.3 | yes, open head | yes | clause (d) proves the tame class |
| 5.20 | NeronModelsAndHeightsPartII §1.6 | yes, open head | yes | |

## `Suggested.lean`

Only the two section comments were added. I put `#check @name` for all six declarations in a scratch
copy and elaborated it once: `Fraction : (R : Type u_1) → [CommRing R] → Type u_1`, `Fraction.eval` and
`Fraction.IsLead` over `{K} [Field K]`, `Fraction.IsLead.valuation_eval_probe` over `{ℓ} [Fact ℓ.Prime]
{L : Fraction ℚ_[ℓ]} {r} {a}`, `ellLength : ℕ → Type u_1 → ℕ`, and `ellLength_twoTerm` with `{ℓ} [Fact
ℓ.Prime] {ι κ} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] (F₁) (F₂)`, `∃ m₀` before `d`.
Every binder is in the declaration's own signature and each type agrees with its README statement
(1.1(a), 1.3(a), 1.3(b), Conventions, 3.22); nothing changed.

## Checks

- Elaboration, `lake env lean packages/FunctionFieldLeadingTerms/Suggested.lean` from the content
  checkout: exit 0; output only `warning: declaration uses 'sorry'` at the two theorems (lines 85 and
  106).
- Dependency check, after the edits:

      depcheck: 163 roadmaps, 1100 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line (before the edits: 162 roadmaps, 1092 edges, 0 problems).
- Section check, after the edits:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: AbelianDualityAndLifting (#9810 at 71c17c1); NeronModelsAndHeightsPartII (#9835 at ec8eeec); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); NeronModelsAndHeights (#9780 at 2acd001); AbelianDualityOnTori (#9832 at 3f6cbd8); CrystalsAndSyntomicWindowsPartVI (#9837 at 9fd16aa)
      sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  Before the edits it read only DivisorClassesOnSurfacesOverFiniteFieldsPartIII and NeronModelsAndHeights
  at open heads; the four suppliers of F01 are now read too.
- The worker's own checks run locally: citation sign problems 0; additions 0 (`additions.json` stays
  `{"additions": []}`); the README scans (process residue, private paths, pull-request numbers, TeX,
  target ids, long fences) clean.

## For the maintainer

- No section id, Lean name or heading of this roadmap changed; nothing other roadmaps cite changed.
- The section EtaleCohomologyFoundations Layer EC.5 that 2.25(d) cites in words carries the id §F.9 at
  the head of the AbelianDualityOnTori pull request (#9832), which adds it to EtaleCohomologyFoundations.
  The citation keeps the layer-and-description form, which resolves on main; once §F.9 is on main the
  port can cite it by id.
- CrystalsAndSyntomicWindows is the one supplier still cited in the parenthetical form; when its roadmap
  pull request opens, its four citations can be signed the same way.
- Downstream consumers: the Part II and Part IV entries follow those packages' contracts as they stand
  now; the Part IV package is still under review.
- Ownership against open pull requests: no new construction was added; the one new citation is
  DeligneWeightsAndPurity §5.2 on main.

## Beyond the filed text

- DeligneWeightsAndPurity §5.2 is cited on 4.15's *Needs:* line and in its supplier contract, for the
  gloss the filed §15(b)(ii) gives.
- 2.7 on 4.13's *Needs:* line and 1.5 on 4.23's *Needs:* line (both own sections the statements use).
- The Part II and Part IV consumer entries name 1.26 and 1.27 as those packages use them.

## Doubts about the filed text

None new.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §5 | 1.5, with 1.26 and 1.27 | same; *Needs:* citations of NeronModelsAndHeightsPartII and AbelianDualityAndLifting signed (form only) |
| §6 | 2.6 | same; AbelianDualityOnTori citation signed |
| §7 | 2.7, and its instance through 2.25 | same; supplier citations signed; the route of §7(e) stays `corrected: F04` (the design's repair), as before |
| §9 | 3.9 | same; AbelianDualityOnTori citation signed |
| §12 | 4.12 | same; citations signed |
| §13 | 4.13 | same; citations signed (the filed citation of AbelianDualityAndLifting for étale multiplication stays followed to its §2.3); 2.7 added to its *Needs:* line |
| §14 | 4.14 | same; NeronModelsAndHeightsPartII citation signed |
| §15 | 4.15 | same; (b)(ii) now carries the filed gloss of "finite-model" (2b/C02), reworded, with DeligneWeightsAndPurity §5.2 |
| §§16–20 | 5.16–5.20 | same; supplier citations signed |
