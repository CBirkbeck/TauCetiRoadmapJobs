# Review of DeformationAndDerivedPatchingAlgebra (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `dee488e`: seven supplier citations, in four `*Needs:*` lines and three Dependencies paragraphs, now name their suppliers' layers and sections by the ids the headings carry, and §1.13 names the pinned Tau Ceti declarations for Mittag–Leffler exactness and the cofinal comparison. Every one resolves and states what is used, so the folder is accepted with no finding. One format note on untouched text remains, not blocking. Nothing is left for the human reviewers.

## N01 — Untouched text: §2.5's source line (line 420) cites the SchemeAndStackFoundations §§4.3–4.4 "contracts above", but they are listed below

They stand in the supplier contracts (line 1967), after §2.5; "below" would be accurate.

## Previous findings

- The previous review, of `dee488e`, had no finding (no R01). Its format note is accounted for here.
- N01 ("contracts above") — not repaired, untouched text: N01 above.

## Verified sound

The diff since `dee488e` changes no statement, only citations in seven lines. The rows are for the statements those lines cite or stand under, recomputed at this head.

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §1.13, the cited Mittag–Leffler vanishing of `lim¹` (line 270) | towers `ℤ ←p ℤ ←p …` and `ℤ/pⁿ` with reductions | first: images `p^k ℤ` never stabilise, `lim¹ = ℤ_p/ℤ ≠ 0` | second: surjective transitions, shift map onto, `lim¹ = 0` | the hypothesis separates the two; pinned theorem asks `F.IsMittagLeffler`, as cited |
| §1.13, the cited cofinal comparison of `lim` and `lim¹` (line 270) | tower `ℤ/pⁿ`; `φ(n)=2n`; constant `φ=c` | `φ(n)=2n`: `lim = ℤ_p` on both sides | constant `φ`: subsequence limit `ℤ/p^c ≠ ℤ_p` | pinned hypothesis `∀ n, ∃ m, n ≤ φ m` holds for `2n`, fails for constant; as used |
| §1.13 Checks (unchanged, under the changed line) | `I=0`; `I=R` | `I=0`: `lim_n M⊗S/0 = M⊗S` | `I=R`: `S/IⁿS=0`, limit `0`, flat, not faithful if `R≠0` | as stated |
| §1.1 Check, on the carrier cited from GroebnerGeometry Layer 4 (line 65) | `A=k[[x]]`, `I=(x)` | `Iⁿ/Iⁿ⁺¹ = k·[xⁿ] ≠ 0`; `[x]·[x]` in degree 2 | `[x²]`, by `[a]_r[b]_s=[ab]_(r+s)` of GroebnerGeometry §4.2 | agrees with the supplier's multiplication |

Rows for all other statements stand as in the previous review, of `dee488e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 (line 65) | GroebnerGeometry Layer 4 | yes, `## Layer 4: Rees algebras and flat initial families` | yes: §4.2 constructs `gr_I R`, its class maps and the comparison with `reesAlgebra I` | formerly written "G4" |
| §1.2 (line 80) | GroebnerGeometry Layer 4 | yes | yes: §4.2 has the generator map from `(R/I)[X_i]`, coefficient change and functoriality in `(R, I)` | |
| §1.6 (line 143) | SchemeAndStackFoundations Layer 4 | yes, `## Layer 4: deformations, formal schemes, models and alterations` | yes: §4.2 defines `C_Λ` and `Ĉ_Λ` | formerly "SF.4" |
| §1.6 (line 143) | ModularCurves §7.4 | yes, `### 7.4 Universal deformations of elliptic curves` | yes: complete local noetherian `W(k)`-algebras with residue field `k`, and the Artinian test algebras | formerly "§7D" |
| §1.13 (line 270) | Tau Ceti `TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler`, `limSubsequenceEquiv`, `limOneSubsequenceEquiv` | yes, at the pin | yes (rows above) | replaces a citation of DerivedModuleAlgebra §1.T; a library citation, no roadmap edge |
| Layer 3 Dependencies (line 842) | ModularCurves §0.9 | yes, `### 0.9 Henselisation, regularity, and flatness` | yes: regularity and dimension under completion of noetherian local rings | formerly "§4D" |
| Layer 5 Dependencies (line 1195) | PadicMeasuresIwasawaAlgebras Layer 1 | yes, `## Layer 1: completed group rings and convolution` | yes: §§1.1–1.3 and 1.7, finite group-ring quotients and the tower presenting the completed group algebra | formerly "L1" |
| Layer 6 Dependencies (line 1338) | SchemeAndStackFoundations Layer 5 | yes, `## Layer 5: intersection theory and Riemann–Roch` | yes: §5.1, cycles graded by dimension | formerly "SF.5" |

- The 14 changed lines are those of the merge of `main` into the branch: against `main` the folder's change is what it was at `dee488e`, 33 insertions and 3 deletions (the headings of §§4.8, 4.9, the two corrected sentences, one consumer sentence, two reference entries). No heading or Lean declaration is removed; 9 layers at the merge base, none removed, retitled or added.
- Library at the pin, opened: `subsingleton_limOne_of_isMittagLeffler` (`TauCeti/Algebra/Category/ModuleCat/Tower/MittagLeffler/Basic.lean`), `limSubsequenceEquiv` (`TauCeti/Algebra/Category/ModuleCat/Tower/Subsequence.lean`), `limOneSubsequenceEquiv` (`TauCeti/Algebra/Category/ModuleCat/Tower/Subsequence/LimOne.lean`), all three in namespace `TauCeti.ModuleTower`.
- Cross-roadmap citations resolved: 7, in the table; the resolver reports none found nowhere.
- Pull request's text, read in full from the live pull request against this head: it says that the tree-wide citation changes are on `main`, "which is merged into this pull request"; for this folder its table (§§4.8, 4.9), its note on the two corrected sentences and its sentences on the other pull requests are right. Outside this folder's subject: it counts five Lean files, and this head changes four against `main`; the fifth is a later commit of the branch (`5ae70eb`, EllipticCurveModularityTotallyReal), past the head reviewed here.
- Open pull requests at their present heads: #3027 (`9b33c79`) and #5417 (`0cf3975`) merge with this head without conflict; #3027 has the two corrected sentences in identical words and adds §3.12a; #5289 (`faf2a9e`) conflicts in this README only, in one hunk at the end of the References list; all as the description says. No id dropped or shared for this folder; the double addition of SmoothRepresentationsOfLocalGroups §SR.5.4 belongs to that folder's review and the description states it.
- Source locators: the diff changes none; none of the 15 seeded targets lies in a changed passage (the changed lines are in §§1.1, 1.2, 1.6, 1.13 and the Dependencies of Layers 3, 5, 6). The README flags no locator as unverified.
- Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `Suggested.lean` is unchanged since `dee488e`; elaboration exits 0 with 18 `sorry` warnings and nothing else.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII, LocalGaloisDeformationRings; nothing shared (as in the previous review; the change touches citations only).

Source independence: 0 passages compared, changed passages only (the changed passages are supplier citations and library names, with no source wording); the comparisons of the previous reviews stand; arrangement not compared, as no layer is added, removed or reordered.

Research link: §§4.8–4.9 are the commutative algebra with which Böckle–Iyengar–Paškūnas (2023, Lemma 6.3) describe the components of the patched ring `R∞=R□⊗̂A` of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016); the roadmap is the algebra of Taylor–Wiles–Kisin patching. Rests on the README's summary and references and on the proof of Lemma 6.3, read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
