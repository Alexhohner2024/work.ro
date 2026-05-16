import Link from 'next/link'

export default function Navbar() {
  return (
    <header className="bg-white shadow-sm border-b">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex justify-between items-center h-16">
          {/* Logo */}
          <Link href="/" className="flex items-center">
            <span className="text-2xl font-bold text-blue-600">work.ro</span>
          </Link>

          {/* Navigation */}
          <nav className="hidden md:flex items-center space-x-6">
            <Link href="/jobs" className="text-gray-700 hover:text-blue-600 font-medium">
              Găsește job-uri
            </Link>
            <Link href="/companies" className="text-gray-700 hover:text-blue-600 font-medium">
              Companii
            </Link>
            <Link href="/articles" className="text-gray-700 hover:text-blue-600 font-medium">
              Articole
            </Link>
          </nav>

          {/* Auth buttons */}
          <div className="flex items-center space-x-4">
            <Link href="/login" className="text-gray-700 hover:text-blue-600 font-medium">
              Intră în cont
            </Link>
            <Link
              href="/register"
              className="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 font-medium"
            >
              Înregistrează-te
            </Link>
            <Link
              href="/employer"
              className="text-gray-700 hover:text-blue-600 font-medium border border-gray-300 px-4 py-2 rounded-lg"
            >
              Pentru angajatori
            </Link>
          </div>
        </div>
      </div>
    </header>
  )
}
