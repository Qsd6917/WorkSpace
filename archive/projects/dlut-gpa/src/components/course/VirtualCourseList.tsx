import React, { memo, useCallback } from 'react';
import { FixedSizeList as List } from 'react-window';
import { Course } from '../../types';
import { CourseItem } from './CourseItem';

interface VirtualCourseListProps {
  courses: Course[];
  onRemove: (id: string) => void;
  onEdit: (course: Course) => void;
  onToggle: (id: string) => void;
}

const VirtualCourseList: React.FC<VirtualCourseListProps> = ({
  courses,
  onRemove,
  onEdit,
  onToggle
}) => {
  const Row = useCallback(({ index, style }: { index: number; style: React.CSSProperties }) => {
    const course = courses[index];
    return (
      <div style={style}>
        <CourseItem
          key={course.id}
          course={course}
          onRemove={onRemove}
          onEdit={onEdit}
          onToggle={onToggle}
        />
      </div>
    );
  }, [courses, onRemove, onEdit, onToggle]);

  return (
    <div className="border border-primary/10 rounded-xl overflow-hidden shadow-soft">
      <List
        height={500} // 可根据容器高度动态调整
        itemCount={courses.length}
        itemSize={80} // 每个课程项的高度
        overscanCount={5} // 额外渲染的项目数
      >
        {Row}
      </List>
    </div>
  );
};

export default memo(VirtualCourseList);