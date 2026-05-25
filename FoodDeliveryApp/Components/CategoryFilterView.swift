import SwiftUI

struct CategoryFilterView: View {

    let categories: [String]
    @Binding var selected: String

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(categories, id: \.self) { category in
                    CategoryChip(
                        title: category,
                        isSelected: selected == category
                    ) {
                        withAnimation(.spring(duration: 0.25)) {
                            selected = category
                        }
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}
