# Wh-Pseudoclefts: Analysis code
Code for the relevant computational linguistic analysis of wh-pseudocleft constructions (discriminatory SVM classification model, unsupervised clustering, perplexity, Dunn's forward delta p), that produced the results described in final paper.


## File overview:

**whpc_ann_{DD.MM}.xlsx**: most recently used version of WHPC data, including cleaned, original, and tagged antecedent, and both human-annotated and LLM-annotated linguistic features (described in appendix of paper); this data is used in all code analysis

**whpc_svm.ipynb**: python notebook for the code training an SVM to predict LABEL from SBERT word embedding of the antecedent

**whpc_perplexity.ipynb**: python notebook for the code analyzing perplexity of the antecedent

**whpc_llm_labeling_and_interrater_reliability.ipynb**: python notebook for the code using an LLM to add additional labeling to the data and analyzing reliability compared to a manually labelled sample

**whpc_sample200_my_ann.xlsx**: sample of 200 items manually annotated, used to calculate inter-rater reliability with LLM labelled data

**whpc_deltaP_analysis.Rmd**: R markdown notebook for the code applying Dunn's forward delta P analysis to the WHPC constructions

**whpc_hfca_clustering.R**: R script for the code using the cfa R package to apply Hierarchical Configural Frequency Analysis to cluster and extrapolate WHPC allostructions
