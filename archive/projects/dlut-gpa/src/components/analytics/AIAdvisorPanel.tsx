import React, { useState, useEffect } from 'react';
import { BookOpen, Target, TrendingUp, AlertTriangle, Lightbulb, Clock, BarChart3 } from 'lucide-react';
import { useTranslation } from '../contexts/TranslationContext';
import { Course, GpaStats } from '../types';
import { getAIRecommendations, StudentProfile } from '../services/aiAdvisorService';
import { AIDashboardData, Recommendation, LearningStrategy } from '../types/aiAdvisor';

interface AIAdvisorPanelProps {
  courses: Course[];
  gpaStats: GpaStats;
  targetGPA: number;
}

const AIAdvisorPanel: React.FC<AIAdvisorPanelProps> = ({ courses, gpaStats, targetGPA }) => {
  const { t } = useTranslation();
  const [aiData, setAiData] = useState<AIDashboardData | null>(null);
  const [loading, setLoading] = useState(true);
  const [activeTab, setActiveTab] = useState<'recommendations' | 'strategies' | 'analysis'>('recommendations');
  const [studentProfile, setStudentProfile] = useState<StudentProfile>({
    id: 'current-student',
    courses: [],
    gpaStats: {} as GpaStats,
    strengths: [],
    weaknesses: [],
    preferredSchedule: 'flexible',
    studyHoursPerWeek: 20,
    targetGPA: 3.5,
    careerGoals: []
  });

  useEffect(() => {
    // Initialize student profile
    const profile: StudentProfile = {
      id: 'current-student',
      courses,
      gpaStats,
      strengths: [],
      weaknesses: [],
      preferredSchedule: 'flexible',
      studyHoursPerWeek: 20,
      targetGPA,
      careerGoals: ['Software Engineering', 'Data Science'] // Default career goals
    };

    setStudentProfile(profile);

    // Get AI recommendations
    const aiRecommendations = getAIRecommendations(profile);
    setAiData(aiRecommendations);
    setLoading(false);
  }, [courses, gpaStats, targetGPA]);

  if (loading) {
    return (
      <div className="flex items-center justify-center p-8">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary"></div>
        <span className="ml-3 text-main">AI 正在分析您的学术表现...</span>
      </div>
    );
  }

  if (!aiData) {
    return (
      <div className="p-8 text-center text-muted">
        <AlertTriangle className="mx-auto h-12 w-12 text-muted/50" />
        <p className="mt-2">无法生成 AI 建议，请稍后重试</p>
      </div>
    );
  }

  return (
    <div className="bg-surface rounded-2xl shadow-soft border border-primary/10 overflow-hidden">
      <div className="bg-gradient-to-r from-primary/5 to-secondary/5 p-6 border-b border-primary/10">
        <div className="flex items-center gap-3">
          <div className="p-2 bg-primary/10 rounded-lg">
            <Lightbulb className="h-6 w-6 text-primary" />
          </div>
          <div>
            <h2 className="text-xl font-bold text-main">AI 学术顾问</h2>
            <p className="text-sm text-muted">基于您当前表现的智能建议</p>
          </div>
        </div>
      </div>

      <div className="p-1 bg-primary/5">
        <div className="flex border-b border-primary/10">
          <button
            className={`flex-1 py-3 px-4 text-center font-medium text-sm ${
              activeTab === 'recommendations'
                ? 'text-primary border-b-2 border-primary bg-primary/5'
                : 'text-muted hover:text-main'
            }`}
            onClick={() => setActiveTab('recommendations')}
          >
            <div className="flex items-center justify-center gap-2">
              <Target size={16} />
              课程推荐
            </div>
          </button>
          <button
            className={`flex-1 py-3 px-4 text-center font-medium text-sm ${
              activeTab === 'strategies'
                ? 'text-primary border-b-2 border-primary bg-primary/5'
                : 'text-muted hover:text-main'
            }`}
            onClick={() => setActiveTab('strategies')}
          >
            <div className="flex items-center justify-center gap-2">
              <BookOpen size={16} />
              学习策略
            </div>
          </button>
          <button
            className={`flex-1 py-3 px-4 text-center font-medium text-sm ${
              activeTab === 'analysis'
                ? 'text-primary border-b-2 border-primary bg-primary/5'
                : 'text-muted hover:text-main'
            }`}
            onClick={() => setActiveTab('analysis')}
          >
            <div className="flex items-center justify-center gap-2">
              <BarChart3 size={16} />
              技能分析
            </div>
          </button>
        </div>
      </div>

      <div className="p-6">
        {activeTab === 'recommendations' && (
          <RecommendationsTab recommendations={aiData.recommendations} />
        )}
        
        {activeTab === 'strategies' && (
          <LearningStrategiesTab 
            strategies={aiData.learningStrategies} 
            courses={courses} 
          />
        )}
        
        {activeTab === 'analysis' && (
          <AnalysisTab 
            academicRisks={aiData.academicRisks} 
            skillGapAnalysis={aiData.skillGapAnalysis}
            targetGPA={targetGPA}
            currentGPA={gpaStats.weightedGpa}
          />
        )}
      </div>
    </div>
  );
};

// Recommendations Tab Component
const RecommendationsTab: React.FC<{ recommendations: Recommendation[] }> = ({ recommendations }) => {
  return (
    <div className="space-y-4">
      <h3 className="font-bold text-lg text-main mb-4">为您推荐的课程</h3>
      
      {recommendations.length === 0 ? (
        <div className="text-center py-8 text-muted">
          <Target className="mx-auto h-12 w-12 text-muted/50" />
          <p className="mt-2">暂时没有推荐课程</p>
        </div>
      ) : (
        <div className="grid gap-4">
          {recommendations.map((rec, index) => (
            <div 
              key={rec.courseId} 
              className={`p-4 rounded-xl border ${
                index === 0 
                  ? 'border-primary/30 bg-primary/5 ring-1 ring-primary/20' 
                  : 'border-primary/10 bg-background/50'
              }`}
            >
              <div className="flex justify-between items-start">
                <div>
                  <h4 className="font-bold text-main flex items-center gap-2">
                    {rec.courseName}
                    {index === 0 && (
                      <span className="text-xs bg-yellow-500/10 text-yellow-700 dark:text-yellow-300 px-2 py-1 rounded-full">
                        最佳推荐
                      </span>
                    )}
                  </h4>
                  <p className="text-sm text-muted mt-1">{rec.reason}</p>
                </div>
                <div className="text-right">
                  <div className="flex items-center gap-2">
                    <span className={`px-2.5 py-1 rounded-full text-xs font-bold ${
                      rec.successProbability > 0.8 
                        ? 'bg-emerald-500/10 text-emerald-700 dark:text-emerald-300' 
                        : rec.successProbability > 0.6 
                          ? 'bg-amber-500/10 text-amber-700 dark:text-amber-300' 
                          : 'bg-red-500/10 text-red-700 dark:text-red-300'
                    }`}>
                      成功率 {(rec.successProbability * 100).toFixed(0)}%
                    </span>
                  </div>
                  <div className="text-xs text-muted mt-1">
                    预计成绩: <span className="font-bold text-main">{rec.predictedGrade.toFixed(1)}</span>
                  </div>
                </div>
              </div>
              
              <div className="mt-3 pt-3 border-t border-primary/10 flex justify-between text-sm">
                <div>
                  <span className="text-muted">置信度:</span>{' '}
                  <span className="font-medium text-main">{(rec.confidence * 100).toFixed(0)}%</span>
                </div>
                <div>
                  <Clock size={14} className="inline mr-1" />
                  <span className="text-muted">建议每周投入:</span>{' '}
                  <span className="font-medium text-main">{rec.suggestedStudyTime}小时</span>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
};

// Learning Strategies Tab Component
const LearningStrategiesTab: React.FC<{ strategies: LearningStrategy[], courses: Course[] }> = ({ strategies, courses }) => {
  return (
    <div className="space-y-4">
      <h3 className="font-bold text-lg text-main mb-4">个性化学习策略</h3>
      
      {strategies.length === 0 ? (
        <div className="text-center py-8 text-muted">
          <BookOpen className="mx-auto h-12 w-12 text-muted/50" />
          <p className="mt-2">暂时没有学习策略建议</p>
        </div>
      ) : (
        <div className="space-y-5">
          {strategies.map(strategy => {
            const course = courses.find(c => c.id === strategy.courseId) || 
                          { name: 'Unknown Course' }; // Fallback if course not found
            
            return (
              <div key={strategy.courseId} className="p-5 bg-background/50 rounded-xl border border-primary/10">
                <h4 className="font-bold text-main flex items-center gap-2 mb-3">
                  <BookOpen size={18} className="text-primary" />
                  {course.name}
                </h4>
                
                <div className="mb-4">
                  <h5 className="font-semibold text-sm text-main mb-2">学习策略:</h5>
                  <ul className="space-y-2">
                    {strategy.strategies.map((item, idx) => (
                      <li key={idx} className="flex items-start">
                        <span className="text-primary mr-2">•</span>
                        <span className="text-sm text-main">{item}</span>
                      </li>
                    ))}
                  </ul>
                </div>
                
                <div className="mb-4">
                  <h5 className="font-semibold text-sm text-main mb-2">推荐资源:</h5>
                  <ul className="space-y-2">
                    {strategy.resources.map((resource, idx) => (
                      <li key={idx} className="flex items-start">
                        <span className="text-primary mr-2">•</span>
                        <span className="text-sm text-main">{resource}</span>
                      </li>
                    ))}
                  </ul>
                </div>
                
                <div className="flex justify-between items-center pt-3 border-t border-primary/10">
                  <span className={`px-2.5 py-1 rounded-full text-xs font-bold ${
                    strategy.difficultyAssessment === 'high' 
                      ? 'bg-red-500/10 text-red-700 dark:text-red-300' 
                      : strategy.difficultyAssessment === 'medium' 
                        ? 'bg-amber-500/10 text-amber-700 dark:text-amber-300' 
                        : 'bg-emerald-500/10 text-emerald-700 dark:text-emerald-300'
                  }`}>
                    {strategy.difficultyAssessment === 'high' ? '高难度' : 
                     strategy.difficultyAssessment === 'medium' ? '中等难度' : '低难度'}
                  </span>
                  <span className="text-sm text-muted">{strategy.timeline}</span>
                </div>
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
};

// Analysis Tab Component
const AnalysisTab: React.FC<{ 
  academicRisks: string[], 
  skillGapAnalysis: AIDashboardData['skillGapAnalysis'],
  targetGPA: number,
  currentGPA: number
}> = ({ academicRisks, skillGapAnalysis, targetGPA, currentGPA }) => {
  return (
    <div className="space-y-6">
      <div>
        <h3 className="font-bold text-lg text-main mb-4 flex items-center gap-2">
          <TrendingUp size={20} className="text-primary" />
          GPA 进度分析
        </h3>
        
        <div className="grid grid-cols-2 gap-4">
          <div className="bg-background/50 p-4 rounded-xl border border-primary/10">
            <div className="text-sm text-muted mb-1">当前 GPA</div>
            <div className="text-2xl font-bold text-main">{currentGPA.toFixed(2)}</div>
            <div className="w-full bg-primary/10 rounded-full h-2 mt-2">
              <div 
                className="bg-primary h-2 rounded-full" 
                style={{ width: `${Math.min(100, (currentGPA / 4.0) * 100)}%` }}
              ></div>
            </div>
          </div>
          
          <div className="bg-background/50 p-4 rounded-xl border border-primary/10">
            <div className="text-sm text-muted mb-1">目标 GPA</div>
            <div className="text-2xl font-bold text-primary">{targetGPA.toFixed(2)}</div>
            <div className="w-full bg-primary/10 rounded-full h-2 mt-2">
              <div 
                className="bg-secondary h-2 rounded-full" 
                style={{ width: `${Math.min(100, (targetGPA / 4.0) * 100)}%` }}
              ></div>
            </div>
          </div>
        </div>
        
        {targetGPA > currentGPA && (
          <div className="mt-4 p-3 bg-amber-500/10 border border-amber-500/20 rounded-lg">
            <div className="flex items-center gap-2 text-amber-700 dark:text-amber-300">
              <AlertTriangle size={16} />
              <span className="text-sm font-medium">
                要达到目标GPA，您需要在未来的课程中平均获得约{' '}
                <strong>{Math.min(100, Math.max(60, 60 + ((targetGPA - currentGPA) * 10))).toFixed(0)}分</strong>
              </span>
            </div>
          </div>
        )}
      </div>
      
      <div>
        <h3 className="font-bold text-lg text-main mb-4 flex items-center gap-2">
          <AlertTriangle size={20} className="text-primary" />
          学术风险提醒
        </h3>
        
        {academicRisks.length > 0 ? (
          <div className="space-y-3">
            {academicRisks.map((risk, index) => (
              <div 
                key={index} 
                className="p-3 bg-red-500/5 border border-red-500/20 rounded-lg flex items-start"
              >
                <AlertTriangle size={16} className="text-red-500 mt-0.5 mr-2 flex-shrink-0" />
                <span className="text-sm text-main">{risk}</span>
              </div>
            ))}
          </div>
        ) : (
          <div className="p-4 bg-emerald-500/5 border border-emerald-500/20 rounded-lg text-center">
            <span className="text-emerald-700 dark:text-emerald-300">未检测到明显的学术风险</span>
          </div>
        )}
      </div>
      
      <div>
        <h3 className="font-bold text-lg text-main mb-4 flex items-center gap-2">
          <BarChart3 size={20} className="text-primary" />
          技能差距分析
        </h3>
        
        {skillGapAnalysis.length > 0 ? (
          <div className="space-y-3">
            {skillGapAnalysis
              .sort((a, b) => b.improvementPriority - a.improvementPriority) // Sort by priority
              .map((skill, index) => (
                <div key={index} className="p-3 bg-background/50 border border-primary/10 rounded-lg">
                  <div className="flex justify-between items-center mb-2">
                    <span className="font-medium text-main">{skill.skill}</span>
                    <span className={`text-xs px-2 py-1 rounded-full ${
                      skill.improvementPriority >= 4 
                        ? 'bg-red-500/10 text-red-700 dark:text-red-300' 
                        : skill.improvementPriority >= 3 
                          ? 'bg-amber-500/10 text-amber-700 dark:text-amber-300' 
                          : 'bg-emerald-500/10 text-emerald-700 dark:text-emerald-300'
                    }`}>
                      {skill.improvementPriority >= 4 ? '高优先级' : 
                       skill.improvementPriority >= 3 ? '中优先级' : '低优先级'}
                    </span>
                  </div>
                  
                  <div className="flex items-center gap-3">
                    <div className="flex-1">
                      <div className="w-full bg-primary/10 rounded-full h-2">
                        <div 
                          className="bg-primary h-2 rounded-full" 
                          style={{ width: `${skill.proficiency * 100}%` }}
                        ></div>
                      </div>
                    </div>
                    <span className="text-sm text-muted w-10 text-right">
                      {(skill.proficiency * 100).toFixed(0)}%
                    </span>
                  </div>
                  
                  <div className="mt-2 text-xs text-muted">
                    当前熟练度: {(skill.proficiency * 100).toFixed(0)}% | 
                    改进优先级: {skill.improvementPriority}/5
                  </div>
                </div>
              ))}
          </div>
        ) : (
          <div className="text-center py-4 text-muted">
            暂无技能分析数据
          </div>
        )}
      </div>
    </div>
  );
};

export default AIAdvisorPanel;