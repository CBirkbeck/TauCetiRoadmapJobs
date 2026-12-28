# FIX-RT-CrystalsAndSyntomicWindowsPartVI~2

Two reviews were settled here:
- RT-CrystalsAndSyntomicWindowsPartVI~2a: accepted, no finding; it raises C01, N01 and N02.
- RT-CrystalsAndSyntomicWindowsPartVI~2b: accepted, no finding; it raises C01, N01 and N02.

Neither review raises an F or R finding. Each small correction and note has its own heading below.
Two of them are the same remark, the length of one docstring line (2a/N01 and 2b/N02), and are
settled once.

Two files changed: `packages/CrystalsAndSyntomicWindowsPartVI/README.md` and one docstring line of
`packages/CrystalsAndSyntomicWindowsPartVI/Suggested.lean`. These are untouched: `metadata.toml`,
`sources.toml`, `design/plan.json` and `additions.json` (still `{"additions": []}`). No section id,
no Lean name and no statement changed.

## RT-CrystalsAndSyntomicWindowsPartVI~2a/C01 (small correction) — applied

The Conventions bullet on universes ended with "and so do the complexes of 1.1(e)–(i) and of
Layer 3". It now goes on: "… and the sheaf that 3.5(a) builds from a presheaf on charts, whose
sections are families over geometric points; wherever that sheaf or its sections are compared with a
sheaf or a group in the universe of `X` (3.5(a)(ii), 3.5(b), 3.6(c) and the Checks of 3.5), the
latter is first lifted to the universe above."

Checked at the head of RankGapsOnThickCrosses, SchemeAndStackFoundations §2.28. The set `P(X)` of
geometric points with algebraically closed fields in the universe of `X` is a set one universe
higher.

The pattern was repaired in more places than the reviewer listed. Besides 3.5(a)(ii) and 3.6(c),
two more texts compare this sheaf with objects in the universe of `X`:
- 3.5(b): "`F(Y) ≅` the global sections";
- the Checks of 3.5: the constant sheaf `ℤ` and the sheaf `O`.

I chose the reviewer's first option. The second (families over a point system `P′`) would change the
3.5(a) definition, whose stalks are indexed by all geometric points. It would also separate this
sheaf from the Godement cochains, which the Conventions already place one universe up.

## RT-CrystalsAndSyntomicWindowsPartVI~2a/N01, RT-CrystalsAndSyntomicWindowsPartVI~2b/N02 (note) — applied

In the module docstring of `Suggested.lean`, the 114-character line "… applied to the square. The
headline theorems stated here" is now split after "the square.". No line of the file is longer than
100 characters now. The docstring text is otherwise unchanged.

## RT-CrystalsAndSyntomicWindowsPartVI~2a/N02 (note) — applied

Four needs texts now name 2.2:
- 2.4 *Needs:* "§2.3" → "§§2.2, 2.3". 2.4(b) uses the unit `p`-basis and 2.4(e) the Euler lift,
  both 2.2(b).
- 3.7 *Needs:* "§§0.8, 1.1, 2.3, …" → "§§0.8, 1.1, 2.2, 2.3, …". 3.7 uses the local probes of 2.2(f),
  and its clause (g) uses 2.2(e)(ii) and 2.2(h).
- Layer 3 Dependencies: 3.7 now "needs … 2.2 (the local probes, and for (g) its clauses (e)(ii) and
  (h))".
- Layer 2 Dependencies (same pattern): 2.4 now "needs 2.2 (Euler lifts and unit `p`-bases), 2.3, …".

2.2 needs no section of 2.3–3.7, so no cycle arises. The section check stays at 0.

## RT-CrystalsAndSyntomicWindowsPartVI~2b/C01 (small correction) — applied

The first Check of 3.7 now has one more instance, after the case `C = a + b`: "For `a = 0`, `b = 3`
and `n = 1` the choice `C = a + b + 2 = 5` would allow `j = 5`, where `⌊j/2⌋ = 2 < b·n = 3`, while
`a + 2b + 2 = 8` gives `⌊j/2⌋ ≥ 4 ≥ 3`."

The earlier instances did not show that the `2b` is needed. With this one, the closing sentence ("So
both the `2b` and the `+ 2` are used") follows from what comes before it.

## RT-CrystalsAndSyntomicWindowsPartVI~2b/N01 (note) — applied

In the route of 3.6(a), "the case `n = 0` is the empty power" → "the case `n = 0` is the zero
system". For `n = 0` the system is `X ↦ (I → T/p⁰T) = 0` whatever `I` is, as the second Check of 3.6
says (`T_0 = 0`).

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: the 3.5(a) sheaf lies one universe up | `X = Spec k`, `k` separably closed | the geometric points `Spec Ω → X`, one for each algebraically closed `Ω` in universe `u`, form a set in `u + 1` (SchemeAndStackFoundations §2.28); families over them lie in `u + 1` | true | clause added (2a/C01) |
| 3.6(c) "its sheaf is `A_r`" read through the clause | `U → Spec S` étale | sections `Hom_S(U, A)` in `u`, lifted to `u + 1`; the sheaf of `points(A)` takes the same values, as families of points over the strict localisations | an isomorphism of sheaves in `u + 1` | read through the clause |
| 3.5(b) `F(Y) ≅` global sections | the identity chart | `F(Y)` in `u`, sections in `u + 1`: an additive bijection after lifting `F(Y)` | true | read through the clause |
| 3.5 Check: the constant presheaf | `X = Spec 𝔽_p`, chart `Spec(𝔽_p × 𝔽_p)` | sheaf sections `(ℤ/p)²` against `ℤ/p`, after lifting; chart `Spec 0`: sheaf `0` against `ℤ/p` | still not valid | none |
| 2.4 needs 2.2 | 2.4(b), (e) | unit `p`-basis `t` with `δ_S` (2.2(b)); "an Euler lift `X`" (2.2(b)) | used | §2.2 added (2a/N02) |
| 3.7 needs 2.2 | opening sentence, (g) | `Q̄ᵥ`, `M̄ᵥ` at the local probe `v` (2.2(f)); (g) cites 2.2(h) and 2.2(e)(ii) | used | §2.2 added (2a/N02) |
| no cycle | needs of 2.2 | HabiroRings, SchemeAndStackFoundations, Tau Ceti and the family; none of 2.3–3.7 | acyclic | section check 0 |
| 3.7 Check, constant | `(a, b, n) = (0, 3, 1)` | `C = a + b + 2 = 5`: `j = 5`, `⌊5/2⌋ = 2 < 3 = b·n`; `C = a + 2b + 2 = 8`: `j ≥ 8`, `⌊j/2⌋ ≥ 4 ≥ 3`, `a·n = 0 ≤ j`, `j ≥ 2` | `a + b + 2` fails, `a + 2b + 2` passes | instance added (2b/C01) |
| 3.7 Check, earlier instances | `(0, 1, 1)`; `a = b = 0` | `C = 1`: `⌊1/2⌋ = 0 < 1`; `C = 0`: `j = 0` (3.6(b)(i) fails); `C = 1`: `⌊1/2⌋ = 0` | as before | none |
| 3.7(f) side conditions | general `a, b, n > 0` | `j ≥ (a + 2b + 2)n` gives `2bn ≤ j`, so `bn ≤ ⌊j/2⌋`; and `j ≥ 2`, `an ≤ j` | true | none |
| 3.6(a) base case | `n = 0`, any `I` (empty or not) | `M̄_0(X) = I → T/T = 0`: the zero presheaf is valid (`0 → 0` bijective) and acyclic | true | wording (2b/N01) |
| 3.6(a) inductive step at `n = 0 → 1` | `0 → M̄_0 → M̄_1 → (I → S) → 0` | `0 → 0 → (I → T/p) → (I → S) → 0`, with `T/p ≅ S` by `ρ` | exact | none |

## Checks

- **Elaboration.** `lake env lean packages/CrystalsAndSyntomicWindowsPartVI/Suggested.lean`, run
  from the content checkout: 7 warnings "declaration uses `sorry`" (lines 158, 170, 177, 200, 217,
  239, 316) and no error.
- **Signatures.** I copied the file to scratch, added a `#check @name` for each of the 21
  declarations, and elaborated the copy once. Each elaborated type matches `signatures.md` exactly,
  so no binder changed; only the docstring did. No Lean name was added or removed.
- **Dependency check.** `depcheck: 158 roadmaps, 1039 edges, 0 problem(s)`, with no UPWARD, CYCLE or
  `moved:` line. The pre-edit README gives the same 1039 at this index. The two new needs are inside
  this roadmap. The reviews' 157/1032 came from an older index.
- **Section check.**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
      sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Citations.** `roadmaps resolve` lists no Lean name that it finds nowhere. As before, it lists
  three family suppliers that exist only as board designs or packages: CrystalsAndSyntomicWindows,
  its Part II, and AbelianDualityAndLiftingPartII.

## For the maintainer

- No name or section id that other roadmaps cite changed.
- The Conventions now say that the sheaf of 3.5(a) lies one universe up, as the Godement cochains
  already did. An implementer of 3.5(a) lifts the comparison sheaves (`A_r`, `O`, the constant
  sheaves) with `ULift`, or `AddCommGrpCat.uliftFunctor`, before comparing.
- The section on Lang's theorem planned for ReductiveGroupsPartII is still cited by its title in 2.4.
  It is the Addition 3 of the CrystalsAndSyntomicWindowsPartII package, which is not on main.

## Filed text

| filed section | where | status |
|---|---|---|
| §4 (Needs) | 2.4 *Needs:* and the Layer 2 Dependencies | reworded: §2.2 is added beside the filed "§3", because 2.4(b) and (e) use unit `p`-bases and Euler lifts; no statement changes |
| §6 (Route of (a)) | 3.6, route of (a) | reworded: the filed "the case n = 0 is the empty power" becomes "the zero system" (for `n = 0`, `I → T/p⁰T = 0`); the route and the statement are the same |
| §7 (Needs) | 3.7 *Needs:* and the Layer 3 Dependencies | same: the filed "§§1–6" includes §2, which the README now lists as 2.2 |

## Beyond the filed text

- In the Conventions, the clause on the universe of the sheaf of 3.5(a) and on the lifting used in
  its comparisons.
- In the first Check of 3.7, the instance `a = 0`, `b = 3`, `n = 1`.
