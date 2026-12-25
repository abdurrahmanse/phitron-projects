# Idea 3: text for the form

**1. Working title**
Neuro-Symbolic Screening for Osteoporosis from Lumbar Spine X-rays and Patient Data

**2. The problem**
Osteoporosis has no clear signs until a bone breaks, and the standard DXA test is costly and hard to reach. This hurts older people, especially women after menopause, who find out too late.

**3. Task in one line**
Input: lumbar spine X-ray + age, sex, height and weight → Output: normal / osteopenia / osteoporosis, with the reason

**4. Data**
LUMOS, https://doi.org/10.5281/zenodo.18173664. Size: 803 patients, 1,620 lumbar X-rays. Label: bone status from DXA T-scores, released by Zhejiang University and its hospital.

**5. Data access**
Downloaded and opened it. I have seen the actual rows/files. (Tick this after opening the files yourself.)

**6. Closest 3 papers**
1. Kobayashi et al., 2026 (preprint), https://doi.org/10.64898/2026.09.03.26362168. Combined chest X-rays with age and sex to screen for osteoporosis.
2. Areewattana et al., 2026, https://eprints.gla.ac.uk/393403/. Estimated bone density from hip X-rays, then used rules to name the category.
3. Shi et al., 2025, https://doi.org/10.1145/3746027.3758282. Released the LUMOS dataset.

**7. What you would do differently**
Kobayashi et al. let one model learn from the X-ray and patient data together. We would add the OSTA rule for age and weight as clear logic, and explain cases where the X-ray and the rule disagree.

**8. Simplest baseline**
Majority class, the OSTA score alone, and an image-only ResNet.

**9. Biggest risk**
Data: 803 patients from one hospital group may be too few for three classes. If this happens, we will use two classes (osteoporosis / not) and a small pretrained model.
