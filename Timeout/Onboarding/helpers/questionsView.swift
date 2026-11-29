//
//  questions.swift
//  Timeout
//
//  Created by Domen on 11/21/26.
//

import SwiftUI
import Inject


struct Question: Identifiable {
    let id: UUID
    let image: Image?
    let title: String
    let dbid: String
}
struct questionsView: View {
    @ObserveInjection var inject
    let questions: [Question]
    var multipleSelection: Bool = false
    
    @Binding var selectedIDs: Set<UUID>

    var body: some View {
        VStack {
             ForEach(questions) { question in
                var isSelected = selectedIDs.contains(question.id)
                Button {
                    withAnimation(.spring) {
                        if multipleSelection {
                            if selectedIDs.contains(question.id) {
                                selectedIDs.remove(question.id)
                            } else {
                                selectedIDs.insert(question.id)
                            }
                        } else {
                            selectedIDs = [question.id]
                        }
                    }
                } label: {
                    HStack {
                        if let image = question.image {
                            image
                        }
                        Text(question.title)
                            .font(.custom("BricolageGrotesque-Bold", size: 18))
                            .foregroundColor(.white)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 18)
                    .glassEffect(isSelected ? .regular.tint(.blue.opacity(0.9)):.regular, in: .rect(cornerRadius: 22))
                    .padding(.horizontal, 10)
                    

                }
                
            }
            .sensoryFeedback(.selection, trigger: selectedIDs)
        }
        .enableInjection()
       
    }
}

