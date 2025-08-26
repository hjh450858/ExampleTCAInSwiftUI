//
//  ExampleTCAInSwiftUIApp.swift
//  ExampleTCAInSwiftUI
//
//  Created by 황재현 on 8/22/25.
//

import SwiftUI
import ComposableArchitecture

// MARK: - App
/**
 * SwiftUI 앱의 진입점
 * @main 어트리뷰트로 앱의 시작점임을 표시
 */
@main
struct ExampleTCAInSwiftUIApp: App {
    var body: some Scene {
        // 기본 윈도우 그룹 정의
        WindowGroup {
            // ContentView 인스턴스 생성 및 Store 주입
            ContentView(
                // Store 인스턴스 생성:
                // - initialState: 앱 시작 시 초기 상태
                // - reducer: 상태 변경을 처리할 리듀서
                store: Store(initialState: CounterFeature.State()) {
                    CounterFeature()
                }
            )
        }
    }
}
