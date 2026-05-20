
//
//  ContentView.swift
//  Drawing AppTM
//
//  Created by Tatiana6mo on 5/19/26.
//

import SwiftUI
import PencilKit

struct ContentView: View {
    @State private var canvasView = PKCanvasView()
    @State private var toolPicker = PKToolPicker()
    
    var body: some View {
        NavigationView{
            VStack(spacing: 0){
                CanvasView(canvasView: $canvasView, toolPicker: $toolPicker)
                    .navigationBarTitle("Drawing App", displayMode: .inline)
                    .navigationBarItems(
                        leading: HStack{
                            Button(action: clearCanvas){
                                Label("Clear", systemImage: "trash")
                            }
                            .keyboardShortcut("k", modifiers: .command)
                        },
                        trailing: HStack(spacing: 20){
                            Button(action: undo){
                                Label("Undo", systemImage: "arow.uturn.backward")
                            }
                            .keyboardShortcut("z", modifiers: .command)
                            
                            Button(action: redo){
                                Label("Redo", systemImage: "arrow.uturn.forward")
                            }
                            .keyboardShortcut("r", modifiers: .command)
                        }
                    )
                    .onAppear(perform: setupToolPicker)
                
            }
            .ignoresSafeArea(.container, edges: .bottom)
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
    
    private func setupToolPicker(){
        toolPicker.setVisible(true, forFirstResponder: canvasView)
        toolPicker.addObserver(canvasView)
        canvasView.becomeFirstResponder()
    }
    
    private func clearCanvas(){
        canvasView.drawing = PKDrawing() // NEW PAPER
        
    }
    
    private func undo(){
        canvasView.undoManager?.undo()
    }
    
    private func redo(){
        canvasView.undoManager?.redo()
    }
}

// where I am going to draw
struct CanvasView: UIViewRepresentable {
    @Binding var canvasView: PKCanvasView
    @Binding var toolPicker: PKToolPicker
    
    // 1. Create the UIKit View
    func makeUIView(context: Context) -> PKCanvasView {
        if #available(iOS 14.0, *) {
            canvasView.drawingPolicy = .anyInput
        } else {
            canvasView.allowsFingerDrawing = true
        }
        
        canvasView.delegate = context.coordinator
        return canvasView
    }
    
    // 2. If the swiftui needs to update the uikit base on the stroke changes
    func updateUIView(_ uiView: PKCanvasView, context: Context){}
    
    
    // 3. "middle- man" to act as an in between the delegate methods
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
        
    }
    
    class Coordinator: NSObject, PKCanvasViewDelegate {
        var parent: CanvasView
        
        init(_ parent: CanvasView){
            self.parent = parent
        }
        
        // trigger everytime a user finishes a stroke.
        func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) {
            print("drawing is working")
        }
    }
}


