

# run quarto report for each as a loop
#output report files to a folder
# run R script to batch process
library(quarto)
library(stringr)

my_files <- list.files("./data/")
n <- length(my_files)

for (i in 1:n){
  file_name <- paste0("data/", my_files[i])
  
  Sample_ID_num <- str_match(file_name, "SRR([0-9]+)")[1,2]

  report_name <- paste0("Microbiome_abundance_report_SRR", Sample_ID_num, ".html")  
  
  quarto_render(
    "GutMicrobiomeReport.qmd",
    execute_params = list(data_path = file_name),
    output_file = report_name  
  )
  
  file.rename(
    from = report_name,
    to = paste0("reports/", report_name)  
  )
}

