# Wh-Pseudoclefts: Analysis code
Code for the relevant computational linguistic analysis of wh-pseudocleft constructions (discriminatory SVM classification model, unsupervised clustering, perplexity, Dunn's forward delta p), that produced the results described in final paper.


## File overview:

**svm.ipynb / .py**: Python notebook for the code training an SVM to predict LABEL from SBERT word embedding of the antecedent, and from categorical feature vectors. This notebook was run in Google Colab. 

**llm_labeling_and_interrater_reliability.ipynb / .py**: python notebook for the code using an LLM to add additional labeling to the data and analyzing reliability compared to a manually labelled sample. This notebook was run in Google Colab.

**deltaP_analysis.Rmd**: R markdown notebook for the code applying Dunn's forward delta P analysis to the WHPC constructions. Based on Dunn 2024.

**hfca_clustering.R**: R script for the code using the cfa R package to apply Hierarchical Configural Frequency Analysis to cluster and extrapolate WHPC allostructions. Based on Martinez and Gries 2026.

**data/whpc_ann_{DD.MM}.xlsx**: Most recently used version of WHPC data, including cleaned, original, and tagged antecedent, and both human-annotated and LLM-annotated linguistic features (described in appendix of paper). This data is used in all code analysis.

**data/whpc_sample200_my_ann.xlsx**: Sample of 200 items manually annotated, used to calculate inter-rater reliability with LLM labelled data.

**data/llm_feature_schema.pdf**: Detailed feature schema guidelines provided in LLM prompt for data annotation.