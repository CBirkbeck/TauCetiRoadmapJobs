# Review of GaloisParametersForLAlgebraicRepresentations (pull request #7670 at c752325)
**Verdict:** accepted

**Summary.** Accepted: the 18 changed lines repair the small correction and the three format notes of the previous review, and introduce no new problem. The last worked example now separates the equality of local L-factors from the Frobenius semisimplicity that §3.2 needs, and its reading of Dembélé–Loeffler–Pacetti, Theorem 3.2, was checked against the text. There is no finding, no small correction and no format note. One new locator (Blasius–Rogawski, Theorem 2.6.1(ii)) could not be read, and one fact about an unpublished source is left for the human reviewers.

## Previous findings

- none: the previous review, of `c25122e`, had no finding. Its small correction and format notes were checked at this head:
- C01 — repaired: "Use the unramified match up to Frobenius semisimplification. … To deduce §3.2 from this equality one also needs semisimplicity of Frobenius in the finite form at all but finitely many good primes."
- N01 — repaired: the class equality of §5.2 is a fenced text block, `[μ_j] = [λ_σ]  up to Ĝ(C_k)-conjugacy.`
- N02 — repaired: the link to the Lean statement of AlgebraicModularFormsAndSerreWeights §6.2 points at the file on main, with no commit and no line range.
- N03 — repaired: the module docstring reads "§7.4, construction of the Hodge–Tate cocharacter by Sen theory".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Mixed parity, first bullet: L-factor equality gives the semisimple class only, §3.2 needs more | `[[a,1],[0,a]]` against `diag(a,a)`; DLP Theorem 3.2 | Both have L-factor `(1 − a q^(−s))^(−2)` and are not conjugate; the L-factor fixes the characteristic polynomial, hence the semisimple class. DLP 3.2 says "conjugate" at split places | agrees with §3.2 and with the first example | none |
| Mixed parity, closing sentence: the three checks left for §6.1 | the three conditions of §6.1 | unramified: semisimplicity at almost all good primes; at p: labelled de Rham class `(0,−3;0,−2)`; real: involution `(diag(1,−1),diag(1,−1))` | one check per condition, none omitted | none |
| §5.2 display, restated in Unicode | against the Conventions paragraph and §7.4 | `[μ_j] = [λ_σ]` in `Ĝ(C_k)`, the same classes, group and field as before | content unchanged | none |

The rows of the previous review for every other statement stand as in that review, of `c25122e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | PadicPeriodRings §2.1 | yes, on main | yes | defines the completed field `C_K` of a general base with its Galois action, the carrier `C_k` of the displayed class equality and of `D_m(i)`; the change only resets the display, the `*Needs:*` line is unchanged |
| 5.2 | ArithmeticGaloisRepresentations §1.2 | yes, on main | yes | states coefficient extension and the Tate twist `ρ(χ_ℓ^n)` by the continuous local cyclotomic character, used for the eigencondition `γx = χ_cyc(γ)^m x` and the twist by `−m`; `*Needs:*` line unchanged |
| A classical newform over ℚ (worked example) | AlgebraicModularFormsAndSerreWeights §6.2 | yes, on main | yes | its Lean statement has `X² − a_q X + χ(q) q^(k−1)` for arithmetic Frobenius; no `*Needs:*` line changed |

- Source locators checked against the text: 2 (DLP Theorem 3.2, arXiv v3 p. 10: at split unramified places the restriction to the Weil group is conjugate to the Satake class twisted by the character; its proof cites Blasius–Rogawski, Theorem 2.6.1, for the existence). The seeded sample falls in no changed passage.
- Cross-roadmap references of the changed passages resolved on main: 3 (table above).
- Automatic checks at this head: every check passed. Dependency check: `depcheck: 80 roadmaps, 300 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Elaboration of `Suggested.lean`: no message (no `sorry`, no `set_option`); only a docstring line changed.
- Title and description against this head: the sentence "In the last example we separate the local L-factors from the Frobenius semisimplicity needed to recover the actual class" describes the change; no sentence contradicted, no change left unstated.
- No file changed outside the two roadmap folders and the fingerprint record; `metadata.toml` has `core = true`; no unit of this folder changes a fingerprint.
- Overlap check: read AutomorphicFormsOnReductiveGroups, LanglandsParametersAndPacketsDictionary, AutomorphicGaloisRepresentationsPartII; nothing shared (the change adds no object). No open pull request changes this roadmap or drops an id it cites.
- Filed text: none found.

Source independence: changed passages only; 2 passages compared with 1 source (DLP), none shared; Blasius–Rogawski could not be read; largest share BG, 15 of 37 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The three conditions are those of Buzzard–Gee, Conjecture 3.2.1 (2014); Shin (2024) restates it as Conjecture 3.1.2 and proves cases for classical groups; the real packets are those of Adams–Vogan (arXiv 2015). Rests on the README's sources, each read.

Scope: mainstream mathematics — number theory; headline notions from Buzzard–Gee, LMS Lecture Note Ser. 414, Cambridge Univ. Press 2014, pp. 135–187 (venue read in Shin's bibliography; arXiv v3 read). The pull request's author is a coauthor of it; the statements rest on that refereed text. Shin's paper uses the conjecture. The diff adds no target; its examples rest on Dembélé–Loeffler–Pacetti (Math. Z. 2019, as the README gives it; arXiv v3 read) and Carayol (Ann. Sci. ENS 1986, read).

## Filed text

Filed text: none found.

## Not verifiable

- Blasius–Rogawski, Theorem 2.6.1(ii) (Invent. Math. 114, the new reference [BR]): the Göttingen scan the README links was fetched, but it is image-only and could not be rendered or recognised here, so the part number (ii) and its equality of local L-factors were not read. What the README draws from it (an L-factor fixes the semisimple class) holds for any such equality, and DLP cites the same theorem for the representation.
- The printed text of Dembélé–Loeffler–Pacetti (Math. Z.) was not read; Theorem 3.2 was checked in arXiv v3, whose numbering the README says it follows.

## Source issues

- none

## For the human reviewers

- Licence: the reference [B] (README line 375) is an unpublished 2012 note on the pull request author's own web page; the second and fourth worked examples take the Hecke character `ψ₀` from its §2. No target rests on it.
