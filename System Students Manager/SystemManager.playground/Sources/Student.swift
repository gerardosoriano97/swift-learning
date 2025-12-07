//
//  Student.swift
//  
//
//  Created by Gerardo Soriano on 14/07/25.
//

import Foundation

public class Student: Describable {
    let name: String
    let age: Int
    let email: String
    var subjects: [Subject]
    var scores: [Double]
    
    public init(name: String, age: Int, email: String, subjects: [Subject], scores: [Double]) {
        self.name = name
        self.age = age
        self.email = email
        self.subjects = subjects
        self.scores = scores
    }
    
    public func describe() -> String {
        var desc: String = """
        -------------------------------
        ESTUDIANTE
        -------------------------------
        Nombre: \(name)
        Edad: \(age)
        Email: \(email)
        Materias:
        """
        
        for subject in subjects {
            desc += "\n\(subject.describe())"
        }
        
        desc += """
        \n-------------------------------
        """
        
        return desc
    }
    
    public func assignSubject(subject: Subject, score: Double) {
        subjects.append(subject)
        scores.append(score)
    }
    
}
