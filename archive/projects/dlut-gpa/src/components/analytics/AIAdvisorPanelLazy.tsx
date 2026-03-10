import React, { lazy, Suspense } from 'react';
import { Course } from '../../types';
import { GpaStats } from '../../types/stats';

const AIAdvisorPanel = lazy(() => import('./AIAdvisorPanel'));

interface AIAdvisorPanelLazyProps {
  courses: Course[];
  gpaStats: GpaStats;
  targetGPA: number;
}

const AIAdvisorPanelLazy: React.FC<AIAdvisorPanelLazyProps> = ({ courses, gpaStats, targetGPA }) => {
  return (
    <Suspense fallback={
      <div className="flex items-center justify-center p-8">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary"></div>
        <span className="ml-3 text-main">AI 正在加载...</span>
      </div>
    }>
      <AIAdvisorPanel courses={courses} gpaStats={gpaStats} targetGPA={targetGPA} />
    </Suspense>
  );
};

export default AIAdvisorPanelLazy;