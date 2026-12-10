# Antarctic Polynya Change

MATLAB analysis and figure scripts for a study of Antarctic polynya variability, sea-ice production, and their links to atmospheric and oceanic conditions.

> **Repository status:** This working collection was prepared from a manuscript draft dated 9 December 2026. Figure-to-script mappings are provisional and have not been verified by running the code against the final manuscript. This is not yet a complete, independently reproducible release.

## Study overview

The study examines changes in Antarctic polynya area, lifespan and number, coastal sea-ice production and production efficiency, and related atmospheric and oceanic conditions. The scripts include candidate code for main-text and supplementary figures. Some scripts also process data or create additional figures.

## Figure scripts

Names follow the manuscript figure numbers: `Fig01.m`–`Fig04.m` for the main text and `FigS01.m`–`FigS19.m` for the Supplementary Information. Check the assignments against the final figures before release.

| Figure | Script | Main subject |
| --- | --- | --- |
| 1 | [Fig01.m](Fig01.m) | Polynya area, lifespan and number |
| 2 | [Fig02.m](Fig02.m) | Sea-ice production (SIP) and production efficiency (SIPE) |
| 3 | [Fig03.m](Fig03.m) | Atmospheric circulation and sea-ice budget |
| 4 | [Fig04.m](Fig04.m) | SIPE, summer heat flux and sea ice |
| S1–S6 | [S1](FigS01.m), [S2](FigS02.m), [S3](FigS03.m), [S4](FigS04.m), [S5](FigS05.m), [S6](FigS06.m) | Sensitivity of polynya characteristics to dataset and parameters |
| S7 | [FigS07.m](FigS07.m) | Ice drift comparison with SAR |
| S8 | [FigS08.m](FigS08.m) | SIP sensitivity to integration domain |
| S9–S10 | [FigS09.m](FigS09.m), [FigS10.m](FigS10.m) | Spatial distribution and trends of production |
| S11 | [FigS11.m](FigS11.m) | Sea-ice budget with different drift products |
| S12–S13 | [FigS12.m](FigS12.m), [FigS13.m](FigS13.m) | Temperature evaluation and surface heat-flux components |
| S14–S15 | [FigS14.m](FigS14.m), [FigS15.m](FigS15.m) | Ocean heat content and summer heat flux |
| S16–S18 | [FigS16.m](FigS16.m), [FigS17.m](FigS17.m), [FigS18.m](FigS18.m) | Wind evaluation, atmospheric feedback and moisture budget |
| S19 | [FigS19.m](FigS19.m) | Change-point analysis |

The six S1–S6 files contain copies of the same complete script. Each header identifies the approximate target figure section in the original source. Running one of these scripts can generate all six figures. Other scripts may also produce multiple figure windows; final figures may have required additional assembly. In particular, S15 and S17 may require additional plotting scripts.

## Requirements

- Mapping scripts call M_Map functions such as `m_proj`, `m_pcolor`, `m_grid` and `m_gshhs_h`. M_Map and its required coastline data must be installed separately where used.
- Scripts refer to helper functions including `polyplot`, `AxShareTick`, `bwr` and `pettitt`. They can be obtained from MATLAB FileExhange ot Github.
