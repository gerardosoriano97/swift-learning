//
//  StudentsManager.swift
//  
//
//  Created by Gerardo Soriano on 15/07/25.
//

import Foundation

public protocol Manageable {
    func insertStudent(_ student: Student)
    func assignSubjectToStudent(subject: Subject, student: Student, score: Double)
    func generateStudentReport()
    func getApprovedStudents() -> [Student]
    func getReprovedStudents() -> [Student]
    func getAverages() -> [Double]
    func getTotalAverages() -> Double
    func getCoursedSubjects() -> Set<Subject>
}

public class StudentsManager: Manageable {
    var students: [Student]
    
    public init(students: [Student]) {
        self.students = students
    }
    
    public func insertStudent(_ student: Student) {
        students.append(student)
    }
    
    public func assignSubjectToStudent(subject: Subject, student: Student, score: Double) {
        for s in students {
            if student.email.elementsEqual(s.email) {
                s.assignSubject(subject: subject, score: score)
            }
        }
    }
    
    public func generateStudentReport() {
        for student in students {
            print(student.describe())
        }
    }
    
    public func getApprovedStudents() -> [Student] {
        return students.filter { student in return student.isApproved() }
    }
    
    public func getReprovedStudents() -> [Student] {
        return []
    }
    
    public func getAverages() -> [Double] {
        return []
    }
    
    public func getTotalAverages() -> Double {
        return 0.0
    }
    
    public func getCoursedSubjects() -> Set<Subject> {
        return Set<Subject>()
    }
}
