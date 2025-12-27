# Perpetual Futures Exchange

## Project Description

A decentralized perpetual futures exchange built on the Aptos blockchain that enables leveraged trading with funding rates and liquidation mechanisms. This smart contract allows traders to open long or short positions with customizable leverage (1x-20x), implements automated liquidation when positions become undercollateralized, and manages risk through collateral requirements. The platform provides a trustless environment for leveraged cryptocurrency trading without expiration dates.

## Contract Details
Transaction ID : 0xa224bfd95f213844a9802584422f9b19e660fed2a40f949f3ce948b1ea22b632
![alt text](image.png)

## Project Vision

Our vision is to democratize access to leveraged trading by creating a transparent, secure, and efficient perpetual futures platform on Aptos. We aim to eliminate centralized intermediaries while maintaining robust risk management through on-chain liquidation mechanisms and funding rates. By leveraging Aptos's high throughput and low latency, we provide traders with institutional-grade derivatives trading accessible to anyone with a cryptocurrency wallet.

## Key Features

- **Leveraged Position Trading**: Open long or short positions with leverage ranging from 1x to 20x, allowing traders to amplify their market exposure
- **Collateral Management**: Secure collateral deposits in AptosCoin that determine position size and liquidation thresholds
- **Automated Liquidations**: Protect the protocol and traders through automatic position liquidation when collateral falls below 20% threshold
- **Funding Rate Mechanism**: Track and implement periodic funding rate payments to balance long and short positions
- **Timestamp-based Tracking**: Accurate position management using Aptos blockchain timestamps for funding calculations
- **Position Transparency**: All positions stored on-chain with complete visibility of entry price, size, and collateral

## Future Scope

- **Multiple Asset Support**: Expand beyond AptosCoin to support various cryptocurrency pairs and trading markets
- **Dynamic Funding Rates**: Implement automated funding rate calculations based on market imbalance between longs and shorts
- **Partial Position Closing**: Allow traders to close portions of their positions for better risk management
- **Stop-Loss and Take-Profit**: Add automated order types for advanced trading strategies
- **Insurance Fund**: Create a protocol insurance fund to handle liquidation shortfalls and protect the ecosystem
- **Oracle Integration**: Integrate Chainlink or Pyth oracles for reliable price feeds and accurate liquidation triggers
- **Cross-Margining**: Enable users to use collateral across multiple positions for capital efficiency
- **Governance Token**: Launch a DAO governance system for protocol parameter adjustments and upgrades
- **Mobile Trading Interface**: Develop native mobile applications for trading on-the-go
- **Advanced Analytics**: Build comprehensive dashboards showing open interest, funding rates, and market metrics

