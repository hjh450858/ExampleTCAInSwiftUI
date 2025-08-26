//
//  ContentView.swift
//  ExampleTCAInSwiftUI
//
//  Created by 황재현 on 8/22/25.
//

import SwiftUI
import ComposableArchitecture

/// TCA - View
//struct ContentView: View {
//    let store: Store<CounterState, CounterAction>
//    
//    var body: some View {
//        WithViewStore(self.store) { viewStore in
//            VStack(spacing: 20) {
//                Text("Count: \(viewStore.count)")
//                    .font(.largeTitle)
//                
//                HStack(spacing: 40) {
//                    Button("-") {
//                        viewStore.send(.decrement)
//                    }
//                    
//                    Button("+") {
//                        viewStore.send(.increment)
//                    }
//                }
//                
//                Button("Reset") {
//                    viewStore.send(.reset)
//                }
//                .padding(.top, 20)
//            }
//            .padding()
//        }
//    }
//}

// MARK: - View
/**
 * SwiftUI View: TCA Store와 연결된 카운터 UI
 */
struct ContentView: View {
    /// TCA Store: 상태 관리와 액션 처리를 담당
    /// StoreOf<CounterFeature>는 Store<CounterFeature.State, CounterFeature.Action>의 타입 별칭
    let store: StoreOf<CounterFeature>
    
    var body: some View {
        /**
         * WithViewStore: Store를 SwiftUI View에 연결하는 브릿지
         * - store: 연결할 TCA Store
         * - observe: 어떤 상태를 관찰할지 결정 ({ $0 }는 전체 상태를 관찰)
         * - viewStore: 상태 접근과 액션 전송을 위한 ViewStore 인스턴스
         */
        WithViewStore(self.store, observe: { $0 }) { viewStore in
            // 세로 방향 스택 레이아웃 (요소 간 20pt 간격)
            VStack(spacing: 20) {
                // 현재 카운트 값을 표시하는 텍스트
                // viewStore.count로 상태에 직접 접근
                Text("Count: \(viewStore.count)")
                    // 큰 제목 폰트 적용
                    .font(.largeTitle)
                
                // 가로 방향 스택: 증가/감소 버튼 배치 (40pt 간격)
                HStack(spacing: 40) {
                    // 감소 버튼
                    Button("-") {
                        // viewStore.send()로 액션을 Store에 전송
                        // 이 액션은 Reducer에서 처리됨
                        viewStore.send(.decrement)
                    }
                    // 제목 크기 폰트
                    .font(.title)
                    // 빨간색 텍스트
                    .foregroundColor(.red)
                    
                    // 증가 버튼
                    Button("+") {
                        // 증가 액션 전송
                        viewStore.send(.increment)
                    }
                    // 제목 크기 폰트
                    .font(.title)
                    // 파란색 텍스트
                    .foregroundColor(.blue)
                }
                
                // 리셋 버튼 (별도 배치)
                Button("Reset") {
                    // 리셋 액션 전송
                    viewStore.send(.reset)
                }
                // 중간 제목 크기
                .font(.title2)
                // 주황색 텍스트
                .foregroundColor(.orange)
            }
            // 상단 여백 20pt
            .padding(.top, 20)
            // 전체 여백 적용
            .padding()
        }
    }
}


// MARK: - Preview
/**
 * SwiftUI 프리뷰용 코드
 * Xcode에서 캔버스 미리보기를 제공
 */
//#Preview {
//    ContentView(
//        // 프리뷰용 Store (실제 앱과 동일한 설정)
//        store: Store(initialState: CounterFeature.State()) {
//            CounterFeature()
//        }
//    )
//}
//
