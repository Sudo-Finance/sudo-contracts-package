module sudo_meta::meta {
    use std::option;

    use sui::transfer;
    use sui::coin;
    use sui::tx_context::{Self, TxContext};

    struct META has drop {}

    fun init(witness: META, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness,
            8,
            b"META",
            b"Wrapped token for META PLATFORMS INC",
            b"Sudo Virtual Coin for META PLATFORMS INC",
            option::none(),
            ctx,
        );
        transfer::public_freeze_object(metadata);
        // This is a virtual token, without treasury.
        transfer::public_freeze_object(treasury);
    }
}