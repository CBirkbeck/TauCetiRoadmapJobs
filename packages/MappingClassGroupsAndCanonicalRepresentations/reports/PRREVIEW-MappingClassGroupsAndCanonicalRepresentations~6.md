# Review of MappingClassGroupsAndCanonicalRepresentations (pull request #4811 at 2defaf5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `7d85c93`. The change replaces the declared gap for the tame specialization surjection by citations of the new InverseGaloisAndArithmeticFundamentalGroups §IG.1.5; that section, read at this head, states the surjection in the setting and generality step 5 of §5.10 uses (every relative dimension, relative strict normal crossings boundary, compatibility with the prime-to-`p` identification), and Klevdal–Patrikis use exactly that surjection at the cited places. There is no finding. Two small corrections (extraction line numbers as locators, in the rewritten passages and, as untouched text, elsewhere), one format note and one question on untouched text remain from the previous review, since neither this folder nor the supplier's folder changed since the head it read; nothing is left for a human to decide.

## C01 — Two locators in the rewritten passages are line numbers of a text extraction, which a reader of Klevdal–Patrikis cannot follow

The rewritten InverseGaloisAndArithmeticFundamentalGroups contract (lines 3303–3304) cites "§5.2, footnote 3, KP20 line 549, and its use in §6.2, KP20 line 761", and step 5 of §5.10, which the change rewrites, ends "(Klevdal–Patrikis, §6.2, KP20 line 761)" (line 1620). The paper has no such lines; the footnote (printed p. 13) and the section number already locate both passages. Deleting ", KP20 line 549" and both ", KP20 line 761" leaves correct locators.

## C02 — Untouched text: README, Layers 1–12 and the supplier contracts: about sixty further lines cite sources by extraction line number

For example "KP20 line 62" in the statement of §5.10 (line 1571) and "EG18 line 410" in its step 4 (line 1612). In each the theorem, section or page beside it is the locator a reader can use; dropping the line numbers is for a separate pull request.

## N01 — The `*Needs:*` line of §5.10 (lines 1622–1623) names InverseGaloisAndArithmeticFundamentalGroups twice ("§IG.1.5; … §IG.1.3")

The Layer 5 Dependencies already writes "§§IG.1.3 and IG.1.5"; the Needs line could read the same way.

## Questions for the author

- Untouched text, §5.10 step 5: which input carries `G`-cohomological rigidity of the companions from the special fibre to the complex fibre? The surjection of §IG.1.5 preserves the image, hence the Zariski closure, `G`-irreducibility and non-conjugacy; membership of `S(G, h)` also needs `H¹(X, j_{!*} ad) = 0` on the generic side, which Klevdal–Patrikis (§6.2) attribute to the Betti–étale comparison together with the specialization of that cohomology group. The `*Needs:*` line names ComplexComparisonPartII §C6.3 but no section stating the specialization for a tame lisse sheaf along a relative strict normal crossings boundary. What stopped me: I did not search every supplier for such a statement, and the passage predates the change.

## Previous findings

The previous review (of `efa4dca`) had no finding. Its two small corrections, its format note and its question are carried above unchanged: the folder is identical at this head (no diff between the two heads in this folder or in the supplier's). Its earlier question on the sign in Farb–Margalit, Proposition 6.3 (§0.3) concerns untouched text and stays open.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| IG contract: `π₁^ét(U_η̄) → π₁^t(U_s̄)` surjective (changed, lines 3299–3306) | ordinary elliptic curve over `ℤ_p^{ur}`, `U = X` | pro-`p` quotients: `ℤ_p²` (char 0, genus 1) → `ℤ_p` (`p`-rank 1); surjective, kernel `≅ ℤ_p`; §IG.1.5's Check gives the same | true | none |
| same, relative dimension 2 | `ℙ²` minus three lines in general position over `R` | generic `Ẑ(1)²` → special tame `∏_{ℓ≠p} ℤ_ℓ(1)²`; surjective, kernel `ℤ_p(1)²`; prime-to-`p` parts equal | true; "every relative dimension" matches §IG.1.5 | none |
| same, residue characteristic zero | `p = 1` | every cover tame, so `π₁^t = π₁^ét` and the map is the §IG.1.3 isomorphism; README and §IG.1.5 Check agree | true | none |
| same, direction and compatibility | étale `ℤ/p` cover of the ordinary special fibre | tame, lifts, nontrivial under `sp^t`; trivial in the prime-to-`p` quotient; so the tame surjection says more than §IG.1.3 | new citation is needed, not redundant with §IG.1.3 | none |
| §5.10 step 5 route (changed) | companion with image `Γ ⊂ G(ℚ̄_{λ′})`, tame | pullback along a surjection has image `Γ`, same Zariski closure; KP20 lines 761–767 use exactly this | supported by source | C01 (locator form) |
| §5.10 statement (sampled; unchanged) | KP20 Theorem 1.2 | hypotheses as in the source (smooth connected quasi-projective, irreducible, cohomologically rigid, quasi-unipotent local monodromy, finite-order abelianization) | true as written | none |
| Scope sentence, §5.10 Needs, Layer 5 Dependencies (changed) | resolved at this head | §IG.1.5 exists with bold label *Tame specialization onto the tame group*; §IG.1.2 and the relative-boundary item of §IG.1.3 exist; IG names this roadmap as consumer of §IG.1.5 | resolves | N01 |

- Source locators checked against the text: 3 (KP20 Theorem 1.2; §5.2 footnote 3 at KP20 line 549, printed p. 13; §6.2 proof of Theorem 1.2 at KP20 lines 760–769). The other fourteen sampled targets lie in text the change neither touches nor affects.
- Cross-roadmap citations resolved: InverseGaloisAndArithmeticFundamentalGroups §§IG.1.2, IG.1.3, IG.1.5 at this head (the supplier is on main, earlier in the merge order; §IG.1.5 is added by this same pull request); SchemeAndStackFoundations §4.15 for `StableCurves.Mbar` (the one name a search does not find in the libraries; it is a supplier roadmap's name).
- Record: README at `7d85c93` against this head: no layer or item removed, retitled or renumbered; the replaced text is a contract paragraph and a gap token. The gaps `curve-companions` and `local-system-direct-images` remain declared.
- Dependency check: `depcheck: 48 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged since the merge base): six `declaration uses sorry` warnings (lines 202, 219, 234, 250, 259, 272), nothing else; no `set_option`.
- Automatic checks: all passed. Files changed outside the pull request's own folders: none.
- Pull request text against this head: no sentence contradicted; its table lists §IG.1.5 among the new units, and this roadmap is one of the consumer roadmaps whose gap becomes a citation. No supplier added or dropped (IG was already one). The downstream-use check is not run in a review of a change.

Overlap check: read SurfaceGroupCharacterVarieties, MordellLawrenceVenkatesh, TeichmullerGeometry (main) and SurfaceBundlesAndMappingClassGroupsOfSpheres (open), as in the previous round with this folder unchanged; none states a specialization of fundamental groups; the tame specialization surjection has the single owner InverseGaloisAndArithmeticFundamentalGroups §IG.1.5. The other open pull requests that touch this pull request conflict only in other folders. Nothing shared.

Source independence: changed passages only; 3 passages (§5.10 step 5, the scope sentence, the IG contract paragraph) compared with 1 source (KP20 footnote 3 and §6.2), none shared beyond the standard phrase "tame specialization"; largest share LL24, roughly 106 of 190 locators; contents not compared, since no layer is added, removed or reordered.

Research link: the headline targets are the main theorems of Landesman–Litt, *Canonical representations of surface groups* (LL24), with Putman–Wieland consequences; §5.10, the passage changed, is Klevdal–Patrikis 2020, Theorem 1.2, extending Esnault–Groechenig 2018. Rests on the README's references and on KP20 as read.

## Not verifiable

- SGA 1, Exposé XIII, and Lieblich–Olsson, Corollary A.12 (the sources of §IG.1.5, a section of another roadmap with its own review): not opened; the surjection was checked against KP20's use and the instances above.
- Farb–Margalit, Proposition 6.3 (§0.3, untouched): cited by locator only, text not read.

## Source issues

- none

## For the human reviewers

- none
