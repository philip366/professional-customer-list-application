import { useState, useEffect } from 'react';
import { supabase } from '../lib/supabase';
import { Plus, Search, Edit2, Trash2, X } from 'lucide-react';

export default function CustomerList() {
  const [customers, setCustomers] = useState([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState('');
  const [showModal, setShowModal] = useState(false);
  const [editingCustomer, setEditingCustomer] = useState(null);
  const [formData, setFormData] = useState({
    name: '',
    email: '',
    phone: '',
    company: '',
    address: '',
    city: '',
    country: ''
  });

  useEffect(() => {
    fetchCustomers();
  }, []);

  async function fetchCustomers() {
    try {
      const { data, error } = await supabase
        .from('customers')
        .select('*')
        .order('created_at', { ascending: false });

      if (error) throw error;
      setCustomers(data || []);
    } catch (error) {
      console.error('Error fetching customers:', error);
    } finally {
      setLoading(false);
    }
  }

  async function handleSubmit(e) {
    e.preventDefault();
    
    try {
      if (editingCustomer) {
        const { error } = await supabase
          .from('customers')
          .update(formData)
          .eq('id', editingCustomer.id);
        
        if (error) throw error;
      } else {
        const { error } = await supabase
          .from('customers')
          .insert([formData]);
        
        if (error) throw error;
      }

      setShowModal(false);
      setEditingCustomer(null);
      setFormData({
        name: '',
        email: '',
        phone: '',
        company: '',
        address: '',
        city: '',
        country: ''
      });
      fetchCustomers();
    } catch (error) {
      console.error('Error saving customer:', error);
      alert('Er is een fout opgetreden bij het opslaan');
    }
  }

  async function handleDelete(id) {
    if (!confirm('Weet je zeker dat je deze klant wilt verwijderen?')) return;

    try {
      const { error } = await supabase
        .from('customers')
        .delete()
        .eq('id', id);

      if (error) throw error;
      fetchCustomers();
    } catch (error) {
      console.error('Error deleting customer:', error);
      alert('Er is een fout opgetreden bij het verwijderen');
    }
  }

  function handleEdit(customer) {
    setEditingCustomer(customer);
    setFormData({
      name: customer.name || '',
      email: customer.email || '',
      phone: customer.phone || '',
      company: customer.company || '',
      address: customer.address || '',
      city: customer.city || '',
      country: customer.country || ''
    });
    setShowModal(true);
  }

  const filteredCustomers = customers.filter(customer =>
    customer.name?.toLowerCase().includes(searchTerm.toLowerCase()) ||
    customer.email?.toLowerCase().includes(searchTerm.toLowerCase()) ||
    customer.company?.toLowerCase().includes(searchTerm.toLowerCase())
  );

  if (loading) {
    return (
      <div className="min-h-screen bg-[#171717] flex items-center justify-center">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-[#9E7FFF]"></div>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-[#171717] text-white p-8">
      <div className="max-w-7xl mx-auto">
        {/* Header */}
        <div className="flex justify-between items-center mb-8">
          <div>
            <h1 className="text-4xl font-bold mb-2 bg-gradient-to-r from-[#9E7FFF] to-[#38bdf8] bg-clip-text text-transparent">
              Klantenlijst
            </h1>
            <p className="text-[#A3A3A3]">{filteredCustomers.length} klanten gevonden</p>
          </div>
          <button
            onClick={() => {
              setEditingCustomer(null);
              setFormData({
                name: '',
                email: '',
                phone: '',
                company: '',
                address: '',
                city: '',
                country: ''
              });
              setShowModal(true);
            }}
            className="bg-[#9E7FFF] hover:bg-[#8b5cf6] text-white px-6 py-3 rounded-xl flex items-center gap-2 transition-colors"
          >
            <Plus className="w-5 h-5" />
            Nieuwe Klant
          </button>
        </div>

        {/* Search */}
        <div className="mb-6 relative">
          <Search className="absolute left-4 top-1/2 transform -translate-y-1/2 text-[#A3A3A3] w-5 h-5" />
          <input
            type="text"
            placeholder="Zoek op naam, email of bedrijf..."
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="w-full bg-[#262626] border border-[#2F2F2F] rounded-xl pl-12 pr-4 py-3 text-white placeholder-[#A3A3A3] focus:outline-none focus:border-[#9E7FFF]"
          />
        </div>

        {/* Customer Grid */}
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          {filteredCustomers.map((customer) => (
            <div
              key={customer.id}
              className="bg-[#262626] rounded-xl p-6 border border-[#2F2F2F] hover:border-[#9E7FFF] transition-all duration-300"
            >
              <div className="flex justify-between items-start mb-4">
                <div className="flex-1">
                  <h3 className="text-xl font-semibold mb-1">{customer.name}</h3>
                  {customer.company && (
                    <p className="text-[#9E7FFF] text-sm">{customer.company}</p>
                  )}
                </div>
                <div className="flex gap-2">
                  <button
                    onClick={() => handleEdit(customer)}
                    className="p-2 hover:bg-[#171717] rounded-lg transition-colors"
                  >
                    <Edit2 className="w-4 h-4 text-[#38bdf8]" />
                  </button>
                  <button
                    onClick={() => handleDelete(customer.id)}
                    className="p-2 hover:bg-[#171717] rounded-lg transition-colors"
                  >
                    <Trash2 className="w-4 h-4 text-[#ef4444]" />
                  </button>
                </div>
              </div>

              <div className="space-y-2 text-sm text-[#A3A3A3]">
                {customer.email && (
                  <p className="flex items-center gap-2">
                    <span>📧</span>
                    {customer.email}
                  </p>
                )}
                {customer.phone && (
                  <p className="flex items-center gap-2">
                    <span>📱</span>
                    {customer.phone}
                  </p>
                )}
                {customer.city && customer.country && (
                  <p className="flex items-center gap-2">
                    <span>📍</span>
                    {customer.city}, {customer.country}
                  </p>
                )}
              </div>
            </div>
          ))}
        </div>

        {filteredCustomers.length === 0 && (
          <div className="text-center py-12">
            <p className="text-[#A3A3A3] text-lg">Geen klanten gevonden</p>
          </div>
        )}

        {/* Modal */}
        {showModal && (
          <div className="fixed inset-0 bg-black/50 flex items-center justify-center p-4 z-50">
            <div className="bg-[#262626] rounded-2xl p-8 max-w-2xl w-full border border-[#2F2F2F]">
              <div className="flex justify-between items-center mb-6">
                <h2 className="text-2xl font-bold">
                  {editingCustomer ? 'Klant Bewerken' : 'Nieuwe Klant'}
                </h2>
                <button
                  onClick={() => setShowModal(false)}
                  className="p-2 hover:bg-[#171717] rounded-lg transition-colors"
                >
                  <X className="w-6 h-6" />
                </button>
              </div>

              <form onSubmit={handleSubmit} className="space-y-4">
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div>
                    <label className="block text-sm font-medium mb-2">Naam *</label>
                    <input
                      type="text"
                      required
                      value={formData.name}
                      onChange={(e) => setFormData({ ...formData, name: e.target.value })}
                      className="w-full bg-[#171717] border border-[#2F2F2F] rounded-xl px-4 py-3 text-white focus:outline-none focus:border-[#9E7FFF]"
                    />
                  </div>

                  <div>
                    <label className="block text-sm font-medium mb-2">Email *</label>
                    <input
                      type="email"
                      required
                      value={formData.email}
                      onChange={(e) => setFormData({ ...formData, email: e.target.value })}
                      className="w-full bg-[#171717] border border-[#2F2F2F] rounded-xl px-4 py-3 text-white focus:outline-none focus:border-[#9E7FFF]"
                    />
                  </div>

                  <div>
                    <label className="block text-sm font-medium mb-2">Telefoon</label>
                    <input
                      type="tel"
                      value={formData.phone}
                      onChange={(e) => setFormData({ ...formData, phone: e.target.value })}
                      className="w-full bg-[#171717] border border-[#2F2F2F] rounded-xl px-4 py-3 text-white focus:outline-none focus:border-[#9E7FFF]"
                    />
                  </div>

                  <div>
                    <label className="block text-sm font-medium mb-2">Bedrijf</label>
                    <input
                      type="text"
                      value={formData.company}
                      onChange={(e) => setFormData({ ...formData, company: e.target.value })}
                      className="w-full bg-[#171717] border border-[#2F2F2F] rounded-xl px-4 py-3 text-white focus:outline-none focus:border-[#9E7FFF]"
                    />
                  </div>

                  <div className="md:col-span-2">
                    <label className="block text-sm font-medium mb-2">Adres</label>
                    <input
                      type="text"
                      value={formData.address}
                      onChange={(e) => setFormData({ ...formData, address: e.target.value })}
                      className="w-full bg-[#171717] border border-[#2F2F2F] rounded-xl px-4 py-3 text-white focus:outline-none focus:border-[#9E7FFF]"
                    />
                  </div>

                  <div>
                    <label className="block text-sm font-medium mb-2">Stad</label>
                    <input
                      type="text"
                      value={formData.city}
                      onChange={(e) => setFormData({ ...formData, city: e.target.value })}
                      className="w-full bg-[#171717] border border-[#2F2F2F] rounded-xl px-4 py-3 text-white focus:outline-none focus:border-[#9E7FFF]"
                    />
                  </div>

                  <div>
                    <label className="block text-sm font-medium mb-2">Land</label>
                    <input
                      type="text"
                      value={formData.country}
                      onChange={(e) => setFormData({ ...formData, country: e.target.value })}
                      className="w-full bg-[#171717] border border-[#2F2F2F] rounded-xl px-4 py-3 text-white focus:outline-none focus:border-[#9E7FFF]"
                    />
                  </div>
                </div>

                <div className="flex gap-4 pt-4">
                  <button
                    type="button"
                    onClick={() => setShowModal(false)}
                    className="flex-1 bg-[#171717] hover:bg-[#2F2F2F] text-white px-6 py-3 rounded-xl transition-colors"
                  >
                    Annuleren
                  </button>
                  <button
                    type="submit"
                    className="flex-1 bg-[#9E7FFF] hover:bg-[#8b5cf6] text-white px-6 py-3 rounded-xl transition-colors"
                  >
                    {editingCustomer ? 'Opslaan' : 'Toevoegen'}
                  </button>
                </div>
              </form>
            </div>
          </div>
        )}
      </div>
    </div>
  );
}
