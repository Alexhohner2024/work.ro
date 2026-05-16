import Link from 'next/link'

export default function Footer() {
  return (
    <footer className="bg-gray-900 text-gray-300">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <div className="grid grid-cols-1 md:grid-cols-4 gap-8">
          {/* Brand */}
          <div>
            <h3 className="text-2xl font-bold text-white mb-4">work.ro</h3>
            <p className="text-gray-400">
              Platforma nr. 1 pentru căutarea unui loc de muncă în România.
            </p>
          </div>

          {/* For candidates */}
          <div>
            <h4 className="text-white font-semibold mb-4">Pentru candidați</h4>
            <ul className="space-y-2">
              <li><Link href="/jobs" className="hover:text-white">Găsește job-uri</Link></li>
              <li><Link href="/resumes" className="hover:text-white">Creează CV</Link></li>
              <li><Link href="/articles" className="hover:text-white">Articole carieră</Link></li>
              <li><Link href="/salaries" className="hover:text-white">Salarii medii</Link></li>
            </ul>
          </div>

          {/* For employers */}
          <div>
            <h4 className="text-white font-semibold mb-4">Pentru angajatori</h4>
            <ul className="space-y-2">
              <li><Link href="/employer" className="hover:text-white">Publicează job</Link></li>
              <li><Link href="/employer/pricing" className="hover:text-white">Tarife</Link></li>
              <li><Link href="/employer/resumes" className="hover:text-white">Caută CV-uri</Link></li>
            </ul>
          </div>

          {/* Company */}
          <div>
            <h4 className="text-white font-semibold mb-4">Companie</h4>
            <ul className="space-y-2">
              <li><Link href="/about" className="hover:text-white">Despre noi</Link></li>
              <li><Link href="/contact" className="hover:text-white">Contact</Link></li>
              <li><Link href="/terms" className="hover:text-white">Termeni și condiții</Link></li>
              <li><Link href="/privacy" className="hover:text-white">Politica de confidențialitate</Link></li>
            </ul>
          </div>
        </div>

        <div className="border-t border-gray-800 mt-8 pt-8 flex flex-col md:flex-row justify-between items-center">
          <p className="text-gray-400">
            © 2026 work.ro. Toate drepturile rezervate.
          </p>
          <div className="flex space-x-4 mt-4 md:mt-0">
            <a href="#" className="text-gray-400 hover:text-white">Facebook</a>
            <a href="#" className="text-gray-400 hover:text-white">LinkedIn</a>
            <a href="#" className="text-gray-400 hover:text-white">Instagram</a>
          </div>
        </div>
      </div>
    </footer>
  )
}
