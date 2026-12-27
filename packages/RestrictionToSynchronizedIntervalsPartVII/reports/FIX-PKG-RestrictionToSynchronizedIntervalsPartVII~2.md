# FIX-PKG-RestrictionToSynchronizedIntervalsPartVII~2

Repair of the four findings of REV-PKG-RestrictionToSynchronizedIntervalsPartVII (round 2). The review names them F01–F04 in its list and R01–R04 in its tables; they are the same four. The review lists no small corrections and no format notes. Files changed: `packages/RestrictionToSynchronizedIntervalsPartVII/README.md` and this report. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged.

## F01 (P1) — not actionable in this package: the seven suppliers are accepted board designs that come before this roadmap in the merge order; their texts reach the content repository through their own packages, and restating them here would plan again what those roadmaps plan

The seven roadmaps are HyperfiniteLengthCategories, its Parts II, III and VI, VerticalFluxReduction, RestrictionToSynchronizedIntervalsPartIII and RestrictionToSynchronizedIntervalsPartV. They are not missing. Each is an accepted design on the board under `packages/<Name>/design/README.md`: REV-DESIGN accepted for each of the first six, and Part V has its package on the board's PKG branch. Each is also earlier in `merge-order/ORDER.txt`, at lines 529, 527, 530, 533, 627, 650 and 651, against 652 for this roadmap. None has a content pull request yet, so the reviewer's tools could not open them.

The review offers two repairs, and neither can be made here:
- Making those texts available means merging other roadmaps' packages. That is a merge-order decision outside this folder.
- Stating "the required missing units here" would plan again, in this roadmap, sections that roadmaps earlier in the order already plan. The principles forbid that ("What another roadmap plans is imported by name and section, never planned again").

This is not a supplier gap: every statement used is stated in its supplier. A script checked every signed citation of the seven names in the README against the section headings of those texts: HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.9, 3.10, 3.12–3.14, 4.15–4.17; HyperfiniteLengthCategoriesPartVI §4.14; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 4.12, 4.13, 5.14; HyperfiniteLengthCategories §§2.5, 4.9, 4.11; VerticalFluxReduction §2.3; RestrictionToSynchronizedIntervalsPartIII §1.2; RestrictionToSynchronizedIntervalsPartV §§1.1–1.5, 2.6–2.10. Every id exists. I read the clauses behind the review's examples:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1(a) | HyperfiniteLengthCategoriesPartVI §4.14 | yes (accepted design) | yes | a sector is a pair lo ≤ hi; obj(s) = hi/lo; (a) gives dim obj(s) = dim hi − dim lo |
| 1.1(a) | RestrictionToSynchronizedIntervalsPartV §1.3(d) | yes (package branch) | yes | stitches, Anchor, and the sector projection up(down T) = (T ⊓ hi) ⊔ lo in its route |
| 3.18(a) | RestrictionToSynchronizedIntervalsPartV §1.1(c) | yes | yes | r presents U/L: x ~ 0 iff x ∈ L, matched x lie in U, and dim r(D) through the leak form |
| 3.18(a) | HyperfiniteLengthCategoriesPartIII §3.12(c) | yes (accepted design) | yes | rank–nullity on every subobject: dim(U ⊓ ker f) + dim f(U) = dim U |

The Conventions bullet "The family's suppliers" already says how these seven are cited (named on the needs lines, signed per section in each layer's Dependencies). Earlier repairs in this family answered the same finding the same way. If it is raised again, a human decides.

## F02 (P2) — applied

Right. RestrictionSpacesOfStations §2.8(a) asks for rolls ρ_t for every t ∈ R_G, with ρ_u ρ_t = ρ_(t+u) and every zone stable. In the two models a roll at time 1/2 would be multiplication by an integer a, with a² ≡ 2 mod 4 on ℤ/4, or a² ≡ p mod p⁴ on ℤ/p⁴. Neither congruence has a solution. Changes:
- 0.28 saturation Check: "free of bar 2 … meets the other hypotheses" → integer-time model (t ∈ ℕ), dim ρ_t = (2 − t)⁺·mass, with the reason it is no rolling action, and "illustrates; not an instance of (a)".
- 2.8 mount Check: "both are wraps" → "meet the conditions of a wrap read at integer times", with the a² ≡ p mod p⁴ argument and "not an instance".
- Examples of Layer 0 and Layer 2 now say "at integer times".

The model is named after the supplier's own "classical model at integer times" (RestrictionSpacesOfStations §2.8, its Checks). The arithmetic is unchanged. No other Check of the README uses a ℤ/pⁿ roll model; I grepped for `ℤ/`, `p^τ`, `2^t` and "multiplication by".

## F03 (P2) — applied

Right. OAI26TSF Theorem 16.13 (p. 443, OAI26TSF line 22096) opens "Suppose that the primes p in the menu are uniformly moderate". OAI26BSD Theorem 3.40 (p. 56, OAI26BSD lines 2746–2747) assumes the module hypotheses and that the listed primes are uniformly moderate. In "What the manuscripts state", item 1, "derive from the module hypotheses the one-sided hypotheses" → "derive from the module hypotheses, when the primes of the menu are uniformly moderate, the one-sided hypotheses". No other comparison item states a theorem of either manuscript with fewer hypotheses than it has. The filed comparison paragraph had the same omission (row below).

## F04 (P2) — applied

Right. RestrictionSpacesOfStationsPartIII (PR head cd41dea) states these facts with the same hypotheses:
- §2.10, its Check "The zero cut": for plain plates, restrict(⊥, x) = ⊥, mass(⊥) = 0 and Sync(z, ⊥).
- §2.9, its Check "Clients exist": for station parameters, the quote with band (1, 2), thickness 1 and c.x = c.y = floorWide is a client.

Changes:
- 0.28(b): the zero-cut sentence now cites RestrictionSpacesOfStationsPartIII §2.10, its Check on the zero cut. The route of (b) keeps only the legality of the spread. RestrictionSpacesOfStations §5.19 leaves the 0.28 needs line, since nothing else in 0.28 uses it. The Status notes the citation.
- 4.21(a): the statement stays in place, as filed, and now cites RestrictionSpacesOfStationsPartIII §2.9, its Check that clients exist. The route is "Cited." and the Status is "(a) cited".
- Same pattern: the route of 3.18(c) used the zero cut through 0.28(b). It now cites RestrictionSpacesOfStationsPartIII §2.10 directly, and §2.10 joins the 3.18 needs line.
- New status word *Cited* in the Conventions; one clause in Scope and one in the RestrictionSpacesOfStationsPartIII supplier contract.

## Checks

- `lake env lean packages/RestrictionToSynchronizedIntervalsPartVII/Suggested.lean`, run from the content checkout: exit 0, no output. The file is unchanged and declares nothing, so there is no `#check` comparison to make: there are no declarations and no binders to compare with the README.
- Dependency check:

```
depcheck: 169 roadmaps, 962 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

- Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- Full gate, on a `git clone --shared` scratch clone of content at 41ded93 with the three package files committed, run with `--supplier-gaps add`: every count 0 (`section-needs=0 section-check=0 depcheck=0 gaps=0 tex=0 …`), result `OK`. The content checkout was clean afterwards (`git status --short`: 0 lines). The clone has been deleted.
- No gate failures were listed for this round.

## Adversarial pass (changed statements and Checks)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.28 saturation Check | (ℤ/4)², ρ_t = 2^t for t ∈ ℕ, f = second projection, U = ℤ/4 × 0, V = 0 × ℤ/4, c = β = 2 | dim ρ_t(U) = (2 − t)⁺ (lengths 2, 1, 0); f(U) = 0; Im_2(Y) = 4Y = 0 ≤ range f; V ⊓ range f = V, length 2 ≠ 0 | conclusion fails at c = β in the integer-time model | restated as integer-time |
| 0.28 Check: no half-time roll | a ∈ ℤ/4 with a² ≡ 2 | squares mod 4: 0² = 0, 1² = 1, 2² = 0, 3² = 1 | no ρ_(1/2) | reason added |
| 0.28 Check at c = 1 < β | same data, c = 1 | Im_1(Y) = (2ℤ/4)², not ≤ range f = 0 × ℤ/4 | hypothesis fails, so no clash with (a) | none |
| 2.8 mount Check | X = ℤ/p⁴, B = 2, S = pX, T = X, τ ∈ ℕ | Im_2(X) = p²X ≤ S, T; ker π = p³X = Im_2(S); ker π′ = p²X = Im_2(T); dim Z − dim range g = 2 − 1 = 1 = 4 − 3 | formula holds at integer times | restated as integer-time |
| 2.8 Check: no half-time roll | a² ≡ p mod p⁴; p = 2: squares mod 16 are 0, 1, 4, 9 | p ∣ a² ⇒ p ∣ a ⇒ p² ∣ a² ⇒ p² ∣ p, false | no ρ_(1/2) for every p | reason added |
| 0.28(b) zero cut, cited | plain plates, den = ⊥ | restrict(⊥, x) = (⊥ ⊓ v(x)) ⊔ ⊥ = ⊥; mass(⊥) = dim ⊥ = 0; Sync (3): 0 = 0·res x; (2), (4)–(6): images of ⊥ are ⊥; (1): height 0 | the supplier Check has the same hypotheses (plain plates) and conclusion | cited |
| 4.21(a) client, cited | band (1, 2), t = 1, c.x = c.y = floorWide | μ = log 2 ≈ 0.6931 ≥ 1/2 ≥ 1/quoteMesh; floorWide < ledge; b = 2, 1/a = 1, t = 1 ≤ slotCap | the supplier Check has the same quote and hypotheses (station parameters) | cited |
| 3.18(c) amounts | ⊥ ≤ L ≤ U ≤ top | mass(⊥) = 0: (mass L − 0) + (mass U − mass L) + (unit − mass U) = unit | unchanged | citation re-pointed |
| Manuscript item 1 | TSF Thm 16.13, BSD Thm 3.40 | hypotheses: module hypotheses plus uniformly moderate menu primes, in both | README now has both | F03 |

## Maintainer notes

- No name or id that other roadmaps cite has changed. 0.28(b) still defines the spread, and 4.21(a) keeps its place and wording.
- 0.28(b) and 4.21(a) now rest on Checks of RestrictionSpacesOfStationsPartIII §§2.10 and 2.9. If that roadmap drops those Checks, the citations must follow the facts.
- F01 waits on the packages of the seven suppliers reaching the content repository. Once one has a content pull request, its ids can go back onto the needs lines of this README.

## Filed text

| Filed section | Here | Result |
| --- | --- | --- |
| §8 | 2.8 | same: statement unchanged; only a package Check changed (F02) |
| §18 | 3.18 | same: statement unchanged; the route of (c) now cites the zero cut from RestrictionSpacesOfStationsPartIII §2.10 instead of 0.28(b) |
| §21 | 4.21 | (a) cited: RestrictionSpacesOfStationsPartIII §2.9, its Check that clients exist. Same quote, same hypothesis (station parameters), no difference in content. (b)–(e) same |
| The manuscripts paragraph, first comparison | What the manuscripts state, item 1 | corrected: F03. Filed: "the module hypotheses give the one-sided hypotheses on the interval between a natural pair of cuts". Now: "derive from the module hypotheses, when the primes of the menu are uniformly moderate, the one-sided hypotheses …" |

## Beyond the filed text

- The integer-time remarks in the Checks of 0.28 and 2.8 and in the two Examples paragraphs.
- The status word *Cited* in the Conventions.
- The added clause in Scope and ownership and in the RestrictionSpacesOfStationsPartIII supplier contract.

## Doubts about the filed text

None new.
