module sudo_mstr::mstr {
    use std::option;

    use sui::transfer;
    use sui::coin;
    use sui::tx_context::{Self, TxContext};

    struct MSTR has drop {}

    fun init(witness: MSTR, ctx: &mut TxContext) {
        let (treasury, metadata) = coin::create_currency(
            witness,
            8,
            b"MSTR",
            b"Wrapped token for MicroStrategy Inc",
            b"Sudo Virtual Coin for MicroStrategy Inc",
            option::none(),
            ctx,
        );
        transfer::public_freeze_object(metadata);
        // This is a virtual token, without treasury.
        transfer::public_freeze_object(treasury);
    }
}