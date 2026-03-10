import React, { useState, useEffect } from 'react';
import { Award, Book, Percent, GraduationCap, XCircle, Save, FlaskConical, Brain, Sparkles } from 'lucide-react';
import { useTranslation } from '../contexts/LanguageContext';
import { useCourseData } from '../hooks/useCourseData';
import { useCourseFilter } from '../hooks/useCourseFilter';
import { Layout } from '../components/layout/Layout';
import { Header } from '../components/layout/Header';
import { CourseFilterBar } from '../components/course/CourseFilterBar';
import { AddCourseForm } from '../components/course/AddCourseForm';
import { CourseList } from '../components/course/CourseList';
import { EditCourseModal } from '../components/course/EditCourseModal';
import { DataManagementModal } from '../components/data/DataManagementModal';
import { ShareableReportModal } from '../components/data/ShareableReportModal';
import { StatsCard } from '../components/analytics/StatsCard';
import { TargetGpaCalculator } from '../components/analytics/TargetGpaCalculator';
import { GraduationProgress } from '../components/analytics/GraduationProgress';
import { ScoreDistributionChart } from '../components/analytics/ScoreDistributionChart';
import { ScoreDistributionHistogram } from '../components/analytics/ScoreDistributionHistogram';
import { GpaSimulationMode } from '../components/analytics/GpaSimulationMode';
import { AcademicRadar } from '../components/analytics/AcademicRadar';
import { lazy, Suspense } from 'react';
const AIAdvisorPanel = lazy(() => import('../components/analytics/AIAdvisorPanel'));
import { ReloadPrompt } from '../components/common/ReloadPrompt';
import { Course } from '../types';
import useDebounce from '../hooks/useDebounce';
import { useLoading } from '../contexts/LoadingContext';

function App() {
  const { t } = useTranslation();
  
  // Data & State
  const { 
    courses, 
    hydrated, 
    method, 
    setMethod, 
    isSandboxMode, 
    originalCourses,
    addCourse, 
    removeCourse, 
    toggleCourse, 
    saveCourse, 
    importData, 
    resetData,
    enterSandbox,
    exitSandbox,
    setAllActive
  } = useCourseData();

  // Filters & Derived Stats
  const {
    searchTerm: rawSearchTerm, setSearchTerm,
    selectedSemesters, setSelectedSemesters,
    filterType, setFilterType,
    filterCore, setFilterCore,
    semesters,
    filteredCourses,
    activeCourses,
    stats,
    originalStats
  } = useCourseFilter(courses, originalCourses, isSandboxMode);

  // 使用防抖处理搜索词
  const [localSearchTerm, setLocalSearchTerm] = useState(rawSearchTerm);
  const debouncedSearchTerm = useDebounce(localSearchTerm, 300);

  // 当防抖搜索词改变时，更新实际的搜索状态
  useEffect(() => {
    setSearchTerm(debouncedSearchTerm);
  }, [debouncedSearchTerm, setSearchTerm]);

  // UI State
  const [logoError, setLogoError] = useState(false);
  const [editingCourse, setEditingCourse] = useState<Course | null>(null);
  const [isDataModalOpen, setIsDataModalOpen] = useState(false);
  const [isShareModalOpen, setIsShareModalOpen] = useState(false);
  const [showSimulation, setShowSimulation] = useState(false);
  const [showRadar, setShowRadar] = useState(false);
  const [showAIAdvisor, setShowAIAdvisor] = useState(false);
  const [simulatedStats, setSimulatedStats] = useState(stats);

  const handleReset = () => {
    if (window.confirm(t('confirm_reset'))) {
      resetData();
      // Reset filters
      setSearchTerm('');
      setSelectedSemesters([]);
      setFilterType('ALL');
      setFilterCore(false);
    }
  };

  const handleToggleAll = (checked: boolean) => {
    if (searchTerm || selectedSemesters.length > 0 || filterType !== 'ALL' || filterCore) {
        const visibleIds = new Set(filteredCourses.map(c => c.id));
        setAllActive(checked, visibleIds);
    } else {
        setAllActive(checked);
    }
  };

  return (
    <Layout
      isSandboxMode={isSandboxMode}
      header={
        <>
          <ReloadPrompt />
          <Header
            isSandboxMode={isSandboxMode}
            logoError={logoError}
            setLogoError={setLogoError}
            onReset={handleReset}
            onDataMgmt={() => setIsDataModalOpen(true)}
            onShare={() => setIsShareModalOpen(true)}
            onEnterSandbox={enterSandbox}
            method={method}
            setMethod={setMethod}
          />
          {hydrated && (
            <div className="flex justify-center gap-3 mt-4 flex-wrap">
              <button
                onClick={() => {
                  setShowSimulation(!showSimulation);
                  setShowRadar(false); // 关闭雷达图模式
                  setShowAIAdvisor(false); // 关闭AI顾问模式
                }}
                className={`px-4 py-2 rounded-lg font-medium transition-colors ${
                  showSimulation
                    ? 'bg-primary text-on-primary'
                    : 'bg-surface text-main border border-primary/20 hover:bg-muted/10'
                }`}
              >
                {showSimulation ? t('hide_simulation') : t('show_simulation')}
              </button>
              <button
                onClick={() => {
                  setShowRadar(!showRadar);
                  setShowSimulation(false); // 关闭模拟器模式
                  setShowAIAdvisor(false); // 关闭AI顾问模式
                }}
                className={`px-4 py-2 rounded-lg font-medium transition-colors ${
                  showRadar
                    ? 'bg-primary text-on-primary'
                    : 'bg-surface text-main border border-primary/20 hover:bg-muted/10'
                }`}
              >
                {showRadar ? t('hide_radar') : t('show_radar')}
              </button>
              <button
                onClick={() => {
                  setShowAIAdvisor(!showAIAdvisor);
                  setShowSimulation(false); // 关闭模拟器模式
                  setShowRadar(false); // 关闭雷达图模式
                }}
                className={`px-4 py-2 rounded-lg font-medium transition-colors flex items-center gap-2 ${
                  showAIAdvisor
                    ? 'bg-indigo-600 text-white'
                    : 'bg-surface text-main border border-primary/20 hover:bg-muted/10'
                }`}
              >
                {showAIAdvisor ? (
                  <>
                    <Sparkles size={16} /> 隐藏AI顾问
                  </>
                ) : (
                  <>
                    <Brain size={16} /> AI学术顾问
                  </>
                )}
              </button>
            </div>
          )}
        </>
      }
      sandboxBanner={isSandboxMode && (
        <div className="fixed bottom-0 left-0 right-0 p-4 z-50 animate-in slide-in-from-bottom-20">
          <div className="max-w-4xl mx-auto bg-amber-900/90 text-white backdrop-blur-md rounded-2xl shadow-2xl p-4 flex flex-col sm:flex-row items-center justify-between gap-4 border border-amber-700/50">
            <div className="flex items-center gap-3">
              <div className="p-2 bg-amber-500 rounded-xl text-white shadow-sm animate-pulse">
                <FlaskConical size={20} />
              </div>
              <div>
                <h4 className="font-bold text-sm">{t('sandbox_active')}</h4>
                <p className="text-xs text-amber-200">{t('sandbox_banner')}</p>
              </div>
            </div>
            <div className="flex gap-3 w-full sm:w-auto">
              <button 
                onClick={() => exitSandbox(false)}
                className="flex-1 sm:flex-none px-4 py-2 bg-white/10 hover:bg-white/20 rounded-xl text-sm font-medium transition-colors flex items-center justify-center gap-2"
              >
                <XCircle size={16} />
                {t('exit_sandbox_discard')}
              </button>
              <button 
                onClick={() => exitSandbox(true)}
                className="flex-1 sm:flex-none px-6 py-2 bg-amber-500 hover:bg-amber-400 text-white rounded-xl text-sm font-bold shadow-lg shadow-amber-900/50 transition-colors flex items-center justify-center gap-2"
              >
                <Save size={16} />
                {t('exit_sandbox_save')}
              </button>
            </div>
          </div>
        </div>
      )}
    >

      {/* Modals */}
      {editingCourse && (
        <EditCourseModal 
            course={editingCourse} 
            isOpen={true} 
            onClose={() => setEditingCourse(null)} 
            onSave={(id, name, credits, score, semester, type, isCore) => {
              saveCourse(id, name, credits, score, semester, type, isCore);
              setEditingCourse(null);
            }} 
            existingSemesters={semesters}
        />
      )}

      <DataManagementModal 
        isOpen={isDataModalOpen}
        onClose={() => setIsDataModalOpen(false)}
        courses={courses}
        onImport={importData}
      />
      
      <ShareableReportModal 
         isOpen={isShareModalOpen}
         onClose={() => setIsShareModalOpen(false)}
         stats={stats}
         courses={activeCourses}
      />

      {/* Top Stats Row */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 lg:gap-6 mb-8">
        <StatsCard
          title={t('total_gpa')}
          value={showSimulation ? simulatedStats.weightedGpa.toFixed(3) : stats.weightedGpa.toFixed(3)}
          icon={<Award className="text-white" size={24} />}
          description={showSimulation 
            ? t('based_on_credits', simulatedStats.totalCredits) 
            : t('based_on_credits', stats.totalCredits)}
          colorClass="bg-gradient-to-br from-primary to-blue-900 text-white shadow-lg shadow-blue-900/20"
          comparisonValue={originalStats?.weightedGpa.toFixed(3)}
          isSandbox={isSandboxMode || showSimulation}
        />
        <StatsCard
          title={t('compulsory_gpa')}
          value={showSimulation ? simulatedStats.compulsoryWeightedGpa.toFixed(3) : stats.compulsoryWeightedGpa.toFixed(3)}
          icon={<Book className="text-purple-600 dark:text-purple-400" size={24} />}
          description={showSimulation 
            ? t('compulsory_desc', simulatedStats.compulsoryCredits) 
            : t('compulsory_desc', stats.compulsoryCredits)}
          colorClass="bg-surface text-main border-l-4 border-purple-500 shadow-lg"
          comparisonValue={originalStats?.compulsoryWeightedGpa.toFixed(3)}
          isSandbox={isSandboxMode || showSimulation}
        />
        <StatsCard
          title={t('avg_score')}
          value={showSimulation ? simulatedStats.weightedAverageScore.toFixed(2) : stats.weightedAverageScore.toFixed(2)}
          icon={<Percent className="text-emerald-600 dark:text-emerald-400" size={24} />}
          description={t('hundred_scale')}
          colorClass="bg-surface text-main border-l-4 border-emerald-500 shadow-lg"
          comparisonValue={originalStats?.weightedAverageScore.toFixed(2)}
          isSandbox={isSandboxMode || showSimulation}
        />
        <StatsCard
          title={t('course_count')}
          value={showSimulation ? simulatedStats.courseCount : activeCourses.length}
          icon={<GraduationCap className="text-primary" size={24} />}
          description={showSimulation 
            ? t('selected_total', simulatedStats.courseCount) 
            : t('selected_total', courses.length)}
          colorClass="bg-surface text-main shadow-lg"
          comparisonValue={originalStats?.courseCount}
          isSandbox={isSandboxMode || showSimulation}
        />
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-8 items-start">
        {/* Left Column: Input and List */}
        <div className="lg:col-span-2 space-y-6">
          <AddCourseForm 
              onAdd={addCourse} 
              existingNames={courses.map(c => c.name)}
              existingSemesters={semesters}
          />
          
          <CourseFilterBar
            selectedSemesters={selectedSemesters}
            setSelectedSemesters={setSelectedSemesters}
            filterType={filterType}
            setFilterType={setFilterType}
            filterCore={filterCore}
            setFilterCore={setFilterCore}
            searchTerm={localSearchTerm}
            onSearchChange={setLocalSearchTerm}
            semesters={semesters}
            isSandboxMode={isSandboxMode}
          />
          
          <CourseList 
              courses={filteredCourses} 
              onRemove={removeCourse} 
              onEdit={setEditingCourse}
              onToggle={toggleCourse}
              onToggleAll={handleToggleAll}
          />
        </div>

        {/* Right Column: Visualization */}
        <div className="lg:col-span-1 space-y-6 lg:sticky lg:top-24 h-fit pb-10">
          {showSimulation ? (
            <GpaSimulationMode
              courses={courses}
              method={method}
              onSimulatedStats={setSimulatedStats}
            />
          ) : showRadar ? (
            <AcademicRadar courses={activeCourses} />
          ) : showAIAdvisor ? (
              <Suspense fallback={
                <div className="flex items-center justify-center p-8">
                  <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary"></div>
                  <span className="ml-3 text-main">AI 正在加载...</span>
                </div>
              }>
                <AIAdvisorPanel
                  courses={courses}
                  gpaStats={stats}
                  targetGPA={3.5} // 默认目标GPA，可以从上下文中获取或允许用户设置
                />
              </Suspense>
          ) : (
            <>
              <ScoreDistributionChart stats={stats} />

              <ScoreDistributionHistogram stats={stats} />

              <TargetGpaCalculator currentGpa={stats.weightedGpa} currentCredits={stats.totalCredits} />
              <GraduationProgress courses={activeCourses} totalCredits={stats.totalCredits} />
            </>
          )}
        </div>
      </div>
    </Layout>
  );
}

export default App;
