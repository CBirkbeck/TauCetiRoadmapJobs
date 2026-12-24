# FIX-RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2

Two red-team reviews of the same head, both with the verdict "accepted" and no finding:
- `RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2a`: small corrections C01–C02, notes N01–N03.
- `RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2b`: small corrections C01–C02, notes N01–N04.

Three pairs overlap and are settled once each: 2a/C01 with 2b/C01, 2a/N01 with 2b/N02, and 2a/N02 with
2b/N03. Every item has its own section below. No theorem changed, no Lean name changed, no section id
changed, and no unit id changed. The only Lean edit is in the module docstring.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2a/C01, RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2b/C01 (small correction) — applied

Both reviews are right. DivisorClassesOnSurfacesOverFiniteFieldsPartIII is a filed target on the board
with no design, not on main and not an open pull request. The README has said "planned" since the last
round.

Change: in the module docstring of `Suggested.lean`, "3.8 (a), the input of
DivisorClassesOnSurfacesOverFiniteFieldsPartIII, is …" → "3.8 (a), the input the planned
DivisorClassesOnSurfacesOverFiniteFieldsPartIII is to use, is …". This matches the README's
Downstream consumers ("a planned part, is to use §3.8 (a)").

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2a/C02 (small correction) — applied

The correction is right. Poonen's Theorem 3.1 (POO04 line 476, printed p. 9) is about
`f ∈ S₁ ∪ ⋯ ∪ S_d`, so constants are excluded. Remark 1 after Theorem 1.1 (POO04 line 61, p. 2) says
the empty scheme is smooth of every dimension. So a nonzero constant cuts every `X` in a smooth scheme
of dimension `N − 2`, and the "at most `d`" wording was false.

Change: "no form of degree at most `d`" → "no form of degree between `1` and `d`" in the last Check of
§3.9 and in the last Check of the unit for SchemeAndStackFoundations (`additions/pointed-bertini-finite-fields.md`).
Both lines were rewrapped.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2b/C02 (small correction) — applied differently

The issue is real. Brion's Lemma 2.9.1 (2) is stated correctly ("geometrically reduced for `n ≫ 0`").
Its proof, however, takes the nilpotency bound `n₀` over `k` and then appeals to compatibility with
field extensions (BRI16 lines 1235–1239, p. 26). On `{Y^p = tX^p}`, the unit's last Check, a bound
read over `k` fails.

The suggested clause says that Brion's proof "reads the bound after base change to a perfect field".
The printed proof does not literally say that. So the clause qualifies our own use of the lemma instead
of describing Brion's proof.

Change: in unit GroupSchemesOverABase §4.10 (i), the citation now reads "(Brion, …, Lemma 2.9.1 and
Proposition 2.9.2, p. 26, with the bound on `n` taken, as in the route below, from the nilpotency index
after base change to a perfect field, not over `k`)". The paragraph was rewrapped; the statement is
unchanged.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2a/N01, RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2b/N02 (format note) — applied

§3.9 (a) is "the statement of §3.7 with `k` an arbitrary field", and its route is "the routes of §§3.7
and 3.8". Listing §3.7 creates no cycle: the *Needs:* line of §3.7 is §§1.2, 2.3 and 2.4 plus other
roadmaps and the libraries.

Change:
- *Needs:* of §3.9: "§§1.2, 2.3, 2.4, 2.5, 3.6 and 3.8" → "§§1.2, 2.3, 2.4, 2.5, 3.6, 3.7 and 3.8".
- Layer 3 Dependencies: "§3.9 uses §§1.2, 2.3–2.5, 3.6 and 3.8" → "§§1.2, 2.3–2.5 and 3.6–3.8".

The section check reports 0 findings after the change.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2a/N02, RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2b/N03 (format note) — not actionable in this package: whichever change merges second renumbers its addition and its citations; no edit here decides which

Nothing changed. `scratch/overlaps.md` confirms both double adds:
- GroupSchemesOverABase §4.10: #7673 and the TwistedBundlesAndHermitianPencils package.
- SchemeAndStackFoundations §4.26: #7690, #7915, #8268 and three packages.

The worker's `apply_package` accepts all four units under their ids against main as it is now. This is
the same remark as last round's 1a/N01 and 1b/N03, with the same reason.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2a/N03 (format note) — applied

The note is right. Milne's Theorem 10.1 (MILJV line 1232, printed p. 198) states only that a Jacobian
maps onto `A`. The curve section is built in the proof: on p. 199, `C` is cut out as `A` meets a linear
subspace (MILJV lines 1261–1270). The proof that `J_C → A` is surjective runs to p. 200 (lines
1273–1282).

Change: in the last sentence of the route of §3.8, "is the theorem of MILJV, Theorem 10.1, p. 198" →
"is MILJV, Theorem 10.1 and its proof, pp. 198–200", as §3.7, References and `sources.toml` already
have it.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2b/N01 (format note) — applied differently

The fact is right. On main, LefschetzPencilsAndVanishingCycles §3.10 opens with "Bertini with a Taylor
condition at one point": a smooth projective geometrically integral surface over a finite field, a
closed point `P`, and for large `d` a form not vanishing at `P` with smooth section of dimension one.
It is "taken from the source and … not derived in this section" (Poonen 2004, Theorem 1.2). That is a
consequence of clause (q) of unit §4.26, with `Z = {P}` and `T` the nonzero values.

I did not put the half-sentence in the unit. The unit becomes text of SchemeAndStackFoundations, which
LefschetzPencilsAndVanishingCycles builds on (its README cites SchemeAndStackFoundations 44 times).
Naming a consumer's section inside the supplier's own statement would shape the unit by one consumer.
The ownership remark belongs in this roadmap's `## Scope and ownership`, so it went there.

Change: the Scope bullet "Bertini theorems through a rational point and over finite fields:
SchemeAndStackFoundations §4.26" adds ", of whose clause with Taylor conditions
LefschetzPencilsAndVanishingCycles §3.10 quotes, without deriving it, the existence statement for a
surface and a form not vanishing at one closed point". No supply words; the dependency check is
unchanged.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2b/N04 (format note) — applied

The note is right. GAB01 is cited only in `## Scope and ownership`, and OAI26TCD only in the section on
provenance (and References). Neither is cited in §3.8.

Change: in `sources.toml`, `cited_for` changes as follows:
- GAB01: `["3.8"]` → `["Scope and ownership"]`;
- OAI26TCD: `["3.8"]` → `["Provenance: the formal library and the manuscript"]`.

`sources check` reports 0 problems.

## Pattern search

- *A degree range that admits constants.* "at most" was grepped over the README, the units and
  `Suggested.lean`. The only other occurrence of the anti-Bertini statement is the `checks` entry of
  `design/plan.json` ("of degree <= d"). This job may not change that file except for its `gaps`
  list, so it stays; the README and the unit carry the corrected wording.
- *A theorem cited for what is in its proof.* The other MILJV citation (§3.7) already reads "Theorem
  10.1 and its proof, pp. 198–200". The POO04 citations were each checked against their statements:
  - Theorem 1.2 for (q) and (p′): the statement.
  - Lemmas 2.2, 2.4 and 2.6 for the sieve: statements of the lemmas.
  - Theorem 3.1: the statement.
  - Remark 2 after Theorem 3.7 for Gabber: the remark.

  The KLE05 citations of §1.1 already say "Theorem 5.11 and its proof".
- *Brion's Lemma 2.9.1.* It is cited only in the unit for GroupSchemesOverABase. §3.6 (a) and the
  docstring of `exists_abelianQuotient` cite Proposition 2.9.2 (2) for its statement, "`G/Ker(Fⁿ)` is
  smooth for `n ≫ 0`", which is true as stated. The provenance bullet of §3.6 already says "whose image
  is reduced after perfect base change".
- *Needs lines that omit a section whose statement is reused.* §§3.7, 3.8 (a) and 3.8 (c) are each
  "the case of infinite `k`" of §3.9. That is a forward pointer in prose, not a need, and listing §3.9
  there would make a cycle with §3.9's own needs. §3.8's *Needs:* already lists §3.7.
- *`cited_for` entries.* KLE05 (§§1.1, 1.2, 2.3, 2.4), BRI16 (§3.6), POO04 (§3.9), MILJV (§§3.7, 3.8) and
  OAI26lib (§§1.1–3.8) were each checked against the sections that cite them. Every listed section does
  cite its source.
- *Present tense for Part III.* After the docstring change, every mention in `Suggested.lean` and in
  the README (Summary, Downstream consumers, provenance, Scope) says "planned".

## Checks run

**Elaboration** (`lake env lean` on the package's `Suggested.lean`, from the content checkout, 43 s):
ten `declaration uses 'sorry'` warnings (lines 162, 174, 200, 229, 241, 251, 262, 279, 297, 318), no
error. All seven `TauCeti.*` imports have their object files.

**`#check @name`.** A scratch copy of the file had `#check @…` added for all 22 declarations, and I
elaborated it once, with no error. I compared each elaborated type mechanically with its entry in
`scratch/signatures.md`, after normalising whitespace, universe names and the prefixes
`TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartII.` and `TauCeti.AlgebraicGeometry.`.
All 22 are identical. The record's entry `of` (class, line 227) is an artefact of the worker's parser
reading a docstring; it is no declaration. The file has no `variable` block, so every binder is in its
declaration's signature.

**Dependency check:**

```
depcheck: 118 roadmaps, 533 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. One run in the middle of this job printed "113 roadmaps,
514 edges", and so did the same command on the README as committed (`git show HEAD:`), so the counts
are index drift. The final run matches the reviews' 118/533.

**Section check:**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960)
sections: 0 finding(s) against f875e69acd98 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Full gate on a scratch copy** of README.md, Suggested.lean and metadata.toml:

```
gate DivisorClassesOnSurfacesOverFiniteFieldsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
```

`git=1` is the scratch directory not being a repository; nothing else fails.

**Worker checks.** I ran these with the worker's own Python:
- `additions.package_problems`: 0.
- `depgraph.sign_problems`: 0.
- `additions.apply_package`, which reads main and writes nothing: 0 problems. The four units apply under
  2.13, 4.10, 3.15 and 4.26, with no id remapped, and `git status` of the content checkout is clean.

**Sources and citations.**
- `sources check`: 0 problems.
- `roadmaps resolve` (main 79c4619): its only two leads are the package's own units,
  AlgebraicModuliForArithmeticGeometryPartII §2.13 and NeronModelsAndSemistableAbelianVarieties §3.15,
  as in earlier rounds. No Lean name was flagged.
- LefschetzPencilsAndVanishingCycles §3.10 resolves on main, and no open pull request changes that
  roadmap.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.8 (route changed) | AlgebraicModuliForArithmeticGeometryPartII §2.5 | yes (main) | yes | `Pic^τ` open, closed, of finite type; citation unchanged |
| 3.8 (route changed) | GroupSchemesOverABase §4.8 | yes (main) | yes | the group of connected components; unchanged |
| 3.8 (route changed) | JacobianChallenge §§E.3 and E.4 | yes (main) | yes | the dual and the duality API; unchanged |
| 3.8 (route changed) | AlgebraicModuliForArithmeticGeometryPartII Layer 2 (unit §2.13) | unit of this package | yes | applies as 2.13 (last unit on main §2.12) |
| 3.9 (needs changed) | SchemeAndStackFoundations §0.11 | yes (main) | yes | `unramified_criteria` |
| 3.9 (needs changed) | JacobianChallenge §§E.3 and E.4 | yes (main) | yes | as for §3.8 |
| 3.9 (needs changed) | NeronModelsAndSemistableAbelianVarieties Layer 3 (unit §3.15) | unit of this package | yes | clause (a′); applies as 3.15 (last unit on main §3.14) |
| 3.9 (needs changed) | SchemeAndStackFoundations Layer 4 (unit §4.26) | unit of this package | yes | clause (p′); applies as 4.26 (last unit on main §4.25) |
| Scope (changed) | LefschetzPencilsAndVanishingCycles §3.10 | yes (main) | yes | prose, not a need: "Bertini with a Taylor condition at one point", quoted from Poonen, not derived |
| Scope (changed) | SchemeAndStackFoundations §4.26 | unit of this package | yes | clause (q) contains the case §3.10 quotes |
| unit GroupSchemesOverABase §4.10 (changed) | GeometricSatakeAndFusion §4.9 | yes (main) | yes | prose: the Frobenius image "over an algebraically closed field" only |
| unit GroupSchemesOverABase §4.10 (changed) | SchemeAndStackFoundations §§0.23, 0.29 and 4.12 | yes (main) | yes | universal homeomorphisms; scheme Frobenius; generic flatness; unchanged |
| unit GroupSchemesOverABase §4.10 (changed) | JacobianChallenge §E.2; AbelianSchemesAndArithmeticModuli §A3.1; AlgebraicModuliForArithmeticGeometry §1.4 | yes (main) | yes | projectivity; isogenies over a base; relative very ampleness; unchanged |
| unit SchemeAndStackFoundations §4.26 (changed) | its own §4.13 | yes (main) | yes | `bertini_smoothness`: infinite field, a system whose morphism to projective space is an immersion; unchanged |

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Check of §3.9 and of unit §4.26 (POO04 Theorem 3.1) | `N = 2`, `d = 1`; `f = 1`; `f = 0`; `f` linear | `f = 1`: `H_f = ∅`, `H_f ∩ X = ∅`, smooth of dimension `0 = N − 2` (POO04 Remark 1), so "at most `d`" fails for every `X`; `f = 0`: `H_f ∩ X = X` of dimension `1 ≠ 0`, fails either way; linear `f`: Theorem 3.1 gives `X` with every line section singular or of the wrong dimension | "between `1` and `d`" is true, and the old wording false | 2a/C02 |
| *Needs:* of §3.9 | cycle test | §3.7 needs §§1.2, 2.3, 2.4 (and others' sections); none of them needs §3.9; §3.8 needs §3.7 already | no cycle; section check 0 findings | 2a/N01 |
| Route of §3.8, Milne locator | MILJV p. 198 to p. 200 | Theorem 10.1 (p. 198) asserts only `J → A` onto; `C = A ∩ L` is built on p. 199; `J_C → A` onto is concluded on p. 200 | the new locator covers "a curve section" | 2a/N03 |
| Unit §4.10 (i), Brion clause | `{Y^p = tX^p}` and `{Y^(p²) = tX^(p²)}`, `t ∉ k^p` | over `k` both rings are domains (index `1`); over `k^perf` the indices are `p` and `p²`; for the second, `n = 1` gives `v^p = tu^p`, not geometrically reduced, and `n = 2` a line | the bound must be read over `k^perf`, as the clause now says; agrees with the unit's route and last Check | 2b/C02 |
| Scope remark on LefschetzPencilsAndVanishingCycles §3.10 | (q) with `Y = X` a surface, `Z = {P}` reduced, `T = k(P) ∖ {0}` | `#T/#H⁰(Z, O_Z) = 1 − q^(−deg P)`; density `(1 − q^(−deg P))·ζ_U(3)⁻¹ > 0` with `U = X − {P}`; `f(P) ≠ 0` gives `H_f ∩ X = H_f ∩ U`, smooth of dimension `1` | §3.10's theorem follows from (q); a special case quoted from Poonen, so no second owner | 2b/N01 |
| Module docstring of `Suggested.lean` | the README's Downstream consumers and Summary | both say "planned" and "is to use" / "is to derive" | the README and the Lean file agree | 2a/C01 |
| `cited_for` of GAB01, OAI26TCD | grep of the README by key | GAB01: Scope only (and References); OAI26TCD: provenance only (and References); neither in §3.8 | entries now name the sections that cite them | 2b/N04 |

## Ownership

Nothing new is stated here. The Scope sentence records that LefschetzPencilsAndVanishingCycles §3.10
(main) quotes a special case of unit §4.26 (q) without deriving it, so it does not own the general form.
The review 2a reached the same conclusion. Ownership against open pull requests was checked through
`roadmaps resolve` and `scratch/overlaps.md`: no open pull request changes this roadmap or drops an id
it cites.

## Beyond the filed text

- The Milne locator of the route of §3.8 now reads "Theorem 10.1 and its proof, pp. 198–200". The filed
  text cites no book or paper.
- The clause on the bound of Brion's Lemma 2.9.1 in unit GroupSchemesOverABase §4.10.
- The Scope sentence on LefschetzPencilsAndVanishingCycles §3.10.
- The Poonen Check of unit SchemeAndStackFoundations §4.26, which belongs to its clauses (q) and (p′).
  The filed Addition 3 has only (p). The Check's degree range changed.
- §3.9, the form over every field, is beyond the filed text. Its *Needs:* line, its Dependencies entry
  and its Check changed.

## For the maintainer

- No Lean name, section id or unit id changed. Two units changed:
  - GroupSchemesOverABase §4.10: the citation clause of (i), and rewrapping;
  - SchemeAndStackFoundations §4.26: the wording of its last Check.

  The other two units and `additions.json` are unchanged.
- The double adds of GroupSchemesOverABase §4.10 and SchemeAndStackFoundations §4.26 (2a/N02, 2b/N03)
  remain. Whichever change merges second renumbers its addition and its citations.
- `design/plan.json` keeps "of degree <= d" in the `checks` entry for POO04 Theorem 3.1, because this job
  may not edit the plan beyond its `gaps`. The README and the unit carry the corrected range.
- The two reviews' "Source issues" (BRI16, proof of Lemma 2.9.1 (2)) are notes on the source, not on the
  roadmap. The clause added under 2b/C02 tells the reader how the lemma is used here.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §8 (a), "(The Lean's class, which Part III uses.)" | module docstring of `Suggested.lean` (3.8 (a) as the input of Part III) | reworded: Part III is named as planned and "is to use" (2a/C01, 2b/C01), as the README has had since 1a/C04 |
| §8 route | §3.8 route | same; only the Milne locator after the route changed (2a/N03), and the filed route cites no source |
| Addition 2 (i), the Frobenius image | unit GroupSchemesOverABase §4.10 (i) | same statement; a clause on how Brion's lemma is read is added to the citation (2b/C02) |
| Addition 3 (p), smooth sections through a point (to SchemeAndStackFoundations Layer 4) | unit SchemeAndStackFoundations §4.26 (p) | same, not touched; the Check changed under 2a/C02 belongs to (p′) and (q), which the filed text does not have (listed under Beyond the filed text) |
| §6 (b) route and Needs; Addition 3 (c) | §3.6 (b); §3.8 (a) | corrected: RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/F02, carried as corrected and not touched this round |
