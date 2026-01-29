import { useState, useEffect } from 'react';
import { supabase } from '../lib/supabase';
import { Database, Users, Building2, GraduationCap, UserCheck, TrendingUp } from 'lucide-react';

export default function DatabaseOverview() {
  const [stats, setStats] = useState({
    customers: 0,
    companies: 0,
    courses: 0,
    enrollments: 0
  });
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetchStats();
  }, []);

  async function fetchStats() {
    try {
      const [customersRes, companiesRes, coursesRes, enrollmentsRes] = await Promise.all([
        supabase.from('customers').select('*', { count: 'exact', head: true }),
        supabase.from('companies').select('*', { count: 'exact', head: true }),
        supabase.from('courses').select('*', { count: 'exact', head: true }),
        supabase.from('enrollments').select('*', { count: 'exact', head: true })
      ]);

      setStats({
        customers: customersRes.count || 0,
        companies: companiesRes.count || 0,
        courses: coursesRes.count || 0,
        enrollments: enrollmentsRes.count || 0
      });
    } catch (error) {
      console.error('Error fetching stats:', error);
    } finally {
      setLoading(false);
    }
  }

  const cards = [
    {
      title: 'Klanten',
      count: stats.customers,
      icon: Users,
      color: 'from-purple-500 to-purple-600',
      bgColor: 'bg-purple-500/10',
      textColor: 'text-purple-400',
      description: 'Totaal aantal klanten'
    },
    {
      title: 'Bedrijven',
      count: stats.companies,
      icon: Building2,
      color: 'from-blue-500 to-blue-600',
      bgColor: 'bg-blue-500/10',
      textColor: 'text-blue-400',
      description: 'Geregistreerde bedrijven'
    },
    {
      title: 'Cursussen',
      count: stats.courses,
      icon: GraduationCap,
      color: 'from-pink-500 to-pink-600',
      bgColor: 'bg-pink-500/10',
      textColor: 'text-pink-400',
      description: 'Beschikbare cursussen'
    },
    {
      title: 'Inschrijvingen',
      count: stats.enrollments,
      icon: UserCheck,
      color: 'from-green-500 to-green-600',
      bgColor: 'bg-green-500/10',
      textColor: 'text-green-400',
      description: 'Actieve inschrijvingen'
    }
  ];

  if (loading) {
    return (
      <div className="min-h-screen bg-dark flex items-center justify-center">
        <div className="animate-spin rounded-full h-16 w-16 border-4 border-primary border-t-transparent"></div>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-dark text-white p-8">
      <div className="max-w-7xl mx-auto">
        {/* Header */}
        <div className="mb-12 animate-fade-in">
          <div className="flex items-center gap-6 mb-6">
            <div className="w-20 h-20 bg-gradient-to-br from-primary to-secondary rounded-3xl flex items-center justify-center shadow-lg shadow-primary/30">
              <Database className="w-10 h-10 text-white" />
            </div>
            <div>
              <h1 className="text-5xl font-bold bg-gradient-to-r from-primary via-secondary to-accent bg-clip-text text-transparent mb-2">
                Database Overzicht
              </h1>
              <p className="text-gray-400 text-lg">Beheer en bekijk al je data op één plek</p>
            </div>
          </div>
        </div>

        {/* Stats Grid */}
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-12">
          {cards.map((card, index) => {
            const Icon = card.icon;
            return (
              <div
                key={card.title}
                className="card group"
                style={{ animationDelay: `${index * 100}ms` }}
              >
                <div className="flex items-start justify-between mb-6">
                  <div className={`w-14 h-14 ${card.bgColor} rounded-2xl flex items-center justify-center group-hover:scale-110 transition-transform`}>
                    <Icon className={`w-7 h-7 ${card.textColor}`} />
                  </div>
                  <div className={`p-2 ${card.bgColor} rounded-lg`}>
                    <TrendingUp className={`w-4 h-4 ${card.textColor}`} />
                  </div>
                </div>
                <div className={`text-5xl font-bold mb-3 ${card.textColor}`}>
                  {card.count}
                </div>
                <div className="text-xl font-semibold mb-2">{card.title}</div>
                <div className="text-sm text-gray-400">{card.description}</div>
              </div>
            );
          })}
        </div>

        {/* Info Section */}
        <div className="bg-gradient-to-br from-surface to-dark rounded-3xl p-8 border border-border shadow-xl">
          <h2 className="text-3xl font-bold mb-6 bg-gradient-to-r from-primary to-secondary bg-clip-text text-transparent">
            Welkom bij je CRM Systeem
          </h2>
          <p className="text-gray-400 mb-8 text-lg leading-relaxed">
            Dit dashboard geeft je een compleet overzicht van alle data in je systeem. 
            Gebruik het navigatiemenu bovenaan om naar specifieke secties te gaan.
          </p>
          <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div className="bg-dark rounded-2xl p-6 border border-border hover:border-primary transition-all">
              <div className="flex items-center gap-3 mb-3">
                <div className="w-10 h-10 bg-primary/20 rounded-xl flex items-center justify-center">
                  <span className="text-2xl">📊</span>
                </div>
                <h3 className="font-bold text-xl text-primary">Real-time Data</h3>
              </div>
              <p className="text-gray-400 leading-relaxed">
                Alle statistieken worden automatisch bijgewerkt wanneer je data toevoegt of wijzigt.
              </p>
            </div>
            <div className="bg-dark rounded-2xl p-6 border border-border hover:border-secondary transition-all">
              <div className="flex items-center gap-3 mb-3">
                <div className="w-10 h-10 bg-secondary/20 rounded-xl flex items-center justify-center">
                  <span className="text-2xl">🔒</span>
                </div>
                <h3 className="font-bold text-xl text-secondary">Veilig Opgeslagen</h3>
              </div>
              <p className="text-gray-400 leading-relaxed">
                Al je data wordt veilig opgeslagen in Supabase met Row Level Security.
              </p>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
