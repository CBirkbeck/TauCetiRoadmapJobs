# FIX-RT-FunctionFieldLeadingTermsPartIII~1

Both red-team passes (~1a and ~1b) report no finding (no P1, no P2). ~1a lists one small correction;
~1b lists three small corrections and two format notes. Each item has its own section below. They
do not overlap, so none is merged.

## RT-FunctionFieldLeadingTermsPartIII~1a/C01 (small correction) — applied

Layer 2, Examples, first bullet: "Both bounds are needed." → "Both lower bounds, `M ≥ 1` and `m ≥ 1`,
are needed." The two sentences after it already show these two bounds failing: `M = 0` gives
discrepancy `1 − p^d`, and `m = 0`, `p = 2` gives `L(2) = 0`.

## RT-FunctionFieldLeadingTermsPartIII~1b/C01 (small correction) — applied

Conventions, "The family's suppliers": I added the sentence "FunctionFieldLeadingTerms §4.23,
CrystalsAndSyntomicWindowsPartVI §0.8 and AbelianDualityAndLiftingPartII §3.9 are cited by this
roadmap itself, and no family citation names them." I checked this against `filed.md`. It has no
Part I `§23`, no CSW VI `§8` and no AbelianDualityAndLiftingPartII `§9`. Its Part I `§15` is
FunctionFieldLeadingTerms §4.15, which the list does not include.

## RT-FunctionFieldLeadingTermsPartIII~1b/C02 (small correction) — applied differently

"Degree-`0` map" is incomplete: through shifts, every degree is a case of 1.1(d). In
Scope and ownership, "a special case of `β_a` … up to the shift and the sign" became: defined in
every degree; `(x, y) ↦ y mod p` gives `H¹(M[n] ⫽ p) ≅ Hⁿ(M/p)`. The degree-`n` map is then
`β_p` for `M[n]`, up to the sign.

## RT-FunctionFieldLeadingTermsPartIII~1b/C03 (small correction) — applied

Downstream consumers: the first bullet is split in two, each sentence kept. The new first bullet
names the consumer: the proof of the transfer class (FunctionFieldLeadingTermsPartIV §4.17(b)) that
TransferToTheTorus plans. The second calls FunctionFieldLeadingTermsPartIV a supplier that names 3.10
only in the provenance of §5.14, no prerequisite (checked at ba41abd).

## RT-FunctionFieldLeadingTermsPartIII~1b/N01 (format note) — applied

3.12, Route and Status: "(FunctionFieldLeadingTerms §2.25)" → "(FunctionFieldLeadingTerms §2.25,
not used here)". "FunctionFieldLeadingTermsPartIV §3.9(c) given …" → "FunctionFieldLeadingTermsPartIV
§3.9(c) (not used here) given …". The line of needs is unchanged.

## RT-FunctionFieldLeadingTermsPartIII~1b/N02 (format note) — applied

`Suggested.lean`, docstring of `windowMatrix`: "an integer `q`" → "a natural number `q`". The
elaborated type has `q : ℕ`, and README 2.6(a) already says "natural numbers".

## Other remarks of the reviews

- ~1b, "Questions for the author" (2.8(a) absent from `Suggested.lean`): this is not a finding and
  nothing changed. The README's Summary lists four headlines and 2.8(a) is not one of them. The
  headline it supports, 2.8(b), is named in the module docstring as not statable, with its missing
  carriers.
- "For the human reviewers" (licence, scope) in both passes: nothing changed, as the brief says.

## Checks

**Elaboration.** `lake env lean packages/FunctionFieldLeadingTermsPartIII/Suggested.lean`, run from
the content checkout: two warnings `declaration uses 'sorry'`, at lines 59
(`dwork_trace_formula_window`) and 90 (`readouts_at_every_prime`). No errors.

**Elaborated signatures.** I put `#check @name` for all four declarations into one scratch file and
elaborated it once. `windowMatrix`, `dwork_trace_formula_window`, `Readout` and
`readouts_at_every_prime` came out with the same types as recorded for the head. Every binder is
still in its own signature, and the types match README 2.6(a), 3.9(b) and 3.9(e). Only a docstring
changed.

**Dependency check** (final text):

    depcheck: 168 roadmaps, 1162 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Section check** (final text, run after the last edit):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); FunctionFieldLeadingTerms (#9842 at 8ed44a0); NeronModelsAndHeightsPartII (#9835 at 6b51b47); CrystalsAndSyntomicWindows (#9840 at aac8f86); AbelianDualityOnTori (#9832 at 63da615); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); CrystalsAndSyntomicWindowsPartV (#9838 at 123463e); NeronModelsAndHeights (#9780 at 5ba7b08); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartVII (#9849 at 8baeff7); FunctionFieldLeadingTermsPartII (#9869 at 26b8165); FunctionFieldLeadingTermsPartIV (#9893 at ba41abd); CrystalsAndSyntomicWindowsPartIII (#9802 at 5628443)
    sections: 0 finding(s) against 04979471e136 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Gate failures listed by the brief:** none.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Scope: `(x, y) ↦ ȳ` is a chain map `M ⫽ p → (M/p)[−1]` and a quasi-isomorphism for `p`-torsion-free terms | differential `d(x, y) = (dx, px − dy)` (Conventions); kernel of the surjection | image of `d(x, y)` is `−(dy mod p)`, which is the differential `−d` of `(M/p)[−1]` applied to `ȳ`; kernel `{(x, py′)}` ≅ fibre of `id`, acyclic (`p` injective gives `y′` uniquely) | true | the stated identification |
| Scope: `β_p` of 1.1(d) equals the library's degree-0 Bockstein | `M = (ℤ →·p ℤ)` in degrees 0, 1 | cocycle `(x, y) = (1, 1)` in `(M ⫽ p)¹` (`p·1 = d·1`), sent to `ȳ = 1̄ ∈ H⁰(M/p)`; `β_p(1, 1) = −δ_p(1) = (0, 1)`, sent to `1̄ ∈ H¹(M/p)`; library `d(1) = p·1` gives `β[1̄] = [1̄]` | equal, same sign | none |
| Scope: same, degenerate | `M = ℤ` in degree 0 | `H¹(ℤ ⫽ p) = ℤ/p = H⁰(ℤ/p)`; `H²(ℤ ⫽ p) = 0 = H¹(ℤ/p)`; both maps `0` | equal | none |
| Scope: degree `n` via `M[n]` | `n = 1`, Mathlib shift `d_(M[1]) = −d` | `H¹(M[1] ⫽ p) ≅ H⁰(M[1]/p) = H¹(M/p)`; the cocycle condition becomes `−dy = px`, so `β` changes by `(−1)^n` | true up to the sign `(−1)^n`, as stated | "up to the sign" kept |
| Conventions: the three ids correspond to no family citation | every `§N` of `filed.md` | Part I: `§§1–3, 5, 10, 15, 16, 20`; CSW VI: `§§1, 3, 6, 7`; AbelianDualityAndLiftingPartII: `§§2(e), 5(e)`; minor ids `23`, `8`, `9` absent | true | the added sentence |
| Layer 2 Example, "both lower bounds" | `M = 0`; `m = 0`, `p = 2` | discrepancy `1 − p^d`, valuation `0` (no match at `n ≥ 1`); `L(2) = 0`, valuation `0 ≠ −1` | each bound needed | wording only |
| Downstream consumers: PartIV takes nothing from 3.10 | PartIV at ba41abd: every line naming FunctionFieldLeadingTermsPartIII | two lines only: §5.14 (provenance, "*Needs:* nothing beyond the libraries") and its own consumers list | true | the split bullet |

## Supplier citations of the changed sections

3.12 is the only changed section with a line of needs; that line itself is unchanged. Heads as in
the section check; AbelianDualityAndLiftingPartII is read in its design on the board.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.12 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes | yes | weak universality on test rings |
| 3.12 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | crystal theories, clause (h) |
| 3.12 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | the trace, clause (e) |
| 3.12 | CrystalsAndSyntomicWindowsPartVI §3.7 | yes | yes | clause (g), the comparison in general form |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | clause (a): `Ш` torsion |
| 3.12 | FunctionFieldLeadingTerms §1.3 | yes | yes | leads |
| 3.12 | FunctionFieldLeadingTerms §2.7 | yes | yes | the class of cells, clause (e) |
| 3.12 | FunctionFieldLeadingTerms §4.23 | yes | yes | clause (d): rationality on the torus with no hypothesis |
| 3.12 | FunctionFieldLeadingTerms §5.20 | yes | yes | clause (c): the class of cells alone gives the twisted length test |
| 3.12 | FunctionFieldLeadingTermsPartII §3.12 | yes | yes | clause (b): the arithmetic package holds |
| 3.12 | FunctionFieldLeadingTermsPartII §4.21 | yes | yes | clause (b): the depth package holds |
| 3.12 | CrystalsAndSyntomicWindowsPartVII §3.7 | yes | yes | clause (e), sides and the package |
| 3.12 | FunctionFieldLeadingTermsPartIV §4.16 | yes | yes | `KT(f)` |
| 3.12 | FunctionFieldLeadingTermsPartIV §4.17 | yes | yes | torus class (a) |
| 3.12 | AbelianDualityAndLiftingPartII 1.2 | yes (board design) | yes | universal vector extensions, (UV) in (e) |
| 3.12 | AbelianDualityAndLiftingPartII 3.9 | yes (board design) | yes | models over henselian pairs, (Mod) |

## For the maintainer

- No Lean name changed. No section id changed or was dropped. The supplier addition
  (`additions/dwork-trace-laurent-windows.md`, §RD.6.100), `additions.json`, `plan.json`,
  `sources.toml` and `metadata.toml` are unchanged.
- Ownership against open pull requests: no new object was introduced. The Bockstein sentence
  compares this roadmap with a pinned Tau Ceti declaration (`CochainComplex.bockstein`,
  `TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.lean`). I read that
  declaration's definition at the pin: the connecting map of `0 → M/p → M/p² → M/p → 0`, for every
  `n : ℤ`, under the hypothesis `∀ n, IsSMulRegular (M.X n) p`.
- No suspicious instructions were found in the reviews.

## Beyond the filed text

The identification of Tau Ceti's Bockstein in every degree with `β_p` of shifted complexes (Scope
and ownership) and the sentence on ids cited without a family number (Conventions). Both are
bookkeeping on statements the filed text does not make.

## Filed text

None touched. The edits are in the Conventions' list of suppliers, a Layer 2 Example, the route and
status of 3.12 (beyond the filed text), Downstream consumers, Scope and ownership, and a docstring.
No filed statement changed.
