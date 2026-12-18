class LeafCondition {
  const LeafCondition(
    this.name,
    this.asset,
    this.description,
    this.cause,
    this.symptoms,
    this.prevention,
    this.treatment,
  );
  final String name, asset, description, cause, symptoms, prevention, treatment;
  String get image => 'assets/daun/$asset.jpg';
}

// Urutan indeks harus sama dengan class_names pada notebook pelatihan.
const conditions = <LeafCondition>[
  LeafCondition(
    'Anthracnose',
    'anthracnose',
    'Antraknosa',
    'Infeksi jamur, umumnya Colletotrichum spp.',
    'Bercak gelap atau jaringan mati pada daun; bercak dapat menyatu dan daun dapat menggulung.',
    'Jaga sirkulasi udara dan kurangi kelembapan berlebih pada tajuk.',
    'Singkirkan bagian yang terserang jika sesuai. Konsultasikan pengendalian jamur dengan petugas pertanian.',
  ),
  LeafCondition(
    'Bacterial Canker',
    'bacterial_canker',
    'Kanker bakteri',
    'Infeksi bakteri pada jaringan tanaman.',
    'Bercak menyerupai jaringan basah yang berkembang menjadi lesi.',
    'Jaga kebersihan alat pangkas dan hindari melukai daun.',
    'Pisahkan bagian terserang dan konsultasikan pengendalian bakteri dengan petugas pertanian.',
  ),
  LeafCondition(
    'Cutting Weevil',
    'cutting_weevil',
    'Gangguan hama pemotong daun',
    'Aktivitas hama pemotong daun.',
    'Bagian daun terpotong seperti bekas gunting sehingga bentuk daun tidak utuh.',
    'Periksa tunas dan daun muda secara rutin.',
    'Amati keberadaan hama dan konsultasikan pengendalian hama terpadu jika serangan berlanjut.',
  ),
  LeafCondition(
    'Die Back',
    'die_back',
    'Mati pucuk',
    'Gangguan pada ranting; penyebab spesifik perlu pemeriksaan langsung.',
    'Ranting mengering dari ujung ke pangkal; daun kecokelatan, kering, dan dapat gugur.',
    'Jaga kondisi tanaman, sanitasi kebun, dan kebersihan alat pangkas.',
    'Periksa ranting terdampak. Mintalah petugas pertanian menentukan penyebab sebelum melakukan pengendalian.',
  ),
  LeafCondition(
    'Gall Midge',
    'gall_midge',
    'Gangguan hama pembentuk puru',
    'Serangan hama gall midge pada daun.',
    'Benjolan kecil pada permukaan daun; serangan berat dapat menyebabkan kerusakan dan kerontokan.',
    'Lakukan pemantauan daun muda dan kebersihan sekitar tanaman.',
    'Pantau tingkat serangan dan konsultasikan pengendalian hama terpadu.',
  ),
  LeafCondition(
    'Healthy',
    'healthy',
    'Daun sehat',
    'Tidak ada gejala gangguan dari kelas yang dikenali model pada citra ini.',
    'Daun tampak sehat secara visual; hasil model bukan jaminan tanaman bebas penyakit.',
    'Pertahankan perawatan, penyiraman yang sesuai, dan pemantauan rutin.',
    'Tidak diperlukan tindakan khusus berdasarkan prediksi ini. Periksa kembali jika muncul gejala.',
  ),
  LeafCondition(
    'Powdery Mildew',
    'powdery_mildew',
    'Embun tepung',
    'Infeksi jamur penyebab embun tepung.',
    'Lapisan putih menyerupai tepung pada permukaan daun.',
    'Jaga sirkulasi udara dan lakukan pemantauan tanaman secara teratur.',
    'Periksa bagian terdampak dan konsultasikan pengendalian jamur yang sesuai.',
  ),
  LeafCondition(
    'Sooty Mould',
    'sooty_mould',
    'Jamur jelaga',
    'Jamur yang tumbuh pada cairan manis (honeydew) yang dihasilkan serangga.',
    'Lapisan hitam menyerupai jelaga pada permukaan daun.',
    'Pantau serangga penghasil honeydew dan jaga kebersihan tajuk.',
    'Periksa sumber honeydew dan konsultasikan pengendalian serangga penyebabnya.',
  ),
];
