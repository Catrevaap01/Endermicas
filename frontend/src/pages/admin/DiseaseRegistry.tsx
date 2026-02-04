import { useEffect, useState } from 'react';
import { Button } from '../../components/Button';
import { Plus, Edit2, Trash2, AlertCircle, CheckCircle } from 'lucide-react';
import { diseaseService } from '../../services/diseaseService';
import type { Disease } from '../../types/case';

export default function DiseaseRegistry() {
    const [diseases, setDiseases] = useState<Disease[]>([]);
    const [loading, setLoading] = useState(true);
    const [isModalOpen, setIsModalOpen] = useState(false);
    const [editingId, setEditingId] = useState<number | null>(null);
    const [error, setError] = useState<string | null>(null);
    const [formData, setFormData] = useState<Partial<Disease>>({
        name: '',
        code: '',
        description: '',
        symptoms: '',
        prevention: '',
        treatment: '',
        is_active: true
    });

    const fetchDiseases = async () => {
        setLoading(true);
        setError(null);
        try {
            const data = await diseaseService.getAll();
            setDiseases(Array.isArray(data) ? data : []);
        } catch (err: any) {
            console.error(err);
            setError('Erro ao carregar doenças. Verifique se o servidor está em execução.');
            setDiseases([]);
        } finally {
            setLoading(false);
        }
    };

    useEffect(() => {
        fetchDiseases();
    }, []);

    const handleEdit = (disease: Disease) => {
        setFormData({
            name: disease.name,
            code: disease.code,
            description: disease.description || '',
            symptoms: disease.symptoms || '',
            prevention: disease.prevention || '',
            treatment: disease.treatment || '',
            is_active: disease.is_active ?? true
        });
        setEditingId(disease.id);
        setIsModalOpen(true);
    };

    const handleDelete = async (id: number) => {
        if (!confirm('Tem a certeza que deseja eliminar esta doença?')) return;
        try {
            await diseaseService.delete(id);
            setDiseases(prev => prev.filter(d => d.id !== id));
        } catch (err: any) {
            alert(err?.response?.data?.message || 'Erro ao eliminar doença');
        }
    };

    const handleSubmit = async (e: React.FormEvent) => {
        e.preventDefault();
        setError(null);
        
        // Validação básica
        if (!formData.name?.trim()) {
            setError('O nome é obrigatório');
            return;
        }
        if (!formData.code?.trim() && !editingId) {
            setError('O código é obrigatório');
            return;
        }

        try {
            if (editingId) {
                await diseaseService.update(editingId, formData);
            } else {
                await diseaseService.create(formData);
            }
            setIsModalOpen(false);
            setEditingId(null);
            setFormData({
                name: '',
                code: '',
                description: '',
                symptoms: '',
                prevention: '',
                treatment: '',
                is_active: true
            });
            fetchDiseases();
        } catch (err: any) {
            const message = err?.response?.data?.message 
                || err?.response?.data?.errors?.code?.[0]
                || 'Erro ao gravar doença';
            setError(message);
        }
    };

    const openNewModal = () => {
        setEditingId(null);
        setError(null);
        setFormData({
            name: '',
            code: '',
            description: '',
            symptoms: '',
            prevention: '',
            treatment: '',
            is_active: true
        });
        setIsModalOpen(true);
    };

    return (
        <div className="space-y-6">
            <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
                <div>
                    <h1 className="text-2xl font-bold text-gray-900 tracking-tight">Registo de Doenças</h1>
                    <p className="text-sm text-gray-500">Gerir doenças monitorizadas e protocolos.</p>
                </div>
                <Button className="rounded-sm" onClick={openNewModal}>
                    <Plus className="h-4 w-4 mr-2" />
                    Adicionar Doença
                </Button>
            </div>

            {error && !isModalOpen && (
                <div className="bg-red-50 border border-red-200 rounded-sm p-4 flex items-center gap-2 text-red-700">
                    <AlertCircle className="h-5 w-5" />
                    <span>{error}</span>
                </div>
            )}

            <div className="bg-white border border-gray-200 rounded-sm shadow-sm overflow-hidden">
                <table className="min-w-full divide-y divide-gray-200">
                    <thead className="bg-slate-50">
                        <tr>
                            <th className="px-6 py-3 text-left text-xs font-semibold text-slate-600 uppercase tracking-wider">Código</th>
                            <th className="px-6 py-3 text-left text-xs font-semibold text-slate-600 uppercase tracking-wider">Nome</th>
                            <th className="px-6 py-3 text-left text-xs font-semibold text-slate-600 uppercase tracking-wider">Sintomas</th>
                            <th className="px-6 py-3 text-left text-xs font-semibold text-slate-600 uppercase tracking-wider">Estado</th>
                            <th className="relative px-6 py-3"><span className="sr-only">Ações</span></th>
                        </tr>
                    </thead>
                    <tbody className="bg-white divide-y divide-gray-200">
                        {loading ? (
                            <tr><td colSpan={5} className="p-6 text-center text-gray-500">A carregar...</td></tr>
                        ) : diseases.length === 0 ? (
                            <tr><td colSpan={5} className="p-6 text-center text-gray-500">Nenhuma doença registada</td></tr>
                        ) : diseases.map((item) => (
                            <tr key={item.id} className="hover:bg-slate-50">
                                <td className="px-6 py-4 whitespace-nowrap text-sm font-mono text-gray-600">{item.code}</td>
                                <td className="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">{item.name}</td>
                                <td className="px-6 py-4 text-sm text-gray-500 max-w-xs truncate">{item.symptoms || '-'}</td>
                                <td className="px-6 py-4 whitespace-nowrap">
                                    <span className={`inline-flex items-center gap-1 px-2 py-1 text-xs font-medium rounded-full ${item.is_active !== false ? 'bg-green-100 text-green-700' : 'bg-gray-100 text-gray-600'}`}>
                                        {item.is_active !== false ? <CheckCircle className="h-3 w-3" /> : null}
                                        {item.is_active !== false ? 'Activa' : 'Inactiva'}
                                    </span>
                                </td>
                                <td className="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                                    <div className="flex justify-end gap-2">
                                        <button onClick={() => handleEdit(item)} className="text-blue-600 hover:text-blue-900 p-1" title="Editar">
                                            <Edit2 className="h-4 w-4" />
                                        </button>
                                        <button onClick={() => handleDelete(item.id)} className="text-red-600 hover:text-red-900 p-1" title="Eliminar">
                                            <Trash2 className="h-4 w-4" />
                                        </button>
                                    </div>
                                </td>
                            </tr>
                        ))}
                    </tbody>
                </table>
            </div>

            {/* Modal */}
            {isModalOpen && (
                <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 backdrop-blur-sm p-4">
                    <div className="bg-white rounded-sm shadow-xl w-full max-w-lg p-6 max-h-[90vh] overflow-y-auto">
                        <h2 className="text-lg font-bold mb-4">{editingId ? 'Editar Doença' : 'Adicionar Nova Doença'}</h2>
                        
                        {error && (
                            <div className="bg-red-50 border border-red-200 rounded-sm p-3 mb-4 flex items-center gap-2 text-red-700 text-sm">
                                <AlertCircle className="h-4 w-4" />
                                <span>{error}</span>
                            </div>
                        )}

                        <form onSubmit={handleSubmit} className="space-y-4">
                            <div className="grid grid-cols-2 gap-4">
                                <div>
                                    <label className="block text-sm font-medium text-gray-700">Nome *</label>
                                    <input
                                        type="text"
                                        required
                                        className="w-full mt-1 px-3 py-2 border border-gray-300 rounded-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                                        value={formData.name}
                                        onChange={e => setFormData({ ...formData, name: e.target.value })}
                                        placeholder="Ex: Malária"
                                    />
                                </div>
                                <div>
                                    <label className="block text-sm font-medium text-gray-700">Código CID *</label>
                                    <input
                                        type="text"
                                        required={!editingId}
                                        className="w-full mt-1 px-3 py-2 border border-gray-300 rounded-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                                        value={formData.code}
                                        onChange={e => setFormData({ ...formData, code: e.target.value.toUpperCase() })}
                                        placeholder="Ex: B50"
                                        disabled={!!editingId}
                                    />
                                    {editingId && <p className="text-xs text-gray-500 mt-1">O código não pode ser alterado</p>}
                                </div>
                            </div>
                            
                            <div>
                                <label className="block text-sm font-medium text-gray-700">Descrição</label>
                                <textarea
                                    rows={2}
                                    className="w-full mt-1 px-3 py-2 border border-gray-300 rounded-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                                    value={formData.description}
                                    onChange={e => setFormData({ ...formData, description: e.target.value })}
                                    placeholder="Breve descrição da doença..."
                                />
                            </div>

                            <div>
                                <label className="block text-sm font-medium text-gray-700">Sintomas</label>
                                <textarea
                                    rows={2}
                                    className="w-full mt-1 px-3 py-2 border border-gray-300 rounded-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                                    value={formData.symptoms}
                                    onChange={e => setFormData({ ...formData, symptoms: e.target.value })}
                                    placeholder="Lista de sintomas comuns..."
                                />
                            </div>

                            <div>
                                <label className="block text-sm font-medium text-gray-700">Prevenção</label>
                                <textarea
                                    rows={2}
                                    className="w-full mt-1 px-3 py-2 border border-gray-300 rounded-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                                    value={formData.prevention}
                                    onChange={e => setFormData({ ...formData, prevention: e.target.value })}
                                    placeholder="Medidas de prevenção..."
                                />
                            </div>

                            <div>
                                <label className="block text-sm font-medium text-gray-700">Tratamento</label>
                                <textarea
                                    rows={2}
                                    className="w-full mt-1 px-3 py-2 border border-gray-300 rounded-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                                    value={formData.treatment}
                                    onChange={e => setFormData({ ...formData, treatment: e.target.value })}
                                    placeholder="Tratamento recomendado..."
                                />
                            </div>

                            <div className="flex items-center gap-2">
                                <input
                                    type="checkbox"
                                    id="is_active"
                                    checked={formData.is_active}
                                    onChange={e => setFormData({ ...formData, is_active: e.target.checked })}
                                    className="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
                                />
                                <label htmlFor="is_active" className="text-sm text-gray-700">Doença activa (visível no sistema)</label>
                            </div>

                            <div className="flex justify-end gap-2 pt-4 border-t">
                                <Button type="button" variant="secondary" onClick={() => { setIsModalOpen(false); setError(null); }}>Cancelar</Button>
                                <Button type="submit">Gravar</Button>
                            </div>
                        </form>
                    </div>
                </div>
            )}
        </div>
    );
}
