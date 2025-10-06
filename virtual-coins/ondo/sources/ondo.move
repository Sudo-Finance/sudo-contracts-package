
module zo_ondo::ondo {
    use std::option;

    use sui::transfer;
    use sui::coin;
    use sui::tx_context::{TxContext};

    struct ONDO has drop {}

    fun init(witness: ONDO, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness,
            8,
            b"ONDO",
            b"Wrapped Ondo",
            b"ZO Finance Virtual Coin",
            option::none(),
            ctx,
        );
        transfer::public_freeze_object(metadata);
        // This is a virtual token, without treasury.
        transfer::public_freeze_object(treasury);
    }
}
