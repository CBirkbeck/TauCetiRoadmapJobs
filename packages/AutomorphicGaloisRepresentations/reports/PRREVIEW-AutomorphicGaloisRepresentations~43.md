# Review of AutomorphicGaloisRepresentations (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed in the folder since `ff00df2`: three *Needs:* lines (§§0.6, 4.7 and 7.1) that now name the supplier before each section id and write three citations of §4.7 in plain form. Every cited section exists on main and states what is used; accepted, with no finding. Two small corrections, neither blocking: the Layer 7 Dependencies paragraph still has the form the three *Needs:* lines were just rid of, and one Dependencies paragraph of untouched text lists another roadmap's layers without a sign. One ownership question in untouched text stays with the human reviewers.

## C01 — The Layer 7 Dependencies paragraph still cites §AG2.0.4 and §AG2.0.15 without the supplier's name before them

The paragraph (line 3352) reads "AutomorphicGaloisRepresentationsPartII §AG2.P.4, compatibility predicates and preservation, §AG2.0.4, algebraic-character avatars, and §AG2.0.15, their tensor with compatible data". The descriptive phrases separate the two later ids from the roadmap's name, and the repository's citation reader, run on this README, returns only AG2.P.4 from that sentence; the same two ids on the *Needs:* line of §7.1 (lines 3188–3189), which this head rewrote with the name before each, are both read. No supplier edge is lost, since §7.1 carries them, but the layer's Dependencies understate what the layer needs from that roadmap.

The form this head uses in §7.1 would do here too: "AutomorphicGaloisRepresentationsPartII §AG2.P.4, compatibility predicates and preservation, AutomorphicGaloisRepresentationsPartII §AG2.0.4, algebraic-character avatars, and AutomorphicGaloisRepresentationsPartII §AG2.0.15, their tensor with compatible data". A layer's Dependencies enter the fingerprints of its sections, so the edit would need its entries in the record file.

## C02 — Untouched text: `README.md`, Layer 3 Dependencies (line 2004), lists other roadmaps' layers after a bare name

The paragraph reads "HilbertModularVarietiesAndShimuraCurves R18.2, R18.4–R18.5; GL2AutomorphicRepresentationsAndTransfer R16.3, R17.3–R17.5; …". Each id is a layer of the roadmap named, but with no `Layer` or `§` the tools that read these paragraphs cannot attach the ids after the first to the roadmap named. The line is the same on main; this pull request does not touch it, and the point is for a separate pull request.

The form that is read as meant: "HilbertModularVarietiesAndShimuraCurves Layers R18.2, R18.4 and R18.5; GL2AutomorphicRepresentationsAndTransfer Layers R16.3 and R17.3–R17.5; …".

## Previous findings

The previous review, of `ff00df2`, had no finding (no R-numbered point). Its two small corrections:

- C01 (description silent on the removed commit hashes) — repaired: the description now says "AutomorphicGaloisRepresentations' contract for Mathlib and Tau Ceti and its `Suggested.lean` docstring name the pins without commit hashes".
- C02 (Layer 3 Dependencies, untouched text) — not repaired, and not this pull request's to repair: written again as C02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.6 Check on `Π` against GL2AutomorphicRepresentationsAndTransfer §R17.4.13, which the changed *Needs:* of §§0.6 and 4.7 cite | `α=2, β=3, q=5` | `Π`: `qα², qαβ, qβ²` = 20, 30, 45; det 27000 = `5³·6³`. `Ad`: `α/β, 1, β/α` = 2/3, 1, 3/2; det 1. `Π = Ad ⊗ (qαβ)`: 30·(2/3, 1, 3/2) = (20, 30, 45) | the two sections agree; the twist is by `ω_π`·`q`, not trivial | none |
| §7.1 tensor with an algebraic character, citing AutomorphicGaloisRepresentationsPartII §§AG2.0.4 and AG2.0.15 | rank-two good polynomial `X²+24X+2¹¹` at 2 (the supplier's Example), character with Frobenius value `c=2` | roots `r₁+r₂=−24`, `r₁r₂=2¹¹`; tensor roots `2r₁, 2r₂`: sum −48, product `2¹³`; polynomial `X²+48X+2¹³`, still monic with nonzero constant term | the carrier's good-place condition is preserved, as §AG2.0.15 states | none |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7; untouched) | elaboration at the pins | exit 0; only warning `declaration uses sorry` at line 88 | unchanged | none |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.6 | PELModuli §§M1.7, M1.13, M2.8, M2.9, M4.3 and M5.5 | yes, main | moduli problem, Hecke action, representability and smoothness, universal family, canonical generic fibres, unitary data with signatures | untouched citation |
| §0.6 | EndoscopicTransferAndUnitaryTraceComparison §§13.1–13.4 | yes, main | weak unitary base change through pure cohomological transfer | untouched citation |
| §0.6 | EtaleCohomologyFoundations §§F.4.0–F.4.6, F.5, F.6, F.7 | yes, main | adic realization, duality, purity and cycle classes, weak Lefschetz | untouched citation |
| §0.6 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | finite-coefficient periods, descent and geometric comparison | unchanged |
| §0.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, main | the `l`-adic character of an algebraic Hecke character, its Hodge–Tate numbers and weight | name now repeated before the id |
| §0.6 | GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | yes, main | Gelbart–Jacquet adjoint lift, `Ad(π)=Sym²π⊗ω_π⁻¹`, twist invariance | unchanged |
| §4.7 | IntegralHeckeAndGaloisDeterminants Layer 1 | yes, main | Cayley–Hamilton algebras and reconstruction | untouched citation |
| §4.7 | AutomorphicGaloisRepresentationsPartII §AG2.P.5 | yes, main | independent classical and Hilbert members | unchanged |
| §4.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3, R07.3.0–R07.3.3 and R07.4.13 | yes, main | finite-coefficient period functors, Sen operators, character criterion; filtered `(φ, N)`-modules and the semistable equivalence; finite `E`-height | rewritten from code font; all three runs read |
| §4.7 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | as for §0.6 | rewritten from code font; title now in parentheses |
| §4.7 | GL2AutomorphicRepresentationsAndTransfer R17.3, R17.4 | yes, main (Layers R17.3, R17.4) | global Jacquet–Langlands; cyclic, solvable and cubic base change | untouched, in code font |
| §4.7 | GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | yes, main | adjoint lift; the character conversion is now cited as this roadmap's §0.6 at the head of the line | rewritten from code font |
| §7.1 | SmallRamificationAndAbelianVarietyBaseCases §§5.0d–5.1 | yes, main | the shared raw compatible-system carrier over any number field and rank; `GL₂`-type transports | untouched citation |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, main | arbitrary-rank compatible data and operations | unchanged |
| §7.1 | ArithmeticGaloisRepresentations §§1.1, 1.2, 1.5, 1.7 and 1.12; Layer 2 | yes, main | continuous representations, operations, descent, semisimplification, restriction; Weil–Deligne layer | untouched citation |
| §7.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3 | yes, main | labelled period functors | untouched citation |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, main | as for §0.6 | unchanged |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.15 | yes, main | `Weak` and `Strict` preserved under tensor with the rank-one system of an algebraic Hecke character | name now repeated before the id |

- Change since `ff00df2`: 6 lines, all in `README.md`, on the *Needs:* lines of §§0.6, 4.7 and 7.1. No heading, statement, source line or Lean declaration changed; 8 layers before and after.
- §4.7 now lists §0.6 among its own needs at the head of the line; the line already linked §0.6 at its end, and §0.6's *Needs:* names no section of Layer 4, so no cycle arises.
- Citation reader run on the README at this head: 517 cross-roadmap citations read; on the three changed lines every supplier id is read (AG2.0.4 at §0.6; R07.P7.1–P7.3, R07.3.0–3.3, R07.4.13, AG2.P.2 and R17.4.13 at §4.7; AG2.0.4 and AG2.0.15 at §7.1).
- Cross-roadmap citations resolved: 18 rows above, each opened on main at the cited heading.
- Pull request text: the entry for this roadmap (pages of Skinner §§2.3.1–2.3.2) and the sentence on the pins hold at this head; the 6 changed lines are citation edits, which the description's paragraph on citations covers.
- Source locators: none newly checked; no source line changed since `ff00df2` and none of the fifteen seeded targets lies in a changed passage.
- Dependency check: `depcheck: 152 roadmaps, 808 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. Automatic checks: all passed (one note of form on `import Mathlib`). `lake env lean` on `Suggested.lean`: exit 0, the only warning `declaration uses sorry`.
- Filed text: none found.

Overlap check: read QuaternionicModularForms, PadicFamilies and ClassicalSerreModularity, as in the previous review; the change adds no object, so nothing new is shared. In untouched text, §§0.2a–0.2f here and QuaternionicModularForms both state the analytic quaternionic forms, the compact `U_p` and classicality (last section). The other open pull requests that change this roadmap conflict with this one in other folders' files or merge cleanly; the ids two pull requests both add (AdicSpacesPartII §R0.23; ReductiveGroups §3A.8; SchemeAndStackFoundations §§0.32–0.34) are not cited by this README.

Source independence: changed passages only: the 6 changed lines are *Needs:* citations with no source locator, so 0 passages compared with 0 sources. Largest share by count of mentions, as in the previous reviews: Carayol (91; Skinner 66). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the roadmap's targets are the Galois representations of modular and Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986 (existence, compatibility away from ℓ), Scholl 1990 (motives), Saito 1997/2009 and Kisin 2008 (compatibility at ℓ), Skinner 2009 (remaining cases). Rests on the README's summary and sources and on Skinner's text.

Scope: mainstream mathematics — number theory; headlines in Deligne–Serre (Ann. Sci. ÉNS 7, 1974) and Carayol (Ann. Sci. ÉNS 19, 1986), read from the Numdam title pages; Kisin (J. Amer. Math. Soc. 21, 2008), from the AMS file; Skinner (Documenta Math. 14, 2009), from its EMS Press address. No cited author is the pull request's author; `Suggested.lean` is stated on Tau Ceti's newforms.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the report of fingerprint changes could not be made for this head, so the kinds the pull request's record file under `goals/fingerprint-changes/` gives were not checked.
- Kisin, Proposition 5.14 and Corollary 5.15 (§0.4, untouched Sources line): the author's file at the cited address is a DVI the sources service does not read; as in the previous reviews.
- The description's tree-wide counts of altered fingerprints (2468 sections in 86 roadmaps, 2420 editorial and 48 strengthened) were not recomputed; they state nothing particular to this folder.

## Source issues

- none

## For the human reviewers

- Ownership, untouched text: README §§0.2a–0.2f and QuaternionicModularForms (on main) state the same analytic quaternionic forms, compact `U_p`, Fredholm series and classicality; that roadmap's consumer list names this roadmap's §0.3. This change touches neither.
