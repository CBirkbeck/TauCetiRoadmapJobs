# Review of CrystalsAndSyntomicWindowsPartIII (pull request #9802 at 053c260)
**Verdict:** accepted

**Summary.** Accepted for a human's final approval: no finding. The one change since the previous review writes the kernel in the definition of arc-liftable groups as that of the underlying ring map, which is the same ideal, so the definition and the four weak-logarithm theorems that use it say what they said before, and the file elaborates at the current pin. There are no small corrections and two format notes, neither blocking; nothing is left for a human to decide beyond the final approval.

## N01 — Supplier sections on the Needs lines lack a section sign

In TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIII/README.md, lines 560–562, `AbelianDualityAndLifting 1.1`, `CrystalsAndSyntomicWindows 2.3` and `CrystalsAndSyntomicWindowsPartII 1.1` would carry `§` before the id in the house style. Each id already has its own roadmap name; these are not ambiguous lists.

## N02 — The changed line of `IsArcLiftable` is 101 characters long

In TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIII/Suggested.lean, line 183, the added coercion takes the line one character past 100. Breaking it before `RingHom.ker` would keep the limit.

## Previous findings

- N01 — not repaired: the Needs line of §2.2 (lines 560–562) is unchanged and still writes the three supplier ids without a section sign; repeated above as a format note.

The previous report had no finding (R) and no small correction (C) of its own to account for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.4 (d) `IsArcLiftable`, kernel clause | `T = ℤ/9`, `P = ℤ/3`, `q` reduction, `p = 3`, `G = 𝔾_m` and `μ₃` | `ker q = {0,3,6} = span{3}` as a ring map and as an algebra map; `𝔾_m`: `{1,2,4,5,7,8} → {1,2}` onto; `μ₃`: `{1,4,7} → {1}` onto. | Same ideal, same predicate | none |
| 4.4 (d), degenerate `q` and `p` | `q = id`; `p = 1` | `ker id = 0 ≤ pT`, `G(id)` onto; at `p = 1` separatedness gives `T = ⋂ 1ⁿT = 0`, so `P = 0` and `G(q)` is the identity. | No vacuity or junk introduced | none |
| 4.4 (d), README against Lean | line 720–722 of the README | README: ring `T`, map `s : K → T`; Lean: `K`-algebras and `q` under `K`. `s` is the algebra structure; the README says so. | Same generality | none |

The rows for untouched statements stand as in the previous review, of `5628443`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 (d), Lean docstring | none | — | — | The changed declaration and its docstring cite no other roadmap; no Needs line changed. |

- Changed passages: 1 line of Suggested.lean (line 183); README, metadata and the supplier addition in AdicSpacesPartIV are identical to `5628443` (the diff of both folders against that head shows only this line).
- Elaboration: `lake env lean` on Suggested.lean at this head succeeds with six `sorry` warnings (lines 142, 152, 203, 212, 221, 230) and nothing else; the elaborated type of `IsArcLiftable` is `{K} → [CommRing K] → Over (Spec K) → ℕ → Prop`, as before, and the four theorems that take it as a hypothesis keep their signatures.
- Source locators newly checked: 0; none of the seven seeded targets changed, and their verification is carried forward.
- Library declarations opened: 0 new; the change uses only `RingHom.ker` and the coercion of an algebra map to a ring map, both exercised by the elaboration.
- Automatic checks: every check passed at this head, including the targeted build and the supplier-gap check; none set aside. Dependency check run again: `depcheck: 155 roadmaps, 1080 edges, 0 problem(s)`. Section check run again: `sections: 0 finding(s) against 5172bcd9943e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- The pull request's text against this head: the title and description describe an unchanged roadmap and supplier addition; the build claim holds at the new pin; against the base the pull request changes only the two declared folders. No fingerprint transition; `core = true` is present.
- Filed text: one paragraph compared (§4(d) of the filed text, board issue 45403: kernel of a surjective ring map inside `pT`, for every `s : K → T`; the Lean line states the same clause); departures: none.

Overlap check: the previous audit read CrystalsAndSyntomicWindowsPartIV, CrystalsAndSyntomicWindowsPartII and AbelianDualityOnToriPartII; its ownership conclusions stand for this folder, whose README is unchanged. The overlap results report no conflicting change and no dropped cited id; AdicSpacesPartIV §F1.19 is still added by this pull request and by the AbelianDualityAndLiftingPartII one, and the description says that the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 1 passage (the changed Lean line, which carries no prose) compared with 0 sources, none shared. The previous wording audit stands; OAI26lib retains the largest share of locators. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The layers are steps of the formal proof, in the OpenAI mathematics collection (2026), that the Birch–Swinnerton-Dyer formula for abelian varieties over global function fields follows from finiteness of one primary part of Ш; the weak logarithm is compared with the formal logarithm of HeightsRationalPointsAndObstructions §1.16 (Katz; Mattuck). Rests on the README's Summary and OAI26lib as opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (github.com/openai/math, not refereed), where `WeakUniversality`, `exists_log`, `tiny_eq_iff` were opened. Field: arithmetic algebraic geometry. Author CBirkbeck matches no source author. Fit: Mathlib `GrpObj`, `DualNumber`; Tau Ceti weak completions, Čech cohomology, congruence subgroups.

## Not verifiable

- No new limitation in the changed line. The earlier reviews' limits on the two supplier packages and on the unopened OAI26lib ChartGAGA, ProjectiveComparison and TwistAcyclic files remain; those unchanged claims were not certified again here.

## Source issues

- none

## For the human reviewers

- none
