# Review of AutomorphicGaloisRepresentations (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review at the head the previous review read: the folder has not changed, and this round reads the pull request's title and description against it. Every sentence of the description that concerns this folder holds at this head, and its totals agree with the record file and with the change against `main`; accepted, with no finding. Two small corrections are carried from the previous review, neither blocking: the Layer 7 Dependencies paragraph separates two section ids from their roadmap's name, and one Dependencies paragraph of untouched text lists another roadmap's layers without a sign. One ownership question in untouched text stays with the human reviewers.

## C01 — The Layer 7 Dependencies paragraph still cites §AG2.0.4 and §AG2.0.15 without the supplier's name before them

The paragraph (line 3352) reads "AutomorphicGaloisRepresentationsPartII §AG2.P.4, compatibility predicates and preservation, §AG2.0.4, algebraic-character avatars, and §AG2.0.15, their tensor with compatible data". The descriptive phrases separate the two later ids from the roadmap's name, so a tool that reads the paragraph attaches only AG2.P.4 to that roadmap. No supplier edge is lost, since the *Needs:* line of §7.1 names the roadmap before each of the two ids, but the layer's Dependencies understate what the layer needs from that roadmap.

The form §7.1 uses would do here too: "AutomorphicGaloisRepresentationsPartII §AG2.P.4, compatibility predicates and preservation, AutomorphicGaloisRepresentationsPartII §AG2.0.4, algebraic-character avatars, and AutomorphicGaloisRepresentationsPartII §AG2.0.15, their tensor with compatible data". A layer's Dependencies enter the fingerprints of its sections, so the edit would need its entries in the record file.

## C02 — Untouched text: `README.md`, Layer 3 Dependencies (line 2004), lists other roadmaps' layers after a bare name

The paragraph reads "HilbertModularVarietiesAndShimuraCurves R18.2, R18.4–R18.5; GL2AutomorphicRepresentationsAndTransfer R16.3, R17.3–R17.5; …". Each id is a layer of the roadmap named, but with no `Layer` or `§` the ids after the first are not attached to the roadmap named. The line is the same on main; this pull request does not touch it, and the point is for a separate pull request.

The form that is read as meant: "HilbertModularVarietiesAndShimuraCurves Layers R18.2, R18.4 and R18.5; GL2AutomorphicRepresentationsAndTransfer Layers R16.3 and R17.3–R17.5; …".

## Previous findings

The previous review, of this same head `5ec944d`, had no finding (no R-numbered point). Its two small corrections:

- C01 (Layer 7 Dependencies) — not repaired: the folder is unchanged; written again as C01.
- C02 (Layer 3 Dependencies, untouched text) — not repaired, and not this pull request's to repair: written again as C02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.6 Check on `Π=Ad(π)⊗(ω_π|·|⁻¹)`, whose *Needs:* (changed by this pull request) cites GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | `α=1, β=−1, q=3` | `qα², qαβ, qβ²` = 3, −3, 3; det −27 = `q³(αβ)³` = 27·(−1). `Ad`: −1, 1, −1; det 1. Twist by `qαβ=−3`: (3, −3, 3) | both sides agree; determinant −27 ≠ 1 separates `Π` from `Ad(π)` | none |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7; untouched) | elaboration at the pins | exit 0; only warning `declaration uses sorry` at line 88 | unchanged | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.6 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | finite-coefficient periods, descent and geometric comparison | heading opened again on main |
| §0.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, main | the `l`-adic character of an algebraic Hecke character, Hodge–Tate numbers, weight | heading opened again on main |
| §0.6 | GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | yes, main | Gelbart–Jacquet adjoint lift | heading opened again on main |
| §4.7 | AutomorphicGaloisRepresentationsPartII §AG2.P.5 | yes, main | independent classical and Hilbert members | heading opened again on main |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, main | arbitrary-rank compatible data and operations | heading opened again on main |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.15 | yes, main | algebraic-character tensor of compatible data | heading opened again on main |

- Change since the previous review: 0 lines; no section, target or source added. The other citations of the previous review's table stand as there.
- Pull request text, the sentences on this folder, each against the folder's change from the merge base `b25317f` (32 lines: 15 insertions, 17 deletions; no heading and no Lean declaration added or removed; 8 layers before and after): "AutomorphicGaloisRepresentations (pages of Skinner §§2.3.1–2.3.2) … one correction each" — the Sources line of §0.6 now reads §2.3.1 pp. 247–249, §2.3.2 pp. 249–250; "contract for Mathlib and Tau Ceti and its `Suggested.lean` docstring name the pins without commit hashes" — both hashes are gone from the contract and the docstring; "In the other changed READMEs only citations change" — the remaining changed lines are nine citations of AutomorphicGaloisRepresentationsPartII narrowed from a layer to a section (§§AG2.P.2, AG2.P.4, AG2.P.5, AG2.0.4), one added (§AG2.0.15 in §7.1 and Layer 7's Dependencies), §0.6 added to §4.7's own needs, and three citations of §4.7 taken out of code font. The title describes the pull request as a whole; no layer of this folder is divided and the description lists none.
- Pull request text, totals: against `main` the pull request changes 91 `README.md` files and 15 `Suggested.lean` files and adds one record file, as stated. The record file has 48 entries for single sections, all strengthened, and 85 entries for roadmaps, all editorial, whose section counts sum to 2421; together 2469 sections in 86 distinct roadmaps, as stated. The description marks eleven changes **strengthened**, as it says. This folder's entry: 12 sections, editorial.
- Dependency check: `depcheck: 179 roadmaps, 1091 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. Automatic checks: all passed (one note of form on `import Mathlib`). `lake env lean` on `Suggested.lean`: exit 0, the only warning `declaration uses sorry`.
- `metadata.toml` has `core = true`.
- Source locators: none newly checked; no source line changed and none of the fifteen seeded targets lies in a changed passage.
- Filed text: none found.

Overlap check: read QuaternionicModularForms, PadicFamilies and ClassicalSerreModularity, as in the previous review; nothing changed, so nothing new is shared. In untouched text, §§0.2a–0.2f here and QuaternionicModularForms both state the analytic quaternionic forms, the compact `U_p` and classicality (last section). The other open pull requests that change this roadmap conflict with this one in other folders' files or merge cleanly; the ids two pull requests both add (AdicSpacesPartII §R0.23; ReductiveGroups §3A.8; SchemeAndStackFoundations §§0.32–0.34) are not cited by this README, and the description names each of those collisions.

Source independence: changed passages only: no passage changed since the previous review, so 0 passages compared with 0 sources. Largest share by count of mentions, as in the previous reviews: Carayol (91; Skinner 66). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the roadmap's targets are the Galois representations of modular and Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986 (existence, compatibility away from ℓ), Scholl 1990 (motives), Saito 1997/2009 and Kisin 2008 (compatibility at ℓ), Skinner 2009 (remaining cases). Rests on the README's summary and sources and on Skinner's text.

Scope: mainstream mathematics — number theory; headlines in Deligne–Serre (Ann. Sci. ÉNS 7, 1974) and Carayol (Ann. Sci. ÉNS 19, 1986), read from the Numdam title pages; Kisin (J. Amer. Math. Soc. 21, 2008), from the AMS file; Skinner (Documenta Math. 14, 2009), from its EMS Press address. No cited author is the pull request's author; `Suggested.lean` is stated on Tau Ceti's newforms.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the report of fingerprint changes could not be made for this head (it conflicts with the branch it merges into, so there is no merge to check), so the kind the pull request's record file under `goals/fingerprint-changes/` gives this folder's 12 sections was not checked.
- Kisin, Proposition 5.14 and Corollary 5.15 (§0.4, untouched Sources line): the author's file at the cited address is a DVI that could not be read; as in the previous reviews.
- The description's sentences about other folders were not checked here; each folder has its own review.

## Source issues

- none

## For the human reviewers

- Ownership, untouched text: README §§0.2a–0.2f and QuaternionicModularForms (on main) state the same analytic quaternionic forms, compact `U_p`, Fredholm series and classicality; that roadmap's consumer list names this roadmap's §0.3. This change touches neither.
