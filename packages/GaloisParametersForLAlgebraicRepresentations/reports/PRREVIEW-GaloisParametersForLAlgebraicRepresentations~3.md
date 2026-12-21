# Review of GaloisParametersForLAlgebraicRepresentations (pull request #7670 at 89a29d6)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the last review, and the pull request's title and description, read sentence by sentence against this head, say nothing the head contradicts and leave no change unstated. One small correction is carried over from the previous review, since the head did not move (the module docstring says the pin lacks Harish-Chandra modules, which it has); there is no format note, and nothing is left for a human to decide.

## C01 — The module docstring says the pin lacks Harish-Chandra modules, and it has them

In `Suggested.lean`, the bullet for §7.3 (line 31) reads "The pin lacks the Harish-Chandra modules and real parabolic induction of the packet relation". The pinned Tau Ceti declares `TauCeti.GKModule` and `TauCeti.GKModule.IsHarishChandraModule` (admissible and finitely generated over `𝔤`) in `TauCeti/RepresentationTheory/GKModule/Basic.lean`. An implementer who reads the docstring as the list of carriers to build would start with one that exists.

The headline of 7.3 stays not statable: the pin has no real parabolic induction and no L-parameter of a reductive group with its L-group. The smallest change is to drop "the Harish-Chandra modules and" from that bullet, or to say that the pin has `TauCeti.GKModule.IsHarishChandraModule` and lacks the rest.

## Previous findings

- none: the previous review, of this same head, had no finding. Its one small correction is not repaired (the head is unchanged) and is C01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.2 sign convention, as the description states it (geometric Frobenius, cyclotomic weight −1) | adelic norm on `GL₁` against the p-adic cyclotomic character | finite `v ∤ p`: `t = π_v(ϖ) = q⁻¹`; `χ_cyc(Frob_geom) = q⁻¹`. At p: `(C_k(1+m))^Γ ≠ 0` only for `m = −1`; `λ = 1`, `λ(t⁻¹) = t⁻¹ = t^m` gives `m = −1` | both sides agree; `μ_j = −λ_σ` | none |
| 4.2 with dictionary §3.4, as the description states it (the real parameter fixes the class of complex conjugation) | split `GL₁`: `1`, `sgn`, `|·|` | `1`: `A = 1`, `J = 1`, `α = 1`. `sgn`: `A = 1`, `J = −1`, `α = −1`. `|·|`: `A(x,y) = xy`, `J = 1`, `α = A(i,i) = −1`; cyclotomic `c ↦ −1` | agrees with 7.3's Check `1, −1, −1` and with the 5.2 row | none |

The rows of the previous review for every other statement stand as in that review, of `89a29d6`.

- Title and description against this head, 14 sentences checked: the new roadmap and its three local conditions (§§3.2, 5.2, 4.2), §6.1 and Layer 7; §3.4 added to LanglandsParametersAndPacketsDictionary (present at this head, 37 lines added and one Dependencies line extended); the Shin and Buzzard–Gee locators are those the README gives; `Suggested.lean` names §6.1 and §§7.1–7.4 as not statable and imports the crossed-cocycle and period-comparison modules; the additions after the first review (the Lean file, the closed immersion in 5.1, `GLₙ` in 7.3, matrix coefficients in 7.4) are in the files; the fingerprint record classifies five sections of the dictionary as editorial; pull request #7668 is closed. No sentence contradicted, no change of the pull request left unstated. The description has no generated summary block.
- No section of the folder changed, so no supplier citation was to be resolved again; the table of the previous review stands.
- Library declarations opened at the pin: 1 (`TauCeti.GKModule.IsHarishChandraModule` in `TauCeti/RepresentationTheory/GKModule/Basic.lean`, for C01).
- Automatic checks at this head: all passed. Dependency check: `depcheck: 68 roadmaps, 254 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Citation-sign check: `signs: 0 problem(s)`. Elaboration of `Suggested.lean`: no message (no declaration, no `sorry`).
- No file changed outside the two roadmap folders and the fingerprint record; `metadata.toml` has `core = true`. No unit of this folder changes a fingerprint.
- Headlines: 6.1 and 7.1–7.4, none statable at the pins, each named in the module docstring; no stand-in, no padding (the file declares nothing).
- Overlap check: read AutomorphicFormsOnReductiveGroups, LanglandsParametersAndPacketsDictionary, AutomorphicGaloisRepresentationsPartII; nothing shared (as in the previous review; nothing changed). No open pull request changes this roadmap or drops an id it cites.
- Filed text: none found.

Source independence: changed passages only; no passage changed since the previous review, so none was compared; largest share BG, 14 of 20 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The three conditions are those of Buzzard–Gee, Conjecture 3.2.1 (2014); Shin (2024) restates it as Conjecture 3.1.2 and proves cases for classical groups; the real packets are those of Adams–Vogan (arXiv 2015). Rests on the README's sources, each read.

Scope: mainstream mathematics — number theory; headline notions from Buzzard–Gee, LMS Lecture Note Ser. 414, Cambridge Univ. Press 2014, pp. 135–187 (venue read in Shin's bibliography; arXiv v3 read). The pull request's author is a coauthor of it; the statements rest on that refereed text. Shin's paper uses the conjecture.

## Filed text

Filed text: none found.

## Not verifiable

- The printed (Cambridge) text of Buzzard–Gee and the journal text of Adams–Vogan were not read; locators were checked in arXiv v3 of each in the earlier reviews, which is what the README links.

## Source issues

- none

## For the human reviewers

- none
