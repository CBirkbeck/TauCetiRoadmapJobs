# FIX-PKG-CrystalsAndSyntomicWindowsPartVII~2

The review REV-PKG-CrystalsAndSyntomicWindowsPartVII lists one finding (F01) and no small corrections
or format notes.

## F01 (P2) — applied

The finding is right. A Cartesian arrow along `u : T → S` is a morphism of total spaces `G′ → G` over
`u` (NeronModelsAndHeights, conventions, "Cartesian arrows"; AbelianDualityAndLifting, conventions), so
for the zero family (`A = U`, `A_η = Spec K`) the arrow `a_η` along `η_w` is the morphism
`η_w : Spec K → U` itself; `id_(Spec K)` has the wrong target. What is an identity is the induced map
`A_η → A ×_U Spec K = Spec K`.

Change, README §1.10, first Check: "`a_η` is the identity of `Spec K`" → "with `a_U = d_U = j`. Then
`a_η = d_η = η_w : Spec K → U`, a morphism into `U`, not an endomorphism of `Spec K`; the map it
induces from `A_η` to the generic fibre `A ×_U Spec K = Spec K` is the identity of the trivial group
over `K`, and `a_U ∘ a_η = j ∘ η_w = η` is the arrow of `N`." The definition and theorem of §1.10 are
unchanged, as the review says.

Pattern search: the other zero-family Checks and Examples (§1.1 Checks, §2.3 Checks, §3.7 Checks,
Layer 3 Examples) state only that groups, cells, disks, strips and conditions are `0`; none names an
arrow between groups over different bases, so none changes. (In §3.7, `U` is the universal vector
extension, as the Conventions say for Layer 3, so "`U = 0`" there is right.) `Suggested.lean` does not
state §1.10 (its carriers are listed there as missing), so it does not change.

## Adversarial pass on the changed Check

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.10 Check: zero family, arrow `a_η` | `B = Line_p`, torus window `U = Spec 𝔽_p[T, T⁻¹]`, `K = 𝔽_p(T)`, `A = D = U`, `A_η = D_η = Spec K`, `N = M = B` | ring map of `a_η`: the inclusion `𝔽_p[T, T⁻¹] → 𝔽_p(T)` (that is `η_w`); square `Spec K → U` over `η_w` with identity structure maps: `U ×_U Spec K = Spec K`, induced map `id_(Spec K)`, so Cartesian; `a_U = j`, the open immersion of the torus; `j ∘ η_w` is the generic point `η` of `ℙ¹_(𝔽_p)`, the Néron arrow of the trivial group | arrow has target `U` and composes to `η` | Check corrected |
| same, wrong variant `a_η = id_(Spec K)` | same data | target `Spec K ≠ U`; `a_U ∘ id` is not defined (source of `a_U` is `U`) | excluded by the typing of a Cartesian arrow along `η_w` | the Check now names it as the wrong reading |
| same, uniqueness | any `a′ : Spec K → U` over `η_w` | `a′` composed with the structure map `id_U` must equal `η_w`, so `a′ = η_w` | exactly one arrow, as §1.10 states | none |
| same, `d_η` | `D = U`, `M = B` | as for `a_η`: `d_η = η_w`, `d_U ∘ d_η = η` | consistent | stated in the Check |
| §1.10 second Check (recomputed) | `a_U = 0` with `A_η ≠ 0` (an elliptic curve `E` over `K`) | every composite `A_η → A → G_N` is the zero map; the Néron arrow identifies `E` with the generic fibre of `G_N`, not `0` | unchanged, still separates the Cartesian hypothesis | none |

## Supplier citations of the changed section

Only a Check of §1.10 changed; its `*Needs:*` line is unchanged. The citations were resolved again in
this round.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes (open head, #8864) | yes | (a) bases with generic point `η`; (c) windows, open immersions through which `η` factors |
| 1.10 | AbelianDualityAndLifting 1.1 | yes (board design README, §1.1) | yes | (b) dual pairs of abelian schemes with the condition on field fibres; conventions define Cartesian arrows along a morphism of bases |
| 1.10 | NeronModelsAndHeights 1.1 | yes (board package README) | yes | the line over `𝔽_p` with its torus window; conventions: a Cartesian arrow is a morphism `a : G → H` making the square with `u` Cartesian |
| 1.10 | NeronModelsAndHeights 2.2 | yes (board package README) | yes | Néron models over a base, with the Cartesian arrow along `η` |

## Checks

- Elaboration: `lake env lean packages/CrystalsAndSyntomicWindowsPartVII/Suggested.lean` from the
  content checkout exited 0; the only message is the `sorry` warning of `level_lang` (line 86).
  `Suggested.lean` was not changed in this round, so its elaborated signatures are those of the
  worker's `signatures.md`; no `#check @name` comparison was needed.
- Dependency check:

```text
depcheck: 160 roadmaps, 1043 edges, 0 problem(s)
```

- Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 2d7194c9426d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## For the maintainer

No name of `Suggested.lean`, no section id and no supplier addition changed; no other roadmap is
affected. `plan.json`, `additions.json` and the addition unit are unchanged.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 (its family prerequisite, filed as from TransferToTheTorus §1(a)) | §1.10 | same as in the package: the definition and theorem of §1.10 are unchanged; only a Check of §1.10, which the filed text does not contain, was corrected |
