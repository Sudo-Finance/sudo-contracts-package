module sudo_wormhole::w {
    use std::option;

    use sui::transfer;
    use sui::coin;
    use sui::tx_context::{TxContext};

    struct W has drop {}

    fun init(witness: W, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness,
            6,
            b"WORMHOLE",
            b"Wrapped Coin for Wormhole",
            b"Sudo Wrapped Coin for Wormhole",
            option::none(),
            ctx,
        );
        transfer::public_freeze_object(metadata);
        // This is a virtual token, without treasury.
        transfer::public_freeze_object(treasury);
    }
}