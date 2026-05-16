import Link from "next/link";

const categories = [
  { name: "IT și Tehnologie", slug: "it-technology", icon: "💻" },
  { name: "Vânzări", slug: "sales", icon: "📈" },
  { name: "Marketing și PR", slug: "marketing-pr", icon: "📢" },
  { name: "Finanțe și Contabilitate", slug: "finance-accounting", icon: "💰" },
  { name: "Resurse Umane", slug: "human-resources", icon: "👥" },
  { name: "Servicii Clienți", slug: "customer-service", icon: "🎧" },
  { name: "Logistică și Transport", slug: "logistics-transport", icon: "🚚" },
  { name: "Construcții", slug: "construction", icon: "🏗️" },
  { name: "Sănătate și Farmacie", slug: "health-pharmacy", icon: "🏥" },
  { name: "HoReCa", slug: "horeca", icon: "🍽️" },
  { name: "Educație și Training", slug: "education-training", icon: "📚" },
  { name: "Juridic", slug: "legal", icon: "⚖️" },
];

const cities = [
  "București", "Cluj-Napoca", "Timișoara", "Iași", "Constanța",
  "Brașov", "Craiova", "Oradea", "Sibiu", "Arad",
];

export default function Home() {
  return (
    <div className="bg-gray-50">
      {/* Hero Section */}
      <section className="bg-gradient-to-r from-blue-600 to-blue-800 text-white py-16">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <h1 className="text-4xl md:text-5xl font-bold text-center mb-4">
            Găsește job-ul perfect în România
          </h1>
          <p className="text-xl text-center text-blue-100 mb-8">
            Peste <span className="font-semibold text-white">107.000</span> de locuri de muncă disponibile
          </p>

          {/* Search Form */}
          <form className="max-w-3xl mx-auto bg-white rounded-xl p-4 shadow-lg">
            <div className="flex flex-col md:flex-row gap-4">
              <div className="flex-1">
                <input
                  type="text"
                  placeholder="Funcția sau compania"
                  className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 text-gray-900"
                />
              </div>
              <div className="flex-1">
                <select className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500 text-gray-900">
                  <option value="">Toate orașele</option>
                  {cities.map((city) => (
                    <option key={city} value={city}>{city}</option>
                  ))}
                  <option value="remote">Remote</option>
                </select>
              </div>
              <button
                type="submit"
                className="bg-blue-600 hover:bg-blue-700 text-white px-8 py-3 rounded-lg font-semibold transition-colors"
              >
                Caută
              </button>
            </div>
          </form>
        </div>
      </section>

      {/* Quick Links */}
      <section className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div className="flex flex-wrap gap-4 justify-center">
          <Link href="/jobs" className="text-blue-600 hover:underline font-medium">
            Toate job-urile
          </Link>
          <span className="text-gray-400">|</span>
          <Link href="/jobs?remote=true" className="text-blue-600 hover:underline font-medium">
            Job-uri remote
          </Link>
          <span className="text-gray-400">|</span>
          <Link href="/resumes/create" className="text-blue-600 hover:underline font-medium">
            Creează CV
          </Link>
        </div>
      </section>

      {/* Categories */}
      <section className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <h2 className="text-2xl font-bold text-gray-900 mb-6">Job-uri pe categorii</h2>
        <div className="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-4">
          {categories.map((cat) => (
            <Link
              key={cat.slug}
              href={`/jobs?category=${cat.slug}`}
              className="bg-white p-4 rounded-lg shadow-sm hover:shadow-md transition-shadow border border-gray-200"
            >
              <span className="text-2xl mb-2 block">{cat.icon}</span>
              <span className="text-gray-800 font-medium">{cat.name}</span>
            </Link>
          ))}
        </div>
      </section>

      {/* Cities */}
      <section className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <h2 className="text-2xl font-bold text-gray-900 mb-6">Job-uri pe orașe</h2>
        <div className="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-5 gap-4">
          {cities.map((city) => (
            <Link
              key={city}
              href={`/jobs?city=${city}`}
              className="bg-white p-4 rounded-lg shadow-sm hover:shadow-md transition-shadow border border-gray-200 text-center"
            >
              <span className="text-gray-800 font-medium">{city}</span>
            </Link>
          ))}
          <Link
            href="/jobs?remote=true"
            className="bg-blue-50 p-4 rounded-lg shadow-sm hover:shadow-md transition-shadow border border-blue-200 text-center"
          >
            <span className="text-blue-700 font-medium">Remote</span>
          </Link>
        </div>
      </section>

      {/* CTA for Employers */}
      <section className="bg-gray-900 text-white py-16">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
          <h2 className="text-3xl font-bold mb-4">Ești angajator?</h2>
          <p className="text-xl text-gray-300 mb-8">
            Publicează primul job gratuit și găsește candidatul perfect!
          </p>
          <Link
            href="/employer/register"
            className="bg-blue-600 hover:bg-blue-700 text-white px-8 py-4 rounded-lg font-semibold text-lg transition-colors inline-block"
          >
            Înregistrează compania
          </Link>
        </div>
      </section>
    </div>
  );
}
