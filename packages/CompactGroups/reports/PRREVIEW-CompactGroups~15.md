# Review of CompactGroups (pull request #7671 at 673f4bd)
Folder: `TauCetiRoadmap/RepresentationTheory/CompactGroups/`
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — Published mathematics: §6.6 adds targets that no refereed source I found states. For the factorization of isotypic projectors on `σ ⊠ τ`, no source was found. The indicator and type rule was found only in a preprint (Nuchi, arXiv 1407.4549, Cor. 3.6). The README cites Bröcker-tom Dieck for the classification and for a computation inside a proof; the description says the book does not state the product formula as a numbered result.

Field: representation theory of compact groups, plainly mathematics. The notions are refereed: isotypic projections in Knapp (Birkhäuser, 2002), Cor. 9.6, read; irreducibles of `G × H` and the indicator in Bröcker-tom Dieck (Springer GTM 98, 1985), II.4.14 and II.6.8, cited but not read here.

New targets: the projector identity and its operator, range and fixed-vector forms (no source found in Knapp, in Kowalski's notes or by web search); multiplicativity of the indicator and of the signed count, and the type rule (Nuchi's corollary proves the indicator and type parts by the same Fubini computation; its arXiv page lists no journal). All are short consequences of cited results. I found no error in them.

Personal mathematics: no cited author matches `jcguu95`. The description says the first two items are already implemented in open Tau Ceti pull requests.

Fit: the finite-group classification is CharacterTheory §3.6 on main. The lowest rung is close to the library: at the pin, multiplicativity and the symmetric-form criterion each took me a few lines to prove. The section names no later theory or roadmap that uses it.

The maintainers' decision 1 does not cover this: neither formal development it names carries these targets.

## For the human reviewers

- Does §6.6 belong in CompactGroups as a routine complement to §§6.4-6.5? In doubt because no refereed source was found stating its projector identity or its indicator product formula, and the section names no consumer.
