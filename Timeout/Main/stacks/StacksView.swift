import SwiftUI
import Inject
import Supabase

struct Stack: Encodable {
    let userId: UUID
    let name: String

    enum CodingKeys: String, CodingKey {
        case userId = "owner_id"
        case name = "stack_name"
    }
}

struct stackItem: Decodable, Identifiable {
    let id: UUID
    let name: String

    enum CodingKeys: String, CodingKey {
        case id
        case name = "stack_name"
    }
}
struct StacksView: View {
    @ObserveInjection private var inject
    @State private var showCreateStack = false
    @State private var stacks: [stackItem] = []

    var body: some View {
        NavigationStack {
            VStack {
                /* HStack {
                    Text("Stacks")
                        .font(.custom("BricolageGrotesque-Bold", size: 36))
                    Spacer()
                    Button {
                        showCreateStack = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .buttonStyle(.glass)
                    .buttonBorderShape(.circle) 
                }
                .padding(.top, 16)
                .padding(.horizontal, 16)
 */
                ScrollView {
                    VStack {
                        ForEach (stacks) { stack in
                            NavigationLink {
                                InStackView(stack: stack)
                            } label: {
                                Text(stack.name)
                                    .font(.custom("BricolageGrotesque-SemiBold", size: 18))
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.horizontal, 16)
                                    .frame(height: 64)
                                    .background(Color(hex: 0x1B1B1B), in: RoundedRectangle(cornerRadius: 16))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .enableInjection()
                    
                }
                .navigationTitle("Stacks")
                .toolbarTitleDisplayMode(.inlineLarge)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            showCreateStack = true
                        } label: {
                            Image(systemName: "plus")
                        }
                    }
                }
                .padding(.horizontal, 16)
                .refreshable {
                    await load()
                }
                .task {
                    await load()
                }
                .sheet(isPresented: $showCreateStack, onDismiss: {Task{await load()}}) {
                    NewStackSheet()
                        .presentationDetents([.height(260)])
                }
            }
        }
    }


    private func load() async {
        do {
            stacks = try await supabase.from("stacks")
                .select("id, stack_name")
                .order("created_at", ascending: false)
                .execute()
                .value
        } catch {
            print("Error loading stacks ", error)
        }
    }
}

struct NewStackSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var saving = false



    var body: some View{ 
        VStack {
            Text("New stack") 
                .font(.custom("BricolageGrotesque-Regular", size: 24))

            customTextField(placeholder: "e.g. Physics", type: .text, text: $name)

            BigButton(
                text: saving ? "Creating..." : "Create",
                onTap: create,
                canContinue: !name.isEmpty && !saving
            )
        }
        .padding(20)
    }

    private func create() {
        saving = true
        Task {
            defer { saving = false }
            do {
                let userId = try await supabase.auth.session.user.id
                let row = Stack(userId: userId, name: name.trimmingCharacters(in: .whitespaces))

                try await supabase.from("stacks").insert(row).execute()
                dismiss()
            } catch {
                print("Creating failed", error)
            }
        }
    }
}

