# Review of SchemeAndStackFoundations (pull request #4629 at ff00df2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 104 changed lines since `b25317f`. It checks the supplier addition of §§0.32–0.34, the added Downstream-consumers sentence and the AGLR reference line: every statement, route and Check was recomputed, the source locators read (Stacks 07QR, 0EUL, 0EUS; AGLR §2.2), the library names opened at the pins and the consumer's citations resolved. The previous review had no finding to repair, and none is raised here: accepted, with one small correction (the source cited for the ascent step of §0.34 (v) covers less than the statement, which a second source carries in full) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The locator given for §0.34 (v) supports ascent of weak normality only for rings with finite normalization; the statement for all Noetherian rings is true, by another source

In the route of §0.34 (v), lines 2737–2738, "weak normality ascends along regular maps and descends along faithfully flat regular ones (AGLR, proof of Proposition 2.15)" is the only support for (v), which is stated for every regular map of Noetherian rings. An implementer who opens that proof finds the step taken from Manaresi (1980), Proposition III.3, and applied to excellent rings only; Manaresi's ascent is proved for rings whose normalization is finite, as Kollár records (*Variants of normality for Noetherian schemes*, arXiv:1506.08738v2, remarks after Theorem 37). So the cited text does not reach a Noetherian ring that is not N-1.

The statement itself stands: Kollár's Proposition 38 gives ascent of weak normality along flat regular morphisms of arbitrary Noetherian schemes, and his Proposition 11 gives descent along faithfully flat morphisms. The smallest change is to cite those two propositions for the step (with a reference line for the paper); the alternative is to add to (v) that `A` has finite normalization, which the one use made of (v), excellent rings and their completions, satisfies.

## N01 — §0.32 points to §0.12 for the strict henselization

Lines 2663–2664 say "the strict henselization of §0.12"; the Conventions name `TauCeti.StrictHenselization.algebra` with §0.10, where the carrier is introduced, and §0.12 only compares it with the étale local ring. "§0.10" would match the Conventions.

## N02 — Other open pull requests add different sections under the ids 0.32–0.34

#7685, #7690, #7710 and #8268 each add a §0.32 (some also §§0.33–0.34) with other content: the second to merge renumbers its addition and its citations. The description already says so.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §0.32: `R^sh` of a Noetherian local G-ring is a G-ring (Stacks 07QR) | `R = k`; `R = ℤ_p` | `k`: `R^sh = k^sep`, a field. `ℤ_p`: `R^sh` = integers of `ℚ_p^ur`, completion `W(𝔽̄_p)`; generic fibre a char-0 field extension, closed fibre `𝔽̄_p` | holds; source states both `R^h` and `R^sh` (`stacks` More on Algebra, Lemma 51.8) | none |
| §0.33 first claim | open immersion `𝔸¹∖0 → 𝔸¹`; line with doubled origin; fibre with a non-closed point | 0 or 1 preimage: universally injective. Doubled origin: 2 preimages, hypothesis fails. A fibre of finite type over `k` with a non-closed point has ≥ 2 points, so the hypothesis forces fibres `∅` or `Spec k` | holds | none |
| §0.33 route | `Z = Δ(Y)` locally closed in Jacobson `Y ×_X Y` | `cl Z ∖ Z` closed since `Z` is open in `cl Z`; nonempty open or closed set meets closed points; closed point = pair of `k`-points over one `k`-point, equal by hypothesis | valid | none |
| §0.33 second claim, Checks | `k[t^p] ⊂ k[t]`; node, char ≠ 2 and char 2; `ℂ/ℝ` | Frobenius: 1 point per fibre, not iso. Node `y² = x²(x+1)`: `u = y/x`, `u² = x+1`; char ≠ 2: `u = ±1`, 2 points; char 2: `u = 1` only, so "char ≠ 2" is needed. `ℂ ⊗_ℝ ℂ = ℂ × ℂ` | hold | none |
| §0.34 definitions against Stacks 0EUL and AGLR Definition 2.12 | `𝔽_p`; `𝔽_p[t]`; `k[t², t³]`; `ℤ/4` | `𝔽_p`: Frobenius bijective, awn. `𝔽_p[t]`: `(a, b) = (t, 0)`, `ℓ = p`, no `c`. Cusp: `c = t ∉ A`. `ℤ/4`: `(0, 0)` has `c = 0, 2` | same objects as the sources; weak-normality clause is AGLR's with `x = b/a` | none |
| §0.34 (i) | Stacks 0EUS (1), (2) and functoriality | initial object among universal homeomorphisms; two lifts of a reduced `Z` agree since the diagonal of `X^awn/X` is a surjective closed immersion with reduced source | holds | none |
| §0.34 (ii) with its Check | `A = ℤ_p + pO_L ⊂ O_L` | `sφ(b) = a` gives `φ(b) = b`. Check: `x̄^p ∈ 𝔽_p ⇒ x̄ = x̄^{p²} = (x̄^p)^p ∈ 𝔽_p`; `c̄², c̄³ ∈ 𝔽_p ⇒ c̄ ∈ 𝔽_p`; bijective, residue extension `𝔽_{p²}/𝔽_p`, not universal | holds; "universal" needed | none |
| §0.34 (iii) | cusp, char 0; `𝔽_p[t]` | awn local ring universally homeomorphic to a char-0 field `κ` is a purely inseparable extension, so `κ`; cusp: `A^awn = k[t] = A^ν`. `𝔽_p[t]^awn` = perfection, not inside `𝔽_p(t)` | holds; char 0 needed | none |
| §0.34 (iv) | `ℓ^ℓ a = b^ℓ`, `x = b/ℓ`; `𝔽_p[t]` | `x^ℓ = a`, `ℓx = b`, `c = x`, unique as `ℓ` is a nonzerodivisor; converse `ℓx = ℓc ⇒ x = c`. `𝔽_p[t]`: weakly normal, not awn | holds; torsion-freeness needed | none |
| §0.34 (v) | `𝔽_p → 𝔽_p[t]`; `A → Â_𝔪`, `A` excellent | smooth, `𝔽_p` awn, `𝔽_p[t]` not. Ascent and descent of WN: Kollár, Propositions 38 and 11, all Noetherian schemes; AGLR's cited step: N-1 rings only | true; locator narrower than statement | C01 |
| §0.34 closing passage: agreement with §0.26 in characteristic `p` | `p = 2, 3, 5, 7` | `ℓ ≠ p`: `x = ℓ⁻¹(ℓx)`. `ℓ = p`: clause is `x^p ∈ A ⇒ x ∈ A`. `c = b/a`: `c^p = a, b, ab, a²b`; `(c − c′)³ = c³ − 3c³ + 3c³ − c³ = 0` | agrees with §0.26's `p`-th-root criterion | none |
| Downstream-consumers sentence (lines 10194–10196) | DiamondsAndVStacksPartII at this head | D10.11 needs §0.32 (its line 1172); D10.13 §0.34 (1194, 1202); D11.20 §0.34 and §0.33 (1706, 1714) | true; names the consumer and sections only | none |
| AGLR reference line (lines 10990–10991) | arXiv v2 text | Definition 2.12, Lemma 2.13, Proposition 2.15 on printed p. 12; Proposition 2.18 on pp. 13–14 | true; states nothing else | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.32 | no other roadmap (own §§0.12, 0.21, 0.31) | yes | yes | §0.31 states the henselization half for every ideal |
| §0.33 | no other roadmap (own §0.23) | yes | yes | — |
| §0.34 | no other roadmap on its *Needs:* line (own §§0.20, 0.21, 0.23, 0.26); DiamondsAndVStacks D6.9 in prose, as a relation | yes | yes | D6.9: reduced, `x² = y³`, unique `z` with `x = z³`, `y = z²`; unchanged by this pull request |

- Previous findings: none to repair (the previous report raised none). Its open question on (v) is settled above as C01. The text of §§0.32–0.34 is identical to the text that review read; the 356 lines changed since are merges of `main`.
- Source locators checked against the text: 9 (Stacks 07QR, 0EUL, 0EUM, 0EUS; AGLR Definition 2.12, Lemma 2.13, Proposition 2.15 with proof at `aglr` lines 711–723, Proposition 2.18 with proof; Kollár Theorem 37, Propositions 11 and 38). Seeded sample: none of its fifteen targets lies in changed or affected text.
- Library declarations opened at the pins: Mathlib `UniversallyInjective.iff_diagonal` (`Morphisms/UniversallyInjective.lean`), `Scheme.Hom.isLocallyClosed_range` and the instance `IsImmersion (pullback.diagonal f)` (`Morphisms/Immersion.lean`), `LocallyOfFiniteType.jacobsonSpace` (`Morphisms/FiniteType.lean`), `nonempty_inter_closedPoints` (`Topology/JacobsonSpace.lean`), `pointEquivClosedPoint` (`AlgClosed/Basic.lean`); Tau Ceti `StrictHenselization.algebra`, `Excellence.IsGRing`, `isUniversalHomeomorphism_iff_isIntegralHom_universallyInjective_surjective`. No seminormal or weakly normal ring predicate exists in either library.
- Record: against `b25317f`, 104 lines added, 0 removed; no layer or item removed or retitled; §§0.32–0.34 follow §0.31 at the end of Layer 0, before its Examples; no record line on the new sections; `Suggested.lean` unchanged. Outside the pull request's own roadmap folders the only changed path is its fingerprint-change record.
- Automatic checks: all passed. Dependency check: `depcheck: 124 roadmaps, 577 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd`.
- Elaboration: `lake env lean TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits 0 with 66 warnings, all `declaration uses sorry`; the file is unchanged, so no signature comparison or padding probe applies.
- Pull request text: its paragraph on this roadmap (§0.32, §0.33, §0.34, and the other pull requests using the same ids) agrees with this head.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII; nothing shared. Seminormal rings: DiamondsAndVStacks D6.9 (on `main`), which §0.34 names and does not redefine. Absolutely weakly normal rings are also defined, by the same Stacks definition, in the open new roadmap CommRingFactorizationSystems (its F1); this roadmap is on `main` and is the owner, and may not take a roadmap that is not on `main` as a supplier.

Source independence: changed passages only; 6 passages compared with 2 sources (AGLR v2 §2.2, Stacks 07QR and 0EUL), none shared beyond the defining formulas the mathematics forces; largest share of the locators the change adds: AGLR, 6 of 7; contents not compared, since the change adds, removes or reorders no layer.

Research link: §§0.32–0.34 are the commutative-algebra inputs of Anschütz–Gleason–Lourenço–Richarz (2022) §2.2, used for full faithfulness of `X ↦ X^♢` on absolutely weakly normal formal schemes and the uniqueness of local models; rests on README §0.34, AGLR v2 §2.2 and DiamondsAndVStacksPartII D10.11–D11.20.

Scope: mainstream mathematics — the added statements are the Stacks project's (07QR, 0EUL, 0EUS, read in its text) and those of Anschütz–Gleason–Lourenço–Richarz §2.2 (arXiv v2, read; a preprint, beside the Stacks statements of the same notions); the roadmap's subject is that of EGA IV (Publ. IHÉS 28, 1966), per its reference list. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Manaresi (1980), *Some properties of weakly normal varieties*, Proposition III.3: no legal copy could be read (the open archive refused the fetch); its hypothesis is taken from Kollár's description of it.
- The fingerprint changes: the fingerprint report could not be made, so the kinds given in `goals/fingerprint-changes/section-remaining-layers.toml` were not checked.

## Source issues

- **Misprint** in AGLR at §2.2, paragraph after Definition 2.12, p. 12 (arXiv v2): the source says the weak normalization is the initial homeomorphism through which the normalization factors; it should be the initial universal homeomorphism, as in the Stacks section on weak normalization (0H3I); affects nothing.
- **Misprint** in AGLR at §2.2, pp. 12–13 (arXiv v2): the source refers to Theorem 2.12, Theorem 2.14 and Theorem 2.17; it should be Definition 2.12, Definition 2.14 and Lemma 2.17; affects nothing.

## For the human reviewers

- none
