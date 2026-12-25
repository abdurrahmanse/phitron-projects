# Assignment 1: Thesis Topic Shortlist (PHTB2G11)

Three neuro-symbolic AI thesis ideas in medical diagnosis, each with a reading list and a data-check notebook.

## Ideas

| Idea | Task | Data | Papers |
| --- | --- | --- | --- |
| [1. Melanoma](./Idea_1_Melanoma_Derm7pt/) | Melanoma and seven skin signs from skin images and patient data | [Derm7pt](https://derm.cs.sfu.ca), 1,011 cases | [13](./Idea_1_Melanoma_Derm7pt/01_Papers/00_Reading_List.md) |
| [2. Pediatric appendicitis](./Idea_2_Pediatric_Appendicitis/) | Complicated appendicitis in children from ultrasound and clinical data | [Regensburg](https://zenodo.org/records/7711412), 579 children | [12](./Idea_2_Pediatric_Appendicitis/01_Papers/00_Reading_List.md) |
| [3. Osteoporosis](./Idea_3_Osteoporosis_LUMOS/) | Normal, osteopenia or osteoporosis from lumbar X-rays and patient data | [LUMOS](https://doi.org/10.5281/zenodo.18173664), 803 patients | [12](./Idea_3_Osteoporosis_LUMOS/01_Papers/00_Reading_List.md) |

## Contents

- [Copy of Assignment 1.docx](./Copy%20of%20Assignment%201.docx): the submission form. Ideas 1 and 2 are filled in.
- [Idea 3 form text](./Idea_3_Osteoporosis_LUMOS/00_Idea_3_Form_Text.md): still to be copied into the form.
- `01_Papers/`: papers and reading list for each idea.
- `03_Notebooks/`: the data-check notebook for each idea.
- `99_Archive/`: earlier drafts and unused material.

## Running the notebooks

The datasets are not in this repository. Download each one from its source, follow its licence, and place it inside the idea's folder:

| Idea | Expected location |
| --- | --- |
| 1 | `02_Dataset/Main_Derm7pt/release_v0/` |
| 2 | `02_Dataset/app_data.xlsx` and `02_Dataset/US_Pictures/` |
| 3 | `02_Dataset/lumos_clinical_data.xlsx` and `02_Dataset/lumos_x/` |

Derm7pt needs a password request form; see the [download steps](./99_Archive/Derm7pt_HOW_TO_DOWNLOAD.txt).

```bash
python -m pip install pandas openpyxl matplotlib pillow pydicom jupyter
```

Open each notebook from its own `03_Notebooks/` folder, since the data paths are relative.
