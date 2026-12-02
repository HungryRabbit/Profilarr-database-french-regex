-- @operation: export
-- @entity: batch
-- @name: VFQ alone is no French; VFQ beside VFF is ignored
-- @description: A Quebec dub is worth nothing in these profiles: a release whose only French track is VFQ must count as having no French, and a release that carries VFF and VFQ must count exactly like a VFF MULTi. Measured on 2026-12-02 through the parse API of Radarr, Sonarr and the anime Sonarr: MULTi.VFQ scored -131 399 / -159 999 / -999 999 (correct), but MULTi.VFF.VFQ scored the same, so every release with both dubs was refused, while MULTi.VFF scored +868 600 / +840 000. The `French VFQ` pattern now matches only when no VFF, VFI, VF2, VOF or TRUEFRENCH marker is present. Every condition that reads it (`French VFQ`, the `Not French VFQ` guards of `French MULTi`, `French VF`, `French Missing`) therefore means "VFQ only". Filenames are tested too: `[French VFQ]` written by a rename still matches, `[French MULTi]` does not, so renames stay stable.

UPDATE regular_expressions
SET pattern = '(?i)^(?!.*(?<=^|[\s.\-\[])(?:VFF2?|VFI2?|VF2|VOF|TRUE[ ._-]?FRENCH)(?=$|[\s.\-\]])).*(?<=^|[\s.\-\[])(?:VFQ2?|VQ|FRENCH[ ._-]?CANADIAN|CANADIAN[ ._-]?FRENCH|QUEBECOIS)(?=$|[\s.\-\]])',
    description = 'Matches a Quebec French marker (VFQ, VQ, French Canadian, Quebecois) only when no VFF, VFI, VF2, VOF or TRUEFRENCH marker is present: VFQ alone counts as no French, VFQ beside VFF is ignored.'
WHERE name = 'French VFQ';
