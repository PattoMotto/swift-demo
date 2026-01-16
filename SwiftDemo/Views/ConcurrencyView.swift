import SwiftUI
import Combine

struct ConcurrencyView: View {
    @StateObject var viewModel = ConcurrencyViewModel()
    private var taskMap: [String: Bool] {
        [
            "Async let:": viewModel.isAsyncLetLoading,
            "Task group:": viewModel.isTaskGroupLoading
        ]
    }
    private var keys: [String] { taskMap.keys.sorted() }

    var body: some View {
        VStack {
            ForEach(keys, id: \.self) { key in
                if let value = taskMap[key] {
                    taskView(
                        title: key,
                        status: value
                    )
                }
            }
        }
        .padding()
        .containerRelativeFrame(.horizontal)
        .task(priority: .background) {
            await viewModel.asyncLet()
        }
        .task(priority: .background) {
            await viewModel.taskGroup()
        }
    }

    @ViewBuilder
    func taskView(title: String, status: Bool) -> some View {
        HStack {
            Text(title)
            Spacer()
            Text(status ? "🐌" : "✅")
        }
    }
}

class ConcurrencyViewModel: ObservableObject {
    @Published var isAsyncLetLoading: Bool = true
    @Published var isTaskGroupLoading: Bool = true

    func asyncLet() async {
        print("Start async let")
        async let a: () = taskA()
        async let b: () = taskB()
        async let c: () = taskC()
        _ = await (a, b, c)

        isAsyncLetLoading = false
        print("End async let")
    }

    func taskGroup() async {
        print("Start task group")
        await withTaskGroup { group in
            group.addTask(operation: taskA)
            group.addTask(operation: taskB)
            group.addTask(operation: taskC)

            await group.waitForAll()
        }
        isTaskGroupLoading = false
        print("End task group")
    }

    func taskA() async {
        print("Task A: started")
        try? await Task
            .sleep(for: .seconds(UInt8.random(in: 1...5)))
        print("Task A: completed")
    }

    func taskB() async {
        print("Task B: started")
        try? await Task
            .sleep(for: .seconds(UInt8.random(in: 1...5)))
        print("Task B: completed")
    }

    func taskC() async {
        print("Task C: started")
        try? await Task
            .sleep(for: .seconds(UInt8.random(in: 1...5)))
        print("Task C: completed")
    }
}

#Preview {
    ConcurrencyView()
}
