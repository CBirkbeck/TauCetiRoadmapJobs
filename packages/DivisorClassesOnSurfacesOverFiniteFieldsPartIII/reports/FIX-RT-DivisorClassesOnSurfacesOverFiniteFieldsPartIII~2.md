# FIX-RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2

Repair after red-team round 2. Both passes, `RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2a` and `RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2b`, return the verdict accepted and raise no finding (no R or F entry). Pass a lists one small correction, C01, and three format notes, N01–N03. Pass b lists two small corrections, C01–C02, and three format notes, N01–N03. The two N01 notes say the same thing and are settled once below, in one section. I checked every item against the text and the sources, and none is wrong. All the corrections are applied, and so are the notes that change text. The two notes that ask for no edit at this stage are recorded below.

Files changed:
- `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md`
- `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/Suggested.lean` (module docstring only)

Unchanged: `additions.json`, the seven units under `additions/` and their Lean file, `design/plan.json`, `metadata.toml` and `sources.toml`.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2a/C01 (small correction) — applied

Verified. Under 3.5(b), `(C, A, 0)` is a witness for every `A`, with `a = b = 0`, because `b(a(x)) = 0 = 0·x`. So the docstring's third item, as written, made a claim about every abelian variety. Changes:
- Docstring. Old: "every abelian variety over `K` with a Jacobian witness has …". New: "every abelian variety `A` over `K` with a Jacobian witness `(C, A, n)` (README 3.5(b)), where `C` is a smooth projective geometrically connected curve over `K` with a `K`-point and `n ≠ 0`, has …". This also brings the curve's hypotheses in line with README 5.2(a)–(b).
- Same pattern in the Summary. Old: "if every abelian variety over `K` has a Jacobian witness". New: "… has a Jacobian witness with `n ≠ 0`".
- I checked every other use of "witness": lines 95, 619, 712, 818–829, 859, 881 and 891 already carry `n ≠ 0`, carry an `n` that the statement uses, or refer back to (b).

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2b/C01 (small correction) — applied

Verified. Filed §6(c) defines the test as the map on `H⁰` after base change to the strict localisation, and OAI26lib names it `StrictTest` (StrictPush.lean). README 3.3(a) gains, at its end: "; call this map the strict test of `u` at `x̄`". The Check of 3.3 and the Scope sentence now refer to a defined term.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2b/C02 (small correction) — applied

Verified:
- 3.1(b) and (d) assume locally noetherian schemes.
- 3.1(c), 3.2(b) and 3.3 assume quasi-compact quasi-separated morphisms.
- 3.1(a) concerns quasi-compact flat monomorphisms.

In Scope, the old text "3.1–3.3 are general étale-cohomological facts, stated for every scheme" becomes "… facts about schemes, under the hypotheses each states (local noetherianity, quasi-compactness and quasi-separation among them); bases enter them only as particular cases." The words "particular cases" cover the clauses "if `Y` is a base" and "in particular `η` for a base" of 3.1(a)–(b).

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2b/N02 (format note) — applied

1.2 now says: "for a field `L` with a ring map `K → L` and `s : Spec L → Spec K` the induced morphism we write `A_L` (it is the sheaf of the base change of `A` to `L`)". So `A_(K_v)` in `res_v` is `A_s` for `s = Spec loc_v`. The existing uses of `A_K`, `A_k`, `A′_(K′)` and `R_K` are the case `L = K` and stay consistent.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2b/N03 (format note) — applied

Verified:
- By 3.1(a), the base change `Y → X` of the strict localisation induces isomorphisms of strict localisations.
- So 3.1(d), for `𝔾_m` over `Spec ℤ`, identifies the inverse image of `𝔾_(m,X)` with `𝔾_(m,Y)`.
- Then 3.1(c) with `q = 1` gives the stalk `H¹(Y, 𝔾_m) = Pic Y` for every quasi-compact quasi-separated `f`.
- Endomorphisms `γ` act through the base change of the induced endomorphism of `Spec O^sh`. That base change is the only `j` over it that commutes with `Y → X`, so the equivariance holds as well.

The route of 3.5 gains this sentence: "Pointedness enters this route only through 3.2(b) and 3.2(d): the isomorphism of (a) exists for every quasi-compact quasi-separated `f`, since …". The statement of (a) keeps its filed hypothesis, which is "pointed" in filed §7(a).

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2a/N03 (format note) — applied

Item (iii) of 5.3 names 3.5(b), item (iv) names 3.2(c) and 4.1, and item (vi) names 2.1. The `*Needs:*` line of 5.3 becomes "§§2.1, 3.2, 3.5, 4.1, 4.2, 5.1 and 5.2", and its Dependencies sentence changes to match. All the added sections come earlier, and the section check finds no cycle.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2a/N01, RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2b/N01 (format note) — not actionable in this package: which of two adders of one id merges second is a matter of the merge order

Other open work also adds sections numbered SchemeAndStackFoundations §§2.26–2.28 and 3.9, with different statements. Whichever change merges second renumbers its addition and its citations. For this package, that includes the citation of SchemeAndStackFoundations §2.27 inside the unit for NeronModelsAndSemistableAbelianVarieties §6.16.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2a/N02 (format note) — not actionable in this package: the ids are written when the worker applies the units to their suppliers at the port

The note concerns the port. The section check applies no supplier unit, so a `*Needs:*` citation of §§2.26, 2.27, 3.9, §6.16, §2.7 or §7.28 today gives an `UNRESOLVED` line. Round 1's report records this with output. Once the units are in their suppliers, the five clauses take the ids that the Dependencies paragraphs already give:
- 2.1: SchemeAndStackFoundations §§2.1 and 2.27; NeronModelsAndSemistableAbelianVarieties §6.16.
- 2.3: SchemeAndStackFoundations §§0.14, 0.31, 1.15, 2.3, 2.11 and 2.27; NeronModelsAndSemistableAbelianVarieties §6.16.
- 3.2: SchemeAndStackFoundations §§2.1, 2.2, 2.11 and 2.26.
- 3.4: SchemeAndStackFoundations §3.9.
- 5.1: GaloisActionOnEtaleCohomology §2.7; MotivesAndAlgebraicCycles §7.28.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2, `A_L` | `L = K` with `s = id`; `L = K_v`; `A = 𝔾_m`; `A = 0`; `L = K^s` | `A_K` as before. Sections of `A_(K_v)` over an étale `U → Spec K_v` are `Hom_K(U, A) = Hom_(K_v)(U, A ×_K K_v)`. `𝔾_(m,K_v)`; `0`. Stalk `A(K^s)` | holds; agrees with every earlier use of the notation | notation added |
| 3.3(a), the strict test | `f = id`; `u : G → f_*F` with `f : S → Spec O^sh` | `S_x̄ = Spec O^sh`, so the test is `G_x̄ → F_x̄`, as the Check says. For a strictly local target, `H⁰(S, F)` is the stalk of `f_*F` at the closed point | holds | name added |
| 3.5(a) without pointedness | the real conic `X → Spec ℝ` (not pointed); `f = id_S`; `ℙ¹_k → Spec k` | conic: the stalk at `Spec ℂ` is `H¹(X_ℂ, 𝔾_m) = Pic ℙ¹_ℂ = ℤ`; conjugation acts by pullback along `id × conj`, which keeps the degree, so the action is trivial. This matches the Check of 3.2 (`H⁰(Spec ℝ, R(f)) = ℤ`). `id`: `Pic(Spec O^sh) = 0 =` stalk of `R(id) = 0`. `ℙ¹`: `ℤ` on both routes | holds | sentence added to the route; statement unchanged |
| docstring and Summary, witness with `n ≠ 0` | `(C, A, 0)` for any `A`; `(C, Jac C, 1)`; `(C, 0, 1)` | `0` is now excluded. With `n = 1` and `ℓ` any prime `≠ p`, 5.2(a) applies to `ℓ ∤ p`. `A = 0`: `Ш = 0` | holds; now agrees with 5.2(b) | `n ≠ 0` and the curve's hypotheses added |
| Scope, 3.1–3.3 | 3.1(b) without noetherian hypotheses; 3.1(c) with `f` not quasi-compact | the sentence now defers to each section's own hypotheses; no section is claimed beyond them | holds | reworded |
| 5.3 `*Needs:*` | ids named in items (iii), (iv) and (vi) | 2.1, 3.2, 3.5 and 4.1 all come before 5.3; the section check finds no cycle | holds | ids added |

I recomputed the Checks of the changed sections against the changed text: the two of 1.2, the one of 3.3, the three of 3.5, and the three of 5.2 that the docstring's third item relies on. None contradicts a statement.

## Checks

**Elaboration.** From the content checkout I ran `lake env lean packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/Suggested.lean`. It exited with 0 and printed no messages, both after the first edit and after the final docstring. The file declares nothing, so the `#check @name` comparison has nothing to compare. The only change to it is in the module docstring.

**Dependency check.**

```
depcheck: 128 roadmaps, 605 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882)
sections: 0 finding(s) against c4ffe106fb14 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Ownership.** This round adds no construction, supplier citation or source, so no new ownership question arises.

## For the maintainer

- No Lean name, section id or supplier citation changes. Nothing that another roadmap cites changes.
- At the port, the five `*Needs:*` clauses listed under RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2a/N02 take the ids of the units.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §2, the sheaf of a commutative group and Ш | README 1.2 | same statement; the notation `A_L` for the base-changed sheaf used in `res_v` is now defined (~2b/N02) |
| §6(c), the strict test | README 3.3(a) | reworded: the name "strict test" is given to the stalk map of (a), as the filed §6(c) defines it; the statements are unchanged |
| §7(a), the retract over a strict localisation | README 3.5(a) and its route | same statement, pointed as filed; the route now notes that pointedness enters only through 3.2(b) and 3.2(d) (~2b/N03) |
| §9, assembly | `Suggested.lean` module docstring (README 5.2 unchanged) | the docstring's summary of 5.2(b) now carries `n ≠ 0` and the curve's hypotheses, as README 5.2(b) and the filed §9 have them (~2a/C01) |
| §10, the manuscript | README 5.3 | same items; its `*Needs:*` line names the sections the items name (~2a/N03) |

## Beyond the filed text

- One sentence in the route of 3.5: the isomorphism of (a) also exists without pointedness.
- The notation `A_L`, defined in 1.2.

## Doubts about the filed text

- none
