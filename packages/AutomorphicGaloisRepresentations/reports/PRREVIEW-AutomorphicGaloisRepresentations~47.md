# Review of AutomorphicGaloisRepresentations (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** An incremental re-review after a merge of `main`: the 57 lines the folder changed by since the previous review are all `main`'s (two generated files and three citation lines of the README), and the pull request's own change to the folder is the same 32 lines as before. Those lines still resolve against `main` as it is now, the Lean file elaborates, and the description's sentences on this folder and its totals hold at this head; accepted, with no finding. Two small corrections are carried from the previous review, neither blocking, and one ownership question in untouched text stays with the human reviewers.

## C01 — The Layer 7 Dependencies paragraph still cites §AG2.0.4 and §AG2.0.15 without the supplier's name before them

The paragraph (line 3352) reads "AutomorphicGaloisRepresentationsPartII §AG2.P.4, compatibility predicates and preservation, §AG2.0.4, algebraic-character avatars, and §AG2.0.15, their tensor with compatible data". The descriptive phrases separate the two later ids from the roadmap's name, so a tool that reads the paragraph attaches only AG2.P.4 to that roadmap. No supplier edge is lost, since the *Needs:* line of §7.1 names the roadmap before each of the two ids, but the layer's Dependencies understate what the layer needs from that roadmap.

The form §7.1 uses would do here too: "AutomorphicGaloisRepresentationsPartII §AG2.P.4, compatibility predicates and preservation, AutomorphicGaloisRepresentationsPartII §AG2.0.4, algebraic-character avatars, and AutomorphicGaloisRepresentationsPartII §AG2.0.15, their tensor with compatible data". A layer's Dependencies enter the fingerprints of its sections, so the edit would need its entries in the record file.

## C02 — Untouched text: `README.md`, Layer 3 Dependencies (line 2004), lists other roadmaps' layers after a bare name

The paragraph reads "HilbertModularVarietiesAndShimuraCurves R18.2, R18.4–R18.5; GL2AutomorphicRepresentationsAndTransfer R16.3, R17.3–R17.5; …". Each id is a layer of the roadmap named, but with no `Layer` or `§` the ids after the first are not attached to the roadmap named. The line is the same on main; this pull request does not touch it, and the point is for a separate pull request.

The form that is read as meant: "HilbertModularVarietiesAndShimuraCurves Layers R18.2, R18.4 and R18.5; GL2AutomorphicRepresentationsAndTransfer Layers R16.3 and R17.3–R17.5; …".

## Previous findings

The previous review, of `5ec944d`, had no finding (no R-numbered point). Its two small corrections:

- C01 (Layer 7 Dependencies) — not repaired: line 3352 is unchanged; written again as C01.
- C02 (Layer 3 Dependencies, untouched text) — not repaired, and not this pull request's to repair: written again as C02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.6 Check on `Π=Ad(π)⊗(ω_π|·|⁻¹)`, whose *Needs:* (the pull request's text) cites GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | `α=β=1, q=2` | `Ad`: 1, 1, 1; twist by `qαβ=2`: (2, 2, 2) = `qα², qαβ, qβ²`; det 8 = `q³(αβ)³` | both sides agree; det 8 ≠ 1 separates `Π` from `Ad(π)` | none |
| §3.14 pole argument, whose *Needs:* (`main`'s text since the previous review) cites AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1 and AL.3.6.3 | `a₁=a₂`, `θ₁=θ₂`; `a₁−a₂=1`, `θ₁≠θ₂` | first: `L(θ₁θ₂⁻¹, s)` at `1+a₁−a₂=1` is `ζ_F(1)`, a pole; second: `L(θ, 2)`, finite and nonzero | agrees with the contract paragraph: pole at equal exponents, nonvanishing for real `s>1` | none |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7; untouched) | targeted build and elaboration at the pins | build completed, 21104 jobs; elaboration exit 0; only warning `declaration uses sorry` at line 88 | unchanged | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.6 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | finite-coefficient periods, descent and geometric comparison | heading opened again on main |
| §0.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, main | the `l`-adic character of an algebraic Hecke character, Hodge–Tate numbers, weight | heading opened again on main |
| §0.6 | GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | yes, main | Gelbart–Jacquet adjoint lift | heading opened again on main |
| §4.7 | AutomorphicGaloisRepresentationsPartII §AG2.P.5 | yes, main | independent classical and Hilbert members | heading opened again on main |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, main | arbitrary-rank compatible data and operations | heading opened again on main |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.15 | yes, main | algebraic-character tensor of compatible data | heading opened again on main |
| §0.7 | ShimuraVarieties Layers 1, 2, 3, 4 and §§8.18, 8.19, 8.20, 8.21, 8.22, 8.23 | yes, main | complex tower through canonical models and descent; reflex-field descent, functoriality and general-data canonical tower and minimal compactification | `main`'s line, not the pull request's; resolved by heading |
| §0.7 | PELModuli M0, M1, M2, M3, M4 | yes, main | PEL data, relative families and levels, representability, complex uniformization, canonical models | `main`'s line; cited by layer, resolved by heading |
| §0.7 | HilbertModularVarietiesAndShimuraCurves §R18.1.7 | yes, main | the quaternionic PEL bridge instance (the auxiliary PEL comparison) | `main`'s line |
| §0.7 | EtaleCohomologyFoundations §§F.4.0, F.4.1, F.4.2, F.4.3, F.4.4, F.4.5, F.4.6, F.5, F.6, F.7, F.8 | yes, main | adic coefficient systems, finiteness and continuous actions; duality; purity and cycle classes; weak Lefschetz; perverse t-structures | `main`'s line; resolved by heading |
| §0.7 | LefschetzPencilsAndVanishingCycles LPV.0, LPV.1, LPV.2 | yes, main | nearby and vanishing cycles over a trait; inertia and the monodromy operator; Picard–Lefschetz formula | `main`'s line; cited by layer |
| §0.7 | DeligneWeightsAndPurity §§4.3, 7.15 | yes, main | the Weil theorem for smooth projective varieties; purity for proper smooth varieties over a finite field | `main`'s line |
| §0.7 | ArithmeticGaloisRepresentations §2.6 | yes, main | monodromy filtration and purity, with tensor monodromy of Jordan strings (opening text read) | `main`'s line |
| §3.14 | ArithmeticGaloisRepresentations §§1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9, 1.10 and Layer 5 | yes, main | continuous representations through coefficient twists; recognition by Frobenius polynomials | `main`'s line; ends of the range §§1.1–1.10 and the layer resolved by heading |
| §3.14 | GL2AutomorphicRepresentationsAndTransfer R17.4 | yes, main | cyclic, solvable and cubic base change | `main`'s line; cited by layer |
| §3.14 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.3 | yes, main | AL.3.6.1: continuation and the pole criterion for unitary cuspidal pairs; AL.3.6.3: no zeros of `L^S` on `Re(s)≥1`, poles simple (both statements read) | `main`'s line; covers the pole-order comparison of §3.14 |
| §3.14 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes, main | the `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character, at §AG2.0.4 of that layer | `main`'s line; names the layer and the section's title, not its id |

- Change since the previous review: 57 lines, none the pull request's. `PROGRESS.md` and `STATUS.md` are generated files brought in by the merge of `main`; the three changed README lines (§0.7's *Needs:* naming §3.10 first, §3.14's *Needs:* and the contract heading citing AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1 and AL.3.6.3) are `main`'s text at the merge base `47be388`. Both AL sections have headings on main. No section, target or source is added.
- The pull request's change to the folder against the merge base `47be388`: 32 lines (15 insertions, 17 deletions), line for line the change the previous review read; no heading and no Lean declaration added or removed; 8 layers before and after.
- Pull request text, the sentences on this folder: "AutomorphicGaloisRepresentations (pages of Skinner §§2.3.1–2.3.2) … one correction each" holds (§0.6's Sources line reads §2.3.1 pp. 247–249, §2.3.2 pp. 249–250); "contract for Mathlib and Tau Ceti and its `Suggested.lean` docstring name the pins without commit hashes" holds. The title describes the pull request as a whole; no layer of this folder is divided and the description lists none.
- Pull request text, totals: against `main` the pull request changes 91 `README.md` files and 15 `Suggested.lean` files and adds one record file. The record file has 48 entries for single sections, all strengthened, and 85 entries for roadmaps, all editorial, whose section counts sum to 2422; together 2470 sections in 86 roadmaps, as the description now states. Eleven changes are marked **strengthened** in the entries, as it says.
- Fingerprint changes: the repository's check of the record files against `origin/main` reports "2470 sections of 86 roadmaps change fingerprint: 2422 editorial, 48 strengthened, 0 unclassified; 0 problems with the record files". This folder's entry: 12 sections, editorial; the folder's change is citations narrowed from a layer to a section, one page correction and the pin hashes, which change no statement.
- Dependency check: `depcheck: 169 roadmaps, 1191 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`. The other automatic checks passed for this folder (one note of form on `import Mathlib`). `metadata.toml` has `core = true`.
- Source locators: none newly checked; no source line changed and none of the fifteen seeded targets lies in a changed passage.
- Filed text: none found.

Overlap check: read QuaternionicModularForms, PadicFamilies and ClassicalSerreModularity, as in the previous review; nothing of the pull request's changed, so nothing new is shared. In untouched text, §§0.2a–0.2f here and QuaternionicModularForms both state the analytic quaternionic forms, the compact `U_p` and classicality (last section). The other open pull requests that change this roadmap conflict with this one in other folders' files or merge cleanly; the ids two pull requests both add (AdicSpacesPartII §R0.23; ReductiveGroups §3A.8) are not cited by this README.

Source independence: changed passages only: the pull request's text did not change since the previous review and the lines `main` brought in are citations, so 0 passages compared with 0 sources. Largest share by count of mentions, as in the previous reviews: Carayol (91; Skinner 66). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the roadmap's targets are the Galois representations of modular and Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986 (existence, compatibility away from ℓ), Scholl 1990 (motives), Saito 1997/2009 and Kisin 2008 (compatibility at ℓ), Skinner 2009 (remaining cases). Rests on the README's summary and sources and on Skinner's text.

Scope: mainstream mathematics — number theory; headlines in Deligne–Serre (Ann. Sci. ÉNS 7, 1974) and Carayol (Ann. Sci. ÉNS 19, 1986), read from the Numdam title pages; Kisin (J. Amer. Math. Soc. 21, 2008), from the AMS file; Skinner (Documenta Math. 14, 2009), from its EMS Press address. No cited author is the pull request's author; `Suggested.lean` is stated on Tau Ceti's newforms.

## Filed text

Filed text: none found.

## Not verifiable

- The worker's own report of fingerprint changes could not be made for this head; the repository's check was run here instead and its result is under `## Verified sound`. The kinds of the other folders' entries were not read.
- Kisin, Proposition 5.14 and Corollary 5.15 (§0.4, untouched Sources line): the author's file at the cited address is a DVI that could not be read; as in the previous reviews.
- The description's sentences about other folders were not checked here; each folder has its own review.

Automatic checks set aside as false positives: the targeted build — it failed on object files of the pinned Tau Ceti that were missing from the shared build directory while it was being filled (modules such as `TauCeti.Algebra.GroupWithZero.Divisibility`, none of them this roadmap's); run again here, the build of the module completed (21104 jobs) with `declaration uses sorry` at line 88 as the only warning, and `Suggested.lean` is unchanged since the previous review.

## Source issues

- none

## For the human reviewers

- Ownership, untouched text: README §§0.2a–0.2f and QuaternionicModularForms (on main) state the same analytic quaternionic forms, compact `U_p`, Fredholm series and classicality; that roadmap's consumer list names this roadmap's §0.3. This change touches neither.
