# FIX-RT-CrystalsAndSyntomicWindowsPartIII~2

Reviews answered:
- RT-CrystalsAndSyntomicWindowsPartIII~2a: accepted, no finding; C01, C02, N01, N02.
- RT-CrystalsAndSyntomicWindowsPartIII~2b: accepted, no finding; C01, C02, N01.

Two pairs overlap, and each pair is settled once:
- 2a/N02 and 2b/C02: the Check of 4.7 at `ℚ`.
- 2a/N01 and 2b/N01: the two adders of AdicSpacesPartIV F1.19.

Files changed:
- `packages/CrystalsAndSyntomicWindowsPartIII/README.md`: two sentences.
- `packages/CrystalsAndSyntomicWindowsPartIII/Suggested.lean`: one bullet of the module docstring.

Unchanged: `design/plan.json`, `additions.json`, the unit under `additions/`, `metadata.toml` and `sources.toml`.

## RT-CrystalsAndSyntomicWindowsPartIII~2a/C01 (small correction) — applied

I checked the pin. `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean` line 72 declares `TauCeti.AlgebraicGeometry.AbelianScheme S`: a group object of `Over S` that is proper and smooth with geometrically connected fibres.

Tau Ceti's only vector-extension file, `Algebra/AlgebraicGroup/VectorExtension/Section.lean`, treats affine group schemes. Neither library has universal vector extensions of abelian schemes.

**`Suggested.lean`, module docstring, bullet on 1.1 and 1.5.**
- Old: "… are absent …, and so are the projective abelian schemes of that roadmap's conventions as a class of commutative group objects".
- New: "the pins have abelian schemes as group objects of `Over S` … (Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme`), but universal vector extensions in cocycle form … are absent".

The README's sentence on the acceptance test (Conventions) already says only this, and stays as it is.

## RT-CrystalsAndSyntomicWindowsPartIII~2a/C02 (small correction) — not actionable in this package: the sentence the remark asks for would cite, inside AdicSpacesPartIV, a section that is not in AdicSpacesPartIV on main

The remark is true: the two units define the same notions. The reviewer also says that nothing can change in the unit until the other unit is on main, and that is the reason no edit here can settle it.

A unit added to AdicSpacesPartIV may rest only on what that roadmap has. AdicSpacesPartIV Layer F1 on main (2be2d69) still ends at §F1.18. AbelianDualityAndLiftingPartII's unit *weak completeness relative to a subring* exists only in that roadmap's board package (head 01471a9). A sentence in this unit naming it would dangle when this unit is applied first.

This README already records the agreement. The contract "From TauCetiRoadmap.AdicSpacesPartIV" says:
- the unit's notions are "the notions of AbelianDualityAndLiftingPartII §1.1(a)";
- the facts its route argues are that roadmap's §1.1(a) clauses and clauses (a) and (b) of the other unit.

The one sentence the reviewer gives (the notions are the other section's for `C` the image of `ℤ`, and the route's first facts are its clause (a)) belongs to the port, once the other unit is on main. It is listed under the maintainer notes.

## RT-CrystalsAndSyntomicWindowsPartIII~2a/N01, RT-CrystalsAndSyntomicWindowsPartIII~2b/N01 (format note) — not actionable in this package: which unit keeps F1.19 is decided when the two reach AdicSpacesPartIV

Both notes say the same thing: this package's Čech comparison and AbelianDualityAndLiftingPartII's relative weak completeness both take AdicSpacesPartIV F1.19. The second to merge renumbers its addition and its citations.

Nothing here depends on the outcome:
- `additions.json` must carry the id the layer takes on main, which is F1.19, since main still ends at F1.18. The worker's check refuses any other id.
- This README cites the other unit only by its title, never by an id.

## RT-CrystalsAndSyntomicWindowsPartIII~2a/N02, RT-CrystalsAndSyntomicWindowsPartIII~2b/C02 (small correction) — applied

**README, 4.7, third Check.**
- Old: "Separation is needed in (ii): in `ℚ`, `p` is a unit, so …".
- New: "Separation is needed in (ii): in `ℚ`, for `p ≥ 1`, `p` is a unit, so …".

Verified:
- **`p ≥ 1`.** `p` is a nonzerodivisor of `ℚ` and `⋂ pⁿℚ = ℚ ≠ 0`, so (ii)'s hypothesis fails. A `ℚ`-algebra `T` with `p^(2m+2) = 0` is `0`, where `G(T)` is a single point. `p` divides every `v`, so every `v ∈ ℚ^I` is a weak logarithm.
- **`p = 0`.** `0 = 0` in `ℚ`, so (ii)'s first alternative holds, and `0 ∣ v` forces `v = 0`: uniqueness.

Other Checks over `ℚ` were checked for the same slip. The third Check of 1.5 already says "`p` prime", and no other Check over `ℚ` covers an unrestricted `p`.

## RT-CrystalsAndSyntomicWindowsPartIII~2b/C01 (small correction) — applied

Verified at the AbelianDualityAndLiftingPartII package head (01471a9):
- its §1.1(a)(iii), Noetherianity and dagger-finiteness of `R′†`, and (v), flatness of `R′ → R′†`, are stated for every `p ∈ ℕ`;
- clause (a) of its unit *weak completeness relative to a subring* (extension property, `W/pⁿW ≅ A/pⁿA`) is stated for every `p`;
- clause (b) of that unit opens "For `p` prime".

**README, contract "From TauCetiRoadmap.AdicSpacesPartIV", paragraph after the three clauses of §F1.19.**
- Old: "… are, for every `p`, AbelianDualityAndLiftingPartII §1.1(a)(ii), (iii) and (v), and the clauses (a) and (b) of the section … above".
- New: "… are, for every `p`, AbelianDualityAndLiftingPartII §1.1(a)(ii), (iii) and (v) and clause (a) of the section … above, and, for `p` prime, its clause (b)".

I kept (ii), unlike the reviewer's suggested wording. It states functoriality of the weak completion for every `p`, which is part of the extension property the route uses at `O(U_S) → O(U_S)†`. The new wording also matches the filed route of the addition ("for `p` prime this is clause (b) …; for the other `p` it is a step of the collection").

I looked for the same pattern elsewhere:
- The first paragraph of the same contract already puts clause (b) under "for `p` prime".
- 3.3(c) cites clauses (b) and (c) for a prime `p`, as its statement has it.

## Checks

**Elaboration.** `lake env lean packages/CrystalsAndSyntomicWindowsPartIII/Suggested.lean`, run from the content checkout, exits 0. It gives six warnings, all `declaration uses 'sorry'`, at lines 142, 152, 203, 212, 221 and 230. These are one line lower than before because the docstring gained a line.

**`#check @name` pass.** I checked all 18 declarations in one scratch copy with `#check @…` appended. Every elaborated type is the same as before this round, since only the docstring changed. For example:
- `TangentBasis.exists_isWeakLog` takes `Nat.Prime p`, `IsArcLiftable G p`, `IsTestRing p R` and `IsTrivialMod x ↑p`;
- `TangentBasis.IsWeakLog.unique` takes `IsTestRing p R`;
- `TangentBasis.IsWeakLog.mul` and `TangentBasis.IsWeakLog.map` carry `[IsCommMonObj G]`.

**Dependency check.**

```
depcheck: 161 roadmaps, 1041 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

**Section check.**

```
sections: 0 finding(s) against 2be2d6915e82 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citation leads.** `scratch/citations.md` lists the same leads as the last round:
- the four family suppliers, which are board packages earlier in the merge order, cited in the bare form;
- `AdicSpacesPartIV §F1.19`, which is this package's own unit;
- this file's own four theorem names, all declared and checked above.

**Supplier citations of the changed text.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| contract From TauCetiRoadmap.AdicSpacesPartIV | AbelianDualityAndLiftingPartII §1.1(a)(ii) | yes, package head 01471a9 | yes: weak completion a functor, for all `A`, `C`, `p` | kept |
| contract From TauCetiRoadmap.AdicSpacesPartIV | AbelianDualityAndLiftingPartII §1.1(a)(iii) | yes | yes: dagger-finite rings Noetherian; `R′†` dagger-finite, every `p` | |
| contract From TauCetiRoadmap.AdicSpacesPartIV | AbelianDualityAndLiftingPartII §1.1(a)(v) | yes | yes: `R′ → R′†` flat, every `p` | |
| contract From TauCetiRoadmap.AdicSpacesPartIV | AdicSpacesPartIV Layer F1, weak completeness relative to a subring, clause (a) | yes, as the unit of that package | yes: extension property, `W/pⁿW ≅ A/pⁿA`, every `p` | cited by title |
| contract From TauCetiRoadmap.AdicSpacesPartIV | same section, clause (b) | yes | yes: `B†` Noetherian, `R′†` dagger-finite, for `p` prime | now scoped to `p` prime |
| 4.7 Check | none | | | wording only |

## Adversarial pass (changed text)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.7 Check, separation needed | `ℚ`, `p = 1, 2`, `m = 0, 1`; `ℚ`, `p = 0` | `p = 1, 2`: `pⁿℚ = ℚ`, so `⋂ = ℚ ≠ 0`; `T` with `p^(2m+2) = 0` (`1`, `4`, `16`) and `p` invertible is `0`; `G(0)` one point; `p ∣ v` for all `v`. `p = 0`: `0 = 0` in `ℚ`, `0 ∣ v ⇒ v = 0` | holds for `p ≥ 1`; at `p = 0` (ii) applies | scoped to `p ≥ 1` |
| contract: facts on dagger rings, by `p` | `p = 6`; `p = 3`; `p = 0` | `p = 6`: (iii) and (v) at 01471a9 state Noetherianity and flatness, clause (b) does not apply; `p = 3`: clause (b) gives `B† = (B ⊗ ℤ_3)†`, Noetherian; `p = 0`: `A† = A`, clause (a) gives `A/0 = A` | each fact sourced at every `p` | clause (b) scoped to `p` prime |
| docstring: abelian schemes at the pin | `AbelianScheme` fields; `VectorExtension/Section.lean` | 5 fields: `toOver`, `grpObj`, `isProper`, `smooth`, `geometricallyConnected`; vector extensions only of affine group schemes (Hopf algebras), with no universality | pins have the group objects and lack universal vector extensions | reworded |

## Questions in the reviews

These change nothing here.
- Both "For the human reviewers" sections: the licence of the OAI26lib parallels, the targets with no source beyond their written routes (1.5, 3.6, 4.7, the Comparison), and the merge-order place of CrystalsAndSyntomicWindowsPartVI.
- Review 2a's question whether weak universality becomes statable with a structure for vector extensions with coordinates on `Points` was not tested. The docstring keeps it as not statable, with the missing carrier now named exactly.

## Beyond the filed text

None. This round adds no target, Check, source or supplier contract.

## Maintainer notes

- **Two adders of AdicSpacesPartIV F1.19.** This package's Čech comparison and AbelianDualityAndLiftingPartII's relative weak completeness both take F1.19. The second to merge renumbers its addition and its citations. This README cites the other unit by title only.
- **At the port (2a/C02).** Once AbelianDualityAndLiftingPartII's unit is on main, this unit's setting can gain one sentence: its notions are that section's for `C` the image of `ℤ`, and the first facts of its route are that section's clause (a). The "AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring …)" citations on the Needs lines of 1.1, 1.5, 3.3, 4.4 and 4.7 can then be signed.
- No Lean name changed, and no name other roadmaps cite changed.
- Ownership against open pull requests: no construction was added in this round.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1, the addition's route ("for p prime this is clause (b) of the addition at §F1.5; for the other p it is a step of the collection") | contract From TauCetiRoadmap.AdicSpacesPartIV, paragraph after §F1.19's clauses | same: the citation now carries clause (b) for `p` prime only, as filed |

The other two changes touch no filed section: the docstring of `Suggested.lean`, and the Check of 4.7, an added target.
