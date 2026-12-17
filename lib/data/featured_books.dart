import 'books.dart';

/// Featured reference & NAVLE books — original offline study editions
/// (Comprehensive original summaries; full copyrighted texts are not reproduced.)
const List<VetBook> kFeaturedBooks = [
  // ============1 ============
  VetBook(
    id: 'cvadvc',
    title: 'Clinical Veterinary Advisor: Dogs and Cats',
    titleEn: 'Clinical Veterinary Advisor: Dogs and Cats',
    subtitle: 'Côté — Original Offline Study Edition',
    subtitleEn: 'Côté — Original Offline Study Edition',
    cover: 'assets/img/book_pets.png',
    chapters: [
      BookChapter(
        title: 'How this book is organized',
        paragraphs: [
          'Côté\'s Clinical Veterinary Advisor is built around the way clinicians actually work: a presenting complaint leads to a list of differential diagnoses, then to diagnostic plans, and finally to treatment protocols. This offline edition mirrors that workflow in condensed form.',
          'Each body system chapter follows the same pattern: common presenting signs, the ranked differential list, the minimum diagnostic database (bloodwork, imaging, cytology), and step-wise therapy with drug choices and doses.',
          'The book is famous for its "client handout" approach — every condition comes with owner instructions. In practice, communicate the same three things: what the disease does, what treatment involves, and when to re-check.',
        ],
      ),
      BookChapter(
        title: 'Gastrointestinal presenting complaints',
        paragraphs: [
          'Vomiting algorithm: first rule out foreign body, GDV, and pancreatitis, then decide medical vs surgical. Persistent vomiting with pain or a distended stomach is surgical until proven otherwise.',
          'Diarrhea workup starts with a fecal float + Giardia test, diet history, and deworming trial. Chronic diarrhea (>3 weeks) needs a hydrolyzed-protein or limited-ingredient diet trial for 8-12 weeks before advanced tests.',
          'Anorexia lasting more than 24 hours in a cat risks hepatic lipidosis — assisted feeding is treatment, not optional support. In rabbits, 24 hours without food is a GI-stasis emergency.',
        ],
      ),
      BookChapter(
        title: 'Dermatologic pattern recognition',
        paragraphs: [
          'The dermatology triad: pruritus with no lesions (allergy), pruritus with lesions (infection/parasites), and non-pruritic lesions (endocrine/neoplastic). Skin scraping under oil, cytology (impression smear), and fungal culture cover most cases.',
          'Pyoderma: superficial vs deep — deep needs 3-4 weeks of antibiotics based on culture, not10 days. Recurrent pyoderma always re-evaluates for allergy or ectoparasites.',
          'Atopic dermatitis is a diagnosis of exclusion supported by history (seasonality, age of onset) and response to therapy — intradermal or serum IgE testing identifies allergens for immunotherapy.',
        ],
      ),
      BookChapter(
        title: 'Emergency & critical care essentials',
        paragraphs: [
          'The triage priorities: airway, breathing, circulation — then pain, temperature, and glucose. Shock = tachycardia, weak pulses, prolonged CRT, pale mucous membranes; treatment is isotonic fluids boluses plus warmth.',
          'GDV: decompress (trocar or gastric tube), stabilize with fluids, then gastropexy. Bloat without torsion still recurs — surgery is the only definitive prevention.',
          'Toxins: identify substance, amount, and time. Decontaminate (emesis only if <2h and alert; activated charcoal <1h), then antidote or support. Keep the container for the vet.',
        ],
      ),
    ],
  ),

  // ============2 ============
  VetBook(
    id: 'saunders_navle',
    title: 'Saunders Comprehensive Review for the NAVLE',
    titleEn: 'Saunders Comprehensive Review for the NAVLE',
    subtitle: 'Schenck — Original Offline Study Edition',
    subtitleEn: 'Schenck — Original Offline Study Edition',
    cover: 'assets/img/book_drugs.png',
    chapters: [
      BookChapter(
        title: 'Exam structure & study strategy',
        paragraphs: [
          'The NAVLE tests competency across species and systems using clinical vignettes: a short case stem followed by questions on diagnosis, diagnostics, treatment, and prevention. The blueprint covers canine, feline, equine, ruminant/swine, avian/exotic, and public health.',
          'Effective review moves from systems (cardiology, GI, neurology...) to species-specific differences, then to integrative practice questions under time pressure. Weak areas identified by practice scores should drive the next study block.',
          'High-yield habits: know normal vitals per species, first-line drugs and doses, vaccine schedules, withdrawal times, and zoonosis reporting rules — these appear repeatedly.',
        ],
      ),
      BookChapter(
        title: 'Systems high-yield facts',
        paragraphs: [
          'Cardiology: murmur grading, CHF drugs (pimobendan, ACE inhibitors, diuretics), arrhythmia first steps. Gastrointestinal: foreign body triage, pancreatitis markers (fPL/cPL), IBD vs lymphoma biopsy differences.',
          'Neurology: localize before you image — forebrain vs brainstem vs cerebellar vs spinal patterns; MRI is the gold standard but meningitis CSF analysis often comes first.',
          'Endocrinology: diabetes (insulin types, monitoring), Cushing\'s (low-dose dexamethasone suppression), hypothyroidism (TSH + free T4), feline hyperthyroidism (T4, methimazole, radioiodine).',
        ],
      ),
      BookChapter(
        title: 'Species-specific must-knows',
        paragraphs: [
          'Equine: colic triage and lavage, laminitis, influenza vaccine protocols, tetanus antitoxin. Ruminants: milk fever (calcium borogluconate IV), bloat, pregnancy toxemia, brucellosis control.',
          'Swine: PRRS and ASF recognition and reporting, erysipelas diamond lesions, farrowing management. Poultry: Newcastle vs IBD vs infectious bronchitis vaccination programs, coccidiosis prevention.',
          'Exotics: rabbit GI stasis and dental disease, guinea pig vitamin C, psittacosis (doxycycline + reporting), reptile UV/heat gradients and metabolic bone disease.',
        ],
      ),
      BookChapter(
        title: 'Public health & pharmacology core',
        paragraphs: [
          'Zoonoses to know cold: rabies post-exposure protocol (days0/3/7/14), brucellosis, salmonellosis, toxoplasmosis in pregnancy, leptospirosis, psittacosis, ringworm, and cryptosporidiosis.',
          'Pharmacology core: dose calculation by weight, route selection, beta-lactams vs fluoroquinolones vs tetracyclines risks (cartilage, teeth), NSAID species rules (no cats, careful in dehydrated patients), withdrawal times in food animals.',
          'Ethics and law: informed consent, controlled-substance records, mandatory disease reporting, and professional referral boundaries. When in doubt, document everything and involve a specialist.',
        ],
      ),
    ],
  ),

  // ============3 ============
  VetBook(
    id: 'fiveminute',
    title: 'Blackwell\'s Five-Minute Veterinary Consult',
    titleEn: 'Blackwell\'s Five-Minute Veterinary Consult: Canine & Feline',
    subtitle: 'Tilley & Smith — Original Offline Study Edition',
    subtitleEn: 'Tilley & Smith — Original Offline Study Edition',
    cover: 'assets/img/book_pets.png',
    chapters: [
      BookChapter(
        title: 'The "five-minute" consultation model',
        paragraphs: [
          'The Five-Minute Consult is organized alphabetically by condition, each entry giving you: signalment, presenting complaint, diagnostic approach, treatment, medications, client education, and follow-up — all on one spread.',
          'Its power is speed during a busy clinic: confirm the diagnosis you suspect, check the first-line drug and dose, grab the client instructions, and move on. This offline edition keeps that structure in condensed form.',
          'Use it as a decision checkpoint, not a deep reference: for complex cases the advisor-style books and full manuals still come first.',
        ],
      ),
      BookChapter(
        title: 'Canine quick entries (sample)',
        paragraphs: [
          'Atopic dermatitis: pruritus + recurrent skin/ear infections; diagnose by exclusion; manage with allergen avoidance, topical therapy, oclacitinib or lokivetmab, and consider immunotherapy.',
          'Gastric dilatation-volvulus: distended abdomen, unproductive retching — stabilize with IV fluids and decompression, then emergency surgery; post-op diet = small frequent meals.',
          'Hypothyroidism: middle-aged dog with weight gain, lethargy, symmetric alopecia; confirm with free T4 + TSH; lifelong levothyroxine; recheck at 4-6 weeks then every6 months.',
        ],
      ),
      BookChapter(
        title: 'Feline quick entries (sample)',
        paragraphs: [
          'Chronic kidney disease: weight loss, polyuria/polydipsia, poor coat; IRIS staging with creatinine, SDMA, UPC; phosphorus binders, renal diet, subcutaneous fluids as needed, anti-nausea support.',
          'Hyperthyroidism: weight loss with polyphagia, tachycardia, goiter; confirm free T4; options = methimazole, radioiodine, surgery; baseline blood pressure and urinalysis before treatment.',
          'Lower urinary tract disease: straining, hematuria, frequent urination — rule out obstruction first in males (fatal in24h), then manage stress (indoor enrichment, water, diet) and rule out stones with imaging.',
        ],
      ),
      BookChapter(
        title: 'Client communication templates',
        paragraphs: [
          'Every consultation ends with three take-aways: diagnosis in one sentence, plan in two steps (now / at re-check), and red flags that bring the pet back immediately.',
          'Cost transparency up front prevents half-finished treatments — offer staged plans (diagnostic stage, treatment stage, maintenance stage).',
          'Document what the owner reported, what you found, what was decided, and what was declined. Good records are clinical care and legal protection at once.',
        ],
      ),
    ],
  ),

  // ============4 ============
  VetBook(
    id: 'merck_manual',
    title: 'The Merck Veterinary Manual',
    titleEn: 'The Merck Veterinary Manual',
    subtitle: 'Original Offline Study Edition',
    subtitleEn: 'Original Offline Study Edition',
    cover: 'assets/img/book_radiology.png',
    chapters: [
      BookChapter(
        title: 'What the Manual covers',
        paragraphs: [
          'The Merck Veterinary Manual is the broadest single-volume reference in the profession: diseases of every major species organized by body system, plus public health, toxicology, and pharmacology chapters.',
          'Its strength is breadth and consistency — every topic gives definition, etiology, clinical signs, diagnosis, treatment, and prevention in the same layout, making cross-species comparison easy.',
          'In the field, use it to confirm standard protocols and species differences before deviating from routine practice.',
        ],
      ),
      BookChapter(
        title: 'Infectious diseases core',
        paragraphs: [
          'Bacterial diseases: anthrax (report, no autopsy), brucellosis (zoonotic, control programs), leptospirosis (vaccine + hygiene), mastitis (culture-guided therapy), and salmonellosis (food safety).',
          'Viral diseases: rabies (post-exposure rules), FMD and sheep pox (national campaigns), canine distemper/parvo (vaccination cores), feline panleukopenia, avian influenza (report immediately), and PRRS/ASF in swine.',
          'Fungal and parasitic: dermatophytosis, aspergillosis, internal parasites by species, ectoparasite control programs, and antifungal/antiparasitic drug choices with safety notes.',
        ],
      ),
      BookChapter(
        title: 'Toxicology quick reference',
        paragraphs: [
          'Food toxicoses: chocolate (theobromine), grapes/raisins (kidney failure), xylitol (hypoglycemia/liver), onions/Heinz-body anemia, macadamia nuts, and mycotoxins in stored feed.',
          'Plant toxicoses: lilies (cats, renal), sago palm, azalea, castor bean, and toxic forage plants for livestock. Metal/chemical: lead, zinc, organophosphates, ethylene glycol, and rodenticides.',
          'Approach: stabilize first (airway, fluids, glucose), then decontaminate, then specific antidote if it exists (atropine for organophosphates, methanol/ethanol or fomepizole for ethylene glycol, N-acetylcysteine for acetaminophen).',
        ],
      ),
      BookChapter(
        title: 'Pharmacology & anesthesia principles',
        paragraphs: [
          'Species differences dominate: cats lack glucuronidation (paracetamol lethal), ruminants are sensitive to many CNS drugs, horses get colic from oral antibiotics disrupting flora, and birds have unique drug sensitivities.',
          'Anesthetic planning: pre-op exam and fasting, premedication to reduce stress and pain, induction, maintenance with monitoring (SpO2, ETCO2, temperature, reflexes), and a warming, quiet recovery.',
          'Fluid therapy math: maintenance ~2-3 ml/kg/h for dogs/cats, deficit replacement over24h, and reassess hydration, urine output and electrolytes constantly.',
        ],
      ),
    ],
  ),

  // ============5 ============
  VetBook(
    id: 'tschauners',
    title: 'Tschauner\'s Guide to Small Animal Clinics',
    titleEn: 'Tschauner\'s Guide to Small Animal Clinics',
    subtitle: 'Pasquini — Original Offline Study Edition',
    subtitleEn: 'Pasquini — Original Offline Study Edition',
    cover: 'assets/img/book_emergency.png',
    chapters: [
      BookChapter(
        title: 'Clinical case approach',
        paragraphs: [
          'Tschauner\'s guide teaches the clinic-floor method: take the history, list differentials, choose the smallest set of tests that separates them, treat the most likely, and re-examine within48-72 hours.',
          'The classic "student\'s guide" family of books (bovine, equine, small animal) trains pattern recognition through case workups — this edition condenses that method for dogs and cats.',
          'Every case ends with three questions: What is the most likely diagnosis? What would change my mind? What is the owner capable of doing at home?',
        ],
      ),
      BookChapter(
        title: 'Common small animal case templates',
        paragraphs: [
          'Lethargy + anorexia: temp, mucous membranes, CRT, pain survey, then CBC/chem/urinalysis. Priorities: infection, metabolic disease (renal, hepatic, diabetic), neoplasia, and pain.',
          'Chronic cough: differentiate cardiac vs pulmonary — radiographs first, echocardiography if cardiomegaly or crackles; tracheal collapse vs bronchitis vs pneumonia patterns.',
          'Pruritic dog: parasites (flea combs, skin scrapes) → pyoderma cytology → allergy trial. Ear cytology with every otitis case — bacteria and yeast need different drops.',
        ],
      ),
      BookChapter(
        title: 'Minor procedures done right',
        paragraphs: [
          'Cystocentesis: needle at the umbilical line into the ventral bladder — clean midline, quick stick, avoids vaginal contamination in females.',
          'Ear cleaning and cytology: swab with a cotton-tipped applicator, roll on a slide, stain (Diff-Quik), read at100x — the result changes the first prescription.',
          'Wound management: clip wide, lavage with sterile saline, remove debris, decide closure vs second intention, place drains for dead space, and re-check in2 days.',
        ],
      ),
      BookChapter(
        title: 'When to refer',
        paragraphs: [
          'Refer early for: spinal cord signs worsening despite therapy, airway obstruction, non-resolving foreign bodies, complicated dystocia, uncontrolled seizures, and any case where the owner\'s budget exceeds what diagnostics can resolve at your clinic.',
          'Stabilize before transfer: oxygen, IV fluids, temperature control, pain relief, and a written summary of findings, drugs given (with doses), and times.',
          'Follow-up closes the loop: call the owner after referral to confirm arrival — continuity of care is the hallmark of a good practice.',
        ],
      ),
    ],
  ),
];
