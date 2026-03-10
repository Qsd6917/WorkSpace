import React, { useState, useMemo } from 'react';
import { Course } from '../../types';
import { X, CheckCircle2, Circle, Calculator, RefreshCw } from 'lucide-react';
import { calculateStats } from '../../services/gpaService';

interface ApplicationCalculatorProps {
  isOpen: boolean;
  onClose: () => void;
  courses: Course[];
  onUpdateCourse: (course: Course) => void;
}

export const ApplicationCalculator: React.FC<ApplicationCalculatorProps> = ({
  isOpen,
  onClose,
  courses,
  onUpdateCourse,
}) => {
  // Local state for temporary filtering (e.g. exclude PE, exclude Optional)
  const [excludePE, setExcludePE] = useState(true);
  const [excludeOptional, setExcludeOptional] = useState(true);

  if (!isOpen) return null;

  const filteredCourses = useMemo(() => {
    return courses.filter(c => {
      if (!c.isActive) return false;
      if (excludePE && c.name.includes('体育')) return false;
      if (excludeOptional && c.type === '任选') return false;
      return true;
    });
  }, [courses, excludePE, excludeOptional]);

  const stats = calculateStats(filteredCourses);

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/50 backdrop-blur-sm animate-in fade-in duration-200">
      <div className="bg-white rounded-2xl shadow-2xl w-full max-w-4xl overflow-hidden animate-in zoom-in-95 duration-200 flex flex-col max-h-[90vh]">
        <div className="flex items-center justify-between p-6 border-b border-gray-100 bg-gray-50/50">
          <h3 className="text-lg font-bold text-gray-800 flex items-center gap-2">
            <Calculator size={20} className="text-dlut-blue" />
            留学申请 GPA 计算器
          </h3>
          <button onClick={onClose} className="p-2 hover:bg-gray-200 rounded-full transition-colors">
            <X size={20} className="text-gray-500" />
          </button>
        </div>
        
        <div className="flex-1 overflow-y-auto p-6">
            <div className="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
                <div className="bg-indigo-50 p-6 rounded-2xl border border-indigo-100">
                    <p className="text-xs font-bold text-indigo-400 uppercase tracking-wider mb-2">申请 GPA (WES)</p>
                    <h2 className="text-4xl font-black text-indigo-900">{stats.weightedGpa.toFixed(3)}</h2>
                    <p className="text-sm text-indigo-600 mt-2 font-medium">基于 {stats.totalCredits} 学分</p>
                </div>
                
                <div className="md:col-span-2 bg-white border border-gray-100 p-6 rounded-2xl shadow-sm">
                    <h4 className="text-sm font-bold text-gray-700 mb-4 flex items-center gap-2">
                        <RefreshCw size={16} className="text-gray-400" />
                        计算规则配置
                    </h4>
                    <div className="space-y-3">
                        <label className="flex items-center gap-3 p-3 rounded-xl hover:bg-gray-50 transition-colors cursor-pointer border border-transparent hover:border-gray-100">
                            <input 
                                type="checkbox" 
                                checked={excludePE} 
                                onChange={e => setExcludePE(e.target.checked)} 
                                className="w-5 h-5 rounded border-gray-300 text-dlut-blue focus:ring-dlut-blue"
                            />
                            <div className="flex-1">
                                <span className="font-bold text-gray-800 text-sm">排除体育课</span>
                                <p className="text-xs text-gray-500">通常 WES 认证不计算体育课程学分</p>
                            </div>
                        </label>
                        
                        <label className="flex items-center gap-3 p-3 rounded-xl hover:bg-gray-50 transition-colors cursor-pointer border border-transparent hover:border-gray-100">
                            <input 
                                type="checkbox" 
                                checked={excludeOptional} 
                                onChange={e => setExcludeOptional(e.target.checked)} 
                                className="w-5 h-5 rounded border-gray-300 text-dlut-blue focus:ring-dlut-blue"
                            />
                            <div className="flex-1">
                                <span className="font-bold text-gray-800 text-sm">排除任选课</span>
                                <p className="text-xs text-gray-500">排除非核心通识选修课</p>
                            </div>
                        </label>
                    </div>
                </div>
            </div>
            
            <h4 className="text-sm font-bold text-gray-700 mb-4">包含课程列表 ({filteredCourses.length})</h4>
            <div className="space-y-2">
                {filteredCourses.map(c => (
                    <div key={c.id} className="flex items-center justify-between p-3 bg-gray-50 rounded-xl border border-gray-100 text-sm">
                        <span className="font-medium text-gray-800">{c.name}</span>
                        <div className="flex gap-4 text-gray-500 font-mono">
                            <span>{c.score}分</span>
                            <span>{c.credits}学分</span>
                        </div>
                    </div>
                ))}
            </div>
        </div>
        
        <div className="p-6 border-t border-gray-100 bg-gray-50/50 flex justify-end">
             <button onClick={onClose} className="px-6 py-2 bg-white border border-gray-200 hover:bg-gray-50 text-gray-700 font-bold rounded-xl transition-colors shadow-sm">
                 关闭
             </button>
        </div>
      </div>
    </div>
  );
};
