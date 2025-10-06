module sudo_bonk::bonk {
    use std::option;

    use sui::transfer;
    use sui::coin;
    use sui::tx_context::{Self, TxContext};

    struct BONK has drop {}

    fun init(witness: BONK, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness,
            5,
            b"BONK",
            b"Wrapped Coin for Bonk",
            b"Sudo Wrapped Coin for Bonk",
            option::none(),
            ctx,
        );
        transfer::public_freeze_object(metadata);
        // This is a virtual token, without treasury.
        transfer::public_freeze_object(treasury);
    }
}