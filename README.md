# Exercise Submission

This archive includes C++ and Python programming exercises, a statistics exercise, and RA self-assessment materials. The sections below link to solutions, recorded runs, results, and supporting documents.

## Directory structure

```text
.
├── README.md                 Submission overview
├── C++/
│   ├── README.md             Answers and run commands
│   ├── exercises/            C++ source files, tests, and original prompt
│   ├── scripts/              Bash runners for Q1 and Q3
│   ├── results/              Recorded C++ test runs
│   └── assets/               Q2 illustration and handwritten draft
├── python/
│   ├── README.md             Original exercise prompts
│   ├── 01-text-processing/   FASTA parsing and CDR extraction
│   ├── 02-text-minig/        PubMed retrieval and abstract filtering
│   └── 03-neural-network/    Species classification and evaluation
├── stat_dev/
│   ├── questions.pdf         Statistics exercise prompt
│   └── Answer.pdf            Statistics solution
├── RA_Self_Assessment_Questionnaire_Design_Review_Bilingual.md
├── Reasoning_Notes_Self_Assessment_Simple_English.docx
├── Self_Assessment_Form_Raw_Data.md
└── Self_Assessment_Scenarios_Analysis_River.md
```

## C++ exercises

See the [C++ README](./C++/README.md) for the reasoning and PowerShell commands. The scripts use MSYS2 Bash and GCC on Windows.

| Exercise                           | What to review                                                                                                                                                                                                                 |
| ---------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Q1 — Pearson correlation          | [Original source](./C++/exercises/pearson_problem_org.cpp), [corrected source with inline comments](./C++/exercises/pearson_problem.cpp), and [test logs](./C++/results/)                                                         |
| Q2 — Code comprehension           | [Complexity analysis and Quickselect illustration](./C++/README.md#q2--code-comprehension)                                                                                                                                      |
| Q3 — Fourth most frequent integer | [Pseudocode and run command](./C++/README.md#q3--fourth-most-frequent-integer), [implementation](./C++/exercises/fourth_most_frequent.cpp), and [unit test output](./C++/results/fourth_most_frequent_20261123_175331_EiV8GP.txt) |

## Python exercises

Open each notebook in Jupyter and run its cells in order. Each exercise includes a `log.txt` with the output from a complete run and examples of the data transformations.

| Exercise              | Solution                                                     | Output and execution log                                                                                                                         |
| --------------------- | ------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| Q1 — Text processing | [Notebook](./python/01-text-processing/text_processing.ipynb) · [Executed HTML](./python/01-text-processing/text_processing.html) | [CDR TSV](./python/01-text-processing/cdr_sequences.tsv) with 385 human TR V-region alleles · [Log](./python/01-text-processing/log.txt)          |
| Q2 — Text mining     | [Notebook](./python/02-text-minig/text_mining.ipynb) · [Executed HTML](./python/02-text-minig/text_mining.html)          | [PMID and title TSV](./python/02-text-minig/myc_articles.tsv) with 4 matches for standalone uppercase MYC · [Log](./python/02-text-minig/log.txt) |
| Q3 — Neural network  | [Notebook](./python/03-neural-network/neural_network.ipynb) · [Executed HTML](./python/03-neural-network/neural_network.html)   | [Confusion matrix](./python/03-neural-network/confusion_matrix.png) for 36 species · [Log](./python/03-neural-network/log.txt)                    |

Q1 uses the Python standard library. Q2 uses Biopython and requires internet access and a contact email for PubMed queries. Its recorded run retrieved 40 articles and saved the intermediate [CSV](./python/02-text-minig/articles.csv) and [SQLite database](./python/02-text-minig/articles.sqlite). Q3 uses NumPy, scikit-learn, and Matplotlib. Its confusion matrix has predicted species in rows and true species in columns. Test accuracy was 12.7% and macro F1 was 0.086.

## Statistics exercise

See the [exercise prompt](./stat_dev/questions.pdf) and [written solution](./stat_dev/Answer.pdf).

## RA self-assessment

| Document | Contents |
| --- | --- |
| [Raw response record](./Self_Assessment_Form_Raw_Data.md) | Transcribed questionnaire responses and notes on source coverage. |
| [Scenario analysis](./Self_Assessment_Scenarios_Analysis_River.md) | Chinese commentary on six scenarios and recurring patterns in the responses. |
| [Questionnaire design review](./RA_Self_Assessment_Questionnaire_Design_Review_Bilingual.md) | Bilingual review of the questionnaire's structure, strengths, limitations, and possible improvements. |
| [Reasoning notes](./Reasoning_Notes_Self_Assessment_Simple_English.docx) | Word document with reasoning notes in plain English. |
