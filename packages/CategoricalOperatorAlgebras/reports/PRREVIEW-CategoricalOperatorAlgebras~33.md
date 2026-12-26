# Review of CategoricalOperatorAlgebras (pull request #6785 at 8598f1d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 50 lines changed since `48ba5df`. Both earlier findings are repaired: the braiding-unitarity theorem of CA2d is now stated in `Suggested.lean` with the hypotheses of a unitary fusion category, and both CompactGroups citations name the supplier before the layer and before the sections. No finding remains; there are three small corrections and one format note, none blocking. The original Doplicher–Roberts text is still unread, which is left to the human reviewers.

## C01 — The README's introduction says Tau Ceti lacks dagger and C*-categories, and the Lean docstring now says it has them

A reader who compares the two files cannot tell which is right. `TauCetiRoadmap/CategoricalOperatorAlgebras/README.md`, line 60, reads “Neither Mathlib nor the rest of Tau Ceti has dagger, C*- or W*-categories”, while the module docstring of `Suggested.lean` (lines 20–21) now says that Tau Ceti has dagger, dagger-monoidal and C*-categories, and the new theorem is stated on them (`TauCeti.DaggerCategory` in `TauCeti/CategoryTheory/Dagger/Basic.lean`, `TauCeti.CStarCategory` in `TauCeti/Analysis/CStarAlgebra/Category/Basic.lean`). Change the README's sentence to say what is still missing (W*-categories, and the richer carriers the docstring lists); the completed CA1 statements stay as they are.

## C02 — CA2d is added to this roadmap by two open pull requests

Pull request #6764 also adds a section CA2d to this roadmap, and its head conflicts with this one in the README; the second to merge renumbers its addition and its citations. The description already gives the order (this pull request first, #6764 then drops its duplicate braiding-unitarity target and cites this CA2d), so nothing is asked here beyond keeping that sentence true when either head moves.

## C03 — The description does not say that `Suggested.lean` now declares a theorem

The description lists the sections added and the suppliers, but not that the Lean file, which declared nothing on `main`, now imports three Tau Ceti modules and states `braiding_unitary`. Its validation sentence (“zero errors and two existing admitted matrix sanity checks”) describes no declaration of this folder: the file has one theorem, admitted with `sorry`. Add a sentence such as “`CategoricalOperatorAlgebras/Suggested.lean` now states the CA2d theorem that every braiding of a unitary fusion category is unitary, as `braiding_unitary`”.

## N01 — The name `braiding_unitary` does not appear in the README

CA2d (line 851) states the theorem in prose only, so the formal statement cannot be found from the README. Naming it there, in code font after the sentence, would join the two.

## Previous findings

- R01 — repaired: `Suggested.lean` lines 71–81 state `braiding_unitary` with the dagger, C*-norm, dagger-monoidal, fusion and braided hypotheses; the docstring no longer says the carriers are missing.
- R02 — repaired: CA2 Dependencies, line 923, now reads “CompactGroups Layer 0 and CompactGroups §§1.2, 2.2, 4.2”; the needs line of CA2c (line 796) has the same form.
- C01 (earlier) — repaired: the References open with entries for [GRR] and [EGNO], with the locators CA2c uses.
- C02 (earlier) — repaired: the description states “this pull request lands before #6764 and #8038”, with #8038 keeping CA2e.
- C03 (earlier) — not repaired: README line 60 is unchanged; written again as C01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `braiding_unitary` (CA2d) | Hilb; sHilb odd line f; Vec over ℤ/3 with c(a,b)=ω^(ab) | β=1: 1·1†=1; β(f,f)=−1: (−1)(−1)†=1; ω^(ab)·conj(ω^(ab))=1 | unitary in each | none |
| `braiding_unitary`, hypotheses in scope | elaborated type against README “unitary fusion category” | 18 instance binders kept; `IsUnitary f` is f≫f†=1 ∧ f†≫f=1; dagger conjugate-linear (`star r`) | README and Lean agree | none |
| `braiding_unitary`, degenerate | zero category; non-simple unit | `Simple (𝟙_ C)` fails for zero unit; multifusion excluded | no vacuous instance admitted | none |
| `braiding_unitary`, padding probe | `simp`, `rfl`, `infer_instance`, `exact?` | no progress; not defeq; no instance; no lemma closes | a real target | none |
| CA2c needs line | parser reading of “Layer 0 and CompactGroups §§1.2, 2.2, 4.2” | supplier named before each kind; 4 ids kept | edges retained | none |
| CA2 Dependencies | same form, line 923 | 4 ids kept | edges retained | none |
| [EGNO] reference entry | locators against CA2c lines 760–766 and the consumer's README line 228 | Thm 8.23.3, Def 8.23.4 p. 250; Prop 8.23.8 p. 251 on both sides | consistent | none |
| [GRR] reference entry | locator against CA2c line 752 | Lemma 8.6, equation (18), pp. 36–37 on both sides | consistent | none |

The rows for untouched statements stand as in the previous review, of `48ba5df`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CA2c | CompactGroups Layer 0 | yes, main | yes | Normalized Haar measure and averaging. |
| CA2c | CompactGroups §1.2 | yes, main | yes | Unitarizability. |
| CA2c | CompactGroups §2.2 | yes, main | yes | Complete reducibility. |
| CA2c | CompactGroups §4.2 | yes, main | yes | Inequivalent irreducibles. |
| CA2c | RelativisticQuantumFieldTheory §4.6 | yes, main | yes | Unchanged citation; heading present. |
| CA2c | TannakianCategories §§1.2, 2.2, 4.4 | yes, main | yes | Unchanged citations; headings present. |
| CA2c | TensorGroupActionsAndEquivariantization §§2.1, 3.2 | yes, main | yes | Unchanged citations; headings present. |

- Source locators: none newly opened; the two new reference entries repeat locators the previous review read ([GRR] Lemma 8.6 and (18); EGNO 8.23.3, 8.23.4, 8.23.8). The seeded sample named no target.
- Library declarations opened at the pin: `TauCeti.DaggerCategory`, `TauCeti.DaggerLinear`, `TauCeti.IsUnitary` (`TauCeti/CategoryTheory/Dagger/Basic.lean`), `TauCeti.DaggerMonoidalCategory` (`TauCeti/CategoryTheory/Dagger/Monoidal.lean`), `TauCeti.CStarCategory` (`TauCeti/Analysis/CStarAlgebra/Category/Basic.lean`). No pinned declaration states unitarity of a braiding.
- Cross-roadmap citations resolved: 10 section ids of 4 suppliers on main, all found.
- Automatic checks: every check passed, including the targeted build and the supplier-gap check. Elaboration of `Suggested.lean`: exit 0, one `sorry` warning (line 73). Binder check: the elaborated type keeps every hypothesis.
- Dependency check: `depcheck: 161 roadmaps, 846 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against a69dec289df2 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: 15 transitions of this folder, 14 editorial and CA10 strengthened, as in the previous review; the change since `48ba5df` alters no statement of an existing unit. No change outside the pull request's own folders and record; `metadata.toml` keeps `core = true`.
- Overlaps: #6764 and #8038 conflict in the README, order stated in the description (C02); #6810 merges cleanly; no cited id dropped.
- Filed text: none found.

Overlap check: read Subfactors (main, #6810, #8629), PivotalSpherical (main, #8038, #6418, #7706) and QuantumGroups as in the previous review; nothing shared beyond the CA2d id that #6764 also adds (C02).

Source independence: changed passages only; 2 passages (the two reference entries) and 1 docstring compared with 2 sources (GRR, EGNO), none shared; largest share in CA2c–CA2d remains Müger, 15 of 34 locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: the additions serve compact reconstruction, unitary fusion categories and module/Morita transport: Müger's modular closure, CGGH's unitary module realization, and Galindo's braiding-unitarity theorem. GRR Lemma 8.6 uses the same crossed-product contractions in reconstruction. This connection is explicit in the README and the sources read.

Scope: mainstream mathematics — additions use Müger (Adv. Math. 150, 2000), Doplicher–Roberts (Invent. Math. 98, 1989), CGGH (CMP 402, 2023), Reutter (CMP, 2022), GHR (IMRN 2013), Galindo (CMB 57, 2014), and EGNO (AMS, 2015); venues checked through publisher/archive records. The explicit extension is a requested repair.

## Filed text

Filed text: none found.

## Not verifiable

- Original Doplicher–Roberts §7: no readable original text; the README does not present it as verified.

## Source issues

- none

## For the human reviewers

- The original Doplicher–Roberts text was unavailable, so its original-proof and wording comparison remains unperformed. The added reconstruction statements were compared with Müger's explicit summary in §2, pp. 8–9.
