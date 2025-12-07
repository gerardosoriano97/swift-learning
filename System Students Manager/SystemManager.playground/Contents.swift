let math = Subject(name: "Matematicas", teacherName: "Mr. Smith", level: SubjectLevel.intermediate)
let spanish = Subject(name: "Español", teacherName: "Mr. Jefferson", level: .basic)

let soriano = Student(name: "Soriano", age: 27, email: "soriano@example.com", subjects: [math, spanish], scores: [70, 80])
let soto = AdvancedStudent(name: "Soto", age: 28, email: "soto@example.com", subjects: [math, spanish], scores: [80, 50], extraPoints: 12.0)

print(soriano.describe())
print(soto.describe())
