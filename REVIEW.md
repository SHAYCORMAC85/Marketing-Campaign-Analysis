# Revision and acceptance review

## Development history and scope

The original analysis was developed in Jupyter outside GitHub, then uploaded as completed files. The original commits are retained. They document publication, not the sequence of original notebook development. The PDF and data dictionary were subsequently added to address missing deliverables. The current revision uses the existing notebook and actual supplied source CSV, with AI-assisted analysis and repository updates; it does not reconstruct or backdate earlier development commits. Mentor review and independent demonstration remain necessary.

## Acceptance evidence

| Requirement | Evidence |
| --- | --- |
| Raw CSV runs without manual cleaning | Executed notebook, all 12 code cells completed without errors; authorized raw CSV placed beside notebook |
| Cleaning issues and affected row counts | cleaning_log.csv; notebook now reconciles the recorded counts with the source masks and checks retained outcomes |
| SQL and Pandas agree | queries.sql, outputs/validation.txt, notebook assertions; additional independent SQL checks for the three targeting audiences |
| Campaign results, sample sizes and 95% intervals | outputs/campaign_comparison.csv (fraction scale), outputs/campaign_pairwise_tests.csv; exact paired tests with Holm correction |
| Customer segmentation and significance | outputs/segment_analysis.csv, outputs/high_performing_segments.csv; all seven requested dimensions including income × children |
| Reproducible profitability | outputs/targeting_scenarios.csv and outputs/targeting_sql_validation.csv; union of overlapping groups counted once |
| Required charts | outputs/campaign_conversion.png, outputs/campaign_spend.png, outputs/segment_conversion.png, outputs/targeting_profit.png; also outputs/all_segments_conversion.png |
| Manager-facing report, maximum five pages | marketing_report.pdf (five pages, no code); three numerical recommendations, campaign and segment tables, targeting, limitations |
| Instructions | README.md and requirements.txt |
| Source identity and runtime | outputs/run_metadata.json |

## Fresh execution checks

The baseline notebook and the revised notebook were executed on the original 2,240-row, 29-column CSV. The baseline six aggregate CSVs were compared with the earlier packaged outputs and matched to numerical precision. Revised execution added schema, completeness, nonnegative count, income, cleaning reconciliation, total spend and tenure checks, and independent parameterized SQLite audience validation. The findings remain unchanged: 334/2,240 conversions in campaign 6, nine qualifying groups, actual profit -3,046 units, union profit -2,100 units, narrow audience projected profit +275 units. The notebook now retains visible execution results and charts.

## Remaining limitations

The public repository intentionally excludes the raw customer CSV and customer-level SQLite database. An authorized reviewer must obtain the source CSV through the internship. Profit projections are evaluated in-sample; the pilot is not an independently validated forecast. Segment selection follows the requested unadjusted significance rule and adjusted p-values are supplied separately. The repository cannot demonstrate the intern's independent skill merely through commit timestamps; the intern should rerun the notebook, explain the reasoning and discuss the revision with the mentor.
