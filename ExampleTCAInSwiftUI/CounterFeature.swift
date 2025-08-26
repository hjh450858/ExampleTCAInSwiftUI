//
//  CounterFeature.swift
//  ExampleTCAInSwiftUI
//
//  Created by 황재현 on 8/22/25.
//

import SwiftUI
import ComposableArchitecture

// MARK: - Feature
/**
 * @Reducer 매크로를 사용하여 TCA의 Reducer를 정의
 * 이 매크로는 컴파일 시 필요한 보일러플레이트 코드를 자동 생성한다
 */
@Reducer
struct CounterFeature {
    // MARK: - State
    /**
     * @ObservableState 매크로로 SwiftUI의 새로운 관찰 시스템과 호환
     * 상태 변경 시 자동으로 View 업데이트를 트리거한다
     */
    @ObservableState
    struct State: Equatable {
        /// 카운터의 현재 값을 저장하는 상태
        var count: Int = 0
    }
    
    // MARK: - Action
    /**
     * 사용자가 수행할 수 있는 모든 액션을 정의
     * 각 액션은 상태를 변경하는 의도를 나타낸다
     */
    enum Action {
        /// 카운트를 1 증가시키는 액션
        case increment
        /// 카운트를 1 감소시키는 액션
        case decrement
        /// 카운트를 0으로 초기화하는 액션
        case reset
    }
    
    // MARK: - Reducer Body
    /**
     * 실제 비즈니스 로직을 구현하는 리듀서
     * 액션을 받아 상태를 어떻게 변경할지 결정한다
     */
    var body: some ReducerOf<Self> {
        // Reduce: 상태 변경 로직을 정의하는 기본 리듀서
        Reduce { state, action in
            // 들어온 액션에 따라 분기 처리
            switch action {
            case .increment:
                // 상태를 직접 변경 (inout 파라미터)
                state.count += 1
                // 부수효과가 없으므로 .none 반환
                return .none
                
            case .decrement:
                // 카운트 감소
                state.count -= 1
                return .none
                
            case .reset:
                // 카운트를 초기값으로 리셋
                state.count = 0
                return .none
            }
        }
    }
}
