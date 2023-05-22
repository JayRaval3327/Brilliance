// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A view to display a list of connected columns,
/// Typically this is used to show number of instructions to the user
public struct NoteInstructions: View {

    private enum Constants {
        static let iconDimension = 60.0
        static let signDimension = 20.0
    }

    public struct Instruction {
        let icon: ImageSource
        let subtitle: String?
        let body: String?

        /// Creates a new `Instruction` instance
        /// - Parameters:
        ///   - icon: the icon to show in the instruction
        ///   - subtitle: Optional. A short title shown under the icon.Maximum of 1 line
        ///   - body: Optional. The short description shown below the subtitle. Maximum of 3 lines
        public init(icon: ImageSource, subtitle: String? = nil, body: String? = nil) {
            self.icon = icon
            self.subtitle = subtitle
            self.body = body
        }
    }

    private let variant: NoteInstructionsVariant?
    private let title: String?
    private let instructions: [Instruction]

    /// Creates a new `NoteInstructions` section with the given parameters
    /// - Parameters:
    ///   - title: The title of the section
    ///   - instructions: Aray of instructions to be displayed on the section . Each `instruction` in the `instructions` will be displayed in a separate column.
    ///   - variant: Optional. A variant for the section, defines regular or `alert` section.
    public init(title: String,
                instructions: [Instruction],
                variant: NoteInstructionsVariant? = nil) {
        self.variant = variant
        self.title = title
        self.instructions = instructions
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "note-instructions", variant: self.variant)) {
            VStack(spacing: 0) {
                if let title {
                    Text(verbatim: title)
                        .style("title")
                }
                HStack(alignment: .top, spacing: 0) {
                    ForEach(0 ..< self.instructions.count, id: \.self) { index in
                        self.buildInstruction(for: self.instructions[index])
                        if index < self.instructions.endIndex-1 {
                            MaisonKitImage(source: .styledImage(identifier: "icon-add"))
                                .aspectRatio(contentMode: .fit)
                                .frame(width: Constants.signDimension, height: Constants.iconDimension)
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 25)
            .padding(.horizontal, 4)
            .style("background")
        }
    }

    private func buildInstruction(for instruction: Instruction) -> some View {
        VStack(spacing: 3) {

            MaisonKitImage(source: instruction.icon)
                .frame(width: Constants.iconDimension, height: Constants.iconDimension)

            if let subtitle = instruction.subtitle {
                Text(verbatim: subtitle)
                    .minimumScaleFactor(0.8)
                    .padding(.top, 3)
                    .style("subtitle")
            }

            if let body = instruction.body {
                Text(verbatim: body)
                    .fixedSize(horizontal: false, vertical: true)
                    .minimumScaleFactor(0.7)
                    .padding(.top, 4)
                    .style("body")
            }
        }
        .frame(maxWidth: 100)
    }
}

#if DEBUG
struct NoteInstructions_Previews: PreviewProvider {
    static var previews: some View {
        let column1 = NoteInstructions.Instruction(icon: .system(name: "calendar.badge.clock"), subtitle: "Subtitle 1", body: "Longer text of explanation")
        let column2 = NoteInstructions.Instruction(icon: .system(name: "calendar.badge.clock"), subtitle: "Subtitle 2", body: "Longer text of explanation")
        let column3 = NoteInstructions.Instruction(icon: .system(name: "square.on.square"), subtitle: "Subtitle 3", body: "Longer text of explanation")

        NoteInstructions(title: "Hello!", instructions: [column1, column2, column3])
            .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}

#endif
