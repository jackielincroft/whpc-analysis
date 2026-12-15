# getting allostructions by using Gries's HCFA 3.2 function

library(readxl)

# getting excel ready for the Gries script (which needs txt file)
prep_for_hcfa <- function(in_path, vars, out_path, extra_step = NULL) {
  df <- as.data.frame(read_excel(in_path, na = c("NA", "", " ")))
  if (!is.null(extra_step)) df <- extra_step(df)
  
  df_clean <- na.omit(df[vars])
  
  write.table(df_clean, file = out_path, sep = "\t", row.names = FALSE, quote = FALSE)
}

#for existence and ps, a few variations of variables and levels were 
#attempted. The combinations with the most meaningful results were used to
#inform the allostruction selection.

prep_for_hcfa(
  "C:/Users/holle/Downloads/Linguistics/WHPCS/HCFA materials/hcfa input/action_subset_hcfa.xlsx",
  vars = c("NP1", "VL1 simple", "ASPECT", "PHASE"),
  out_path = "action_hcfa_input.txt"
)

prep_for_hcfa(
  "C:/Users/holle/Downloads/Linguistics/WHPCS/HCFA materials/hcfa input/evaluation_subset_hcfa.xlsx",
  vars = c("PRED_ADJ", "VL1 simple", "WH_WD simple"),
  out_path = "evaluation_hcfa_input.txt"
)

prep_for_hcfa(
  "C:/Users/holle/Downloads/Linguistics/WHPCS/HCFA materials/hcfa input/existence_subset_hcfa.xlsx",
  vars = c("TENSE", "VL1 simple", "NP1"),
  out_path = "existence_hcfa_input.txt"
)

prep_for_hcfa(
  "C:/Users/holle/Downloads/Linguistics/WHPCS/HCFA materials/hcfa input/meta_subset_hcfa.xlsx",
  vars = c("TENSE", "VL1 simple", "ASPECT", "NP1"),
  out_path = "meta_hcfa_input.txt"
)

prep_for_hcfa(
  "C:/Users/holle/Downloads/Linguistics/WHPCS/HCFA materials/hcfa input/ps_subset_hcfa.xlsx",
  vars = c("MODAL simple", "TENSE", "VL1 simple"),
  out_path = "ps_hcfa_input.txt",
)

prep_for_hcfa(
  "C:/Users/holle/Downloads/Linguistics/WHPCS/HCFA materials/hcfa input/suggest_subset_hcfa.xlsx",
  vars = c("MODAL simple", "VL1 simple", "NP1"),
  out_path = "suggest_hcfa_input.txt"
)

# run script (rerun for each subset)
source("C:/Users/holle/Downloads/Linguistics/WHPCS/hcfa.3.2.r")
# settings chosen in running through the step-by-step code:
# 1) raw data, 2) exact binomial test, 3) holm adjustment