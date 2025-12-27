module MyModule::PerpetualFutures {
    use aptos_framework::signer;
    use aptos_framework::coin;
    use aptos_framework::aptos_coin::AptosCoin;
    use aptos_framework::timestamp;

    /// Struct representing a futures position
    struct Position has store, key {
        collateral: u64,        // Collateral deposited by trader
        size: u64,              // Position size in contracts
        entry_price: u64,       // Entry price (scaled by 1000)
        is_long: bool,          // true for long, false for short
        last_funding_time: u64, // Last funding rate payment timestamp
        leverage: u64,          // Leverage multiplier (1-20)
    }

    /// Struct to track global funding rate
    struct FundingRate has key {
        rate: u64,              // Current funding rate (basis points)
        last_update: u64,       // Last update timestamp
    }

    /// Function to open a leveraged position
    public fun open_position(
        trader: &signer,
        collateral_amount: u64,
        leverage: u64,
        is_long: bool,
        entry_price: u64
    ) {
        assert!(leverage >= 1 && leverage <= 20, 1); // Leverage must be 1-20x
        assert!(collateral_amount > 0, 2); // Collateral must be positive

        let collateral = coin::withdraw<AptosCoin>(trader, collateral_amount);
        coin::deposit<AptosCoin>(@MyModule, collateral);

        let position_size = collateral_amount * leverage;
        let current_time = timestamp::now_seconds();

        let position = Position {
            collateral: collateral_amount,
            size: position_size,
            entry_price,
            is_long,
            last_funding_time: current_time,
            leverage,
        };

        move_to(trader, position);
    }

    /// Function to liquidate position if collateral falls below threshold
    public fun liquidate_position(liquidator: &signer, trader_addr: address, current_price: u64) acquires Position {
        assert!(exists<Position>(trader_addr), 3); // Position must exist
        
        let Position {
            collateral,
            size,
            entry_price,
            is_long,
            last_funding_time: _,
            leverage: _
        } = move_from<Position>(trader_addr);
        
        let liquidation_threshold = (collateral * 20) / 100; // 20% threshold
        
        // Calculate loss to determine if liquidation is valid
        let loss = if (is_long) {
            if (entry_price > current_price) {
                ((entry_price - current_price) * size) / 1000
            } else {
                0
            }
        } else {
            if (current_price > entry_price) {
                ((current_price - entry_price) * size) / 1000
            } else {
                0
            }
        };

        // Check if position should be liquidated (loss exceeds threshold)
        assert!(loss >= liquidation_threshold, 4);

        // Liquidator receives a small reward from remaining collateral
        let liquidator_addr = signer::address_of(liquidator);
        let reward = (collateral * 5) / 100; // 5% liquidation reward
        let liquidation_coin = coin::withdraw<AptosCoin>(liquidator, 0);
        coin::merge(&mut liquidation_coin, coin::withdraw<AptosCoin>(liquidator, reward));
        coin::deposit<AptosCoin>(liquidator_addr, liquidation_coin);
    }
}