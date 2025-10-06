module sudo_aapl::aapl {
    use std::option;

    use sui::transfer;
    use sui::coin;
    use sui::tx_context::{Self, TxContext};

    struct AAPL has drop {}

    fun init(witness: AAPL, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness,
            8,
            b"AAPL",
            b"Wrapped token for Apple Inc.",
            b"Sudo Virtual Coin for Apple Inc.",
            option::none(),
            ctx,
        );
        transfer::public_freeze_object(metadata);
        // This is a virtual token, without treasury.
        transfer::public_freeze_object(treasury);
    }
}