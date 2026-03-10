import { Course, GpaStats, CalculationMethod } from '../../../types';
import { getAIRecommendations, StudentProfile } from '../aiAdvisorService';

// Create mock data for testing
const mockCourses: Course[] = [
  {
    id: 'math1',
    name: '高等数学A',
    credits: 5,
    score: 92,
    gpa: 4.2,
    isActive: true,
    semester: '2023-1',
    type: '必修',
    isCore: true
  },
  {
    id: 'phys1',
    name: '大学物理',
    credits: 4,
    score: 85,
    gpa: 3.5,
    isActive: true,
    semester: '2023-1',
    type: '必修',
    isCore: true
  },
  {
    id: 'eng1',
    name: '大学英语',
    credits: 3,
    score: 78,
    gpa: 2.8,
    isActive: true,
    semester: '2023-1',
    type: '必修'
  },
  {
    id: 'cs1',
    name: '计算机科学导论',
    credits: 3,
    score: 95,
    gpa: 4.5,
    isActive: true,
    semester: '2023-1',
    type: '必修',
    isCore: true
  }
];

const mockGpaStats: GpaStats = {
  totalCredits: 15,
  weightedGpa: 3.7,
  weightedAverageScore: 87.5,
  courseCount: 4,
  scoreDistribution: [
    { name: '90-100', value: 2 },
    { name: '80-89', value: 1 },
    { name: '70-79', value: 1 },
    { name: '60-69', value: 0 },
    { name: '<60', value: 0 }
  ],
  compulsoryCredits: 15,
  compulsoryWeightedGpa: 3.7
};

// Create a test student profile
const testStudentProfile: StudentProfile = {
  id: 'test-student-1',
  courses: mockCourses,
  gpaStats: mockGpaStats,
  strengths: ['Computer Science'], // Based on high CS score
  weaknesses: ['English'],         // Based on lower English score
  preferredSchedule: 'morning',
  studyHoursPerWeek: 25,
  targetGPA: 3.8,
  careerGoals: ['Software Engineering', 'Artificial Intelligence']
};

console.log('🧪 开始测试 AI 学术顾问功能...\n');

try {
  // Test the AI recommendations
  const recommendations = getAIRecommendations(testStudentProfile);
  
  console.log('✅ AI 推荐功能测试通过\n');
  
  // Display results
  console.log('📊 AI 分析结果:');
  console.log('------------------');
  
  console.log('\n📈 课程推荐 (按成功率排序):');
  recommendations.recommendations.forEach((rec, index) => {
    console.log(`${index + 1}. ${rec.courseName}`);
    console.log(`   - 成功率: ${(rec.successProbability * 100).toFixed(1)}%`);
    console.log(`   - 预计成绩: ${rec.predictedGrade.toFixed(1)}`);
    console.log(`   - 置信度: ${(rec.confidence * 100).toFixed(1)}%`);
    console.log(`   - 建议每周学习时间: ${rec.suggestedStudyTime}小时`);
    console.log(`   - 推荐理由: ${rec.reason}`);
    console.log('');
  });
  
  console.log('\n📚 学习策略建议:');
  recommendations.learningStrategies.forEach(strategy => {
    console.log(`• ${strategy.courseId}:`);
    console.log(`  - 学习策略: ${strategy.strategies.join(', ')}`);
    console.log(`  - 推荐资源: ${strategy.resources.join(', ')}`);
    console.log(`  - 难度评估: ${strategy.difficultyAssessment}`);
    console.log(`  - 时间安排: ${strategy.timeline}`);
    console.log('');
  });
  
  console.log('\n⚠️  学术风险提醒:');
  if (recommendations.academicRisks.length > 0) {
    recommendations.academicRisks.forEach(risk => {
      console.log(`• ${risk}`);
    });
  } else {
    console.log('  未检测到明显的学术风险');
  }
  
  console.log('\n🎯 技能差距分析:');
  recommendations.skillGapAnalysis.forEach(skill => {
    console.log(`• ${skill.skill}: 熟练度 ${(skill.proficiency * 100).toFixed(1)}%, 优先级 ${skill.improvementPriority}/5`);
  });
  
  console.log('\n📈 里程碑预测:');
  console.log(`• 达到目标GPA的预估日期: ${recommendations.milestonePredictions.targetGpaDate ? recommendations.milestonePredictions.targetGpaDate.toISOString() : '数据不足'}`);
  console.log(`• 预计毕业日期: ${recommendations.milestonePredictions.graduationProjection.toISOString()}`);
  
  console.log('\n🎉 所有测试通过！AI 学术顾问功能运行正常');
  
} catch (error) {
  console.error('❌ 测试失败:', error);
  process.exit(1);
}