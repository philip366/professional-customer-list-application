import { BrowserRouter, Routes, Route, Link, useLocation } from 'react-router-dom';
import CustomerList from './pages/CustomerList';
import DatabaseOverview from './pages/DatabaseOverview';
import { Database, Users } from 'lucide-react';

function NavLink({ to, children, icon: Icon }) {
  const location = useLocation();
  const isActive = location.pathname === to;
  
  return (
    <Link
      to={to}
      className={`flex items-center gap-2 px-4 py-2 rounded-lg transition-all ${
        isActive 
          ? 'bg-primary text-white' 
          : 'text-gray-400 hover:text-white hover:bg-surface'
      }`}
    >
      <Icon className="w-4 h-4" />
      {children}
    </Link>
  );
}

function App() {
  return (
    <BrowserRouter>
      <div className="min-h-screen bg-dark">
        {/* Navigation */}
        <nav className="bg-surface border-b border-border">
          <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div className="flex items-center justify-between h-16">
              <div className="flex items-center gap-8">
                <Link to="/" className="flex items-center gap-2 text-white font-bold text-xl hover:text-primary transition-colors">
                  <div className="w-10 h-10 bg-gradient-to-br from-primary to-secondary rounded-xl flex items-center justify-center">
                    <Database className="w-6 h-6" />
                  </div>
                  CRM Systeem
                </Link>
                <div className="flex gap-2">
                  <NavLink to="/" icon={Database}>
                    Overzicht
                  </NavLink>
                  <NavLink to="/customers" icon={Users}>
                    Klanten
                  </NavLink>
                </div>
              </div>
            </div>
          </div>
        </nav>

        {/* Routes */}
        <Routes>
          <Route path="/" element={<DatabaseOverview />} />
          <Route path="/customers" element={<CustomerList />} />
        </Routes>
      </div>
    </BrowserRouter>
  );
}

export default App;
