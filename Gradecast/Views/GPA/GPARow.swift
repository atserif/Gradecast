//
//  GPARow.swift
//  Gradecast
//
//  Created by Aram Soneson on 7/7/26.
//

import SwiftUI

struct GPARow: View {
	@Binding var textSelection: TextSelection?
	@Binding var course: Course
	
	let editMode: EditMode
	private let credits: [Double] = [3, 2, 1, 0.5, 0.25]
	
	var focused: FocusState<UUID?>.Binding
	
	var body: some View {
		VStack(alignment: .leading, spacing: 0) {
			TextField("Course Name", text: $course.name, selection: $textSelection, prompt: Text("Course Name"))
				.font(.headline)
				.padding(.horizontal)
				.padding(.bottom, -8)
				// Enables editing when rename button is pressed
				.allowsHitTesting(!editMode.isEditing && focused.wrappedValue == course.id)
				.focused(focused, equals: course.id)
				.submitLabel(.done)
				.autocorrectionDisabled()
				.textInputAutocapitalization(.words)
				.writingToolsBehavior(.disabled)
				.writingToolsAffordanceVisibility(.hidden)
				.zIndex(1)
			
			ScrollView(.horizontal) {
				HStack(spacing: 12) {
					Menu(course.grade.description, systemImage: "checkmark.circle") {
						Picker("Grade", selection: $course.grade) {
							ForEach(Grade.allCases, id: \.self) { grade in
								Text(grade.description)
									.tag(grade)
							}
						}
						// Shows header in Menu
						.labelsVisibility(.visible)
					}
					
					Menu(course.level.description, systemImage: "square.3.layers.3d") {
						Picker("Level", selection: $course.level) {
							ForEach(Level.allCases, id: \.self) { level in
								Text(level.description)
									.tag(level)
							}
						}
						.labelsVisibility(.visible)
					}
					
					Menu(course.credits.description, systemImage: "scalemass") {
						Picker("Credits", selection: $course.credits) {
							ForEach(credits, id: \.self) { creditValue in
								Text(creditValue.description)
									.tag(creditValue)
							}
						}
						.labelsVisibility(.visible)
					}
				}
				.labelStyle(.picker)
				.buttonStyle(.borderless)
				.padding(.vertical)
			}
			.safeAreaBar(edge: .leading) {
				Text("")
					.frame(maxHeight: .infinity)
					.frame(width: 16)
					.allowsHitTesting(false)
					.accessibilityHidden(true)
			}
			.safeAreaBar(edge: .trailing) {
				Text("")
					.frame(maxHeight: .infinity)
					.frame(width: 16)
					.allowsHitTesting(false)
					.accessibilityHidden(true)
			}
			// Applies fade out effect
			.mask {
				HStack(spacing: 0) {
					LinearGradient(gradient: Gradient(colors: [.clear, .black]), startPoint: .leading, endPoint: .trailing)
						.frame(width: 16)
					
					Rectangle()
						.fill(.black)
					
					LinearGradient(gradient: Gradient(colors: [.black, .clear]), startPoint: .leading, endPoint: .trailing)
						.frame(width: 16)
				}
			}
			.mask {
				VStack(spacing: 0) {
					LinearGradient(gradient: Gradient(colors: [.clear, .black]), startPoint: .top, endPoint: .bottom)
						.frame(height: 16)
					
					Rectangle()
						.fill(.black)
					
					LinearGradient(gradient: Gradient(colors: [.black, .clear]), startPoint: .top, endPoint: .bottom)
						.frame(height: 16)
				}
			}
			.scrollEdgeEffectStyle(.soft, for: .horizontal)
			.scrollIndicators(.hidden)
			.scrollBounceBehavior(.basedOnSize, axes: .horizontal)
			.allowsHitTesting(!editMode.isEditing)
			.animation(.default, value: editMode)
			.zIndex(0)
		}
	}
}

#Preview {
	GPAView()
}
