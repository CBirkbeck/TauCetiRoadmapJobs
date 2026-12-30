# Review of VirtualFundamentalClass (pull request #10408 at 41f642b)
**Verdict:** accepted

**Summary.** Accepted: the previous attribution correction is repaired, and the two-line change introduces no mathematical defect. There are no findings, small corrections or format notes. The implementation claim in the pull-request description remains unverified; no scope or licence question requires a human decision.

## Previous findings

- The previous report had no findings.
- C01 — repaired: `TauCetiRoadmap/VirtualFundamentalClass/README.md`, §4.1, line 662 now says “Equivalently, the criterion can use the”, removing the claim that the pinned library states it.

## Verified sound

The change alters no mathematical statement. The first row tests the criterion cited by the revised sentence; the second verifies the retained source issue.

| Statement | Instances tried | Left value | Right/comparison value | Result; change |
|---|---|---|---|---|
| §4.1 equivalent square formulation | Over a field, `E=C=𝔸¹` with translation, `F=0`, `D=Spec k` | Vertex pullback is `𝔸¹`; full pullback is `𝔸²` | Vertex comparison is identity; full comparison `(e,c)↦(c,c+e)` has inverse `(x,y)↦(y−x,x)` | Both squares cartesian; action map is fppf; quotient is `Spec k` |
| §4.1 warning about point-surjectivity; Proposition 1.7 | `R=k[t,u]/(u²,tu)`, `C=Spec(R/(u))`, `D=Spec R`, `E=F=0` | Vertex fibre has ring `(R/(u))⊗_R k=k`; prime spectra agree since `u²=0` | Kernel `(u)≠0`; `u` survives in `R/(t)=k[u]/(u²)` and cannot vanish on an fppf cover of `Spec R` | Cartesian vertex square and homeomorphism; no sheaf epimorphism or quotient equivalence |

Rows for untouched statements stand as in the previous review, of `2f36feb`.

- Sources: three locators reread in BehrendFantechi1997: E-cones p. 9, quotient p. 12, Proposition 1.7 p. 13; none of the seeded targets changed.
- Dependencies: §4.1 still needs §§0.1 and 1.4, both opened; uses in §§4.2–4.4 are unaffected. No changed section cites another roadmap, so no supplier-citation table is required.
- Pinned declarations: none newly needed or opened; `Suggested.lean` is unchanged and has zero declarations, so there are no signature or one-tactic probes.
- Automatic checks: all supplied checks passed, including the targeted build and supplier-gap check; none set aside. Fresh dependency output: `depcheck: 165 roadmaps, 1144 edges, 0 problem(s)`.
- Fresh section output: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`. Fresh Lean elaboration exited successfully without diagnostics; the targeted build also passed, with only the Mathlib module-system import warning.
- Record: no section, target, source, supplier or Lean declaration added or removed; no outside change except the own fingerprint record. Its one §4.1 transition is read as `strengthened`; the changed fppf hypothesis against main warrants that classification. `core = true` is present.
- Pull-request text: the title and description still describe the §4.1 revision and the two square formulations; no material change is omitted. The linked implementation claim remains unverified.
- Filed text: none found.

Overlap check: reread the scopes of VirtualFundamentalClassPartII, EquivariantIntersectionTheory and SchemeAndStackFoundations; shared quotient-stack foundations belong to SchemeAndStackFoundations, and the cone criterion to VirtualFundamentalClass. This attribution-only edit changes no ownership; the previous overlap conclusions stand.

Source independence: changed passages only; one passage compared with one source, BehrendFantechi1997, at the three locators above; no copied expression or reused material found. BehrendFantechi1997 retains the largest locator share, unchanged from the previous review. No layer was added, removed or reordered, so the contents comparison was not repeated.

Research link: the end goals are the main results of Behrend–Fantechi (1997), built on Vistoli's (1989) rational Chow theory of Deligne–Mumford stacks and Kresch's (1999) cycle groups; they are the input of algebraic Gromov–Witten theory. Rests on the README's Summary and references and on BehrendFantechi1997.

Scope: mainstream mathematics — Behrend–Fantechi, Invent. Math. 128 (1997); Vistoli, Invent. Math. 97 (1989); Kresch, Invent. Math. 138 (1999); venues as the README's DOIs and the pinned library's references give them, publisher pages not opened. The change adds no target and no source: a correction.

## Not verifiable

- The implementation claimed in the description's link to Tau Ceti pull request 23277: the linked page could not be opened. The README no longer attributes the criterion to the pinned library.

## Source issues

- **Error** in BehrendFantechi1997 at Proposition 1.7, p. 13: the source says a cartesian vertex square and surjective action map suffice for a quotient equivalence; it should require fppf-sheaf epimorphy, since the zero-bundle map `Spec k[t] → Spec k[t,u]/(u²,tu)` is surjective and not an isomorphism; affects a stated result.

## For the human reviewers

- none
