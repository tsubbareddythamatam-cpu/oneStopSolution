import { createContext, useContext, useEffect, useState, type FormEvent, type ReactNode } from 'react'
import { BrowserRouter, Link, NavLink, Route, Routes, useLocation, useNavigate, useParams, useSearchParams } from 'react-router-dom'
import { Stethoscope, Hospital, FlaskConical, HeartPulse, Globe2, ShieldCheck, FileText, Activity, ScanLine, ShoppingCart, Trash2, Menu, X } from 'lucide-react'
import './App.css'

type Doctor = { id: string; displayName: string; specialty: string; city: string; consultationFee: number; verificationStatus: string }
type Service = { id: string; category: string; name: string; description: string; amount: number }
type DiagnosticTest = { id: string; slug: string; name: string; category: string; categories: string[]; providerName: string; city: string; preparation: string | null; amount: number; currency: string; collectionModes: string | null; sourceUrl: string | null }
type CheckupPackage = { id: string; slug: string; name: string; parametersCount: number; includesRadiology: boolean; includesLaboratory: boolean; listPrice: number; offerPrice: number; currency: string }
type CartItem = { id: string; slug: string; name: string; amount: number; currency: string; kind?: 'test' | 'package'; categories?: string[] }

const CartContext = createContext<{items:CartItem[];add:(item:CartItem)=>void;remove:(id:string)=>void;clear:()=>void}|null>(null)

function CartProvider({children}:{children:ReactNode}) {
  const [items,setItems] = useState<CartItem[]>(()=>{
    try {
      const saved=localStorage.getItem('onestopsolution-cart')
      return saved ? JSON.parse(saved) as CartItem[] : []
    } catch {
      return []
    }
  })
  useEffect(()=>{localStorage.setItem('onestopsolution-cart',JSON.stringify(items))},[items])
  const add=(item:CartItem)=>setItems(current=>current.some(existing=>existing.id===item.id)?current:[...current,item])
  const remove=(id:string)=>setItems(current=>current.filter(item=>item.id!==id))
  const clear=()=>setItems([])
  return <CartContext.Provider value={{items,add,remove,clear}}>{children}</CartContext.Provider>
}

function useCart() {
  const cart=useContext(CartContext)
  if(!cart) throw new Error('Cart must be used within CartProvider')
  return cart
}

const API = import.meta.env.VITE_API_URL ?? 'http://localhost:8080/api/v1'
const GOOGLE_AUTH_URL = import.meta.env.VITE_GOOGLE_AUTH_URL ?? 'http://localhost:8080/oauth2/authorization/google'
const SESSION_KEY = 'onestopsolution-session'
function saveSession(data: unknown) {
  localStorage.setItem(SESSION_KEY, JSON.stringify(data))
  window.dispatchEvent(new Event('onestop-auth'))
}
function clearSession() {
  localStorage.removeItem(SESSION_KEY)
  window.dispatchEvent(new Event('onestop-auth'))
}
function hasValidSession() {
  try {
    const raw=localStorage.getItem(SESSION_KEY)
    if(!raw) return false
    const data=JSON.parse(raw) as {expiresAt?:string}
    if(data.expiresAt && new Date(data.expiresAt).getTime()<=Date.now()){localStorage.removeItem(SESSION_KEY);return false}
    return true
  } catch { localStorage.removeItem(SESSION_KEY); return false }
}
const testCategories = ['Diabetes','Heart','Pregnancy','Kidney','Thyroid','Cancer','Liver','Breast','COVID','Vitamins','Prostate','Tuberculosis (TB)','Fertility','Anemia','Bone','Lungs','Gastro','Fever','Cervix','Allergy','Autoimmune Disorders']
const popularTests = ['Fasting Plasma Glucose','Complete Blood Picture (CBP)','Creatinine','Post Lunch Glucose','Glycated Hemoglobin (HbA1c)','Thyroid Profile','Lipid Profile','Complete Urine Examination (CUE)','Liver Function Test (LFT-A)','Thyroid Stimulating Hormone (TSH)- Ultrasensitive','Free T4 (FT4)','T4 Total','Free T3 (FT3)','Anti TPO/A-TPO (Thyroid Peroxidase Antibody) / Anti-Microsomal Antibody','Parathyroid Hormone (iPTH)','Anti TG/ATG (Anti Thyroglobulin Antibody)','Anti Thyroid Antibodies','Thyroglobulin','Erythrocyte Sedimentation Rate (ESR)','Urea','Uric Acid','Random Plasma Glucose','C-Reactive Protein (CRP)','Vitamin B12','Electrolytes','Calcium','Vitamin D Total','Haemogram','SGPT/ALT (Alanine Transaminase)','Hepatitis B Surface Antigen - Automated','Hepatitis C Virus Antibodies - Automated','Bilirubin','SGOT/AST (Aspartate Transaminase)','Liver Basic Profile (Autoimmune)','HBS Ag - Hepatitis B Surface Antigen - Rapid','HCV - Hepatitis C Virus Antibodies - Rapid','Alkaline Phosphatase (ALP)','Bile Salts & Bile Pigments - Urine','Hepatitis B Virus (HBV) PCR - Quantitative','Protein A/G Ratio','Hepatitis B Envelope Antigen','AMA with Dilutions','Free Androgen Index (FAI)','Globulin','Hepatitis B Virus (HBV) PCR - Qualitative','Hepatitis C Virus (HCV) PCR - Qualitative','Hepatitis E Virus Antibodies - IgM','Soluble Liver Antigen (SLA)','Post Breakfast Glucose','Insulin (Fasting)','C-Peptide (Random)','24 Hours Urinary Microalbumin','A1C Derived Average Glucose (ADAG)','Acetone / Ketone Bodies - Urine','HOMA Index (HOMA IR)','Insulin (3 Samples with Glucose)','Insulin (5 Samples with Glucose)','Insulin (Post Prandial)','Insulin (Random)','Beta HCG','Urine for hCG (Pregnancy Test)','Inhibin-A','Ferritin','SARS-CoV-2 IgG (Neutralizing Antibodies)-Quantitative','Prostate Specific Antigen (PSA) - Total','Prostate Specific Antigen (PSA) - Free PSA','PSA with Free PSA Ratio']
const categoryIllustrations: Record<string, ReactNode> = {
  Diabetes: '🩸',
  Heart: '🫀',
  Pregnancy: '🤰',
  Kidney: <img className="medical-category-icon" src="/images/kidney-icon.svg" alt="" />,
  Thyroid: '🦋',
  Cancer: '🎗️',
  Liver: <img className="medical-category-icon" src="/images/liver-icon.svg" alt="" />,
  Breast: '🎀',
  COVID: '🦠',
  Vitamins: '🍊',
  Prostate: '🩺',
  'Tuberculosis (TB)': '🫁',
  Fertility: '👶',
  Anemia: '🩸',
  Bone: '🦴',
  Lungs: '🫁',
  Gastro: '🧬',
  Fever: '🌡️',
  Cervix: '🌸',
  Allergy: '🤧',
  'Autoimmune Disorders': '🛡️',
}
const specialtyIllustrations: Record<string, ReactNode> = {
  Cardiology: categoryIllustrations.Heart,
  Orthopaedics: '🦵',
  Neurology: '🧠',
  Dermatology: '🧴',
  Pediatrics: '👶',
  Gynecology: categoryIllustrations.Pregnancy,
  Ophthalmology: '👁️',
  ENT: '👂',
  Gastroenterology: categoryIllustrations.Gastro,
  Endocrinology: categoryIllustrations.Thyroid,
  Pulmonology: categoryIllustrations.Lungs,
  Oncology: categoryIllustrations.Cancer,
  Nephrology: categoryIllustrations.Kidney,
  Psychiatry: '🧠',
  'General Medicine': '🩺',
}
const additionalPopularTests = [
  'Vitamin D Total (D2+D3)','24 Hours Urinary Free Light Chains Kappa and Lambda',
  '24 Hours Urinary Phosphorous','P1NP (Procollagen Type 1 Amino Terminal Propeptide)',
  'Amylase','Cholesterol Total','Creatine Kinase (CPK)','Homocysteine',
  'High Sensitive C-Reactive Protein (hs-CRP)','Triglycerides',
  'Troponin I High Sensitivity (TNIH) - Quantitative','Troponin T - Quantitative',
  'Angiotensin Converting Enzyme (ACE)','Homocysteine - Plasma',
  'Troponin T - Qualitative','Apolipoprotein B (Apo B)','Apolipoprotein A1 (Apo A1)',
  'Cholesterol HDL','Cholesterol LDL Direct','Lipoprotein - a (LP-a)','VLDL Cholesterol',
  'HIV 1 & 2 Antibodies - Automated','Rheumatoid Factor (RA Factor)',
  'HIV 1 & 2 Antibodies - Rapid','ANA - IFA','ANA Basic Profile',
  'ANCA (p-ANCA & c-ANCA)','Immunoglobulin G (IgG)','Immunoglobulin A (IgA)',
  'ASMA (Anti Smooth Muscle Antibody) - IFA','Immunoglobulin M (IgM)',
  'Immunoglobulin IgA, IgM & IgG','AMA (Anti Mitochondrial Antibodies)',
  'AMA M2 (Anti Mitochondrial Antibodies)','ANA Extended Profile','Anti LKM (Blot)',
  'Anti LKM (ELISA)','Anti Nucleosomes','Anti Proteinase 3 (PR3) - Line Immunoassay',
  'Anti Smith (Sm)','Anti dsDNA (ELISA)','Anti dsDNA (IFA)','ASMA with Dilutions',
  'Centromere B Immunoblot Assay','DFS70','Gastric Profile (Autoimmune)','GBM',
  'Gliadin IgA','Gliadin IgG','Histones','HLA B27 - Flow Cytometry',
  'Intrinsic Factor - IgA','Jo-1','LC-1','PCNA','PM-Scl100','Ribosomal P-Protein',
  'SCL-70','SS-A (Ro-60)','SS-B/LA','cANCA','nRNP/Sm','pANCA','tTG (IgA) ELISA',
  'tTG (IgG) Immunoblot Assay','Culture and Sensitivity (Automated) - Urine',
  'Blood Urea Nitrogen (BUN)','Urine Protein Creatinine Ratio Spot',
  'Creatinine Spot - Urine','24 Hours Urinary Calcium','24 Hours Urinary Creatinine',
  '24 Hours Urinary Creatinine Clearance','24 Hours Urinary Electrolytes',
  '24 Hours Urinary Magnesium','24 Hours Urinary Urea Nitrogen',
  '24 Hours Urinary Uric Acid','Aldosterone/Renin Activity Ratio',
  'Bence Jones Protein (BJP) - Urine','Calcium Creatinine Ratio - Random Urine',
  'Chlorides Urine Spot','Chyle - Urine','Potassium - Urine','Sodium - Urine',
  'Urea Urine (Spot)','Uric Acid Spot - Urine','Bone Marrow Reporting',
  'CLL/CLPD (Chronic Lymphoproliferative Disorder) - Advanced Panel',
  'CLL/CLPD (Chronic Lymphoproliferative Disorder) - Basic Panel',
  'Flow Cytometry CD20 Count',
  'Kappa & Lambda Light Chains (Cytoplasmic) - Flow Cytometry - WB EDTA',
  'Kappa & Lambda Light Chains (Surface) - Flow Cytometry - WB EDTA',
  'Sputum for AFB (Day 1)',
  'Automated Mycobacterial / TB Culture - Sputum (1st Hour)',
  'Automated Mycobacterial / TB Culture - Sputum (2nd Hour)',
  'Automated Mycobacterial / TB Culture - Sputum (3rd Hour)',
  'Automated Mycobacterial / TB Culture - Sputum (Day 1)',
  'Automated Mycobacterial / TB Culture - Sputum (Day 2)',
  'Automated Mycobacterial / TB Culture - Sputum (Day 3)',
  'GeneXpert MTB/RIF PCR - Urine','MTB and NTM PCR - Sputum','MTB and NTM PCR - Urine',
  'Smear for AFB / Ziehl-Neelsen Stain - Stool',
  'Smear for AFB / Ziehl-Neelsen Stain - Urine',
  'Smear for AFB / Ziehl-Neelsen Stain - Urine Day 1',
  'Smear for AFB / Ziehl-Neelsen Stain - Urine Day 2',
  'Smear for AFB / Ziehl-Neelsen Stain - Urine Day 3','Sputum for AFB (Day 2)',
  'Iron','Total Iron Binding Capacity (TIBC)','Abnormal Haemoglobin Study',
  'Peripheral Smear','Reticulocyte Count','Acute Leukemia - Advanced Panel',
  'Acute Leukemia - Basic Panel','MCH','MCHC','MCV',
  'Packed Cell Volume (PCV) / Hematocrit (HCT)','RBC Count',
  'RBC Indices (MCV, MCH, MCHC)','Red Cell Distribution Width (RDW)',
  'RH-Antibody Titre','Sickle Cell Test','Dengue NS1 Antigen - ELISA',
  'Malaria Parasite (Smear)','Malaria Parasite F & V (Rapid)',
  'Malaria Parasite (QBC)','Dengue NS1 Antigen - Spot'
]
const radiologyServices = [
  {slug:'mri-3t',name:'MRI-3T',description:'High-precision imaging with a 3 Tesla MRI scanner gives radiologists a detailed foundation for identifying abnormalities.'},
  {slug:'x-ray',name:'X-Ray',description:'A fast, non-invasive imaging service for assessing pain, injuries and routine check-ups.'},
  {slug:'ultrasound',name:'Ultrasound',description:'A safe, non-invasive way to view internal structures in real time using ultrasound imaging.'},
  {slug:'nuclear-medicine',name:'Nuclear Medicine',description:'Specialized imaging that uses radiopharmaceuticals to help diagnose and treat a range of conditions.'},
  {slug:'cardiology',name:'Cardiology',description:'Diagnostic services focused on the heart and blood vessels.'},
  {slug:'ct-scan',name:'CT Scan',description:'Non-invasive cross-sectional imaging of body tissues, including cardiac, abdominal and brain scans.'},
  {slug:'neurology',name:'Neurology',description:'Specialist services for disorders of the brain, spinal cord, peripheral nerves and muscles.'},
  {slug:'pet-ct',name:'PET CT',description:'Advanced imaging combining metabolic information with anatomical imaging.'},
  {slug:'mri-scan',name:'MRI Scan',description:'High-resolution imaging of internal structures to support diagnostic assessment.'},
  {slug:'gastroenterology',name:'Gastroenterology',description:'Services focused on conditions affecting the gastrointestinal tract, liver, gallbladder and pancreas.'},
]

const formatINR=(amount:number)=>new Intl.NumberFormat('en-IN',{style:'currency',currency:'INR',maximumFractionDigits:0}).format(amount)

function Header() {
  const {items}=useCart()
  const navigate=useNavigate()
  const [menuOpen,setMenuOpen]=useState(false)
  const [signedIn,setSignedIn]=useState(()=>hasValidSession())
  useEffect(()=>{
    const sync=()=>setSignedIn(hasValidSession())
    window.addEventListener('onestop-auth',sync)
    window.addEventListener('storage',sync)
    return ()=>{window.removeEventListener('onestop-auth',sync);window.removeEventListener('storage',sync)}
  },[])
  const navClass=({isActive}:{isActive:boolean})=>isActive?'nav-active':undefined
  return (
    <header className="header">
      <Link className="brand" to="/" aria-label="OneStopSolution home">
        <img src="/logo.webp" alt="OneStopSolution" width="36" height="36" style={{borderRadius:10}}/>
        <span>One<span>Stop</span>Solution</span>
      </Link>
      <button className="menu-button" type="button" aria-label={menuOpen?'Close menu':'Open menu'} aria-expanded={menuOpen} onClick={()=>setMenuOpen(!menuOpen)}>{menuOpen?<X size={22}/>:<Menu size={22}/>}</button>
      <nav className={menuOpen?'nav-open':''} aria-label="Primary navigation" onClick={()=>setMenuOpen(false)}>
        <NavLink className={navClass} to="/home-care">Home Care</NavLink>
        <NavLink className={navClass} to="/doctors">Doctors</NavLink>
        <NavLink className={navClass} to="/hospitals">Hospitals</NavLink>
        <NavLink className={navClass} to="/diagnostics">Diagnostics</NavLink>
        <NavLink className={navClass} to="/radiology">Radiology</NavLink>
        <NavLink className={navClass} to="/health-checkups">Health checks</NavLink>
        
      </nav>
      <div className="header-actions">{signedIn?<><Link className="login-link" to="/patient/dashboard">My account</Link><button className="login-link" type="button" onClick={()=>{clearSession();navigate("/")}}>Sign out</button></>:<Link className="login-link" to="/login">Sign in</Link>}<Link className="cart-action" to="/cart" aria-label={`Cart, ${items.length} ${items.length===1?'item':'items'}`}><ShoppingCart size={19}/>{items.length>0&&<span className="cart-count">{items.length}</span>}</Link><Link className="button small" to="/bookings/new">Book a service</Link></div>
    </header>
  )
}

function Footer() {
  return <footer><strong>OneStopSolution</strong><p>Complete healthcare. All in one place.</p><nav className="footer-links" aria-label="Footer"><Link to="/doctors">Doctors</Link><Link to="/diagnostics">Diagnostics</Link><Link to="/health-checkups">Health checks</Link><Link to="/home-care">Home Care</Link><Link to="/cart">Cart</Link><Link to="/hospitals">Hospitals</Link><Link to="/radiology">Radiology</Link><Link to="/international-patients">International</Link><Link to="/login">Sign in</Link><Link to="/privacy">Privacy</Link><Link to="/terms">Terms</Link><Link to="/refund">Refund & cancellation</Link><Link to="/contact">Contact</Link></nav><p className="emergency">Not an emergency service. Call local emergency services for urgent medical help.</p></footer>
}

function Home() {
  return (
    <>
      <section className="hero-section">
        <div>
          <span className="eyebrow">Healthcare, simplified</span>
          <h1>Right care.<br /><em>Right where you need it.</em></h1>
          <p>Find doctors, diagnostics and home-care services across Hyderabad — simple, clear and in one place.</p>
          <div className="actions"><Link className="button" to="/doctors">Find a doctor</Link><Link className="button secondary" to="/home-care">Explore home care</Link></div>
        </div>
        <div className="care-visual hero-image-collage" aria-label="Doctor, hospital and diagnostic laboratory services">
          <div className="hero-doctor-frame"><img className="hero-doctor-image" src="/images/doctor-care.jpg" alt="Doctor ready to provide care" /></div>
          <div className="hero-image-card hero-hospital-card">
            <img src="/images/hospital-care.jpg" alt="" />
            <span className="hero-image-label"><Hospital size={15}/><strong>Hospitals & care</strong></span>
          </div>
          <div className="hero-image-card hero-lab-card">
            <img src="/images/diagnostic-lab.jpg" alt="" />
            <span className="hero-image-label"><FlaskConical size={15}/><strong>Tests & diagnostics</strong></span>
          </div>
          <div className="hero-image-badge"><HeartPulse size={17}/><span><strong>Care that connects</strong><small>All in one place</small></span></div>
        </div>
      </section>
      <section className="service-grid" aria-label="Healthcare services">
        {[['Doctors','Verified specialists','/doctors',<Stethoscope />],['Hospitals','Treatment & facilities','/hospitals',<Hospital />],['Diagnostics','Tests & home collection','/diagnostics',<FlaskConical />],['Radiology','Imaging services','/radiology',<ScanLine />],['Home Care','Nursing & recovery','/home-care',<HeartPulse />],['International','Care coordination','/international-patients',<Globe2 />]].map(([title,caption,path,icon]) =>
          <Link className="service-card" to={String(path)} key={String(title)}><span>{icon}</span><strong>{title}</strong><small>{caption}</small></Link>)}
      </section>
      <section className="featured-care">
        <div className="section-heading">
          <span className="eyebrow">Care that comes to you</span>
          <h2>Healthcare, made easier</h2>
        </div>
        <div className="featured-grid">
          <Link className="featured-card featured-blood" to="/diagnostics">
            <span className="featured-icon"><FlaskConical /></span>
            <small>Convenient sample collection</small>
            <h3>Blood Tests @ Home</h3>
            <p>Home sample collection for supported lab tests</p>
            <span className="featured-link">Explore tests <span aria-hidden="true">→</span></span>
          </Link>
          <Link className="featured-card featured-diagnostics" to="/diagnostics">
            <span className="featured-icon"><HeartPulse /></span>
            <small>Diagnostics</small>
            <h3>Blood Tests and Scans</h3>
            <p>Compare tests, packages and prices before you book</p>
            <span className="featured-link">View diagnostics <span aria-hidden="true">→</span></span>
          </Link>
          <Link className="featured-card featured-checkup" to="/health-checkups">
            <span className="featured-icon"><ShieldCheck /></span>
            <small>Preventive care</small>
            <h3>Health Checkup Packages</h3>
            <p>Explore packages for routine and specialized checkups</p>
            <span className="featured-link">Browse health checks <span aria-hidden="true">→</span></span>
          </Link>
          <Link className="featured-card featured-consult" to="/doctors">
            <span className="featured-icon"><Stethoscope /></span>
            <small>Consultation</small>
            <h3>Doctor Consultations</h3>
            <p>From the comfort of your home</p>
            <span className="featured-link">Find a doctor <span aria-hidden="true">→</span></span>
          </Link>
          <Link className="featured-card featured-records" to="/patient/dashboard">
            <span className="featured-icon"><FileText /></span>
            <small>Your care, organized</small>
            <h3>Health Records</h3>
            <p>Keep reports and prescriptions together in your patient dashboard.</p>
            <span className="featured-link">View your records <span aria-hidden="true">→</span></span>
          </Link>
          <Link className="featured-card featured-followup" to="/patient/dashboard">
            <span className="featured-icon"><Activity /></span>
            <small>Ongoing support</small>
            <h3>Follow-up Care</h3>
            <p>Stay on track with follow-ups and coordinated care after a consultation.</p>
            <span className="featured-link">Explore patient care <span aria-hidden="true">→</span></span>
          </Link>
        </div>
      </section>
    </>
  )
}

function HealthCheckups() {
  const {items,add,remove}=useCart()
  const [packages,setPackages] = useState<CheckupPackage[]>([])
  const [query,setQuery] = useState('')
  const [loading,setLoading] = useState(true)
  const [error,setError] = useState('')
  useEffect(()=>{
    const controller=new AbortController()
    const params=new URLSearchParams()
    if(query.trim()) params.set('query',query.trim())
    setLoading(true)
    setError('')
    fetch(`${API}/health-checkup-packages?${params}`,{signal:controller.signal})
      .then(async response=>{
        if(!response.ok) throw new Error('Could not load health checkup packages.')
        return response.json() as Promise<CheckupPackage[]>
      })
      .then(setPackages)
      .catch(reason=>{
        if(!controller.signal.aborted) setError(reason instanceof Error?reason.message:'Could not load health checkup packages.')
      })
      .finally(()=>{if(!controller.signal.aborted)setLoading(false)})
    return ()=>controller.abort()
  },[query])

  return <main className="page">
    <div className="page-heading"><span className="eyebrow">Preventive care</span><h1>Health Checkup Packages</h1></div>
    <p className="catalogue-intro">Regular health checkups can help identify potential health concerns early. If you have symptoms or health questions, speak with a qualified healthcare professional.</p>
    <h2 className="subheading">Our Health Checkups</h2>
    <label className="test-search">Search packages<input value={query} onChange={event=>setQuery(event.target.value)} placeholder="Search health checkup packages" /></label>
    <p className="package-notice">Prices shown are indicative and based on supplied catalogue information. Package availability, price, included tests and booking are not yet confirmed with a provider.</p>
    {loading&&<p role="status">Loading health checkups…</p>}
    {error&&<p className="catalogue-error" role="alert">{error}</p>}
    {!loading&&!error&&packages.length===0&&<div className="empty-state">No matching packages found.</div>}
    {!loading&&!error&&packages.length>0&&<div className="package-grid">{packages.map(item=>{
      const discount=Math.round((item.listPrice-item.offerPrice)/item.listPrice*100)
      const formatPrice=(price:number)=>new Intl.NumberFormat('en-IN',{style:'currency',currency:item.currency,maximumFractionDigits:0}).format(price)
      return <article className="package-card" key={item.id}>
        <div className="package-card-top"><span className="package-icon"><HeartPulse /></span>{discount>0&&<span className="package-discount">{discount}% OFF</span>}</div>
        <h2>{item.name}</h2>
        <strong className="package-parameters">Parameters Covered {item.parametersCount}</strong>
        <p>Tests/Parameters</p>
        <div className="package-includes">{item.includesRadiology&&<span>Radiology Tests</span>}{item.includesLaboratory&&<span>Laboratory Tests</span>}</div>
        <div className="package-prices"><del>{formatPrice(item.listPrice)}</del><strong>{formatPrice(item.offerPrice)}</strong></div>
        <button className={`button small cart-add-button${items.some(cartItem=>cartItem.id===item.id)?' in-cart':''}`} type="button" aria-label={items.some(cartItem=>cartItem.id===item.id)?`Remove ${item.name} from cart`:`Add ${item.name} to cart`} onClick={()=>items.some(cartItem=>cartItem.id===item.id)?remove(item.id):add({id:item.id,slug:item.slug,name:item.name,amount:item.offerPrice,currency:item.currency,kind:'package',categories:['Health checkup package']})}><ShoppingCart size={15} aria-hidden="true"/>{items.some(cartItem=>cartItem.id===item.id)?'Remove':'Book'}</button>
      </article>
    })}</div>}
  </main>
}

function Doctors() {
  const [doctors,setDoctors] = useState<Doctor[]>([])
  const [specialty,setSpecialty] = useState('')
  const [city,setCity] = useState('Hyderabad')
  const [loading,setLoading]=useState(true)
  const [error,setError]=useState('')
  const [reload,setReload]=useState(0)
  useEffect(() => {
    const controller=new AbortController()
    const params = new URLSearchParams()
    if (specialty) params.set('specialty', specialty)
    if (city) params.set('city', city)
    setLoading(true); setError('')
    const timer=setTimeout(()=>{
      fetch(`${API}/doctors?${params}`,{signal:controller.signal})
        .then(r=>{if(!r.ok)throw new Error('Could not load doctors. Please try again.');return r.json()})
        .then(setDoctors)
        .catch(reason=>{if(!controller.signal.aborted)setError(reason instanceof Error?reason.message:'Could not load doctors.')})
        .finally(()=>{if(!controller.signal.aborted)setLoading(false)})
    },300)
    return ()=>{clearTimeout(timer);controller.abort()}
  }, [specialty,city,reload])
  return <main className="page"><div className="page-heading"><span className="eyebrow">Trusted specialists</span><h1>Find a doctor</h1></div>
    <form className="search-bar" onSubmit={e => e.preventDefault()}><label>Specialty<input value={specialty} onChange={e => setSpecialty(e.target.value)} placeholder="e.g. Cardiology" /></label><label>City<input value={city} onChange={e => setCity(e.target.value)} placeholder="e.g. Hyderabad" /></label></form>
    {loading&&<p role="status">Loading doctors…</p>}
    {error&&<div className="catalogue-error" role="alert">{error} <button className="text-button" type="button" onClick={()=>setReload(reload+1)}>Retry</button></div>}
    {!loading&&!error&&doctors.length===0&&<div className="empty-state"><p>No doctors found for this search. Try another specialty or city.</p><button className="button secondary" type="button" onClick={()=>{setSpecialty('');setCity('Hyderabad')}}>Clear search</button></div>}
    <div className="cards">{doctors.map(d => {
      const specialtyIllustration = specialtyIllustrations[d.specialty] ?? '🩺'
      return <article className="doctor-card" key={d.id}><span className="doctor-avatar doctor-avatar-illustration" aria-hidden="true">{specialtyIllustration}</span><div><small>{d.verificationStatus==='VERIFIED'?'Verified specialist':'Sample profile'}</small><h2>{d.displayName}</h2><p>{d.specialty} · {d.city}</p><strong>{formatINR(d.consultationFee)} <small>per consultation</small></strong></div>{d.verificationStatus==='VERIFIED'?<Link className="button small" aria-label={`Book appointment with ${d.displayName}`} to={`/bookings/new?doctor=${encodeURIComponent(d.displayName)}`}><ShoppingCart size={16}/>&nbsp;Book</Link>:<Link className="button small" to={`/bookings/new?doctor=${encodeURIComponent(d.displayName)}&sample=1`}><ShoppingCart size={16}/>&nbsp;Book</Link>}</article>
    })}</div>
  </main>
}

function HomeCare() {
  const [services,setServices] = useState<Service[]>([])
  const [loading,setLoading]=useState(true)
  const [error,setError]=useState('')
  const [reload,setReload]=useState(0)
  useEffect(() => {
    const controller=new AbortController(); setLoading(true); setError('')
    fetch(`${API}/home-services`,{signal:controller.signal})
      .then(r=>{if(!r.ok)throw new Error('Could not load home-care services.');return r.json()})
      .then(setServices)
      .catch(reason=>{if(!controller.signal.aborted)setError(reason instanceof Error?reason.message:'Could not load services.')})
      .finally(()=>{if(!controller.signal.aborted)setLoading(false)})
    return ()=>controller.abort()
  }, [reload])
  return <main className="page"><div className="page-heading"><span className="eyebrow">Care at home</span><h1>Home healthcare</h1><p className="service-pricing-note">Prices are indicative; confirm availability and final fees when arranging a visit.</p></div>
    {loading&&<p role="status">Loading services…</p>}
    {error&&<div className="catalogue-error" role="alert">{error} <button className="text-button" type="button" onClick={()=>setReload(reload+1)}>Retry</button></div>}
    {!loading&&!error&&services.length===0&&<div className="empty-state">No home-care services are listed yet. Please check again soon.</div>}
    <div className="cards">{services.map(s => <article className="service-detail" key={s.id}><span className="detail-icon"><HeartPulse /></span><small>{s.category}</small><h2>{s.name}</h2><p>{s.description}</p><strong>From {formatINR(s.amount)}</strong><Link className="button small" aria-label={`Book ${s.name}`} to={`/bookings/new?serviceId=${s.id}`}><ShoppingCart size={16}/>&nbsp;Book</Link></article>)}</div>
  </main>
}

function Diagnostics() {
  const {items,add,remove}=useCart()
  const [tests,setTests] = useState<DiagnosticTest[]>([])
  const [query,setQuery] = useState('')
  const [category,setCategory] = useState('')
  const [sort,setSort] = useState('popular')
  const [showAll,setShowAll] = useState(false)
  const [loading,setLoading] = useState(true)
  const [error,setError] = useState('')
  useEffect(() => {
    const controller = new AbortController()
    const params = new URLSearchParams()
    if (query.trim()) params.set('query', query.trim())
    setLoading(true)
    setError('')
    fetch(`${API}/diagnostic-tests?${params}`,{signal:controller.signal})
      .then(async response => {
        if (!response.ok) throw new Error('Could not load diagnostic tests.')
        return response.json() as Promise<DiagnosticTest[]>
      })
      .then(setTests)
      .catch(reason => {
        if (!controller.signal.aborted) setError(reason instanceof Error ? reason.message : 'Could not load diagnostic tests.')
      })
      .finally(() => { if (!controller.signal.aborted) setLoading(false) })
    return () => controller.abort()
  },[query])

  const filteredTests = tests
    .filter(test => !category || test.categories.some(item => item.toLocaleLowerCase() === category.toLocaleLowerCase()))
    .sort((a,b) => {
      if (sort === 'name') return a.name.localeCompare(b.name)
      const aOrder = popularTests.indexOf(a.name)
      const bOrder = popularTests.indexOf(b.name)
      const additionalOrder = additionalPopularTests.indexOf(a.name)
      const additionalBOrder = additionalPopularTests.indexOf(b.name)
      const aRank = aOrder >= 0 ? aOrder : popularTests.length + Math.max(0, additionalOrder)
      const bRank = bOrder >= 0 ? bOrder : popularTests.length + Math.max(0, additionalBOrder)
      return aRank - bRank
    })
  const displayedTests = showAll ? filteredTests : filteredTests.slice(0,10)

  return <main className="page">
    <div className="page-heading"><span className="eyebrow">Hyderabad</span><h1>Book Lab Tests Online</h1></div>
    <h2 className="subheading">Search by category</h2>
    <div className="category-list" aria-label="Filter tests by category">
      <button aria-pressed={!category} className={`category-filter${!category?' selected':''}`} type="button" onClick={()=>{setCategory('');setShowAll(false)}}><span className="category-illustration" aria-hidden="true"><img src="/images/lab-test-icon.png" alt=""/></span><span>All tests</span></button>
      {testCategories.map(item=><button aria-pressed={category===item} className={`category-filter${category===item?' selected':''}`} type="button" key={item} onClick={()=>{setCategory(category===item?'':item);setShowAll(false)}}><span className="category-illustration category-emoji" aria-hidden="true">{categoryIllustrations[item]}</span><span>{item}</span></button>)}
    </div>
    <div className="catalogue-controls">
      <label className="test-search">Search a Test<input value={query} onChange={event=>{setQuery(event.target.value);setShowAll(false)}} placeholder="Search lab tests, e.g. Thyroid Profile" /></label>
      <label className="sort-control">Sort by<select value={sort} onChange={event=>setSort(event.target.value)}><option value="popular">Popular</option><option value="name">Name</option></select></label>
    </div>
    <h2 className="subheading">{category&&<><span className="selected-category-name">{category}</span>{' '}</>}Laboratory Services <span className="result-count">{filteredTests.length} tests</span></h2>
    {loading&&<p role="status">Loading tests…</p>}
    {error&&<p className="catalogue-error" role="alert">{error}</p>}
    {!loading&&!error&&tests.length===0&&<div className="empty-state"><p>No matching tests found.</p><button className="button secondary" type="button" onClick={()=>{setQuery('');setCategory('')}}>Clear search</button></div>}
    {!loading&&!error&&tests.length>0&&filteredTests.length===0&&<div className="empty-state">No tests found in this category yet.</div>}
    {!loading&&!error&&displayedTests.length>0&&<div className="test-list">{displayedTests.map(test=><article className="test-card" key={test.id}>
      <div><small>{test.categories.join(' · ')}</small><h2><Link to={`/diagnostics/${test.slug}`}>{test.name}</Link></h2></div>
      <div className="test-price">{formatINR(test.amount)}<button className={`button small cart-add-button${items.some(item=>item.id===test.id)?' in-cart':''}`} type="button" aria-label={items.some(item=>item.id===test.id)?`Remove ${test.name} from cart`:`Add ${test.name} to cart`} onClick={()=>items.some(item=>item.id===test.id)?remove(test.id):add({id:test.id,slug:test.slug,name:test.name,amount:test.amount,currency:test.currency,categories:test.categories})}><ShoppingCart size={15} aria-hidden="true"/>{items.some(item=>item.id===test.id)?'Remove':'Book'}</button></div>
    </article>)}</div>}
    {!loading&&filteredTests.length>10&&<button className="load-more" type="button" onClick={()=>setShowAll(!showAll)}>{showAll?'SHOW LESS':'LOAD MORE'}</button>}
    <section className="home-test-cta">
      <div><span className="eyebrow">Convenient sample collection</span><h2>Book Lab Test at Home</h2><p>Request a home sample collection for a supported service area.</p></div>
      <Link className="button" to="/bookings/new?serviceId=20000000-0000-0000-0000-000000000003">Book Lab Test at Home</Link>
    </section>
  </main>
}

function Radiology() {
  return <main className="page">
    <div className="page-heading"><span className="eyebrow">Imaging and specialist services</span><h1>Radiology Services</h1></div>
    <div className="radiology-grid">{radiologyServices.map(service=><article className="radiology-card" key={service.slug}>
      <span className="detail-icon"><ScanLine /></span>
      <h2>{service.name}</h2>
      <p>{service.description}</p>
      <Link to={`/radiology/${service.slug}`} aria-label={`Know more about ${service.name}`}>Know more <span aria-hidden="true">→</span></Link>
    </article>)}</div>
  </main>
}

function RadiologyDetails() {
  const {slug} = useParams()
  const service = radiologyServices.find(item=>item.slug===slug)
  if (!service) return <main className="page"><div className="catalogue-error" role="alert">Radiology service not found.</div><Link to="/radiology">Back to radiology services</Link></main>
  return <main className="page narrow">
    <Link className="back-link" to="/radiology">← All radiology services</Link>
    <div className="page-heading"><span className="eyebrow">Radiology Services</span><h1>{service.name}</h1></div>
    <article className="test-detail-card"><p>{service.description}</p><p className="medical-note">Availability, preparation and booking details vary by service. Confirm them with the diagnostic provider before your visit.</p><div className="actions"><Link className="button" to="/contact">Ask about this service</Link><Link className="button secondary" to="/diagnostics">Browse lab tests</Link></div></article>
  </main>
}

function DiagnosticTestDetails() {
  const {slug} = useParams()
  const {items,add,remove}=useCart()
  const [test,setTest] = useState<DiagnosticTest | null>(null)
  const [error,setError] = useState('')
  useEffect(() => {
    if (!slug) return
    const controller = new AbortController()
    fetch(`${API}/diagnostic-tests/${encodeURIComponent(slug)}`,{signal:controller.signal})
      .then(async response => {
        if (response.status===404) throw new Error('Test not found.')
        if (!response.ok) throw new Error('Could not load test details.')
        return response.json() as Promise<DiagnosticTest>
      })
      .then(setTest)
      .catch(reason => {
        if (!controller.signal.aborted) setError(reason instanceof Error ? reason.message : 'Could not load test details.')
      })
    return () => controller.abort()
  },[slug])

  if (error) return <main className="page"><div className="catalogue-error" role="alert">{error}</div><Link to="/diagnostics">Back to tests</Link></main>
  if (!test) return <main className="page" role="status">Loading test details…</main>
  return <main className="page narrow">
    <Link className="back-link" to="/diagnostics">← All diagnostic tests</Link>
    <div className="page-heading"><span className="eyebrow">{test.categories.join(' · ')} · {test.city}</span><h1>{test.name}</h1></div>
    <article className="test-detail-card">
      <small>Test details listed by</small><h2>{test.providerName}</h2>
      <div className="detail-price">{formatINR(test.amount)}</div>
      <dl className="test-facts">
        <div><dt>Patient preparation</dt><dd>{test.preparation || 'Check preparation instructions with the lab before your test.'}</dd></div>
        <div><dt>Collection options</dt><dd>{test.collectionModes || 'Confirm home collection or lab-visit availability with the lab.'}</dd></div>
        <div><dt>Service area</dt><dd>{test.city}</dd></div>
      </dl>
      <p className="medical-note">Follow the laboratory’s current instructions and consult your healthcare professional if you have questions about preparation or medication.</p>
      <button className={`button cart-add-button${items.some(item=>item.id===test.id)?' in-cart':''}`} type="button" aria-label={items.some(item=>item.id===test.id)?`Remove ${test.name} from cart`:`Add ${test.name} to cart`} onClick={()=>items.some(item=>item.id===test.id)?remove(test.id):add({id:test.id,slug:test.slug,name:test.name,amount:test.amount,currency:test.currency,categories:test.categories})}><ShoppingCart size={17} aria-hidden="true"/>{items.some(item=>item.id===test.id)?'Remove':'Book'}</button>
    </article>
    <p className="source-note">Price and availability may change. OneStopSolution is independent and is not affiliated with {test.providerName}.</p>
  </main>
}

function Cart() {
  const {items,remove,clear}=useCart()
  const total=items.reduce((sum,item)=>sum+item.amount,0)
  const formatPrice=(amount:number,currency:string)=>new Intl.NumberFormat('en-IN',{style:'currency',currency,maximumFractionDigits:0}).format(amount)
  return <main className="page cart-page">
    <div className="page-heading cart-heading"><span className="eyebrow">Your selections</span><h1>Review your cart</h1><p>Keep your chosen lab tests together while you decide what you need.</p></div>
    {items.length===0?<div className="cart-empty">
      <span className="cart-empty-icon"><ShoppingCart size={32}/></span>
      <h2>Your cart is ready when you are</h2>
      <p>Browse lab tests and health checkup packages and add the ones you’re considering. Your selections stay here if you refresh.</p>
      <div className="actions empty-actions"><Link className="button" to="/diagnostics"><FlaskConical size={17}/> Browse lab tests</Link><Link className="button secondary" to="/health-checkups"><HeartPulse size={17}/> Health checkups</Link></div>
    </div>:<>
      <div className="cart-layout">
        <section className="cart-list-section" aria-label="Selected tests">
          <div className="cart-list-heading"><h2>Selected tests</h2><span>{items.length} {items.length===1?'item':'items'}</span></div>
          <div className="cart-items">{items.map(item=><article className="cart-item" key={item.id}>
            <span className="cart-item-icon">{item.kind==='package'?<HeartPulse size={20}/>:<FlaskConical size={20}/>}</span>
            <div className="cart-item-info">
              <small>{item.categories?.join(' · ') || (item.kind==='package'?'Health checkup package':'Laboratory test')}</small>
              <h3>{item.name}</h3>
              {item.kind==='package'?<Link to="/health-checkups">View package list <span aria-hidden="true">→</span></Link>:<Link to={`/diagnostics/${item.slug}`}>View test details <span aria-hidden="true">→</span></Link>}
            </div>
            <strong className="cart-item-price">{formatPrice(item.amount,item.currency)}</strong>
            <button className="cart-remove" type="button" aria-label={`Remove ${item.name} from cart`} onClick={()=>remove(item.id)}><Trash2 size={17}/><span>Remove</span></button>
          </article>)}</div>
          <div className="cart-continue-links"><Link className="cart-continue-link" to="/diagnostics"><FlaskConical size={16}/> Add a lab test</Link><Link className="cart-continue-link" to="/health-checkups"><HeartPulse size={16}/> Add a health package</Link></div>
        </section>
        <aside className="cart-aside" aria-label="Cart summary">
          <div className="cart-summary">
            <span className="cart-summary-kicker">ORDER SUMMARY</span>
            <h2>Estimated total</h2>
            <div className="cart-summary-total">{formatPrice(total,items[0].currency)}</div>
            <div className="cart-summary-row"><span>Selected items</span><strong>{items.length}</strong></div>
            <div className="cart-summary-row"><span>Collection / service fees</span><span>Not included</span></div>
            <p>Prices and availability can vary by provider. Confirm the final details before booking.</p>
            <button className="button cart-payment" type="button" disabled title="Online payment is not available yet">Proceed to payment</button>
            <small className="cart-payment-note">Online checkout is not available yet.</small>
            <button className="button secondary clear-cart" type="button" onClick={clear}>Clear cart</button>
          </div>
          <div className="cart-help"><ShieldCheck size={18}/><span><strong>No booking yet</strong><small>This is a saved selection only. You will not be charged or booked from this cart.</small></span></div>
        </aside>
      </div>
    </>}
  </main>
}

function Booking() {
  const navigate = useNavigate()
  const [searchParams] = useSearchParams()
  const requestedServiceId = searchParams.get('serviceId') || ''
  const requestedDoctor = searchParams.get('doctor') || ''
  const isSampleProfile = searchParams.get('sample') === '1'
  const [services,setServices] = useState<Service[]>([])
  const [message,setMessage] = useState('')
  const [error,setError]=useState('')
  const [submitting,setSubmitting]=useState(false)
  const [serviceId,setServiceId]=useState(requestedServiceId)
  useEffect(()=>{
    fetch(`${API}/home-services`).then(r=>{if(!r.ok)throw new Error('x');return r.json()}).then(setServices)
      .catch(()=>setError('Could not load services. Please refresh and try again.'))
  },[])
  async function submit(e: FormEvent<HTMLFormElement>) {
    e.preventDefault(); setMessage(''); setError(''); setSubmitting(true)
    try{
      const data = new FormData(e.currentTarget)
      const startAt = new Date(`${data.get('date')}T${data.get('time')}`).toISOString()
      const res = await fetch(`${API}/home-bookings`,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({serviceId:data.get('serviceId'),addressId:null,startAt,durationHours:Number(data.get('duration')),careRequirements:data.get('requirements')})})
      if(res.ok){const result=await res.json();setMessage(`Booking ${result.bookingId} created — ${result.status}. We will confirm availability before the visit.`)}
      else setError('Please check the booking details and try again.')
    }catch{ setError('Could not send your booking. Check your connection and try again.') }
    finally{ setSubmitting(false) }
  }
  const [minDate]=useState(()=>new Date(Date.now()+60*60*1000).toISOString().slice(0,16))
  return <main className="page narrow"><div className="page-heading"><span className="eyebrow">New request</span><h1>Request a service</h1>{requestedDoctor&&<p className="result" role="status">Appointment request for {requestedDoctor}.{isSampleProfile?' This is a sample profile and is not verified yet, so this sends a request only — it does not confirm an appointment.':''} Choose a service below or tell us your need in care requirements; availability and fee are confirmed before the visit.</p>}<p className="service-pricing-note">Tell us what you need. This is a request — availability and final fee are confirmed before the visit.</p></div>
    <form className="booking-form" onSubmit={submit}>
      <label>Service<select name="serviceId" value={serviceId} onChange={e=>setServiceId(e.target.value)} required><option value="">Select a service</option>{services.map(s=><option value={s.id} key={s.id}>{s.name} ({formatINR(s.amount)})</option>)}</select></label>
      <label>Start date<input name="date" type="date" min={minDate.slice(0,10)} required /></label><label>Start time<input name="time" type="time" required /></label>
      <label>Duration<select name="duration"><option value="4">4 hours</option><option value="8">8 hours</option><option value="12">12 hours</option></select></label>
      <label>Care requirements<textarea name="requirements" maxLength={2000} placeholder="Tell us about the patient's needs (optional)" /></label>
      <button className="button" type="submit" disabled={submitting}>{submitting?'Sending…':'Submit booking'}</button><button className="text-button" type="button" onClick={()=>navigate(-1)}>Back</button>
      {message && <p className="result" role="status">{message}</p>}
      {error && <p className="catalogue-error" role="alert">{error}</p>}
    </form>
  </main>
}

function International() {
  const [sent,setSent] = useState(false)
  const [error,setError]=useState('')
  const [submitting,setSubmitting]=useState(false)
  async function submit(e:FormEvent<HTMLFormElement>) {
    e.preventDefault(); setError(''); setSubmitting(true)
    try{
      const d=new FormData(e.currentTarget)
      const r=await fetch(`${API}/international-enquiries`,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({name:d.get('name'),email:d.get('email'),country:d.get('country'),treatmentInterest:d.get('interest'),consent:d.get('consent')==='on'})})
      if(r.ok)setSent(true); else setError('Please check your details and try again.')
    }catch{ setError('Could not send your enquiry. Check your connection and try again.') }
    finally{ setSubmitting(false) }
  }
  return <main className="page narrow"><div className="page-heading"><span className="eyebrow">International patients</span><h1>Plan your care journey</h1></div>
  {sent?<div className="result" role="status">Thank you. An international care coordinator will contact you.</div>:<form className="booking-form" onSubmit={submit}><label>Name<input name="name" autoComplete="name" required /></label><label>Email<input name="email" type="email" autoComplete="email" required /></label><label>Country<input name="country" autoComplete="country-name" required /></label><label>Treatment interest<textarea name="interest" required /></label><label className="check"><input name="consent" type="checkbox" required /> I consent to being contacted about this enquiry.</label>{error&&<p className="catalogue-error" role="alert">{error}</p>}<button className="button" type="submit" disabled={submitting}>{submitting?'Sending…':'Send enquiry'}</button></form>}</main>
}


function LegalPage({title,children}:{title:string;children:ReactNode}) {
  return <main className="page narrow"><div className="page-heading"><span className="eyebrow">OneStopSolution</span><h1>{title}</h1></div><article className="test-detail-card legal-page">{children}</article></main>
}
function Privacy() { return <LegalPage title="Privacy Policy"><p><small>Last updated: 24 December 2026</small></p><p>OneStopSolution collects only the details you submit through enquiry, booking and sign-in forms, and uses them to respond to your request and coordinate care with providers you choose.</p><p>We do not sell your personal or health information. Details are shared with a doctor, lab or service provider only as needed to handle your request, and only with your consent where the form asks for it. Please do not submit detailed medical records through public forms.</p><p>Your cart selection is stored in your own browser (local storage) so it survives a refresh; it is not a payment record. You can clear it any time from the cart page or your browser settings.</p><p>We keep enquiry and booking details only as long as needed to handle your request and meet legal obligations. Under the Digital Personal Data Protection Act, 2023, you may ask us to access, correct or delete your personal data, or withdraw consent, through the <Link to="/contact">contact page</Link>. If you are under 18, a parent or guardian should submit requests on your behalf.</p></LegalPage> }
function Terms() { return <LegalPage title="Terms of Use"><p><small>Last updated: 24 December 2026</small></p><p>OneStopSolution helps you discover doctors, diagnostics, health checkups and home-care services in Hyderabad. We are a coordination platform, not a hospital, lab or emergency service, and we do not provide medical advice, diagnosis or treatment.</p><p>Listings marked as sample profiles are previews and are not verified. Using Book on a sample profile sends an appointment request only; it does not confirm an appointment. We confirm availability, provider details and the final fee with you before any visit, and no amount is charged online. Prices shown are indicative and may change; the provider sets the final fee.</p><p>You must be 18 or older, or use the service through a parent or guardian, and provide true and complete information. Clinical decisions, treatment, reports and charges remain the responsibility of the treating doctor, lab or service provider. Medical decisions remain between you and your healthcare professional.</p><p>Website content is for general information and may be updated without notice. These terms are governed by the laws of India; courts at Hyderabad, Telangana have jurisdiction. For urgent medical help, contact local emergency services.</p></LegalPage> }
function Refund() { return <LegalPage title="Refund & Cancellation"><p><small>Last updated: 24 December 2026</small></p><p>Online payment is not available yet, so no amount is charged through this website or cart, and Book sends a request only until availability and the final fee are confirmed with you.</p><p>For a confirmed booking, cancellation, rescheduling and any refund are handled under the provider's policy. Contact us through the <Link to="/contact">contact page</Link> as early as possible if you need to cancel or reschedule, and we will coordinate with the provider. Any amount paid directly to a provider is refunded by that provider under its policy.</p></LegalPage> }
function Contact() { return <LegalPage title="Contact Us"><p>For help with doctors, tests, home care or an existing request, send an enquiry and our team will respond.</p><div className="actions"><Link className="button" to="/international-patients">Send an enquiry</Link><Link className="button secondary" to="/bookings/new">Request a service</Link></div><p>For a complaint about our coordination service or your personal data, use the enquiry form and mention "Grievance" in your message; we will acknowledge and respond. See our <Link to="/privacy">Privacy Policy</Link>, <Link to="/terms">Terms</Link> and <Link to="/refund">Refund & cancellation</Link> pages.</p><p className="medical-note">Not an emergency service. For urgent medical help, call local emergency services.</p></LegalPage> }

function Placeholder({title}:{title:string}) { return <main className="page"><div className="page-heading"><span className="eyebrow">OneStopSolution</span><h1>{title}</h1></div><div className="empty-state"><ShieldCheck /><p>This section is coming soon. Meanwhile, you can find doctors, book tests or request home care.</p><div className="actions empty-actions"><Link className="button" to="/doctors">Find a doctor</Link><Link className="button secondary" to="/diagnostics">Book a test</Link><Link className="button secondary" to="/home-care">Home care</Link></div></div></main> }
function NotFound() { return <main className="page"><div className="page-heading"><span className="eyebrow">404</span><h1>Page not found</h1></div><div className="empty-state"><p>The page you are looking for does not exist or has moved.</p><div className="actions empty-actions"><Link className="button" to="/">Go to home</Link><Link className="button secondary" to="/diagnostics">Book a test</Link></div></div></main> }

function Login() {
  const navigate=useNavigate()
  const [method,setMethod] = useState<'password'|'otp'>('password')
  const [message,setMessage] = useState('')
  const [otpSent,setOtpSent] = useState(false)
  const [mode,setMode]=useState<'login'|'register'>('login')
  const [submitting,setSubmitting]=useState(false)
  useEffect(() => {
    const result = new URLSearchParams(window.location.search).get('oauth')
    if (result === 'success') setMessage('Signed in with Google successfully.')
    if (result === 'error') setMessage('Google sign-in failed. Please try again.')
    if (result) window.history.replaceState({}, '', '/login')
  }, [])
  async function submit(e: FormEvent<HTMLFormElement>) {
    e.preventDefault()
    const d = new FormData(e.currentTarget)
    let path = ''
    let body: object
    if(method==='password') {
      path = mode==='register' ? '/auth/register' : '/auth/login'
      body = mode==='register'
        ? {email:d.get('email'),phone:d.get('phone'),password:d.get('password')}
        : {email:d.get('email'),password:d.get('password')}
    } else {
      path = otpSent ? '/auth/otp/verify' : '/auth/otp/request'
      body = otpSent ? {phone:d.get('phone'),otp:d.get('otp')} : {phone:d.get('phone')}
    }
    setSubmitting(true)
    let r: Response
    try{ r = await fetch(`${API}${path}`,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(body)}) }
    catch{ setSubmitting(false); setMessage('Could not reach the server. Check your connection and try again.'); return }
    setSubmitting(false)
    if(r.ok) {
      const data = await r.json()
      if(method==='otp' && !otpSent){setOtpSent(true);setMessage('Enter the 6-digit OTP sent to your phone.') }
      else { saveSession(data); navigate('/patient/dashboard') }
    } else setMessage('Authentication failed. Check your details and try again.')
  }
  return <main className="page narrow"><div className="page-heading"><span className="eyebrow">Secure account</span><h1>Sign in to OneStopSolution</h1></div>
    <div className="auth-tabs" role="tablist"><button type="button" role="tab" aria-selected={method==='password'} className={method==='password'?'active':''} onClick={()=>{setMethod('password');setMessage('')}}>Password</button><button type="button" role="tab" aria-selected={method==='otp'} className={method==='otp'?'active':''} onClick={()=>{setMethod('otp');setOtpSent(false);setMessage('')}}>Phone OTP</button></div>
    <form className="booking-form" onSubmit={submit}>
      {method==='password'&&<><label><span>Account action</span><select name="mode" value={mode} onChange={e=>setMode(e.target.value as 'login'|'register')}><option value="login">Sign in</option><option value="register">Create account</option></select></label><label>Email<input name="email" type="email" autoComplete="email" required /></label>{mode==='register'&&<label>Phone<input name="phone" inputMode="tel" autoComplete="tel" placeholder="+919876543210" required /></label>}<label>Password<input name="password" type="password" autoComplete={mode==='register'?'new-password':'current-password'} minLength={8} required /></label></>}
      {method==='otp'&&<><label>Phone number<input name="phone" inputMode="tel" autoComplete="tel" placeholder="+919876543210" required /></label>{otpSent&&<label>6-digit OTP<input name="otp" inputMode="numeric" autoComplete="one-time-code" pattern="[0-9]{6}" required /></label>}</>}
      <button className="button" type="submit" disabled={submitting}>{submitting?'Please wait…':method==='otp'?(otpSent?'Verify OTP':'Send OTP'):'Continue'}</button>
      <div className="auth-divider"><span>or</span></div>
      <button className="google-button" type="button" onClick={()=>window.location.assign(GOOGLE_AUTH_URL)}>
        <svg aria-hidden="true" viewBox="0 0 48 48"><path fill="#EA4335" d="M24 9.5c3.54 0 6.71 1.22 9.21 3.6l6.85-6.85C35.9 2.38 30.47 0 24 0 14.62 0 6.51 5.38 2.56 13.22l7.98 6.19C12.43 13.72 17.74 9.5 24 9.5Z"/><path fill="#4285F4" d="M46.98 24.55c0-1.57-.15-3.09-.38-4.55H24v9.02h12.94c-.58 2.96-2.26 5.48-4.76 7.18l7.73 6C44.42 38.02 46.98 31.84 46.98 24.55Z"/><path fill="#FBBC05" d="M10.53 28.59a14.4 14.4 0 0 1 0-9.18l-7.98-6.19a24 24 0 0 0 0 21.56l7.98-6.19Z"/><path fill="#34A853" d="M24 48c6.48 0 11.93-2.13 15.91-5.8l-7.73-6c-2.14 1.44-4.89 2.3-8.18 2.3-6.26 0-11.57-4.22-13.47-9.91l-7.98 6.19C6.51 42.62 14.62 48 24 48Z"/></svg>
        Continue with Google
      </button>
      {new URLSearchParams(window.location.search).get('dev')==='1'&&<button className="button secondary" type="button" disabled={submitting} onClick={async()=>{setSubmitting(true);try{const r=await fetch(`${API}/auth/dev-login`,{method:'POST'});if(r.ok){saveSession(await r.json());navigate('/patient/dashboard')}else setMessage('Development login is turned off on the server.')}catch{setMessage('Could not reach the server. Check your connection and try again.')}finally{setSubmitting(false)}}}>Development login</button>}<p className="legal-note">Forgot your password? Use Phone OTP sign-in above with your registered phone number.</p><p className="legal-note">By continuing you agree to our <Link to="/terms">Terms</Link> and <Link to="/privacy">Privacy Policy</Link>.</p>{message&&<p className="result" role="status">{message}</p>}
    </form>
  </main>
}

function AppRoutes() {
  const {pathname} = useLocation()
  useEffect(()=>{window.scrollTo({top:0})},[pathname])
  useEffect(()=>{
    const titles:Record<string,string>={'/':'OneStopSolution — Doctors, Tests & Home Care in Hyderabad','/doctors':'Find a Doctor in Hyderabad | OneStopSolution','/hospitals':'Hospitals & Treatments | OneStopSolution','/diagnostics':'Book Lab Tests Online | OneStopSolution','/radiology':'Radiology Services | OneStopSolution','/health-checkups':'Health Checkup Packages | OneStopSolution','/home-care':'Home Healthcare Services | OneStopSolution','/nurses':'Home Healthcare Services | OneStopSolution','/cart':'Your Cart | OneStopSolution','/login':'Sign In | OneStopSolution','/bookings/new':'Request a Service | OneStopSolution','/international-patients':'International Patients | OneStopSolution','/patient/dashboard':'Your Health Records | OneStopSolution','/privacy':'Privacy Policy | OneStopSolution','/terms':'Terms of Use | OneStopSolution','/refund':'Refund & Cancellation | OneStopSolution','/contact':'Contact Us | OneStopSolution'}
    const detail=pathname.match(/^\/(?:diagnostics|radiology)\/(.+)$/)
    document.title=titles[pathname]||(detail?`${detail[1].replace(/-/g,' ').replace(/\b\w/g,c=>c.toUpperCase())} | OneStopSolution`:'Page Not Found | OneStopSolution')
  },[pathname])
  const theme = pathname === '/' ? 'home'
    : pathname.startsWith('/login') ? 'login'
    : pathname.startsWith('/doctors') ? 'doctors'
    : pathname.startsWith('/diagnostics/') ? 'test-detail'
    : pathname.startsWith('/diagnostics') ? 'diagnostics'
    : pathname.startsWith('/radiology/') ? 'radiology-detail'
    : pathname.startsWith('/radiology') ? 'radiology'
    : pathname.startsWith('/health-checkups') ? 'checkups'
    : pathname.startsWith('/cart') ? 'cart'
    : pathname.startsWith('/bookings') ? 'booking'
    : pathname.startsWith('/international-patients') ? 'international'
    : pathname.startsWith('/home-care') || pathname.startsWith('/nurses') ? 'home-care'
    : 'other'
  return <>
    <a className="skip-link" href="#main-content">Skip to content</a>
    <Header/>
    <div id="main-content" className={`route-backdrop route-${theme}`}>
      <Routes><Route path="/" element={<Home/>}/><Route path="/login" element={<Login/>}/><Route path="/doctors" element={<Doctors/>}/><Route path="/hospitals" element={<Placeholder title="Hospitals & treatments"/>}/><Route path="/diagnostics" element={<Diagnostics/>}/><Route path="/diagnostics/:slug" element={<DiagnosticTestDetails/>}/><Route path="/radiology" element={<Radiology/>}/><Route path="/radiology/:slug" element={<RadiologyDetails/>}/><Route path="/health-checkups" element={<HealthCheckups/>}/><Route path="/cart" element={<Cart/>}/><Route path="/home-care" element={<HomeCare/>}/><Route path="/nurses" element={<HomeCare/>}/><Route path="/patient/dashboard" element={<Placeholder title="Your health records"/>}/><Route path="/bookings/new" element={<Booking/>}/><Route path="/international-patients" element={<International/>}/><Route path="/privacy" element={<Privacy/>}/><Route path="/terms" element={<Terms/>}/><Route path="/refund" element={<Refund/>}/><Route path="/contact" element={<Contact/>}/><Route path="*" element={<NotFound/>}/></Routes>
    </div>
    <Footer/>
  </>
}

export default function App() {
  return <BrowserRouter><CartProvider><AppRoutes/></CartProvider></BrowserRouter>
}
