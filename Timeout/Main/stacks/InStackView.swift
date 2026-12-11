import SwiftUI
import Inject
import Supabase


struct cardItem: Decodable, Identifiable {
    let id: UUID
    let question: String
    let answer: String
}


struct NewCard: Encodable {
    let stackId: UUID
    let question: String
    let answer: String

    enum CodingKeys: String, CodingKey {
        case stackId = "stack_id"
        case question, answer
    }
}


struct InStackView: View {
    @ObserveInjection private var inject
    let stack: stackItem
    @State private var cards: [cardItem] = []
    @State private var showAddCard = false


    var body: some View {
        ScrollView{
            VStack(spacing: 12) {
                ForEach(cards) { card in 
                    VStack(alignment: .leading, spacing: 4) {
                        Text(card.question)
                            .font(.custom("BricolageGrotesque-SemiBold", size: 17))
                        Text(card.answer)
                            .foregroundStyle(Color(hex: 0x8A8A8A))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(16)
                    .background(Color(hex: 0x1B1B1B), in: RoundedRectangle(cornerRadius: 16))
                }
            }
            .padding(16)
        }
        .navigationTitle(stack.name)
        .toolbar {
            Button { showAddCard = true } label: {Image(systemName: "plus")}
        }
        .refreshable{
            await load()
        }
        .task {
            await load()
        }
        .sheet(isPresented: $showAddCard, onDismiss: {
            Task{
                await load()
            }
        }){
            AddCardSheet(stackId: stack.id)
                .presentationDetents([.medium])
        }
        .enableInjection()
    }

    private func load() async {
        do {
            cards = try await supabase.from("cards")
                .select("id, question, answer")
                .eq("stack_id", value: stack.id)
                .execute()
                .value
        } catch {
            print("Loading cards failed", error)
        }
    }
}

struct AddCardSheet: View {
    let stackId: UUID
    @Environment(\.dismiss) var dismiss
    @State private var question = ""
    @State private var answer = ""
    @State private var saving = false

    var body: some View {
         VStack(spacing: 16) {
            Text("New card")
                .font(.custom("BricolageGrotesque-Bold", size: 24))
            customTextField(label: "Question", placeholder: "Question", type: .text, text: $question)
            customTextField(label: "Answer", placeholder: "Answer", type: .text, text: $answer)
            BigButton(
                text: saving ? "Adding..." : "Add card",
                onTap: add,
                canContinue: !question.isEmpty && !answer.isEmpty && !saving
            )
        }
        .padding(20)
    }

    private func add(){
        saving = true
        Task {
            defer { saving = false }
            do {
                let userId = supabase.auth.session.user.id
                let row = NewCard(stackId: stackId, question: question, answer: answer)

                try await supabase.from("cards").insert(row).execute()
                dismiss()
            } catch {
                print("Adding card failed", error)
            }
        }
    }
}